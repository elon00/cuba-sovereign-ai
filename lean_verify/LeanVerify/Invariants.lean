import LeanVerify.Transitions
namespace LeanVerify
def cuba_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= cuba_sovereign_aiQuotaCap
end LeanVerify
