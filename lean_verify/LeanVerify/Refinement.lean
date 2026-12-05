import LeanVerify.Correctness
namespace LeanVerify
def stampxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stampxMint stampxInit 2 (2 * stampxUnitCostWei)).isSome = true := by decide
example : stampxMint { stampxInit with locked := 2 } 1 stampxUnitCostWei = none := by decide
example : stampxAcceptOwner stampxInit 0 = none := by decide
end LeanVerify
