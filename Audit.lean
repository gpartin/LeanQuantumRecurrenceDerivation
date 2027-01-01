import LeanQuantumRecurrenceDerivation
import Lean.Util.CollectAxioms

open Lean Elab Command

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if Name.isPrefixOf `LeanQuantumRecurrenceDerivation mod then
      logInfo m!"AUDITED_MODULE {mod}"
      for decl in env.header.moduleData[i]!.constNames do
        let some info := env.find? decl | throwError "Missing declaration {decl}"
        if info.isUnsafe then throwError "Unsafe production declaration {decl}"
        for ax in ← Lean.collectAxioms decl do
          unless ax == ``propext || ax == ``Classical.choice || ax == ``Quot.sound do
            throwError "Unexpected axiom {ax} in {decl}"
  logInfo "C19_RECURRENCE_AUDIT_PASS"

#check C19SpeedLimit.packet_native_step
#check C19SpeedLimit.packet_native_overlap
#check Ehrenfest.packet_recurrence
#check Ehrenfest.synthesis_pair
#print axioms C19Recurrence.periodic_late_return
#print axioms C19Recurrence.orthogonal_four_revives_eight
#print axioms C19Recurrence.infinite_packet_mass_positive
#print axioms C19Recurrence.infinite_overlap_bound
#print axioms C19Recurrence.infinite_overlap_tendsto_zero
#print axioms C19Recurrence.native_infinite_dephasing_witness
#print axioms C19Recurrence.native_phase_map_ac
#print axioms C19Recurrence.native_spectral_weight_dephases
#print axioms C19Recurrence.infinite_overlap_dephases
#print axioms C19Recurrence.periodic_quantitative_revival
#print axioms C19Recurrence.torus_grid_tendsto
#print axioms C19Recurrence.sampled_overlap_tendsto
#print axioms C19Recurrence.sampled_revival_escapes

#check C19Recurrence.tau_uniform_phase_return
#print axioms C19Recurrence.tau_uniform_phase_return
#check C19Recurrence.packet_return_readout
#print axioms C19Recurrence.packet_return_readout
#check C19Recurrence.tau_uniform_native_return
#print axioms C19Recurrence.tau_uniform_native_return
#check C19Recurrence.tau_edge_return_witness
#print axioms C19Recurrence.tau_edge_return_witness
