import LeanVerify.Correctness
namespace LeanVerify
def lightInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lightMint lightInit 2 (2 * lightUnitCostWei)).isSome = true := by decide
example : lightMint { lightInit with locked := 2 } 1 lightUnitCostWei = none := by decide
example : lightAcceptOwner lightInit 0 = none := by decide
end LeanVerify
