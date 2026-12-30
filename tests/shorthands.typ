// Compile with: typst compile --root . --font-path fonts tests/shorthands.typ
#import "../template.typ": thesis
#import "../thesis-info.typ": info
#import "../shorthands.typ": *
#show: thesis.with(info, two-sided: false)
#set page(header: none, footer: none)

= Authoring shorthands

Inline notation: $loss$, $dataset$, $btheta$, $Span(v_1, v_2)$.

$ btheta^star = argmin_(btheta in RR^d) loss(btheta; dataset) $

Monospaced text: #mono[train]. Dimension: #Rd[train].

$ rightbar(frac(d, d x) f(x), x = 0) quad rightbar(x, t = 1) $

Inline fraction: #sfrac[1][2]. In math: $x = sfrac(a, b)$.
Custom fraction: #sfrac($a + b$, $c$, size: 0.7em, baseline: 0.15em, shrink: 0.08em, endshrink: 0em).

#let colours = (palette1, palette2, palette3, palette4, palette5, palette5-high-contrast, palette6, palette7)
#grid(columns: (1fr,) * colours.len(), gutter: 6pt, ..colours.map(
  colour => rect(width: 100%, height: 10mm, fill: colour, stroke: none),
))

// Also check that drafting helpers are available through the shared import.
#inline-note[Drafting helpers are available.]
