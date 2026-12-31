#import "/lib.typ": *
#show: docs-subchapter.with(..dargs("The Total Electric Field"))
We now transition to a point whereat we include consideration of the _free charge_, which applies to charge not accounted for by the dielectric polarization. Let $rho_f$ denote the pertinent charge density, whence letting $va(E)$ be the total electric field, Gauss' Law (@thm:gauss-law) gives
$
  epsilon_0 div va(E)(va(r)) = rho(va(r)) = rho_f (va(r)) + rho_"P" (va(r)) = rho_f (va(r)) - div va(P) (va(r)),\
  div (epsilon_0 va(E) + va(P)) = rho_f.
$
The quantity whereof the divergence is taken is defined as a separate quantity
#definition[Electric Displacement Field $va(D)$][
  Define the auxiliary _electric displacement field_ $va(D)$ by
  $
    va(D)(va(r)) = epsilon_0 va(E)(va(r)) + va(P)(va(r)),
  $ <eq:electric-displacement-field>
  the SI units whereof are $unit("C / m^2")$.
]
Hence, we obtain the equations
$
  div va(D) = rho_f, \
  curl va(D) = curl va(P) "in electrostatics".
$ <eq:electric-displacement-field-equations>
If $Q_f$ denotes the enclosed free charge, it is common to write the first equation to a form resembling the integral form of Gauss' Law:
#theorem[Gauss' Law][
  $
    Q_f = integral.triple div va(D) dV = integral.surf va(D) dot dSv.
  $ <eq:dielectric-gauss-law>
] <thm:dielectric-gauss-law>
Rather understandably, the expressions obtained above may give a _false_ impression that the free charge is the sole contributor to the electric displacement field. We ameliorate all such misconceptions by applying the Helmholtz decomposition (@thm:helmholtz-decomposition and @eq:helmholtz-decomposition-explicit-form-without-surface-terms) to the equations set forth in @eq:electric-displacement-field-equations:
$
  va(D)(va(r)) &= curl 1 / (4 uppi) integral.triple (curlp va(D)(va(r)')) / xi dV' - grad 1 / (4 uppi) integral.triple (divp va(D)(va(r)')) / xi dV' \
  &= curl 1 / (4 uppi) integral.triple (curlp va(P)(va(r)')) / xi dV' - grad 1 / (4 uppi) integral.triple (rho_f (va(r)')) / xi dV',
$ <eq:electric-displacement-field-helmoltz-decomposition>
which brings ubiquitous clarity to the fact that $va(D)$ depends on the polarization.
=== Boundary Conditions on $va(D)$ <sec:boundary-conditions-electric-displacement-field>
Much similar to the case of @sec:boundary-conditions, at the interface of polarized media it is frequent for charge to accumulate insomuch that a macroscopic limit gives rise to the typification thereof as a surface charge distribution.

Considering such a surface $S$ to be the intersection of $partial R_"above", partial R_"below"$, the results in @sec:boundary-conditions give
$
  [va(E)] = (sigma vu(n)) / epsilon_0.
$
Therefore,
$
  [va(D)] = epsilon_0 [va(E)] + [va(P)] = sigma vu(n) + [va(P)],
$
whence we obtain (by recognizing the definition in @sec:polarization, cf. @eq:dielectric-polarization-conditions)
$
  vu(n) dot [va(D)] = sigma + [vu(n) dot va(P)] &= sigma - vu(n)_"pt. below" dot va(P)_"above" - vu(n)_"pt. above" dot va(P)_"below" \
  &= sigma - sigma_("P due to above") - sigma_("P due to below") \
  &= sigma - sigma_"P" = sigma_f.
$ <eq:dielectric-boundary-conditions-dot-product>
Similarly,
$
  vu(n) times [va(D)] = vu(n) times [epsilon_0 (sigma vu(n)) / epsilon_0 + [va(P)]] = vu(n) times [va(P)].
$ <eq:dielectric-boundary-conditions-cross-product>
=== Constitutive Relations between $va(P)$ and $va(E)$
The polarization itself characterizes the polarization charge $rho_"P", sigma_"P"$. But without additional typification on the behavior of the free charge $rho_f$, the resolution of @eq:electric-displacement-field and @eq:electric-displacement-field-equations is rather ambiguous. In resolving such an ambiguity does one specify the _constitutive relations_ between $va(P)$ and $va(E)$. In particular an electric field _induces_ a polarization.

These relations can practically be quite complex; in particular a _ferroelectric_ will retain a previous polarization even once an electric field has been removed. The treatment of a ferroelectric will not be discussed here. The vast majority of systems unpolarized in the absence of field is described experimentally by
$
  va(P) = sum_(n = 1)^oo epsilon_0 vb(chi)^((n)) limits(dot)^n va(E)^(times.o n),
$
where the quantity $vb(chi)^((n))$ is a rank $n + 1$ tensor (not $n$), subject to a $n$-fold contraction with a $n$-adic tensor $va(E)^(times.o n)$---
$
  va(P) &= sum_(n = 1)^oo epsilon_0 chi_(i_0 dots.c i_n)^((n)) times.o.big_(j = 0)^n vu(e)_i_j limits(dot)^n times.o.big_(j = 1)^n E_j_j vu(e)_j_j \
  &= sum_(n = 1)^oo epsilon_0 chi_(i_0 dots.c i_n)^((n)) vu(e)_i_0 times.o times.o.big_(j = 1)^n vu(e)_i_j limits(dot)^n times.o.big_(j = 1)^n E_j_j vu(e)_j_j \
  &= sum_(n = 1)^oo epsilon_0 chi_(i_0 dots.c i_n)^((n)) vu(e)_i_0 [product_(j = 1)^n E_j_j delta_(i_j j_j)] \
  &= sum_(n = 1)^oo epsilon_0 chi_(i_0 dots.c i_n)^((n)) vu(e)_i_0 product_(j = 1)^n E_i_j,
$
whence
$
  P_i &= sum_(n = 1)^oo epsilon_0 chi_(i_0 dots.c i_n)^((n)) vu(e)_i dot vu(e)_i_0 product_(j = 1)^n E_i_j = sum_(n = 1)^oo epsilon_0 chi_(i dots.c i_n)^((n)) product_(j = 1)^n E_i_j \
  &= epsilon_0 [chi_(i j)^((1)) E_j + chi_(i j k)^((2)) E_j E_k + dots.c].
$ <eq:general-dielectric-polarization-constitutive-relation>
The tensorial nature of each $vb(chi)^((dot))$ implies that the polarization may not (in the general case) transpire to be parallel to the electric field. The general term to describe such a relation is known as _spacial anisotropy_. A direction-preserving constitutive relation is, by contrast, _spatially isotropic_. The presence of higher order terms provides the possibility for nonlinear relations, a phenomenon observed in all matter (notably whensoever the electric field is sufficiently large, whereupon natural limits in polarizability arise).
