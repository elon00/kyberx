import LeanVerify.Correctness
namespace LeanVerify
def kyberxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kyberxMint kyberxInit 2 (2 * kyberxUnitCostWei)).isSome = true := by decide
example : kyberxMint { kyberxInit with locked := 2 } 1 kyberxUnitCostWei = none := by decide
example : kyberxAcceptOwner kyberxInit 0 = none := by decide
end LeanVerify
