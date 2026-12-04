import LeanVerify.Transitions
namespace LeanVerify
def opticlSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= opticlMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
