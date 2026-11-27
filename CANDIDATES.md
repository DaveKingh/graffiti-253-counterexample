# First-round candidates

Screening date: 27 November 2026 (China Standard Time). The primary source for all three statements is Ermelinda DeLaViña's [*Written on the Wall II*](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf), November 2026 snapshot.

## 185. Spanning-tree leaves, induced bipartite subgraphs, and the square graph

For a finite simple connected graph G with at least two vertices, the conjecture states that L(G) + b(G) is at least Δ(G²) + 2 avgdist(G²). Here L is the maximum leaf count of a spanning tree, b is the largest order of an induced bipartite subgraph, G² joins distinct vertices at distance at most two, Δ is maximum degree, and avgdist averages over distinct vertex pairs.

[Kuberwastaken's C5 clique-blow-up audit](https://github.com/Kuberwastaken/c5-k4) reports equality on this family. For diameter-two graphs the square is complete, so the gap is whether L(G) + b(G) is always at least |V(G)| + 1 in this class. A search can use exact connected dominating sets to compute L for order at least three, exact induced bipartite order, and integer sums of distances. A Lean proof would need to connect these computations to spanning trees and exact distances. The first small-graph scan found no counterexample.

## 253. Total domination and the least modal degree

For a finite simple connected graph G of girth at least five, the conjecture states γt(G) ≥ 1 + mode_min(G). Every vertex, including vertices in the total dominating set, must have a neighbor in that set. Among the most frequent degree values, mode_min is the smallest.

The catalogue credits [Desormeaux and Henning](https://doi.org/10.1007/s10878-014-9708-2) with the girth-at-least-seven case. The remaining cases motivating the search therefore had girth five or six. We searched graphs with a built-in small total dominating set while suppressing triangles and four-cycles and diversifying outside degrees. The Lean obligations are to certify connectivity, exact girth, both exact total domination bounds, and the degree mode over all natural degrees.

We later found [Gebendorfer's prior public disproof](https://github.com/google-deepmind/formal-conjectures/issues/7263). The independent search found a smaller counterexample and the final scope was adjusted accordingly. See [the proof](PROOF_PACKAGE.md) and [novelty record](NOVELTY.md).

## 324. Havel–Hakimi residue and well-total domination

For a finite simple connected graph G of order greater than one, the statement requires every inclusion-minimal total dominating set to be minimum when the largest union of open neighborhoods of endpoints of an edge of the complement is at most one plus the Havel–Hakimi residue of G. The residue is the number of final zeros after repeatedly deleting the largest degree and decrementing that many next-largest degrees.

The [residue bound of Favaron, Mahéo and Saclé](https://doi.org/10.1002/jgt.3190150107) shows that the residue is at most the independence number. Consequently a maximum independent set can have at most one exceptional outside vertex that is not complete to it, under the hypothesis. What remains is to characterize all inclusion-minimal total dominating sets, including those contained entirely outside that independent set. A search can enumerate degree sequences and minimal total dominating sets, and encode the hypothesis directly through complement neighborhoods. A Lean proof would have to certify the exact Havel–Hakimi process as well as inclusion-minimality. The first scan found no counterexample.

## Bounded probes

For each candidate, a standard-library Python probe checked Brendan McKay's [connected graph6 census](https://users.cecs.anu.edu.au/~bdm/data/graphs.html) for orders 2 through 9, totalling 273,192 graphs per candidate. It returned zero witnesses in each of those three scans. These were scouting runs. The final example and its proof do not rely on the graph census or on the absence of a smaller example.
