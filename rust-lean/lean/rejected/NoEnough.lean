import VerifiedMath
open Aeneas Aeneas.Std Result
namespace verified_math

-- Намеренно убрали условие amount.val ≤ alice.val. Условие fits защищает
-- только зачисление Бобу. При alice = 0, bob = 0 и amount = 1 оно выполнено,
-- но уже на первом шаге нельзя доказать безопасность вычитания.
theorem bad (alice bob amount : U64) (fits : bob.val + amount.val ≤ U64.max) :
    transfer alice bob amount ⦃ r => r.1.val + r.2.val = alice.val + bob.val ⦄ := by
  unfold transfer
  step as ⟨a, ha⟩
  all_goals try (step as ⟨b, hb⟩; scalar_tac)
