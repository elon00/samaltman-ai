import LeanVerify.Transitions
namespace LeanVerify
def samaltman_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= samaltman_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
