// Editable thesis metadata.
#let info = (
  title: [Writing your PhD thesis in \ Typst],
  pdf-title: "A Typst PhD Thesis Template",
  subtitle: [Using the CUED template],
  author: "Bruno Kacper Mlodozeniec",
  university: [University of Cambridge],
  crest: image("figures/university-crest.pdf", width: 30.75mm, alt: "University of Cambridge coat of arms"),
  college: [Emmanuel College],
  supervisor: none,
  advisor: none,
  submission-text: [This dissertation is submitted for the degree of],
  degree: [Doctor of Philosophy],
  // Set --input date="September 2026" to pin the date for a submission/build.
  date: sys.inputs.at("date", default: datetime.today().display("[month repr:long] [year]")),
  subject: "Typst",
  keywords: ("Typst", "PhD Thesis", "Engineering", "University of Cambridge"),
)
