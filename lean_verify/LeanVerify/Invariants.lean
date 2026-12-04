import LeanVerify.Transitions
namespace LeanVerify
def kyberxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kyberxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
