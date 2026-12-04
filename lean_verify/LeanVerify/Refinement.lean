import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_stablecoin_testsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_stablecoin_testsMint qmoosa_stablecoin_testsInit 2 (2 * qmoosa_stablecoin_testsUnitCostWei)).isSome = true := by decide
example : qmoosa_stablecoin_testsMint { qmoosa_stablecoin_testsInit with locked := 2 } 1 qmoosa_stablecoin_testsUnitCostWei = none := by decide
example : qmoosa_stablecoin_testsAcceptOwner qmoosa_stablecoin_testsInit 0 = none := by decide
end LeanVerify
