-- Grounded in blobstore-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blobstore_runUnitCostWei : Nat := 100000
def blobstore_runMaxCap : Nat := 10000
def blobstore_runDecimals : Nat := 18
inductive BlobstoreRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
