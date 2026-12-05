import LeanVerify.Correctness
namespace LeanVerify
def globalsecure_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (globalsecure_lensMint globalsecure_lensInit 2 (2 * globalsecure_lensUnitCostWei)).isSome = true := by decide
example : globalsecure_lensMint { globalsecure_lensInit with locked := 2 } 1 globalsecure_lensUnitCostWei = none := by decide
example : globalsecure_lensAcceptOwner globalsecure_lensInit 0 = none := by decide
end LeanVerify
