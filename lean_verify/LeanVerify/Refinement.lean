import LeanVerify.Correctness
namespace LeanVerify
def decryptx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (decryptx_runMint decryptx_runInit 2 (2 * decryptx_runUnitCostWei)).isSome = true := by decide
example : decryptx_runMint { decryptx_runInit with locked := 2 } 1 decryptx_runUnitCostWei = none := by decide
example : decryptx_runAcceptOwner decryptx_runInit 0 = none := by decide
end LeanVerify
