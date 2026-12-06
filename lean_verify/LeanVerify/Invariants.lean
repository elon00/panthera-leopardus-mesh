import LeanVerify.Transitions
namespace LeanVerify
def panthera_leopardus_meshSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= panthera_leopardus_meshMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
