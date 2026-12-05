-- Grounded in stampx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stampxUnitCostWei : Nat := 1
def stampxMaxCap : Nat := 10000
def stampxDecimals : Nat := 9
inductive StampxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
