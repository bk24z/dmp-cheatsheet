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

// W1: Logic, Sets & Functions
= Statements

// 1.2: Epp 2.1–2.2
$not$ not, $and$ and, $or$ or, $->$ if…then, $<->$ iff, \\ $forall$ for all, $exists$ there exists, $equiv$ same meaning

For $P -> Q$:
- Converse: $Q -> P$
- Inverse: $not P -> not Q$
- Contrapositive: $not Q -> not P$ $equiv P -> Q$ (equivalent to original)
- Negation: $P and not Q$
- $P -> Q equiv not P or Q$, F only if $P$ T and $Q$ F

// 1.2: Epp 2.2
*Biconditional:* \\ $P <-> Q equiv (P and Q) or (not P and not Q)$ \\ $equiv (P -> Q) and (Q -> P)$ \\ T iff $P, Q$ match

// 1.2: Epp 2.1
*De Morgan's:* $not (A and B) equiv not A or not B$, \\ $not (A or B) equiv not A and not B$

// 1.3: Epp 3.1–3.3
*Negating quantifiers:*\\
$not forall x, P(x) equiv exists x, not P(x)$ \\
$not exists x, P(x) equiv forall x, not P(x)$ \\
$not (forall x exists y, P(x,y))
equiv exists x forall y, not P(x,y)$

Flip every quantifier; preserve variable order.

*Order matters:*\\ $forall x exists y, P(x, y) eq.not exists y forall x, P(x, y)$

= Sets & Functions

// 1.1.2: Epp 1.2 (see also 6.1–6.2)
*Complement:* $A^c = U - A$ \\ ($U$ = whole universe, not just $A union B$)
- $(A union B)^c = A^c inter B^c$
- $(A inter B)^c = A^c union B^c$
- Nested: innermost first, check every $x in U$

// 1.1.3: Epp 1.3 (see also 7.3)
*Composition:* $(f compose g)(x) = f(g(x))$ \\ apply $g$ first (right to left)

// W2: Elementary Number Theory and Methods of Proof
= Proofs & Number Theory

*Even:* $n = 2k$; *Odd:* $n = 2k + 1$,\
where $k in ZZ$.

*Direct proof:* Assume $P$, apply definitions
and algebra to establish $Q$.

*Proving iff:* Prove both $P -> Q$ and
$Q -> P$ separately. Choose a proof
method independently for each direction.

*Prove or disprove:* Test small values, zero, -ve values and domain restrictions for a counterexample before attempting a general proof.

*Counterexample:* Find one case where $P$
is true and $Q$ is false to disprove $P -> Q$.

// 2.2: Epp 4.3
*Rational:* $x in QQ <-> x = a/b$,\
where $a,b in ZZ$, $b != 0$.\
*Rational closure:* $+, -, times, div$
(except division by zero).
*Lowest terms:* $gcd(a,b) = 1$.

*Closure:* Integers are closed under
addition, subtraction and multiplication.

// 2.3: Epp 4.4
*Divisibility:* $a divides b <-> exists k in ZZ, b = a k$.

- $(a divides b) and (b divides c) -> (a divides c)$
- $(a divides b) and (a divides c) -> (a divides (b + c))$
- $(a divides b) -> (a divides (k b))$, $k in ZZ$

// 2.4: Epp 4.5
*Proof by cases:* Split into exhaustive cases,
prove the result in each, then conclude.

*Quotient-remainder theorem:*\
$n = d q + r$, $0 <= r < d$, $d > 0$,
where $n,d,q,r in ZZ$ and $q,r$ are unique.

$q = floor(n/d)$, $r = n mod d$.

// TODO: REMOVE AFTER COVERING MOD ARITHMETIC
*Modular addition:*
$(a+b) mod m = ((a mod m)+(b mod m)) mod m$.

For divisibility proofs, consider all
possible remainders instead of actual values.

// 2.5: Epp 4.7
*Contraposition:* To prove $P -> Q$,\
assume $not Q$ and derive $not P$ ($not Q -> not P$)

// 2.6: Epp 4.7
*Contradiction:* Assume $not S$, derive an
impossibility, conclude $S$.

For $S = (P -> Q)$, assume $P and not Q$.