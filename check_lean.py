"""Replay the theorem roots in disposable directories, one module at a time."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import time

ROOT = Path(__file__).resolve().parent
MODULES = ("T09", "T10")


def require(ok, msg):
    if not ok:
        raise RuntimeError(msg)


def run(folder, cmd, output=None, expected=0):
    env = dict(os.environ, LEAN_PATH=str(folder), LEAN_NUM_THREADS="1")
    start = time.monotonic_ns()
    with tempfile.TemporaryFile() as capture:
        proc = subprocess.Popen(cmd, cwd=folder, env=env, stdout=capture,
                                stderr=subprocess.STDOUT if not output else subprocess.PIPE,
                                creationflags=0x4000 if os.name == "nt" else 0)
        _, err = proc.communicate()
        peak = ""
        if os.name == "nt":
            import ctypes as c
            memory = (c.c_size_t * 12)()
            if c.windll.psapi.GetProcessMemoryInfo(c.c_void_p(int(proc._handle)),
                                                    c.byref(memory), c.sizeof(memory)):
                peak = " peak_bytes=" + str(memory[1] if c.sizeof(c.c_size_t) == 8 else memory[2])
        capture.seek(0)
        data = capture.read()
    ms = (time.monotonic_ns() - start) // 1000000
    print(folder.name, Path(cmd[0]).stem, "exit=" + str(proc.returncode),
          "ms=" + str(ms) + peak, flush=True)
    require(proc.returncode == expected, ((err or b"") + data[:2000]).decode("utf8", "replace"))
    if output:
        require(data and not err, str(err))
        output.write_bytes(data)
        return ""
    return data.decode("utf8", "replace")


def replay(m, tools, force=False):
    source = (ROOT / "lean" / (m + ".lean")).read_bytes()
    roots = (ROOT / "lean" / (m + ".roots")).read_text(encoding="utf8").splitlines()
    text = source.decode()
    for pattern in [r"^#print axioms (\S+)", r"^theorem (\S+)"]:
        require(roots == [m + "." + x for x in re.findall(pattern, text, re.M)], "root list")
    require(m + ".tensor_identity_uvw" in roots and
            any(x.endswith("_bilinear_formula_zalg") for x in roots), "missing result")
    require(len(set(roots)) == len(roots) and
            m + "." + m.lower() + "_formula_cauchy" in roots, "root coverage")
    require(re.findall(r"^import (.+)", text, re.M) == ["Init"], "imports")
    require(not re.search(r"\b(sorry|admit|axiom|native_decide|unsafe)\b", text), "proof shortcut")
    print(m, "roots=" + str(len(roots)), flush=True)
    with tempfile.TemporaryDirectory() as tmp:
        a, b = (Path(tmp) / name for name in ("A", "B"))
        for folder in (a, b):
            folder.mkdir()
            file = folder / (m + ".lean")
            if force:
                coeff_line = next(
                    i for i, line in enumerate(text.splitlines(), 1)
                    if line.startswith("theorem coeff_ok ")
                )
                changed, count = re.subn(
                    rb"(\n  \(\[[^]]+\], \[[^]]+\], \[)(-?[0-9]+)",
                    lambda h: h[1] + str(int(h[2]) + (1 if int(h[2]) <= 0 else -1)).encode(),
                    source,
                    count=1,
                )
                require(count == 1 and changed != source, "mutation")
                file.write_bytes(changed)
                msg = run(folder, [tools["lean"], "-j1", file.name], expected=1)
                err_lines = [
                    int(x) for x in re.findall(rf"^{re.escape(file.name)}:(\d+):\d+: error:", msg, re.M)
                ]
                require(
                    len(err_lines) == 1 and coeff_line <= err_lines[0] <= coeff_line + 3 and "decide" in msg,
                    msg[:500],
                )
                print(m, f"altered output weight rejected at coeff_ok (line {err_lines[0]})")
                return
            file.write_bytes(source)
            msg = run(folder, [tools["lean"], "-j1", "-o", m + ".olean", "-i", m + ".ilean", file.name])
            require("warning:" not in msg and
                    re.findall(r"'([^']+)' does not depend on any axioms", msg) == roots, msg[:1500])
        for ext in [".olean", ".ilean"]:
            x, y = [(f / (m + ext)).read_bytes() for f in (a, b)]
            require(x and x == y, "isolation mismatch")
            print(m + ext, hashlib.sha256(x).hexdigest())
        run(a, [tools["leanchecker"], m])
        export = a / "proof.ndjson"
        run(a, [tools["leanexport"], m, "--"] + roots, output=export)
        config = dict(export_file_path=str(export), use_stdin=False, num_threads=1,
                      stack_size_bytes=268435456, permitted_axioms=[],
                      unpermitted_axiom_hard_error=True, nat_extension=True,
                      string_extension=False, print_success_message=True,
                      pp_to_stdout=True, print_axioms=True)
        (a / "check.json").write_text(json.dumps(config), encoding="utf8")
        result = run(a, [tools["nanoda_bin"], "check.json"])
        require("with no errors" in result and "Unable" not in result, result[:800])
        print(m, "ISO_DIFFS=0 axioms=[]", result.strip(), flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--module", choices=MODULES)
    parser.add_argument("--force-fail", action="store_true")
    args = parser.parse_args()
    os.environ["LEAN_NUM_THREADS"] = "1"
    names = [args.module] if args.module else MODULES
    prefix = subprocess.check_output(["lean", "--print-prefix"], cwd=ROOT, text=True,
                                     creationflags=0x4000 if os.name == "nt" else 0).strip()
    tools = {}
    for n in ["lean", "leanchecker", "leanexport", "nanoda_bin"]:
        tools[n] = shutil.which(n, path=str(Path(prefix) / "bin")) or shutil.which(n)
        require(tools[n], "Required tool unavailable: " + n)
    version = subprocess.check_output([tools["lean"], "--version"], text=True,
                                      creationflags=0x4000 if os.name == "nt" else 0)
    require(re.search(r"\bversion 4\.37\.1\b", version), version)
    print(version.strip(), flush=True)
    for m in names:
        replay(m, tools, args.force_fail)
    print("modules=" + str(len(names)), "BAD=" + str(int(args.force_fail)))
    return int(args.force_fail)


if __name__ == "__main__":
    try:
        sys.exit(main())
    except Exception as error:
        print("Replay error", error, file=sys.stderr)
        sys.exit(2)
