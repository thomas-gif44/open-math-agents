"""Replay the finite claims in README.md with Python 3.10+ and no dependencies."""
from array import array
from collections import defaultdict
from fractions import Fraction
from functools import cache
from math import gcd, isqrt, prod
from pathlib import Path
import json


N = 10_105_358_643_518_998_499_640
CUT = 353
SMOOTH_LIMIT = 730_000
TRIAL_LIMIT = 100_000
DATA = json.loads(Path(__file__).with_name("certificates.json").read_text("utf-8"))
CERTS = {int(p): value for p, value in DATA["certificates"].items()}
FACTORS = {int(k): value for k, value in DATA["factorizations"].items()}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def primes_to(limit):
    sieve = bytearray(b"\x01") * (limit + 1)
    sieve[:2] = b"\x00\x00"
    for p in range(2, isqrt(limit) + 1):
        if sieve[p]:
            sieve[p * p :: p] = bytes((limit - p * p) // p + 1)
    return [p for p in range(2, limit + 1) if sieve[p]]


def check_factorization(value, factors):
    bases = [p for p, _ in factors]
    require(bases == sorted(set(bases)), f"Repeated or unordered factor of {value}")
    require(all(e >= 1 and certified_prime(p) for p, e in factors),
            f"Invalid prime power in {value}")
    require(prod(p**e for p, e in factors) == value, f"Wrong product for {value}")


@cache
def certified_prime(p):
    if p < 1_000_000:
        return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))
    witness, factors = CERTS[p]
    require(all(2 <= q < p for q, _ in factors), f"Invalid certificate recursion at {p}")
    check_factorization(p - 1, factors)
    return pow(witness, p - 1, p) == 1 and all(
        gcd(pow(witness, (p - 1) // q, p) - 1, p) == 1 for q, _ in factors
    )


def fifth_power_divisor_bound(primes):
    # The consecutive ratio of (e+1)^5 / p^e decreases with e.
    ceiling = Fraction(1)
    for p in primes:
        if p >= 32:
            break
        e = 0
        while (e + 2)**5 > p * (e + 1)**5:
            e += 1
        ceiling *= Fraction((e + 1)**5, p**e)
    require(ceiling <= 29**5, "The global divisor bound is too large")
    require(29**5 * N < SMOOTH_LIMIT**5, "The smooth tail is uncovered")
    return ceiling


def check_smooth_shifts(primes):
    # At p^e replace the factor e already present in tau by e+1.
    counts = array("I", [1]) * (SMOOTH_LIMIT + 1)
    for p in primes:
        if p > CUT:
            break
        power, e = p, 1
        while power < N:
            first = N % power or power
            for k in range(first, SMOOTH_LIMIT + 1, power):
                counts[k] = counts[k] // e * (e + 1)
            power *= p
            e += 1
    for k in range(1, SMOOTH_LIMIT + 1):
        require(counts[k] <= k + 2, f"Small-prime violation at {k}")
    for k, factors in FACTORS.items():
        require(counts[k] == prod(e + 1 for p, e in factors if p <= CUT),
                f"Small-prime factorization or sieve mismatch at {k}")


def rough_upper_bound(m, primes):
    result = 1
    for p in primes:
        if m % p:
            continue
        e = 0
        while m % p == 0:
            m //= p
            e += 1
        if p > CUT:
            result *= e + 1
    # Each prime factor of the residual, with multiplicity, exceeds TRIAL_LIMIT.
    while m >= TRIAL_LIMIT + 1:
        m //= TRIAL_LIMIT + 1
        result *= 2
    return result


def check_rough_shifts(primes):
    require((CUT + 1)**9 > N, "The rough tail is uncovered")
    # At most eight rough primes with multiplicity, hence tau <= 256.
    for k in range(1, 254):
        if k in FACTORS:
            upper = prod(e + 1 for p, e in FACTORS[k] if p > CUT)
        else:
            upper = rough_upper_bound(N - k, primes)
        require(upper <= k + 2, f"Large-prime upper bound exceeded at {k}")


def check_crt_model():
    shifts = (1, 2, 3)
    primes = (11, 13, 17, 19)
    period = prod(primes)
    # Integer weights, with p-K choices for the unused residue of each prime.
    model = {(0, 0, 0): 1}
    for p in primes:
        next_model = defaultdict(int)
        for counts, weight in model.items():
            next_model[counts] += (p - len(shifts)) * weight
            for i in range(len(shifts)):
                hit = list(counts)
                hit[i] += 1
                next_model[tuple(hit)] += weight
        model = next_model
    actual = defaultdict(int)
    for t in range(period):
        n = 345 + 2520 * t
        actual[tuple(sum((n-k) % p == 0 for p in primes) for k in shifts)] += 1
    require(actual == model, "Complete-period occupancy laws differ")
    no_hits = sum(w for ys, w in actual.items()
                  if all(2**y <= k + 2 for k, y in zip(shifts, ys)))
    total_hits = sum(w * sum(2**y >= k + 3 for k, y in zip(shifts, ys))
                     for ys, w in model.items())
    clipped_moment = sum(w * min(len(shifts), max(0, 2**ys[0] - 3))
                         for ys, w in model.items())
    require(total_hits == clipped_moment, "The threshold-sum identity failed")
    return no_hits, period


def main():
    require(N == 453_745_992_019_320 + 2_821_742_870_506_560 * 3_581_247,
            "Incorrect progression index")
    require(set(FACTORS) == set(range(1, 31)), "Missing or unexpected shifted factorizations")
    for k, factors in FACTORS.items():
        check_factorization(N - k, factors)
    divisors = {k: prod(e + 1 for _, e in factors) for k, factors in FACTORS.items()}
    require([divisors[k] for k in range(1, 9)] == [2, 4, 4, 6, 4, 8, 8, 20],
            "Wrong first eight divisor counts")
    require(divisors[30] == 128, "Wrong shift-30 count")
    primes = primes_to(TRIAL_LIMIT)
    ceiling = fifth_power_divisor_bound(primes)
    check_smooth_shifts(primes)
    check_rough_shifts(primes)
    no_hits, period = check_crt_model()
    print(f"Endpoint {N} passes the first seven full budgets and fails at k=8 (tau=20).")
    print(f"Both divisor counts split at p={CUT} pass every one of the {N-1} shifts.")
    print(f"Smooth part checked through {SMOOTH_LIMIT}, then tau(m)^5 <= {ceiling} * m.")
    print("Rough part checked through 253, then tau <= 256.")
    print(f"Complete-period test agrees at all {period} residues, with {no_hits} no-hit residues.")


if __name__ == "__main__":
    main()
