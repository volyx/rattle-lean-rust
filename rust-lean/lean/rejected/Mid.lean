import VerifiedMath
open Aeneas Aeneas.Std Result
namespace verified_math

-- Даже при low ≤ high сумма может выйти за пределы U32.
-- Если low = high = 2^31, сложение даёт 2^32, а максимум равен 2^32 − 1.
-- Ошибка возникает до деления. В формуле с .val такой границы нет.
theorem bad (low high : U32) (ordered : low.val ≤ high.val) :
    mid_broken low high ⦃ m => m.val = (low.val + high.val) / 2 ⦄ := by
  unfold mid_broken
  step as ⟨s, hs⟩
  all_goals try (step as ⟨m, hm⟩; scalar_tac)
