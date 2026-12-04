import LeanVerify.Security
namespace LeanVerify
theorem solder_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : solderMint st amt val = some st') :
    st'.totalSupply <= solderMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold solderMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem solder_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : solderMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold solderMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
