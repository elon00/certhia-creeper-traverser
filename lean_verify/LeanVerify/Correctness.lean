import LeanVerify.Security
namespace LeanVerify
theorem certhia_creeper_traverser_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : certhia_creeper_traverserMint st amt val = some st') :
    st'.totalSupply <= certhia_creeper_traverserMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold certhia_creeper_traverserMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem certhia_creeper_traverser_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : certhia_creeper_traverserMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold certhia_creeper_traverserMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
