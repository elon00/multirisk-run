-- Grounded in multirisk-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def multirisk_runUnitCostWei : Nat := 100000
def multirisk_runMaxCap : Nat := 10000
def multirisk_runDecimals : Nat := 18
inductive MultiriskRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
