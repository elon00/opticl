import LeanVerify.Invariants
namespace LeanVerify
theorem opticl_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : opticlMint st amt val = none := by
  simp [opticlMint, hLock]

theorem opticl_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * opticlUnitCostWei) : opticlMint st amt val = none := by
  unfold opticlMint
  simp [Nat.not_le_of_lt hUnder]

theorem opticl_zero_owner_rejected (st : ContractState) :
    opticlAcceptOwner st 0 = none := by
  simp [opticlAcceptOwner]
end LeanVerify
