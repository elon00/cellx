import LeanVerify.Transitions
namespace LeanVerify
def cellxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cellxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
