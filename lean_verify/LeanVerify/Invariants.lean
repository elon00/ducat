import LeanVerify.Transitions
namespace LeanVerify
def ducatSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ducatMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
