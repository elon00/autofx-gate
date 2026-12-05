import LeanVerify.Transitions
namespace LeanVerify
def autofx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= autofx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
