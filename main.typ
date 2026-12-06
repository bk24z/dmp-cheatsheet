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
