import LeanVerify.Invariants
namespace LeanVerify
theorem pioneer_plaque_handshake_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pioneer_plaque_handshakeMint st amt val = none := by
  simp [pioneer_plaque_handshakeMint, hLock]

theorem pioneer_plaque_handshake_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pioneer_plaque_handshakeUnitCostWei) : pioneer_plaque_handshakeMint st amt val = none := by
  unfold pioneer_plaque_handshakeMint
  simp [Nat.not_le_of_lt hUnder]

theorem pioneer_plaque_handshake_zero_owner_rejected (st : ContractState) :
    pioneer_plaque_handshakeAcceptOwner st 0 = none := by
  simp [pioneer_plaque_handshakeAcceptOwner]
end LeanVerify
