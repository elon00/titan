-- Grounded in titan (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def titanUnitCostWei : Nat := 100000
def titanMaxCap : Nat := 10000
def titanDecimals : Nat := 18
inductive TitanErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
