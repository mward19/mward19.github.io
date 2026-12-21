#import "../shared.typ": *
#site-page("resume/index.html", tab-title: "Resume")[
  #let pdf = "./matthew%20ward%20resume%2020260915.pdf"

  = Resume
  _Last updated September 15, 2026_ #sym.dot.c #link(pdf)[Open PDF]

  #html.iframe(
    src: pdf,
    title: "Matthew Ward’s resume",
    style: "display: block; width: 100%; height: 75vh; border: 0;",
  )
] <resume>
