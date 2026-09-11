// Exercise references from outside the chapter in which their targets occur.
#import "../template.typ": thesis, appendix-mode, subfigure, subfigure-ref
#import "../thesis-info.typ": info
#show: thesis.with(info, two-sided: false)
#set page(numbering: "1")

#heading(numbering: none)[Figure list]
#outline(title: none, target: figure.where(kind: image))

= First
Forward figure: @second-figure.
Forward equation: @second-equation.
Forward appendix: @appendix-figure.

#figure(rect(width: 20mm, height: 10mm), kind: image, caption: [First figure]) <first-figure>
$ x = 1 $ <first-equation>

= Second
Backward figure: @first-figure.
Backward equation: @first-equation.
#figure(
  subfigure(rect(width: 20mm, height: 10mm), [Panel], "a", <panel>, parent: <second-figure>),
  kind: image,
  caption: [Second figure],
) <second-figure>
$ x = 2 $ <second-equation>
#figure(table(columns: 2, [one], [two]), caption: [Second table]) <second-table>

#appendix-mode.update(true)
#counter(heading).update(0)
#set heading(numbering: "A.1")
= Appendix
Earlier panel: #subfigure-ref(<panel>).
Earlier table: @second-table.
#figure(rect(width: 20mm, height: 10mm), kind: image, caption: [Appendix figure]) <appendix-figure>
