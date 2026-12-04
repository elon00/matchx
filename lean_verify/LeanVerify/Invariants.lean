import LeanVerify.Transitions
namespace LeanVerify
def matchxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= matchxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
