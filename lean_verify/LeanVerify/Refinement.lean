import LeanVerify.Correctness
namespace LeanVerify
def decryptx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (decryptx_gateMint decryptx_gateInit 2 (2 * decryptx_gateUnitCostWei)).isSome = true := by decide
example : decryptx_gateMint { decryptx_gateInit with locked := 2 } 1 decryptx_gateUnitCostWei = none := by decide
example : decryptx_gateAcceptOwner decryptx_gateInit 0 = none := by decide
end LeanVerify
