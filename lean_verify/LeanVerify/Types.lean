-- Grounded in dilith (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dilithUnitCostWei : Nat := 100000
def dilithMaxCap : Nat := 10000
def dilithDecimals : Nat := 18
inductive DilithErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
