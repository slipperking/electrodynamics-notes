#import "/lib.typ": *
#show: docs-subsubchapter.with(..dargs("Fields Produced by Linear Isotropic Dielectric Matter"))
Inserting the constitutive relation $va(D) = epsilon va(E)$ (@def:dielectric-constant) into the Gauss equation of Maxwell's Equations (@eq:electric-displacement-field-equations), without the assumption of constant permittivity $epsilon$,
$
  div epsilon va(E) = rho_f ==> epsilon div va(E) + va(E) dot grad epsilon = rho_f.
$ <eq:general-permittivity-electric-field-free-charge-relation>
A general solution to the equation above is generally rather difficult, particularly when $epsilon$ spatially varies in a smooth and non-constant manner, especially in the absence of symmetries.

Therefore, our considerations will be restricted to the cases wherein $epsilon$ is constant within individual regions of space that disjointly union to $RR^3$. Then @eq:general-permittivity-electric-field-free-charge-relation can be simplified to omit the second term (within each such individual region) subject to boundary conditions given in @sec:boundary-conditions-electric-displacement-field.
