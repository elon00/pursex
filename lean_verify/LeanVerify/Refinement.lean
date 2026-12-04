import LeanVerify.Correctness
namespace LeanVerify
def pursexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pursexMint pursexInit 2 (2 * pursexUnitCostWei)).isSome = true := by decide
example : pursexMint { pursexInit with locked := 2 } 1 pursexUnitCostWei = none := by decide
example : pursexAcceptOwner pursexInit 0 = none := by decide
end LeanVerify
