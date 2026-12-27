"""Exact small checks for the Boolean restoration construction (Python 3.10+).

A logical bit uses two lists of Boolean wires, one for each literal.  A set
wire always certifies that literal.  A nonempty true list is recoverable.
All interior gates are enabled independently with probability a and output
zero when disabled. Only the very last OR uses a biased passive outcome.

The large examples verify bounds and count gates symbolically. They do not
construct an exponentially wide truth table or issue a claim about the
general circuit acceptance problem.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb

A = Q(5, 8)                 # nonconstant gate probability
S = Q(3, 8)                 # target recovered positive probability
R = Q(41, 128)              # *unconditional* probability of constant one at root
DELTA = ETA = Q(1, 384)     # failed-list budget and source error budget
TRIALS = 129
DEN = 1 << 60


def growth(x):
    """An enabled OR over independent children with probability x each."""
    return A * (2*x - x*x)


def floor_probability(x):
    return Q((DEN*x.numerator)//x.denominator, DEN)


def weighted_bits(n):
    for bits in product((0, 1), repeat=n):
        k = sum(bits)
        yield bits, A**k * (1-A)**(n-k)


def check_parameters():
    assert Q(3, 5) < A < Q(2, 3)
    assert Q(1, 3) < S < 2 - 1/A
    assert growth(S) > S and growth(S)/S == Q(65, 64)
    assert Q(2, 3)-S < R < Q(1, 3) and A+R <= 1
    # Integer encodability by fresh fair coins at every gate.
    assert all(v.denominator & (v.denominator-1) == 0
               for v in (A, 1-A, R, 1-A-R))
    # Independent copies of a source with worst-case error 1/3.
    tail = Q(sum(comb(TRIALS, i)*2**(TRIALS-i)
                 for i in range(TRIALS//2+1, TRIALS+1)), 3**TRIALS)
    assert TRIALS % 2 == 1 and tail < ETA
    low, high = R+ETA, R+S*(1-DELTA-ETA)
    assert low < Q(1, 3) and high > Q(2, 3)
    print(f'a={A}, s={S}, r={R}, delta={DELTA}, eta={ETA}')
    print(f'{TRIALS} copies, exact worst-case majority tail < {ETA}')
    print(f'LOW <= {low} < 1/3, HIGH >= {high} > 2/3')


def check_local_gates():
    # Lists of length 2.  For each old tape and each legal nonempty list
    # pattern, enumerate all fresh enable bits for two restoration ORs
    # followed by the requested noisy AND or OR. Complementary rails use
    # the dual operation. No independence of the old lists is assumed.
    cases = 0
    operations = (lambda x,y: x & y, lambda x,y: x | y)
    for x, y, sign, op in product((0,1), repeat=4):
        truth = int(operations[op](x,y) == sign)
        combine = operations[op if sign else 1-op]
        for left, right in product(range(1,4), repeat=2):
            lhs = left if sign == x else 0
            rhs = right if sign == y else 0
            prob = Q(0)
            for (a,b,c), weight in weighted_bits(3):
                u = a & ((lhs & 1) | (lhs >> 1))
                v = b & ((rhs & 1) | (rhs >> 1))
                out = c & combine(u,v)
                assert out <= truth
                prob += weight*out
            assert (prob >= A*S*S if truth else prob == 0)
            cases += 1
    print(f'{cases} conditional dual-rail gate cases, 8 fresh choices each')


def check_shared_list():
    # Two fresh copies of a recovery OR inspect the SAME two input rails.
    # Their inputs have one common success event.  In particular, squaring
    # the unconditional failure probability would give the wrong answer.
    available = 1-(1-A)**2
    root_rules = ((0, R), (1, 1-A-R), (2, A))
    for x in (0,1):
        mean = Q(0)
        for (u,v,c,d), prob in weighted_bits(4):
            one, two = x & u, x & v
            p, q = c & (one | two), d & (one | two)
            for rule, weight in root_rules:
                value = (1, 0, p | q)[rule]
                mean += prob * weight * value
        expected = R + x*A*available**2
        assert mean == expected
        if x:
            assert mean != R + A*(1-(1-A*available)**2)
        print(f'shared input list, x={x}, exact final acceptance {mean}')


def check_scale(n):
    """n counts logical wire lists after amplification, including inputs."""
    # Least power-of-two K found by direct search, no floating point logs.
    k = 1
    while n*(1-A*S*S)**k > DELTA:
        k *= 2
    h = k.bit_length()-1
    # A single live leaf can reach the first root with probability a^h.
    # Iterates of the monotonically increasing g preserve each lower bound.
    bound, rounds = A**h, 0
    # Deterministic growth bound. For x <= S, g(x) >= (65/64)x.
    upper, scale = 0, bound
    while scale < S:
        scale *= growth(S)/S
        upper += 1
    while bound < S and rounds < upper:
        bound = floor_probability(growth(bound))
        rounds += 1
    assert bound >= S and rounds <= upper
    assert (1-A*S*S)**k <= DELTA/n
    # A full recovery tree is 2^rounds replicas of the first tree plus
    # their binary merge. This is a gate count, not an executed simulation.
    restore_gates = (k << rounds) - 1
    assert restore_gates == ((k-1)<<rounds) + (1<<rounds)-1
    print(f'n={n}: K={k}, initial depth={h}, merge depth={rounds}, '
          f'one restoration uses {restore_gates} gates')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O')
    check_parameters()
    check_local_gates()
    check_shared_list()
    for n in (1, 1000, 10**6, 10**12, 10**24):
        check_scale(n)
    print('All restoration checks passed.')
