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
  $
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
  $
] <eq:dielectric-gauss-law>
Rather understandably, the expressions obtained above may give a _false_ impression that the free charge is the sole contributor to the electric displacement field. We ameliorate all such misconceptions by applying the Helmholtz decomposition (@thm:helmholtz-decomposition and @eq:helmholtz-decomposition-explicit-form-without-surface-terms) to the equations set forth in @eq:electric-displacement-field-equations:
$
  va(D)(va(r)) &= curl 1 / (4 uppi) integral.triple (curlp va(D)(va(r)')) / xi dV' - grad 1 / (4 uppi) integral.triple (divp va(D)(va(r)')) / xi dV' \
  &= curl 1 / (4 uppi) integral.triple (curlp va(P)(va(r)')) / xi dV' - grad 1 / (4 uppi) integral.triple (rho_f (va(r)')) / xi dV',
$
which brings ubiquitous clarity to the fact that $va(D)$ depends on the polarization.
== Boundary Conditions on $va(D)$
