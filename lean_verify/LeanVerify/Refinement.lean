import LeanVerify.Correctness
namespace LeanVerify
def conduitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (conduitMint conduitInit 2 (2 * conduitUnitCostWei)).isSome = true := by decide
example : conduitMint { conduitInit with locked := 2 } 1 conduitUnitCostWei = none := by decide
example : conduitAcceptOwner conduitInit 0 = none := by decide
end LeanVerify
