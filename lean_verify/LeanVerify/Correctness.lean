import LeanVerify.Security
namespace LeanVerify
theorem valpax_lupine_consensus_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : valpax_lupine_consensusMint st amt val = some st') :
    st'.totalSupply <= valpax_lupine_consensusMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold valpax_lupine_consensusMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem valpax_lupine_consensus_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : valpax_lupine_consensusMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold valpax_lupine_consensusMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
