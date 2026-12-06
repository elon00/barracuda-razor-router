import LeanVerify.Correctness
namespace LeanVerify
def barracuda_razor_routerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (barracuda_razor_routerMint barracuda_razor_routerInit 2 (2 * barracuda_razor_routerUnitCostWei)).isSome = true := by decide
example : barracuda_razor_routerMint { barracuda_razor_routerInit with locked := 2 } 1 barracuda_razor_routerUnitCostWei = none := by decide
example : barracuda_razor_routerAcceptOwner barracuda_razor_routerInit 0 = none := by decide
end LeanVerify
