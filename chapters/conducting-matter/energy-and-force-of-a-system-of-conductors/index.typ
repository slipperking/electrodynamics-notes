#import "/lib.typ": *
#show: docs-subchapter.with(
  ..dargs("The Energy and Force of a System of Conductors"),
)
It is rather straightforward to calculate the total electrostatic energy of a collection of $N$ conductors due to the equipotential condition. In particular,
$
  U_"E" [sum rho] = 1/2 sum_k integral.triple sigma_k phi_k dif^3 r = 1/2 sum_(k = 1)^N phi_k Q_k.
$ <eq:total-electrostatic-energy-of-a-system-of-conductors>
Adopting the matrices of capacitance and elastance ($vb(C)$ and $vb(S) = vb(P)$), the alternate expressions
$
  U_"E" [sum rho] = 1/2 sum_(i = 1)^N sum_(j = 1)^N C_(i j) phi_i phi_j = 1/2 sum_(i = 1)^N sum_(j = 1)^N P_(i j) Q_i Q_j
$ <eq:total-electrostatic-energy-of-a-system-of-conductors-alternates>
are thence reproduced.

The energy stored in a (two-conductor) capacitor is of particular importance in circuitry. We may proceed via the elastance representation in @eq:total-electrostatic-energy-of-a-system-of-conductors and the results given in @sec:two-conductor-capacitor to obtain the representations
$
  U_"E" ["capacitor"] = 1/2 integral rho phi = 1 /2 Q Delta phi = 1 / 2 C (Delta phi)^2 = Q^2 / (2 C) \
  U_"E" ["capacitor"] = 1/2 Q^2 (S_(1 1) - 2 S_(1 2) + S_(2 2))
$
wherein $C$ is the capacitance. The expression $1 / 2 C (Delta phi)^2$ proves that $C$ must be a nonnegative quantity. The energy of a single conductor in isolation with self-capacitance $C$ is similarly
$
  U_"E" ["conductor"] = 1/2 Q phi = 1/2 C phi^2 = Q^2 / (2C).
$
It has been previously determined the force experienced by a surface charge distribution due to an electric field in @sec:boundary-conditions to be (where the variables have been renamed to better suit our present purposes)
$
  va(f) = sigma / 2 (va(E)_"in" + va(E)_"out")
$
at a point within the surface. Due to its equilibrium state, we must have $va(E)_"in" = 0$. The total force exerted on the conductor, as experienced at its center of mass, is given by
$
  va(F) = integral.surf va(f) dif S = 1/2 integral.surf sigma va(E)_"out" dif S = 1/(2 epsilon_0) integral.surf sigma^2 dif va(S).
$
One may similarly use Maxwell's electric stress tensor to thereto arrive with (writing $va(E)$ for $va(E)_"out"$ for brevity)
$
  va(F) &= integral.surf vaa(T) dot dif va(S) = epsilon_0 integral.surf (va(E)^(times.o 2) - E^2 / 2 vaa(I)) dot dif va(S) = epsilon_0 integral.surf sigma^2 / epsilon_0^2 (vu(n)^(times.o 2) - vaa(I) / 2) dot dif va(S) \
  &= integral.surf sigma^2 / epsilon_0 [vu(n)(vu(n) dot dif va(S)) - (dif va(S))/2] = integral.surf sigma^2 / (2 epsilon_0) dif va(S).
$
The outward reduction $va(f) = vaa(T) dot vu(n) = sigma^2 / (2 epsilon_0) vu(n)$ shows that an outward electric pressure acts on every differential surface element. Hence, the retention of its conducting shape resists this outward pressure by virtue of quantum mechanical forces of cohesion.

The self force of any electrical body must be zero, as first demonstrated in @sec:electrostatics, whereby the integral given for $va(F)$ must vanish for a conductor in isolation. We will provide two ways to determine this quantity.

Consider $N$ conductors with the enclosed charges ${Q_k}$ and centers of mass ${va(r)_k}$ in electrostatic equilibrium. Assuming the centers are fixed, the work required in introducing $dif Q_k$ to the $k$-th conductor---$dif U_"E"$---is given by $phi_k dif Q_k$ (where $phi_k$ is the potential of the equipotential conductor). If the charges are each held fixed but a variation $dif va(r)_k$ is applied to the prescribed center of $k$-th conductor, we must necessarily have $dif U_"E" = -W_k = -va(F)_k dot dif va(r)_k$. Thence we obtain
$
  dif U_"E" = sum_k [phi_k dif Q_k - va(F)_k dot dif va(r)_k].
$ <eq:potential-and-force-of-system-of-conductors>
The total differential writes similarly
$
  dif U_"E" = sum_k [pdv(U_"E", Q_k) dif Q_k + pdv(U_"E", va(r)_k) dot va(r)_k].
$
Thus a comparison of the coefficients of the differentials gives
$
  phi_k = (pdv(U_"E", Q_k))_(va(Q)', vb(r)) wide"and" wide va(F)_k = -(pdv(U_"E", va(r)_k))_(va(Q), vb(r)')
$ <eq:potential-and-force-of-system-of-conductors-charges-held-constant>
wherein the given notation is commonly understood (in physical sciences) to imply a partial differentiation holding the subscripted variables fixed (where $va(Q)$ implies fixing all charges and $va(Q)'$ implies fixing all charges but charge $k$, and likewise for $vb(r), vb(r)'$). The @eq:potential-and-force-of-system-of-conductors-charges-held-constant identifies the electrostatic force of a conductor in a manner _holding the charges constant_ (as explicitly indicated in its subscripts).

A battery is generally understood to supply constant potential. In such a manner, if each of the $N$ conductors were configured in such a way, either through its connection with a constant-voltage battery or by virtue of grounding with a charge reservoir such as the Earth, it would be the potentials that are fixed whilst the charges vary due to energy-lowering charge redistribution. We aim to extract information on the values of $va(F)_k$, to which purpose we perform an operation familiar to those acquainted with thermodynamics---the _Legendre Transformation_, wherein a second quantity is thus defined:
$
  hat(U)_"E" = U_"E" - sum_k phi_k Q_k.
$
The motivation for such an expression is due to our goal to obtain an expression involving differentials of potential in lieu of those of charge, which is effected through the cancellation of terms due to the product rule:
$
  dif hat(U)_"E" & = dif U_E - sum_k [phi_k dif Q_k + Q_k dif phi_k] \
                 & = sum_k [phi_k dif Q_k - va(F)_k dot dif va(r)_k] - sum_k [phi_k dif Q_k + Q_k dif phi_k] \
                 & = -sum_k [Q_k dif phi_k + va(F)_k dot dif va(r)_k]
$
(wherein the expression for $dif U_E$ was substituted from @eq:potential-and-force-of-system-of-conductors). Similarly, the realization of the total differential entails
$
  dif hat(U)_"E" = sum_k [pdv(hat(U)_"E", phi_k) dif phi_k + pdv(hat(U)_"E", va(r)_k) dot va(r)_k],
$
whence we obtain
$
  Q_k = -(pdv(hat(U)_"E", phi_k))_(va(phi)', vb(r)) wide "and" wide va(F)_k = -(pdv(hat(U)_"E", va(r)_k))_(va(phi), vb(r)').
$
A remarkable simplification is possible from @eq:total-electrostatic-energy-of-a-system-of-conductors, which implies
$
  hat(U)_"E" = U_"E" - sum_k phi_k Q_k = 1/2 sum_k phi_k Q_k - sum_k phi_k Q_k = -U_"E".
$
It is therefore possible to write reciprocally
$
  Q_k = (pdv(U_"E", phi_k))_(va(phi)', vb(r)) wide "and" wide va(F)_k = (pdv(U_"E", va(r)_k))_(va(phi), vb(r)').
$ <eq:potential-and-force-of-system-of-conductors-potentials-held-constant>
The two situations, in combination with @eq:total-electrostatic-energy-of-a-system-of-conductors-alternates, give
$
  va(F)_k = 1/2 sum_(i = 1)^N sum_(j = 1)^N Q_i Q_j (pdv(P_(i j), va(r)_k))_(va(Q), vb(r)') = 1/2 sum_(i = 1)^N sum_(j = 1)^N phi_i phi_j (pdv(C_(i j), va(r)_k))_(va(phi), vb(r)').
$
#remark[
  The first two laws of thermodynamics give
  $
    dif U = T dif S - p dif V,
  $
  for a system of fixed amount and composition, wherein $T$ denotes temperature, $S$ denotes entropy, $p$ denotes pressure, and $V$ denotes volume. It confirms that $U$ can be written as a natural function of entropy and volume, wherewith the total differential states
  $
    T = (pdv(U, S))_V wide "and" wide p = -(pdv(U, V))_S.
  $
  A similar transformation writes $F = U - T S$ to obtain
  $
    dif F = T dif S - p dif V - T dif S - S dif T = -[p dif V + S dif T],\
    p = -(pdv(F, V))_T wide "and" wide S = -(pdv(F, T))_V,
  $
  whence the _Helmholtz free energy_ $F$ is a natural function of temperature and volume.
]
