import LeanVerify.Invariants
namespace LeanVerify
theorem titan_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : titanMint st amt val = none := by
  simp [titanMint, hLock]

theorem titan_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * titanUnitCostWei) : titanMint st amt val = none := by
  unfold titanMint
  simp [Nat.not_le_of_lt hUnder]

theorem titan_zero_owner_rejected (st : ContractState) :
    titanAcceptOwner st 0 = none := by
  simp [titanAcceptOwner]
end LeanVerify
