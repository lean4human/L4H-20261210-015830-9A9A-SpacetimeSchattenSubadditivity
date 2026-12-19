-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S3.Quantum.Information.SpacetimeDensitySchattenSubadditivityRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.Information.SpacetimeDensitySchattenSubadditivityRefutation.result
  intro a abar b bbar _ _ _ _ _ _ _ _ ρ U T p hρ htr hU hU' hcorr hp
  exact h a abar b bbar ρ U T p hρ htr hU hU' hcorr hp
