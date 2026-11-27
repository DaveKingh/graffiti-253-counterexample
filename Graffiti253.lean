module

public import Mathlib.Combinatorics.SimpleGraph.Girth

@[expose] public section

namespace Graffiti253

abbrev Vertex := Fin 20

/-- Open neighborhoods, in the order of the vertex labels 0 through 19. -/
def neighbors : Vector (List Vertex) 20 := #v[
  [1, 5, 7, 8, 9],
  [0, 2, 6, 10, 11],
  [1, 3, 12, 13, 14],
  [2, 4, 5, 15, 16],
  [3, 6, 17, 18, 19],
  [0, 3],
  [1, 4],
  [0],
  [0, 12, 16, 18],
  [0, 14, 15, 19],
  [1, 16, 19],
  [1, 18],
  [2, 8, 19],
  [2],
  [2, 9, 18],
  [3, 9],
  [3, 8, 10],
  [4],
  [4, 8, 11, 14],
  [4, 9, 10, 12]
]

def adjacent (u v : Vertex) : Bool := (neighbors.get u).contains v

theorem adjacent_symm : ∀ u v : Vertex, adjacent u v = true → adjacent v u = true := by
  decide

theorem adjacent_irrefl : ∀ v : Vertex, adjacent v v ≠ true := by decide

def graph : SimpleGraph Vertex where
  Adj u v := adjacent u v = true
  symm := ⟨adjacent_symm⟩
  loopless := ⟨adjacent_irrefl⟩

instance : DecidableRel graph.Adj :=
  fun u v => inferInstanceAs (Decidable (adjacent u v = true))

def openNeighbors {V : Type} [Fintype V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (u : V) : Finset V :=
  Finset.univ.filter (G.Adj u)

theorem openNeighbors_eq_neighborFinset {V : Type} [Fintype V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (u : V) : openNeighbors G u = G.neighborFinset u :=
  (SimpleGraph.neighborFinset_eq_filter (G := G) (v := u)).symm

def degreeFrequency {V : Type} [Fintype V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (d : Nat) : Nat :=
  (Finset.univ.filter fun v => (openNeighbors G v).card = d).card

def LeastDegreeMode {V : Type} [Fintype V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (m : Nat) : Prop :=
  (∀ d, degreeFrequency G d ≤ degreeFrequency G m) ∧
    (∀ d, degreeFrequency G d = degreeFrequency G m → m ≤ d)

def TotalDominates {V : Type} (G : SimpleGraph V) (S : Finset V) : Prop :=
  ∀ u, ∃ v ∈ S, G.Adj u v

def dominatingSet : Finset Vertex := {0, 1, 2, 3, 4}

theorem dominatingSet_card : dominatingSet.card = 5 := by decide

theorem dominatingSet_dominates : TotalDominates graph dominatingSet := by
  unfold TotalDominates
  decide

theorem degreeHistogram :
    (List.range 6).map (degreeFrequency graph) = [0, 3, 4, 4, 4, 5] := by decide

theorem degree_at_most_five : ∀ v : Vertex, (openNeighbors graph v).card ≤ 5 := by
  decide

theorem uniqueDegreeMode (d : Nat) (hne : d ≠ 5) :
    degreeFrequency graph d < degreeFrequency graph 5 := by
  by_cases h : d < 6
  · have hsmall : ∀ x : Fin 6, x.val ≠ 5 →
        degreeFrequency graph x.val < degreeFrequency graph 5 := by decide
    exact hsmall ⟨d, h⟩ hne
  · have hlarge (v : Vertex) : (openNeighbors graph v).card ≠ d := by
      have hv := degree_at_most_five v
      omega
    have hzero : degreeFrequency graph d = 0 := by
      simp [degreeFrequency, hlarge]
    rw [hzero]
    decide

theorem leastDegreeMode_five : LeastDegreeMode graph 5 := by
  constructor
  · intro d
    by_cases h : d = 5
    · simp [h]
    · exact (uniqueDegreeMode d h).le
  · intro d hd
    by_cases h : d = 5
    · simp [h]
    · exact False.elim ((ne_of_lt (uniqueDegreeMode d h)) hd)

private def packedVertex (i : Fin 5) : Vertex := (#v[7, 13, 17, 0, 4] : Vector Vertex 5).get i

private theorem packed_neighborhoods_disjoint :
    ∀ i j : Fin 5, i ≠ j → ∀ v : Vertex,
      graph.Adj (packedVertex i) v → ¬ graph.Adj (packedVertex j) v := by decide

theorem totalDominatingSet_card_at_least_five (S : Finset Vertex)
    (hS : TotalDominates graph S) : 5 ≤ S.card := by
  classical
  let pick (i : Fin 5) := Classical.choose (hS (packedVertex i))
  have pick_mem (i : Fin 5) : pick i ∈ S := (Classical.choose_spec (hS (packedVertex i))).1
  have pick_adj (i : Fin 5) : graph.Adj (packedVertex i) (pick i) :=
    (Classical.choose_spec (hS (packedVertex i))).2
  let f (i : Fin 5) : S := ⟨pick i, pick_mem i⟩
  have hf : Function.Injective f := by
    intro i j h
    by_contra hne
    have hp : pick i = pick j := congrArg Subtype.val h
    exact packed_neighborhoods_disjoint i j hne (pick i) (pick_adj i)
      (hp.symm ▸ pick_adj j)
  simpa using Fintype.card_le_of_injective f hf

theorem exactTotalDominationFive :
    (∃ S, TotalDominates graph S ∧ S.card = 5) ∧
    (∀ S, TotalDominates graph S → 5 ≤ S.card) :=
  ⟨⟨dominatingSet, dominatingSet_dominates, dominatingSet_card⟩,
    totalDominatingSet_card_at_least_five⟩

private def commonNeighbors (u v : Vertex) : Finset Vertex :=
  (openNeighbors graph u) ∩ (openNeighbors graph v)

private theorem adjacentCommonNeighbors_empty :
    ∀ u v : Vertex, graph.Adj u v → commonNeighbors u v = ∅ := by decide

private theorem distinctCommonNeighbors_le_one :
    ∀ u v : Vertex, u ≠ v → (commonNeighbors u v).card ≤ 1 := by decide

theorem noTriangle (u v w : Vertex) (huv : graph.Adj u v) (hvw : graph.Adj v w)
    (hwu : graph.Adj w u) : False := by
  have hmem : w ∈ commonNeighbors u v := by
    simp [commonNeighbors, openNeighbors, hwu.symm, hvw]
  rw [adjacentCommonNeighbors_empty u v huv] at hmem
  exact Finset.notMem_empty w hmem

theorem noFourCycle (u v w x : Vertex) (huw : u ≠ w) (hvx : v ≠ x)
    (huv : graph.Adj u v) (hvw : graph.Adj v w) (hwx : graph.Adj w x)
    (hxu : graph.Adj x u) : False := by
  have hv : v ∈ commonNeighbors u w := by
    simp [commonNeighbors, openNeighbors, huv, hvw.symm]
  have hx : x ∈ commonNeighbors u w := by
    simp [commonNeighbors, openNeighbors, hxu.symm, hwx]
  have hl := distinctCommonNeighbors_le_one u w huw
  exact hvx ((Finset.card_le_one.mp hl) v hv x hx)

/-- A lower-labelled neighbor gives a walk from the root. -/
def parent (v : Vertex) : Vertex :=
  (#v[0, 0, 1, 2, 3, 0, 1, 0, 0, 0, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4] :
    Vector Vertex 20).get v

private theorem parent_lt : ∀ v : Vertex, v ≠ 0 → (parent v).val < v.val := by decide

private theorem parent_adj : ∀ v : Vertex, v ≠ 0 → graph.Adj (parent v) v := by decide

private theorem root_reaches (v : Vertex) : graph.Reachable 0 v := by
  by_cases h : v = 0
  · subst v
    exact ⟨.nil⟩
  · exact (root_reaches (parent v)).trans (parent_adj v h).reachable
termination_by v.val
decreasing_by exact parent_lt v h

theorem graph_connected : graph.Connected :=
  (SimpleGraph.connected_iff_exists_forall_reachable graph).mpr ⟨0, root_reaches⟩

private def fiveWalk : graph.Walk 0 0 :=
  .cons (v := 1) (by decide) <|
  .cons (v := 2) (by decide) <|
  .cons (v := 3) (by decide) <|
  .cons (v := 5) (by decide) <|
  .cons (by decide) .nil

private theorem fiveWalk_isCycle : fiveWalk.IsCycle := by
  rw [SimpleGraph.Walk.isCycle_iff_isPath_tail_and_le_length]
  constructor
  · rw [SimpleGraph.Walk.isPath_def]
    decide
  · decide

theorem egirth_eq_five : graph.egirth = 5 := by
  apply le_antisymm
  · exact fiveWalk_isCycle.egirth_le_length
  · rw [SimpleGraph.le_egirth]
    intro a w hw
    have length_ge_three := hw.three_le_length
    by_contra! hsmall
    have hshort : w.length < 5 := by exact_mod_cast hsmall
    have length_cases : w.length = 3 ∨ w.length = 4 := by omega
    rcases length_cases with h3 | h4
    · have hclose : w.getVert 3 = w.getVert 0 := by
        rw [← h3, w.getVert_length, w.getVert_zero]
      exact noTriangle _ _ _ (w.adj_getVert_succ (i := 0) (by omega))
        (w.adj_getVert_succ (i := 1) (by omega))
        (hclose ▸ w.adj_getVert_succ (i := 2) (by omega))
    · have hclose : w.getVert 4 = w.getVert 0 := by
        rw [← h4, w.getVert_length, w.getVert_zero]
      have h02 : w.getVert 0 ≠ w.getVert 2 := by
        intro heq
        have hn := hw.getVert_injOn' (show 0 ≤ w.length - 1 by omega)
          (show 2 ≤ w.length - 1 by omega) heq
        omega
      have h13 : w.getVert 1 ≠ w.getVert 3 := by
        intro heq
        have hn := hw.getVert_injOn' (show 1 ≤ w.length - 1 by omega)
          (show 3 ≤ w.length - 1 by omega) heq
        omega
      exact noFourCycle _ _ _ _ h02 h13 (w.adj_getVert_succ (i := 0) (by omega))
        (w.adj_getVert_succ (i := 1) (by omega)) (w.adj_getVert_succ (i := 2) (by omega))
        (hclose ▸ w.adj_getVert_succ (i := 3) (by omega))

theorem girth_eq_five : graph.girth = 5 := by
  rw [SimpleGraph.girth, egirth_eq_five]
  rfl

/-- Conjecture 253, stated in terms of every total dominating set. -/
def Conjecture253 : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj],
    G.Connected → 5 ≤ G.egirth → ∀ m, LeastDegreeMode G m →
    ∀ S, TotalDominates G S → 1 + m ≤ S.card

theorem counterexample253 : ¬ Conjecture253 := by
  intro h
  have bound := h Vertex graph graph_connected (by rw [egirth_eq_five]) 5
    leastDegreeMode_five dominatingSet dominatingSet_dominates
  rw [dominatingSet_card] at bound
  omega

#check counterexample253
#print axioms counterexample253
#print axioms exactTotalDominationFive
#print axioms girth_eq_five


end Graffiti253
