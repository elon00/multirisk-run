import LeanVerify.Invariants
namespace LeanVerify
theorem multirisk_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : multirisk_runMint st amt val = none := by
  simp [multirisk_runMint, hLock]

theorem multirisk_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * multirisk_runUnitCostWei) : multirisk_runMint st amt val = none := by
  unfold multirisk_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem multirisk_run_zero_owner_rejected (st : ContractState) :
    multirisk_runAcceptOwner st 0 = none := by
  simp [multirisk_runAcceptOwner]
end LeanVerify
