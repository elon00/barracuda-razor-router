import LeanVerify.Invariants
namespace LeanVerify
theorem barracuda_razor_router_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : barracuda_razor_routerMint st amt val = none := by
  simp [barracuda_razor_routerMint, hLock]

theorem barracuda_razor_router_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * barracuda_razor_routerUnitCostWei) : barracuda_razor_routerMint st amt val = none := by
  unfold barracuda_razor_routerMint
  simp [Nat.not_le_of_lt hUnder]

theorem barracuda_razor_router_zero_owner_rejected (st : ContractState) :
    barracuda_razor_routerAcceptOwner st 0 = none := by
  simp [barracuda_razor_routerAcceptOwner]
end LeanVerify
