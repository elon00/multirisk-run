import LeanVerify.Transitions
namespace LeanVerify
def multirisk_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= multirisk_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
