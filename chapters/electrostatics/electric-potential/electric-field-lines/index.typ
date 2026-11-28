#import "/lib.typ": *
#show: docs-subsubchapter.with(..dargs("Electric Field Lines"))
A given electrostatic field $va(E)$ gives rise to an electric potential $phi$---a scalar field. For a given constant $phi_0$, the equation
$
  phi(va(r)) = phi_0
$
yields a class of solutions in $va(r)$, consequently defining a surface wherealong the potential is constant, which is known as an _equipotential surface_. Thus, along any path $va(r)(t)$ between two points $va(r)_1$ and $va(r)_2$ completely embedded therewithin, we must necessarily have
$
  dv(, t) (phi compose va(r)(t)) = 0 ==> grad phi dot dot(va(r)) = 0 ==> va(E) dot dot(va(r)) = 0.
$
Since $dot(va(r)) in T_(va(r)(t))[#[surface]]$, the electric field must be orthogonal to the surface, or
$
  va(E) perp {va(r) : phi(va(r)) = phi_0}.
$
A common method whereby one visualizes an electric field, typically when other methods exhaustively fail, is to draw streamlines of $va(E)$---_electric field lines_---or curves which are tangent to $va(E)$ at every point. Writing $dif va(ell)$ to be the differential line segment along such a field line,
$
  dif va(ell) = lambda va(E) perp {va(r) : phi(va(r)) = phi_0}.
$ <eq:electric-field-lines-general-diff-eq>
Moreover we note two such lines cannot ever intersect at a point with $va(E) != 0$, for otherwise at the given point the electric field would point in different directions. Therefore, electric field lines intersect at such null points.

The determination of the electric field line equations is most generally consequential to @eq:electric-field-lines-general-diff-eq. In consideration of the Cartesian case, we write
$
  va(E) = E_x vu(x) + E_y vu(y) + E_z vu(z), wide dif va(ell) = dx vu(x) + dy vu(y) + dz vu(z),
$
whence equating components gives
$
  dx / E_x = dy / E_y = dz / E_z = lambda ==> dz / dy = E_z / E_y, quad dy / dx = E_y / E_x, quad dx / dz = E_x / E_z.
$ <eq:electric-field-lines-cartesian-diff-eq>
Maxwell, in development hereof, drew the numerical density of field lines to be proportional to $abs(va(E)(va(r)))$, which is to say that the number of electric field lines passing through a surface $S$ should be proportional to the electric flux
$
  Phi_"E" = integral.double_S va(E) dot dif va(S).
$
Such diagrams of electric field lines necessarily represents a three-dimensional vector field on a two-dimensional diagram. However, it is rather inevitable to incur inaccuracies of this density relation in the midst of topological distortions.
#todo()
