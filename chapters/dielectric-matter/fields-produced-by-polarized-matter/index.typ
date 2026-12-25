#import "/lib.typ": *
#show: docs-subchapter.with(..dargs("Fields Produced by Polarized Matter"))
Assuming, disregarding all possible ambiguities of arriving at the obtention hereof, we assume that $va(P)(va(r))$ is pre-specified. The electric potential due to $rho_"P"$ and $sigma_"P"$ is given by
$
  phi_"P" (va(r)) = 1/(4 uppi epsilon_0) integral.triple_V (rho_"P" (va(r)')) / xi^3 va(xi) dif^3 r' + 1 / (4 uppi epsilon_0) integral.surf_S (sigma_"P" (va(r)')) / xi^3 va(xi) dif S',
$
and a substitution with @eq:dielectric-polarization-conditions gives
$
  phi_"P" (va(r)) = -1/(4 uppi epsilon_0) integral.triple_V (divp va(P) (va(r)')) / xi dif^3 r' + 1 / (4 uppi epsilon_0) integral.surf_S (va(P) (va(r)')) / xi dot dif va(S)',\
  va(E)_"P" (va(r)) = -1 / (4 uppi epsilon_0) integral.triple_V (divp va(P) (va(r)')) / xi^3 va(xi) dif^3 r' + 1 / (4 uppi epsilon_0) integral.surf_S dif va(S)' dot (va(P) (va(r)') times.o va(xi)) / xi^3.
$ <eq:dielectric-polarization-potential-electric-fields>
The electric field $va(E)_"P"$ produced by a polarization $va(P)$ is known as the _depolarization field_. A _uniformly polarized_ sample ($grad times.o va(P) = 0$) simplifies @eq:dielectric-polarization-potential-electric-fields considerably as $divp va(P)(va(r)') = 0$, whence the Divergence Theorem (@thm:divergence) entails
$
  va(E)_"P" (va(r)) & = 1 / (4 uppi epsilon_0) integral.surf_S dif va(S)' dot (va(P) times.o va(xi)) / xi^3 = 1 / (4 uppi epsilon_0) integral.triple_V divp (va(P) times.o va(xi)) / xi^3 dif^3 r' \
  & = 1 / (4 uppi epsilon_0) integral.triple_V partial'_i [P_i va(xi) / xi^3] dif^3 r' = -1 / (4 uppi epsilon_0) P_i partial_i integral.triple_V va(xi) / xi^3 dif^3 r' \
  & = -1 / (4 uppi epsilon_0) va(P) dot grad integral.triple_V va(xi) / xi^3 dif^3 r' = -(va(P) dot grad) va(cal(E))(va(r)),
$ <eq:electric-field-polarizability-poissons-method>
where $va(cal(E))$ is the electric field due to a unit volume charge distribution supported in $V$.
#example[
  Determine the electric field due to a sphere of radius $R$ and uniform polarizability $va(P)$.
] <ex:electric-field-potential-sphere-uniform-polarizability>
#solution[to @ex:electric-field-potential-sphere-uniform-polarizability][
  The representation in @eq:electric-field-polarizability-poissons-method and the statement of @thm:spherical-shell entails
  $
    va(E) & = -(va(P) dot grad) va(cal(E))(va(r)) = -(va(P) dot grad) 1 / (3 epsilon_0) min{1, R / s}^3 va(s) \
    & =-va(P) dot grad times.o va(s) / (3 epsilon_0) cases(1&quad"if" s < R\,, R^3 / s^3 &quad"if" s > R) \
    &= -va(P) / (3 epsilon_0) dot cases(grad times.o va(s) &quad"if" s < R\,, R^3 / s^3 grad times.o va(s) + va(s) times.o grad (R / s)^3 &quad"if" s > R),
  $
  whence $grad times.o va(s) = vaa(S)$ and $grad (R / s)^3 = -(3 R^3) / s^5 va(s)$ imply
  $
    va(E) & = -va(P) / (3 epsilon_0) dot cases(vaa(I) &quad"if" s < R\,, R^3 / s^3 vaa(I) - (3 R^3) / s^5 va(s)^(times.o 2) &quad"if" s > R)= cases(- va(P) / (3 epsilon_0) &quad"if" s < R\,, op("vol")("sphere") / (4 uppi epsilon_0) (3 (va(P) dot vu(s))vu(s) - va(P)) / s^3 &quad"if" s > R.) qedhere
  $
]
There is a clear resemblance between the obtained expression and that of @thm:electric-point-dipole-field; where
$
  va(P) = va(p) / (op("vol")("sphere"))
$
is the volume dipole density, we have
$
  va(E) = cases(- 1 / (3 epsilon_0) va(p) / (op("vol")("sphere"))&quad"if" s < R\,, 1 / (4 uppi epsilon_0) (3 (va(p) dot vu(s))vu(s) - va(p)) / s^3 &quad"if" s > R\,)
$
whereby setting $R -> 0^+$ gives
$
  va(E) = - (va(p)) / (3 epsilon_0) delta(s) + pv 1 / (4 uppi epsilon_0) (3 (va(p) dot vu(s))vu(s) - va(p)) / s^3.
$
(The point dipole can be considered the macroscopic limit of a sphere of uniform polarizability.)

The Lorentz model allows the consideration of polarized matter as the superposition of point dipoles. This is vastly similar to the processes described in @sec:dipole-layers and the representations thence obtained should explicate the numerous ways wherein the Lorentz model proves to be of enduring value. (The $va(tau)$ we therein used can be considered as surface polarization densities.)

It has already been verbally established that polarized matter can be considered the superposition of point dipoles; in particular, @ex:electric-field-potential-sphere-uniform-polarizability demonstrates a epitomizing example. It is our present aim to thus generalize; using the Divergence Theorem on @eq:dielectric-polarization-potential-electric-fields we have
$
  phi_"P" &= 1 / (4 uppi epsilon_0) integral.triple_V (divp va(P) / xi - (divp va(P)) / xi) dif^3 r' \
  &= 1 / (4 uppi epsilon_0) integral.triple_V va(P) dot gradp 1 / xi dif^3 r' = -1 / (4 uppi epsilon_0) integral_V (va(P) dif^3 r') dot grad 1 / xi.
$ <eq:dielectric-polarization-superposition-of-dipoles-intermediate>
The potential of a point dipole placed at $va(r)'$ evaluated at $va(r)$ was given in @sec:electric-dipole to be
$
  phi_("dipole at" va(r)') (va(r)) = -1 / (4 uppi epsilon_0) va(p) dot grad 1 / norm(va(r) - va(r)').
$
Thus considering $va(P)$ to be a volume dipole density, we see that @eq:dielectric-polarization-superposition-of-dipoles-intermediate is simply the superposition of point dipole potentials with the dipole moment $dif va(p) = va(P) dif^3 r$. It was previously averred that the Lorentz model was applicable only to a limited subset of real dielectric matter. It is also known that point dipoles are fictitious and appear only as the result a macroscopic limits. But the representation of the polarization fields as the superposition of dipole fields herein is perfectly mathematically valid, demonstrating the validity of his philosophy. Therefore, the conclusions he drew about polarization are nonetheless correct; it remains to determine a better method of obtaining $va(P)$ before the application of further results.

This particular viewpoint of polarization as a dipole density gives rise to an alternate expression (as provided by some authors) for @eq:dielectric-polarization-potential-electric-fields; superposing dipole fields (the expression given in @sec:electric-dipole) gives
$
  va(E)^dagger_"P" (va(r)) = 1 / (4 uppi epsilon_0) integral.triple_V (3 vu(xi)(va(P) dot vu(xi)) - va(P)) / xi^3 dif^3 r'.
$
Herein do we distinguish between this quantity $va(E)^dagger_"P"$ and the quantity $va(E)_"P" = -grad phi_"P"$---this is due to the rather inconvenient fact that $va(E)^dagger_"P"$ diverges for $va(r) in V$---the calculation is perfectly valid for $va(r) in.not V$. This divergence may be accounted for by scooping out a suitable cavity of vanishing size. However it does transpire that the integrated value would depend on the precise shape of the cavity.

Rather fortunately however, the discussions in @sec:singularity-at-the-origin correctly ameliorate this by identifying the necessary cavity as a sphere. With the Cauchy principal value referring to the spherical cavity,
$
  va(E)_"P" (va(r)) &= integral.triple_V [1 / (4 uppi epsilon_0) pv (3 vu(xi)(va(P) dot vu(xi)) - va(P)) / xi^3 - (va(P)) / (3 epsilon_0) delta(va(xi))] dif^3 r' \
  &= 1 / (4 uppi epsilon_0) pv integral.triple_V (3 vu(xi)(va(P) dot vu(xi)) - va(P)) / xi^3 dif^3 r' - (va(P)(va(r))) / (3 epsilon_0).
$ <eq:dielectric-polarization-electric-field-principal-value>
