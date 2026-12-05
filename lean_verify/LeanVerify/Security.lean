import LeanVerify.Invariants
namespace LeanVerify
theorem tachyo_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tachyoMint st amt val = none := by
  simp [tachyoMint, hLock]

theorem tachyo_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tachyoUnitCostWei) : tachyoMint st amt val = none := by
  unfold tachyoMint
  simp [Nat.not_le_of_lt hUnder]

theorem tachyo_zero_owner_rejected (st : ContractState) :
    tachyoAcceptOwner st 0 = none := by
  simp [tachyoAcceptOwner]
end LeanVerify
