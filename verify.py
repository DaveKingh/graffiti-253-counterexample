"""Check the public witness with Python's standard library."""
from collections import Counter, deque
from itertools import combinations
import argparse
import json
from pathlib import Path


def verify(witness):
    n = witness["vertices"]
    adj = [set() for _ in range(n)]
    edge_set = set()
    for u, v in witness["edges"]:
        if not 0 <= u < v < n or (u, v) in edge_set:
            raise ValueError(f"Not a distinct canonical edge: {(u, v)}")
        edge_set.add((u, v))
        adj[u].add(v)
        adj[v].add(u)

    reached, frontier = {0}, deque([0])
    while frontier:
        for v in adj[frontier.popleft()] - reached:
            reached.add(v)
            frontier.append(v)
    if len(reached) != n:
        raise ValueError("Witness is disconnected.")

    wedges = Counter(pair for row in adj for pair in combinations(sorted(row), 2))
    if wedges.keys() & edge_set:
        raise ValueError("Witness contains a triangle.")
    if any(count > 1 for count in wedges.values()):
        raise ValueError("Witness contains a four-cycle.")
    cycle = witness["fiveCycle"]
    if len(cycle) != 5 or len(set(cycle)) != 5:
        raise ValueError("The five-cycle does not have five distinct vertices.")
    if not all(v in adj[u] for u, v in zip(cycle, cycle[1:] + cycle[:1])):
        raise ValueError("The claimed five-cycle is missing an edge.")

    histogram = Counter(map(len, adj))
    peak = max(histogram.values())
    modal_degrees = sorted(degree for degree, frequency in histogram.items() if frequency == peak)
    if modal_degrees != [5]:
        raise ValueError(f"Unexpected modal degrees: {modal_degrees}")

    dominating_set = set(witness["totalDominatingSet"])
    if not all(row & dominating_set for row in adj):
        raise ValueError("The upper-bound set fails to totally dominate.")
    packing = [adj[v] for v in witness["packingVertices"]]
    if any(not row for row in packing) or any(a & b for a, b in combinations(packing, 2)):
        raise ValueError("The lower-bound neighborhoods are not nonempty and pairwise disjoint.")
    if len(packing) != len(dominating_set) or len(dominating_set) >= 1 + modal_degrees[0]:
        raise ValueError("The two domination bounds do not certify a counterexample.")

    print(f"Vertices: {n}; edges: {len(edge_set)}; wedges: {wedges.total()}")
    print(f"Girth: 5; degree frequencies: {dict(sorted(histogram.items()))}")
    print(f"Least modal degree: {modal_degrees[0]}; total domination number: {len(dominating_set)}")
    print("Verified strict inequality: 5 < 1 + 5.")

    if witness.get("auditSmallSubsets"):
        results = []
        for size in range(len(dominating_set) + 1):
            total = sum(all(row.intersection(candidate) for row in adj)
                        for candidate in combinations(range(n), size))
            results.append(total)
        if any(results[:-1]) or results[-1] != 1:
            raise ValueError(f"Unexpected exhaustive totals: {results}")
        print(f"Total dominating sets of sizes 0 through 5: {results}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--exhaustive", action="store_true")
    args = parser.parse_args()
    source = Path(__file__).with_name("witness.json")
    data = json.loads(source.read_text(encoding="utf-8-sig"))
    data["auditSmallSubsets"] = args.exhaustive
    verify(data)
