#import "/lib.typ": *
#show: docs-subchapter.with(..dargs("Linear Isotropic Dielectric Matter"))
Our present section will concern the case wherein in consideration of @eq:general-dielectric-polarization-constitutive-relation, $vaa(chi) = vb(chi)^((1))$ is a multiple of $vaa(I)$ and wherein $vb(chi)^((n >= 2)) = 0$, whence
$
  va(P) = epsilon_0 vaa(chi) dot va(E), wide va(P) = epsilon_0 chi va(E)
$ <eq:linear-isotropic-dielectric-constitutive-relation>
by the isotropy.

Hence do we introduce the following constants:
#definition[Electric Susceptibility][
  For a linear isotropic dielectric, the dimensionless constant $chi$ in the constitutive relation
  $
    va(P) = epsilon_0 chi va(E),
  $
  is known as the _electric susceptibility_.
]
#definition[Electric Permittivity][
  For a linear isotropic dielectric with an electric susceptibility $chi$, define the _electric permittivity_ $epsilon = epsilon_0 (chi + 1)$ so that
  $
    va(P) = (epsilon - epsilon_0) va(E).
  $
]
#definition[Electric Relative Permittivity and the Dielectric Constant][
  Define the _relative permittivity_ $epsilon_"r" = kappa = chi + 1$ (also referred to as the _dielectric constant_) insofar as
  $
    va(P) = epsilon_0 (kappa - 1) va(E).
  $
]
It may appear rather strange to define so many constants typifying the same relation. This however is due to the fact that they linearly relate slightly different variables: the susceptibility $chi$ describes a relation between $va(E)$ and $va(P)$; the permittivity satisfying $va(D) = epsilon va(E)$ describes a relation between $va(D)$ and $va(P)$; the relative permittivity describes the same constant but as a dimensionless scalar. Experimentally, all three relations apply well to macroscopic spatially-varying fields in a linear isotropic medium.

Through statistical mechanical arguments, it has been ascertained $chi >= 0$ and subsequently $kappa >= 1$. We will simplify the arguments utilized to attain such a conclusion. The application of an electric field to the isotropic dielectric separates each superposed negatively and positively charged particle to induce a polarization (such a change is effected to lower the total energy of the dielectric system).

Neglecting quantum mechanical and other non-electrostatic effects, the quantity to be minimized is
$
  U_"E" ["dielectric"; phi_"ext"] = U_"E" ["dielectric"; "(in isolation)"] + V_"E" ["dielectric"; phi_"ext"].
$
The latter term is completely typified by the change in the electrostatic potential energy $Delta V_"E"$ (from before equilibrium is established ($va(P) = 0$) to after the establishment of equilibrium) due to induced dipoles, given by @sec:dipole-potential-energy to be $integral -Delta dif va(p) dot va(E)_"ext"$, (denoting the energy in isolation by $U_"int"$ and the other by $V_"E"$ for brevity)
$
  0 >= Delta U_"tot" = Delta U_"int" + Delta V_"E" = Delta U_"int" + integral -Delta dif va(p) dot va(E)_"ext".
$
The term $U_"int"$ is otherwise equivalent to the equilibrium total energy whensoever $E_"ext" = 0$, while the advanced state can similarly be compared to the total energy of when $E_"ext" = 0$ but when the charges have been moved to a polarized state. Therefore $Delta U_"int" >= 0$ and
$ integral Delta dif va(p) dot va(E)_"ext" = integral.triple va(P) dot va(E)_"ext" dif^3 r >= 0. $
Assuming that $va(P) = epsilon_0 chi va(E)_"tot"$ from linear isotropy (noting importantly that the constitutive relation concerns $E_"tot"$ and not $E_"ext"$),
$
  epsilon_0 chi integral.triple va(E)_"tot" dot (va(E)_"tot" - va(E)_"P") dif^3 r >= 0.
$
#todo[]
#example[
  A point dipole of moment $va(p)_0$ is placed at the center of a linear isotropic dielectric sphere of dielectric constant $kappa$, whence a polarization is induced. Find the total dipole moment of the sphere.
] <ex:induced-dipole-moment-due-to-point-dipole-in-dielectric>
