import LeanVerify.Transitions
namespace LeanVerify
def inflatxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= inflatxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
