#let data = yaml("resume.yaml")

// Frame geometry uses exact multiples of the 4.5pt dash period for clean rail
// intersections while keeping all ink clear of standard office printer margins.
#let m      = 0.50in
#let mx     = 0.68in
#let h-over = 13.5pt
#let h-len  = 8.5in - 2 * m + 2 * h-over
#let mast-h = 49.5pt
#let bar-h  = 22.5pt

#let ink      = rgb("#0F172A")
#let body-ink = rgb("#1E293B")
#let sec-ink  = rgb("#43536B")
#let dot-col  = rgb("#7D91AA")
#let dash     = (paint: rgb("#C8D6E5"), thickness: 0.5pt, dash: (2.25pt, 2.25pt))

#set document(title: data.name + " - Resume", author: data.name)
#set page(
  paper: "us-letter",
  fill: white,
  margin: (x: mx, top: m, bottom: 0.55in),
  background: {
    for x in (m, 8.5in - m) {
      place(top + left, dx: x, dy: m, line(end: (0pt, 11in - 2 * m), stroke: dash))
    }
    place(top + left, dx: m - h-over, dy: m + mast-h + bar-h, line(length: h-len, stroke: dash))
  },
)
#set text(font: "IBM Plex Sans", size: 9pt, fill: body-ink, lang: "en", hyphenate: false)
#set par(leading: 0.57em, spacing: 0.57em, justify: false, linebreaks: "optimized")

#show "'": [’]
#show regex("\S+-\S+"): box

#let styled-link(url, body) = link(url, underline(stroke: 0.48pt + rgb("#9FB3C8"), offset: 2pt, evade: true, body))
#show: body => data.links.pairs().fold(body, (acc, (term, url)) => {
  show term: it => styled-link(url, it)
  acc
})

#let middot = text(fill: dot-col, [  ·  ])
#let cap(..args) = text(top-edge: "cap-height", bottom-edge: "baseline", ..args)
#let h-rule(dy: 0pt) = place(top + left, dx: m - mx - h-over, dy: dy, line(length: h-len, stroke: dash))
#let date(p, size: 8.4pt, weight: 400, fill: sec-ink) = cap(
  weight: weight, size: size, number-width: "tabular", fill: fill, p,
)

#let row(lft, rgt, above: 0pt) = block(
  above: above, below: 0pt, width: 100%,
  grid(columns: (1fr, auto), column-gutter: 0.25in, align: (left + bottom, right + bottom), lft, rgt),
)

#let section(label, top-rule: true, below: 8.8pt) = {
  if top-rule {
    v(16.2pt, weak: false)
    block(above: 0pt, below: 0pt, width: 100%, h-rule())
  }
  block(above: 15pt, below: below, width: 100%, {
    place(left + horizon, dx: m - mx - 0.7pt, rect(width: 1.4pt, height: 5.3pt, fill: ink))
    cap(weight: 700, size: 7.6pt, tracking: 0.10em, fill: ink, upper(label))
  })
}

#let bullet(body, above: 8.5pt) = block(above: above, below: 0pt, width: 100%, inset: (left: 9.6pt), {
  place(top + left, dx: -9.6pt, dy: 0.30em, circle(radius: 1.25pt, fill: sec-ink))
  body
})

// Masthead and contact strip
#block(height: mast-h, width: 100%, above: 0pt, below: 0pt, {
  v(5pt)
  move(dx: -0.03em, cap(weight: 700, size: 24pt, tracking: -0.02em, fill: ink, data.name))
  v(8.5pt, weak: true)
  cap(size: 9.5pt, data.headline)
  h-rule(dy: mast-h)
})
#block(height: bar-h, width: 100%, above: 0pt, below: 0pt, align(horizon, grid(
  columns: (1fr, auto),
  align: (left + horizon, right + horizon),
  // Optical lift accounts for descenders and link underlines.
  move(dy: -1.1pt, cap(size: 8.4pt, data.contact.pairs().map(((k, u)) => styled-link(u, k)).join(middot))),
  cap(font: "IBM Plex Mono", size: 7.2pt, fill: sec-ink, "Updated " + datetime.today().display("[month repr:short] [year]")),
)))

// Experience
#section(top-rule: false, below: 10.8pt)[Experience]
#for job in data.experience [
  #row(
    cap(size: 12pt, [
      #text(weight: 700, tracking: 0.015em, fill: ink, job.org)#text(fill: dot-col, [ · ])#text(weight: 500, tracking: -0.01em, job.title)
    ]),
    date(job.period, size: 8.5pt, weight: 600, fill: ink),
  )
  #block(above: 9.4pt, below: 0pt, text(size: 8.9pt, fill: sec-ink, job.note))

  #for (i, proj) in job.projects.enumerate() [
    #row(
      above: if i == 0 { 12.8pt } else { 16.4pt },
      cap(size: 9.85pt, [
        #text(weight: 600, fill: ink, proj.name)#if "role" in proj [#middot#text(fill: sec-ink, proj.role)]
      ]),
      date(proj.period),
    )
    #for (j, pt) in proj.points.enumerate() [
      #bullet(above: if j == 0 { 7.5pt } else { 8.5pt }, pt)
    ]
  ]
]

// Earlier
#section[Earlier]
#for (i, e) in data.earlier.enumerate() [
  #row(
    above: if i == 0 { 0pt } else { 7.8pt },
    cap([#text(weight: 600, fill: ink, e.org)#middot#e.role#middot#text(fill: sec-ink, e.text)]),
    date(e.period),
  )
]

// Education
#section[Education]
#row(
  cap([
    #text(weight: 600, fill: ink, data.education.school)#middot#data.education.degree#middot#text(fill: sec-ink, data.education.details)
  ]),
  date(data.education.period),
)
