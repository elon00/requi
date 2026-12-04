import LeanVerify.Transitions
namespace LeanVerify
def requiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= requiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
