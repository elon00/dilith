import LeanVerify.Correctness
namespace LeanVerify
def dilithInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dilithMint dilithInit 2 (2 * dilithUnitCostWei)).isSome = true := by decide
example : dilithMint { dilithInit with locked := 2 } 1 dilithUnitCostWei = none := by decide
example : dilithAcceptOwner dilithInit 0 = none := by decide
end LeanVerify
