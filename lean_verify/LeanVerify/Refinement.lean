import LeanVerify.Correctness
namespace LeanVerify
def thresh_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thresh_kitMint thresh_kitInit 2 (2 * thresh_kitUnitCostWei)).isSome = true := by decide
example : thresh_kitMint { thresh_kitInit with locked := 2 } 1 thresh_kitUnitCostWei = none := by decide
example : thresh_kitAcceptOwner thresh_kitInit 0 = none := by decide
end LeanVerify
