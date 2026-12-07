import LeanVerify.Invariants
namespace LeanVerify
theorem cuba_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : cuba_sovereign_aiExecute st n c sig = none := by
  simp [cuba_sovereign_aiExecute, hP]

theorem cuba_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    cuba_sovereign_aiExecute st n c false = none := by
  simp [cuba_sovereign_aiExecute]

theorem cuba_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : cuba_sovereign_aiExecute st n c sig = none := by
  unfold cuba_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
