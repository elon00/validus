-- Grounded in validus (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def validusUnitCostWei : Nat := 100000
def validusMaxCap : Nat := 10000
def validusDecimals : Nat := 18
inductive ValidusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
