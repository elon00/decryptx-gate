-- Grounded in decryptx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def decryptx_gateUnitCostWei : Nat := 100000
def decryptx_gateMaxCap : Nat := 10000
def decryptx_gateDecimals : Nat := 18
inductive DecryptxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
