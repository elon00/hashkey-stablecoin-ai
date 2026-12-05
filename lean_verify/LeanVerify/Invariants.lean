import LeanVerify.Transitions
namespace LeanVerify
def hashkey_stablecoin_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_stablecoin_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
