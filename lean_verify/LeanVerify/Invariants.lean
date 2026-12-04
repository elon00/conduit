import LeanVerify.Transitions
namespace LeanVerify
def conduitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= conduitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
