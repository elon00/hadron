import LeanVerify.Security
namespace LeanVerify
theorem hadron_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hadronMint st amt val = some st') :
    st'.totalSupply <= hadronMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hadronMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hadron_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hadronMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hadronMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
