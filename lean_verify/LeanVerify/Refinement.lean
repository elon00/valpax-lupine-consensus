import LeanVerify.Correctness
namespace LeanVerify
def valpax_lupine_consensusInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (valpax_lupine_consensusMint valpax_lupine_consensusInit 2 (2 * valpax_lupine_consensusUnitCostWei)).isSome = true := by decide
example : valpax_lupine_consensusMint { valpax_lupine_consensusInit with locked := 2 } 1 valpax_lupine_consensusUnitCostWei = none := by decide
example : valpax_lupine_consensusAcceptOwner valpax_lupine_consensusInit 0 = none := by decide
end LeanVerify
