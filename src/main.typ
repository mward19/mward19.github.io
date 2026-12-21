// Uses https://typst.app/docs/reference/bundle/
#import "shared.typ": *

// About
#include "about/about.typ"

// Posts and redirects from their previous URLs.
#for directory in (
  "",
  "2026/online-batch-selection/",
  "2026/debuggers-lab/",
  "2025/internship-3deo/",
  "2025/internship-3deo-processing-report/",
  "2025/internship-3deo-spot-modeling/",
  "2025/internship-3deo-pose-graph/",
  "2025/byu-acme-thoughts/",
  "2025/teaching-pcp/",
  "2024/tablet-and-mouse/",
  "2024/predicting-life-expectancy/",
  "2024/tomogram-datasets/",
  "2024/principal-component-pursuit/",
  "2024/visualize-voxels/",
) {
  let target = "posts/" + directory
  include target + "index.typ"
  document("articles/" + directory + "index.html", html.html(
    html.head(
      html.title[Page moved]
      + html.meta(http-equiv: "refresh", content: "0; url=/" + target)
    )
    + html.body[This page moved to #link("/" + target)[its new address].]
  ))
}

// Resume
#include "resume/index.typ"


#site-page("index.html", tab-title: "Matthew Ward")[
  #metadata(none)

  #html.div(style: "text-align: center; width: 100%;")[
    // = Matthew Ward
    #html.div(style: "padding-bottom: 2em;")
    #small-img(
      "_assets/headshot.jpg",
      caption: [
        #small-text(link("https://github.com/mward19/")[GitHub])
        #sym.dot.c
        #small-text(link("https://linkedin.com/in/matthew-m-ward")[LinkedIn])
        #sym.dot.c
        #small-text(link("mailto:me@matthewward.info")[Email])
      ]
    )

    *Matthew M. Ward* \
    Mathematics Master's student at Brigham Young University \
    #small-text[_Interested in optimization, machine learning, computer vision, typesetting, music. Learn more about me #link(<about-me>)[here]._]
  ]

  #html.hr()

  == Featured Work
  #post-link(
    <projects-2026-debuggers-lab>,
    "posts/2026/debuggers-lab/imgs/thumb.png",
    [Teaching Debuggers in the Age of AI],
    [December 21, 2026],
    subtitle: [New curriculum for applied math majors about how to use Python debuggers.]
  )

  #post-link(
    <posts-2026-online-batch-selection>,
    "posts/2026/online-batch-selection/img/dataset-3-crop.png",
    [Online Batch Selection (and Gradient Descent) for the Uninitiated], 
    [August 22, 2026],
    subtitle: [Motivations behind non-uniform sampling of training data in machine learning.]
  )

  #post-link(
    <projects-2025-internship-3deo-pose-graph>,
    "posts/2025/internship-3deo-pose-graph/imgs/thumb.png",
    [Internship with 3DEO---Pose Graph Optimization],
    [September 13, 2025],
    subtitle: [Stitching point clouds together using a web of pairwise transformation estimations.]
  )

  Read on in #link(<posts>)[Posts].

] <home>
