#import "/lib.typ": *
#show: docs-subchapter.with(..dargs("Fields Produced by Polarized Matter"))
Assuming, disregarding all possible ambiguities of arriving at the obtention hereof, we assume that $va(P)(va(r))$ is pre-specified. The electric potential due to $rho_P$ and $sigma_P$ is given by
$
  phi_P (va(r)) = 1/(4 uppi epsilon_0) integral.triple_V (rho_P (va(r)')) / xi^3 va(xi) dif^3 r' + 1 / (4 uppi epsilon_0) integral.surf_S (sigma_P (va(r)')) / xi^3 va(xi) dif S',
$
and a substitution with @eq:dielectric-polarization-conditions gives
$
  phi_P (va(r)) = -1/(4 uppi epsilon_0) integral.triple_V (divp va(P) (va(r)')) / xi dif^3 r' + 1 / (4 uppi epsilon_0) integral.surf_S (va(P) (va(r)')) / xi dot dif va(S)',\
  va(E)_P (va(r)) = -1/(4 uppi epsilon_0) integral.triple_V (divp va(P) (va(r)')) / xi^3 va(xi) dif^3 r' + 1 / (4 uppi epsilon_0) integral.surf_S dif va(S)' dot (va(P) (va(r)') times.o va(xi)) / xi^3.
$ <eq:dielectric-polarization-potential-electric-fields>
A _uniformly polarized_ sample ($grad times.o va(P) = 0$) simplifies @eq:dielectric-polarization-potential-electric-fields considerably as $divp va(P)(va(r)') = 0$, whence the Divergence Theorem (@thm:divergence) entails
$
  va(E)_P (va(r)) & = 1 / (4 uppi epsilon_0) integral.surf_S dif va(S)' dot (va(P) times.o va(xi)) / xi^3 = 1 / (4 uppi epsilon_0) integral.triple_V divp (va(P) times.o va(xi)) / xi^3 dif^3 r' \
  & = 1 / (4 uppi epsilon_0) integral.triple_V partial'_i [P_i va(xi) / xi^3] dif^3 r' = -1 / (4 uppi epsilon_0) P_i partial_i integral.triple_V va(xi) / xi^3 dif^3 r' \
  & = -1 / (4 uppi epsilon_0) va(P) dot grad integral.triple_V va(xi) / xi^3 dif^3 r' = -(va(P) dot grad) va(cal(E))(va(r)),
$
where $va(cal(E))$ is the electric field due to a unit volume charge distribution supported in $V$.

The Lorentz model allows the consideration of polarized matter as the superposition of point dipoles. This is vastly similar to the processes described in @sec:dipole-layers and the representations thence obtained should explicate the numerous ways wherein the Lorentz model proves to be of enduring value.
