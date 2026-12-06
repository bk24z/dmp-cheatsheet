#set document(title: "DMP Cheat Sheet")
#set page(paper: "a4", margin: 1cm, columns: 3)  // no page numbers, like \pagestyle{empty}
#set columns(gutter: 0.45cm)                      // \columnsep

// LaTeX 10pt article look (parskip: no indent, gap between paragraphs)
#set text(font: ("New Computer Modern", "Libertinus Serif"), size: 10pt)
#set par(justify: true, leading: 0.55em, spacing: 0.75em, first-line-indent: 0pt)

// = is \subsection* (12pt bold), == is \subsubsection* (10pt bold), no numbering
#show heading: set text(weight: "bold")
#show heading.where(level: 1): set text(size: 12pt)
#show heading.where(level: 1): set block(above: 1.3em, below: 0.7em)
#show heading.where(level: 2): set text(size: 10pt)
#show heading.where(level: 2): set block(above: 1.1em, below: 0.6em)

// itemize[noitemsep, leftmargin=*]: bullets flush with the column edge
#set list(indent: 0pt, body-indent: 0.5em, spacing: 0.4em)
#set enum(indent: 0.5em, body-indent: 0.5em, spacing: 0.6em)

#set table(inset: 3pt, stroke: 0.5pt)

// Horizontal rule, like \hrule
#let hr = block(above: 0.5em, below: 0.5em, line(length: 100%, stroke: 0.4pt))

// Week 1 · Epp 2.1–2.2, 3.2–3.3
= Statements

$not$ not, $and$ and, $or$ or, $->$ if…then, $<->$ iff, \ $forall$ for all, $exists$ there exists, $equiv$ same meaning

For $P -> Q$:
- Converse: $Q -> P$
- Inverse: $not P -> not Q$
- Contrapositive: $not Q -> not P$ $equiv P -> Q$ (only one that is same as original)
- Negation: $P and not Q$
- $P -> Q equiv not P or Q$, F only if $P$ T and $Q$ F

// W1 · Epp 2.2
*Biconditional:* \ $P <-> Q equiv (P and Q) or (not P and not Q)$ \ $equiv (P -> Q) and (Q -> P)$ \ T iff $P, Q$ match

*De Morgan's:* $not (A and B) equiv not A or not B$, \ $not (A or B) equiv not A and not B$

*Negating quantifiers:*\
$not forall x, P(x) equiv exists x, not P(x)$ \ $not exists x, P(x) equiv forall x, not P(x)$

*Order matters:*\ $forall x exists y, P(x, y) eq.not exists y forall x, P(x, y)$

// Week 1 · Epp 6.1–6.2, 7.3
= Sets & Functions

// W1 · Epp 6.1–6.2
*Complement:* $A^c = U - A$ \ ($U$ = whole universe, not just $A union B$)
- $(A union B)^c = A^c inter B^c$
- $(A inter B)^c = A^c union B^c$
- Nested: innermost first, check every $x in U$

// W1 · Epp 7.3
*Composition:* $(f compose g)(x) = f(g(x))$ \ apply $g$ first (right to left)
