-- Grounded in anonid-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def anonid_runUnitCostWei : Nat := 100000
def anonid_runMaxCap : Nat := 10000
def anonid_runDecimals : Nat := 18
inductive AnonidRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
