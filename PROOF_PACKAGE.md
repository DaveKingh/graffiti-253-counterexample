# A 20-vertex counterexample to Graffiti.pc Conjecture 253

## Statement and context

Let $G$ be a finite simple connected graph with at least two vertices. Its total domination number $\gamma_t(G)$ is the minimum size of a set $S$ such that every vertex, including each vertex of $S$, has a neighbor in $S$. The least modal degree $\operatorname{mode}_{\min}(G)$ is the smallest degree attaining the maximum frequency in the degree sequence.

Conjecture 253 in Ermelinda DeLaViña's [*Written on the Wall II*](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf) asserted that every such graph of girth at least five satisfies $\gamma_t(G)\geq 1+\operatorname{mode}_{\min}(G)$. The catalogue credits Desormeaux and Henning with the [girth-at-least-seven result](https://doi.org/10.1007/s10878-014-9708-2). Jonas J. Gebendorfer gave a [30-vertex, 53-edge counterexample](https://github.com/google-deepmind/formal-conjectures/issues/7263) before this project and supplied a [Lean formalization](https://github.com/google-deepmind/formal-conjectures/pull/7367). The contribution here is a smaller explicit counterexample.

## Construction

On vertex set $\{0,1,\ldots,19\}$, take the open neighborhoods below. Each row omits its own label and the rows are symmetric, so they define a simple undirected graph.

| Vertex | Open neighborhood | Degree |
|---:|:---|---:|
| 0 | 1, 5, 7, 8, 9 | 5 |
| 1 | 0, 2, 6, 10, 11 | 5 |
| 2 | 1, 3, 12, 13, 14 | 5 |
| 3 | 2, 4, 5, 15, 16 | 5 |
| 4 | 3, 6, 17, 18, 19 | 5 |
| 5 | 0, 3 | 2 |
| 6 | 1, 4 | 2 |
| 7 | 0 | 1 |
| 8 | 0, 12, 16, 18 | 4 |
| 9 | 0, 14, 15, 19 | 4 |
| 10 | 1, 16, 19 | 3 |
| 11 | 1, 18 | 2 |
| 12 | 2, 8, 19 | 3 |
| 13 | 2 | 1 |
| 14 | 2, 9, 18 | 3 |
| 15 | 3, 9 | 2 |
| 16 | 3, 8, 10 | 3 |
| 17 | 4 | 1 |
| 18 | 4, 8, 11, 14 | 4 |
| 19 | 4, 9, 10, 12 | 4 |

The resulting graph has 32 edges. Vertices 0 through 4 form a path. Every other vertex has a neighbor on that path, so the graph is connected.

## Girth and degree mode

For an edge $uv$, the rows $N(u),N(v)$ have empty intersection. For all distinct $u,v$, the rows intersect in at most one label. These two finite statements can be checked directly from the table. Equivalently, for each vertex $w$, put its unordered pairs of neighbors on a list. The concatenation has 90 entries with no repetitions, and none of the entries is an edge of the graph. The companion Python checker reproduces both tests, and the Lean certificate checks the adjacency-table statements in the kernel.

A triangle would give a common neighbor of its adjacent endpoints. A four-cycle would give two different common neighbors of its opposite vertices. Hence neither occurs. The cycle $0,1,2,3,5,0$ shows that the girth is exactly five.

The frequencies of degrees $1,2,3,4,5$ are $3,4,4,4,5$, respectively. Therefore 5 is the unique modal degree.

## Total domination

The set $\{0,1,2,3,4\}$ totally dominates. Its induced path has no isolated vertex, and every remaining vertex has a neighbor on it.

For a lower bound, take the five neighborhoods
$$
N(7)=\{0\},\quad N(13)=\{2\},\quad N(17)=\{4\},\quad
N(0)=\{1,5,7,8,9\},\quad N(4)=\{3,6,17,18,19\}.
$$
They are nonempty and pairwise disjoint. Every total dominating set intersects each of them, so it must have size at least five. We obtain
$$
\gamma_t(G)=5<6=1+\operatorname{mode}_{\min}(G).
$$

This example decreases the order of the documented 30-vertex counterexample by ten. The minimum possible order remains unclaimed.
