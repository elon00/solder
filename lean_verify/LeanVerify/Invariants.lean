import LeanVerify.Transitions
namespace LeanVerify
def solderSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solderMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
