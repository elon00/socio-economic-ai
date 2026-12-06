import LeanVerify.Transitions
namespace LeanVerify
def socio_economic_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= socio_economic_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
