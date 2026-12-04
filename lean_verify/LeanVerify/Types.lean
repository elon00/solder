-- Grounded in solder (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solderUnitCostWei : Nat := 1
def solderMaxCap : Nat := 10000
def solderDecimals : Nat := 9
inductive SolderErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
