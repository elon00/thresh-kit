import LeanVerify.Transitions
namespace LeanVerify
def thresh_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thresh_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
