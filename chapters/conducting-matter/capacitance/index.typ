#import "/lib.typ": *
#show: docs-subchapter.with(
  ..dargs("Capacitance"),
)
The concept shall we introduce, or _capacitance_, gives a quantitative measure of the capacity of a _conductor_ to store charge, which can be considered both in isolation and in the presence of other conductors.

Consider an _isolated_ conductor whose region is $Omega$ with surface $S = partial Omega$. As the entirety of the conductor is an equipotential (due to Thomson's Theorem), for some $phi_0$, whensoever $va(r) in Omega$ do we have $phi(va(r)) = V$. Writing $phi = V tilde(phi)$, Gauss' Law (@eq:gauss-law-integral) thence gives
$
  Q = epsilon_0 integral.triple_Omega div va(E) dif^3 r = -V epsilon_0 integral.surf_S grad tilde(phi)("ext") dot dif va(S).
$

The quantity on the right can be essentially understood to be purely geometric---indeed, with the normalization of $phi$, the surface integral is solely in length units and is made independent of the total charge $Q$ and the equipotential constant. Thus we define
#definition[Self-Capacitance][
  For a perfect conductor in isolation, its _self-capacitance_ is defined by
  $
    Q / V = -epsilon_0 integral.surf_S grad tilde(phi)("ext") dot dif va(S).
  $
  The SI unit for capacitance is the _farad_, equivalently given by $qty(1, "F") = qty(1, "C / V") = qty(1, "s^4 A^2 / m^2 / kg")$.
]
The potential of a conducting sphere of radius $R$ in the exterior was given to be
$
  phi(r) = Q / (4 uppi epsilon_0 r),
$
whence
$
  C_"sphere" = 4 uppi epsilon_0 R = epsilon_0 sqrt(4 uppi A),
$
where $A$ is the surface area of the sphere. The self-capacitance of an origin-centered conducting disk of radius $R$ is given by @ex:electric-charged-conducting-disk to give
$
  C_"disk" = Q / (Q \/ 8 epsilon_0 R) = 8 epsilon_0 R.
$
Indeed, the approximation
$
  C tilde.eq epsilon_0 sqrt(4 uppi A)
$
transpires to be of great approximative success.

The Earth is commonly treated as a spherical conductor with large self-capacitance. Of course this is at best an approximation as the Earth itself has a nonuniform composition with varying degrees of conductivity. In particular, $C = 4 uppi epsilon_0 R$ permits the assumption $C_plus.o -> oo$, and due to assumed finiteness of $Q$ due to lightning activity may we thereby assume
$
  V_plus.o = Q_plus.o / (4 uppi epsilon_0 R) -> 0.
$
In practical terms, the Earth serves as a near-infinite _charge reservoir_. Increasing $Q$ by a small amount will not noticeably change $V_plus.o$ as $R -> oo (R_plus.o)$. A charged conductor can thus be "_grounded_" by connecting a thin wire betwixt itself and the Earth; the charge will spontaneously redistribute until equilibrium, whereupon the potential will be constant by Thomson's Theorem. By the previous averment, this potential remains effectively zero. Moreover, a grounded neutral conductor may be able to "draw in" charge from the ground whensoever another charge $q$ is brought nearby. The nearby charge gives rise to a nonzero potential in the conductor, and a consequent charge redistribution, lowering the electrostatic energy of the conductor-wire-ground system until the potential within the conductor is rendered constant, which by our previous assertion is zero.

We may now consider the situation comprising $N$ conductors with total charges $Q_n$ and conducting potentials $phi_n$ ($1 <= n <= N$).
