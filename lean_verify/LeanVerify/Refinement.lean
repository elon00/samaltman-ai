import LeanVerify.Correctness
namespace LeanVerify
def samaltman_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (samaltman_aiMint samaltman_aiInit 2 (2 * samaltman_aiUnitCostWei)).isSome = true := by decide
example : samaltman_aiMint { samaltman_aiInit with locked := 2 } 1 samaltman_aiUnitCostWei = none := by decide
example : samaltman_aiAcceptOwner samaltman_aiInit 0 = none := by decide
end LeanVerify
