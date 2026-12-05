import LeanVerify.Correctness
namespace LeanVerify
def screenzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (screenzMint screenzInit 2 (2 * screenzUnitCostWei)).isSome = true := by decide
example : screenzMint { screenzInit with locked := 2 } 1 screenzUnitCostWei = none := by decide
example : screenzAcceptOwner screenzInit 0 = none := by decide
end LeanVerify
