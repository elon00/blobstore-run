import LeanVerify.Transitions
namespace LeanVerify
def blobstore_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blobstore_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
