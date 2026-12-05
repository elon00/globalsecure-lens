import LeanVerify.Transitions
namespace LeanVerify
def globalsecure_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= globalsecure_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
