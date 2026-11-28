"""Exact certificate checker for the strict bilinear border rank of 5x5 matmul.

Usage: python -B verify.py candidate.json
Each coefficient of U,V,W is a list of rationals in ascending powers of eps.
Rows/columns of A, B and the output AB are flattened in row-major order.
"""
import json
import re
import sys
from pathlib import Path

from sympy import Poly, QQ, Rational, Symbol

EPS = Symbol("eps")
ZERO = Poly(0, EPS, domain=QQ)


def invalid_number(token):
    raise ValueError(f"expected an exact rational, received {token!r}")


def rational(value):
    if type(value) is int:
        return Rational(value)
    if type(value) is str and re.fullmatch(r"-?[0-9]+(?:/[1-9][0-9]*)?", value):
        return Rational(value)
    return invalid_number(value)


def matrix(rows, rank):
    if type(rows) is not list or len(rows) != rank:
        raise ValueError("matrix must have R rows")
    sparse = []
    for row in rows:
        if type(row) is not list or len(row) != 25:
            raise ValueError("matrix must have 25 columns")
        entries = []
        for index, coeffs in enumerate(row):
            if type(coeffs) is not list:
                raise ValueError("polynomial must be a list of rational coefficients")
            coeffs = [rational(x) for x in coeffs]
            poly = Poly.from_list(list(reversed(coeffs)), EPS, domain=QQ)
            if not poly.is_zero:
                entries.append((index, poly))
        sparse.append(entries)
    return sparse


def check_identity(data):
    if type(data) is not dict or set(data) != {"R","d","U","V","W"}:
        raise ValueError("expected R, d, U, V, W")
    rank, degree = data["R"], data["d"]
    if type(rank) is not int or rank < 1 or type(degree) is not int or degree < 0:
        raise ValueError("R must be a positive integer and d a nonnegative integer")
    left, right, output = (matrix(data[name], rank) for name in ("U","V","W"))
    tensor = [ZERO] * (25**3)
    for urow, vrow, wrow in zip(left, right, output):
        for a, u in urow:
            for b, v in vrow:
                uv = u*v
                offset = (25*a+b)*25
                for c, w in wrow:
                    tensor[offset+c] += uv*w

    failures = 0
    first = None
    for a in range(25):
        i,k = divmod(a,5)
        for b in range(25):
            l,j = divmod(b,5)
            for c in range(25):
                value = tensor[(25*a+b)*25+c]
                for power in range(degree+1):
                    expected = int(power==degree and k==l and c==5*i+j)
                    actual = value.nth(power)
                    if actual != expected:
                        failures += 1
                        if first is None:
                            first = (a,b,c,power,actual,expected)
    if failures:
        raise ValueError(f"{failures} coefficient mismatches; first (a,b,c,power,actual,expected)={first}")
    return rank, degree


def main(path):
    data = json.loads(Path(path).read_text(encoding="utf-8"),
                      parse_float=invalid_number, parse_constant=invalid_number)
    rank, degree = check_identity(data)
    if rank > 88:
        raise ValueError(f"identity verified over QQ, but R={rank} exceeds 88")
    print(f"PASS R={rank} d={degree} tensor entries=15625 checked coefficients={15625*(degree+1)}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("Usage: python -B verify.py candidate.json")
    try:
        main(sys.argv[1])
    except (ValueError, OSError) as error:
        sys.exit(str(error))
