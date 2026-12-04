import LeanVerify.Transitions
namespace LeanVerify
def titanSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= titanMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
