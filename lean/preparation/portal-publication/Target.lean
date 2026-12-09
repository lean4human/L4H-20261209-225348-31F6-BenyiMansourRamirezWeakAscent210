import Mathlib.Data.Set.Card
import Mathlib.Data.List.GetD

/-- Number of adjacent weak ascents in a list. -/
def BenyiMansourRamirez210.wasc (e : List ℕ) : ℕ :=
  ((e.zip e.tail).filter fun q => q.1 ≤ q.2).length

/-- The weak ascent condition, written with zero-based positions. -/
def BenyiMansourRamirez210.IsWeakAscent (e : List ℕ) : Prop :=
  ∀ i < e.length, e.getD i 0 ≤
    if i = 0 then 0 else 1 + BenyiMansourRamirez210.wasc (e.take i)

/-- A classical occurrence of the pattern 210. -/
def BenyiMansourRamirez210.Contains210 (e : List ℕ) : Prop :=
  ∃ i j k, i < j ∧ j < k ∧ k < e.length ∧
    e.getD k 0 < e.getD j 0 ∧ e.getD j 0 < e.getD i 0

/-- A vincular occurrence of 2-41-3, with the entries at j and j+1 adjacent. -/
def BenyiMansourRamirez210.ContainsV2413 (p : List ℕ) : Prop :=
  ∃ i j k, i < j ∧ j + 1 < k ∧ k < p.length ∧
    p.getD (j + 1) 0 < p.getD i 0 ∧ p.getD i 0 < p.getD k 0 ∧ p.getD k 0 < p.getD j 0

/-- Length-n weak ascent sequences avoiding the pattern 210. -/
def BenyiMansourRamirez210.weakAvoiders (n : ℕ) : Set (List ℕ) :=
  {e | e.length = n ∧ BenyiMansourRamirez210.IsWeakAscent e ∧
    ¬ BenyiMansourRamirez210.Contains210 e}

/-- Permutations of 1 through n avoiding the vincular pattern 2-41-3. -/
def BenyiMansourRamirez210.permAvoiders (n : ℕ) : Set (List ℕ) :=
  {p | p.Perm (List.range' 1 n) ∧ ¬ BenyiMansourRamirez210.ContainsV2413 p}

/-- Bényi–Mansour–Ramírez, arXiv:2309.06518v4, Conjecture 3.1. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, (BenyiMansourRamirez210.weakAvoiders n).ncard =
    (BenyiMansourRamirez210.permAvoiders n).ncard
