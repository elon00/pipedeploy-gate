import LeanVerify.Invariants
namespace LeanVerify
theorem pipedeploy_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pipedeploy_gateMint st amt val = none := by
  simp [pipedeploy_gateMint, hLock]

theorem pipedeploy_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pipedeploy_gateUnitCostWei) : pipedeploy_gateMint st amt val = none := by
  unfold pipedeploy_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem pipedeploy_gate_zero_owner_rejected (st : ContractState) :
    pipedeploy_gateAcceptOwner st 0 = none := by
  simp [pipedeploy_gateAcceptOwner]
end LeanVerify
