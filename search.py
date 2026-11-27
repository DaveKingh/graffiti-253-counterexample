"""Construct and search girth >= 5 graphs with a prescribed total dominating set."""
from collections import Counter
from itertools import combinations
import argparse
import json
import math
import random


def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def edges(adj):
    return [(u, v) for u, row in enumerate(adj) for v in vertices(row) if u < v]


def add_neighbors(adj, mask):
    result = 0
    for v in vertices(mask):
        result |= adj[v]
    return result


def connected(adj, mask):
    reached = mask & -mask
    while True:
        expanded = (reached | add_neighbors(adj, reached)) & mask
        if expanded == reached:
            return reached == mask
        reached = expanded


def add_edge(adj, u, v):
    adj[u] |= 1 << v
    adj[v] |= 1 << u


def dominating_patterns(k):
    if k % 2:
        yield [(i, i + 1) for i in range(0, k - 3, 2)] + [(k - 3, k - 2), (k - 2, k - 1)]
    else:
        yield [(i, i + 1) for i in range(0, k, 2)]
    yield [(i, i + 1) for i in range(k - 1)]
    if k >= 5:
        yield [(i, (i + 1) % k) for i in range(k)]


def base_graph(k, internal, sharing, rng):
    adj = [0] * k
    for u, v in internal:
        add_edge(adj, u, v)
    pairs = [(u, v) for u, v in combinations(range(k), 2)
             if not ((adj[u] >> v) & 1 or adj[u] & adj[v])]
    rng.shuffle(pairs)
    for u, v in pairs[:sharing]:
        adj.append(0)
        add_edge(adj, u, len(adj) - 1)
        add_edge(adj, v, len(adj) - 1)
    for u in range(k):
        remaining = k - adj[u].bit_count()
        if remaining < 0:
            return None
        for _ in range(remaining):
            adj.append(0)
            add_edge(adj, u, len(adj) - 1)
    return adj


def is_safe_add(adj, u, v):
    if adj[u] & adj[v]:
        return False
    return not (add_neighbors(adj, adj[u]) & adj[v])


def run(k, restarts, steps, seed):
    rng = random.Random(seed)
    best = math.inf
    for restart in range(restarts):
        patterns = list(dominating_patterns(k))
        internal = patterns[restart % len(patterns)]
        baseline = k * k - 2 * len(internal)
        need = max(0, baseline - (k - 1) ** 2)
        adj = base_graph(k, internal, need + rng.randrange(0, k + 1), rng)
        if adj is None or len(adj) - k > (k - 1) ** 2:
            continue
        n = len(adj)
        outside_pairs = list(combinations(range(k, n), 2))
        degrees = [row.bit_count() for row in adj]
        count = Counter(degrees[k:])

        def objective():
            return sum(max(0, count[d] - k + 1) ** 2 for d in range(1, k))

        score = objective()
        for step in range(steps):
            if score < best:
                best = score
                print("best", k, restart, score, sorted(count.items()), flush=True)
            if score == 0 and connected(adj, (1 << n) - 1):
                print("COUNTEREXAMPLE", json.dumps({"n": n, "k": k, "edges": edges(adj)}), flush=True)
                return
            u, v = rng.choice(outside_pairs)
            if (adj[u] >> v) & 1:
                change = -1
            else:
                change = 1
                if degrees[u] >= k - 1 or degrees[v] >= k - 1 or not is_safe_add(adj, u, v):
                    continue
            for w in (u, v):
                count[degrees[w]] -= 1
                count[degrees[w] + change] += 1
            new_score = objective()
            temperature = .12 + 1.7 * (1 - (step % 4000) / 4000)
            if new_score <= score or rng.random() < math.exp((score - new_score) / temperature):
                adj[u] ^= 1 << v
                adj[v] ^= 1 << u
                degrees[u] += change
                degrees[v] += change
                score = new_score
            else:
                for w in (u, v):
                    count[degrees[w]] += 1
                    count[degrees[w] + change] -= 1
    print("exhausted attempts", k, restarts, "best", best, flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("size", type=int)
    parser.add_argument("--seed", type=int, default=253)
    parser.add_argument("--restarts", type=int, default=180)
    parser.add_argument("--steps", type=int, default=20000)
    args = parser.parse_args()
    run(args.size, args.restarts, args.steps, args.seed)
