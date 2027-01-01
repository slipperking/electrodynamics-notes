#import "/lib.typ": *
#import "/build/visual-output/two-conductor-capacitor/lib.typ": *
#show: docs-subchapter.with(..dargs("The Two-Conductor Capacitor"))

#figure-wrapper[
  #figure(
    canvas(
      // debug-show: true,
      {
        import cetz.draw: *

        for curve in capacitor-field-curves {
          line(..curve, stroke: 0.65pt + black, mark: (end: arrow-populate(1, offset01: 0.52)))
        }
        for boundary in (capacitor-positive-boundary, capacitor-negative-boundary) {
          line(..boundary, close: true, fill: white, stroke: 0.9pt + black)
        }
        content((-2.2, 0), math-rect($+Q$))
        content((2.1, 0), math-rect($-Q$))
      },
    ),
    caption: [Two pictured conductors carry the opposite charges $plus.minus Q$ to form a two-conductor capacitor.],
  ) <fig:general-capacitor>
]

The _capacitor_ describes an arrangement involving two conductors of opposite charge $plus.minus Q$ placed in close proximity. Such a configuration is given in @fig:general-capacitor. The capacitance matrix thus typifying satisfies
$
  Q(vu(e)_1 - vu(e)_2) = va(Q) = vb(C) va(phi), wide va(phi) = vb(C)^(-1) va(Q).
$
The inverse matrix described by $vb(S) = vb(P) = vb(C)^(-1)$ is known as the _elastance_ matrix, whose elements are the _coefficients of potential_ (also the _elastance coefficients_). In this two-conductor arrangement,
$
  vb(S) = (op("adj") vb(C)) / (det vb(C)) = 1 / (C_(1 1) C_(2 2) - C_(1 2)^2) mat(C_(2 2), -C_(1 2); -C_(2 1), C_(1 1)),
$
whence (using $C_(1 2) = C_(2 1)$)
$
  phi_1 = S_(1 i) Q_i = (C_(2 2) + C_(1 2)) / (C_(1 1) C_(2 2) - C_(1 2)^2) Q, wide
  phi_2 = S_(2 i) Q_i = -(C_(2 1) + C_(1 1)) / (C_(1 1) C_(2 2) - C_(1 2)^2) Q,
$ <eq:two-conductor-capacitance-potentials-in-terms-of-matrix>
from which we define a purely geometric constant to typify the capacitor, known as the _capacitance_ (this word is slightly overloaded), the terminology whereof has differed throughout history: older literature refers to such a characterization by the _capacity_ of a _condenser_ (as it condenses vast amounts of opposite charge into a close proximity). Indeed, terminology resembling "condenser" is still used in many other languages.
#definition[The Capacitance of a Capacitor][
  For a two-conductor capacitor, the _capacitance_ is the positive quantity defined by
  $
    C = Q / (Delta phi),
  $
  where $Delta phi$ is the potential difference between the two capacitor conductors.
]
The capacitance is dependent only on the geometric arrangement of the conductors, as it can be written in terms of the capacitance matrix only:
$
  C = Q / (Delta phi) = (C_(1 1) C_(2 2) - C_(1 2)^2) / (C_(2 2) + 2 C_(1 2) + C_(1 1)) = (det vb(C)) / (op("sum") vb(C))
$ <eq:capacitor-capacitance-in-terms-of-matrix>
(wherein we have used @eq:two-conductor-capacitance-potentials-in-terms-of-matrix). (We provide the last form to serve as a mnemonic aid.) Notably, when the mutual capacitance $C_(1 2)$ is sufficiently small, which is to say
$
  pdv(Q_1, phi_2) = pdv(Q_2, phi_1) << pdv(Q_1, phi_1), pdv(Q_2, phi_2),
$
or whensoever the two conductors are sufficiently weakly coupled so that their induced charge depends almost entirely on its own potential and not that of the other, @eq:capacitor-capacitance-in-terms-of-matrix gives
$
  C approx (C_(11) C_(22)) / (C_11 + C_(22)) = 1 / (1 / C_(22) + 1 / C_(11)) ==> 1 / C approx 1 / C_(22) + 1 / C_(11).
$
When the mutual capacitance is negligible, then the self-capacitance coefficients $C_(i i)$ reduce precisely to the self-capacitances in isolation given in @sec:capacitance.

For a surface $S$ enclosing the conductor of positive charge, the general capacitance of a two-conductor capacitor is given by
$
  C = Q / (phi_1 - phi_2) = (epsilon_0 integral.surf_S va(E) dot dif va(S)) / (integral_("cond." 1)^("cond." 2) va(E) dot dif va(ell)).
$
Perhaps the most ubiquitous example of a two-conductor capacitor is the capacitor formed by two flat parallel plates of area $A$ separated by a distance $d$. Near the edges of a the plates will one observe _fringing effects_, which are generally negligible when $d << sqrt(A)$.
#theorem[Capacitance of a Parallel Plate Capacitor][
  The capacitance of a (perfectly aligned) parallel plate capacitor of area $A$ and distance $d$, whensoever $d << sqrt(A)$, is approximated by
  $
    C approx (epsilon_0 A) / d
  $
  when sufficiently far from the boundary, whereupon fringing effects are negligible. In consideration of fringing effects, the aforementioned _under-approximates_ the capacitance.
] <thm:capacitance-of-a-parallel-plate-capacitor>
The (somewhat heuristic) proof hereof shall be deferred to @sec:energy-and-force-of-a-system-of-conductors.

Earth's self-capacitance is estimated (by @eq:self-capacitance-of-a-sphere) to be approximately $qty("710", "uF")$. Yet humans are able to create ultracapacitors with capacitances up to some $qty("12000", "F")$. The two describe somewhat different quantities but does shines light on the importance of the mutual capacity contribution.
