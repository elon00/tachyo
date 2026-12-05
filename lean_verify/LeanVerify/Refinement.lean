import LeanVerify.Correctness
namespace LeanVerify
def tachyoInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tachyoMint tachyoInit 2 (2 * tachyoUnitCostWei)).isSome = true := by decide
example : tachyoMint { tachyoInit with locked := 2 } 1 tachyoUnitCostWei = none := by decide
example : tachyoAcceptOwner tachyoInit 0 = none := by decide
end LeanVerify
