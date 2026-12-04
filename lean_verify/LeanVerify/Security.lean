import LeanVerify.Invariants
namespace LeanVerify
theorem light_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lightMint st amt val = none := by
  simp [lightMint, hLock]

theorem light_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lightUnitCostWei) : lightMint st amt val = none := by
  unfold lightMint
  simp [Nat.not_le_of_lt hUnder]

theorem light_zero_owner_rejected (st : ContractState) :
    lightAcceptOwner st 0 = none := by
  simp [lightAcceptOwner]
end LeanVerify
