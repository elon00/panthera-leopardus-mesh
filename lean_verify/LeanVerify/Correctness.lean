import LeanVerify.Security
namespace LeanVerify
theorem panthera_leopardus_mesh_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : panthera_leopardus_meshMint st amt val = some st') :
    st'.totalSupply <= panthera_leopardus_meshMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold panthera_leopardus_meshMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem panthera_leopardus_mesh_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : panthera_leopardus_meshMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold panthera_leopardus_meshMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
