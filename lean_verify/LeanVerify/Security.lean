import LeanVerify.Invariants
namespace LeanVerify
theorem validus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : validusMint st amt val = none := by
  simp [validusMint, hLock]

theorem validus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * validusUnitCostWei) : validusMint st amt val = none := by
  unfold validusMint
  simp [Nat.not_le_of_lt hUnder]

theorem validus_zero_owner_rejected (st : ContractState) :
    validusAcceptOwner st 0 = none := by
  simp [validusAcceptOwner]
end LeanVerify
