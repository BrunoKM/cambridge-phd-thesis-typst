// The same citation key can supply both a short label and the full publication.
#set text(font: "XCharter", size: 12pt, lang: "en", region: "GB")

Parenthetical: @alpha. Same year: @beta.

In prose: #cite(<alpha>, form: "prose"). Two authors: @pair.

Grouped: @alpha @beta. With a page: @alpha[p.~7].

= Selected publications

#cite(<alpha>)#h(0pt) #cite(<alpha>, form: "full", style: "../bibliography/publications.csl")

#bibliography("citations.bib", style: "../bibliography/author-date.csl")
