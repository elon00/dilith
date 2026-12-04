import LeanVerify.Invariants
namespace LeanVerify
theorem dilith_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dilithMint st amt val = none := by
  simp [dilithMint, hLock]

theorem dilith_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dilithUnitCostWei) : dilithMint st amt val = none := by
  unfold dilithMint
  simp [Nat.not_le_of_lt hUnder]

theorem dilith_zero_owner_rejected (st : ContractState) :
    dilithAcceptOwner st 0 = none := by
  simp [dilithAcceptOwner]
end LeanVerify
