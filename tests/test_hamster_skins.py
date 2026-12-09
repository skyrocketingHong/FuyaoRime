"""Check the importable Hamster archives and native v2 keyboard layouts."""

import importlib.util
import json
from pathlib import Path
import re
import shutil
from tempfile import TemporaryDirectory
import unittest
from zipfile import ZipFile


ROOT = Path(__file__).resolve().parents[1]
SKINS = ROOT / "skins/hamster"
SYMBOL_FONT = "fonts/PrivateSymbols-Regular.otf"
SPEC = importlib.util.spec_from_file_location("build_hamster_skins", ROOT / "scripts/build_hamster_skins.py")
PACKAGER = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(PACKAGER)

LEGACY_KEYS = {
    "capsLockedStateForegroundStyle", "conditionKey", "notification", "notificationType",
    "preeditStateAction", "uppercasedStateAction", "uppercasedStateForegroundStyle",
    "verticalCandidatesLayout", "verticalCandidatesStyle",
}
RETURN_ICONS = {
    1: "arrow.up", 2: "magnifyingglass", 3: "arrow.up", 5: "arrow.up",
    6: "magnifyingglass", 7: "arrow.up", 8: "magnifyingglass", 9: "checkmark",
    10: "arrow.up", 11: "arrow.up",
}
LANGUAGE_SYMBOLS = {
    "asciiModeButtonForegroundStyle": "\uE001",
    "asciiModeIsFalseForegroundStyle": "\uE001",
    "asciiModeIsTrueForegroundStyle": "\uE002",
}
PRIVATE_USE = re.compile(r"[\uE000-\uF8FF\U000F0000-\U000FFFFD\U00100000-\U0010FFFD]")


def mapping_nodes(value):
    if isinstance(value, dict):
        yield value
        for child in value.values():
            yield from mapping_nodes(child)
    elif isinstance(value, list):
        for child in value:
            yield from mapping_nodes(child)


def reference_names(value):
    if isinstance(value, str):
        yield value
    elif isinstance(value, list):
        for child in value:
            yield from reference_names(child)


def return_state(button, key_type, enabled, preediting=False):
    active = dict(button)
    for state in button["states"]:
        when = state["when"]
        if "returnKeyType" in when and key_type not in when["returnKeyType"]:
            continue
        if "returnKeyEnabled" in when and enabled != when["returnKeyEnabled"]:
            continue
        active.update({key: value for key, value in state.items() if key != "when"})
    if preediting:
        active.update(active["preediting"])
    return active


@unittest.skipUnless(shutil.which("jsonnet"), "requires the jsonnet CLI")
class HamsterSkinTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        temporary = TemporaryDirectory()
        cls.addClassCleanup(temporary.cleanup)
        output = Path(temporary.name)
        PACKAGER.build(SKINS, output)
        cls.v1 = output / "fuyaokey-v1.cskin"
        cls.v2 = output / "fuyaokey-v2.cskin"

    def test_archives_pair_both_themes_and_share_the_preview(self):
        v1_root = SKINS / "v1"
        layouts = sorted(path.relative_to(v1_root).as_posix() for path in v1_root.glob("*/*.yaml"))
        self.assertEqual(len(layouts), 24)
        self.assertEqual({Path(path).name for path in layouts if path.startswith("light/")},
                         {Path(path).name for path in layouts if path.startswith("dark/")})
        expected_members = ["config.yaml", "demo.png", *layouts]
        preview = (SKINS / "demo.png").read_bytes()
        with ZipFile(self.v1) as v1, ZipFile(self.v2) as v2:
            v1_prefix = self.v1.stem + "/"
            v2_prefix = self.v2.stem + "/"
            self.assertCountEqual(v1.namelist(), [v1_prefix + name for name in expected_members])
            self.assertCountEqual(v2.namelist(), [v2_prefix + name for name in [*expected_members, SYMBOL_FONT]])
            self.assertEqual(v1.read(v1_prefix + "demo.png"), preview)
            self.assertEqual(v2.read(v2_prefix + "demo.png"), preview)
            for name in ("config.yaml", *layouts):
                with self.subTest(name=name):
                    self.assertEqual(v1.read(v1_prefix + name), (v1_root / name).read_bytes())

            self.assertEqual(v2.read(v2_prefix + SYMBOL_FONT), (SKINS / "v2" / SYMBOL_FONT).read_bytes())
            config = v2.read(v2_prefix + "config.yaml").decode("utf-8")
            self.assertRegex(config, r'(?m)^"?schemaVersion"?: 2$')
            self.assertRegex(config, r'(?m)^"?fontFace"?:$')
            self.assertRegex(config, rf'(?m)^ +"?url"?: "?{re.escape(Path(SYMBOL_FONT).name)}"?$')
            self.assertRegex(config, r'(?m)^ +"?location"?: 57345$')
            self.assertRegex(config, r'(?m)^ +(?:- )?"?length"?: 3$')
            references = re.findall(r'(?m)^ +"?(?:portrait|landscape|floating)"?: "?(\w+)"?$', config)
            self.assertEqual(len(references), 15)
            self.assertEqual({f"light/{name}.yaml" for name in references},
                             {name for name in layouts if name.startswith("light/")})

    def test_native_panel_and_key_states_in_every_layout(self):
        with ZipFile(self.v2) as archive:
            for path in archive.namelist():
                if not path.endswith(".yaml") or Path(path).name == "config.yaml":
                    continue
                with self.subTest(path=path):
                    layout = json.loads(archive.read(path))
                    self.assert_panel_and_references(layout)
                    self.assert_return_states(layout)
                    self.assert_key_symbols(layout, Path(path).stem.lower())

    def assert_panel_and_references(self, layout):
        panel = layout["candidateFilterPanelStyle"]
        self.assertTrue(panel["textColor"])
        self.assertTrue(panel["selected"]["backgroundColor"])
        self.assertTrue(panel["pressed"]["backgroundColor"])
        self.assertNotIn("backgroundColor", panel)
        self.assertEqual(layout["expandButton"]["action"], {"shortcut": "#candidateFilterPanelToggle"})
        self.assertEqual(layout["spacer"], {})
        for node in mapping_nodes(layout):
            self.assertFalse(LEGACY_KEYS.intersection(node))
            for key, value in node.items():
                if key.endswith("Style") or key in ("Cell", "symbolRows"):
                    for name in reference_names(value):
                        self.assertIn(name, layout)

    def assert_key_symbols(self, layout, name):
        expected = {}
        if "pinyin" in name:
            expected.update(LANGUAGE_SYMBOLS)
            language_key = layout["asciiModeButton"]
            self.assertEqual(language_key["foregroundStyle"], "asciiModeButtonForegroundStyle")
            language_styles = {state["when"]["value"]: state["foregroundStyle"] for state in language_key["states"]
                               if state["when"].get("rimeOption") == "ascii_mode"}
            self.assertEqual(language_styles, {False: "asciiModeIsFalseForegroundStyle",
                                               True: "asciiModeIsTrueForegroundStyle"})
        if name.startswith("pinyin"):
            expected["emojiButtonForegroundStyle"] = "\uE003"
            self.assertEqual(layout["emojiButton"]["foregroundStyle"], "emojiButtonForegroundStyle")

        for style_name, symbol in expected.items():
            style = layout[style_name]
            self.assertEqual(style["buttonStyleType"], "text")
            self.assertEqual(style["text"], symbol)
            self.assertNotIn("systemImageName", style)
            self.assertNotIn("highlightSystemImageName", style)
        self.assertCountEqual(PRIVATE_USE.findall(json.dumps(layout, ensure_ascii=False)), expected.values())

    def assert_return_states(self, layout):
        button = layout["enterButton"]
        self.assertEqual(button["action"], "enter")
        self.assertEqual(button["swipeUpAction"], {"shortcut": "#Enter"})
        for key_type in range(12):
            expected_icon = RETURN_ICONS.get(key_type, "return")
            with self.subTest(return_key_type=key_type):
                normal = return_state(button, key_type, enabled=True)
                self.assertFalse(normal.get("disabled", False))
                self.assertEqual(layout[normal["foregroundStyle"]]["systemImageName"], expected_icon)
                expected_bg = "accentButtonBackgroundStyle" if key_type in RETURN_ICONS else "systemButtonBackgroundStyle"
                self.assertEqual(normal["backgroundStyle"], expected_bg)

                active = return_state(button, key_type, enabled=True, preediting=True)
                self.assertFalse(active.get("disabled", False))
                self.assertEqual(active["backgroundStyle"], "accentButtonBackgroundStyle")
                self.assertEqual(layout[active["foregroundStyle"]]["systemImageName"], "return")

                disabled = return_state(button, key_type, enabled=False)
                self.assertTrue(disabled["disabled"])
                self.assertEqual(disabled["backgroundStyle"], "returnKeyDisabledBackgroundStyle")
                style = layout[disabled["foregroundStyle"]]
                self.assertEqual(style["systemImageName"], expected_icon)
                self.assertNotEqual(style["normalColor"], layout[normal["foregroundStyle"]]["normalColor"])


if __name__ == "__main__":
    unittest.main()
