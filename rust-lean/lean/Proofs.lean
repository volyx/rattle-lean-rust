import VerifiedMath
open Aeneas Aeneas.Std Result
namespace verified_math

-- VerifiedMath содержит функции, которые Aeneas получил из Rust.
-- Запись f … ⦃ r => P ⦄ означает, что вызов успешно завершится
-- и для возвращённого значения r будет выполнено условие P.
-- Поле .val даёт натуральное число. Поэтому в самом утверждении
-- сумма двух балансов может превышать U64.max без переполнения.

/-- Если у Алисы хватает денег и новый баланс Боба помещается в U64,
перевод завершается без ошибки и сохраняет общую сумму. -/
theorem transfer_keeps_total (alice bob amount : U64)
    (enough : amount.val ≤ alice.val) (fits : bob.val + amount.val ≤ U64.max) :
    transfer alice bob amount ⦃ r => r.1.val + r.2.val = alice.val + bob.val ⦄ := by
  -- Раскрываем тело transfer, чтобы увидеть вычитание и сложение.
  unfold transfer
  -- Из enough следует, что списание допустимо. a — остаток Алисы,
  -- ha связывает его с исходным балансом и суммой перевода.
  step as ⟨a, ha⟩
  -- Условие fits гарантирует, что при зачислении не будет переполнения.
  step as ⟨b, hb⟩
  -- По ha и hb остаётся доказать (alice − amount) + (bob + amount) = alice + bob.
  scalar_tac

/-- Слабый контракт выполняется, даже если деньги остались на прежних счетах. -/
theorem lazy_keeps_total (alice bob amount : U64)
    (enough : amount.val ≤ alice.val) (fits : bob.val + amount.val ≤ U64.max) :
    transfer_lazy alice bob amount ⦃ r => r.1.val + r.2.val = alice.val + bob.val ⦄ := by
  unfold transfer_lazy
  -- Возвращается исходная пара, так что обе стороны равенства совпадают.
  -- Предупреждения о неиспользованных enough и fits здесь ожидаемы.
  simp

/-- Теперь проверяем каждый счёт отдельно. Из r.1 узнаём остаток Алисы,
из r.2 — новый баланс Боба. Оба равенства должны выполняться одновременно. -/
theorem transfer_spec (alice bob amount : U64)
    (enough : amount.val ≤ alice.val) (fits : bob.val + amount.val ≤ U64.max) :
    transfer alice bob amount
      ⦃ r => r.1.val = alice.val - amount.val ∧ r.2.val = bob.val + amount.val ⦄ := by
  unfold transfer
  step as ⟨a, ha⟩
  step as ⟨b, hb⟩
  -- constructor разбивает цель с ∧ на две. Оператор <;> запускает
  -- scalar_tac для каждой из них.
  constructor <;> scalar_tac

/-- Вычисляем середину без переполнения U32. В формуле с .val
сложение и деление выполняются над натуральными числами. -/
theorem mid_safe_spec (low high : U32) (ordered : low.val ≤ high.val) :
    mid_safe low high ⦃ m => m.val = (low.val + high.val) / 2 ⦄ := by
  unfold mid_safe
  -- Из ordered знаем, что high ≥ low, поэтому разность d существует в U32.
  step as ⟨d, hd⟩
  -- Делим длину отрезка пополам с округлением вниз.
  step as ⟨h, hh⟩
  -- Поскольку h ≤ d, сумма low + h не превышает high и помещается в U32.
  step as ⟨m, hm⟩
  scalar_tac

end verified_math
