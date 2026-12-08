#import "/lib.typ": *
#show: docs-subchapter.with(
  ..dargs("The Energy of a System of Conductors"),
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

The energy stored in a (two-conductor) capacitor is of particular importance in circuitry. We may proceed via the elastance representation in @eq:total-electrostatic-energy-of-a-system-of-conductors and the results given in @sec:two-conductor-capacitor to obtain
