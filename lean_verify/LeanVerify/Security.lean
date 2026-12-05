import LeanVerify.Invariants
namespace LeanVerify
theorem screenz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : screenzMint st amt val = none := by
  simp [screenzMint, hLock]

theorem screenz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * screenzUnitCostWei) : screenzMint st amt val = none := by
  unfold screenzMint
  simp [Nat.not_le_of_lt hUnder]

theorem screenz_zero_owner_rejected (st : ContractState) :
    screenzAcceptOwner st 0 = none := by
  simp [screenzAcceptOwner]
end LeanVerify
