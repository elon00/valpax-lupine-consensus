import LeanVerify.Transitions
namespace LeanVerify
def valpax_lupine_consensusSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= valpax_lupine_consensusMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
