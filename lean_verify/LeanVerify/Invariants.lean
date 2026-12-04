import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_stablecoin_testsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_stablecoin_testsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
