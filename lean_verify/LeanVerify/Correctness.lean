import LeanVerify.Security
namespace LeanVerify
theorem memristor_crossbar_vmm_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : memristor_crossbar_vmmMint st amt val = some st') :
    st'.totalSupply <= memristor_crossbar_vmmMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold memristor_crossbar_vmmMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem memristor_crossbar_vmm_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : memristor_crossbar_vmmMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold memristor_crossbar_vmmMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
