import LeanVerify.Correctness
namespace LeanVerify
def batcher_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (batcher_gateMint batcher_gateInit 2 (2 * batcher_gateUnitCostWei)).isSome = true := by decide
example : batcher_gateMint { batcher_gateInit with locked := 2 } 1 batcher_gateUnitCostWei = none := by decide
example : batcher_gateAcceptOwner batcher_gateInit 0 = none := by decide
end LeanVerify
