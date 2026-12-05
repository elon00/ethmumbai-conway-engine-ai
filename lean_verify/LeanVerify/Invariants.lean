import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_conway_engine_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_conway_engine_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
