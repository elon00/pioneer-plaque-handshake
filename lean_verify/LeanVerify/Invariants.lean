import LeanVerify.Transitions
namespace LeanVerify
def pioneer_plaque_handshakeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pioneer_plaque_handshakeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
