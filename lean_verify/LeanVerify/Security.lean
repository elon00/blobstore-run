import LeanVerify.Invariants
namespace LeanVerify
theorem blobstore_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blobstore_runMint st amt val = none := by
  simp [blobstore_runMint, hLock]

theorem blobstore_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blobstore_runUnitCostWei) : blobstore_runMint st amt val = none := by
  unfold blobstore_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem blobstore_run_zero_owner_rejected (st : ContractState) :
    blobstore_runAcceptOwner st 0 = none := by
  simp [blobstore_runAcceptOwner]
end LeanVerify
