import LeanVerify.Security
namespace LeanVerify
theorem dilith_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : dilithMint st amt val = some st') :
    st'.totalSupply <= dilithMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold dilithMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem dilith_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : dilithMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold dilithMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
