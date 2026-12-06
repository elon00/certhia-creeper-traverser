import LeanVerify.Transitions
namespace LeanVerify
def certhia_creeper_traverserSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= certhia_creeper_traverserMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
