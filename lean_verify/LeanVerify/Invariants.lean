import LeanVerify.Transitions
namespace LeanVerify
def decryptx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= decryptx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
