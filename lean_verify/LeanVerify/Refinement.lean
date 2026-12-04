import LeanVerify.Correctness
namespace LeanVerify
def cellxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cellxMint cellxInit 2 (2 * cellxUnitCostWei)).isSome = true := by decide
example : cellxMint { cellxInit with locked := 2 } 1 cellxUnitCostWei = none := by decide
example : cellxAcceptOwner cellxInit 0 = none := by decide
end LeanVerify
