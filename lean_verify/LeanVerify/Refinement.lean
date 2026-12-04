import LeanVerify.Correctness
namespace LeanVerify
def titanInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (titanMint titanInit 2 (2 * titanUnitCostWei)).isSome = true := by decide
example : titanMint { titanInit with locked := 2 } 1 titanUnitCostWei = none := by decide
example : titanAcceptOwner titanInit 0 = none := by decide
end LeanVerify
