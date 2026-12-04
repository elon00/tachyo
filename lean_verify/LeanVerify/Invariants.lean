import LeanVerify.Transitions
namespace LeanVerify
def tachyoSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tachyoMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
