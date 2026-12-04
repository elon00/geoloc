import LeanVerify.Transitions
namespace LeanVerify
def geolocSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= geolocMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
