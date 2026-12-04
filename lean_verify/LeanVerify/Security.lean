import LeanVerify.Invariants
namespace LeanVerify
theorem pursex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pursexMint st amt val = none := by
  simp [pursexMint, hLock]

theorem pursex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pursexUnitCostWei) : pursexMint st amt val = none := by
  unfold pursexMint
  simp [Nat.not_le_of_lt hUnder]

theorem pursex_zero_owner_rejected (st : ContractState) :
    pursexAcceptOwner st 0 = none := by
  simp [pursexAcceptOwner]
end LeanVerify
