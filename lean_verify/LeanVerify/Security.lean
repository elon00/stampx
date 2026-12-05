import LeanVerify.Invariants
namespace LeanVerify
theorem stampx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stampxMint st amt val = none := by
  simp [stampxMint, hLock]

theorem stampx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stampxUnitCostWei) : stampxMint st amt val = none := by
  unfold stampxMint
  simp [Nat.not_le_of_lt hUnder]

theorem stampx_zero_owner_rejected (st : ContractState) :
    stampxAcceptOwner st 0 = none := by
  simp [stampxAcceptOwner]
end LeanVerify
