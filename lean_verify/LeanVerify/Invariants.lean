import LeanVerify.Transitions
namespace LeanVerify
def lightSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lightMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
