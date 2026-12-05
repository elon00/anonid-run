import LeanVerify.Invariants
namespace LeanVerify
theorem anonid_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anonid_runMint st amt val = none := by
  simp [anonid_runMint, hLock]

theorem anonid_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anonid_runUnitCostWei) : anonid_runMint st amt val = none := by
  unfold anonid_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem anonid_run_zero_owner_rejected (st : ContractState) :
    anonid_runAcceptOwner st 0 = none := by
  simp [anonid_runAcceptOwner]
end LeanVerify
