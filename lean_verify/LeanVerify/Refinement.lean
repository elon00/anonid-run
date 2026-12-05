import LeanVerify.Correctness
namespace LeanVerify
def anonid_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anonid_runMint anonid_runInit 2 (2 * anonid_runUnitCostWei)).isSome = true := by decide
example : anonid_runMint { anonid_runInit with locked := 2 } 1 anonid_runUnitCostWei = none := by decide
example : anonid_runAcceptOwner anonid_runInit 0 = none := by decide
end LeanVerify
