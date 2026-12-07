import LeanVerify.Security
namespace LeanVerify
theorem barracuda_razor_router_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : barracuda_razor_routerMint st amt val = some st') :
    st'.totalSupply <= barracuda_razor_routerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold barracuda_razor_routerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem barracuda_razor_router_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : barracuda_razor_routerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold barracuda_razor_routerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
