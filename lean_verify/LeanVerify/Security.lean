import LeanVerify.Invariants
namespace LeanVerify
theorem inflatx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : inflatxMint st amt val = none := by
  simp [inflatxMint, hLock]

theorem inflatx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * inflatxUnitCostWei) : inflatxMint st amt val = none := by
  unfold inflatxMint
  simp [Nat.not_le_of_lt hUnder]

theorem inflatx_zero_owner_rejected (st : ContractState) :
    inflatxAcceptOwner st 0 = none := by
  simp [inflatxAcceptOwner]
end LeanVerify
