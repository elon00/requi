-- Grounded in requi (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def requiUnitCostWei : Nat := 1
def requiMaxCap : Nat := 10000
def requiDecimals : Nat := 9
inductive RequiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
