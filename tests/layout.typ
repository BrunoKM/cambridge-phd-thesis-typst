// Probe the rendered geometry, independent of the example chapter pagination.
#import "../template.typ": thesis, running-header
#import "../thesis-info.typ": info
#show: thesis.with(info)
#set page(header: none, footer: none)

Baseline probe first line. \
Baseline probe second line. \
Baseline probe third line.

#align(right)[Right boundary]

// Fixed content for checking recto starts and header-free blank versos.
#set page(header: running-header())
= Recto opening
First short chapter.
= Another recto opening
Second short chapter.

#pagebreak()

Baseline probe first line. \
Baseline probe second line. \
Baseline probe third line.

#align(right)[Right boundary]
