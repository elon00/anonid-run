import LeanVerify.Transitions
namespace LeanVerify
def anonid_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anonid_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
