import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_stablecoin_tests_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_stablecoin_testsMint st amt val = none := by
  simp [qmoosa_stablecoin_testsMint, hLock]

theorem qmoosa_stablecoin_tests_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_stablecoin_testsUnitCostWei) : qmoosa_stablecoin_testsMint st amt val = none := by
  unfold qmoosa_stablecoin_testsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_stablecoin_tests_zero_owner_rejected (st : ContractState) :
    qmoosa_stablecoin_testsAcceptOwner st 0 = none := by
  simp [qmoosa_stablecoin_testsAcceptOwner]
end LeanVerify
