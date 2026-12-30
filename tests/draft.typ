// Compile with --input draft=true. Pin the counting policy on a small example.
#import "../draft.typ": draft, draft-section, word-counts
#import "../template.typ": running-header, thesis
#import "../thesis-info.typ": info
#show: thesis.with(info, two-sided: false)
#set page(header: running-header(two-sided: false))

#draft-section[
  = First
  Two hyphen-linked words.#footnote[Two more.]
  #figure(rect()[Ignore this diagram text], kind: image, caption: [Visible caption])
  #figure(table(columns: 1, [Ignore this table]), caption: [Ignore this too])
  #pagebreak()
  One $ "ignore this" $ paragraph.

  = Second
  Another example.
]

This text falls outside the counted chapters.
#context if draft {
  // First chapter includes "Chapter 1 First", the note and "Fig. 1.1 Visible caption".
  assert.eq(word-counts(), ("Chapter 1": 14, "Chapter 2": 5, Total: 19))
}
