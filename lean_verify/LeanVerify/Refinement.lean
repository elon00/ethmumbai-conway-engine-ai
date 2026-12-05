import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_conway_engine_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_conway_engine_aiMint ethmumbai_conway_engine_aiInit 2 (2 * ethmumbai_conway_engine_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_conway_engine_aiMint { ethmumbai_conway_engine_aiInit with locked := 2 } 1 ethmumbai_conway_engine_aiUnitCostWei = none := by decide
example : ethmumbai_conway_engine_aiAcceptOwner ethmumbai_conway_engine_aiInit 0 = none := by decide
end LeanVerify
