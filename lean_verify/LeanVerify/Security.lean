import LeanVerify.Invariants
namespace LeanVerify
theorem panthera_leopardus_mesh_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : panthera_leopardus_meshMint st amt val = none := by
  simp [panthera_leopardus_meshMint, hLock]

theorem panthera_leopardus_mesh_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * panthera_leopardus_meshUnitCostWei) : panthera_leopardus_meshMint st amt val = none := by
  unfold panthera_leopardus_meshMint
  simp [Nat.not_le_of_lt hUnder]

theorem panthera_leopardus_mesh_zero_owner_rejected (st : ContractState) :
    panthera_leopardus_meshAcceptOwner st 0 = none := by
  simp [panthera_leopardus_meshAcceptOwner]
end LeanVerify
