import LeanVerify.Transitions
namespace LeanVerify
def screenzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= screenzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
