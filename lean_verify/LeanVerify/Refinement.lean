import LeanVerify.Correctness
namespace LeanVerify
def hadronInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hadronMint hadronInit 2 (2 * hadronUnitCostWei)).isSome = true := by decide
example : hadronMint { hadronInit with locked := 2 } 1 hadronUnitCostWei = none := by decide
example : hadronAcceptOwner hadronInit 0 = none := by decide
end LeanVerify
