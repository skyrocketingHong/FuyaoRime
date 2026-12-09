#!/usr/bin/env python3
"""Build the FuyaoKey v1 and v2 skin archives for Hamster."""

from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo


ROOT = Path(__file__).resolve().parents[1]
VERSIONS = ("v1", "v2")
THEMES = ("dark", "light")
LAYOUTS = (
    "iPadNumericLandscape",
    "iPadNumericPortrait",
    "iPadPinyinLandscape",
    "iPadPinyinPortrait",
    "iPadSymbolicLandscape",
    "iPadSymbolicPortrait",
    "numericLandscape",
    "numericPortrait",
    "pinyinLandscape",
    "pinyinPortrait",
    "symbolicLandscape",
    "symbolicPortrait",
)


def build(source_dir, output_dir):
    archives = {}
    for version in VERSIONS:
        skin_dir = source_dir / version
        members = {
            "config.yaml": skin_dir / "config.yaml",
            "demo.png": source_dir / "demo.png",
        }
        for theme in THEMES:
            for layout in LAYOUTS:
                name = f"{theme}/{layout}.yaml"
                members[name] = skin_dir / name
        for path in members.values():
            if path.is_symlink() or not path.is_file() or path.stat().st_size == 0:
                raise ValueError(f"元书皮肤缺少有效文件：{path}")
        archives[f"fuyaokey-{version}.cskin"] = members

    output_dir.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output_dir) as temporary:
        staging_dir = Path(temporary)
        for name, members in archives.items():
            with ZipFile(staging_dir / name, "w") as archive:
                for member, path in members.items():
                    info = ZipInfo(member)
                    info.create_system = 3  # Store Unix permissions on every host.
                    info.external_attr = 0o100644 << 16
                    archive.writestr(info, path.read_bytes(), compress_type=ZIP_DEFLATED)
        for name in archives:
            destination = output_dir / name
            (staging_dir / name).replace(destination)
            print(f"元书皮肤已生成：{destination}")


if __name__ == "__main__":
    try:
        build(ROOT / "skins/hamster", ROOT / "dist/hamster")
    except (OSError, ValueError) as error:
        raise SystemExit(str(error)) from None
