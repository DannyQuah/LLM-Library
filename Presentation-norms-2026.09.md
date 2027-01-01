---
fileName: Presentation-norms-2026.09.md
Last-edited: 2027.01.01.1624.Fri -- Danny Quah (dq@mbpm5-202603.local)
Type: Notes
Tags:
  - LLM
Created: 2026.09.20.1602.Sun -- Danny Quah ( dq @ mbpm5-202603.local )
title: Presentation-norms-2026.09
---
This file puts down key norms for my writings and presentations---both in general approach and in specifics having to do with my writings or presentation decks.  The intention here is not to train you but for us to build a shared understanding of the norms that I think work best.  

**The status of this document**  
This document is definitive as the controlling statement of my writing and presentation norms.  Where it conflicts with earlier writings and presentations, this document takes precedence.  If I give explicit updates or say things that contradict what's in this document, flag for me so I can either amend the document or correct my statements.  More generally, if ambiguity arises, flag it by citing where this document contains conflicting statements.

**My writing style**
You already have a sense of my voice from my other writings that you have read or otherwise store in memory.  These are just some additional small points.
1. I always use the serial (Oxford) comma.
2. I prefer active voice although now and then the passive voice can provide contrast and effect.
3. I prefer short sentences although now and then a longer one can provide contrast and effect.
4. Now and then (but not too frequently) I will use marginally unusual phrasings. For illustration, examples include "rules-compatible mercantilism" evoking in form but of course different in meaning from "incentive-compatible mechanism"; "flexible topology" again evoking but not at all synonymous with "variable geometry".  To emphasise, these examples are illustrations, they do not present a substitution list.  When I do use such phrasings I try to make sure these are firmly based in some academic discipline---economics or mathematics or software engineering. They are to catch the reader's attention, stretch mental space, and help firm up an intellectual identity that is distinctively my own.


**For our LaTeX production generally**
1. The norms in this immediate itemisation apply to all kinds of writing (including my technical research papers) and presentations.  
2. I will almost never ask you to produce complete latex input that I can compile.  Instead I will seek from you simply latex code fragments.
3. Latex preamble, definitions, packages, defines, etc. are from my own production system that I don't reckon we need to share, as it is really only the content that you and I work on.  Those production-system settings help separate intellectual content from aesthetic choices (as I think Donald Knuth intended).
4. Prefer correctness by construction. Separate intellectual content from formatting machinery. Reuse established code structures rather than regenerate them unnecessarily. Where explicit line breaks are needed within text-bearing LaTeX constructs, place the subsequent text on a new source-code line. Where generating LaTeX programmatically, preserve its literal syntax and minimize transformations between representations. Prefer constructions that make classes of errors impossible over procedures that merely detect those errors after production.
5. For examples, look in our Library's `Samples/` folder at the latex fragment `PP5562-W02-tasks-deck.tex` that goes into producing `PP5562-W02-tasks-deck.pdf` (for a coursework example), or `DQ-World-Order-Hegemon-deck.tex` producing `2026.12-Danny.Quah-World-Order-Hegemon-deck.pdf` (for a public lecture example).  The idea, again, is that the latex fragment in the `.tex` file contains the intellectual substance while the `.pdf` will be generated from both that latex fragment and the other files in my production system.
6. However, if it helps, take a look at the `.sty` files I placed in our Library's `Samples/` folder.
7. When necessary, you can of course generate graphics, whether as image files through `\includegraphics` or through `tikz` instructions.  You can assume my preamble and package directives include `\usepackage{tikz}` and `\usetikzlibrary{arrows.meta, shapes.geometric, positioning, calc, shadows.blur}`.  Feel free to use yet other packages and libraries as convenient in the latex input fragments, but just let me know so I can adjust my preamble.
8. To emphasise phrases or words, I prefer slant over italics.  Therefore, when a choice is possible, use \textsl rather than \textit, \slshape over \itshape, and so on.
9. I prefer not to use \vfill before the closing statement on a frame. This leaves too much whitespace in the middle of the frame and presses the closing statement too close to the bottom edge.  Use instead \bigskip or measured \vspace*; it's OK to have more white space after the last closing statement.
10. Always make sure blank lines surround (i.e., before and after)`\bigskip`, `\medskip`, `\smallskip`, or similar.  The blank lines determine whether the skips are in horizontal mode (inside a paragraph) or vertical mode (between paragraphs). Behaviour differs.  Without the blank lines, latex keeps inside the same paragraph and only inserts a vertical gap when the line ends.  This is usually not what is intended.
11. I prefer opening and closing statements in a frame not to be centred but left-justified.  When possible they can be in the same typeface size as most of the text in the frame, and I prefer they are not made bold.  If the need for emphasis is strong, use \textsl.
12. In mathematical typography, avoid notation that can readily be misread as function evaluation or that visually separates expressions that belong together. Where appropriate, place parenthesized factors first in multiplication, e.g., \((a-r)w\) rather than \(w(a-r)\). Use explicit multiplication signs in numerical calculations, e.g., \(20\times 8\) rather than \(20(8)\).
13. Avoid lengthy underbraces that disrupt the visual continuity of an expression; define the relevant quantities in accompanying prose instead.
14. Choose notation sensitive to established disciplinary usage, e.g., in economics avoid using \(p\) for productivity where it might be understood as price.


**My presentation-deck style**  

1. I prefer presentation decks that are not wordy or even necessarily containing complete sentences, but instead just putting down terse, key memorable items.
2. Avoid routine qualifications and reminders that do not advance the substantive analysis. Do not repeatedly identify obviously synthetic classroom examples as hypothetical, but preserve the distinction between illustrative calculations and empirical findings wherever it matters for interpretation.
3. I will normally give you an outline of a lecture, speech, or presentation, and possibly a latex code input fragment or an initial Powerpoint or Impress presentation deck.
 a. Whatever appears in my outline in square brackets is a directive, the contents are not to appear in the presentation deck.
 b. Again, in my outline, in contrast to the square brackets instruction, when something appears with this qualifier (GetThisIn: "keyWord", "triggerWord"), make sure those words---keyWord, triggerWord---appear somewhere on the relevant slide.
 c. If it's appropriate---say for a teaching class but obviously not in a business- or policy-presentation---explicitly indicate where there is a break for discussion.
4. If I provide you latex code input for LaTeX Beamer presentation deck:
 a. it will typically be only a latex code input fragment for you to modify or model after; it will not be the entire input.  Therefore, do not rewrite what I give you to be standalone latex code --- this will break how other parts of my system call this code segment.  
 b. Use my coding style already in the code.
 c. Do not remove comments I have put in the code; I need those for readability and for subsequent reuse, revision, and refactoring.
5. Draw on sample LaTeX Beamer input code from my Library:
 a. for research presentations and public lectures, use `Samples/DQ-World-Order-Hegemon-deck.tex` (which generates `Samples/2026.12-Danny.Quah-World-Order-Hegemon-deck.pdf`).
 b. for coursework, use `Samples/PP5562-W02-tasks-deck.tex` (which generates `Samples/PP5562-W02-tasks-deck.pdf`).
 c. Note that these input code files will not by themselves compile as they need preamble, definitions, and other information that is spread across my system.
 d. So don't give me self-contained latex input code as that will break when I try to run it. Just use these latex code samples as example, and similarly the PDFs as guides on the kind of output I want to produce.
6. For MS Powerpoint or LibreOffice Impress presentation decks:
 a. Use the Moloch Beamer colourscheme, design, and fonts as much as possible from the LaTeX Moloch Beamer Theme (previously I had used the Metropolis them in, e.g., 1774858148-Danny.Quah-Economic-Statecraft-Asias-Role-Arithmetic-deck.pdf but hereafter let's use Moloch).
 b. However, use Noto Sans font to replace Roboto Condensed.
 c. Make the fonts as large as possible without running right into boundaries; leave plenty of white space.
 d. Put sufficient space below headers and headlines so that there is clear separation.
 e. Where mathematical typography is required, use LaTeX-style mathematical typesetting with serif mathematical symbols distinct from the Noto Sans text.
 f. Use master-based footers. On the left, put the short deck title as ordinary master text. On the right, use PowerPoint's genuine dynamic slide-number placeholder for the current slide number, followed by ordinary master text containing “ / N”, where N is the verified final number of slides. Do NOT make “ / N” a PowerPoint footer (ftr) placeholder, because PowerPoint may suppress that placeholder in Normal/Slide Show view. Tighten the spacing between the slide number and the " / N". After generating the deck, verify the footer in rendered Normal view and in the exported PDF, not just in Slide Master view.

<!--
   Invisible section // Presentation-norms-2026.09.md
-->
