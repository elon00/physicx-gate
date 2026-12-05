import LeanVerify.Transitions
namespace LeanVerify
def physicx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= physicx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
