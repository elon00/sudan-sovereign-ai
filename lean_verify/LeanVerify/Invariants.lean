import LeanVerify.Transitions
namespace LeanVerify
def sudan_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= sudan_sovereign_aiQuotaCap
end LeanVerify
