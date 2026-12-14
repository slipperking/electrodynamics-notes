#import "/lib.typ": *
#show: docs-subchapter.with(
  ..dargs("The Energy and Force of a System of Conductors"),
)
It is rather straightforward to calculate the total electrostatic energy of a collection of $N$ conductors due to the equipotential condition. In particular,
$
  U_E [sum rho] = 1/2 sum_i integral.triple sigma_i phi_i dif^3 r = 1/2 sum_(k = 1)^N phi_i Q_i.
$
Adopting the matrices of capacitance and elastance ($vb(C)$ and $vb(S) = vb(P)$), the alternate expressions
$
  U_E [sum rho] = 1/2 sum_(i = 1)^N sum_(j = 1)^N C_(i j) phi_i phi_j = 1/2 sum_(i = 1)^N sum_(j = 1)^N P_(i j) Q_i Q_j
$ <eq:total-electrostatic-energy-of-a-system-of-conductors>
are thence reproduced.

The energy stored in a (two-conductor) capacitor is of particular importance in circuitry. We may proceed via the elastance representation in @eq:total-electrostatic-energy-of-a-system-of-conductors and the results given in @sec:two-conductor-capacitor to obtain the representations
$
  U_E ["capacitor"] = 1/2 integral rho phi = 1 /2 Q Delta phi = 1 / 2 C (Delta phi)^2 = Q^2 / (2 C) \
  U_E ["capacitor"] = 1/2 Q^2 (S_(1 1) - 2 S_(1 2) + S_(2 2))
$
wherein $C$ is the capacitance. The expression $1 / 2 C (Delta phi)^2$ proves that $C$ must be a nonnegative quantity. The energy of a single conductor in isolation with self-capacitance $C$ is similarly
$
  U_"E" ["conductor"] = 1/2 Q phi = 1/2 C phi^2 = Q^2 / (2C).
$
It has been previously determined the force experienced by a surface charge distribution due to an electric field in @sec:boundary-conditions, to be (where the variables have been renamed to better suit our present purposes)
$
  va(f) = sigma / 2 (va(E)_"in" + va(E)_"out")
$
at a point within the surface. Due to its equilibrium state, we must have $va(E)_"in" = 0$. The total force exerted on the conductor, as experienced at its center of mass, is given by
$
  va(F) = integral.surf va(f) dif S = 1/2 integral.surf sigma va(E)_"out" dif S = 1/(2 epsilon_0) integral.surf sigma^2 dif va(S).
$
