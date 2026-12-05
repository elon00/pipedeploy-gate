import LeanVerify.Correctness
namespace LeanVerify
def pipedeploy_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pipedeploy_gateMint pipedeploy_gateInit 2 (2 * pipedeploy_gateUnitCostWei)).isSome = true := by decide
example : pipedeploy_gateMint { pipedeploy_gateInit with locked := 2 } 1 pipedeploy_gateUnitCostWei = none := by decide
example : pipedeploy_gateAcceptOwner pipedeploy_gateInit 0 = none := by decide
end LeanVerify
