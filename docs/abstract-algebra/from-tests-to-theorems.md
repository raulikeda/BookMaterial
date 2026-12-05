---
icon: lucide/gavel
---

# From Tests to Theorems

Every week a student poses some version of the same question: is computer science still worth studying when AI writes code? The question contains a false premise. It assumes the programmer's job was typing code. It never was. Typing was always the cheap part. What was expensive was deciding what to build, decomposing the problem, noticing that something is subtly wrong, and answering for the consequences. AI did not eliminate the programmer. It eliminated the routine part of the job and exposed what the profession actually consisted of.

The thesis of this page: the scarce skill is no longer writing code but stating what must be true. The algebra that makes such statements precise is the subject of this section.

## What machines now do well

CRUD applications, REST endpoints, sign-up forms, ETL scripts, happy-path unit tests. All of this is highly regular text with millions of public examples and shallow semantics. Correctness can be checked by inspection or a handful of tests. Language models learn this material quickly.

There is an irony here. Code is formal, unambiguous, and checkable. That makes it hard for humans to produce at scale and easy for a statistical machine trained on public repositories. What remains hard is what was never written down: the intent, the domain, and the conditions under which a system is worth anything. As the marginal cost of code approaches zero, the bottleneck migrates from production to specification and verification.

## Three levels of confidence

Dijkstra stated the limit of testing in 1972: testing shows the presence of bugs but never their absence.[^1] The remark still organizes how software is built. Most engineering runs on belief. You implement a structure, run a few tests, and assume the properties hold.

Consider a sorting function. Three statements about it differ in what they establish:

1. An example test asserts that `sort([3, 1, 2])` returns `[1, 2, 3]`. It checks one point of an infinite space.
2. A property test, in the style of QuickCheck[^2] or Hypothesis[^3], asserts that the output is sorted and is a permutation of the input for many random lists. It checks a sample with good statistical coverage.
3. A proof asserts that for every list, the output is sorted and is a permutation of the input. It checks the entire universal quantifier.

Formally, the specification is a proposition from First Order Logic:

$$\forall\, xs : \mathrm{List}\ \alpha,\quad \mathrm{Sorted}(\mathrm{sort}\ xs) \;\wedge\; \mathrm{Perm}(\mathrm{sort}\ xs)\ xs$$

Level 3 was impractical for almost all software because of cost. The verification of the seL4 microkernel consumed years of expert effort, and the resulting Isabelle/HOL development dwarfed the kernel source it verified.[^4] That cost is what AI is now bringing down.

## The certificate asymmetry

Finding a proof is hard. Checking a proof is easy. This is the same asymmetry that defines the class NP: a witness may be expensive to produce but cheap to verify.

This changes the relationship with AI. A model can hallucinate, explore wrong paths, and burn hours of compute. None of that matters if the output arrives with a certificate that a small trusted checker accepts or rejects mechanically. Trust in the whole system then reduces to trust in the kernel. This is the criterion de Bruijn applied when he designed Automath: the trusted core should be small enough to check by hand.[^5]

The idea has a history:

- Proof-carrying code sends a binary together with a proof that it respects a safety policy. The consumer checks the proof instead of trusting the producer.[^6]
- Certifying algorithms return a result together with a witness. A bipartiteness algorithm returns either a 2-colouring or an odd cycle, and checking either one takes linear time.[^7]
- Hoare logic provides the bridge to imperative code. A triple \(\{P\}\ C\ \{Q\}\) states that if \(P\) holds before \(C\), then \(Q\) holds after.[^8]

The loop rule shows where the difficulty lives:

$$\frac{\{I \wedge b\}\ C\ \{I\}}{\{I\}\ \mathbf{while}\ b\ \mathbf{do}\ C\ \{I \wedge \neg b\}}$$

A checker can apply the rule on its own. What it cannot do is invent the invariant \(I\). Verifiers such as Dafny[^9] and Nagini[^10], together with Why3, compute weakest preconditions, generate verification conditions, and discharge them with SMT solvers such as Z3 and CVC5. Invariant search and auxiliary lemmas were the drudgery that made formal verification impractical at scale. This is the kind of search that language models are getting good at. DeepMind's AlphaProof reached silver-medal level at the International Mathematical Olympiad by proving statements in Lean.[^11]

## One object, three faces

The bridge between writing programs and proving theorems is not a metaphor. It is an exact correspondence with a three-step history. Curry's work on combinatory logic in the 1930s treated the types of his systems as formulas of an implicational logic.[^12] Howard made the correspondence explicit: propositions are types and proofs are programs, in a manuscript from 1969 that was published in 1980.[^13] Lambek connected the typed lambda calculus to cartesian closed categories in the early 1970s, showing that such categories compute exactly what the calculus denotes.[^14] Three faces of the same object:

| Logic | Type theory | Category theory |
| --- | --- | --- |
| Proposition \(A\) | Type \(A\) | Object \(A\) |
| Proof of \(A\) | Term \(a : A\) | Morphism \(1 \to A\) |
| \(A \land B\) | Product \(A \times B\) | Categorical product |
| \(A \lor B\) | Sum \(A + B\) | Coproduct |
| \(A \to B\) | Function type \(A \to B\) | Exponential \(B^A\) |
| \(\bot\) | Empty type | Initial object |
| \(\forall x.\, P(x)\) | Dependent type \(\Pi\) | Right adjoint to pullback |
| \(\exists x.\, P(x)\) | Dependent type \(\Sigma\) | Left adjoint to pullback |
| Proof normalization | \(\beta\)-reduction | Composition equations |

In Lean 4,[^15] the proof that conjunction commutes and the function that swaps the components of a pair are the same term:

```lean
theorem and_swap (p q : Prop) : p ∧ q → q ∧ p :=
  fun ⟨hp, hq⟩ => ⟨hq, hp⟩

def swap {α β : Type} : α × β → β × α :=
  fun ⟨a, b⟩ => ⟨b, a⟩
```

Only the universe changes, from `Prop` to `Type`. Read categorically, both are instances of the symmetry \(A \times B \to B \times A\) that every cartesian closed category provides.

With dependent types, the specification moves into the signature:

```lean
-- signature sketch, requires Mathlib
-- def sort (xs : List Nat) :
--     { ys : List Nat // List.Sorted (· ≤ ·) ys ∧ List.Perm ys xs }
```

Any implementation the kernel accepts against such a type is correct by construction. Correctness becomes a property the checker enforces, not a property tests sample. There is no test suite to write.

## The wrong theorem

Put the pieces together. AI produces the code and searches for the proof. The kernel checks it. What is left for the human is the one step neither can do for them: saying what must be true.

| Dimension | Engineer today | Theorem architect |
| --- | --- | --- |
| Main artifact | Code | Specification |
| Guarantee | Tests, review, belief | Kernel-checked proof |
| Abstraction | Classes, services, APIs | Types, laws, algebraic structures |
| Role of AI | Autocomplete | Implementation and proof search |
| Typical error | Bug in the implementation | Wrong theorem |

The last row matters most. A perfect proof of a wrong theorem is still a wrong system. Suppose sorting is specified with sortedness alone and the permutation clause is forgotten. A function that always returns the empty list satisfies the specification, and the checker accepts it without complaint.

```lean
def SortedOn : List Nat → Prop
  | [] => True
  | x :: xs => (∀ y ∈ xs, x ≤ y) ∧ SortedOn xs

-- satisfies the weak specification, for every input
def badSort (xs : List Nat) : { ys : List Nat // SortedOn ys } :=
  ⟨[], by simp [SortedOn]⟩
```

The checker will not catch that. Nobody will, except someone who understands the problem. The scarce skill stops being programming and becomes specifying well: seeing the edge cases, knowing what to hide behind an abstraction, choosing the right mathematical structure, and not forgetting the clause that rules out cheating.

## Filtering and aggregation as algebra

Take the most mundane task in data analysis: filter rows and aggregate a metric. In today's vocabulary it is a chain like `df[df.active].value.sum()`. In the theorem architect's vocabulary it is two structures with laws.

Filtering is a monoid homomorphism. Filtering a concatenation is the same as concatenating the filters:

$$\mathrm{filter}\ p\ (xs \mathbin{+\!\!+} ys) = \mathrm{filter}\ p\ xs \mathbin{+\!\!+} \mathrm{filter}\ p\ ys$$

Aggregation is a monoid homomorphism from lists into a monoid \((M, \oplus, e)\):

$$h([\,]) = e \qquad h(xs \mathbin{+\!\!+} ys) = h(xs) \oplus h(ys)$$

That law is what lets you split data into a thousand partitions, aggregate each one on a different node, and combine the partial results under any grouping. MapReduce, Spark, and SQL optimizers work because it holds.[^16] The mean is not a monoid operation, but the pair (sum, count) is, and the mean falls out at the end.

Now the detail that separates belief from guarantee: floating-point addition is not associative. In Python, `(0.1 + 0.2) + 0.3` evaluates to `0.6000000000000001` while `0.1 + (0.2 + 0.3)` evaluates to `0.6`. Anyone aggregating floats in parallel and expecting identical results is relying on a law that fails. The specification forces a choice: integers in cents, decimal arithmetic, or an explicitly accepted tolerance.

In Python you can get close today by combining Hoare-style contracts[^17] with property testing of the algebraic law:

```python
from dataclasses import dataclass
import icontract
from hypothesis import given, strategies as st

@dataclass(frozen=True)
class Stats:
    total: int
    count: int

    def combine(self, other: "Stats") -> "Stats":
        return Stats(self.total + other.total, self.count + other.count)

EMPTY = Stats(0, 0)

@icontract.require(lambda rows: all(isinstance(r, int) and r >= 0 for r in rows))
@icontract.ensure(lambda rows, result: result.count == len(rows))
@icontract.ensure(lambda result: result.total >= 0)
def aggregate(rows: list[int]) -> Stats:
    acc = EMPTY
    for r in rows:
        acc = acc.combine(Stats(r, 1))
    return acc

@given(st.lists(st.integers(0, 10**9)), st.lists(st.integers(0, 10**9)))
def test_homomorphism(a: list[int], b: list[int]) -> None:
    assert aggregate(a + b) == aggregate(a).combine(aggregate(b))
```

The division of labor is the point. The body of `aggregate` is the part a model can generate. The contracts and the homomorphism law are the part a human must state. This is still belief by sampling, not proof: Python's types are not strong enough to carry the theorem. CrossHair analyzes code against contracts through symbolic execution,[^18] and Nagini verifies a subset of the language,[^10] but the full guarantee requires a proof-capable language such as `Lean`, `Dafny`, or `F*`.

The direction is visible in standards work. C++ voted contracts (pre, post, contract_assert) into its C++26 draft. After the standard failed an ISO ballot in October 2026, the committee kept contracts in a revised draft, and final approval is still pending.[^19] Python attempted something similar with PEP 316, whose status remains Deferred.[^20] The usual path: an idea is born as a library, matures, and becomes syntax.

## Structures missing from mainstream languages
 
Every major turn in programming absorbed a piece of mathematics: the lambda calculus gave us first-class functions, type theory gave us safety, monads gave us effects. If writing code has become cheap, the bottleneck becomes the vocabulary we use to describe programs. Four structures are mature in mathematics and absent from the grammar of popular languages.
 
| Structure | What it guarantees | Where it hurts today | Categorical reading |
| --- | --- | --- | --- |
| Semiring | One algorithm, many meanings: (𝔹, ∨, ∧) decides reachability, (ℝ ∪ {∞}, min, +) finds shortest paths, (ℕ, +, ×) counts paths in an acyclic graph | Floyd-Warshall, Viterbi and CYK rewritten by hand for each algebra | Monoid object in a commutative monoidal category |
| Sheaf | Local data that agree on overlaps glue uniquely into a global state | Consistency in distributed systems, sensor and database fusion | Contravariant functor with a gluing axiom |
| Operad, cooperad, PROP | n→1 composition, 1→n decomposition and n→m circuits, independent of plugging order | Pipelines and components with interfaces checked at runtime | Multicategories and symmetric monoidal categories |
| Galois connection | Approximation that loses precision but never lies | Static analysis, abstract interpretation, morphology (erosion and dilation) | Adjunction between partial orders |
 
### One algorithm, three semirings
 
Imagine a language where a semiring is a declaration the compiler checks, and a block can say which semiring `+` and `*` mean inside it.
 
```python
# hypothetical syntax: this is not valid Python
 
semiring Tropical over float:
    add  = min
    mul  = lambda a, b: a + b
    zero = float("inf")
    one  = 0.0
    idempotent                  # a + a == a, checked when the declaration compiles
 
semiring Boolean over bool:
    add  = lambda a, b: a or b
    mul  = lambda a, b: a and b
    zero = False
    one  = True
    idempotent
 
semiring Counting over int:
    add  = lambda a, b: a + b
    mul  = lambda a, b: a * b
    zero = 0
    one  = 1                    # not idempotent: 1 + 1 != 1
 
def floyd_warshall(n, edges, S):
    with semiring(S):           # inside the block: + is S.add, * is S.mul, 0 is S.zero
        d = [[0] * n for _ in range(n)]
        for u, v, w in edges:
            d[u][v] += w
        for k in range(n):
            for i in range(n):
                for j in range(n):
                    d[i][j] += d[i][k] * d[k][j]
    return d
 
tropical = floyd_warshall(3, [(0, 1, 2), (1, 2, 3), (0, 2, 10)], Tropical)
# tropical[0][2] == 5
 
boolean = floyd_warshall(3, [(0, 1, True), (1, 2, True), (0, 2, True)], Boolean)
# boolean[0] == [False, True, True]
 
counting = floyd_warshall(3, [(0, 1, 1), (1, 2, 1), (0, 2, 1)], Counting)
# counting[0] == [0, 1, 2]
```
 
The weight of a path is the product (⊗) of its edge weights, and `d[i][j]` ends up as the sum (⊕) of the weights of the paths from `i` to `j`. The same three loops find the shortest distance, decide reachability or count paths, depending only on `S`.
 
Notice that `d` starts at `zero` everywhere, including the diagonal. The function computes paths with **at least one edge**. That is why `boolean[0][0]` is `False`: there is no cycle through vertex 0. The `one` field is still part of every semiring, because the laws and the correctness condition below need it.
 
The `with semiring(S)` block does two jobs. It rewrites `+` and `*` into `S.add` and `S.mul` inside its scope, and it refuses to run unless `S` was declared as a semiring whose laws (associativity, commutativity of ⊕, distributivity, neutral and absorbing elements) have been proved or at least property-tested.
 
### When the simple update is correct
 
The three loops above are not correct for every semiring on every graph. The general update, for an arbitrary closed semiring, has a star in the middle:
 
```text
d[i][j] ⊕= d[i][k] ⊗ d[k][k]* ⊗ d[k][j]      where   a* = 1 ⊕ a ⊕ a² ⊕ a³ ⊕ …
```
 
The star accounts for going around cycles through `k` any number of times. The simple update is the special case `d[k][k]* = 1`, and that holds exactly when cycles add nothing:
 
> **Condition.** For the weight c of every cycle in the graph, 1 ⊕ c = 1.
 
If 1 ⊕ c = 1, then 1 ⊕ c ⊕ c² = 1 ⊕ c(1 ⊕ c) = 1 ⊕ c = 1, and by induction every partial sum of c* is 1. Instantiated in our three semirings:
 
| Semiring | 1 ⊕ c = 1 means | So the simple loop is correct when |
| --- | --- | --- |
| Boolean | `True or c == True` | always |
| Tropical | `min(0, c) == 0`, that is c ≥ 0 | there is no negative cycle |
| Counting | `1 + c == 1`, that is c = 0 | there is no cycle at all |
 
When the condition fails, the function does not crash. It returns a wrong answer. With edges 0→1, 1→0 and 1→2, the counting version returns `d[0][2] == 2`, but there are infinitely many walks from 0 to 2, since you can go around 0↔1 as often as you like. With a negative cycle, the tropical version returns finite distances when the true answer is −∞.
 
This is the theorem architect's point in miniature. The condition belongs in the specification, not in a comment:
 
```python
# hypothetical syntax
def floyd_warshall(n, edges, S)
    requires forall c in cycles(edges): S.one + weight(c, S) == S.one
    ensures  forall i, j: result[i][j] == sum(S, weight(p, S) for p in paths(i, j, edges)):
    ...
```
 
Discharging that `requires` clause is real work: for the tropical semiring it is negative-cycle detection, which is what Bellman-Ford does. The compiler should demand it before accepting `floyd_warshall(n, edges, Counting)` on a graph it cannot show to be acyclic.
 
### What you can write today
 
Python cannot rebind `+` and `*` for a block, because an operator's meaning comes from the types of its operands, not from where the code sits. You can still pass the semiring as a value and write the operations by hand:
 
```python
from dataclasses import dataclass
from typing import Callable, Generic, TypeVar
import operator as op
 
T = TypeVar("T")
 
@dataclass(frozen=True)
class Semiring(Generic[T]):
    add: Callable[[T, T], T]
    mul: Callable[[T, T], T]
    zero: T
    one: T
 
TROPICAL = Semiring(min, op.add, float("inf"), 0.0)
BOOLEAN = Semiring(op.or_, op.and_, False, True)
COUNTING = Semiring(op.add, op.mul, 0, 1)
 
def floyd_warshall(n, edges, S):
    d = [[S.zero] * n for _ in range(n)]
    for u, v, w in edges:
        d[u][v] = S.add(d[u][v], w)
    for k in range(n):
        for i in range(n):
            for j in range(n):
                d[i][j] = S.add(d[i][j], S.mul(d[i][k], d[k][j]))
    return d
 
tropical = floyd_warshall(3, [(0, 1, 2), (1, 2, 3), (0, 2, 10)], TROPICAL)
boolean = floyd_warshall(3, [(0, 1, True), (1, 2, True), (0, 2, True)], BOOLEAN)
counting = floyd_warshall(3, [(0, 1, 1), (1, 2, 1), (0, 2, 1)], COUNTING)
 
assert tropical[0][2] == 5
assert boolean[0] == [False, True, True]
assert counting[0] == [0, 1, 2]
```
 
It works, and it is the same idea as an OCaml functor receiving a semiring module. What it cannot do is the second job: nothing stops you from building a `Semiring` whose `add` is not associative, and nothing checks the cycle condition before the loop runs. In the language we imagined, both would be compile-time obligations.

All four structures are categorical at bottom. That is not a coincidence. Category theory supplies the common language, and together with type theory it is the natural foundation for the next generation of programming languages. Later pages in this section treat each structure.

## What this means for you

If you are a student and this page has left you feeling discouraged, the outlook is favorable and the work is real. Mathematics has become more important, not less. Those who only know syntax compete with AI. Those who know how to specify, decompose, and choose the right structure direct it.

In practice, this changes what is worth studying:

1. Decomposition and abstraction before any language. Break the problem into parts, each with its own contract.
2. Reading code with a critical eye before writing it fluently. You need to notice when the AI met the contract in a strange or inefficient way.
3. Logic and discrete mathematics as working tools, not a first-semester course to forget.
4. Types and contracts from the very first program. Begin every function by asking what must hold before it runs and what must hold after.
5. At least one proof assistant, such as Lean, Dafny, or Coq, to experience the difference between a test and a proof.

The path is not untried. How to Design Programs starts every function with its signature, purpose, and examples.[^21] Leino's Program Proofs develops verified programs alongside their specifications.[^22] Software Foundations does the same in Coq, far more heavily.[^23] What is still missing is an introductory course, in a popular language, that treats the specification as the starting point and the code as its consequence. This section is a draft of one.

## Summary

The bottleneck in software has moved. When code is cheap, value concentrates in specification, and the natural form of a specification is a theorem. Example tests, property tests, and proofs differ in what they establish, and dependent types move the specification into the signature so the kernel enforces it. The witness asymmetry that defines NP makes machine-produced proofs viable: finding is hard, checking is easy, and the trusted core stays small. The human contribution is the statement of what must be true, and the algebraic structures, monoids, semirings, sheaves, and adjunctions, are the vocabulary for that statement. A perfect proof of a wrong theorem is still a wrong system, so the scarce skill is specifying well.

## Exercises

### Level 1 - Foundations

1. Verify that \((\texttt{Stats}, \texttt{combine}, \texttt{EMPTY})\) forms a monoid. Check associativity and identity on small inputs, and state why `combine` is associative in general.
2. Compute the product of two \(2 \times 2\) matrices over the tropical semiring \((\mathbb{R} \cup \{\infty\}, \min, +)\) and over the boolean semiring. State what each result means.
3. Exhibit concrete floating-point numbers \(a\), \(b\), \(c\) such that \((a + b) + c \neq a + (b + c)\) in IEEE 754 double precision.
4. Explain why the mean of a list is not a monoid aggregation while the pair (sum, count) is.

### Level 2 - Application and Reasoning

1. Implement Floyd-Warshall parameterized by a semiring and run it over the boolean, counting, and tropical semirings on the same graph. Explain the difference in the diagonal entries.
2. Write a Hypothesis property test for the homomorphism law of an aggregate function you define. Include a floating-point version and identify the representation choice, cents, decimals, or tolerance, that makes the law hold.
3. Prove by structural induction that filtering preserves concatenation.
4. Specify a sorting function twice, once with sortedness alone and once with sortedness plus permutation. Write the empty-list implementation and explain which specification it satisfies and why the checker accepts it.
5. Encode the law \(h(xs \mathbin{+\!\!+} ys) = h(xs) \oplus h(ys)\) as a contract on a function you wrote, and test it.

### Level 3 - Challenge

1. Define `Sorted` and `Perm` for lists in Lean 4, Coq, or Dafny. Prove that `Perm` preserves length, and conclude that a specification containing the permutation clause rules out the empty-list implementation for non-empty inputs.
2. Prove the unit inequality \(x \le g(f(x))\) for a Galois connection between partial orders, and derive that approximation through it loses precision but never introduces unsoundness.
3. Find a presheaf on a simple topological space that satisfies the locality axiom but fails the gluing axiom, and prove your claim.
4. Let (S, ⊕, ⊗, 0, 1) be a semiring and suppose 1 ⊕ c = 1 for the weight c of every cycle in the graph.  
  a. Prove that after iteration k of Floyd-Warshall, `d[i][j]` is the ⊕-sum of the weights of all simple paths from i to j with at least one edge and all intermediate vertices in {0, …, k}.  
  b. Prove that, under the same condition, the ⊕-sum over all walks from i to j equals the ⊕-sum over simple paths. (Hint: inserting a cycle of weight c into a path of weight p gives p ⊗ c, and p ⊕ p ⊗ c = p ⊗ (1 ⊕ c))  
  c. Instantiate the result for the Boolean, tropical and counting semirings, and show that it gives the three conditions in the table above.  
  d. Give a graph and a semiring where the condition fails, and show that the simple update returns a wrong finite answer.  
5. Design a small PROP whose morphisms represent monoid homomorphisms. List its generators and relations, and compare the \(n \to 1\) composition with pipeline composition.

[^1]: E. W. Dijkstra, *The Humble Programmer*, Communications of the ACM 15(10), 1972, pp. 850-859.
[^2]: K. Claessen and J. Hughes, *QuickCheck*, ICFP 2000, pp. 268-279, doi:[10.1145/351240.351266](https://doi.org/10.1145/351240.351266).
[^3]: HypothesisWorks, *Hypothesis*, the property-based testing library for Python, [hypothesis.readthedocs.io](https://hypothesis.readthedocs.io).
[^4]: G. Klein et al., *seL4: Formal Verification of an Operating System Kernel*, SOSP 2009, pp. 207-220, doi:[10.1145/1629575.1629596](https://doi.org/10.1145/1629575.1629596).
[^5]: F. Dechesne and R. Nederpelt, *N.G. de Bruijn (1918-2012) and his Road to Automath, the Earliest Proof Checker*, The Mathematical Intelligencer 34, 2012, doi:[10.1007/s00283-012-9324-x](https://doi.org/10.1007/s00283-012-9324-x).
[^6]: G. C. Necula, *Proof-Carrying Code*, POPL 1997, doi:[10.1145/263699.263712](https://doi.org/10.1145/263699.263712).
[^7]: R. M. McConnell, K. Mehlhorn, S. Näher and V. Schweitzer, *Certifying algorithms*, Computer Science Review 5, 2011, pp. 119-161, doi:[10.1016/j.cosrev.2010.09.009](https://doi.org/10.1016/j.cosrev.2010.09.009).
[^8]: C. A. R. Hoare, *An Axiomatic Basis for Computer Programming*, Communications of the ACM 12(10), 1969, pp. 576-580.
[^9]: K. R. M. Leino, *Dafny: An Automatic Program Verifier for Functional Correctness*, LNCS 2010, pp. 348-370, doi:[10.1007/978-3-642-17511-4_20](https://doi.org/10.1007/978-3-642-17511-4_20).
[^10]: P. Eilers and P. Müller, *Nagini: A Static Verifier for Python*, LNCS 2018, doi:[10.1007/978-3-319-96145-3_33](https://doi.org/10.1007/978-3-319-96145-3_33).
[^11]: Google DeepMind, *AI achieves silver-medal standard solving International Mathematical Olympiad problems*, July 2024, [deepmind.google/discover/blog/ai-solves-imo-problems-at-silver-medal-level](https://deepmind.google/discover/blog/ai-solves-imo-problems-at-silver-medal-level/).
[^12]: H. B. Curry, *Functionality in Combinatory Logic*, Proceedings of the National Academy of Sciences 20(11), 1934, pp. 584-590, doi:[10.1073/pnas.20.11.584](https://doi.org/10.1073/pnas.20.11.584).
[^13]: W. A. Howard, *The Formulae-as-Types Notion of Construction*, in *To H. B. Curry: Essays on Combinatory Logic, Lambda Calculus and Formalism*, Academic Press, 1980. The manuscript dates from 1969.
[^14]: J. Lambek, *Deductive Systems and Categories III*, Lecture Notes in Mathematics, 1972, pp. 57-82, doi:[10.1007/bfb0073965](https://doi.org/10.1007/bfb0073965); and J. Lambek and P. J. Scott, *An Introduction to Higher Order Categorical Logic*, Cambridge University Press, 1986.
[^15]: *Lean 4*, the proof assistant and programming language, [lean-lang.org](https://lean-lang.org).
[^16]: J. Dean and S. Ghemawat, *MapReduce: Simplified Data Processing on Large Clusters*, OSDI 2004, USENIX.
[^17]: *icontract*, design by contract for Python, [pypi.org/project/icontract](https://pypi.org/project/icontract/).
[^18]: *CrossHair*, an analysis tool for Python, [github.com/pschanely/CrossHair](https://github.com/pschanely/CrossHair).
[^19]: T. Doumler et al., *Do not remove Contracts from C++26*, WG21 paper P4433R0, 2026, [open-std.org/jtc1/sc22/wg21/docs/papers/2026/p4433r0.pdf](https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2026/p4433r0.pdf).
[^20]: PEP 316, *Programming by Contract for Python*, status Deferred, [peps.python.org/pep-0316](https://peps.python.org/pep-0316/).
[^21]: M. Felleisen, R. B. Findler, M. Flatt and S. Krishnamurthi, *How to Design Programs: An Introduction to Programming and Computing*, MIT Press, 2001.
[^22]: K. R. M. Leino, *Program Proofs*, MIT Press, 2023.
[^23]: B. C. Pierce et al., *Software Foundations*, [softwarefoundations.cis.upenn.edu](https://softwarefoundations.cis.upenn.edu).

<script id="MathJax-script" src="https://unpkg.com/mathjax@3/es5/tex-mml-chtml.js"></script>
<script>
  window.MathJax = {
    tex: {
      inlineMath: [["\\(", "\\)"]],
      displayMath: [["\\[", "\\]"]],
      processEscapes: true,
      processEnvironments: true
    },
    options: {
      ignoreHtmlClass: ".*|",
      processHtmlClass: "arithmatex"
    }
  };

  document$.subscribe(() => {
    MathJax.startup.output.clearCache()
    MathJax.typesetClear()
    MathJax.texReset()
    MathJax.typesetPromise()
  })
</script>
