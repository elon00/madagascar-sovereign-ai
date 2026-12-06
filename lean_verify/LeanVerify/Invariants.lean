import LeanVerify.Transitions
namespace LeanVerify
def madagascar_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= madagascar_sovereign_aiQuotaCap
end LeanVerify
