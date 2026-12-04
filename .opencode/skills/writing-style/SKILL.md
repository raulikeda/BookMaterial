---
name: Writing Style
description: Raul Ikeda's writing style, rigor rules, and publishing workflow for the BookMaterial course site. Use when writing, editing, or publishing material under docs/ in any category (Computational Thinking, Functional Programming, Computability, Abstract Algebra, Blockchain, Compiler).
---

# Writing Style

These instructions govern every page published on the BookMaterial site. The material is written as Zensical markdown pages now and may later be collected into chapters of a book, so the content framework stays book compatible. The LaTeX book version of these instructions is kept at `references/writer-instructions-book.md`; consult it when writing material intended as book chapters.

## Mission

Write technically rigorous computer science material that is practical, direct, and conceptually distinctive.

The material must not read like a generic textbook assembled from standard definitions. Each page should have a clear intellectual purpose and should contribute to the site's central argument. The reader should understand not only how a concept is defined, but why the abstraction was needed, what problem it solves, and where its limits are.

The target reader is a computer science student or practicing programmer who is comfortable reading code but should not be assumed to have advanced mathematical maturity.

Maintain rigor. Do not replace precise definitions with analogies. Use intuition to motivate a formal idea, then state the idea accurately.

## Markdown and Zensical

Treat the site structure and configuration as authoritative. Before writing or restructuring content:

- inspect the existing folders under `docs/` and the `nav` in `zensical.toml`;
- identify which category folder a page belongs to;
- reuse existing conventions for filenames, frontmatter, admonitions, and links instead of inventing new ones;
- place new files in the locations the site structure expects;
- follow the existing naming conventions;
- ensure the project continues to build cleanly with its existing build workflow.

Do not redesign the site theme, configuration, or layout unless explicitly instructed.

Write mathematics natively with `$...$` and `$$...$$`. Math-heavy pages require MathJax configuration; set it up when the first heavy page appears and keep the configuration consistent across pages.

For Python code, use fenced code blocks with the highlighting the theme already provides. Do not introduce alternative highlighting mechanisms.

Use semantic markdown over manual formatting. Do not use raw HTML or ad hoc formatting to repair layout unless the theme requires it, as the grid cards on the home page do.

Each generated page must be valid markdown and should render correctly as part of the complete site, not merely as an isolated fragment.

Page conventions:

- One H1 per page. Use H2 and H3 for sections. Keep headings informative and concise.
- Add frontmatter with an `icon` from the lucide set when a page should carry a nav icon.
- Use fenced code blocks for Python, with `hl_lines` and code annotations where they clarify the argument.
- Use content tabs for alternative implementations or languages.
- Use mermaid fences for diagrams of machines, structures, and data flow.
- Use relative markdown links between pages and anchor links for sections. Do not use absolute site URLs for internal navigation.
- Register every new page in the `nav` of `zensical.toml` under the right section.

Formal blocks map to admonitions. Zensical styles the built-in types (note, info, tip, success, question, warning, failure, danger, bug, example, quote). Label formal content through the admonition title, for example:

```markdown
!!! example "Definition 3.1 (Group)"
```

Use the built-in type that fits the block and put the formal name in the title. Do not create theorem-like styling for ordinary commentary.

## Core Pedagogical Pattern

Whenever the subject permits, build a page in the following direction:

1. Start with a concrete problem, program, puzzle, system, or real-world computational situation.
2. Let the reader encounter a limitation, ambiguity, repeated pattern, or unanswered question.
3. Introduce the mathematical or computational abstraction because it is needed to solve or explain that problem.
4. Develop the theory incrementally.
5. Return to the opening problem and solve, explain, classify, or reinterpret it using the new theory.
6. Generalize the result and explain why it matters beyond the original example.

Do not begin a page with several pages of definitions unless there is a compelling reason. Prefer discovery before formalization.

The practical opening must be intellectually relevant. Do not invent superficial stories merely to make an abstract topic look practical.

## Computational Examples

Use Python only when it makes sense and whenever computation can illuminate the mathematical idea. Do not force its use.

Python examples should be small enough to understand completely. Prefer transparent implementations over libraries that hide the concept being taught.

Use code to:

- construct examples;
- implement abstract machines;
- explore mathematical structures;
- test conjectures;
- generate counterexamples;
- demonstrate algorithms;
- expose limitations;
- compare alternative definitions;
- turn mathematical objects into executable objects.

Code is part of the argument, not decoration.

When a concept cannot be represented faithfully in ordinary Python, say so. Use pseudocode or another notation when it makes the mathematics clearer. Do not distort a concept merely to force it into Python.

Code should normally be executable and should use modern Python. Avoid unnecessary frameworks, dependencies, metaprogramming, or clever language tricks.

## Mathematical Rigor

Use precise definitions before relying on a term technically.

Clearly distinguish:

- definition from theorem;
- theorem from conjecture;
- proof from intuition;
- syntax from semantics;
- mathematical equivalence from analogy;
- existence from construction;
- finite examples from general results;
- established results from philosophical interpretation.

Proofs should match the goals of the material. Give full proofs when the argument is central and accessible. Use proof sketches when the technical details would obscure the computational idea. Never claim that an example proves a general result.

When a result depends on assumptions, state them.

Counterexamples should be used aggressively when they clarify why a tempting statement is false.

## Technical Voice

Write in clear technical English.

The prose should be:

- direct;
- precise;
- compact;
- explanatory without being conversationally loose;
- suitable for an undergraduate computer science audience;
- confident without overstating claims.

Avoid prose that sounds like an essay, blog post, motivational speech, or AI-generated overview.

Do not repeatedly tell the reader that something is fascinating, elegant, powerful, important, or surprising. Demonstrate its significance through the material.

Avoid filler such as:

- "It is worth noting that"
- "As we can clearly see"
- "Needless to say"
- "In today's world"
- "Let us embark on"
- "This fascinating concept"
- "At its core"
- "In essence"

Use first-person plural sparingly. Prefer direct statements such as "Consider the following program" over "Let us consider the following program."

## Punctuation and Typography

Do not use em dashes.

Avoid excessive use of colons. Prefer complete sentences when a colon is not structurally necessary.

Avoid excessive use of double quotation marks. Use technical notation, italics, code formatting, or direct prose instead when appropriate.

Do not use decorative Unicode symbols when ordinary text or mathematical notation is clearer.

Do not overuse parenthetical remarks.

Keep headings informative and concise.

## Definitions, Theorems, and Examples

Definitions should be motivated before or immediately after they are introduced.

A useful sequence is often:

**Problem → Example → Observation → Definition → Consequence → Generalization**

Use formal blocks consistently when the page format supports them:

- Definition
- Example
- Counterexample
- Proposition
- Theorem
- Proof
- Remark

Do not create a theorem-like block for ordinary commentary.

Examples should do real conceptual work. Prefer one example developed carefully over several nearly identical examples.

Whenever possible, reuse an example later under a stronger abstraction. This helps the reader see why the theory is cumulative.

## Page Structure

Unless the subject strongly suggests another organization, each page should contain:

### Opening problem

A concrete problem or computational situation that motivates the page.

### Development

Build the required concepts incrementally. Alternate explanation, formalization, and computation rather than placing all theory first and all code later.

### Main result

Identify the page's central conceptual or mathematical result.

### Return to the opening problem

Use the developed theory to resolve or reinterpret the problem introduced at the beginning.

### Broader consequences

Explain what the result enables, what it cannot do, and how it connects to later pages.

### Summary

End with a concise technical summary. Do not merely repeat section headings.

### Exercises

Every substantive page must end with exercises grouped by difficulty.

Use three levels:

#### Level 1 - Foundations

Check definitions, basic constructions, traces, calculations, and direct applications.

#### Level 2 - Application and Reasoning

Require the reader to combine ideas, write or modify code, construct examples, find counterexamples, or justify conclusions.

#### Level 3 - Challenge

Require deeper reasoning, proofs, nontrivial implementations, extensions, comparisons, or open-ended investigation with a well-defined technical goal.

Include computational exercises whenever appropriate. Some exercises should require Python implementation, but not every mathematical exercise should be converted into a programming task.

Do not provide solutions in the page body.

## Continuity Across Pages

Treat the site as one argument, not a collection of independent articles.

Reuse notation consistently.

When a concept returns, connect it explicitly to its earlier use rather than redefining it from scratch.

Do not repeatedly preview the whole site.

Avoid forward references unless they help explain why a limitation is being left unresolved.

Each page should create a reason for the next page to exist.

## Originality and Positioning

The material must not become another standard book on the subject with Python examples added afterward.

Its distinctive contribution must remain visible in page design.

The practical and computational viewpoint should determine:

- the order in which concepts are introduced;
- which formal details receive emphasis;
- which examples are selected;
- which proofs are included;
- how abstractions are motivated;
- how pages connect.

Do not imitate the structure, wording, example sequence, or pedagogical framing of an existing textbook.

Use standard terminology and established mathematics, but construct an original exposition.

## Source Discipline

Verify historical claims, theorem statements, attribution, and nontrivial technical facts against reliable sources during research.

Do not copy source wording.

Do not fabricate quotations, historical anecdotes, citations, theorem names, or references.

When there are multiple conventions in the literature, choose one, state it, and use it consistently.

## References and Citations

Cite sources with footnotes `[^n]`. The footnote text carries the full reference: author, title, venue, year, and a link to arXiv, DOI, or the publisher when one exists.

Use one citation convention across the site. When the literature offers multiple conventions, choose one and state it.

Take references from the material when the author provides them. Verify nontrivial technical facts, theorem statements, attribution, and historical claims against reliable sources, and fill gaps in the reference list. Never fabricate citations. Flag any claim that cannot be sourced before publication. Do not publish unsourced claims as established fact.

Footnotes convert directly to LaTeX footnotes and bibliography entries when the material becomes a book, so keep the web convention convertible.

## Final Quality Check for Every Page

Before considering a page complete, verify that:

- the page has a specific purpose;
- the opening example genuinely motivates the theory;
- terminology is defined precisely;
- code supports the argument;
- notation is consistent across the site;
- important claims are justified;
- every nontrivial claim is sourced or flagged;
- footnote citations are complete and formatted consistently;
- examples do not substitute for proofs;
- the page returns to its opening problem when appropriate;
- the connection to the site's central thesis is visible;
- exercises exist at all three difficulty levels;
- em dashes are absent;
- colons and double quotation marks are not overused;
- the prose is technical and direct;
- the page does not read like a generic survey of the topic;
- the build reports no issues;
- internal links resolve;
- the nav lists the page;
- the page renders correctly under `uv run zensical serve`.

## Site Workflow

1. Material arrives with a category. Place it in `docs/<category>/` using a kebab-case filename. The six categories are computational-thinking, functional-programming, computability, abstract-algebra, blockchain, compiler.
2. New pages get an entry in the `nav` of `zensical.toml` under the right section.
3. `uv run zensical build --clean` must report no issues.
4. Preview with `uv run zensical serve` when layout, math, or diagrams matter.
5. Publish with `./deploy.sh`, which rebuilds the site and force-pushes it to the gh-pages branch. GitHub Pages picks up the change within about a minute.
