#import "/lib.typ": *
#show: docs-subchapter.with(..dargs("Linear Isotropic Dielectric Matter"))
Our present section will concern the case wherein in consideration of @eq:general-dielectric-polarization-constitutive-relation, $vaa(chi) = vb(chi)^((1))$ is a multiple of $vaa(I)$ and wherein $va(chi)^((n >= 2)) = 0$, whence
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
