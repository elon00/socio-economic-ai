import LeanVerify.Correctness
namespace LeanVerify
def socio_economic_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (socio_economic_aiMint socio_economic_aiInit 2 (2 * socio_economic_aiUnitCostWei)).isSome = true := by decide
example : socio_economic_aiMint { socio_economic_aiInit with locked := 2 } 1 socio_economic_aiUnitCostWei = none := by decide
example : socio_economic_aiAcceptOwner socio_economic_aiInit 0 = none := by decide
end LeanVerify
