"""Read the six verifier outputs on stdin and certify each remaining first failure."""
from collections import Counter
from functools import cache
from math import gcd, isqrt, prod
import sys

from sympy import factorint


@cache
def certify_prime(p):
    if p < 10_000:
        if p < 2 or any(p % d == 0 for d in range(2, isqrt(p) + 1)):
            raise ValueError(f"composite factor {p}")
        return
    factors = certified_factorization(p - 1)
    for a in range(2, p):
        if pow(a, p - 1, p) != 1:
            continue
        if all(gcd(pow(a, (p - 1) // q, p) - 1, p) == 1 for q in factors):
            return
    raise ValueError(f"no Lucas primality certificate for {p}")


@cache
def certified_factorization(m):
    factors = {int(q): int(e) for q, e in factorint(m).items()}
    if any(e < 1 for e in factors.values()) or prod(q**e for q, e in factors.items()) != m:
        raise ValueError(f"invalid factorization of {m}")
    for q in factors:
        certify_prime(q)
    return factors


def audit(t):
    n = 12806834040 + 21416915520*t
    for k in range(1, 169):
        factors = certified_factorization(n - k)
        tau = prod(e + 1 for e in factors.values())
        if tau > k + 2:
            return n, k, tau, factors
    raise ValueError(f"passes through shift 168: {t}")


def main():
    totals = Counter()
    seen = set()
    for line in sys.stdin:
        if not line.startswith("unresolved "):
            continue
        t = int(line.split()[1])
        if t in seen:
            raise ValueError(f"duplicate parameter {t}")
        seen.add(t)
        n, k, tau, factors = audit(t)
        totals[k] += 1
        print(t, n, k, tau, factors, flush=True)
    print("first failure counts", sorted(totals.items()), file=sys.stderr)


if __name__ == "__main__":
    main()
