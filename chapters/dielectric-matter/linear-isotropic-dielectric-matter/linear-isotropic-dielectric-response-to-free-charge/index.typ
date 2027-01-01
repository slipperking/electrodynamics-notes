#import "/lib.typ": *
#show: docs-subsubchapter.with(..dargs("Linear Isotropic Dielectric Response to Free Charge"))
In @ex:induced-dipole-moment-due-to-point-dipole-in-dielectric, it was determined that inserting a point dipole within the center of a (linear isotropic) dielectric sphere resulted in a total dipole moment which was less than the free dipole moment, which is to say that to an extent determined by $kappa$, the effect of the point dipole was screened. Such a point dipole can be understood as an example of free charge in dielectric media. The inserted free charge then induces an electric field which polarizes the dielectric via the constitutive relations.

Assuming momentarily the free charge $rho_f$ to comprise a single point charge, the linear relation determined in @eq:linear-relationship-between-polarization-charge-and-free-charge shows that the corresponding polarization charge occupies the same space as the charge itself. This is a direct consequence of the macroscopic Lorentz averaging: the polarization charge vanishes whensoever off the point charge, yet the nonzero polarization implies the existence of microscopic charge separation. The apparent "neutrality" is because the close juxtaposition of opposite charges are effectively eliminated upon averaging.

The relation @eq:linear-relationship-between-polarization-charge-and-free-charge implies
$
  rho = rho_"P" + rho_f = (1 / kappa - 1) rho_"f" + rho_"f" = rho_"f" / kappa.
$
By electrostatic linearity, if we assume either $rho$ or $rho_f$ to be the sole contributors to $va(E)_rho$ or $va(E)_"in vacuum"$ (respectively), we then have
$
  va(E)_rho = va(E)_"in vacuum" / kappa, wide phi = phi_"in vacuum" / kappa.
$
It is imperative to apprehend the import of the distinction $va(E)_"total" != va(E)_rho$; upon the given dielectric will there accumulate a polarization charge on the boundary ($sigma_"P"$), the effects whereof we have yet to consider in contributing to $va(E)_"total"$. These qualifications shall be expounded upon in @todo.
==== A Parallel-Plate Capacitor with a Separating Dielectric
An application we entertain is the capacitance $C = Q / (Delta phi)$ of a two-conductor plate capacitor (see @thm:capacitance-of-a-parallel-plate-capacitor), but where a dielectric of constant $kappa$ is inserted to fill the space between the plates (and such that each conductor is isolated insofar as the carried charge remains fixed at $Q$).

The conductor surface charge may be apprehended to be fixed free charge $sigma_f$ in the dielectric arrangement. Gauss' Law (@thm:dielectric-gauss-law) implies
$
  Q = integral.double va(D) dot dSv.
$
To simplify the proceedings we will make several approximative assumptions: the uniformity of $sigma_f$ and that of $va(D)$.
