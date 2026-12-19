"""Check rational identities for the flat sine bounce in Q(w), where w > 0.

Units set the scalar momentum scale and the time frequency to one. The
dimensionful reduction is also checked in the companion formalization.
Variational arguments and flow existence are outside this algebraic test.
"""
from fractions import Fraction as F


def require(test, label):
    if not test:
        raise ArithmeticError(label)


def trim(p):
    p = list(map(F, p))
    while p and not p[-1]:
        p.pop()
    return tuple(p)


def add(p, q):
    a = list(p) + [F(0)] * max(0, len(q) - len(p))
    for i, b in enumerate(q):
        a[i] += b
    return trim(a)


def mul(p, q):
    a = [F(0)] * (len(p) + len(q) - 1)
    for i, b in enumerate(p):
        for j, c in enumerate(q):
            a[i + j] += b * c
    return trim(a)


def diff(p):
    return trim(i * p[i] for i in range(1, len(p)))


def divide(p, q):
    require(q, "zero polynomial divisor")
    a = [F(0)] * max(0, len(p) - len(q) + 1)
    while len(p) >= len(q):
        i = len(p) - len(q)
        a[i] = p[-1] / q[-1]
        p = add(p, mul((F(0),) * i + (-a[i],), q))
    return trim(a), p


class Rat:
    """Reduced polynomial pair with coefficients in ascending order."""
    def __init__(self, numer, denom=(1,)):
        p, q = trim(numer), trim(denom)
        require(q, "zero denominator")
        a, b = p, q
        while b:
            a, b = b, divide(a, b)[1]
        self.p, rp = divide(p, a)
        self.q, rq = divide(q, a)
        require(not rp and not rq, "polynomial gcd")
        require(mul(self.p, q) == mul(p, self.q), "rational reduction")

    @staticmethod
    def coerce(x):
        return x if isinstance(x, Rat) else Rat((x,))

    def __add__(self, x):
        x = Rat.coerce(x)
        return Rat(add(mul(self.p, x.q), mul(self.q, x.p)), mul(self.q, x.q))

    __radd__ = __add__

    def __neg__(self):
        return Rat(mul((-1,), self.p), self.q)

    def __sub__(self, x):
        return self + (-x)

    def __rsub__(self, x):
        return -self + x

    def __mul__(self, x):
        x = Rat.coerce(x)
        return Rat(mul(self.p, x.p), mul(self.q, x.q))

    __rmul__ = __mul__

    def __truediv__(self, x):
        x = Rat.coerce(x)
        return Rat(mul(self.p, x.q), mul(self.q, x.p))

    def __rtruediv__(self, x):
        return Rat.coerce(x) / self

    def __pow__(self, n):
        require(isinstance(n, int) and n >= 0, "nonnegative integer exponent")
        r = Rat((1,))
        for _ in range(n):
            r = r * self
        return r

    def derivative(self):
        return Rat(add(mul(diff(self.p), self.q),
                       mul(mul((-1,), self.p), diff(self.q))), mul(self.q, self.q))

    def at(self, x):
        def val(p):
            return sum(c * F(x)**i for i, c in enumerate(p))
        return val(self.p) / val(self.q)


def equal(a, b, label):
    a, b = Rat.coerce(a), Rat.coerce(b)
    require(mul(a.p, b.q) == mul(a.q, b.p), label)


def main():
    w = Rat((0, 1))
    r = w**2
    d, x = (w + 1/w)/2, (w - 1/w)/2
    z, u, h = 1/d, 2*w, x/d**2
    A = c = F(1, 2)

    def dot(f):
        return f.derivative() * w / d

    def du(f):
        return f.derivative() / u.derivative()

    equal(d**2, 1 + x**2, "time change")
    equal(dot(x), 1, "proper time")
    equal(dot(z), -h*z, "scalar redshift")
    equal(dot(h), (1-x**2)/d**4, "curvature derivative")
    rho = z**2/2
    equal(h**2, 4*A*rho*(1-rho/c), "Friedmann equation")
    pressure = z*u - h**2/(4*A)
    fp = (z*u + dot(h)/(2*A))/dot(u)
    equal(du(pressure) + h*fp, z, "momentum law")
    equal(fp*dot(u) - dot(h)/(2*A), z*u, "volume momentum rate")
    equal(-h**2/(4*A) + z*u - pressure, 0, "zero energy")
    schur = du(du(pressure)) + h*du(fp) + 2*A*fp**2
    j = r**3 + r**2 + 9*r + 1
    equal(schur, j/(1+r)**3, "Legendre determinant")
    require(all(k >= 0 for k in j.p) and j.p[0] > 0 and j.q == (F(1),),
            "positive coefficients")
    print("PASS   homogeneous equations and nondegenerate Legendre map")

    mass = F(3, 4)/A
    hubble = h/3
    theta = mass*hubble - u*fp/2
    sigma = (-3*mass*hubble**2 + h*(u*fp + u**2*du(fp)/2)
             + u**2*du(du(pressure))/2)
    equal(theta, -2*c*w*schur, "shift constraint regularity")
    kinetic = 3*mass + mass**2*sigma/theta**2
    grad = mass**2*(hubble/theta - dot(theta)/theta**2) - mass
    equal(kinetic, 3*mass/schur, "scalar kinetic term")
    speed = grad/kinetic
    poly = 3 + 60*r - 83*r**2 - 76*r**3 + r**4 - r**6
    equal(speed, poly/(3*(1+r)**3*j), "gradient polynomial")
    equal(du(poly/r)/du(r), -3/r**2-83-152*r+3*r**2-5*r**4, "sign derivative")
    equal(3*r**2 - 5*r**4, F(9, 20)-5*(r**2-F(3, 10))**2, "sign bound")
    require(speed.at(F(1, 2)) > 0 and speed.at(1) == F(-1, 3), "sign change")
    print("PASS   scalar action, unique gradient sign change, bounce speed squared = -1/3")


if __name__ == "__main__":
    main()
