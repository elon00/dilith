import LeanVerify.Transitions
namespace LeanVerify
def dilithSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dilithMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
