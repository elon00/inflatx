import LeanVerify.Correctness
namespace LeanVerify
def inflatxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (inflatxMint inflatxInit 2 (2 * inflatxUnitCostWei)).isSome = true := by decide
example : inflatxMint { inflatxInit with locked := 2 } 1 inflatxUnitCostWei = none := by decide
example : inflatxAcceptOwner inflatxInit 0 = none := by decide
end LeanVerify
