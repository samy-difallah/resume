// Samy Difallah's CV, in English and French from one layout.
//
//   typst compile --font-path fonts --input lang=fr cv.typ
//
// Inputs:
//   lang     en (default) or fr
//   private  true adds the phone number from local/private.toml (gitignored)

#import "content/en.typ" as en
#import "content/fr.typ" as fr

#let lang = sys.inputs.at("lang", default: "en")
#let c = (en: en, fr: fr).at(lang)
#let private = sys.inputs.at("private", default: "false") == "true"

#let accent = rgb("#1F3A5F")
#let muted = rgb("#444444")

// Line boxes as in Word: Carlito's win ascent/descent (0.952em / 0.269em,
// 1.221em in all), and "multiple" line spacing adds its extra below the line.
#let line-bottom(multiple) = -(0.2686 + (multiple - 1) * 1.2207) * 1em

#set document(title: "Samy Difallah – CV", author: "Samy Difallah")
#set page(paper: "a4", margin: (top: 39.7pt, bottom: 34pt, x: 45.35pt))
#set text(
  font: "Carlito",
  size: 10.5pt,
  lang: lang,
  hyphenate: false,
  top-edge: 0.9521em,
  bottom-edge: line-bottom(1.1),
)
// Justified lines may squeeze word spaces to 80%, as Word 2013+ does.
#set par(
  justify: true,
  linebreaks: "optimized",
  justification-limits: (spacing: (min: 75%, max: 300%)),
  leading: 0pt,
  spacing: 0pt,
)
#set block(spacing: 0pt)
// Bullets as in the docx: bullet at 4.2pt, text at 14.2pt.
#set list(marker: box(width: 10pt, align(start)[•]), indent: 4.2pt, body-indent: 0pt, spacing: 0.75pt)
#set smartquote(enabled: false)
#show link: set text(fill: accent)

// Spacing from the Word file: space before + space after of the paragraphs.
#let gap = (
  section: 7.5pt,     // before a section title
  after-title: 3.5pt, // after a section title (below its rule)
  job: 6pt,           // before a job title line
  after-job: 1.5pt,   // after a job title line
  bullet: 0.75pt,     // after a bullet
  par: 1pt,           // after a plain paragraph
)

#let sep = h(0.6em) + [|] + h(0.6em)

#let section(above, title) = block(
  above: above,
  width: 100%,
  stroke: (bottom: 0.75pt + accent),
  inset: (bottom: 1pt),
  text(size: 11.5pt, weight: "bold", fill: accent, bottom-edge: line-bottom(1), upper(title)),
)

// Header
#text(size: 20pt, weight: "bold", fill: accent, bottom-edge: line-bottom(1))[Samy Difallah]
#block(text(size: 12.5pt, c.title))
#block(above: 3pt, {
  set text(size: 9pt)
  let items = (c.location,)
  if private { items.push(toml("local/private.toml").phone) }
  items += (
    link("mailto:samy-difallah@outlook.com")[samy-difallah\@outlook.com],
    link("https://samy-difallah.github.io/")[samy-difallah.github.io],
    link("https://www.linkedin.com/in/samy-difallah")[linkedin.com/in/samy-difallah],
  )
  items.join(sep)
})

#section(gap.section, c.headings.profile)
#block(above: gap.after-title, c.profile)

#section(gap.par + gap.section, c.headings.skills)
#block(above: gap.after-title, list(..c.skills.map(((name, body)) => [*#name* #body])))

#section(gap.bullet + gap.section, c.headings.experience)
#for (i, job) in c.jobs.enumerate() {
  let above = if i == 0 { gap.after-title } else { gap.bullet }
  block(above: above + gap.job, par(justify: false)[
    *#job.title* | #job.company #h(1fr) #text(fill: muted, job.period)
  ])
  block(above: gap.after-job, list(..job.bullets))
}

#section(gap.bullet + gap.section, c.headings.education)
#block(above: gap.after-title, list(..c.education.map(e => [*#e.degree* | #e.school | #e.years])))

#section(gap.bullet + gap.section, c.headings.languages)
#block(above: gap.after-title)[*#c.labels.languages* #c.languages.join(sep)]
#block(above: gap.par)[*#c.labels.interests* #c.interests]
