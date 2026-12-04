-- Grounded in inflatx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def inflatxUnitCostWei : Nat := 100000
def inflatxMaxCap : Nat := 10000
def inflatxDecimals : Nat := 18
inductive InflatxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
