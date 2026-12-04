import LeanVerify.Invariants
namespace LeanVerify
theorem ducat_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ducatMint st amt val = none := by
  simp [ducatMint, hLock]

theorem ducat_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ducatUnitCostWei) : ducatMint st amt val = none := by
  unfold ducatMint
  simp [Nat.not_le_of_lt hUnder]

theorem ducat_zero_owner_rejected (st : ContractState) :
    ducatAcceptOwner st 0 = none := by
  simp [ducatAcceptOwner]
end LeanVerify
