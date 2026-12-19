#import "../../../shared.typ": *
#site-page("projects/2026/debuggers-lab/index.html", tab-title: "Debuggers ACME Lab")[
  #article-title([Teaching Debuggers in the Age of AI], [December 16, 2026])

  #cover("imgs/thumb.png", width: 75%)

  _Read the lab at #link("https://labs.acme.byu.edu/PythonEssentials/Debuggers/Debuggers.html")._

  #divider()

  // Even though it looks like a future is coming in which we don't write much code, debuggers are important (1) as an emergency tool for disasters (talk about Todd code), and (2) as an educational tool (get used to the precision of code). Compare precision of code to precision of mathematics. The intuitive argument is really important, but not enough.

  // List math things that seem true but aren't upon rigorous inspection. Some ideas in https://claude.ai/share/ae2dd24a-8356-42ab-85bd-5aebb6620739. Compare to programming in Markdown. Usually works great, until it doesn't. Why do students need to understand written code? Same reason they need to understand proof. Intuition is not enough.

  // Okay, well what about assembly code then? I don't need to understand that, do I? Abstraction is really useful. Frankly, I think Python in most ways is at an appropriate level of abstraction.

  // English is too ambiguous to be a programming language. English → C++ is not deterministic, while C++ → assembly is. We still need precise language for algorithms and mathematics.

  As part of my work as a lab developer with the #link("https://acme.byu.edu/")[Applied and Computational Mathematics Emphasis (ACME) program] this summer, I wrote curriculum (a "lab") to teach junior-year applied math majors how to effectively use a debugger with Python code. I'll first outline *what's in the lab*, and then *why I wrote it at a time when AI is so prevalent*.
  
  = What's in the lab

  The #link("https://labs.acme.byu.edu/PythonEssentials/Debuggers/Debuggers.html")[Debuggers lab] is an assignment intended to teach the basics (okay, a little more than just the basics) of Python's terminal-based debugger `pdb` as well as the graphical debugger in VSCode. Students learn to interactively step through code with the debugger and navigate the call stack, both in the context of debugging exceptions as well as unit test failures. 
  
  The first few problems do not actually involve debugging. Instead, students are required to inspect the state of a toy program (`acme_chaos.py`, #link("https://labs.acme.byu.edu/_downloads/865ffca09f5826489dde1c0a8bfd6127/Debuggers.zip")[download]) at various positions using the debugger. This is to prepare them for the real debugging that they do in the last three problems. The initial problems would be trivially easy to complete with print statements, so I had to get a little devious: I made the toy program depend on its own SHA-256 hash code---a sneaky way to make added print statements fundamentally change the behavior of the program so that they yield incorrect answers.

  The real debugging happens in the last three problems. I wrote a janky linear algebra Python class with a few intentional mistakes that I think are hard to see at first glance, but easier to see with a debugger. The problems incentivize students to carefully diagnose the cause of undesirable output without reading all the code. It was really difficult to do this! I went through a lot of failed iterations, and I needed to add a few hints to make sure this lab didn't take way longer than the rest.

= Why teach debuggers in the age of AI?
I asked myself this question over and over during the weeks I wrote the lab. Like many developers these days, when a complex codebase isn't working the way I expect it to or I hit an unusual error, I usually ask an AI agent what's up before I take a proper deep dive into the code. 
// There are two principal reasons that I still think understanding how to use a debugger is and will continue to be worth it.
So why bother learning how to use a debugger? In a phrase, *because computer languages are precise, while natural languages are not.*

Today, many (if not most) developers code in plain English, using AI to translate their natural language instructions into actual software. 
These natural language instructions may be very precise, refined through multiple sessions of planning, or they may be vague single-sentence directives. Natural language can be as precise as you want it to be. On the other hand, computer code is perfectly precise (up to little differences between compilers, interpreters, architectures, etc.). One cannot write "vague" code. 

When a large program is not doing what you think it should, you can ask an AI to fix it, and it might propose extensive changes. 
// In a deployed and/or well-studied codebase, minimal changes are usually desirable.

#small-img("imgs/claude.png", max-width-em: 30, caption: [Probably not the best way to go about it.])

How can you tell if it's hallucinating on you? A debugger can't hallucinate or exaggerate: with a debugger, you can get at the core of the issue you face without introducing unnecessary changes to your code. 

However, even more importantly

// == 1. Computer languages are precise, human languages are not

// How many math majors go on to write proofs every day at their job? Among my peers, not that many (although I still do!). So why do math students get hired for those jobs? I assume a major reason is because after studying mathematics, you think a little differently---you focus more on edge cases, scaling, optimality, etc., even if your work does not involve formal proofs, and that's valuable.

// Good programmers come to think in much the same way. Manual programming forces you to think about how data flows, how interrelated machinery works together, and why one implementation may be superior to another even when both have equivalent outputs, all of which refine the programmer's capacity to think critically.

// Today, many (if not most) developers code in plain English, using AI to translate their natural language instructions into actual software. 
// These natural language instructions may be very precise, refined through multiple sessions of planning, or they may be vague single-sentence directives.
// This can be a wonderful workflow _as long as you are able to recognize when precision matters._ 

// I am afraid that new programmers can "write" good code without ever developing the kind of critical thinking skills one might expect from an experienced developer.

// Today, many (if not most) developers code in plain English, using AI to translate their natural language instructions into actual software. 
// These natural language instructions may be very precise, refined through multiple sessions of planning, or they may be vague single-sentence directives. Natural language can be as precise as you want it to be. On the other hand, computer code is perfectly precise (up to little differences between compilers, interpreters, architectures, etc.). One cannot write "vague" code.

// Sometimes, the inherent vagueness of natural language is a great advantage in AI-assisted programming. If you ask me to wash your dirty dishes, I know you probably don't care if I use a sponge, a brush, or an automatic dishwasher, and you certainly don't want to take the time to explain to me the exact manner to wash each kind of dish, one by one. You probably just want the dishes cleaned in any reasonable way, and I am able to interpret your vague instructions, using different cleaning tools for different dishes as I see fit. 

// #small-img("imgs/tarnish.png", width: 50%)

// In other situations, precision matters. Considering again the same dishwashing situation, perhaps among the dirty dishes are some items that require special care to avoid tarnishing or damage, like real silver silverware. If you don't tell me about this, I might just throw them in the dishwasher and ruin them, and you won't be happy. 
// The only way for you to know how precise your dishwashing instructions need to be is if you know what it takes to wash dishes effectively! You need to know _what good dishwashing looks like_ to be able to give sufficiently precise instructions to me.

// As it stands, *to write good code, you need to understand be able to tell when it isn't *

// == You're gonna look really dumb if you are literally incapable of telling me what your code is doing
// == 2. if you can't tell me what your code is doing, how can I trust you?
// #to-do[to-do. compare to a probe, a microscope]

] <projects-2026-debuggers-lab>
