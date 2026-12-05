import LeanVerify.Transitions
namespace LeanVerify
def flamegas_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flamegas_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
