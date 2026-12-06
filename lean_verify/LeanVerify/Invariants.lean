import LeanVerify.Transitions
namespace LeanVerify
def barracuda_razor_routerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= barracuda_razor_routerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
