import LeanVerify.Correctness
namespace LeanVerify
def blobstore_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blobstore_runMint blobstore_runInit 2 (2 * blobstore_runUnitCostWei)).isSome = true := by decide
example : blobstore_runMint { blobstore_runInit with locked := 2 } 1 blobstore_runUnitCostWei = none := by decide
example : blobstore_runAcceptOwner blobstore_runInit 0 = none := by decide
end LeanVerify
