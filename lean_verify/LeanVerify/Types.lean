-- Grounded in conduit (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def conduitUnitCostWei : Nat := 1
def conduitMaxCap : Nat := 10000
def conduitDecimals : Nat := 9
inductive ConduitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
