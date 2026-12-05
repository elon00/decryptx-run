import LeanVerify.Invariants
namespace LeanVerify
theorem decryptx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : decryptx_runMint st amt val = none := by
  simp [decryptx_runMint, hLock]

theorem decryptx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * decryptx_runUnitCostWei) : decryptx_runMint st amt val = none := by
  unfold decryptx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem decryptx_run_zero_owner_rejected (st : ContractState) :
    decryptx_runAcceptOwner st 0 = none := by
  simp [decryptx_runAcceptOwner]
end LeanVerify
