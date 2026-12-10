-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Parity.ThetaSelfCompositionModFour

open PowerSeries
open D5.S1.Recurrence.Parity.ThetaSelfCompositionModFour

theorem wishpool_solution : wishpool_target_prop := by
  have htheta : hannaA378581Theta = thetaSeries := by
    classical
    ext n
    by_cases hzero : n = 0 <;> by_cases hsquare : IsSquare n <;>
      simp [hannaA378581Theta, coeff_mk, coeff_thetaSeries, hzero, hsquare]
  unfold wishpool_target_prop
  refine ⟨?_, ?_⟩
  · refine ⟨generatingSeries, ?_⟩
    unfold hannaA378581IsGF
    rw [htheta]
    exact generating_equation
  · intro A hA n hn
    unfold hannaA378581IsGF at hA
    rw [htheta] at hA
    rw [generating_unique A hA.1 hA.2]
    simpa only [generatingSeries, coeff_mk] using hanna_conjecture n hn
