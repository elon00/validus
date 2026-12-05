import LeanVerify.Transitions
namespace LeanVerify
def validusSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= validusMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
