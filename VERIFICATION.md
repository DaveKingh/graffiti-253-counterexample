# Verification record

Executed 27 November 2026 on Windows with Lean and Mathlib 4.36.0. The pinned Mathlib commit is `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.

## Strict Lake build

The final source was compiled successfully with `lake --wfail build`. A second invocation replayed the following diagnostics from the checked build.

```text
ℹ [2480/2482] Replayed Graffiti253
info: Graffiti253.lean:245:0: Graffiti253.counterexample253 : ¬Conjecture253
info: Graffiti253.lean:246:0: 'Graffiti253.counterexample253' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Graffiti253.lean:247:0: 'Graffiti253.exactTotalDominationFive' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Graffiti253.lean:248:0: 'Graffiti253.girth_eq_five' depends on axioms: [propext, Classical.choice, Quot.sound]
Build completed successfully (2482 jobs).
```

## External import and axiom audit

The following output comes from `lake env lean --stdin` importing the compiled `Graffiti253` module and issuing `#print`, `#check`, and `#print axioms` commands. The extended girth formulation treats acyclic graphs as having infinite girth. The supplied graph has ordinary girth five, so it also refutes the formulation restricted to graphs with a cycle. The all-total-dominating-sets lower bound is the setwise form of the minimum-cardinality inequality.

```text
def Graffiti253.Conjecture253 : Prop :=
∀ (V : Type) [inst : Fintype V] (G : SimpleGraph V) [inst_1 : DecidableRel G.Adj],
  G.Connected →
    5 ≤ G.egirth →
      ∀ (m : ℕ), Graffiti253.LeastDegreeMode G m → ∀ (S : Finset V), Graffiti253.TotalDominates G S → 1 + m ≤ S.card
Graffiti253.counterexample253 : ¬Graffiti253.Conjecture253
Graffiti253.graph_connected : Graffiti253.graph.Connected
Graffiti253.girth_eq_five : Graffiti253.graph.girth = 5
Graffiti253.leastDegreeMode_five : Graffiti253.LeastDegreeMode Graffiti253.graph 5
Graffiti253.exactTotalDominationFive :
  (∃ S, Graffiti253.TotalDominates Graffiti253.graph S ∧ S.card = 5) ∧
    ∀ (S : Finset Graffiti253.Vertex), Graffiti253.TotalDominates Graffiti253.graph S → 5 ≤ S.card
'Graffiti253.counterexample253' depends on axioms: [propext, Classical.choice, Quot.sound]
'Graffiti253.exactTotalDominationFive' depends on axioms: [propext, Classical.choice, Quot.sound]
'Graffiti253.girth_eq_five' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Independent Python check

Command `python verify.py --exhaustive`. A separate comparison checked that all 32 edges in the Python data agree with the Lean neighborhood table.

```text
Vertices: 20; edges: 32; wedges: 90
Girth: 5; degree frequencies: {1: 3, 2: 4, 3: 4, 4: 4, 5: 5}
Least modal degree: 5; total domination number: 5
Verified strict inequality: 5 < 1 + 5.
Total dominating sets of sizes 0 through 5: [0, 0, 0, 0, 0, 1]
```

A fresh Codex context reviewed the prose proof and independently checked its graph data. The review found the proof valid and identified a definition wording issue for the one-vertex graph. The prose now defines total domination for the relevant nontrivial connected graphs. Codex model reviews are same-family and provisional.

A separate fresh Codex context reviewed the exported Lean statement, its proof dependencies, the adjacency data, and both execution logs. It found no mathematical blocker. That reviewer independently compared the graph data and read the Lean logs.
