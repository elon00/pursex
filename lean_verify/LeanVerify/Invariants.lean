import LeanVerify.Transitions
namespace LeanVerify
def pursexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pursexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
