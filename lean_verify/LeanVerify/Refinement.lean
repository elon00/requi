import LeanVerify.Correctness
namespace LeanVerify
def requiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (requiMint requiInit 2 (2 * requiUnitCostWei)).isSome = true := by decide
example : requiMint { requiInit with locked := 2 } 1 requiUnitCostWei = none := by decide
example : requiAcceptOwner requiInit 0 = none := by decide
end LeanVerify
