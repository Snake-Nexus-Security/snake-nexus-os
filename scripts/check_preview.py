"""Check the original preview asset bytes without executing source files."""
from hashlib import sha256
from pathlib import Path

root = Path(__file__).resolve().parents[1]
expected = {}
for line in (root / "SHA256SUMS").read_text(encoding="utf-8").splitlines():
    digest, name = line.split("  ", 1)
    rel = Path(name)
    if not rel.parts or rel.parts[0] != "assets" or rel.is_absolute() or ".." in rel.parts:
        raise SystemExit("Invalid manifest path")
    if name in expected:
        raise SystemExit("Duplicate manifest entry")
    expected[name] = digest
for name, digest in expected.items():
    path = root / name
    if not path.is_file() or path.is_symlink():
        raise SystemExit(f"FAIL: {name} missing or not a regular file")
    if sha256(path.read_bytes()).hexdigest() != digest:
        raise SystemExit(f"FAIL: {name} checksum mismatch")
actual = {p.relative_to(root).as_posix() for p in (root / "assets").rglob("*") if p.is_file()}
if actual != set(expected):
    raise SystemExit("FAIL: asset file inventory differs from manifest")
print(f"PASS: {len(expected)} original assets verified; no source modules executed.")
