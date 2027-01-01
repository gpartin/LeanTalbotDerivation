import LeanTalbotDerivation
import Lean.Util.CollectAxioms

open Lean Elab Command

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if Name.isPrefixOf `LeanTalbotDerivation mod then
      logInfo m!"AUDITED_MODULE {mod}"
      for decl in env.header.moduleData[i]!.constNames do
        let some info := env.find? decl | throwError "Missing declaration {decl}"
        if info.isUnsafe then throwError "Unsafe production declaration {decl}"
        for ax in ← Lean.collectAxioms decl do
          unless ax == ``propext || ax == ``Classical.choice || ax == ``Quot.sound do
            throwError "Unexpected axiom {ax} in {decl}"
  logInfo "C19_TALBOT_AUDIT_PASS"

#check C19SpeedLimit.packet_native_step
#check C19Wigner.grid_modalRate
#check C19Wigner.native_endpoint_power
#check C19Wigner.scaledRate_tendsto
#check C19Wigner.slowTick_floor_error
#check ZMod.invDFT_apply
#print axioms C19Talbot.quarter_revival
#print axioms C19Talbot.nativeEnvelope_action_step
#print axioms C19Talbot.nativeEnvelope_sum
#print axioms C19Talbot.nativeEnvelope_bound
#print axioms C19Talbot.native_quarter_revival
#print axioms C19Talbot.gauss_reconstruct
#print axioms C19Talbot.rational_revival
#print axioms C19Talbot.native_rational_revival
#print axioms C19Talbot.gauss_quarter_agrees
#print axioms C19Talbot.quarter_weights
#print axioms C19Talbot.quarter_two_mode_control
#check C19Wigner.grid_character
#check LeanDirac.c19_spatial_remainder_bound
#check ZMod.isPrimitive_stdAddChar
#check Fintype.prod_sum
#print axioms C19Talbot.rawGauss_autocorrelation
#print axioms C19Talbot.gaussWeight_odd_normSq
#print axioms C19Talbot.gaussWeight_even_normSq
#print axioms C19Talbot.even_nonzero_weight_count
#print axioms C19Talbot.spatial_rational_revival
#print axioms C19Talbot.spatial_quarter_eight
#print axioms C19Talbot.spatialEnvelope_action_step
#print axioms C19Talbot.spatialEnvelope_quadratic_grid_error
#print axioms C19Talbot.native_spatial_rational_revival
#print axioms C19Talbot.native_spatial_quarter_revival
#print axioms C19Talbot.spatial_even_weight_count
#print axioms C19Talbot.spatial_odd_weight_normSq

#print axioms C19Talbot.native_tau_odd_gauss_revival
#print axioms C19Talbot.tau_odd_native_weight_phase
#print axioms C19Talbot.native_tau_odd_spatial_revival
