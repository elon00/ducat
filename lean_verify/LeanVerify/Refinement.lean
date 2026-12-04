import LeanVerify.Correctness
namespace LeanVerify
def ducatInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ducatMint ducatInit 2 (2 * ducatUnitCostWei)).isSome = true := by decide
example : ducatMint { ducatInit with locked := 2 } 1 ducatUnitCostWei = none := by decide
example : ducatAcceptOwner ducatInit 0 = none := by decide
end LeanVerify
