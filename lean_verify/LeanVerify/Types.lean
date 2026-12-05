-- Grounded in globalsecure-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def globalsecure_lensUnitCostWei : Nat := 100000
def globalsecure_lensMaxCap : Nat := 10000
def globalsecure_lensDecimals : Nat := 18
inductive GlobalsecureLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
