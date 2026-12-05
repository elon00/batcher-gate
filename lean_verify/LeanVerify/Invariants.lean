import LeanVerify.Transitions
namespace LeanVerify
def batcher_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= batcher_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
