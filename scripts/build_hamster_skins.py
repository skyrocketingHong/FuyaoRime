#!/usr/bin/env python3
"""Build the FuyaoKey v1 and v2 skin archives for Hamster."""

import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo


ROOT = Path(__file__).resolve().parents[1]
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
CONFIG_FILES = ("config.yaml", *(f"{theme}/{layout}.yaml" for theme in THEMES for layout in LAYOUTS))
SYMBOL_FONT = "fonts/PrivateSymbols-Regular.otf"


def read_asset(path):
    if path.is_symlink() or not path.is_file() or path.stat().st_size == 0:
        raise ValueError(f"元书皮肤缺少有效文件：{path}")
    return path.read_bytes()


def compile_v2(entry):
    try:
        result = subprocess.run(["jsonnet", str(entry)], capture_output=True, check=True)
    except FileNotFoundError as error:
        raise ValueError("构建元书 v2 皮肤需要安装 Jsonnet 命令行工具。") from error
    except subprocess.CalledProcessError as error:
        raise ValueError(error.stderr.decode("utf-8", errors="replace").strip()) from error
    files = json.loads(result.stdout)
    if not isinstance(files, dict) or set(files) != set(CONFIG_FILES):
        raise ValueError("元书 v2 皮肤生成文件与预期清单不一致。")
    for name, contents in files.items():
        if not isinstance(contents, str) or not contents.strip():
            raise ValueError(f"元书 v2 皮肤生成了空文件或无效内容：{name}")
    return {name: (files[name].rstrip("\n") + "\n").encode("utf-8") for name in CONFIG_FILES}


def build(source_dir, output_dir):
    preview = read_asset(source_dir / "demo.png")
    v2 = source_dir / "v2"
    archives = {
        "fuyaokey-v1": {name: read_asset(source_dir / "v1" / name) for name in CONFIG_FILES},
        "fuyaokey-v2": compile_v2(v2 / "main.jsonnet") | {SYMBOL_FONT: read_asset(v2 / SYMBOL_FONT)},
    }

    output_dir.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output_dir) as temporary:
        staging_dir = Path(temporary)
        for name, members in archives.items():
            members = {"config.yaml": members["config.yaml"], "demo.png": preview} | members
            with ZipFile(staging_dir / f"{name}.cskin", "w") as archive:
                for member, contents in members.items():
                    # Hamster expects a single skin directory named after the archive.
                    info = ZipInfo(f"{name}/{member}")
                    info.create_system = 3  # Store Unix permissions on every host.
                    info.external_attr = 0o100644 << 16
                    archive.writestr(info, contents, compress_type=ZIP_DEFLATED)
        for name in archives:
            destination = output_dir / f"{name}.cskin"
            (staging_dir / destination.name).replace(destination)
            print(f"元书皮肤已生成：{destination}")


if __name__ == "__main__":
    try:
        build(ROOT / "skins/hamster", ROOT / "dist/hamster")
    except (OSError, ValueError) as error:
        raise SystemExit(str(error)) from None
