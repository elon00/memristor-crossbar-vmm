import LeanVerify.Correctness
namespace LeanVerify
def memristor_crossbar_vmmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (memristor_crossbar_vmmMint memristor_crossbar_vmmInit 2 (2 * memristor_crossbar_vmmUnitCostWei)).isSome = true := by decide
example : memristor_crossbar_vmmMint { memristor_crossbar_vmmInit with locked := 2 } 1 memristor_crossbar_vmmUnitCostWei = none := by decide
example : memristor_crossbar_vmmAcceptOwner memristor_crossbar_vmmInit 0 = none := by decide
end LeanVerify
