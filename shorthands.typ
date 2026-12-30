// Shared authoring helpers. Import this file in each chapter that uses them.
#import "@preview/drafting:0.2.2": *

// Mathematical notation.
#let loss = $cal(L)$
#let dataset = $cal(D)$
#let argmin = math.op("argmin", limits: true)
#let Span = $"Span"$
#let btheta = $bold(theta)$

// Colours for plots and diagrams.
#let palette1 = rgb(204, 57, 42)
#let palette2 = rgb(79, 155, 143)
#let palette3 = rgb(44, 97, 194)
#let palette4 = rgb(168, 100, 150)
#let palette5 = rgb(228, 197, 119)
#let palette5-high-contrast = rgb(187, 141, 48)
#let palette6 = rgb(63, 100, 67)
#let palette7 = rgb(217, 116, 89)

// Match the template's code font; override it locally with `mono.with(font: ...)`.
#let mono(body, font: "DejaVu Sans Mono") = text(font: font, body)
#let Rd(body) = $RR^(d_#mono(body))$
#let rightbar(body, subscript) = $lr(#body |)_subscript$

// Compact slash fraction for inline prose and equations.
#let sfrac(x, y, size: 0.8em, baseline: 0.2em, shrink: 0.1em, endshrink: 0.05em) = [
  #text(size: size, baseline: -baseline, [#x])
  #h(-shrink) / #h(-shrink)
  #text(size: size, baseline: baseline, [#y])
  #h(-endshrink)
]
