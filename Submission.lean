/- Copyright (c) 2026 Max Petersen (@mvp593). Apache-2.0; see LICENSE and NOTICE.
Repacked for the Big O Speedrun verifier (Submission layout): the race target against the trusted statement. -/
import Submission.Math115.IdealImprovement
import Submission.ContingencyTablesStatement

theorem Race.bound : BigOSpeedrun.ContingencyTables.Bound 17 ((20400 : ℚ) / 1) := by
  intro I J _ _ _ _ r c htotal H
  have h := Math115.IdealImprovement.feasibleChain_poincare_d17_improved r c htotal H
  have hE := (Math115.IdealOracleScales.feasibleChain r c htotal).energy_nonneg H
  have hd1 : 1 ≤ OAI.ContingencyTables.CompletionCounts.dimensionAllowance (I := I) (J := J) := by
    unfold OAI.ContingencyTables.CompletionCounts.dimensionAllowance; omega
  have hd : (1 : ℝ) ≤ (OAI.ContingencyTables.CompletionCounts.dimensionAllowance (I := I) (J := J) : ℝ) := by
    exact_mod_cast hd1
  have hp : (OAI.ContingencyTables.CompletionCounts.dimensionAllowance (I := I) (J := J) : ℝ) ^ 17 ≤
      (OAI.ContingencyTables.CompletionCounts.dimensionAllowance (I := I) (J := J) : ℝ) ^ (17 + 1) :=
    pow_le_pow_right₀ hd (by norm_num)
  have key : (20400 : ℝ) * (OAI.ContingencyTables.CompletionCounts.dimensionAllowance (I := I) (J := J) : ℝ) ^ 17 ≤
      ((((20400 : ℚ) / 1 : ℚ)) : ℝ) * (OAI.ContingencyTables.CompletionCounts.dimensionAllowance (I := I) (J := J) : ℝ) ^ (17 + 1) := by
    have e : ((((20400 : ℚ) / 1 : ℚ)) : ℝ) = 20400 := by norm_num
    rw [e]; nlinarith
  exact h.trans (mul_le_mul_of_nonneg_right key hE)
