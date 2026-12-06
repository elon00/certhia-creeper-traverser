import LeanVerify.Correctness
namespace LeanVerify
def certhia_creeper_traverserInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (certhia_creeper_traverserMint certhia_creeper_traverserInit 2 (2 * certhia_creeper_traverserUnitCostWei)).isSome = true := by decide
example : certhia_creeper_traverserMint { certhia_creeper_traverserInit with locked := 2 } 1 certhia_creeper_traverserUnitCostWei = none := by decide
example : certhia_creeper_traverserAcceptOwner certhia_creeper_traverserInit 0 = none := by decide
end LeanVerify
