import LeanVerify.Correctness
namespace LeanVerify
def autofx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (autofx_gateMint autofx_gateInit 2 (2 * autofx_gateUnitCostWei)).isSome = true := by decide
example : autofx_gateMint { autofx_gateInit with locked := 2 } 1 autofx_gateUnitCostWei = none := by decide
example : autofx_gateAcceptOwner autofx_gateInit 0 = none := by decide
end LeanVerify
