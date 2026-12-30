"""Integer-only check of the window implication on page 12 of CCCXL."""
def bounds(u, v, K):
    # Return M*d, a, a+t with a/d <= S(u/v) <= (a+t)/d.
    if K % 2 or K < 2 or u < 0 or v < 1:
        raise ValueError("Use a positive even truncation and a nonnegative shift")
    p = 81*v + u
    x = [1]*64
    a, d, h = 0, 1, 1
    for _ in range(K):
        a, d, h = p*a + v*h*sum(x)**4, p*d, v*h
        x = [i+j+k for i, j, k in zip([0]+x, x, x[1:]+[0])]
    return 64**4*d, a, a + 10*h*sum(x)**4

def check():
    if 10*(3*65**2-4)**4 >= 809*65**8:
        raise ArithmeticError("Path norm bound failed")
    z, lo, hi = bounds(0, 1, 6400)
    if not (45401255*hi < 10**8*z < 45401257*lo):
        raise ArithmeticError("Unshifted threshold enclosure failed")
    print("Integer check passed: 0.45401255 < g_star(64) < 0.45401257")
    z, lo, _ = bounds(1, 300, 2048)
    if not (50*z < 23*lo):
        raise ArithmeticError("Shifted threshold certificate failed")
    print("Integer check passed: 64^4 / S(1/300) < 23/50")
    print("The conditional Wilson window gap itself has not been computed.")

if __name__ == "__main__":
    check()
