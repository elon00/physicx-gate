-- Grounded in physicx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def physicx_gateUnitCostWei : Nat := 100000
def physicx_gateMaxCap : Nat := 10000
def physicx_gateDecimals : Nat := 18
inductive PhysicxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
