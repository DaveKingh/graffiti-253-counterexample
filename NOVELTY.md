# Literature and novelty record

Search date: 27 November 2026 (China Standard Time).

## Original statement and closest work

| Source | What it establishes |
|---|---|
| Ermelinda DeLaViña, [*Written on the Wall II*, entry 253](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf), announced 23 February 2007, November 2026 catalogue snapshot | Original total domination and modal degree statement. The catalogue still labels it open, but the snapshot does not record the public counterexample below. |
| Wyatt J. Desormeaux and Michael A. Henning, [*Lower bounds on the total domination number of a graph*](https://doi.org/10.1007/s10878-014-9708-2), *Journal of Combinatorial Optimization* **31** (2016), 52–66 | The catalogue credits this paper with the girth-at-least-seven case. The institutional abstract and bibliographic metadata were available. The full publisher text was unavailable in our checks. |
| Jonas J. Gebendorfer, [Formal Conjectures issue #7263](https://github.com/google-deepmind/formal-conjectures/issues/7263), opened 13 October 2026 | Public 30-vertex, 53-edge counterexample of girth five, with unique modal degree and total domination number both six. Its manuscript is undated. |
| Jonas J. Gebendorfer, [Formal Conjectures PR #7367](https://github.com/google-deepmind/formal-conjectures/pull/7367), opened 15 October 2026 | Submitted full Lean support for the 30-vertex example. The PR was open and unmerged when checked. The public prior work establishes priority for the disproof over this project. |
| Our example | 20 vertices, 32 edges, girth five, unique modal degree five, and total domination number five. The contribution is the ten-vertex reduction from that documented example and its certificates. |

## Search performed

The source search covered the catalogue, arXiv and its metadata search, scholarly web indexes, follow-up literature, GitHub issue/code/PR references including Formal Conjectures, Zenodo, Hexagon and indexed GitLab/AI Village material. Queries included:

- `"Graffiti.pc" "Conjecture 253" "counterexample"`
- `"WOWII 253" "girth" "counterexample"`
- `"least modal degree" "total domination" graph girth`
- `"minimum mode" "total domination" "girth" Desormeaux Henning`
- `"mode_min" "253" "Graffiti" Lean counterexample`
- `"Conjecture 253" "counterexample" "mode" "Gebendorfer"`
- Searches using the exact problem number, author name, order and graph parameters in combinations.

An independent fresh Codex context found issue #7263 through GitHub issue search after general web search missed it. That reviewer independently checked the 20-vertex candidate and parsed and verified the data of the 30-vertex graph. The review is same-family and provisional. The reviewer did not replay the earlier Lean project.

The final GitHub issue search for `"WOWII 253" in:title,body` returned exactly issue #7263 and PR #7367. Searches combining the exact conjecture number with `"modal degree"` and `"total domination"` each returned PR #7367. The final web searches also used the concrete orders and edge count.

As of 27 November 2026, the reviewed sources yielded no previous example on 20 or fewer vertices. This is a bounded literature statement. The result claims the specific comparison with Gebendorfer's example, without a new priority or minimum-order claim.
