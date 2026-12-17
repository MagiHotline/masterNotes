#import "../../../conf.typ": *

#show: conf.with(
  title: "Logic in AI",
  profs: [Margherita Zorzi],
  accademic_year: "2026/2027",
)

= Introduction

There are two main goals for this course:

- Introducing a notion of deduction 
- Introducing Curry Howard Isomorphism, that connect the notion of computation with the notion of deduction. A proof is just a mathematical object that can be manipulated and transformed.

#def(title: "Logical System")[
  A logical system has at least three components: 
  
  - Syntax (an alphabet, a grammar, a set of well-formed formulas)
  - Semantics (in order to link a meaning to the syntax)
  - Deductive system (a set of rules to derive new formulas from the existing ones)
]

Perhaps, in the past you have encountered a logical system like Natural Deduction, tableaux, or sequent calculus.

== Areas of interest

There are several applications of logic in AI, took directly from SOTA (state of art) papers: 

- * 'Theoritical' Computer Science*: automata, formal languages, computability or recursion theory, complexity theory, etc.
- *Artificial Intelligence*: deduction systems (proof theory), expert systems, NLP, automated proof, multi-agent systems, etc.
- *Programming Languages*: logical programming, resolution functional programming, semantics, type systems, etc.
- *Software Engineering*: program verification, program design, speficications, etc.
- *Hardware*: circuit design verification, etc.

== Roadmap 

We will be following a roadmap that is based on the following topics:

+ Propositional logic 
  - Natural deduction, with which we will use it to reason about logical principles.
+ First Order Logic  
+ Intuitionistic logic 
  - $underbrace(tack phi arrow.l.r.long.double tack.rr phi, arrow.l)$
  - $lambda$ calculus
  - Curry Howard
+ Modal Logics $ballot, diamond$

= Propositional Logic 

We are going to start with propositional logic, which is the simplest logical system.

== Syntax 

Propositional logic is composed by: 

- Proposition symbols: AT = ${p_0, p_1, p_2, dots,} union bot$ ($abs(NN) = aleph_0$)
- Connectives: 
  - Negation: $not phi$
  - Conjunction: $phi and psi$
  - Disjunction: $phi or psi$
  - Implication: $phi arrow.r psi$
  - Bi-implication: $phi arrow.l.r psi$
- Auxialiary symbol: $( , )$

The set PROP of propositions is the _smallest_ set $X$ with the properties:

+ $p_i in X (i in NN), bot in X$
+ $phi, psi in X arrow.double (phi and psi), (phi or psi), (phi arrow psi), (psi arrow.r.l phi) in X$
+ $phi in X arrow.double (not phi) in X$

We need the following induction principles in order to use proof by induction:

#thm(title: "Induction Principle", [
  Let $A$ be property when $A(phi)$ holds for all $phi in$ PROP if: 
  + $A(p_i)$ holds for all $i in NN$ and $A(bot)$ holds
  + $A(phi)$ and $A(psi)$ hold implies $A(phi and psi)$, $A(phi or psi)$, $A(phi arrow psi)$, $A(psi arrow.l.r phi)$ hold
  + $A(phi)$ holds implies $A(not phi)$ holds 
]) <label:indprinc>

#thm(title: "Definition by Recursion", [
  Let mappings $H_(ballot) : A^2 arrow A$ and $H_(not) : A arrow A$ be given and let $H_("at")$ be a mapping from the set of atoms into $A$,
  then there exists exactly one mapping $F: "PROP" arrow A$ such that
  /*
  $
    cases(
      F(phi) &= H_("at")(phi) "if" phi in AT,
      F(phi ballot psi) &= H_(ballot)(F(phi), F(psi)),
      F(not phi) &= H_(not)(F(phi)
    )
  $
  */
])

#thm(title: "Primitive Recursion", [
  $exists ! f : NN arrow NN$ and $h : NN times NN arrow NN$
  where $c in NN$ such that $f(0) = c$ and $forall n in NN, f(n + 1) = H(f(n))$: 
  - $Omega$ class of satisfying sets $Z$
    - $
    (0,c) in Z, (n,x) in Z arrow.double (s(n), h(n,x))
    $ 
    - $
    f "intersection of all the sets above"
    $
    - $
        f "is a set and in" Omega  
      $
We prove by induction that $forall n in NN, exists! a in NN$ such that 
$s tack (n,a) in f$.

- *Base case*: $(0,c) in f$ by definition. Suppose $exists d eq.not c$ and $f backslash {(0,d)}$ is satisfied and properly contained in $f$. 
Since I am violating the fact that $f$ is the smallest one, this is impossible. 
  - *Inductive case*: Suppose $exists ! w (i,w) in f$. By construction of $f$: 
  $
      (s(i), h(i,w)) in f
  $
  suppose $c eq.not h(i,w) "s.t." (s(i), e) in f$. 
  $
    f backslash {(s(i), e)} "is satisfied and properly contained in" f \
    arrow.double "impossible"
  $

])

== Semantics

The following two definitions are equal: 

#def(title: "1", [
  A mapping $v: "PROP" arrow {0,1}$ is a valuation if: 
  - $v(p_i) in {0,1}$ for all $i in NN$ and $v(bot) = 0$
  - $v(phi and psi) = min(v(phi), v(psi))$
  - $v(phi or psi) = max(v(phi), v(psi))$
  - $v(phi arrow psi) = max(1 - v(phi), v(psi))$
  - $v(phi arrow.l.r psi) = 1 arrow.double.l.r v(phi) = v(psi)$
  - $v(not phi) = 1 - v(phi)$ 
])

#def(title: "2", [
  A mapping $v: "PROP" arrow {0,1}$ is a valuation if: 
  - $v(p_i) in {0,1}$ for all $i in NN$ and $v(bot) = 0$
  - $v(phi and psi) = 1$ iff $v(phi) = v(psi) = 1$
  - $v(phi or psi) = 1$ iff $v(phi) = 1$ or $v(psi) = 1$
  - $v(phi arrow psi) = 0$ iff $v(phi) = 1$ and $v(psi) = 0$
  - $v(phi arrow.l.r psi) = 1$ iff $v(phi) = v(psi)$
  - $v(not phi) = 1$ iff $v(phi) = 0$
])

== Tautology 

#def(title: "3", [
  Let $Gamma$ be a set propositions, $phi$ is a tautology if $forall v$ valuation, 
  $
    Gamma tack.rr arrow.double.r.l forall v: ([psi]_v = 1 " for all " psi in Gamma) arrow.double.r.l [phi]_v = 1
  $
])
 
=== Reductio ad absurdum 

What does it mean having the bottom as a logical consequence? We have: 

$
  Gamma, not alpha tack.rr bot arrow.double Gamma tack.rr alpha
$

Let's provide a valuation for the bottom symbol. 

$
  forall v. [abs(bot)]_v = 0
$

But if I have something like this: 

$
  Delta tack.rr bot 
$
Let's try to reason about it using the definition: 
$
forall v. [abs(Delta)]_v = 1 arrow.double [abs(bot)]_v = 1
$
Now let's see the meta-conjuction as a disjunction using this theorem: 
$
  A arrow B := not A or B
$

So: 
$
  underbrace([abs(Delta)]_v eq.not 1, forall v. exists gamma in Delta "s.t." [abs(gamma)]_v = 0) or underbrace([abs(bot)]_v = 1, "false")
$

This is the meaning of having the bottom has a logical consequence. So: 

$
  forall v . exists gamma in Delta "s.t." [abs(gamma)]_v = 0 arrow Gamma union {not alpha} "unsat so" Gamma tack.rr alpha 
$

From this, we get the following principles:

- $not alpha arrow.double.l.r.long alpha arrow bot$ 
- $Gamma, alpha tack.rr beta arrow.double.long.l.r Gamma tack.rr alpha arrow beta$
Let's unwrap this using the rules we have just shown: 

$
  Gamma, not alpha tack.rr bot arrow.double.long not alpha arrow bot 
$

So we can derive intuitively the following:

$
  not not alpha equiv alpha
$

We proved the left ($arrow.l$) direction, but let's now prove the right ($arrow.r$) direction:

$
  forall v. ([abs(Gamma)]_v = 1 arrow.double [abs(alpha)]_v = 1) arrow.double.long.l.r forall v. ([abs(Gamma)]_v = 1 arrow.double [abs(not not alpha)]_v = 1)
$

== Natural Deduction

We now consider the persective of the so-called: inference making. 
The origin of modern notion of inference making? 
*David Hilbert* proposed a system called *Hilbert-style Deductive System* which is a set of axioms and inference rules. Several mathimaticians understood that this style is not very close to the usual practice of reasoning, so Gentzen proposed *Sequent Calculi* and *Natural Deduction*. In the 60', Dag Brawitz structured Natural Deduction and wrote a beutiful reference called *Natural Deduction: A Proof Theoritical Study*, which is the very first step towards automated theorem proving. 

The structure of Natural Deduction is based on the notion of a _proof tree_, which is a tree where each node is a formula and each edge is an inference rule. The root of the tree is the conclusion and the leaves are the premises.

#align(center, 
prooftree(rule(
  label: [Label],
  name: [Rule name],
  [Premise 1],
  [Premise 2],
  [Premise 3],
  [Conclusion],
)
))

There are usually two kind of rules: 

- *Introduction rules*: they introduce a new connective in the conclusion.
- *Elimination rules*: they eliminate a connective from the premises.

For example: 

// Elimination of implication 
- Elimination rule for implication: #align(center, 
prooftree(rule(
  name: $arrow E$,
  $phi arrow psi$,
  $phi$,
  $psi$,
)))
- Introduction rule for implication: #align(center,
prooftree(rule(
  name: $arrow I$,
  $Gamma, phi tack psi$,
  $Gamma tack phi arrow psi$,
)))

Let's prove some basic tautologies: 

- $A arrow A$
#align(
center,
prooftree(rule(
  name: $arrow I^1$,
    $[A]^1$,
  $A arrow A$,
))
)

Let's now add the *Conjunction* rule: 

- Introduction rule for conjunction: #align(center,
prooftree(rule(
  name: $and I$,
  $phi$,
  $psi$,
  $phi and psi$,
))
)
- Elimination and introduction rule for conjunction: #align(center, [
#prooftree(rule(
  name: $and E_1$,
  $phi and psi$,
  $phi$,
))
#prooftree(rule(
  name: $and E_2$,
  $phi and psi$,
  $psi$,
))
]
)
- Introduction and elimination rule for disjunction: #align(center, [
#prooftree(rule(
  name: $or I_1$,
  $phi$,
  $phi or psi$,
))
#prooftree(rule(
  name: $or I_2$,
  $psi$,
  $phi or psi$,
))
#prooftree(rule(
  name: $or E$,
  $phi or psi$,
  $Gamma, phi tack chi$,
  $Gamma, psi tack chi$,
  $Gamma tack chi$,
))]) Elimination rule for disjunction is a bit more complex, since it requires two premises and a conclusion and it introduce proof by cases.
- Ex falso: #align(center,
  prooftree(rule(
    name: $bot E$,
    $bot$,
    $phi$,
  ))
) Ex falso is accepted also in intuitionistic logic, but the following is not:
- Reductio ad Absurdum (RAA), a *strong* classical principle
#align(center, 
  prooftree(
    rule(
      name: "RAA",
      $Gamma, not phi tack bot$,
      $Gamma tack phi$,
    )
  )
)
- Tertium non datur: #align(center, 
  prooftree(
    rule(
      name: "TND",
      $phi or not phi$,
    )
  )
)

  In a classical context you always know if a formula is true or false.
  In order to prove this, I need to use the RAA rule.

  #align(center, 
  prooftree(
    rule(
    name: $arrow E$,
    rule(
      $not alpha or alpha$,
      $not (alpha or not alpha)$,
      $bot$,
    ),
    $alpha or not alpha$
    )
  ))

  // Continua a casa


#thm(title: "Pierce's law", [
  Pierce's law is a theorem in propositional logic that states:
$
  ((P arrow Q) arrow P) arrow P
$ 
])

The computational equivalent of Pierce's law is the type of the constructor *call_cc* in Scheme. The derivation of Pierce's law is interesting since
we need to use the classical principles: 

#align(center, 
  prooftree(
    rule(
      name: $arrow I^3$,
      rule(
        name: $"RAA"^2$,
        rule(
          name: $arrow E$,
          rule(
            name: $arrow E$,
            rule(
              name: $arrow I^1$,
              rule(
                name: "EF",
                rule(
                  name: $arrow E$,
                  $[alpha]^1$,
                  $[not alpha]^2$,
                  $bot$,
                ),
                $beta$
              ),
              $alpha arrow beta$
            ), 
            $[(alpha arrow beta) arrow alpha]^3$,
            $alpha$
        ),
        $not alpha$,
        $bot$
      ), 
      $alpha$
    ),
    $((alpha arrow beta) arrow alpha) arrow alpha$
  )
  )
)

This is the derivation of the Pierce's law.
Redundant rules can be eliminated, in some other deductive systems, but in Natural Deduction we need to keep them so we can close the derivation tree.

=== Derivation 

A derivation $phi$ is a finite tree of formulas where each node is a formula and each edge is an inference rule. The root of the tree is the conclusion and the leaves are the premises.

#def(title: "Derivability", [
  Let $cal(L)$ be a language and $Gamma$ a set of formulas

    + $Gamma subset.eq "WFF"_(cal(L))$ derives $phi$ ($Gamma tack phi$) if there exists $Pi / phi$ s.t. $cal(H)p[Pi] subset.eq Gamma$
    + $phi$ is a theorem if $emptyset tack phi$
])

#def(title: "Eliminability", [
  An inference rule $R$ is eliminable if for each derivation $Pi / phi$ in which $R$ is used there exists another derivation $Pi^* / phi$ in which $R$ is not used and $cal(H)p[Pi^*] subset.eq cal(H)p[Pi] subset.eq Gamma$.
])

#def(title: "Equivalence", [
  Let's take two different deductive systems $I$ and $J$. $I$ and $J$ are equivalent if:
  $
    forall Gamma, phi, Gamma tack_I phi arrow.double.long.r.l Gamma tack_J phi
  $ 
])

Exercise for home: Prove that we can sussume / replace in the derivation,
EX FALSO by RAA and in the hint is copying the following proof: 

#thm(title: "Example", [
Let's define $cal(N)$ natural deduction, with this set of rules: {EF, RAA, TND, $arrow I\/E$, $and I\/E$, $or I \/E$}.

$
  cal(N)^* := cal(N) backslash {"RAA"} union {"TND"}
$

*and $cal(N)$ and $cal(N)^*$ are equivalent.*
])
Proof: 
$
  forall phi$ $Pi / phi$ in $cal(N), exists Pi^* / phi$ in $cal(N)^*
$
$
  cal(H)p[Pi] = cal(H)p[Pi^*]
$
+ Base case: $Pi equiv phi$ is a derivation of length 1, then $Pi^* = Pi$.
+ Inductive step: $Pi = frac(Pi_1 dots Pi_k , phi)r$
  1. $r eq.not "RAA"$ by IH 
  $
    frac(Pi_1^* dots Pi_k^*, phi)r = Pi^*
  $
  2. $r = "RAA"$

  $
    Pi = prooftree(
      rule(
        name: "RAA",
        Pi_1,
        phi
      )
    )
  $

  $
    Pi^* = prooftree(
      rule(
        name: "TND",
        Pi_1^*,
        phi
      )
    )
  $

  FINIRE A CASA

== Soundness and Completeness


There are two main property about a logic that we would like to connect: syntax and semantics. To do that, we want to have soundness and completeness for the System.

$
  tack phi arrow.double.long.l.r tack.rr phi
$

Where $arrow.double.long$ is *soundness* and $arrow.double.long.l$ is *completeness*.

There's a nice application of the soundness theorem which is the following one: 

Note: 
$
tack phi arrow.long.double tack.rr phi tilde tack.rr.not phi arrow.long.double tack.not phi
$
since 
$
  A arrow B arrow.double.l.r not B arrow A
$

= First Order Logic

First Order Logic is a logical system that extends propositional logic by adding quantifiers and variables. It allows us to reason about objects and their properties. 

Sometimes I would like to express a formal language. 
Let's take this language: 

$
  cal(L) = {a^n b^n | n >= 0}
$

We have an alphabet: 

$
  <r_1, dots, r_n; a_1, dots, a_m; k > " with " r_i >= 0, a_j > 0
$

- Predicate symbols: $P_1, dots, P_n$ where $n$ is the arity of the predicate.
- Function symbols: $f_1, dots, f_m$ where $m$ is the arity of the function.
- Constant symbols: $c_1, dots, c_k$ where $k$ is the number of constants.
- Variables: $x_1, dots, x_l$ where $l$ is the number of variables. (countably many: $|"VAR"| = aleph_0$)
- Connectives: $not, and, or, arrow, arrow.l.r, bot, forall, exists$
- Auxialiary symbols: $(, )$

#def(title: "Terms", [
  TERM is the smallest set $X$ with the properties: 

  - $c_i in X (i in I)$ and $x_i in X (i in N)$.
  - $t_1, dots, t_(a_i) in X arrow.long.double f_i(t_1, dots, t_(a_i)) in X$ for $1 <= i <= m$.

  TERM is our _set of terms._
])

#def(title: "Formulas", [
  FORM is the smalles set $X$ with the properties:
  - $bot in X; P_i in X$ if $r_i = 0; t_1, dots, t_(r_i) in$ TERM $arrow.long.double P_i(t_1, dots, t_(r_i)) in X; t_1, t_2 in$ TERM $arrow.double t_1 = t_2 in X$,
  - $phi, psi in X arrow.long.double (phi and psi), (phi or psi), (phi arrow psi), (psi arrow.l.r phi) in X$,
  - $phi in X arrow.long.double (not phi) in X$,
  - $phi in X arrow.long.double (forall x_i phi), (exists x_i phi) in X$.  
])

#thm(title: "Induction for terms", [
  Let $A(t)$ be a property of terms. If it holds for $t$  a variable or a constant and if $A(t_1), dots A(t_n) arrow.double A(f(t_1, dots, t_n))$ for all function $f$ then $A(t)$ holds for all $t in$ TERM.
])

#thm(title: "Induction for formulas", [
  Let $A(phi)$ be a property of formulas. If:

  - $A(phi)$ for atomic $phi$
  - $A(phi)$ and $A(psi)$ implies $A(phi and psi), A(phi or psi), A(phi arrow psi), A(psi arrow.l.r phi)$
  - $A(phi)$ implies $A(not phi)$
  - $A(phi)$ implies $A((forall x_i)phi, A((exists x_i)phi)$ for all $i$ then $A(phi)$ holds for all $phi in$ FORM.
])


#def(title: "Free variables", [
  The set $"FV"(t)$ of free variables of $t$ is defined by: 

  - $"FV"(x_i) := {x_i}$, $"FV"(overline(c)_i) := emptyset$
  - $"FV"(f_i(t_1, dots, t_(a_i))) := "FV"(t_1) union dots union "FV"(t_n)$
])


#def(title: "Free variables for formuals", [
  The set $"FV"(t)$ of free variables of $t$ is defined by: 

  - $"FV"(P(t_1, dots, t_n)) := "FV"(t_1) union dots union "FV"(t_n)$
  - $"FV"(t_1 = t_2) := "FV"(t_1) union "FV"(t_2)$
  - $"FV"(phi and psi) := "FV"(phi) union "FV"(psi)$, $"FV"(phi or psi) := "FV"(phi) union "FV"(psi)$, $"FV"(phi arrow psi) := "FV"(phi) union "FV"(psi)$, $"FV"(psi arrow.l.r phi) := "FV"(phi) union "FV"(psi)$
  - $"FV"(forall x_i phi) := "FV"(exists x_i phi) := "FV"(phi) - {x_i}$
])

#def(title: "Closed variables", [
  $phi$ is closed variable if 
  $
    "FV"(phi) = emptyset
  $
  A closed formula is also called a _sentence_. 
  A formula without quantifiers is called _open_ formula. 
])

#def(title: "Subformulas", [
  A subformula can be inductively defined:
  - $"sub"(phi) = {phi}$
  - $"sub"(phi dot.big psi) = "sub"(phi) union "sub"(psi) union {phi dot.big psi}$ for $dot.big in {and, or, arrow, arrow.l.r}$
  - $"sub"(not phi) = "sub"(phi) union {not phi}$
  - $"sub"(forall x_i phi) = "sub"(exists x_i phi) = "sub"(phi) union {forall x_i phi, exists x_i phi}$
])

#def(title: "Free and Bound occurrences", [
An occurence of a variable $x$ in $delta$ is BOUND, if $x$ occurs in $phi in "sub"{delta}$ and $phi equiv {"Q"x.phi}$ ... FINIRE A CASA
])

#def(title: "Substitution", [
  We define substitution of a variable $x$ with a term $t$ in a formula $phi$ as follows:
  $
    phi[t\/x]
  $
  if $x$ is free:
  $
  phi[t\/x] = (dots t dots)
  $
  if $x$ is bound:
  $
  phi[t\/x] = (dots x dots)
  $
  So $t$ needs to be free for $x$ in $phi$.
])


But first let's show some other theorem using Natural Deduction.

#ex[
  _Proof._ $
  tack underbrace((phi arrow exists x.phi(x)),alpha) arrow underbrace(exists x. (phi arrow psi(x)), beta)
  $

  This is not a theorem in general, we'll need to fix some constraints: $x in.not F V(phi)$. 
  We could try to understand if we are dealing with classical principles. Let's break down how to approach this derivation:
    - ($phi arrow exists x. phi(x)$) will probably need to be derived using the $arrow I$ rule, so we need to assume $phi$ and derive $exists x. phi(x)$. So 
    $
      (phi arrow exists x . psi(x)) in cal(H)p[Pi]
    $
    - I 'destroy' these subformulas: $phi arrow exists x. psi(x)$ since I want to extract the body formula $psi$ and use it inside the second part of the theorem. The idea is to use $psi(x) in beta$.
    - $exists x. psi(x)$ eliminate the $exists$ and derive from $psi(x)$ something of interest like $beta$ with $exists E$.
    - Try to start from $not beta$ to derive $bot$ and then derive $beta$.)

  #prooftree(
      rule(
        rule(
          rule(
            rule(
              rule(
                rule(
                  rule(
                    name: $not E$,
                    rule(
                      name: $exists E^1$,
                      rule(
                        name: $arrow E$,
                        $[phi]^2$,
                        $[phi arrow exists x. psi]^4$,
                        $exists x. psi$,
                      ),
                      rule(
                        name: $exists I$,
                        rule(
                          name: $arrow I$,
                          $[psi]^1$,
                          $phi arrow psi$,
                        ),
                        $exists x. (phi arrow psi)$,
                      ),
                      $exists x. (phi arrow psi)$,
                    ),
                    $[not (exists x. (phi arrow psi))]^3$,
                    $bot$,
                  ),
                  $psi$
                ),
                $phi arrow psi$
              ),
              $exists x . (phi arrow psi)$
            ),
            $[not (exists x. (phi arrow psi))]^3$,
            $bot$
          ),
          $exists x. (phi arrow psi)$
        ),
      $(phi arrow exists x . psi) arrow (exists x. (phi arrow psi(x)))$
    ) 
  )
]

== Completeness Theorem

We want to prove exactly this:
$
  tack.rr phi arrow.double.long tack phi
$
_If for each structure it's satisfafiable then we can derive it._ 
This proof was firstly formulated by Kurt Godel. 
Before jumping into the proof wen need to introduce an important concept of *Consistent Sets*.
Note that $W F F$ stands for the set of well-formed formulas.
$
  Gamma subset.eq W F F_(cal(L)) &"is consistent if" Gamma tack.not bot\
  & "not consistent if" Gamma tack bot 
$

We also need to introduce the notion of _maximally consistent sets_.
#prop(title: "Characterization of inconsistent Set")[
  $
  Gamma tack bot arrow.long.double.l.r forall phi . Gamma tack phi arrow.long.double.l.r exists phi . Gamma tack phi and Gamma tack not phi
  $
]

#def(title: "Maximally consistent set")[
  $
  Gamma tack.not bot &Gamma "is maximally consistent if " Delta tack.not bot, Gamma subset.eq Delta arrow.long.double Gamma = Delta
  $
]

Let's define these other propositions:

#prop(title: "Proposition 1")[
  $
    Gamma subset.eq W W F_(cal(L)) "if" Gamma tack bot "then" forall L "interpration"\
    U and rho_U, rho_U tack.rr Gamma
  $
  If theres a structure that satisfy Gamma, the set is consistent. Equivalently: 
  $
    "if" exists U.rho_U s.t. U . rho_U tack.rr Gamma arrow.long.double Gamma tack.not bot
  $
]

Our main proposition GOAL is: 
$
  Gamma subset.eq (W W F)_(cal(L)) "if" Gamma tack.not "then" Gamma "sat".
$
This is the key result for the completeness theorem. 

=== Proof 

We'll include only a fragment of the possible connectives: ${and, arrow, bot, forall}$.
But we want to reason in an existential style since it's better to find a weakness in respect to find a universal argument. Let's define some abbreviations like:
$
  not phi := phi arrow bot\
  exists x. phi := not forall x. not phi
$
The first defintion is the one of *Henkin Set*: 

#def(title: "Henkin Set")[
  $Gamma subset.eq (W F F )_cal(L)$ is an Henkin Set if for each $exists x. phi(x)$ there exists a constant $c$ such that:
  $
    Gamma tack  exists x . phi(x) arrow phi(c)
  $
  Notice that we extending the language.
]

#prop(title: "Proposition 2")[
  If $Gamma$ is an Henkin Set and $Delta subset.eq W F F_cal(L)$ with respect $Gamma subset.eq Delta$, $Delta$ is an Henkin Set. 
]

We'll now have to introduce the notion of 'H-extension'.

#def(title: "H-extension")[
  This defintion is split in two parts:
  - $L$ language, we call 'H-extension' of $L$ a new language $L^H$ obtained by adding to the set of constants of $L$ the following set: 
  $
    H C = {c_phi | exists x . phi "is an L formula" }
  $
  - Given $Gamma subset.eq W F F_cal(L)$, the 'H-extension' of $Gamma$ with $L^H$ formulas is:
  $
    Gamma union {exists x. phi(x) arrow phi(c_phi) | exists x. phi "is in" L "and" c_phi in H C  }
  $
]

So I would like to connect derivability from the L language also in the H-extension.

#lemma(title: "Lemma 4")[
  Suppose $Gamma union {phi}$ and $Gamma tack phi$. If I am deriving this in the H-extension of the language then I can derive it in the original language.
  $
    Gamma tack_(L^H) phi arrow.long.double.l.r Gamma tack_L phi
  $
  The cardinality fo the language: 
  $
    hash[cal(L^H)] = hash[cal(L)] \
    hash[cal(L)] = max(hash[R], hash[F], hash[C], aleph_0)
  $


  #ex[
  We know that $aleph_0 = abs(NN)$. 
  Also $abs(ZZ) = abs(QQ) = aleph_0$. Also if I take the set of $abs("Prime") = aleph_0$. If you can find a bijection between the set of natural numbers and another set, you can say it's countable.
  Also $abs(RR) = 2^(aleph_0).$
  ]
]

We skip the proof of the Henkin extension (Lemma 5), but we can say that it is a very important result in order to prove the completeness theorem.

#lemma(title: "Lemma 6")[
  $Gamma$ formulas is $W F F_cal(L)$,
  $
    forall phi in cal(L), underbrace(Gamma^H,"Henkin Extension") tack phi arrow.long.double Gamma tack phi
  $
]

Another proposition that follows:

#prop(title: "Proposizione 7")[
  $Gamma subset.eq W F F_cal(L)$, if $Gamma$ consistent ($Gamma tack.not bot$) $arrow.double.long$ $Gamma^H tack.not bot$.
]

#def(title: "Henkin Closure")[
  $Gamma subset.eq W F F_cal(L)$, consider the following sequence:
  $
    &Gamma_0 = Gamma " if " L = L_0\
    &Gamma_(i+1) = (Gamma_i)^H " if " L_(i+1) = L_i^H
  $ 
  The *Henkin closure* of $Gamma$:
  $
    Gamma^* = union_{i in NN} Gamma_i "     " L^* = union_{i in NN} L_i
  $ 
]

#thm(title: "Theorem 9")[
  $Gamma subset.eq W F F_cal(L)$ and $Gamma tack.not bot$:

  + $\#[Gamma^*] = \#[Gamma]$
  + $Gamma^* tack.not bot$ (This proof is _required_)
  + $Gamma^*$ is a Henkin Set
  + $forall phi in W F F_cal(L)$, $Gamma^* tack phi arrow.double Gamma tack phi$ 
]

If you want to a more classical proof, we need to use a very different semantics 
for the first order language: 

#ex()[
  _Proof of Point 2 of Theorem 9_:
  $
    Gamma^* tack.not bot
  $
  Suppose $Gamma^* tack bot$. Then there exists a finite set $Sigma^0$ ($Sigma^0 subset.eq Gamma$) such that
  $Sigma^0 tack bot$ and $Sigma^0 eq.not emptyset$.
  $Sigma^0 = {phi_0, dots, phi_n}$, there exist $n$ such that:
  $
    Gamma_i_i, dots, Gamma_i_n "in the Henkin sequence" ("not nec" Gamma_i_j eq.not Gamma_i_z)
  $
  such that $phi_1 in Gamma_i_1$, dots, $phi_n in Gamma_i_n$.
  Let $m = max(i_1, dots, i_n)$ then $Sigma^0 subset.eq Gamma_m$. 
  $
    Gamma_m tack bot arrow.long.double "impossible"
  $
]

#lemma(title: "Intermezzo: Zorn's Lemma (Hausdroff's' 1914)")[
  Let $<U, <= >$ be a partially ordered set such that every $V subset.eq U$ which is
  totally ordered by $<=$ has an upper bound in $U$. Then $U$ has a maximal member $z$
  w.r.t  $<=$ (no $x in U$ such that $x >= z$).

  Zorn's Lemma is equivalent to _Axiom of Choice_. 
]

#thm(title: "Theorem 10 (Lindenbaum's Lemma)")[
  $Gamma subset.eq W F F_cal(L)$, $exists Gamma^"MC"$, $Gamma subset.eq Gamma^"MC"$ such that:
  $
    Gamma^"MC" "maximally consistent"\
    Gamma^"MC" "is an Henkin Set"
  $


#ex()[
  _Proof._
  Given that $Gamma^*$ is consistent and Henkin.
  $
    E(Gamma^*) = { Delta | Delta tack.not bot, Delta subset.eq W F F_cal(L), Gamma^* subset.eq Delta}
  $
  Take $<E(Gamma^*), subset.eq>$, which is a partially ordered set.
  Let $Sigma = union.big_k Delta$ where $k$ is a chain in $E(Gamma^*)$.

  - $Sigma$ is an upper bound of $k$. 
  - $Sigma tack.not bot$.

  For RAA, suppose $Sigma tack bot$. As for the previous proofs, there exists $Sigma^0 subset Sigma$
  such that $Sigma^0 tack bot$ which is not empty and I can say that $Sigma^0 = {phi_1, dots, phi_n}$. 
  then $exists n$ elements $k_1, dots, k_n$ is the chain $k$ such that $phi_1 in underbrace(k_1, Delta_i_j), 
  dots, phi_n in underbrace(k_n, Delta_n_j)$.
  Since $K$ is an ordered chain ($subset.eq$), $exists K^+$ such that $Sigma^0 subset.eq K^+ arrow.double K^+ tack bot$.
  Which is not possible.  

  By Zorn's Lemma, if we consider the construction $< E(Gamma^*), subset.eq >$ has an upper bound $(Gamma^*)^"MC"$
  which is an Henkin Set and also maximally consistent. 
  So $Gamma subset.eq Gamma^*$. $square$
]
]
In order to prove satisfiability, we need to define at least one model for the maximally consistent Henkin Set.
We have to indroduce the notion of _syntactical modal_.

#prop(title: "Proposition 11")[
  $Gamma$ is maximally consistent: 

  + $Gamma$ clsoed under derivability 
  + $forall phi in W F F_cal(L), phi in Gamma "or" not phi in Gamma$
  + $forall phi. not phi in Gamma arrow.double.long.l.r not phi in.not Gamma$
  + $forall phi, psi (phi arrow psi) in Gamma arrow.long.double.l.r phi in Gamma arrow psi in Gamma$
]

#prop(title: "Proposition 12")[
  Let $Gamma$ be a maximally consistent set. 
  Let $tilde subset.eq W F F_cal(L) x W F F_cal(L)$ be $t tilde w$, $t, u in "TERMS" arrow.double.l.r.long t = u in Gamma$: 
  $
    tilde "equivalent relation"
  $  
  Also $|| t ||$ equivalent class of $t$:
  $
    || t || = {u in "TERMS" | t tilde u}  
  $
  $
    Gamma backslash tilde " is a quotient set"
  $
] 

#prop(title: "Proposition 13")[
  $Gamma$ maximally consistent set $t_1, dots, t_n, u_1, dots, u_n$ terms s.t. $forall i in [1,n] t_i = u_i$:
  + $forall f$ function symbol:
    $
      f(t_1, dots, t_n) tilde f(u_1, dots, u_n)
    $
  + $forall R$ relational symbol 
    $
      R(t_1, dots, t_n) in Gamma arrow.double.long R(u_1, dots, u_n) in Gamma
    $
] 

#def(title: "the syntactical model")[
  $Delta in W F F_cal(L)$ maximally consistent Henkin set. 
  $
    cal(U) = < cal(C)^cal(L) backslash tilde, [ . ]^cal(U) >
  $
  defined as:

  + $c^cal(U) = || c ||$, for the constant 
  + $f in cal(F)^cal(L) (n "arity")$
    $
      f^cal(U) (||t_1||, dots, ||t_n||) = ||f(t_1, dots, t_n)||
    $
  + $R in cal(R)^cal(L)$ then
    $
      R^cal(U)(||t_1||, dots, ||t_n||) "iff" R(t_1, dots, t_n) in Gamma
    $
  This is also called the _syntactic interpratation_.
]

#thm(title: "Theorem 15")[
  // fix
  $Delta in W F F_cal(L)$ maximally consistent is the syntactic interpreation 
  $rho_u$ is $rho_u(x) = ||x||$ then 
  + $cal(U), rho_cal(U) tack.rr Delta$
  (This one is not required but interesting)
  + U, rho_u is a model of Delta
    + $phi in Delta arrow.long.double cal(U), rho_cal(U) tack.rr phi$
    + $phi in.not Delta arrow.long.double cal(U), rho_cal(U) tack.rr.not phi$

    $phi := forall x. psi$: 

    a) $forall x. psi in Delta overbrace(arrow.double.long, "Prop" 11 and forall E)$  
      $forall t. psi[t/x] in Delta overbrace(arrow.double.long.l.r, "IH") forall t cal(U), rho_cal(U)
      tack.rr psi[t/x] arrow.double.long.l.r forall t cal(U), rho_cal(U)[||t||_rho_cal(U) / x] tack.rr psi 
      arrow.long.double.l.r forall t . cal(U), rho_cal(U)[||t|| / x] tack.rr psi
      arrow.long.double.l.r cal(U), rho_cal(U) tack.rr forall x. psi square$         
]

#lemma(title: "Lemma 16")[
  $Gamma subset.eq W F F_cal(L)$ s.t. $Gamma tack.not bot$ then $Gamma$ is satisfafiable.
  #ex[
    _Proof._
    Consider $Gamma^*$ (henkin set and MC) by TH15, we can define the syntactical model: 
    $
      &exists rho_cal(U) s.t. cal(U), rho_cal(U) tack.rr Gamma^*\ 
      &arrow.double.long cal(U), rho_cal(U) tack.rr Gamma "   " square
    $
  ]
]

#thm(title: "Completeness Theorem")[
  $
  Gamma tack.rr phi arrow.double Gamma tack phi
  $
  #ex[
    _Proof._
    Let's follow the equivalence $A arrow B equiv not B arrow not A$ 
    $Gamma tack.not phi$ then $Gamma tack.rr.not phi$. If $Gamma tack.not phi arrow.double$
    $Gamma, not phi tack.not bot$ then by Lemma 16, $Gamma union {not phi}$.
    $
      &exists cal(U), rho_cal(U) "s.t." cal(U), rho_cal(U) tack.rr Gamma, not phi\
      &cal(U), rho_cal(U) tack.rr Gamma and cal(U), rho_cal(U) tack.rr.not phi\
      &"then" Gamma tack.rr.not phi "   " square
    $
  ] 
]

= Intuionism 

Little scheme for the next topics: 

+ The Curry Howard Isomorphism 
  + Intuionistic Logic 
    + Intuionistic interpretation of connectives 
    + Classical principles ? $A arrow B equiv not A or B$, $not P or P$
    + BHK semantics 
    + Kripke's semantics 
    + Drop ex falso and we will obtain Minimal Logic which is equivalent to simply
      typing language.
  + Simply typed $lambda$-calculus 
  + Normalization 
    $
      Pi_i arrow Pi_j "compute with proofs"\
      "Formulas" arrow.l.r "Types"\
      "Proofs" arrow.l.r "Programs"\
    $
+ Proof theory of _Modal logic_    

== Constructivism 

Connectives in intuitionistic logic are interpreted in a constructive way.

- $(and)$: $a$ proves $phi and psi := a$ is a pair $<b,c>$ such that $b$ proves $phi$ and $c$ proves $psi$.
- $(or)$: $a$ proves $phi or psi := a$ is a pair $<i,b>$ such that $i in {0,1}$ and if $i = 0$ then $b$ proves $phi$ and if $i = 1$ then $b$ proves $psi$.
- $(arrow)$: $a$ proves $phi arrow psi := a$ is a function that transforms any proof of $phi$ into a proof of $psi$.
- $(bot)$: no $a$ proves $bot$. In order to deal with the quantifies we assume that some domain $D$ of objects is given.
- $(forall)$ $a$ proves $forall x phi(x) := a$ is a construction such that for each $b in D, a(b)$ proves $phi(b)$.
- $(exists)$ $a$ proves $exists x phi(x) := a$ is a pair $<b,c>$ such that $b in D$ and $c$ proves $phi(b)$. 

How do we interpret this connectives?

- Disjunction $(phi or psi)$
  - provide/exhibit a proof of $phi$ or  provide/exhibit a proof of $psi$. Remember that TND ($phi or not phi$) is not acceptable as all equivalent principles
- Implication ($alpha arrow beta$)
  - A construction/transformation so that given a proof $Pi$ of $alpha$ and returns a proof $Pi'$ of $beta$
  $
    Pi' = f(Pi)
  $ 
  "$arrow$" transforms proofs into proofs.
  In intuitionistic logic we lose the very useful transformation $A arrow B arrow.double.l.r not A or B$. We lose this because of this:
  $
    A arrow A arrow.double.l.r not A or A "   X"
  $
- Existential Quantifier 
  - Constructively prove $exists x. phi$ means I haev tow steps:
    + provide/exhibit $a in cal(D)$ (witness)
    + provide a proof/construction of $phi(a)$ ($phi(x)[a\/x]$)
- Ex falso is accepted. If we remove it, 
  $
    "IL" backslash { "EF" } = "Minimal Logic"
  $

Let's see if other principles work. 
$phi arrow not not phi$ is an intuitionistic logic principle. The other direction is _not provable_. Though we can find a closed derivation for this other proposition: 
$
  tack not not not phi arrow not phi
$
Principium contradictionis is also a theorem: 
$
  tack_("IL") not (A and not A) 
$
#align(center, prooftree(
  rule(
    label: $arrow I^1$,
    rule(
      rule(
        $[<p,f>: A and not A]^1$, 
        $p: A$
      ),
      rule(
        $[<p,f>:A and not A]^1$, 
        $f: not A$
      ),
      $f(p): bot$
    ),
    $<p,f> mapsto f(p): (A and not A) arrow bot$
  )
))
Attached to the derivation we included labels to do a derivation in a curry-howard style, showing the BHK semantics. 
Let's try to derivate and decorate this theorem:
$
  tack_("IL") not not (P or not P)
$

#align(center, prooftree(
  rule(
  rule(
    $[a: not (P or not P)]^2$,
    rule(
      rule(
        rule(
          $[a: not (P or not P)]^2$,
          rule(
            $[p: P]^1$,
            $<0,b>: P or not P$
          ), 
          $a(<0,b>): bot$
        ),
        $q equiv p mapsto a(<0,b>): not P$
      ),
      $<1, q>: P or not P$
    ), 
    $a(<1,q>): bot$
  ),
  $a mapsto a(<1,q>): not not (P or not P)$
  )
))

Let's see another example: 
$
  tack (phi and not psi) arrow (not phi arrow psi)
$
This also derivable. Provide a derivation and decoration.

== Kripke's semantics 

In kripke's semantics we are going to visualize it with graphs. 
We use the tuple $<N,E>$ where $N$ is the number of nodes and $E$ the number of edges. 
The idea is the we can assign label the nodes and also the edges with some additional informations. Truths hold maybe in some nodes and cannot hold in other nodes. Nodes can represent states and thats why it's a winning theory in computer science. 
When we say:
$
  w_i R w_j
$
we have a _preorder_.


#def(title: "Kripke model")[
  A kripke model is a 4-ple:
  $
    cal(K) = <K, <=, V, tack.rr >
  $
  so that:
  - $K$ is a set of *worlds*
  - $<=$ is a partial order on $K$
  - $V: K arrow 2^"PROP"$ so that $p in V(k)$ and $k <= k'$ then $p in V(k')$ is an *evaluation function*.
  - $tack.rr subset.eq K times "FORM"$ is called *forcing relation*. It satisfies the following conditions: 
    - $k tack.rr p in V(k)$ for $p in "PROP"$
    - $k tack.rr phi and psi arrow.long.double.l.r k tack.rr phi "AND" k tack.rr psi$
    - $k tack.rr phi or psi arrow.long.double.l.r k tack.rr phi "OR" k tack.rr psi$
    - $k tack.rr phi arrow psi arrow.long.double.l.r forall k' >= k, k' tack.rr phi "THEN" k' tack.rr psi$
    - $k tack.rr.not bot$
    - $k tack.rr not phi arrow.long.double.l.r$ $forall k' >= k, arrow.double.long$ if $k' tack.rr.not phi$
]

#prop(title: "Corollario")[
  - $k tack.rr not phi arrow.long.double.l.r$ for all $l >= k, l tack.rr.not phi$
  - $k tack.rr not phi arrow.long.double.l.r$ for all $l >= k$ there exists TODO
]

#ex[
  Let's take this Kripke model:
  TODO fare esempioo
]

We say that $cal(H) tack.rr phi$ iff for each $k in cal(H)$ we have $k tack.rr phi$.
We say that $tack.rr phi$ iff for each $cal(H)$ we have $cal(H) tack.rr phi$.
We say that $Gamma tack.rr phi$ iff for reach $cal(H)$ and for each $k in cal(H)$ we have $k tack.rr Gamma arrow.double.long k tack.rr phi$.

#thm(title: "Soundness of Kripke's semantics")[
  $Gamma tack phi$ iff $Gamma tack.rr phi$.
]

Se $tack phi arrow.double tack.rr phi$. Di conseguenza: $tack.rr.not phi arrow.double tack.not phi$. Cerchiamo un contromodello. Una proposizione che che ci piacerebbe provare è $tack.not not not p arrow p$.

Ora possiamo provare che $not p or p$

== Godel's Translation

=== Intuitionistic Encoding 

Intuionistic logic is weaker than Classic Logic under _provability_ but it is expressive
enough to encode it thanks to *normalization*. Which is gonna be our goal in this 
section. We will prove that an intuionistic logic system is consistent ($tack.not bot$)

#def(title: "Godel's translation")[
  Define an injective function $g$
  - g($bot$) = $bot$
  - g($p$) = $not not p$ ($p in "AT", p eq.not bot$)
  - g($phi or psi$) = $not (not g(phi) and not g(psi))$
  - $hash in {and, arrow} equiv g(phi hash psi) = g(phi) hash g(psi)$
  - $g(forall x . phi) = forall x . g(phi)$
  - $g(exists x. phi) = not forall x. not g(phi)$
]

#thm(title: "Derivability by translated formulas")[
  $forall phi,$ 
  $
    tack_C phi arrow.l.r.long g(phi) 
  $
]

#def(title: "Negative formulas")[
  $phi in "FORM"$ is negative, if it is defined from $bot$ or atoms by means of $and, forall, arrow$.
]

#lemma(title: "Lemma 1")[
  $phi in "FORM"$ negative and built from $bot$ opr $not not p$ ($p "atom"$) _then_
  $
    tack_i not not phi arrow.l.r.long phi
  $
]

Let's prove this direction first ($arrow.l$): 
$phi arrow not not phi$ is trivially true in Intuionistic logic.

Let's now prove that $tack_i not not phi arrow phi$ by induction.

- Base case: 
#align(center, 
prooftree(
  rule(
  rule(
  rule(
    $bot$, 
    $not bot$
  ),
  $not not bot$,
  $bot$
  ),
  $not not bot arrow bot$
  )
))
- Inductive case: RIFALLO A CASA
#align(center, 
prooftree(
  rule(
  rule(
  rule(
    $not not p$,
    $not p$,
    $bot$
  ),
  $not not not p$,
  $not not not not p$ 
  ),
  $bot$

  )
))

Inductive step: $not not (forall x . phi) arrow forall x.phi$
Altri esercizi da fare a casa:
$
  not not (phi arrow psi) arrow (phi arrow psi)
$

#prop(title: "Corrollary")[
  Classical propositional first order logic is conservative over negative formulas.
  Given $phi$ negative:
  $
    tack_C phi arrow.l.r.long tack_i phi
  $
]

#prop(title: "Proposition 2")[
  if $Gamma, phi tack_i psi arrow Gamma, not psi tack_i not phi$
]

#prop(title: "Proposition 3")[
  ${psi_i}_(i in I)$ and $phi in "FORM"$,
  $
    {psi_i}_(i in I) tack_c phi arrow.l.r.long {g(psi_i)} tack_i g(phi)
  $
]

#prop(title: "Corrollary 4")[
  $forall phi tack_c phi arrow.double.long.l.r tack_i g(phi)$
  if $tack.not_i bot arrow.double.long.l.r tack.not_i g(bot) arrow.double.l.r tack.not_c bot$
]

#thm(title: "Glivenko's Theorem")[
  $
    tack_c phi arrow.l.r.long tack_i not not phi
  $
]

== Minimal Logic 

Consider the set of rules we introduced for PL Natural Deduction and drop the rules which involve the falsum. What we obtained is called minimal logic. 
Minimal logic had no special regulation for $bot$ and $not$.
The falsum is treated as just every other propositional symbol.
- EFQ $equiv bot arrow A$
- RAA / DNA $equiv not not A arrow A$

=== From Minimal Logic to Classical Logic 

It's still pissible to derive classical logic from minimal logic because it's expressive enough. We can use the following translation:
If $A$ is negative (it does not contain $or, exists$ and all atoms differents from $bot$ are negated): 
$
  tack_m A arrow.l.r.long tack_c not not A
$

Minimal logic if we only take implication rules and drop conjuctions we could obtain Simply typed $lambda$-calculus.


= Lambda Calculus

What is computation? In the thirties there was a debate about what is computation. There were three different approaches to define it:

- Turing Machine (Alan Turing)
- Recursive Functions (Kurt Godel)
- Lambda Calculus (Alonzo Church)
Hilbert stated that maths could collapse into small blocks that would help to form all other theorems. Kleene's takes Turing's pragmatic approach and formalized it with the notion of recursive functions. Church's approach was more abstract and he introduced the notion of lambda calculus.

== The untyped lambda calculus

#def(title: "Syntax of the untyped lambda calculus")[
  The syntax of the untyped lambda calculus is defined by the following grammar:
  $
    t := x | (t t) | (lambda x . t)
  $
  where $x$ is a variable, $(t t)$ is an application and $(lambda x . t)$ is an abstraction.
]

Free and bound variables, $alpha-"equivalence"$: 
$
  &"FV"(x) = {x},\
  &"FV"(M N) = "FV"(M) union "FV"(N),\
  &"FV"(lambda x . M) = "FV"(M) - {x}
$
We define the notion of $alpha$-equivalence as follows:
$
  lambda x . M = lambda y . M{y \/x}  "if" y not in "FV"(M)
$
The capture avoiding substitution is defined as follows:
$
  
    &x{N \/ x} = N,\
    &y{N \/ x} = y "if" y eq.not x,\
    &(M_1 M_2){N \/ x} = (M_1{N \/ x} M_2{N \/ x}),\
    &(lambda y . M){N \/ x} = lambda y . M{N \/ x} "if" y eq.not x and y not in "FV"(N)
$
A term of the form ($lambda x . M$)N, which consists of a lambda abstraction applied to another term, is called a $beta$-redex. We can note that computations can be abstracted with multiple rewritings or reductions. The $beta$-reduction is defined as follows:

#align(center, 
  prooftree(
    rule(
      label: $beta-"reduction"$,
      $(lambda x . M)N arrow M{N \/ x}$
    )
  )
)

#align(center, 
  prooftree(
    rule(
      label: $"cong"_1$,
      $M arrow_beta M'$,
      $M N arrow_beta M'N$
    )
  )
)

#align(center, 
  prooftree(
    rule(
      label: $"cong"_1$,
      $N arrow_beta N'$,
      $M N arrow_beta M N'$
    )
  )
)

Dove $"cong"_1$ e $"cong"_2$ sono le regole di congruenza che in realtà modellano quelle che chiamiamo "Call by Value" e "Call by Name". In particolare, la prima regola di congruenza modella il "Call by Name" mentre la seconda il "Call by Value".

#align(center, 
  prooftree(
    rule(
      label: $xi$,
      $M arrow_beta M'$,
      $lambda x . M arrow_beta lambda x . M'$
    )
  )
)

Questa regola invece rappresenta ad alto livello la lazyness: valuto solo nel momento dell'applicazione. 

=== The Omega Term 

$
Omega = omega omega 
$
dove
$
  omega := lambda x . x x
$
Costruendo questo termine, vediamo come il termine continua a ridursi all'infinito. In particolare, possiamo notare che $Omega$ non ha un normal form. Questo ci permette di avere la ricorsione che ci aiuta a diventare turing completi.

=== Natural Numbers 

If $f$ and $x$ are lambda terms, and $n$ 0 a natural number, write $f^n x$ for the term:
$
  f(f(f(...(f x)...)))
$
where $f$ occurs $n$ times. The Church numeral $n$ is the lambda term:
$
  hat(n) = lambda f . lambda x . f^n x
$

=== Properties of Lambda Calculus 

One of the most important properties of Lambda calculus is the Church-Rosser theorem. It states that if a term can be reduced to two different terms, then there exists a common term to which both can be further reduced. This property ensures that the order of reduction does not affect the final result, making the lambda calculus a consistent model of computation.

Normalization have two different forms:

+ *Weak form*: exist a reduction sequence that leads to a normal form.
+ *Strong form*: all reduction sequences lead to a normal form.

A consequence of the Church Rosser theorem is the extensionality provided by $eta-"equivalence"$ and $eta-"reduction"$.
We'll see here how to formulate the exetensionality of two functions (two functions are equal if they have the same output) through three different but *equivalent* rules:

#align(center, 
  prooftree(
    rule(
      label: $("ext"forall)$,
      $forall A . M A = M' A$,
      $M = M'$
    )
  )
)

#align(center, 
  prooftree(
    rule(
      label: $("ext")$,
      $M x = M' x, "where" x in.not "FV"(M, M')$,
      $M = M'$
    )
  )
)

#align(center, 
  prooftree(
    rule(
      label: $(eta)$,
      $M = lambda x . M x "where" x in.not "FV"(M)$
    )
  )
)

The presence of the axioms $(xi), ("cong"), (beta)$, it can be easily seen that $"MA" = M A$ is true for all terms $A$ if and only if $M x = M' x$ where $x$ is a fresh variable.

$(eta)$ and $("ext")$ are equivalent in the presence of the other axioms of the lamdba calculus. 

Single-step $eta$-reduction is the smallest relation $arrow_eta$ satisfying $("congr"_1)$, $("congr"_2)$ and $(xi)$ and the following axiom (which is the same as the $(eta)-$law), directed right to left:
$
  (eta) quad lambda x . M x arrow_eta M, "where" x in.not "FV"(M)
$
Single step $beta eta$ reduction $arrow_(beta eta)$ is defined as the union of the the single step $beta$-reduction and the single step $eta$-reduction. Multi-step $beta eta$-reduction $arrow.twohead_(beta eta)$ is the reflexive transitive closure of the single step $beta eta$-reduction.

#thm(title: "Church-Rosser, 1936")[
  Let $arrow.twohead$ denote either $arrow.twohead_beta$ or $arrow.twohead_(beta eta)$. Suppose $M, N,$ and $P$ are lambda terms such that M $arrow.twohead$ N and M $arrow.twohead$ P. Then
there exists a lambda term Z such that N $arrow.twohead$ Z and P $arrow.twohead$ Z

#align(center)[
  #diagram(
    node-stroke: none,
    spacing: (3em, 3em),
    
    // Nodes arranged in a diamond
    node((1, 0), $M$),
    node((0, 1), $N_1$),
    node((2, 1), $N_2$),
    node((1, 2), $L$),

    // Solid reduction paths from t
    edge((1, 0), (0, 1), "->>", $beta(eta)$, label-side: center),
    edge((1, 0), (2, 1), "->>", $beta(eta)$, label-side: center),

    // Existential (dashed) join paths to t_3
    edge((0, 1), (1, 2), "-->>", label-side: left),
    edge((2, 1), (1, 2), "-->>", label-side: right),
  )
]
]

(We'll skip the proof for the untyped and we'll see only the typed case).

#cor[
  If $M =_beta N$ then there exists some $Z$ with $M, N arrow.twohead Z$. Similarly for $beta eta$.
]

_Proof_. Please refer to the figure above for an illustration of this proof. Recall that $=_beta$ is the reflexive symmetric transitive closure of $arrow_beta$. Suppose that $M =_beta N$. Then
there exist $n >= 0$ and terms $M_0, dots, M_n$ such that $M = M_0$, $N = M_n$, and for all $i = 1, dots, n$, either $M_(i - 1) arrow beta$ or $M_i arrow M_(i - 1)$. We prove the claim by induction on n. For n = 0, we have M = N and there is nothing to show. Suppose the claim has been proven for n−1. Then by induction hypothesis, there exists a term $Z'$ such that $M arrow.twohead_beta Z'$ and $M_(n - 1) arrow.twohead_beta Z'$. Further, we know that either $N arrow M_(n - 1)$ or $M_(n - 1) arrow_beta N$. In case $N arrow_beta M_(n-1)$, then $N arrow.twohead_beta Z'$, and we are done. In case $M_(n -1) arrow_beta N$, we apply the Church-Rosser Theorem
to $M_(n-1)$, $Z'$, and $N$ to obtain a term $Z$ such that $Z' arrow.twohead Z$ and $N arrow.twohead_beta Z$.
Since $M arrow.twohead_beta Z' arrow.twohead_beta Z$, we are done. The proof in the case of $beta eta$-reduction is identical. $ square$

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

#figure(
  diagram(
    spacing: (2.2em, 2.2em),
    node-shape: circle,
    node-inset: 0pt,
    node-outset: 0pt,
    edge-stroke: 0.8pt,

    // Helper styles for yellow and green circles
    ..{
      let m-node(pos, label) = node(
        pos,
        label,
        fill: rgb("#fdfd66"),
        radius: 1em,
      )
      let z-node(pos, label) = node(
        pos,
        label,
        fill: rgb("#80f542"),
        radius: 1em,
      )

      (
        // Top level (y = 0)
        m-node((3, 0), $M_3$),
        m-node((5, 0), $M_5$),

        // Second level (y = 1)
        m-node((0, 1), $M_0$),
        m-node((2, 1), $M_2$),
        m-node((4, 1), $M_4$),
        m-node((6, 1), $M_6$),

        // Third level (y = 2)
        m-node((1, 2), $M_1$),
        m-node((7, 2), $M_7$),

        // Green reduction nodes (y = 3, 4, 5)
        z-node((2, 3), $Z''$),
        z-node((3, 4), $Z'$),
        z-node((4, 5), $Z$),
      )
    },

    // Solid single-step reduction arrows (->)
    edge((0, 1), (1, 2), "->"),
    edge((3, 0), (2, 1), "->"),
    edge((2, 1), (1, 2), "->"),
    edge((3, 0), (4, 1), "->"),
    edge((5, 0), (4, 1), "->"),
    edge((5, 0), (6, 1), "->"),
    edge((6, 1), (7, 2), "->"),

    // Dotted multi-step reduction arrows (..>>)
    edge((1, 2), (2, 3), "..>>"),
    edge((4, 1), (2, 3), "..>>"),
    edge((2, 3), (3, 4), "..>>"),
    edge((6, 1), (3, 4), "..>>"),
    edge((3, 4), (4, 5), "..>>"),
    edge((7, 2), (4, 5), "..>>"),
  ),
  caption: [The proof of Corollary 4.1],
)

#cor[
  If $M$ and $N$ are $beta$-normal forms such that $M =_beta N$, then $M =_alpha N$ (we can freely rename unbounded vars), and similarly for $beta eta$.
]

_Proof._ By Corollary 5.3, we have M $arrow.twohead_beta$ N, but since $M$ is a normal form, we have $M =_alpha N$.

#cor[
  If $M$ and $N$ are $beta$-normal forms such that $M =_beta N$, then $M =_alpha N$ (we can freely rename unbounded vars), and similarly for $beta eta$.
]

_Proof_. Suppose that $M =_beta N$ and that one of them has a $beta$-normal form. Say, for instance, that $M$ has a normal form $Z$ then $N =_beta Z$ hence $N arrow.twohead_beta Z$ by Corollary 5.3

#cor[
  The terms $x$ and $lambda y . x y$ are not $beta$-equivalent. In particular, the $eta-$ rule does not follow from the $beta$-rule.
]

The terms $x$ and $lambda y . x y$ are both $beta$-normal forms, and they are not $alpha$-equivalent. It follows by Corollary 5.3 that $x eq.not_beta lambda y . x y$.

=== Parallel One Step Reduction 

L'operatore $triangle.r$ di riduzione parallela permette di ridurre in un nodo però (simultaneamente) un numero qualsiasi di redex disgiunti (e annidati dentro $M$).

+ #align(center,
    prooftree(
      rule(
        $x triangle.r x$
      )
    )
  )
+ #align(center,
    prooftree(
      rule(
        $M triangle.r M'$, 
        $N triangle.r N'$, 
        $M N triangle.r M' N'$
      )
    )
  )
+ #align(center,
    prooftree(
      rule(
        $M triangle.r M'$, 
        $lambda x . M triangle.r lambda x . M'$
      )
    )
  )
+ #align(center,
    prooftree(
      rule(
        $M triangle.r M'$, 
        $N triangle.r N'$, 
        $(lambda x . M) N triangle.r M'{N' \/ x}$
      )
    )
  )
+ #align(center,
    prooftree(
      rule(
        $M triangle.r M' "where" x in.not "FV"(M)$, 
        $lambda x . M x triangle.r M'$
      )
    )
  )

#lemma[
  - For all $M, M'$, if $M arrow_(beta eta) M'$ then $M triangle.r M'$
  - For all $M, M'$, if $M triangle.r M'$ then $M arrow.twohead_(beta eta) M'$
  - $arrow.twohead_(beta eta)$ is the reflexive, transitive closure of $triangle.r$.
]

// Note: la ▷ si conserva sotto sostituzione
#lemma(title: "Substitution")[
  If $M triangle.r M'$ and $U triangle.r U'$, then $M[U\/y] triangle.r M'[U'\/y]$.

  + $x^* = x$, for a variable.
  + $(P N)^* = P^* N^*$, if $P N$ is not a $beta$-redex.
  + $((lambda x . Q) N)^* = Q^*[N^*\/x]$.
  + $(lambda x . N)^* = lambda x . N^*$, if $lambda x . N$ is not an $eta$-redex.
  + $(lambda x . P x)^* = P^*$, if $x in.not "FV"(P)$.
]


#lemma(title: "Maximal parallel one-step reductions")[
  Whenever $M triangle.r M'$, then $M' triangle.r M^*$.
]

#lemma(title: [Diamond property for $triangle.r$])[
  If $M triangle.r N$ and $M triangle.r P$, then there exists $Z$ such that $N triangle.r Z$ and $P triangle.r Z$.
]

_Proof._ Take $Z = M^*$. #h(1fr) $square$

=== Strong normalization 

#def(title: "Strong normalization")[
  A term $T$ is *strongly normalizable* if all reductions sequences:
  $
    M arrow_1 M_1 arrow_2 M_2 arrow_3 dots
  $
  eventually end (necessarily in some normal form). Equivalently, if there's no infinite reduction path from $M$.
]

#ex[
  _Example._ The term $Omega$ is not strongly normalizable, since it has an infinite reduction path:
  $
    Omega arrow_beta Omega arrow_beta Omega arrow_beta dots
  $
]

== The Simply Typed Lambda Calculus

We assume a set of basic types. We use $iota$ to denote a basic type. The set of types is defined inductively as follows:
$
  "Simple Types": iota | A arrow B | A times B | 1
$
When we write types, we adopt the convetion that $times$ binds stronger than $arrow$ and associates to the right. Thus, $(A times B) arrow C$ is written as $A times B arrow C$, and $A arrow (B arrow C)$ is written as $A arrow B arrow C$.

The set of raw typed lambda terms is given by the following BNF:

$
"Raw Terms: " x | (M N) | (lambda x^A . M) | chevron.l M, N chevron.r | pi_1 M | pi_2 M | *
$
Guardiamo ora l'equivalenza con connettivi logici tra logica e linguaggio:
$
  "Logic": "propositions" quad &"Languages": "types"\
  "proposition: " P supset Q quad &"Languages: " A arrow B\
  "propostion: " P and Q quad &"Languages: " A times B\
  "proof of prop " P quad &"Languages: term t of type P"\
  "proposition" P "is provable" quad &"Languages: type P is inhabited (by some term)"\
$

=== Typing rules

#align(center)[
  #rule-set(
    prooftree(
      rule(
        name: [$("var")$],
        $Gamma, x : A tack.r x : A$,
      )
    ),
    prooftree(
      rule(
        name: [$("app")$],
        $Gamma tack.r M N : B$,
        $Gamma tack.r M : A -> B$,
        $Gamma tack.r N : A$,
      )
    ),
    prooftree(
      rule(
        name: [$("abs")$],
        $Gamma tack.r lambda x^A . M : A -> B$,
        $Gamma, x : A tack.r M : B$,
      )
    ),
    prooftree(
      rule(
        name: [$("pair")$],
        $Gamma tack.r chevron.l M, N chevron.r : A times B$,
        $Gamma tack.r M : A$,
        $Gamma tack.r N : B$,
      )
    ),
    prooftree(
      rule(
        name: [$(pi_1)$],
        $Gamma tack.r pi_1 M : A$,
        $Gamma tack.r M : A times B$,
      )
    ),
    prooftree(
      rule(
        name: [$(pi_2)$],
        $Gamma tack.r pi_2 M : B$,
        $Gamma tack.r M : A times B$,
      )
    ),
    prooftree(
      rule(
        name: [$(*)$],
        $Gamma tack.r * : 1$,
      )
    ),
    prooftree(
      rule(
      $Gamma tack M: "bool"$,
      $Gamma tack L : A quad quad Gamma tack N : A$,
      $"if" M "then" L "else" N: "Bool" arrow A arrow A$
      )
    )
  )
]
One important property of these typing rules is that there is precisely one rule for each kind of lambda term. Thus, when we construct typing derivations in a bottom-up fashion, there is always a unique choice of which rule to apply next. The only real choice we have is about which types to assign to variables.

By “assigning a type” we mean assigning types to the free and bound variables such that the corresponding judgement is derivable.

#def(title: "Typable")[
  A term is typable if it can be assigned a type.
]

We cannot derive the same type as a value and as a function. This is the main reason why we cannot derive certain terms.
Consider the type $Omega$:
$
  Omega = (lambda x^A . x x) (lambda x^A . x x)
$
It's not typable because you cannot assign type since it cannot reach a normal form. So $Omega$ is not a type of the simply typed lambda calculus. 

Can someone exhibit a decorated derivation of Pierce's Law in $lambda S T$?

#align(center)[
  #prooftree(
    rule(
      label: [$(-> "I")$],
      rule(
        label: [$(-> "E")$],
        rule(
          label: [$("Id")$],
          $x : (sigma -> tau) -> sigma tack.r x : (sigma -> tau) -> sigma$,
        ),
        rule(
          label: [$(-> "I")$],
          rule(
            label: [$?$],
            $arrow.zigzag$,
            $x : (sigma -> tau) -> sigma, y : sigma tack.r M : tau$,
          ),
          $x : (sigma -> tau) -> sigma tack.r (lambda y . M) : sigma -> tau$,
        ),
        $x : (sigma -> tau) -> sigma tack.r x (lambda y . M) : sigma$,
      ),
      $tack.r lambda x . (x (lambda y . M)) : ((sigma -> tau) -> sigma) -> sigma$,
    )
  )
]

We can see that we block ourselves ($arrow.zigzag$) since it does not exist an algorithm in $lambda S T$ that fabricates a value of an arbitrary type $T$ from nothing (in fact, in ML (Meta Language) we have the same problem, it does not exist EX FALSO).

#ex[
  Can we assign types to term: 
  $
    pi_1 (lambda x. M) 
  $
  ? The answer is: NO. $pi_1$ requires that the term is a pair, but $(lambda x. M)$ is a function, not a pair. Therefore, it cannot be assigned a type in the simply typed lambda calculus.
]

#ex[
  Can we assign types to term:
  $
    chevron.l M, N chevron.r (P)
  $
  ? NO. The application rule requires that the first term is a function, but $chevron.l M, N chevron.r$ is a pair, not a function. Therefore, it cannot be assigned a type in the simply typed lambda calculus.
]

=== Circuit Description Language

Circuit Description Language is an instance of $lambda S T$.
$
  &"*TYPES" := "bool" | "nat" | "bit" \
  &"*TERMS" := dots + | 0 | 1 | "true" | "false" | "NOT" | "AND" | "OR" | "CNOT"
$ 
definiamo: 
$
  &0 : "bit" quad 1 : "bit"\
  &"AND, OR, CNOT": "bit" times "bit" arrow "bit"\
  &"NOT": "bit" arrow "bit"\
$
Codifica del linguaggio:
- Alla Church:
  $
    &0 := lambda 1 . lambda z . z\
    &1 := lambda n . lambda 1 . lambda z . 1 (n 1 z)\
    &"It" n f t := n f t\
    &"It" 0 f t arrow_beta t\
    &"It" 1 f t arrow_beta f ("It" n f t)
  $
- Alla Scott: 
  $
    &hat(0) := lambda 1 . lambda z . z\
    &hat(1) := lambda n . lambda 1 . lambda z . 1 n\
    &hat(1) : = hat(1)(hat(0)) quad hat(2) = hat(1) hat(1) hat(0) arrow_beta^* lambda 1 . lambda z . hat(1) hat(1) z 
  $
  Codifica ricorsore:
  $
    "Fix" := lambda f . (lambda x . f (x x)) (lambda x . f (x x))\
    "Fix" g arrow_beta^* g ("Fix" g)\
    "Rec" := "Fix" lambda x . lambda n . lambda f . lambda v. n (lambda m . f (x m f v) m v)\
    "Rec" 0 f v arrow_beta^* (=_beta) v\
    "Rec" 1(n) f v arrow f ("Rec" n f v) n\
  $
With this we can express primitive recursive functions, minimization, and then partial recursive functions.

=== Properties of Simply Typed Lambda Calculus

We can list some of the properties fo $lambda S T$: 

- *Strong normalization*: 
  Every typable term is strongly normalizable. This means that every sequence of reductions starting from a typable term will eventually terminate in a normal form. This property ensures that computations in the simply typed lambda calculus are guaranteed to finish.
- *Safety*: 

  - Type preservation:
  $
    tack M : A and M arrow_beta N arrow.double tack N : A
  $
  - Progress

- *Unicity of the type*:
  $
    tack M : A and tack M : B arrow.double A equiv B
  $

Here's short proof of the strong normalization theorem for the $lambda S T$:

_Proof._ Given $Omega(S T)$ set of well simply typed terms. 
Given $S N = { t in Omega(S T) | t "is a normal form or "t "has a normal form"}$. We dedine:
$
  h(t) := "height of the derivation"
$
#thm(title: "Strong normalization")[
  $forall t in Omega(S T), t "is strongly normalizing."$ 
]

#lemma(title: "Substitution Lemma")[
  Let be $t^beta$ and $v^alpha in$ SN, with the axiom $x : A$, then $t^beta [v^alpha\/x^alpha] in$ SN.
]

_Proof._ By triple induction on:

+ $h(t) + h(v)$
+ $alpha$ (size)
+ $t$ (size)

with $k = chevron.l h(t) + h(v), alpha, t chevron.r$

We prove that every term which is one step away from $t[v\/x]$ is in SN.
+ One reduces inside $t$ or $v$ ($t arrow_beta t_1$ and $v arrow _beta v_1$) so produce $t_1[v^alpha \/ x^alpha]$ or $t[v_1 \/ x]$ and thesis follows by inductive hypothesis 1.
+ One reduces a redex $(lambda y. s) w$ where $v = lambda y . s$,
  so the redex has been created by the substitution of $v equiv (lambda y . s)$ for x.
  Replace $x equiv (lambda y . s) w$ by a fresh variable $z$. Then I can rewrite:
  $
    t^beta [v^alpha \/ x] = t'[z^alpha \/ (lambda y . s) w]
  $
  where $alpha equiv alpha_1 arrow alpha_2$.
  notice that $x$ has a smaller type ($alpha_2$) $arrow.double$ by inductive hypothesis 2 now it is enough to prove that $t' in$ and $(lambda y . s) w in$ SN.Two cases:
  + $t[v^alpha \/ x] eq.not (lambda y.s) w equiv r$. Both $t'$ and $r$ are obtained by replacing $v$ for $x$ in subterms of $t$ and then SN by inductive hypothesis 3.
  + $t[v \/ x] eq (lambda y . s) w equiv r$ the only possible reductions must be inside $underbrace("s, w", "ih3" in "SN")$ or $underbrace(s[w\/y], "ih3" in "SN").$

  _Proof._ 

  - Case $x, lambda x . v$ by IH. 
  - $u v$, where $u, v in "SN"$ by inductive hypothesis.

  One has to prove that again if term: 
  $
    "if" t arrow_beta overline(t), overline(t) in "SN".
  $
  - Case 1) if $u v arrow_beta u' v or u v arrow_beta u v'$.
  - Case 2) $u v equiv lambda x . u_1$ then $u v equiv lambda x . u_1 v arrow_beta u_1 [v\/x]$ by IH and Lemma $square$.
  
= Normalization

David Hilbert said in one interview that he would loved to create a theory of proofs in mathematics and to reason about proofs as mathematical objects. 

#def[
  The formulas directly aboce the line in a derivation rule are called the _premises_, the formula directly below the line, the _conclusion._  In elimination rules a premise not containing the connective is called a _minor premise_. All other premises are called _major premises_.
]

#def[
  A formula occurance $gamma$ is a _cut_ in a derivation when it is the conclusion of an introduction rule and the major premise of an elimination rule. $gamma$ is called the cut-formula of the cut.
]

Cut-elimination is the process of removing cuts from a derivation. A derivation is _cut-free_ if it contains no cuts. The reason why I want to eliminate it's because we are losing information about the proof, which we don't want. These next definitions will be likely very similar to lambda terms that we really know of.

- $cal(D) arrow cal(D)^*$ (1-step reduces to $cal(D)^*$): $cal(D)^*$ is obtained by applying a conversion to a subderivation of $cal(D).$
- $cal(D) arrow.twohead cal(D)^*$: $exists cal(D)_1, dots, cal(D)_n$ such that $cal(D) arrow cal(D)_1 arrow cal(D)_2 arrow dots arrow cal(D)_n = cal(D)^*$.
- $cal(D)$ is in normal form (irreducible) if $cal(D) arrow.twohead cal(D)^*$ implies that $cal(D) = cal(D)^*$
- $cal(D)$ is in normal form (irreducible) if there is no $cal(D)^*$ so that $cal(D) arrow cal(D)^*$

We define $d(Phi) = "size of" Phi$ where:
$Phi$ is a maximal formula in a derivation $cal(D)$ if:
- $Phi$ is a cut formula
- $d(Phi) = max{d(delta): delta "is a cut formula in "cal(D)}$

#thm(title: "Weak normalization")[
  For each $cal(D)$ there is $cal(D)^*$ so that $cal(D) arrow.twohead cal(D)^*$ and $cal(D)^*$ is in normal form.
]

_Proof._ 
+ $d = max{d(Phi): Phi "is a cut formula in "cal(D)}$
+ $n = |{delta: delta "is an occurance of a maximul cut"}|$
+ Let call $R(cal(D))$ the pair (d,n) of $cal(D)$.
Let us assume the lexicographic well order $<$ for pairs of natural numbers: 
$
  (d,n) < (d', n') "iff" d < d' or (d = d' and n < n')  
$
The proof is by induction on $R(cal(D))$.

- Base: if $R(cal(D)) = (0,0)$ then $cal(D)$ is in normal form;
- Induction step: Let us suppose that $R(cal(D)) = (d,n)$.
Make a reduction with a maximal cut formal $delta: cal(D) arrow cal(D)^*$, with $R(cal(D)) = (d^*, n^*)$. Now observe that $(d^*, n^*) < (d,n)$ (if $n>1$ then $d^* = d$ and $n^* = n-1$, if $n =1$ then $d^* < d$). By induction hypothesis $cal(D^*) arrow.twohead cal(D)^0$. Since $cal(D) arrow cal(D)^*$ and $cal(D)^* arrow.twohead cal(D)^0$ we have the thesis.


#thm(title: "Subformula")[
  Let $cal(D)$ be a normal deduction in the $arrow$ fragment. Then:

  - Every formula in $cal(D)$ is a subformula of a conclusion or hypothesis of $cal(D)$
  - if $cal(D)$ ends in an elimination, it has a principal branch, i.e. a sequence of formulae $A_0, dots, A_n$ such that: 
    - $A_0$ is an (undischarged) hypothesis
    - $A_n$ is the conclusion; 
    - $A_i$ is the principal premise of an elimination of which the conclusion is $A_(i+1)$ (for $i=0, dots, n-1$).
    In particular $A_n$ is a subformula of $A_0$.
]

_Proof._ 
- If $cal(D)$ consinsts of a hypothesis, there is nothing to do.
- If $cal(D)$ ends in an introduction then if suffices to apply the induction hypothesis to $cal(D)_1$
- If $cal(D)$ ends in an elimination, it is not possible that the proof above the principal premise ends in an introduction, so if ends in an elimination and has a principal branch, which can be extended to a principal branch of $cal(D)$.

#thm[
  if $p$ is a propositional symbol then $tack.not p$
]

_Proof_. Each deduction $cal(D)$ with conclusion $p$ should terminate with an elimination rule. Therefore there is an undischarged hypothesis $beta$ s.t. $p$ is a subformula of $p$ and it is not true that $cal(D)$ is a derivation without undischarged hypothesis of $p$.

#cor[
  The natural deduction system based on $arrow$ is consistent.
]

== Coding the derivation 

We inductively associate a code to each derivation, by means of a suitable decoration 
of formulas: i.e. we assign to each occurence of a formula $delta$ in a deduction tree the code of the derivation with the occurence $delta$ as a conclusion (root).

If we want to give all the rules that govern Curry Howard we take exactly what we
have seen hold for vary versions for Lambda Calculus with all 
the closures on terms.

System T of Godel is something that Godel wanted to use 
to prove the consistency of arithmetic. It is a simply typed lambda 
calculus with natural numbers and primitive recursion.

= Modal Logic 

Extensions of classical logic by means of new logical operators.
We add the modal operators $square$ and $diamond$ to the language of 
propositional logic. The operator $square$ is read as "necessarily" and the operator $diamond$ is read as "possibly".

== Temporal Logic  

Logics related to modal logic where:

- $square A$: $A$ holds always (in the future)
- $diamond A$: $A$ holds at some point (in the future)
- $circle.small A$: $A$ holds at the next moment (in the future)
- $A$ until $B$: $A$ must remain true at all following time points 
  until $B$ becomes true.

== Syntax 

We can also define the modal logic by saying $not square not equiv diamond$. We define the same as propositional logic with the addition of the modal operators $square$ and $diamond$. 
Given a set $Z$ of modal formulas the modal logic $cal(L)[Z]$ is defined by means of the following axioms and inference rules plus a notion of derivation:

- Axioms 
  - if A,B,C are formulas then the following are axioms: 
    - $A arrow (B arrow A)$
    - $(A arrow (B arrow C)) arrow ((A arrow B) arrow (A arrow C))$
    - $(not A arrow not B) arrow ((not B arrow A) arrow B))$ (A form of reductio ad absurdum)
    - $square (A arrow B) arrow (square A arrow square B)$ ($K$ axiom, the one that defines "Normal" Modal Logic)
  - if $A in Z$ then $A$ is an axiom. Inference rules:
  #align(center,
  rule-set(
      prooftree(
        rule(
          label: "MP",
          $A arrow B, A tack.r B$,
          $A tack.r B$
        )
      ),
      prooftree(
        rule(
              label: "Nec",
              $A tack.r B$,
              $square A tack.r square B$
            )
          )
      )
  )

- Derivations 
  - A derivation is a finite sequence $A_1, dots, A_n$ of formulas such that each $A_i$ is either an axiom or follows from previous formulas by means of the inference rules. The last formula $A_n$ is called the conclusion of the derivation.

$cal(L)[emptyset]$ is called minimal normal lopgic and $cal(L)[emptyset]$ is denoted by simply by $K$. 
If $N_1, dots, N_k$ are names of schemas of formula the sequence $N_1, dots, N_k$ is the set $N_1^* union dots union N_k^*$ where 
$N_i = {A : "A is an instance of the schema "N_i}$. 
Some schema:

- $D$: $square A arrow diamond A$
- $T$: $square A arrow A$
- $4$: $square A arrow square square A$
- $B$: $A arrow square diamond A$
- $.2$: $diamond square A arrow square diamond A$

Some modal logic:

- $T := cal(L)[T]$
- $S 4 := cal(L)[T, 4]$ 
- $S 5 := cal(L)[T, 4, B]$
- $K T := cal(L)[T]$
- $K 4 := cal(L)[4]$ 

== Possible World Semantics or Kripke Semantics

Let Prop be the set of propostional symbols. These are semantics that have a classic metatheory.
A structure F = $<U,R>$ where U is a nonempty set and $R subset.eq U times U$ is called *frame* ($cal(F)$ is a graph.
A *valuation* on a frame F = $<U, R>$ is a function $V: U arrow 2^("Prop")$.
A *Kripke* model M is a frame plus a valuation $V, M = <U,R,V>$.

#def[
Let $cal(M) = <U, R, V>$ a model, the satisfiability relation 
$M tack.rr subset.eq W F F$ is defined as: 

- $cal(M), w tack.rr A and B arrow.long.double.l.r cal(M), w tack.rr "AND" cal(M), w tack.rr B$
- $cal(M), w tack.rr A or B arrow.long.double.l.r cal(M), w tack.rr "OR" cal(M), w tack.rr B$ 
- $cal(M), w tack.rr not A arrow.long.double.l.r cal(M), w tack.rr.not A$ 
- $cal(M), w tack.rr A arrow B arrow.long.double.l.r cal(M), w tack.rr A$ implies $cal(M), w tack.rr B$
- $cal(M), w tack.rr square A arrow.long.double.l.r forall v in U, w R v arrow cal(M), v tack.rr A$
- $cal(M), w tack.rr diamond A arrow.long.double.l.r exists v in U, w R v and cal(M), v tack.rr A$
- $cal(M), w tack.rr.not bot$
- $cal(M), w tack.rr p "iff" p in V(w)$
]

Let $M$ be a model, $M tack.rr A$ iff for each $u in U$ we have $M, w tack.rr A$.

Let $M$ be a model and let $Sigma$ be a set of formulas, $M tack.rr Sigma$ iff for each $A in Sigma M tack.rr A$.

$tack.rr A$ iff for each model $M$ we have $M tack.rr A$.

Let $F$ be a frame, $F tack.rr A$ iff for each valuation $V, <F,V> tack.rr A$.

Let $F$ be a frame, $F, w tack.rr A$ iff for each valuation $V, <F,V>, w tack.rr A$.

== Modal definability

Let $A (Sigma)$ be a formula (a set of formulas), we say that $A (Sigma)$ defines a first/second order priority $Phi$ in the language with $(R,=)$ if for each $F (F in "Fr"(A)) (F in "Fr"(Sigma) "iff" F tack.rr Phi)$. 

If the set $Sigma$ defines the condition $Phi$ then we say also that logic $L[Sigma]$ defines $Phi$.

- *D*: $square A arrow diamond A$, defines the condition of seriality: $forall w in U exists v in U, w R v$.
- *T*: $square A arrow A$, defines the condition of reflexivity: $forall w in U, w R w$.
- *4*: $square A arrow square square A$, defines the condition of transitivity: $forall w, v, u in U, w R v and v R u arrow w R u$.
- *B*: $diamond square A arrow A$, defines the condition of symmetry: $forall w, v in U, w R v arrow v R w$.
- *G*: $diamond square A arrow square diamond A$, defines the condition of confluence: $forall w, v, u in U, w R v and w R u arrow exists z in U, v R z and u R z$.

#prop[
  $square alpha arrow square square alpha$ defines transitivity $forall w, v, u in U, w R v and v R u arrow w R u$.
]
_Proof._ 

+ $F tack.rr forall x,y,z (x R y and y R z arrow x R z) arrow F tack.rr square alpha arrow square square alpha$. Let $F,w tack.rr square alpha$, and therefore $F,w'' tack.rr alpha$ namely $F,w' tack.rr square alpha$ and $F,w tack.rr square square alpha$.
+ $F tack.rr square alpha arrow square square A arrow F tack.rr forall x,y,z (x R y and y R z arrow x R z)$. Let us suppose that $F, w tack.rr square alpha arrow square square alpha$; we fix te following assignment $V(alpha) = {v | w R v}$. We have that $F,V,w tack.rr square alpha$ and by hypothesis $F,V,w tack.rr square square alpha$. Now for a generic $v in V(alpha)$, let $w''$ s.t. $v R w''$. As $F,V,w'' tack.rr alpha$, we must have that $R$ is transitive.

FARE A CASA LE ALTRE DEFINIZIONI.

- $"Fr"(K) = {<U,R>: R "is a generic relation"}$
- $"Fr"(K D) = {<U,R>: R "is total"}$
- $"Fr"(K T) = {<U,R>: R "is reflexive"}$
- $"Fr"(S 4) = {<U,R>: R "is a preorder"}$
- $"Fr"(S 4.2) = {<U,R>: R "is a total preorder"}$ 
- $dots$
- $"Fr"(S 5) = {<U,R>: R "is an equivalence relation"}$
