import LeanVerify.Transitions
namespace LeanVerify
def wireguardx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wireguardx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
