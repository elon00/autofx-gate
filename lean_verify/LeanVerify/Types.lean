-- Grounded in autofx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def autofx_gateUnitCostWei : Nat := 100000
def autofx_gateMaxCap : Nat := 10000
def autofx_gateDecimals : Nat := 18
inductive AutofxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
