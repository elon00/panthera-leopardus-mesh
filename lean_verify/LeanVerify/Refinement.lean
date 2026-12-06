import LeanVerify.Correctness
namespace LeanVerify
def panthera_leopardus_meshInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (panthera_leopardus_meshMint panthera_leopardus_meshInit 2 (2 * panthera_leopardus_meshUnitCostWei)).isSome = true := by decide
example : panthera_leopardus_meshMint { panthera_leopardus_meshInit with locked := 2 } 1 panthera_leopardus_meshUnitCostWei = none := by decide
example : panthera_leopardus_meshAcceptOwner panthera_leopardus_meshInit 0 = none := by decide
end LeanVerify
