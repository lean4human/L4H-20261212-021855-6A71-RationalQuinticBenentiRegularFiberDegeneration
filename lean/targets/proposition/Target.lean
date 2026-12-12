import Mathlib

def wishpool_target_prop : Prop :=
  ∀ roots : Fin 5 → ℝ,
    Function.Injective roots →
    (0 : ℝ) < Finset.prod Finset.univ (fun i : Fin 5 => -(roots i)) →
    let momentum : ℂ × ℂ → ℝ × ℝ := fun phase =>
      let eigenvalue := phase.1
      let numerator : ℂ :=
        Finset.prod Finset.univ (fun i : Fin 5 => eigenvalue - (roots i : ℂ))
      let separationValue := phase.2 ^ 2 / 2 + numerator / eigenvalue
      let h := separationValue.im / eigenvalue.im
      (h, eigenvalue.re * h - separationValue.re)
    ∀ criticalPoint : ℂ × ℂ,
      ∀ upper : 0 < criticalPoint.1.im,
      (¬ Function.Surjective (fderiv ℝ momentum criticalPoint)) →
      ∃ (B : Set (ℝ × ℝ)) (radius : ℝ),
        IsOpen B ∧ 0 < radius ∧
        ∃ criticalValueMem : momentum criticalPoint ∈ B,
          let base := {value : ℝ × ℝ // value ∈ B}
          let disk := {parameter : ℂ // ‖parameter‖ < radius}
          let phaseOverBase :=
            {phase : ℂ × ℂ // 0 < phase.1.im ∧ momentum phase ∈ B}
          let productModel := {point : ℂ × ℂ // ‖point.1 * point.2‖ < radius}
          ∃ (baseEquiv : Homeomorph base disk)
            (phaseEquiv : Homeomorph phaseOverBase productModel),
            (baseEquiv ⟨momentum criticalPoint, criticalValueMem⟩).val = 0 ∧
            (phaseEquiv ⟨criticalPoint, ⟨upper, criticalValueMem⟩⟩).val = (0, 0) ∧
            ∀ phase : phaseOverBase,
              (phaseEquiv phase).val.1 * (phaseEquiv phase).val.2 =
                (baseEquiv ⟨momentum phase.val, phase.property.2⟩).val ∧
              (momentum phase.val ≠ momentum criticalPoint →
                Function.Surjective (fderiv ℝ momentum phase.val))
