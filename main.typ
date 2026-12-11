#set document(title: "DMP Cheat Sheet")
#set page(paper: "a4", margin: 1cm, columns: 3)  // no page numbers, like \pagestyle{empty}
#set columns(gutter: 0.35cm)                      // \columnsep

// Compact, print-safe three-column layout
#set text(font: ("New Computer Modern", "Libertinus Serif"), size: 9.3pt)
#set par(justify: false, leading: 0.33em, spacing: 0.28em, first-line-indent: 0pt)

// Headings: bold, unnumbered
#show heading: set text(weight: "bold")
#show heading.where(level: 1): set text(size: 10.5pt)
#show heading.where(level: 1): set block(above: 0.7em, below: 0.3em)
#show heading.where(level: 2): set text(size: 9.3pt)
#show heading.where(level: 2): set block(above: 0.55em, below: 0.25em)

// itemize[noitemsep, leftmargin=*]: bullets flush with the column edge
#set list(indent: 0pt, body-indent: 0.5em, spacing: 0.12em)
#set enum(indent: 0.5em, body-indent: 0.5em, spacing: 0.12em)

#set table(inset: 3pt, stroke: 0.5pt)

// Horizontal rule, like \hrule
#let hr = block(above: 0.5em, below: 0.5em, line(length: 100%, stroke: 0.4pt))

// W1: Logic, Sets & Functions
= Statements

// 1.2: Epp 2.1–2.2
$not$ not, $and$ and, $or$ or, $->$ if…then, $<->$ iff, \ $forall$ for all, $exists$ there exists, $equiv$ same meaning

For $P -> Q$: converse $Q -> P$; inverse $not P -> not Q$; contrapositive $not Q -> not P$ (equivalent); negation $P and not Q$.
$P -> Q equiv not P or Q$; false only for T $->$ F.

// 1.2: Epp 2.2
*Biconditional:* $P <-> Q equiv (P and Q) or (not P and not Q)$ \ $equiv (P -> Q) and (Q -> P)$ \ T iff $P, Q$ match

// 1.2: Epp 2.1
*De Morgan's:* $not (A and B) equiv not A or not B$, \ $not (A or B) equiv not A and not B$

// 1.3: Epp 3.1–3.3
*Negating quantifiers:*\
$not forall x, P(x) equiv exists x, not P(x)$ \
$not exists x, P(x) equiv forall x, not P(x)$ \
$not (forall x exists y, P(x,y))
equiv exists x forall y, not P(x,y)$

Flip every quantifier; keep variable order.

*Order matters:*\ $forall x exists y, P(x, y) eq.not exists y forall x, P(x, y)$ (in general).

= Sets & Functions

// 1.1.2: Epp 1.2 (see also 6.1–6.2)
*Complement:* $A^c = U - A$ \ ($U$ = whole universe, not just $A union B$)
- $(A union B)^c = A^c inter B^c$
- $(A inter B)^c = A^c union B^c$
- Nested: innermost first, check every $x in U$

// 1.1.3: Epp 1.3 (see also 7.3)
*Composition:* $(f compose g)(x) = f(g(x))$ \ apply $g$ first (right to left)

// W2: Elementary Number Theory and Methods of Proof
= Proofs & Number Theory

*Even:* $n = 2k$; *Odd:* $n = 2k + 1$,\
where $k in ZZ$.

*Direct:* Assume $P$, derive $Q$.
*Iff:* Prove both $P -> Q$ and $Q -> P$.
*Disprove:* Find $P$ true, $Q$ false. Test zero, negatives, small values & domain restrictions.

// 2.2: Epp 4.3
*Rational:* $x in QQ <-> x = a/b$,\
where $a,b in ZZ$, $b != 0$.\
*Rational closure:* $+, -, times, div$
(except division by zero).
*Lowest terms:* $gcd(a, b) = 1$.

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

For divisibility proofs use cases on remainders.

// 2.5: Epp 4.7
*Contraposition:* To prove $P -> Q$,\
assume $not Q$ and derive $not P$ ($not Q -> not P$)

// 2.6: Epp 4.7
*Contradiction:* Assume $not S$, derive an
impossibility, conclude $S$.

For $S = (P -> Q)$, assume $P and not Q$.

// W3: Mathematical Induction
= Induction

// 3.1: Epp 5.2
*Weak induction* ($n >= n_0$): define $P(n)$; prove $P(n_0)$; IH assumes $P(k)$ for arbitrary integer $k>=n_0$; use IH to prove $P(k+1)$; conclude all integers $n>=n_0$ by induction.

*Equalities:* expose the IH, e.g.
$sum_(i=1)^(k+1) a_i = sum_(i=1)^k a_i + a_(k+1)$.

// 3.2: Epp 5.3
*Divisibility:* rewrite as a sum of multiples
of the divisor. Keep IH expression together:
$a^(k+1)-b^(k+1)$
$= b(a^k-b^k)+(a-b)a^k$.

Use separate integer witnesses for odd,
even or divisible terms.

// 3.3: Epp 5.3
*Inequalities:* expose IH in target; chain $A>B>C$. $(k+1)!=(k+1)k!$, $a^(k+1)=a a^k$; use bounds on $k$. Negative multipliers reverse inequality. $A>B <-> A-B>0$.

// 3.4: Epp 5.7
*Matrices:* $A^(k+1)=A^k A$;
substitute IH, multiply.

// 3.5: Epp 5.6–5.7
*Recurrence:* write the recurrence for
$a_(k+1)$, substitute IH for earlier terms,
simplify to target.

// 3.6: Epp 5.4
*Strong induction:* same structure, but IH
assumes $P(j)$ for every integer
$n_0 <= j <= k$; prove $P(k+1)$.

If recurrence reaches $r$ terms back,
check first $r$ base cases and start IH
at $k >= n_0+r-1$.

*Well-ordering:* every nonempty subset
of nonnegative integers has a least element.
For contradiction, show a least
counterexample implies a smaller one.

// W4: Sets & Functions
= Sets & Set Proofs

// 4.1: Epp 6.1–6.2
*Definitions:*
- $A subset.eq B <-> forall x, x in A -> x in B$
- $x in A inter B <-> x in A and x in B$
- $x in A union B <-> x in A or x in B$
- $x in A - B <-> x in A and x in.not B$

*Element proof:* Arbitrary $x in A$; use definitions to show $x in B$; conclude $A subset.eq B$. Equality: prove BOTH $A subset.eq B$, $B subset.eq A$. Union often needs cases.
*Disproof:* Find $x in A$ but $x in.not B$.

// 4.2: Epp 6.3
*Algebraic proof:* Start with one side, apply set identities until reaching the other. Justify each equality.

- Difference: $A-B = A inter B^c$
- Identity: $A union emptyset = A$, $A inter U = A$
- Universal bound: $A union U = U$, $A inter emptyset = emptyset$
- Complement: $A inter A^c = emptyset$, $A union A^c = U$
- Absorption: $A union (A inter B) = A$, $A inter (A union B) = A$
- Idempotent: $A union A = A$, $A inter A = A$
- Distributive: $A inter (B union C) = (A inter B) union (A inter C)$ (also holds with union/intersection swapped).

// 4.3
*Inclusion-exclusion:*

$|A union B| = |A|+|B|-|A inter B|$

$|A union B union C|$
$= |A|+|B|+|C|$
$- |A inter B|-|A inter C|-|B inter C|$
$+ |A inter B inter C|$

Same principle applies to probabilities.

*Multiples in* ${1, ..., N}$:
- Multiples of $d$: $floor(N/d)$.
- Divisible by both $a,b$: $floor(N/"lcm"(a,b))$.
- Use LCM, not $a b$, unless coprime.

= Functions

// 4.4–4.5: Epp 7.1–7.2
$f:A -> B$: $A$ domain, $B$ codomain. Range = actual outputs, possibly a subset of $B$.

*Injective:* $f(x_1)=f(x_2) => x_1=x_2$. Disprove with distinct inputs, equal outputs.
*Surjective:* For arbitrary $y in B$, solve $y=f(x)$; check $x in A$ and verify $f(x)=y$. Disprove with unreachable output. Multiple inputs? Fix some to 0 or 1, solve others.

*Piecewise functions:*
- Injectivity: check same-branch AND cross-branch cases.
- Surjectivity: split by desired output, construct an input for each case and check its branch condition.

*Bijective:* BOTH injective and surjective (exactly one input per output).

*Inverse:* exists as a two-sided function iff $f$ is bijective. $f^(-1)(f(x))=x$, $f(f^(-1)(y))=y$.

// 4.6: Epp 7.3
*Composition properties:*

For $g:A -> B$, $f:B -> C$:
- If both injective/surjective/bijective, composition has same property.
- $f compose g$ injective $=>$ $g$ injective (not necessarily $f$).
- $f compose g$ surjective $=>$ $f$ surjective (not necessarily $g$).
Use arrow diagrams for counterexamples.

$(f compose g)^(-1)=g^(-1) compose f^(-1)$.

= Cardinality

// 4.7: Epp 7.4
$|A|=|B|$ iff a bijection $A -> B$ exists.

To prove equal cardinality: construct a function, prove injectivity and surjectivity, conclude bijection.

*Countably infinite:* bijection with $NN$.

*Countable:* finite or countably infinite.
- $NN$, $ZZ$, $QQ$ are countably infinite.
- $RR$ and $(0,1)$ are uncountable.

Infinite sets can have the same cardinality as a proper subset.

*Example:* $E={0,2,4,...}$, $|ZZ|=|E|$:
$h(x)=cases(4x & "if" x>=0, -4x-2 & "if" x<0)$.
Branches disjoint mod 4. For $y=4k$ choose $x=k$; for $y=4k+2$ choose $x=-k-1$ ($k>=0$ integer).

*Cantor diagonal:* Assume countable; enumerate all. New valid element differs from item $n$ at input $n$; not listed, contradiction.
- Functions $f_n: ZZ^+ -> {0,1}$: $g(n)=1-f_n(n)$, so $g(n)!=f_n(n)$ and $g!=f_n$ for all $n$.
- Reals in $(0,1)$: digit $n$ = 1 if $r_n$'s digit $n$ isn't 1, else 2 (no recurring 9s).

// W5: Relations, Modular Arithmetic & Cryptography
= Relations

// 5.1: Epp 8.1–8.3, 8.5
A relation $R$ on $A$ is a subset of $A times A$.
$x R y <-> (x,y) in R$.

*Properties* (all variables in $A$):
- Reflexive: $forall x, x R x$.
- Symmetric: $x R y -> y R x$.
- Transitive: $(x R y and y R z) -> x R z$.
- Antisymmetric: $(x R y and y R x) -> x=y$.

*Proof:* Assume the LHS of the property and derive the RHS. To disprove, give one explicit counterexample.

Not symmetric does not imply antisymmetric.

*Equivalence relation:* reflexive, symmetric and transitive.

*Equivalence class:*
$[x] = {y in A | x R y}$.

Equivalence classes partition the underlying set: disjoint nonempty sets whose union is $A$.

For congruence mod $m$: reflexive $x-x=0$; symmetric $x-y=m k => y-x=m(-k)$; transitive $x-y=m a$, $y-z=m b => x-z=m(a+b)$.
Classes $[r]={m k+r | k in ZZ}$, $r=0,...,m-1$.

*Partial order:* reflexive, antisymmetric and transitive.

*Total order:* partial order where every pair is comparable: $x R y or y R x$.

= Modular Arithmetic

// 5.2: Epp 8.4
$a equiv b (mod m) <-> m divides (a-b)$.

$a mod m$ is the unique remainder $r$ with
$0 <= r < m$.

For negatives subtract the largest multiple of $m$ not exceeding $a$; $-13 mod 5=2$.

If $a equiv b (mod m)$ and $c equiv d (mod m)$:
- $a+c equiv b+d (mod m)$
- $a-c equiv b-d (mod m)$
- $a c equiv b d (mod m)$
- $a^k equiv b^k (mod m)$, $k >= 1$.

Reduce operands before calculating.
Do not cancel/divide without justification.

*Caesar cipher:* letters $A=0,...,Z=25$.
- Encrypt: $c=(m+k) mod 26$.
- Decrypt: $m=(c-k) mod 26$.

Insecure: only 25 non-trivial shifts.

= GCD & Diophantine Equations

// 5.3
*Coprime:* $gcd(a, b)=1$.

*Euclidean algorithm:*
$gcd(a, b)=gcd(b, a mod b)$.
Repeat until remainder is zero.
$gcd(a, 0)=|a|$.

*Extended Euclidean algorithm (EEA):* Find integers $x,y$: $a x+b y=gcd(a, b)$ (Bézout).
Euclidean divisions $a=b q+r$; rearrange $r=a-b q$; back-substitute from last nonzero remainder, collect coefficients; check.

*Diophantine:* $a x+b y=c$, $d=gcd(a, b)$. Solutions iff $d divides c$.
EEA: $a u+b v=d$; particular $x_0=u c/d$, $y_0=v c/d$.
General: $x=x_0+(b/d)t$,
$y=y_0-(a/d)t$, $t in ZZ$ (swap coefficients!).

*Euclid's lemma:* for prime $p$,
$p divides (a b) => p divides a or p divides b$.

*Coprime divisors:* if $a divides n$, $b divides n$
and $gcd(a, b)=1$, then $a b divides n$.

= Modular Inverses & RSA

// 5.4: Epp 8.4
*Modular inverse:* $a x equiv 1 (mod m)$ exists iff $gcd(a, m)=1$. EEA: $a x+m y=1$; inverse $x mod m$.

*RSA:* Distinct primes $p,q$; $n=p q$; $phi(n)=(p-1)(q-1)$.
Choose $1<e<phi(n)$, $gcd(e,phi(n))=1$; find $d$: $e d equiv 1 (mod phi(n))$ (EEA or inspection). Swap $e,d$ if both valid.
Public key $(n,e)$; private $(n,d)$.
Encrypt $c=m^e mod n$; decrypt $m=c^d mod n$.
Security relies on difficulty of factoring $n$.

*Repeated squaring:* compute $a^1,a^2,a^4,...$ mod $m$ by successive squaring; write $k$ as sum of powers of 2, multiply relevant remainders mod $m$.

= Fermat's Little Theorem

// 5.4
For prime $p$ and $p divides.not a$:

$a^(p-1) equiv 1 (mod p)$.

For ALL integers $a$ (even multiples of $p$):

$a^p equiv a (mod p)$.

*Large powers:* if $p$ is prime and $p divides.not a$,
reduce the exponent modulo $p-1$.

$a^k equiv a^(k mod (p-1)) (mod p)$.

Example: $3^304 equiv 3^4 equiv 4 (mod 11)$.

*FLT divisibility:* Factor divisor; show divisibility by each prime factor using FLT, combine coprime factors. Repeated factors require prime-power proofs.
E.g. $42 divides (n^7-n)$: mod 7 directly; mod 3: $(n^3)^2 n equiv n^3 equiv n$; mod 2: $n^2 equiv n => n^7 equiv n$. Combine $2,3,7$.

// W7 · C&D 1.1–1.5
= Counting and Probability

== Counting
*Product rule:* $n_1 times n_2 times ... times n_k$

*Permutations (order, no repeats):* $P(n,r)=n!/(n-r)!$.

*Combinations (unordered):* $binom(n, r) = n!/(r!(n-r)!)$.

*Repeated objects:* arrange with duplicates: $n!/(n_1! n_2! ... n_k!)$; ordered draws with replacement: $n^r$.

== Probability Rules
$S$: sample space; $A,B$: events.

*Equally likely outcomes:* $P(A) = frac(abs(A), abs(S))$

*Axioms:* $P(A) >= 0$, $P(S)=1$;
$P(union.big_i A_i)=sum_i P(A_i)$ for pairwise disjoint events; $P(emptyset)=0$.

*Complement:* $P(A^c)=1-P(A)$

*Addition:* $P(A union B)=P(A)+P(B)-P(A inter B)$

== Conditional Probability
*Conditional:* $P(A|B)=P(A inter B)/P(B)$, $P(B)>0$

*Multiplication:* $P(A inter B)=P(A|B)P(B)$.
Without replacement: update counts AND total.

*Independence:* $P(A inter B)=P(A)P(B)$

*Total probability:* $P(A)=sum_i P(A|B_i)P(B_i)$
where $B_i$ partition $S$.

*Bayes:* $P(B|A)=(P(A|B)P(B))/P(A)$

// W8 · C&D 2.1–2.6.2
= Discrete Random Variables

// 8.1 · C&D 2.1–2.2
*PMF:* $p(x)=P(X=x)$, $p(x)>=0$, $sum_x p(x)=1$.
*CDF:* $F(x)=P(X<=x)=sum_(u<=x) p(u)$.
For integer values:
$P(a<=X<=b)=F(b)-F(a-1)$;
$P(X>x)=1-F(x)$.

// 8.2 · C&D 2.3
*Expectation (mean):* $E(X)=sum_x x p(x)$;
$E(g(X))=sum_x g(x)p(x)$.

*Variance:* $"Var"(X)=E(X^2)-[E(X)]^2$;
$"SD"(X)=sqrt("Var"(X))$.

*Linear transformation:*
$E(a X+b)=a E(X)+b$;
$"Var"(a X+b)=a^2 "Var"(X)$.

// 8.1, 8.3 · C&D 2.1, 2.4
*Bernoulli:* One trial, $P(X=1)=p$, $P(X=0)=1-p$.

*Binomial:* $X tilde "Bin"(n,p)$: $n$ independent trials, constant success probability $p$.

$P(X=x)=binom(n, x)p^x(1-p)^(n-x)$, $x=0,...,n$.

$E(X)=n p$, $"Var"(X)=n p(1-p)$.

// 8.4 · C&D 2.5
*Poisson:* $X tilde "Pois"(lambda)$: event count, $lambda=$ mean in interval (rate $times$ duration).

$P(X=x)=(e^(-lambda)lambda^x)/(x!)$, $x=0,1,...$.

$E(X)="Var"(X)=lambda$, $P(X=0)=e^(-lambda)$.

*Approximation:* $"Bin"(n,p) approx "Pois"(n p)$ for large $n$, small $p$.

// 8.5 · C&D 2.6.2
*Geometric:* $X tilde "Geom"(p)$: independent trials until first success (inclusive), $x=1,2,...$.

$P(X=x)=(1-p)^(x-1)p$.

$P(X>x)=(1-p)^x$, $P(X<=x)=1-(1-p)^x$.

$E(X)=1/p$, $"Var"(X)=(1-p)/p^2$.

*Calculator:* PD $=P(X=x)$, CD $=F(x)$ (discrete).
Upper tail: $1-"Ans"$.

// W9 · C&D 3.1–3.4.1
= Continuous Random Variables

// 9.1 · C&D 3.1.1–3.1.4
*PDF:* $f(x)>=0$, $integral_(-infinity)^infinity f(x) dif x=1$.

$P(a<=X<=b)=integral_a^b f(x) dif x=F(b)-F(a)$.

$P(X=x)=0$, so endpoints don't matter.

*CDF:* $F(x)=integral_(-infinity)^x f(t) dif t$, $f(x)=F'(x)$.

$P(X>x)=1-F(x)$.

Outside support: CDF $0$ below, $1$ above.

*Uniform:* $X tilde U(a,b)$.

$f(x)=1/(b-a)$, $F(x)=(x-a)/(b-a)$ for $a<=x<=b$.

$E(X)=(a+b)/2$, $"Var"(X)=(b-a)^2/12$.

$P(c<=X<=d)=(d-c)/(b-a)$ for $a<=c<=d<=b$.

// 9.2 · C&D 3.1.5, 3.2.1
*Expectation:* $E(g(X))=integral_(-infinity)^infinity g(x)f(x) dif x$.

Use $g(x)=x$ or $x^2$ for moments; variance as W8.

*Percentiles:* $F(q)=p/100$ for $p$th percentile; median $F(m)=0.5$.

*Linearity:* $E(a X+b Y)=a E(X)+b E(Y)$.

$"SD"(a X+b)=|a| "SD"(X)$.

*Chebyshev:* $P(|X-mu|>=k sigma)<=1/k^2$.

// 9.3 · C&D 3.3
*Normal (DMP):* $X tilde N(mu,sigma)$, mean $E(X)=mu$, SD $=sigma$, variance $=sigma^2$.

$Z=(X-mu)/sigma tilde N(0,1)$; $x=mu+z sigma$.

$Phi(z)=P(Z<=z)$, $Phi(-z)=1-Phi(z)$.

$P(Z>z)=1-Phi(z)$;

$P(a<Z<b)=Phi(b)-Phi(a)$.

*Binomial approx:* $"Bin"(n,p) approx N(n p,sqrt(n p(1-p)))$ for large $n$, with $n p,n(1-p)>=10$ as a rule of thumb.

*Continuity correction* ($X$ discrete, $Y$ normal):

$P(X<=k) approx P(Y<=k+0.5)$;

$P(X>=k) approx P(Y>=k-0.5)$;

$P(X=k) approx P(k-0.5<Y<k+0.5)$.

// 9.4 · C&D 3.4.1
*Exponential:* $X tilde "Exp"(lambda)$, wait until next Poisson event, $lambda=$ rate.

For $x>=0$: $f(x)=lambda e^(-lambda x)$,
$F(x)=1-e^(-lambda x)$, $P(X>x)=e^(-lambda x)$.

$E(X)=1/lambda$, $"Var"(X)=1/lambda^2$.

*Memoryless:* $P(X>s+t|X>s)=P(X>t)$.

// W10 · C&D 3.7, 4.1–4.3.1
= Joint Distributions & Transformations

// 10.1 · C&D 3.7
*Transformation:* $Y=g(X)$.

CDF: $F_Y(y)=P(g(X)<=y)$.

For increasing $g$: $F_Y(y)=F_X(g^(-1)(y))$.

PDF: $f_Y(y)=F_Y'(y)$.

Transform bounds too. Differentiate the new CDF; do not just substitute into the old PDF.

// 10.2 · C&D 4.1
*Joint PMF:* $p_(X,Y)(x,y)=P(X=x,Y=y)$.

*Normalisation:* $sum_x sum_y p_(X,Y)(x,y)=1$.

*Marginal PMFs:*
$p_X(x)=sum_y p_(X,Y)(x,y)$;
$p_Y(y)=sum_x p_(X,Y)(x,y)$.

*Joint PDF probability:* integrate over event within support:
$P(a<=X<=b,c<=Y<=d)=
integral_a^b integral_c^d f_(X,Y)(x,y) dif y dif x$.
Full support integral $=1$.

*Marginal PDFs:*
$f_X(x)=integral f_(X,Y)(x,y) dif y$;
$f_Y(y)=integral f_(X,Y)(x,y) dif x$.

Hold other variable constant; marginal = 0 outside support.

*Independence:* Joint = product of marginals for all pairs (PDFs: almost everywhere). One counterexample within a continuous region suffices.

// 10.3 · C&D 4.2
*Joint expectation:*

Discrete:
$E(g(X,Y))=sum_x sum_y g(x,y)p_(X,Y)(x,y)$.

Continuous:
$E(g(X,Y))=integral integral g(x,y)f_(X,Y)(x,y) dif y dif x$.

*Covariance:* $"Cov"(X,Y)=E(X Y)-E(X)E(Y)$.

*Correlation:* $"Corr"(X,Y)="Cov"(X,Y)/("SD"(X)"SD"(Y))$.

$-1<="Corr"(X,Y)<=1$ (nonzero SDs).

Independent $==>$ zero covariance; converse false.

Correlation does not imply causation.

// 10.4 · C&D 4.3.1
*Linear combinations:* $Z=a X+b Y$.

$E(Z)=a E(X)+b E(Y)$ (always).

$"Var"(Z)=a^2 "Var"(X)+b^2 "Var"(Y)+2 a b "Cov"(X,Y)$.

Independent: $"Cov"(X,Y)=0$.

For $Z=sum_i a_i X_i$: $E(Z)=sum_i a_i E(X_i)$; if mutually independent, $"Var"(Z)=sum_i a_i^2 "Var"(X_i)$.

*PDF of sum (convolution):* $Z=X+Y$.

$f_Z(z)=integral_(-infinity)^infinity f_(X,Y)(x,z-x) dif x$.

If independent:
$f_Z(z)=integral_(-infinity)^infinity f_X(x)f_Y(z-x) dif x$.

Choose bounds where both PDFs are supported.

// 11.1 · C&D 4.4
= Conditional Distributions

*Conditional PMF/PDF:* Joint divided by marginal of given variable (positive denominator):

$p_(X|Y)(x|y)=frac(p_(X,Y)(x,y), p_Y(y))$;

$f_(X|Y)(x|y)=frac(f_(X,Y)(x,y), f_Y(y))$.

Independence iff conditional = marginal (where defined; a.e. for PDFs).

*Conditional expectation:*

$E(g(X)|Y=y)=sum_x g(x)p_(X|Y)(x|y)$

or $integral g(x)f_(X|Y)(x|y) dif x$.

$"Var"(X|Y=y)=E(X^2|Y=y)-E(X|Y=y)^2$.

*Total expectation:* $E(X)=E(E(X|Y))$.

*Total variance:* $"Var"(X)=E("Var"(X|Y)) + "Var"(E(X|Y))$.

Outer expectation/variance uses marginal of $Y$ as weights, not values of $Y$.

// 11.2 · C&D 4.5.1–4.5.2, 4.5.4
= Limit Distributions

*Random sample:* $X_1,...,X_n$ i.i.d. (independent, identically distributed), each mean $mu$, SD $sigma$, variance $sigma^2$.

*Sample total:* $T=sum_(i=1)^n X_i$.
Mean $E(T)=n mu$, $"Var"(T)=n sigma^2$, $"SD"(T)=sqrt(n) sigma$.

*Sample mean (avg):* $overline(X)=T/n$.
Mean $E(overline(X))=mu$, $"Var"(overline(X))=sigma^2/n$, $"SD"(overline(X))=sigma/sqrt(n)$.

*CLT:* Large $n$, $0<sigma^2<infinity$: \
$T approx N(n mu,sqrt(n) sigma)$; \
$overline(X) approx N(mu,sigma/sqrt(n))$. \
Normal population: exact for any $n$.

*Standardise:* $Z=(T-n mu)/(sqrt(n) sigma)$ or $(overline(X)-mu)/(sigma/sqrt(n))$.

*Law of Large Numbers:* $P(|overline(X)-mu|>epsilon) -> 0$ as $n -> infinity$ for every $epsilon>0$ (finite mean).
