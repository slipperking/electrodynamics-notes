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
$ <eq:total-electrostatic-energy-of-a-capacitor>
wherein $C$ is the capacitance. The expression $1 / 2 C (Delta phi)^2$ proves that $C$ must be a nonnegative quantity. The energy of a single conductor in isolation with self-capacitance $C$ is similarly
$
  U_"E" ["conductor"] = 1/2 Q phi = 1/2 C phi^2 = Q^2 / (2C).
$
The use of energy gives a concise resolution to the substantiation behind the approximation in @thm:capacitance-of-a-parallel-plate-capacitor:
#proof[of @thm:capacitance-of-a-parallel-plate-capacitor][
  Without loss of generality assume the conducting plate of $-Q$ to be embedded within ${z = 0}$ and likewise that of $Q$ to be embedded within ${z = d}$. @eq:total-electrostatic-energy-of-a-capacitor and @eq:electrostatic-field-energy entail that
  $
    U_"E" = 1 / 2 C (Delta phi)^2 = epsilon_0 / 2 integral.triple_(RR^3) E^2 dV >= epsilon_0 / 2 integral.triple_(S times [0,d]) E_z^2 dV = epsilon_0 / 2 integral.double_S dx dy integral_0^d E_z (x,y,z)^2 dz.
  $
  The Cauchy--Schwarz theorem (see @slipperking2025complexanalysis, and in particular Hilbert Spaces) entails
  $
    abs(Delta phi) = abs(integral_0^d E_z dz) = abs(chev(E_z, 1)) <= norm(E_z) norm(1) = sqrt(integral_0^d E_z^2 dz) sqrt(integral_0^d dz),\
    integral_0^d E_z^2 dz >= (Delta phi)^2 / d,
  $
  whereby
  $
    1 / 2 C (Delta phi)^2 >= epsilon_0 / 2 (Delta phi)^2 / d A ==> C >= (epsilon_0 A) / d.
  $
  Now we consider the _heuristic_ effect of $d << sqrt(A)$. The results in @ex:electric-field-of-two-parallel-planes give rise to a constant electric field of strength $(Delta phi) / d$ between two infinite conducting planes of opposite charge. Because the aforementioned is equivalent (aside from a scaling, which preserves the linearity of $phi$) to $d << sqrt(A)$, we may assume here that $(Delta phi) / d approx E approx sigma / epsilon_0$. Then applying $integral.double_(S times {0}) dS$ implies
  $
    (A Delta phi) / d approx Q / epsilon_0 ==> C approx (epsilon_0 A) / d. qedhere
  $
]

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
The force expression may seem rather antithetical to the general averment $va(F) = -grad U$. The reason behind the lack of additional signage is later explained.

The two situations, in combination with @eq:total-electrostatic-energy-of-a-system-of-conductors-alternates, give
$
  va(F)_k = 1/2 sum_(i = 1)^N sum_(j = 1)^N Q_i Q_j (pdv(P_(i j), va(r)_k))_(va(Q), vb(r)') = 1/2 sum_(i = 1)^N sum_(j = 1)^N phi_i phi_j (pdv(C_(i j), va(r)_k))_(va(phi), vb(r)').
$ <eq:force-of-system-of-conductors-potentials-held-constant-capacitance>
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
=== The Difference between $U_"E"$ and $hat(U)_"E"$
It is our present intention to give light to a second rather crucial distinctions between the fixing of $va(Q)$ and that of $va(phi)$; consider a configuration where each conductor is either grounded or otherwise conductively attached to a charge reservoir, whereupon if we were to proceed from @eq:force-of-system-of-conductors-potentials-held-constant-capacitance whilst bogusly assuming $va(F)_k attach(=, t: ?) -pdv(U_"E", va(r)_k)$, we would obtain
$
  va(F)_k attach(=, t: ?) -pdv(U_"E", va(r)_k) = -pdv(, va(r)_k) [1/2 sum_i sum_j phi_i phi_j C_(i j)] = -1/2 sum_(i = 1)^N sum_(j = 1)^N phi_i phi_j pdv(C_(i j), va(r)_k),
$
which is the precise opposite quantity averred from the capacitance representation in @eq:total-electrostatic-energy-of-a-system-of-conductors-alternates. We found in @eq:potential-and-force-of-system-of-conductors-potentials-held-constant that the correct quantity to differentiate was $hat(U)_"E"$.

The fundamental issue of the aforementioned calculation $va(F) = -pdv(U_"E", va(r))$ is that the incorrect variables being held constant renders a misinterpretation of the energy of the system. The representation @eq:force-of-system-of-conductors-potentials-held-constant-capacitance assumes conductors in isolation, whereas their affixations to charge reservoirs enjoins that electrostatic effects due to transfer with reservoirs are being performed externally. Rather, the derived force $va(F)_k$ must take into account the potential of a system involving the reservoirs themselves.

Consider $N$ conductors each connected to batteries $B_k$ insomuch that their potentials are each fixed at $phi_k$. In electrostatic equilibrium, the combined effects of other conductors exert a force $va(F)_k$ on the $k$-the conductor. Apply a quasi-static virtual displacement $delta va(r)_k$ to the center of mass of the $k$-th conductor, whereupon the enclosed charges on each conductor $Q_k$ each virtually change by a value of $delta Q_k$. Enlarge the considered system to encapsulate the batteries, whence
$
  delta E_"sys" = va(F)_k dot delta va(r)_k + delta U_"E" + delta E_"battery"
$
from the conservation of energy. Alternatively, we may write
$
  delta K + delta U_"tot" = W_"req. to move"
$
(where $W$ is the work required to quasi-statically move $va(r)_k$ against the electrostatic force $va(F)_k$, given by $-va(F)_k dot delta va(r)_k$). Quasi-staticity entails $delta K = 0 = K$. In either case the relation holds. Using the latter of @eq:potential-and-force-of-system-of-conductors-potentials-held-constant, we must have
$
  va(F)_k dot delta va(r)_k = -delta hat(U)_"E",\
  delta hat(U)_"E" = delta U_"E" + delta U_"battery" = 1/2 sum_i phi_i delta Q_i + delta U_"battery"
$
by @eq:total-electrostatic-energy-of-a-system-of-conductors. Moreover, $delta E_"battery" = -W_"battery"$ is the work required to maintain constant potential, or the work to supply $delta Q_i$ for each $i$ to the $i$-th conductor:
$
  delta E_"battery" & = -W_"battery" = -sum_i delta Q_i #[[$Delta phi$ from $phi = 0$ end of battery to equipotential]] \
                    & = -sum_i delta Q_i phi_i,
$
which confirms that
$
  delta hat(U)_"E" = -1/2 sum_i delta Q_i phi_i.
$
We do aver that $hat(U)_"E"$ is the natural quantity to use in consideration of fixed potential configurations.

With all these averred differences between the fixed-charge and fixed-potential system, it may be become rather unintuitive that fixing different quantities and displacing $va(r)_k$ results in the different force expression in @eq:potential-and-force-of-system-of-conductors-charges-held-constant and @eq:potential-and-force-of-system-of-conductors-potentials-held-constant. It may appear that the force switches direction depending on the quantity to be held fixed. However, the virtual displacement we applied were imagined and not real; the force experienced at a given moment is dependent on the charges and potentials at a given instant, not on the ensuing moment or procession. It is the two seemingly similar derivatives that differ in purport based on the quantity to be held fixed during the virtual differentiation. This is also the reason wherefor herein and in thermodynamics does one render so explicit the variables to be held fixed (via subscripting).

We may apply the presently determined results to a two-conductor capacitor the capacitance whereof we denote by $C$. The results here will demonstrate that the two methods of determining $va(F)$ are indeed equivalent. Expressing $U_"E"$ as a natural function of position and charge (fixing charge), the results of @eq:total-electrostatic-energy-of-a-capacitor imply
$
  va(F)_1 = -pdv(U_"E", va(r)_1) = -pdv(, va(r)_k) Q^2 / (2 C) = U_"E" / C pdv(C, va(r)_k),
$
whereas fixing potential implies
$
  va(F)_1 = pdv(U_"E", va(r)_1) = pdv(, va(r)_1) [1/2 C (Delta phi)^2] = 1/2 (Delta phi)^2 pdv(C, va(r)_1) = U_"E" / C pdv(C, va(r)_1),
$
(the exact same).
