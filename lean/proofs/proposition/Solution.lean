-- trureturing-ref: 060fac089551160835dd585d40de3b7a4de1c0c2
import Target
import D5.S3.Arith.Lattices.CubeTilingWindows

-- The single-window part of Question 10.1 in arXiv:2611.12239v1.
theorem wishpool_solution : wishpool_target_prop := by
  intro d Q hQ
  change (∀ B ∈ Q, CubeTilingWindows.IsFacePartition B) at hQ
  change
    (∃ (T : Set (CubeTilingWindows.Point d)) (z : CubeTilingWindows.Point d),
      CubeTilingWindows.IsTiling T ∧ CubeTilingWindows.windowPartition T z = Q) ↔
      CubeTilingWindows.HasCompatibleLabeling Q
  exact (CubeTilingWindows.compatibleLabeling_iff_realizable Q hQ).symm
