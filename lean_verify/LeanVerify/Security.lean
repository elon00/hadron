import LeanVerify.Invariants
namespace LeanVerify
theorem hadron_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hadronMint st amt val = none := by
  simp [hadronMint, hLock]

theorem hadron_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hadronUnitCostWei) : hadronMint st amt val = none := by
  unfold hadronMint
  simp [Nat.not_le_of_lt hUnder]

theorem hadron_zero_owner_rejected (st : ContractState) :
    hadronAcceptOwner st 0 = none := by
  simp [hadronAcceptOwner]
end LeanVerify
