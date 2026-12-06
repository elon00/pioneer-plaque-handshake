import LeanVerify.State
namespace LeanVerify
def pioneer_plaque_handshakeMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * pioneer_plaque_handshakeUnitCostWei then none
  else if st.totalSupply + amount > pioneer_plaque_handshakeMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def pioneer_plaque_handshakeAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
