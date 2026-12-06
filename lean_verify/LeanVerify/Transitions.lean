import LeanVerify.State
namespace LeanVerify
def panthera_leopardus_meshMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * panthera_leopardus_meshUnitCostWei then none
  else if st.totalSupply + amount > panthera_leopardus_meshMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def panthera_leopardus_meshAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
