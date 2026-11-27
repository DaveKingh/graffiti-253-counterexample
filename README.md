# A smaller girth-five counterexample to Graffiti.pc Conjecture 253

We give a connected simple graph on **20 vertices and 32 edges** with girth 5, unique modal degree 5, and total domination number 5. The conjectured lower bound is `1 + 5 = 6`.

Jonas J. Gebendorfer [previously gave a 30-vertex, 53-edge counterexample](https://github.com/google-deepmind/formal-conjectures/issues/7263), with a subsequent [Lean submission](https://github.com/google-deepmind/formal-conjectures/pull/7367). This independently found example has ten fewer vertices. No claim of minimum order is made.

- [Mathematical proof and adjacency table](PROOF_PACKAGE.md)
- [Lean certificate](Graffiti253.lean)
- [Graph and certificate data](witness.json)
- [Literature search and scope](NOVELTY.md)
- [Candidate screening](CANDIDATES.md)
- [Executed verification and axiom output](VERIFICATION.md)

## Reproduce

Install [Lean via elan](https://lean-lang.org/install/). The repository pins Lean and Mathlib 4.36.0. Run the following commands from the repository root.

```text
lake exe cache get Mathlib.Combinatorics.SimpleGraph.Girth
lake --wfail build
lake env lean Graffiti253.lean
python verify.py --exhaustive
```

The optional Python check uses only the standard library. Run `python search.py 5` to replay discovery of the same edge list. It recomputes connectivity, the cycle checks, the degree histogram, and both domination certificates. With `--exhaustive` it also counts all total dominating sets of sizes 0 through 5. Lean checks the graph from its neighborhood table, without depending on the Python search or on its output.

## Contributions

DaveKingh commissioned the exploration, selected the high-level scope, and authorized publication. OpenAI Codex searched the literature, discovered the example using local graph search, and produced the proof, code, and verification records. Separate Codex contexts performed provisional novelty and proof reviews. Gebendorfer's prior counterexample and formalization are credited in the proof and literature record.
