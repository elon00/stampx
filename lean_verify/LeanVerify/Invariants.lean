import LeanVerify.Transitions
namespace LeanVerify
def stampxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stampxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
