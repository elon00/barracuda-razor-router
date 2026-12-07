-- Grounded in barracuda-razor-router (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def barracuda_razor_routerUnitCostWei : Nat := 100000
def barracuda_razor_routerMaxCap : Nat := 10000
def barracuda_razor_routerDecimals : Nat := 18
inductive BarracudaRazorRouterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
