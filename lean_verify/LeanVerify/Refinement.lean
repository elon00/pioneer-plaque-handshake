import LeanVerify.Correctness
namespace LeanVerify
def pioneer_plaque_handshakeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pioneer_plaque_handshakeMint pioneer_plaque_handshakeInit 2 (2 * pioneer_plaque_handshakeUnitCostWei)).isSome = true := by decide
example : pioneer_plaque_handshakeMint { pioneer_plaque_handshakeInit with locked := 2 } 1 pioneer_plaque_handshakeUnitCostWei = none := by decide
example : pioneer_plaque_handshakeAcceptOwner pioneer_plaque_handshakeInit 0 = none := by decide
end LeanVerify
