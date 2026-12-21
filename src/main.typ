// Uses https://typst.app/docs/reference/bundle/
#import "shared.typ": *

// About
#include "about/about.typ"

// Articles
#include "articles/index.typ"
#include "articles/2026/online-batch-selection/index.typ"
#include "articles/2026/debuggers-lab/index.typ"
#include "articles/2025/internship-3deo/index.typ"
#include "articles/2025/internship-3deo-processing-report/index.typ"
#include "articles/2025/internship-3deo-spot-modeling/index.typ"
#include "articles/2025/internship-3deo-pose-graph/index.typ"
#include "articles/2025/byu-acme-thoughts/index.typ"
#include "articles/2025/teaching-pcp/index.typ"
#include "articles/2024/tablet-and-mouse/index.typ"
#include "articles/2024/predicting-life-expectancy/index.typ"
#include "articles/2024/tomogram-datasets/index.typ"
#include "articles/2024/principal-component-pursuit/index.typ"
#include "articles/2024/visualize-voxels/index.typ"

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
  #article-link(
    <projects-2026-debuggers-lab>,
    "articles/2026/debuggers-lab/imgs/thumb.png",
    [Teaching Debuggers in the Age of AI],
    [December 21, 2026],
    subtitle: [New curriculum for applied math majors about how to use Python debuggers.]
  )

  #article-link(
    <posts-2026-online-batch-selection>,
    "articles/2026/online-batch-selection/img/dataset-3-crop.png",
    [Online Batch Selection (and Gradient Descent) for the Uninitiated], 
    [August 22, 2026],
    subtitle: [Motivations behind non-uniform sampling of training data in machine learning.]
  )

  #article-link(
    <projects-2025-internship-3deo-pose-graph>,
    "articles/2025/internship-3deo-pose-graph/imgs/thumb.png",
    [Internship with 3DEO---Pose Graph Optimization],
    [September 13, 2025],
    subtitle: [Stitching point clouds together using a web of pairwise transformation estimations.]
  )

  Read on in #link(<articles>)[Articles].

] <home>
