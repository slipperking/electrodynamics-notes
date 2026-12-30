#import "/lib.typ": *
#show: docs-subchapter.with(
  ..dargs("Linear Isotropic Dielectric Matter"),
  children: include "fields-produced-by-linear-isotropic-dielectric-matter/index.typ",
)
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
] <def:dielectric-constant>
It may appear rather strange to define so many constants typifying the same relation. This however is due to the fact that they linearly relate slightly different variables: the susceptibility $chi$ describes a relation between $va(E)$ and $va(P)$; the permittivity satisfying $va(D) = epsilon va(E)$ describes a relation between $va(D)$ and $va(P)$; the relative permittivity describes the same constant but as a dimensionless scalar. Experimentally, all three relations apply well to macroscopic spatially-varying fields in a linear isotropic medium.

It is likewise averred that these constants are local properties intrinsic to the material; hence auxiliary dielectric regions, of such shape as may be convenient, may be introduced into the argument, with the same constitutive relations obtaining therein and the constants remaining unchanged.

Through statistical mechanical arguments, it has been ascertained $chi >= 0$ and subsequently $kappa >= 1$. /* A rather drastic simplification of the arguments utilized to attain such a conclusion will be effected. The application of an electric field to the isotropic dielectric separates each superposed negatively and positively charged particle to induce a polarization (such a change is effected to lower the total energy of the dielectric system).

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
                                                                                                            We may restrict our consideration to a dielectric in the shape of a thin needle (describable by an infinitely thin cylinder) whose length is parallel to the polarization. Immediately do we have $sigma_"P" ("lateral") = va(P) dot vu(n) = 0$ and $sigma_"P" ("bases") = va(P) dot vu(n) = plus.minus P$. Assume that the external field and needle are selected insomuch that $div va(P)$ is bounded therein by $M_1$ and that $va(P)$ is bounded by $M_2$ on the bases. Then using @eq:dielectric-polarization-potential-electric-fields,
                                                                                                            $
                                                                                                              E_"P" (va(r)) <= M_1 / (4 uppi epsilon_0) integral.triple dV' / xi^2 + M_2 / (4 uppi epsilon_0) integral.double_"bases" dS' / xi^2 approx 0. #tag[($#[radius] << #[length]$)]
                                                                                                            $
                                                                                                            Therefore,
                                                                                                            $
                                                                                                              epsilon_0 chi integral.triple E_"tot"^2 dV gt.tilde 0 ==> chi >= 0.
                                                                                                            $
                                                                                                            (Although practically, one cannot simply neglect non-electrostatic effects. It is impossible to contrive infinite charge separation or polarization; at a certain point will equilibrium be attained, with the consideration of quantum effects. Moreover, several assumptions and conclusions were used throughout the heuristic derivation. It is rather imperative to consider it a heuristic only, and nothing more.) */
#example[
  A point dipole of moment $va(p)_0$ is placed at the center of a linear isotropic dielectric sphere (with radius $R$) of dielectric constant $kappa$, whence a polarization is induced. Find the total dipole moment of the sphere.
] <ex:induced-dipole-moment-due-to-point-dipole-in-dielectric>
#solution[to @ex:induced-dipole-moment-due-to-point-dipole-in-dielectric][
  By @thm:electric-field-integrated-to-dipole,
  $
    -3 epsilon_0 integral.triple_(r <= R) va(E)_"tot" dV = va(p)_"tot" = va(p)_"P" + va(p)_0 = integral.triple va(P) dV + va(p)_0,
  $
  whereby the constitutive relations give
  $
    va(p)_"tot" = integral.triple va(P) dV + va(p)_0 = epsilon_0 (kappa - 1) integral.triple va(E)_"tot" dV + va(p)_0 = (1 - kappa) / 3 va(p)_"tot" + va(p)_0,\
    va(p)_"tot" = 3 / (2 + kappa) va(p)_0. qedhere
  $
]
In a dielectric with $kappa > 1$, we have $va(p)_"tot" < va(p)_0$, whence a dielectric _screens_ the effect of an embedded dipole.
