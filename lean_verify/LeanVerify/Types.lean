-- Grounded in pursex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pursexUnitCostWei : Nat := 1
def pursexMaxCap : Nat := 10000
def pursexDecimals : Nat := 9
inductive PursexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
