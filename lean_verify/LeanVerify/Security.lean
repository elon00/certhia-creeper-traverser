import LeanVerify.Invariants
namespace LeanVerify
theorem certhia_creeper_traverser_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : certhia_creeper_traverserMint st amt val = none := by
  simp [certhia_creeper_traverserMint, hLock]

theorem certhia_creeper_traverser_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * certhia_creeper_traverserUnitCostWei) : certhia_creeper_traverserMint st amt val = none := by
  unfold certhia_creeper_traverserMint
  simp [Nat.not_le_of_lt hUnder]

theorem certhia_creeper_traverser_zero_owner_rejected (st : ContractState) :
    certhia_creeper_traverserAcceptOwner st 0 = none := by
  simp [certhia_creeper_traverserAcceptOwner]
end LeanVerify
