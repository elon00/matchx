-- Grounded in matchx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def matchxUnitCostWei : Nat := 1
def matchxMaxCap : Nat := 10000
def matchxDecimals : Nat := 9
inductive MatchxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
