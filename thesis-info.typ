// Editable thesis metadata.
#let info = (
  title: "Writing your PhD thesis in Typst",
  subtitle: [A thesis template],
  author: "Your Name",
  college: [Your College, Cambridge],
  submission-text: [This thesis is submitted for the degree of],
  degree: [Doctor of Philosophy],
  // Set --input date="September 2026" to pin the date for a submission/build.
  date: sys.inputs.at("date", default: datetime.today().display("[month repr:long] [year]")),
  subject: "PhD thesis template",
  keywords: ("Typst", "PhD Thesis", "University of Cambridge"),
)
