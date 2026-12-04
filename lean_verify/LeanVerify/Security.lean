import LeanVerify.Invariants
namespace LeanVerify
theorem matchx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : matchxMint st amt val = none := by
  simp [matchxMint, hLock]

theorem matchx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * matchxUnitCostWei) : matchxMint st amt val = none := by
  unfold matchxMint
  simp [Nat.not_le_of_lt hUnder]

theorem matchx_zero_owner_rejected (st : ContractState) :
    matchxAcceptOwner st 0 = none := by
  simp [matchxAcceptOwner]
end LeanVerify
