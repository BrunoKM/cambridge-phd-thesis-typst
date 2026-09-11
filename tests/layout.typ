// Probe the rendered geometry, independent of the example chapter pagination.
#import "../template.typ": thesis
#import "../thesis-info.typ": info
#show: thesis.with(info)
#set page(header: none, footer: none)

Baseline probe first line. \
Baseline probe second line. \
Baseline probe third line.

#align(right)[Right boundary]

#pagebreak()

Baseline probe first line. \
Baseline probe second line. \
Baseline probe third line.

#align(right)[Right boundary]
