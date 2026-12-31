"""Builds dist/TileMarks.sml from mod/.

Usage: python3 tools/build.py MSL_FOLDER
MSL_FOLDER holds ModShardLauncher.dll and UndertaleModLib.dll from ModShardLauncher 0.13.2.0. They are inside
ModShardLauncher.exe, which unpacks them into your temp folder (.net/ModShardLauncher) the first time it runs.
You also need a .NET SDK, version 6 or newer.

The file is laid out the way ModShardLauncher's own packer does it."""
import pathlib, struct, subprocess, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
NAME, MSL_VERSION = "TileMarks", "v0.13.2.0"
args = sys.argv[1:]
if len(args) != 1:
    sys.exit(__doc__)
source, build = ROOT / "mod" / NAME, ROOT / "build"
subprocess.run(["dotnet", "build", str(ROOT / "mod" / (NAME + ".csproj")), "-c", "Release", "-nologo", "-v", "q", "--no-incremental",
                f"-p:MslLib={pathlib.Path(args[0]).resolve()}",
                f"-p:BaseIntermediateOutputPath={build}/obj/", "-o", str(build / "out")], check=True)


def number(n):
    return struct.pack("<i", n)


head, blob = b"MSLM" + MSL_VERSION.encode(), b""
for kind in ("png", "lua", "gml", "asm"):
    files = sorted(source.rglob("*." + kind))
    head += number(len(files))
    for f in files:
        name, data = (NAME + "\\" + "\\".join(f.relative_to(source).parts)).encode(), f.read_bytes()
        head += number(len(name)) + name + number(len(blob)) + number(len(data))
        blob += data
dll = (build / "out" / (NAME + ".dll")).read_bytes()
(ROOT / "dist").mkdir(exist_ok=True)
target = ROOT / "dist" / (NAME + ".sml")
target.write_bytes(head + blob + number(len(dll)) + dll)
print(target, target.stat().st_size, "bytes")
