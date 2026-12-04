-- Grounded in hadron (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hadronUnitCostWei : Nat := 1
def hadronMaxCap : Nat := 10000
def hadronDecimals : Nat := 9
inductive HadronErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
