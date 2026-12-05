-- Grounded in pipedeploy-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pipedeploy_gateUnitCostWei : Nat := 100000
def pipedeploy_gateMaxCap : Nat := 10000
def pipedeploy_gateDecimals : Nat := 18
inductive PipedeployGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
