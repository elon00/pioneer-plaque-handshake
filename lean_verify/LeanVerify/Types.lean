-- Grounded in pioneer-plaque-handshake (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pioneer_plaque_handshakeUnitCostWei : Nat := 100000
def pioneer_plaque_handshakeMaxCap : Nat := 10000
def pioneer_plaque_handshakeDecimals : Nat := 18
inductive PioneerPlaqueHandshakeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
