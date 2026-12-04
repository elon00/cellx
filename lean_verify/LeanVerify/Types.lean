-- Grounded in cellx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cellxUnitCostWei : Nat := 1
def cellxMaxCap : Nat := 10000
def cellxDecimals : Nat := 9
inductive CellxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
