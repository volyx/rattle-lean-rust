import VerifiedMath
open Aeneas Aeneas.Std Result
namespace verified_math

-- Проверяем сильный контракт на функции, которая возвращает исходную пару.
-- При alice = 1, bob = 0 и amount = 1 оба предусловия выполнены.
-- Контракт требует (0, 1), а функция возвращает (1, 0). Поэтому после simp
-- и разделения цели Lean не сможет доказать оба равенства.
theorem bad (alice bob amount : U64)
    (enough : amount.val ≤ alice.val) (fits : bob.val + amount.val ≤ U64.max) :
    transfer_lazy alice bob amount
      ⦃ r => r.1.val = alice.val - amount.val ∧ r.2.val = bob.val + amount.val ⦄ := by
  unfold transfer_lazy
  simp
  constructor <;> scalar_tac
