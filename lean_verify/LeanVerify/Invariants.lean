import LeanVerify.Transitions
namespace LeanVerify
def memristor_crossbar_vmmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= memristor_crossbar_vmmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
