#import "../../../shared.typ": *
#site-page("projects/2026/debuggers-lab/index.html", tab-title: "Teaching Debuggers in the Age of AI")[
  #article-title([Teaching Debuggers in the Age of AI], [December 21, 2026])

  #cover("imgs/thumb.png", width: 75%)

  _Read the lab at #link("https://labs.acme.byu.edu/PythonEssentials/Debuggers/Debuggers.html")._

  #divider()

  As part of my work as a lab developer with the #link("https://acme.byu.edu/")[Applied and Computational Mathematics Emphasis (ACME) program] this summer, I wrote curriculum (a "lab") to teach junior-year applied math majors how to effectively use a debugger with Python code. I'll first outline *why I wrote it at a time when AI is so prevalent*, and then *what's actually in the lab*.

  = Why teach debuggers in the age of AI?
  I asked myself this question over and over during the weeks I wrote the lab. Like many developers these days, when a complex codebase isn't working the way I expect it to or I hit an unusual error, I usually ask an AI agent what's up before I take a proper deep dive into the code. However, I think this means that having excellent debugging skills will be even _more_ important for professional developers. 

  Recent AI coding tools are very good: first-draft code I write manually contains many more bugs than large language models' code. Unfortunately, generally speaking, I have found that *any errors left over in AI-generated code are very subtle*. If an error left in generated code were an easy one to find and fix, the AI probably would have caught it in an initial review! Subtle errors in AI-generated code may be the result of poor instructions, poor #link("https://www.anthropic.com/research/effective-context-engineering-for-ai-agents")[context management], or even just bad luck given the stochastic behavior of large language models, but occasional errors will continue to happen. 

  When AI tools fall short, a developer who does not understand how to reproduce and isolate bugs will have little choice but to regenerate the affected algorithm in different ways until it happens to work. In large, deployed projects, developers do not have the luxury of making extensive modifications to a codebase. Most changes must be isolated and backward-compatible. A useful human programmer needs to be capable of reproducing undesirable behavior and isolating broken code to make a small, surgical repair.

  If the only errors we encounter in practice are extremely difficult and subtle, how will new programmers gain the necessary skills to debug? This isn't a new problem---if you had asked me for help in debugging a complex program five years ago, I wouldn't have been much help. Between then and now, I have spent a long time reading and writing code, using debuggers and other tools to find and fix errors. Now I feel more capable of rooting out more difficult bugs. I had practice combing through algorithms in context, trying to understand what differed between my understanding and the implementation. What differs now is that such practice does not happen as often in the wild: in these past few years, I have had to step through the logic of my code myself to fix mistakes; now, in many such situations, an AI agent can easily do the thinking for me.
  
  In order to prepare for advanced debugging in the future, new programmers need practice using available debugging tools. Now that AI is able to isolate and fix most bugs, the responsibility of providing enlightening practice opportunities falls even more upon educators today than ever before.
  
  = What's in the lab

  The #link("https://labs.acme.byu.edu/PythonEssentials/Debuggers/Debuggers.html")[Debuggers lab] is an assignment intended to teach the basics of Python's terminal-based debugger `pdb` as well as the graphical debugger in VS Code. Students learn to interactively step through code with the debugger and navigate the call stack, both in the context of debugging exceptions as well as unit test failures. 
  
  The first few problems do not actually involve debugging. Instead, students are required to inspect the state of a toy program (`acme_chaos.py`, #link("https://labs.acme.byu.edu/_downloads/865ffca09f5826489dde1c0a8bfd6127/Debuggers.zip")[download]) at various positions using the debugger. This is to prepare them for the real debugging that they do in the last three problems. The initial problems would be trivially easy to complete with print statements, so I had to get a little devious: I made the toy program depend on its own SHA-256 hash---a sneaky way to make added print statements fundamentally change the behavior of the program so that they yield incorrect answers.

  The real debugging happens in the last three problems. I wrote a janky linear algebra Python class with a few intentional mistakes that I think are hard to see at first glance, but easier to see with a debugger. The problems incentivize students to carefully diagnose the cause of undesirable output without reading all the code. It was really difficult to do this! I went through a lot of failed iterations, and I needed to add a few hints to make sure this lab didn't take way longer than the rest.

  It was assigned to students for the first time this past semester. The teaching assistants I work with tell me they've now seen those students using the debugger to fix mistakes in other code, so it sounds like it was a success!

] <projects-2026-debuggers-lab>
