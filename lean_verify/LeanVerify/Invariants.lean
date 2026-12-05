import LeanVerify.Transitions
namespace LeanVerify
def pipedeploy_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pipedeploy_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
