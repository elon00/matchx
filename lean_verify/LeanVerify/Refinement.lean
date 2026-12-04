import LeanVerify.Correctness
namespace LeanVerify
def matchxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (matchxMint matchxInit 2 (2 * matchxUnitCostWei)).isSome = true := by decide
example : matchxMint { matchxInit with locked := 2 } 1 matchxUnitCostWei = none := by decide
example : matchxAcceptOwner matchxInit 0 = none := by decide
end LeanVerify
