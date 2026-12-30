// Regression fixture: captions, outlines, and refs must agree across chapters.
#import "../template.typ": thesis, chapter-numbering, subfigure, subfigure-ref
#import "../thesis-info.typ": info
#show: thesis.with(info, two-sided: false)
#set page(numbering: "1")

#heading(numbering: none)[Contents]
#outline(title: none)
#heading(numbering: none)[Figure list]
#outline(title: none, target: figure.where(kind: image))
#heading(numbering: none)[Table list]
#outline(title: none, target: figure.where(kind: table))

= First <first-chapter>
Forward chapter: @second-chapter.
Forward section: @second-section.
Forward figure: @second-figure.
Forward equation: @second-equation.
Forward appendix: @appendix-figure.
Forward appendix heading: @first-appendix.
Forward appendix equation: @appendix-equation.
Forward appendix table: @appendix-table.
Forward next appendix: @next-appendix-figure.

First note.#footnote[First chapter footnote.]
#figure(rect(width: 20mm, height: 10mm), caption: [First figure]) <first-figure>
$ x = 1 $ <first-equation>
#figure(raw("first()", block: true), caption: [First listing]) <first-listing>

= Second <second-chapter>
== A section <second-section>
Backward chapter: @first-chapter.
Backward figure: @first-figure.
Backward equation: @first-equation.
Custom supplement: @first-figure[Diagram].
Bare figure number: #ref(<first-figure>, supplement: none).
Second note.#footnote[Second chapter footnote.]

#figure(
  subfigure(rect(width: 20mm, height: 10mm), [Panel], "a", <panel>),
  caption: [Second figure],
) <second-figure>
$ x = 2 $ <second-equation>
#figure(table(columns: 2, [one], [two]), caption: [Second table]) <second-table>
#figure(raw("second()", block: true), caption: [Second listing]) <second-listing>

#figure(rect(width: 20mm, height: 10mm), placement: top, caption: [Floating figure]) <floating-figure>
// Explicit numbering and supplements must retain their native behaviour.
#figure(rect(), kind: "diagram", supplement: [Diagram], numbering: "I", caption: [Custom numbering]) <custom-figure>
#figure(rect(), numbering: none, caption: [Unnumbered figure])
Float reference: @floating-figure.
Custom numbering reference: @custom-figure.
#figure(rect(), caption: [After unnumbered figure]) <after-unnumbered>
After unnumbered reference: @after-unnumbered.

#counter(heading).update(0)
#set heading(numbering: "A.1.1")
#show heading.where(level: 1): set heading(supplement: [Appendix])
#set figure(numbering: chapter-numbering.with("A.1"))
#set math.equation(numbering: chapter-numbering.with("(A.1)"))

= Supplementary material <first-appendix>
== A subsection <appendix-section>
Earlier panel: #subfigure-ref(<panel>).
Earlier table: @second-table.
Earlier listing: @second-listing.
Earlier equation: @second-equation.
Earlier float: @floating-figure.
Appendix section: @appendix-section.
Figure page: #ref(<second-figure>, form: "page").
#figure(rect(width: 20mm, height: 10mm), caption: [Appendix figure]) <appendix-figure>
#figure(table(columns: 2, [one], [two]), caption: [Appendix table]) <appendix-table>
$ y = 3 $ <appendix-equation>

= Further material <second-appendix>
Earlier appendix: @first-appendix.
Earlier appendix equation: @appendix-equation.
#figure(rect(width: 20mm, height: 10mm), caption: [Next appendix figure]) <next-appendix-figure>
$ y = 4 $ <next-appendix-equation>
Next appendix equation: @next-appendix-equation.
