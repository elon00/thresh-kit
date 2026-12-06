-- Grounded in thresh-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thresh_kitUnitCostWei : Nat := 100000
def thresh_kitMaxCap : Nat := 10000
def thresh_kitDecimals : Nat := 18
inductive ThreshKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
