import LeanVerify.Correctness
namespace LeanVerify
def multirisk_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (multirisk_runMint multirisk_runInit 2 (2 * multirisk_runUnitCostWei)).isSome = true := by decide
example : multirisk_runMint { multirisk_runInit with locked := 2 } 1 multirisk_runUnitCostWei = none := by decide
example : multirisk_runAcceptOwner multirisk_runInit 0 = none := by decide
end LeanVerify
