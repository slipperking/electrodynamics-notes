#import "/lib.typ": *
#show: docs-subsubchapter.with(..dargs("Fields Produced by Linear Isotropic Dielectric Matter"))
Inserting the constitutive relation $va(D) = epsilon va(E)$ (@def:dielectric-constant) into the Gauss equation of Maxwell's Equations (@eq:electric-displacement-field-equations), without the assumption of constant permittivity $epsilon$,
$
  div epsilon va(E) = rho_f ==> epsilon div va(E) + va(E) dot grad epsilon = rho_f.
$ <eq:general-permittivity-electric-field-free-charge-relation>
A general solution to the equation above is generally rather difficult, particularly when $epsilon$ spatially varies in a smooth and non-constant manner, especially in the absence of symmetries.

Therefore, our considerations will be restricted to the cases wherein $epsilon$ is constant within individual regions of space that disjointly union to $RR^3$. Then @eq:general-permittivity-electric-field-free-charge-relation can be simplified to omit the second term (within each such individual region) subject to boundary conditions given in @sec:boundary-conditions-electric-displacement-field. Then in each such region,
$
  epsilon laplacian phi = -rho_f.
$
This will be further explored in @todo.

The constitutive relations $va(P) = epsilon_0 chi va(E)$, in regions wherein $chi$ is constant, imply from $curl va(E) = 0$ that $curl va(P) = 0$, whence @eq:electric-displacement-field-equations implies $curl va(D) = 0$. However this does not simply allow us to elide the first term
$
  va(D)(va(r)) = curl 1 / (4 uppi) integral.triple (curlp va(P)(va(r)')) / xi dV' + grad dots.c,
$
because $curlp va(P)$ is singular at each interface between constituent regions. Express each separate region of uniform permittivity by ${V_k}_k$ and subsequently define $S_k = partial V_k$ (so that the algebraic union of all ${S_k}$ counts each interface twice). At a fixed point on a given interface, provisionally denoting by $va(P)_"above"$ and $va(P)_"below"$ the polarizations on either side of said interface, whereby writing
$ s = s(va(r)) = op("dist")(va(r), "interface") cases(-1&quad "if below"\,, 1&quad "if above") $
to be the signed distance from the surface (with $grad s = vu(n)_"ptn. above"$), we have
$
  va(P) = va(P)_"below" Theta(-s) + va(P)_"above" Theta(s),
$
wherein $Theta$ is the Heaviside function (@sec:heaviside-function). Thence,
$
  curl va(P) &= curl va(P)_"below" Theta(-s) - va(P)_"below" times grad Theta(-s) + curl va(P)_"above" Theta(s) - va(P)_"above" times grad Theta(s) \
  &= grad Theta(-s) times va(P)_"below" + grad Theta(s) times va(P)_"above" #tag[(by $curl va(P)_"above/below" = 0$)] \
  &= Theta'(-s) grad(-s) times va(P)_"below" + Theta'(s) grad s times va(P)_"above" \
  & = delta_S vu(n)_"ptn. above" times [va(P)] = delta_S [va(P)] times vu(n)_"ptn. below".
$
@todo
