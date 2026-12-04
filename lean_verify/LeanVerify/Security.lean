import LeanVerify.Invariants
namespace LeanVerify
theorem cellx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cellxMint st amt val = none := by
  simp [cellxMint, hLock]

theorem cellx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cellxUnitCostWei) : cellxMint st amt val = none := by
  unfold cellxMint
  simp [Nat.not_le_of_lt hUnder]

theorem cellx_zero_owner_rejected (st : ContractState) :
    cellxAcceptOwner st 0 = none := by
  simp [cellxAcceptOwner]
end LeanVerify
