import LeanVerify.Invariants
namespace LeanVerify
theorem sudan_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : sudan_sovereign_aiExecute st n c sig = none := by
  simp [sudan_sovereign_aiExecute, hP]

theorem sudan_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    sudan_sovereign_aiExecute st n c false = none := by
  simp [sudan_sovereign_aiExecute]

theorem sudan_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : sudan_sovereign_aiExecute st n c sig = none := by
  unfold sudan_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
