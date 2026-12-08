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

The _capacitor_ describes an arrangement involving two conductors of opposite charge placed in close proximity. Such a configuration is given in @fig:general-capacitor.
