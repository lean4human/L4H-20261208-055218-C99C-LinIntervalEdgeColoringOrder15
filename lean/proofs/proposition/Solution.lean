-- trureturing-ref: 6a75e45ffa17e072af804ba14016546336421869
import Target
import D5.S3.Combinatorics.Graph.EdgeColouring.IntervalOrder15.Optimum15

/--
Positive spans in the paper's model correspond to the frozen carrier.
Global coverage forces an edge at color 1. A vacuous half-open
spectrum permits isolates, and the edge set imposes no connectivity.
-/
private theorem linOrder15_attainable_iff (w : ℕ) :
    LinOrder15.Attainable w ↔
      0 < w ∧ Nonempty (IntervalColoring.Coloring 15 w) := by
  constructor
  · rintro ⟨hw, edges, color, first, stop, ordered, palette, proper, covers, spectrum⟩
    exact ⟨hw, ⟨{
      edges := edges
      color := color
      ordered := ordered
      palette := palette
      proper := proper
      covers := covers
      first := first
      stop := stop
      spectrum := spectrum }⟩⟩
  · rintro ⟨hw, ⟨G⟩⟩
    exact ⟨hw, G.edges, G.color, G.first, G.stop, G.ordered, G.palette,
      G.proper, G.covers, G.spectrum⟩

/--
The repository theorem attains 23 and bounds every natural span by 23.
The positive-span restriction preserves the greatest element.
-/
theorem wishpool_solution : wishpool_target_prop := by
  change IsGreatest {w : ℕ | LinOrder15.Attainable w} 23
  have h := IntervalOrder15.exactOptimum15
  refine ⟨(linOrder15_attainable_iff 23).2 ⟨by decide, h.1⟩, ?_⟩
  intro w hw
  exact h.2 ((linOrder15_attainable_iff w).1 hw).2
