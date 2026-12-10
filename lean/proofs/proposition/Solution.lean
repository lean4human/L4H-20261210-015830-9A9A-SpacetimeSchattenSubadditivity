-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S3.Quantum.Information.SpacetimeDensitySchattenSubadditivityRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop,
    D5.S3.Quantum.Information.SpacetimeDensitySchattenSubadditivityRefutation.claim,
    SpacetimeSchattenSubadditivity.schattenNorm, schattenNorm,
    SpacetimeSchattenSubadditivity.partialTraceA,
    D5.S3.Quantum.Information.PartialTraceMutualInformation.partialTraceLeft,
    SpacetimeSchattenSubadditivity.partialTraceB,
    D5.S3.Quantum.Information.PartialTraceMutualInformation.partialTraceRight] using
    D5.S3.Quantum.Information.SpacetimeDensitySchattenSubadditivityRefutation.result
