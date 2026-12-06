import LeanVerify.Invariants
namespace LeanVerify
theorem samaltman_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : samaltman_aiMint st amt val = none := by
  simp [samaltman_aiMint, hLock]

theorem samaltman_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * samaltman_aiUnitCostWei) : samaltman_aiMint st amt val = none := by
  unfold samaltman_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem samaltman_ai_zero_owner_rejected (st : ContractState) :
    samaltman_aiAcceptOwner st 0 = none := by
  simp [samaltman_aiAcceptOwner]
end LeanVerify
