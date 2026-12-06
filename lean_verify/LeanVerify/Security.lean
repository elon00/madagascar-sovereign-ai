import LeanVerify.Invariants
namespace LeanVerify
theorem madagascar_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : madagascar_sovereign_aiExecute st n c sig = none := by
  simp [madagascar_sovereign_aiExecute, hP]

theorem madagascar_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    madagascar_sovereign_aiExecute st n c false = none := by
  simp [madagascar_sovereign_aiExecute]

theorem madagascar_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : madagascar_sovereign_aiExecute st n c sig = none := by
  unfold madagascar_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
