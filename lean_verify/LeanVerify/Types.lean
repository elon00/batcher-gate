-- Grounded in batcher-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def batcher_gateUnitCostWei : Nat := 100000
def batcher_gateMaxCap : Nat := 10000
def batcher_gateDecimals : Nat := 18
inductive BatcherGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
