import Mathlib

abbrev CubeWindow.Point (d : ℕ) := Fin d → ℤ
abbrev CubeWindow.Bits (d : ℕ) := Fin d → Fin 2
abbrev CubeWindow.FaceWord (d : ℕ) := {y : CubeWindow.Point d // ∀ i, -1 ≤ y i ∧ y i ≤ 1}
abbrev CubeWindow.FaceBlock (d : ℕ) := Set (Set (CubeWindow.Point d))

def CubeWindow.vertex {d : ℕ} (b : CubeWindow.Bits d) : CubeWindow.Point d :=
  fun i => (b i).val

def CubeWindow.IsTiling {d : ℕ} (T : Set (CubeWindow.Point d)) : Prop :=
  ∀ x : CubeWindow.Point d, ∃! b : CubeWindow.Bits d, x - CubeWindow.vertex b ∈ T

def CubeWindow.face {d : ℕ} (y : CubeWindow.FaceWord d) : Set (CubeWindow.Point d) :=
  {u | ∀ i, (0 ≤ u i ∧ u i ≤ 1) ∧ (0 ≤ u i + y.val i ∧ u i + y.val i ≤ 1)}

def CubeWindow.IsFacePartition {d : ℕ} (B : CubeWindow.FaceBlock d) : Prop :=
  B ⊆ Set.range CubeWindow.face ∧
    ∀ u : CubeWindow.Bits d, ∃! F : Set (CubeWindow.Point d), F ∈ B ∧ CubeWindow.vertex u ∈ F

def CubeWindow.windowBlock {d : ℕ} (T : Set (CubeWindow.Point d)) (z : CubeWindow.Point d)
    (b : CubeWindow.Bits d) : CubeWindow.FaceBlock d :=
  CubeWindow.face '' {y : CubeWindow.FaceWord d | z + CubeWindow.vertex b - y.val ∈ T}

def CubeWindow.windowPartition {d : ℕ} (T : Set (CubeWindow.Point d))
    (z : CubeWindow.Point d) : Set (CubeWindow.FaceBlock d) :=
  Set.range (CubeWindow.windowBlock T z)

def CubeWindow.Compatible {d : ℕ} (P : CubeWindow.Bits d → CubeWindow.FaceBlock d) : Prop :=
  ∀ b c : CubeWindow.Bits d, ∀ y w : CubeWindow.FaceWord d,
    CubeWindow.vertex b - y.val = CubeWindow.vertex c - w.val →
      (CubeWindow.face y ∈ P b ↔ CubeWindow.face w ∈ P c)

def CubeWindow.HasCompatibleLabeling {d : ℕ} (Q : Set (CubeWindow.FaceBlock d)) : Prop :=
  ∃ P : CubeWindow.Bits d → CubeWindow.FaceBlock d,
    Function.Injective P ∧ Set.range P = Q ∧ CubeWindow.Compatible P

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (Q : Set (CubeWindow.FaceBlock d)),
    (∀ B ∈ Q, CubeWindow.IsFacePartition B) →
      ((∃ (T : Set (CubeWindow.Point d)) (z : CubeWindow.Point d),
        CubeWindow.IsTiling T ∧ CubeWindow.windowPartition T z = Q) ↔
        CubeWindow.HasCompatibleLabeling Q)
