import LeanVerify.Correctness
namespace LeanVerify
def solderInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solderMint solderInit 2 (2 * solderUnitCostWei)).isSome = true := by decide
example : solderMint { solderInit with locked := 2 } 1 solderUnitCostWei = none := by decide
example : solderAcceptOwner solderInit 0 = none := by decide
end LeanVerify
