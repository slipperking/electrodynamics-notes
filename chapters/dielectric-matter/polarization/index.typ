#import "/lib.typ": *
#show: docs-subchapter.with(
  ..dargs("Polarization"),
)
_Polarization_ describes the internal charge arrangement occurring in the presence of an external field, characterized macroscopically by a microscopic separation of opposite _bound_ charges within otherwise electrically neutral matter. It also describes the function $va(P)(va(r))$ characterizing this arrangement. We first specify the source of $va(E)_"ext"$ in @eq:dielectric-total-field-decomposition by $rho_f$, known historically as the _free charge_. The source of $va(E)_"self"$ is known the _bound charge_, or the _polarization charge_ and is denoted by $rho_"P"$. The total charge density is then
$
  rho(va(r)) = rho_f (va(r)) + rho_"P" (va(r)).
$
We shall now introduce $va(P)$. The polarization charge density of a neutral dielectric with volume $V$, surface $S$, can be macroscopically characterized by a volume part $rho_"P"$ and a surface part $sigma_"P"$ satisfying
$
  integral.triple_V rho_"P" (va(r)) dif^3 r + integral.surf_S sigma_"P" (va(r)) dif S = 0.
$
Under the influence of some nonzero $E_"ext"$, positive charges and negative charges rearrange themselves by the macroscopic Coulumb force $rho_"P" va(E)_"tot"$, simultaneously subject to chemical forces and other effects, until equilibrium is reestablished, whereupon the relation above continues to hold. The neutral dielectric satisfies the above by finding a suitable $va(P)$ such that
$
              rho_"P" (va(r)) = -div va(P)(va(r)) wide &&      wide va(r) in V \
  sigma_"P" (va(r)_S) = va(P) (va(r)_S) dot vu(n) wide &&    wide va(r)_S in S \
                                 va(P)(va(r)) = 0 wide && wide va(r) in.not V,
$ <eq:dielectric-polarization-conditions>
so that
$
  integral.triple_V rho_"P" dif^3 r + integral.surf_S sigma_"P" dif S = integral.triple_V -div va(P) dif^3 r + integral.surf_S va(P) dot dif va(S) = 0
$
by the Divergence theorem (@thm:divergence). (Note that fixed $rho_"P"$ and $sigma_"P"$ will not uniquely determine @eq:dielectric-polarization-conditions.)
#remark[
  We claim $va(P) = 0$ whensoever outside $V$, as matter is not present outside $V$. This jump in the values attained by $va(P)$ allows for a distributional consideration wherein the surface density is incorporated in the volume charge density. To illustrate our intended meaning, permit the consideration of
  $
    va(P) (va(r)) = cases(
      va(P)_0 (va(r)) & quad "if" z > 0\,,
      0 & quad"if" z<0
    ) = va(P)_0 Theta(z)
  $
  (wherein $Theta$ is the Heaviside distribution). Then we have by definition
  $
    rho_"P" = -div va(P) = -div va(P)_0 Theta(z) - va(P)_0 dot grad Theta(z)= -div va(P)_0 Theta(z) - va(P)_0 dot delta(z) vu(z).
  $
  The first term is the effective (and non-singular) charge density. The second term is the effective surface charge density. Thus in many works of physical literature will one make use of $rho_"P"$ as the sole distributional typification of the polarization charge. We will however make use of the separation characterizing $rho_"P"$ and $sigma_"P"$ as _effective densities_, much similar to in @sec:dipole-layers, for the ease in its explicitness.
]
One may consider the computation (wherein have we used $va(P) = va(P) dot vaa(I) = va(P) dot (grad times.o va(s))$)
$
  integral.triple_V va(P) dif^3 r &= integral.triple_V div (va(P) times.o va(s)) dif^3 r - integral.triple_V (div va(P)) va(s) dif^3 r \
  &= integral.surf_S dif va(S) dot (va(P) times.o va(s)) - integral.triple_V (div va(P)) va(s) dif^3 r = integral.surf_S sigma_"P" (va(r)) va(s) dif S + integral.triple_V rho_"P" (va(r)) va(s) dif^3 r = va(p),
$
thus the integral of the polarization is the dipole moment of a dielectric. Further, following the Lorentz model, the polarization is microscopically identifiable as a measure _electric dipole moment volume density_ (much similar $va(tau)$ being a electric dipole moment surface density); mathematically,
#definition[Lorentz Model][
  For a microscopic cell $Omega$ at $va(r)$,
  $
    va(P)(va(r)) = 1 / (op("vol")Omega) integral.triple_Omega rho_"micro" (va(r)') va(xi) dif^3 r'.
  $
]
The macroscopic limit of $Omega$ replaces the entire dielectric with a continuous distribution of point dipoles.

The given model above proves to be of intuitive veracity. With respect to practicality however, it is averred to be a rather poor approximation of true polarization. In part, this is due to the rapid fluctuations and perceived singularities at a microscopic level, which collectively render the selection of $Omega$ impossible without introducing ambiguity. Examples are provided in @todo, where the choice of different cells can give rise to oppositely directed $va(P)$. More potently, it does not render into consideration the "bond charges" unavoidable at the boundary of cells and whensoever chemical bonding is important.

More recently in history was an unambiguous typification of polarization introduced, which abandons the Lorentz model. We first take inspiration from what the former attempts. For a finite neutral sample containing charges $q_i$ at time-varying positions $va(r)_i$, the total dipole moment is
$
  va(p)(t) = sum_i q_i va(r)_i (t),
$
whence letting $va(j) = va(j)_"micro"$ denote the _microscopic_ current density (the calculation whereof typically relies on quantum methods),
$
  dv(va(p), t) = sum_i q_i va(v)_i (t) = integral.triple_Omega va(j)(va(r), t) dif^3 r.
$
Identifying a sample volume $Omega$ and $va(P) = va(p) / (op("vol") Omega)$, we obtain
$
  dv(va(P), t) = chev(va(j)(t)) ==> Delta va(P) = integral_(t_"init")^(t_"final") chev(va(j)(t)) dt.
$
It is convenient to treat $t = -oo$ as a state wherein the material is entirely unpolarized and increases to its final polarization state as $t -> oo$. Therefore as stationary quantum-electrical equilibrium is reached, $va(j)(oo) = 0$, whence thus it is appropriate to write
$
  va(P) = integral_(-oo)^oo chev(va(j)(t)) dt = 1 / (op("vol") Omega) integral.triple_Omega integral_(-oo)^oo va(j)_"micro" (va(r), t) dt dif^3 r.
$
Where we consider $Omega = Omega_va(r)$ to be a small Lorentz cell about $va(r)$,
#definition[
  $
    va(P)(va(r)) = 1 / (op("vol") Omega) integral.triple_Omega integral_(-oo)^oo va(j)_"micro" (va(r)', t) dt dif^3 r'.
  $
]
The definition provided above is considered to be most accurate by experimental identification with the induced charge densities. Commonly is it used in verification of the Lorentz model. It may appear rather unclear where the differences appear between the two models. It is in fact due to a rather obscure boundary term if we attempt to forsake the microscopic charge density for the current density in the Lorentz model:
$
  dv(, t) va(P)_"Lorentz" (va(r)) = 1 / (op("vol") Omega) integral.triple_Omega dv(rho_"micro", t) (va(r)') va(xi) dif^3 r',
$
wherein if we apply the microscopic continuity equation (@eq:charge-continuity),
$
  dv(, t) va(P)_"Lorentz" (va(r)) & = -1 / (op("vol") Omega) integral.triple_Omega divp va(j)(va(r)', t) va(xi) dif^3 r',
$
whereby tensorial Divergence Theorem allows the reduction thereof into two integrals:
$
  dv(, t) va(P)_"Lorentz" (va(r)) &= -1 / (op("vol") Omega) integral.triple_Omega [divp (va(j)(va(r)', t) times.o va(xi)) - va(j)(va(r)', t) dot gradp times.o va(xi)] dif^3 r' \
  &= 1 / (op("vol") Omega) [integral.triple_Omega va(j)(va(r)', t) dot gradp times.o va(xi) dif^3 r' - integral.surf_(partial Omega) dSv' dot (va(j)(va(r)', t) times.o va(xi))] \
  &= 1 / (op("vol") Omega) [integral.triple_Omega va(j)(va(r)', t) dif^3 r' - integral.surf_(partial Omega) va(xi) (va(j)(va(r)', t) dot dSv')] \
  va(P)_"Lorentz" &= va(P)_"modern" - 1 / (op("vol") Omega) integral_(-oo)^oo integral.surf_(partial Omega) va(xi) (va(j)(va(r)', t) dot dSv') dt.
$
This is to say that the Lorentz polarization model does not take into full account the contribution of polarization due to current flowing _between_ adjacent Lorentz cells ($va(j) dot vu(n)$ corresponds to the current density flux). However it does transpire, as we will substantiate in the proceeding section, that once the polarization has been correctly obtained, through whatever auxiliary means, the Lorentz interpretation as a volumetric dipole density does prove to be of mathematical veracity.
