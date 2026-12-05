-- Grounded in decryptx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def decryptx_runUnitCostWei : Nat := 100000
def decryptx_runMaxCap : Nat := 10000
def decryptx_runDecimals : Nat := 18
inductive DecryptxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
