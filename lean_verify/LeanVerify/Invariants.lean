import LeanVerify.Transitions
namespace LeanVerify
def hadronSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hadronMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
