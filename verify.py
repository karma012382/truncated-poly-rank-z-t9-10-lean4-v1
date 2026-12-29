"""Exact tensor and order checks for lengths 9 and 10. Requires Python 3.10 or later."""
import argparse
import ast
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent
COUNTS = (25, 30)
TABLES = {f"T{n:02}": (n, r) for n, r in enumerate(COUNTS, 9)}


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def reject(value):
    raise ValueError("Non-integer number: " + value)


def unique(pairs):
    result = dict(pairs)
    require(len(result) == len(pairs), "Duplicate key")
    return result


def read_table(name, n, r):
    raw = (ROOT.joinpath("formulas", f"{name}_r{r}.json")).read_bytes()
    data = json.loads(raw.decode("utf8"), parse_float=reject, parse_constant=reject,
                      object_pairs_hook=unique)
    rows = data.pop("terms")
    expected = dict(dimension=n, rank=r, symmetric=True)
    require(data == expected and all(type(data[k]) is type(v) for k, v in expected.items()),
            "Incorrect metadata")
    require(type(rows) is list and len(rows) == r, "Row count")
    for row in rows:
        require(type(row) is list and len(row) == 3, "Triple expected")
        for vector in row:
            require(type(vector) is list and len(vector) == n and
                    all(type(x) is int for x in vector) and any(vector), "Invalid vector")
    require(all(u == v for u, v, _ in rows), "Symmetry")
    source = (ROOT.joinpath("lean", name + ".lean")).read_bytes()
    header = b"def rows : List (Vec " + "× Vec × Vec".encode() + b") := [\n"
    require(source.count(header) == 1, "Lean table header")
    body, sep, _ = source.split(header)[1].partition(b"\n]\n")
    canonical = ",\n".join("  " + str(tuple(row)) for row in rows).encode("ascii")
    require(sep and body == canonical, "Lean table bytes")
    require([list(t) for t in ast.literal_eval("[" + body.decode() + "]")] == rows,
            "Lean integer list")
    return rows


def tensor(rows, n):
    bad = 0
    for i in range(n):
        for j in range(n):
            coeff = [0] * n
            for u, v, w in rows:
                a = u[i] * v[j]
                if a:
                    for k, c in enumerate(w):
                        coeff[k] += a * c
            target = i + j
            bad += sum(x != int(k == target) for k, x in enumerate(coeff))
    return bad


def mul(a, b):
    return tuple(sum(a[i * 3 + t] * b[t * 3 + j] for t in range(3))
                 for i in range(3) for j in range(3))


def linear(v, a):
    return tuple(sum(c * m[t] for c, m in zip(v, a)) for t in range(9))


def nonassoc_test(rows, n, seed):
    def entry(a, b, c):
        return ((seed * 17 + a * 11 + b * 7 + c * 5 + a * b * 3 + b * c) % 7) - 3
    table = [[[entry(a, b, c) for c in range(3)] for b in range(3)] for a in range(3)]
    table[0][1][0] += 2
    table[1][0][0] -= 1
    table[0][0][1] += 2
    table[1][1][2] += 2

    def amul(x, y):
        return [sum(x[a] * y[b] * table[a][b][c] for a in range(3) for b in range(3))
                for c in range(3)]

    basis = ([1, 0, 0], [0, 1, 0], [0, 0, 1])
    require(any(amul(x, y) != amul(y, x) for x in basis for y in basis), "Commutative algebra")
    require(any(amul(amul(x, y), z) != amul(x, amul(y, z))
                for x in basis for y in basis for z in basis), "Associative algebra")
    a_in = [[((seed + 3) * (i + 2) + c * 5 + i * i) % 11 - 5 for c in range(3)] for i in range(n)]
    b_in = [[((seed + 7) * (i + 5) + c * 3 + i * c) % 11 - 5 for c in range(3)] for i in range(n)]
    target = [[0, 0, 0] for _ in range(n)]
    for i in range(n):
        for j in range(n - i):
            prod = amul(a_in[i], b_in[j])
            for c in range(3):
                target[i + j][c] += prod[c]
    for rev in (False, True):
        got = [[0, 0, 0] for _ in range(n)]
        for u, v, w in rows:
            la = [sum(u[i] * a_in[i][c] for i in range(n)) for c in range(3)]
            lb = [sum(v[j] * b_in[j][c] for j in range(n)) for c in range(3)]
            prod = amul(lb, la) if rev else amul(la, lb)
            for k, wk in enumerate(w):
                if wk:
                    for c in range(3):
                        got[k][c] += wk * prod[c]
        require((got != target) == rev, "Nonassociative algebra order test failed")


def order_test(rows, n, seed):
    def inputs(s):
        return [tuple(((i + 3) * (t + 5 + s) * (t + s + 1) + s * i * i + t) % 43 - 9
                      for t in range(9)) for i in range(n)]
    a, b = inputs(seed), inputs(seed + 7)
    if seed == 0:
        a[0] = (0, 1, 0, 0, 0, 0, 0, 0, 0)
        b[0] = (0, 0, 0, 0, 0, 1, 0, 0, 0)
    target = [[0] * 9 for _ in range(n)]
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            k = i + j
            if k < n:
                for t, z in enumerate(mul(x, y)):
                    target[k][t] += z
    pairs = [(linear(u, a), linear(v, b)) for u, v, _ in rows]
    for rev in (False, True):
        products = [mul(y, x) if rev else mul(x, y) for x, y in pairs]
        got = [list(linear([w[k] for _, _, w in rows], products)) for k in range(n)]
        require((got != target) == rev, "Matrix order test failed")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--force-fail", action="store_true")
    args = parser.parse_args()
    tree = ast.parse(Path(__file__).read_bytes())
    floats = sum(isinstance(t, ast.Constant) and type(t.value) is float or
                 isinstance(t, ast.Call) and isinstance(t.func, ast.Name) and t.func.id == "float"
                 for t in ast.walk(tree))
    divs = sum(isinstance(t, ast.Div) for t in ast.walk(tree))
    require(floats == divs == 0, "Arithmetic policy")
    require({x.name for x in (ROOT.joinpath("formulas")).iterdir()} ==
            {f"{m}_r{r}.json" for m, (_, r) in TABLES.items()}, "File inventory")
    require({x.name for x in ROOT.joinpath("lean").iterdir()} ==
            {m + ext for m in TABLES for ext in (".lean", ".roots")}, "Proof inventory")
    bad = cells = entries = pairs = nonassoc_pairs = 0
    for name, (n, r) in TABLES.items():
        rows = read_table(name, n, r)
        if args.force_fail and name == "T09":
            rows[0][2][0] += 1
        errors = tensor(rows, n)
        bad += errors
        cells += n ** 3
        entries += n * r * 3
        if not errors:
            for seed in range(10):
                order_test(rows, n, seed)
                pairs += 1
            for seed in range(30):
                nonassoc_test(rows, n, seed)
                nonassoc_pairs += 1
        height = [max(abs(c) for row in rows for c in row[h]) for h in (0, 2)]
        print(name, "terms", r, "cells", n ** 3, "max_abs_U_W", *height, "residuals", errors)
    print("FloatOps=0 AstDiv=0", "coefficients", entries, "cells", cells,
          "matrix_pairs", pairs, "nonassoc3d_pairs", nonassoc_pairs, "BAD=" + str(bad))
    return int(bad != 0)


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError, SyntaxError, TypeError, KeyError, AttributeError) as error:
        print("BAD=1", error, file=sys.stderr)
        sys.exit(1)
