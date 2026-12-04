-- Grounded in qmoosa-stablecoin-tests (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_stablecoin_testsUnitCostWei : Nat := 100000
def qmoosa_stablecoin_testsMaxCap : Nat := 10000
def qmoosa_stablecoin_testsDecimals : Nat := 18
inductive QmoosaStablecoinTestsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
