import LeanVerify.Invariants
namespace LeanVerify
theorem memristor_crossbar_vmm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : memristor_crossbar_vmmMint st amt val = none := by
  simp [memristor_crossbar_vmmMint, hLock]

theorem memristor_crossbar_vmm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * memristor_crossbar_vmmUnitCostWei) : memristor_crossbar_vmmMint st amt val = none := by
  unfold memristor_crossbar_vmmMint
  simp [Nat.not_le_of_lt hUnder]

theorem memristor_crossbar_vmm_zero_owner_rejected (st : ContractState) :
    memristor_crossbar_vmmAcceptOwner st 0 = none := by
  simp [memristor_crossbar_vmmAcceptOwner]
end LeanVerify
