#import "/lib.typ": *
#show: docs-subsubchapter.with(..dargs("Electric Potential of a Charged Line Segment"))
Herewithin shall we dedicate the entirety of a section to the electric potential due to a straight line segment of length $2 L$ carrying a uniform line charge density $lambda$. The reason hereof is that the results to be extracted will be of particular relevance in the examination of a conducting disk (cf. @sec:electrostatic-induction).

By the cylindrical (azimuthal) symmetry of the potential about said segment, the potential at any point may be uniquely characterized by the scalar values of $r_perp$ (the distance from the observation point to the axis) and of $r_parallel$ (the projection of $va(r)$ onto said axis). As there is no chance for confusion, we shall use $rho$ and $z$ to denote these values. Thus, we may find
$
  phi(va(r) = (rho, z)) = 1 / (4 uppi epsilon_0) integral_(-L)^L (lambda dz') / sqrt(rho^2 + (z' - z)^2).
$
A hyperbolic substitution of
$
  u = (z' - z) / rho, dif u = dz' / rho
$
thence gives
$
  integral_((-L - z) / rho)^((L - z) / rho) (lambda dif u) / (sqrt(1 + u^2)) &= evaluated(lambda op("arsinh")u)_((-L - z) / rho)^((L - z) / rho) = lambda[op("arsinh") (L - z) / rho + op("arsinh") (L + z) / rho] \
  &= lambda ln [((L - z) / rho + sqrt(((L - z) / rho)^2 + 1))((L + z) / rho + sqrt(((L + z) / rho)^2 + 1))] \
  &= lambda ln ((L - z + sqrt((L - z)^2 + rho^2))(L + z + sqrt((L + z)^2 + rho^2))) / ((sqrt((L + z)^2 + rho^2) + L + z)(sqrt((L + z)^2 + rho^2) - L - z)) \
  &= lambda ln (sqrt((L - z)^2 + rho^2) + L - z) / (sqrt((L + z)^2 + rho^2) - L - z).
$
Such a symmetric circle of points $(rho, z)$ may be typified by the distances from the two endpoints $plus.minus L vu(z)$. These distances are precisely the $r_plus.minus = sqrt((L minus.plus z)^2 + rho^2)$. Writing
$
  u = 1/2 (r_+ + r_-), wide t = 1/2 (r_+ - r_-),\
  r_+ = u + t, wide r_- = u - t,\
  u t = 1 / 4 (r_+^2 - r_-^2) = 1/4 [((L - z)^2 + rho^2) - ((L + z)^2 + rho^2)] = -z L
$
we have
$
  phi(va(r)) &= lambda / (4 uppi epsilon_0) ln (r_+ + L - z) / (r_- - L - z) = lambda / (4 uppi epsilon_0) ln (u + t + L + (u t) / L) / (u - t - L + (u t) / L) \
  &= lambda / (4 uppi epsilon_0) ln ((u + L)(1 + t / L)) / ((u - L)(1 + t / L)) = lambda / (4 uppi epsilon_0) ln (u + L) / (u - L),
$
which is independent of $t$. Therefore the equipotential surfaces of $-grad phi$, occurring whensoever $phi$ is constant for some given restriction of $(u, t)$, are simply the set of points of constant $u$, which is to say
$
  1/2 (r_+ + r_-) = "constant",
$
where for a fixed azimuthal angle, we hence obtain the precise equation of an ellipse with foci at the endpoints $plus.minus L vu(z)$. Lifting the azimuthal restriction gives rise to a prolate spheroid with semi-major axis $u$ semi-minor axis $sqrt(u^2 - L^2)$.
