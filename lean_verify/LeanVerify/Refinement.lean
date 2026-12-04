import LeanVerify.Correctness
namespace LeanVerify
def validusInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (validusMint validusInit 2 (2 * validusUnitCostWei)).isSome = true := by decide
example : validusMint { validusInit with locked := 2 } 1 validusUnitCostWei = none := by decide
example : validusAcceptOwner validusInit 0 = none := by decide
end LeanVerify
