-- Grounded in tachyo (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tachyoUnitCostWei : Nat := 1
def tachyoMaxCap : Nat := 10000
def tachyoDecimals : Nat := 9
inductive TachyoErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
