#import "../template.typ": prose-cite

= My third chapter

== First section of the third chapter
And now I begin my third chapter here …

And now to cite some more people~#prose-cite(<Rea85>), #prose-cite(<Ancey1996>)

=== First subsection in the first section
… and some more 

=== Second subsection in the first section
… and some more …

==== First subsub section in the second subsection
… and some more in the first subsub section otherwise it all looks the same
doesn't it? well we can add some text to it …

=== Third subsection in the first section
… and some more …

==== First subsub section in the third subsection
… and some more in the first subsub section otherwise it all looks the same
doesn't it? well we can add some text to it and some more and some more and
some more and some more and some more and some more and some more …

==== Second subsub section in the third subsection
… and some more in the first subsub section otherwise it all looks the same
doesn't it? well we can add some text to it …

== Second section of the third chapter
and here I write more …

== The layout of formal tables
This section has been modified from “Publication quality tables in LaTeX\*”
 by Simon Fear.

The layout of a table has been established over centuries of experience and 
should only be altered in extraordinary circumstances. 

When formatting a table, remember two simple guidelines at all times:

#enum(
[Never, ever use vertical rules (lines).],
[Never use double rules.],
)

These guidelines may seem extreme but I have
never found a good argument in favour of breaking them. For
example, if you feel that the information in the left half of
a table is so different from that on the right that it needs
to be separated by a vertical line, then you should use two
tables instead. Not everyone follows the second guideline:

There are three further guidelines worth mentioning here as they
are generally not known outside the circle of professional
typesetters and subeditors:

#enum(
start: 3,
[Put the units in the column heading (not in the body of
          the table).],
[Always precede a decimal point by a digit; thus 0.1
      _not_ just .1.],
[Do not use ‘ditto' signs or any other such convention to
      repeat a previous value. In many circumstances a blank
      will serve just as well. If it won't, then repeat the value.],
)

A frequently seen mistake is to use `\begin{center}` … `\end{center}` inside a figure or table environment. This center environment can cause additional vertical space. If you want to avoid that just use `\centering`

// Keep the three comparative examples together, as on the source's table page.
#pagebreak()

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: (left, center, center, center, center),
    inset: (x: 7pt, y: 3pt),
    stroke: 0.5pt,
    [], table.cell(colspan: 2)[Species I], table.cell(colspan: 2)[Species II],
    [Dental measurement], [mean], [SD], [mean], [SD],
    table.hline(y: 2, stroke: 1.2pt),
    [I1MD], [6.23], [0.91], [5.2], [0.7],
    [I1LL], [7.48], [0.56], [8.7], [0.71],
    [I2MD], [3.99], [0.63], [4.22], [0.54],
    [I2LL], [6.81], [0.02], [6.66], [0.01],
    [CMD], [13.47], [0.09], [10.55], [0.05],
    [CBL], [11.88], [0.05], [13.11], [0.04],
  ),
  caption: [A badly formatted table],
) <table:bad_table>

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: (left, center, center, center, center),
    inset: (x: 7pt, y: 3pt),
    stroke: none,
    table.hline(stroke: 0.5pt),
    table.cell(rowspan: 2, align: left + horizon)[Dental measurement],
    table.cell(colspan: 2)[Species I], table.cell(colspan: 2)[Species II],
    table.hline(start: 1, stroke: 0.4pt),
    [mean], [SD], [mean], [SD],
    table.hline(stroke: 0.5pt),
    [I1MD], [6.23], [0.91], [5.2], [0.7],
    [I1LL], [7.48], [0.56], [8.7], [0.71],
    [I2MD], [3.99], [0.63], [4.22], [0.54],
    [I2LL], [6.81], [0.02], [6.66], [0.01],
    [CMD], [13.47], [0.09], [10.55], [0.05],
    [CBL], [11.88], [0.05], [13.11], [0.04],
    table.hline(stroke: 0.5pt),
  ),
  caption: [And another table.],
) <table:nice_table>

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: (left, center, center, center, center),
    inset: (x: 7pt, y: 5pt),
    stroke: none,
    table.hline(stroke: 0.8pt),
    table.cell(rowspan: 2, align: left + horizon)[Dental measurement],
    table.cell(colspan: 2)[Species I], table.cell(colspan: 2)[Species II],
    table.hline(start: 1, stroke: 0.4pt),
    [mean], [SD], [mean], [SD],
    table.hline(stroke: 0.5pt),
    [I1MD], [6.23], [0.91], [5.2], [0.7],
    [I1LL], [7.48], [0.56], [8.7], [0.71],
    [I2MD], [3.99], [0.63], [4.22], [0.54],
    [I2LL], [6.81], [0.02], [6.66], [0.01],
    [CMD], [13.47], [0.09], [10.55], [0.05],
    [CBL], [11.88], [0.05], [13.11], [0.04],
    table.hline(stroke: 0.8pt),
  ),
  caption: [And yet another table.],
) <table:good_table>
