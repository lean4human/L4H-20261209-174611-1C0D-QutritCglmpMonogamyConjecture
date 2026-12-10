-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Entanglement.CglmpMonogamyRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hMonogamy
  unfold wishpool_target_prop at hMonogamy
  apply D5.S3.Quantum.Entanglement.CglmpMonogamyRefutation.result
  intro ρ hPos hTrace bAB bBC bAC hAB hBC hAC
  exact (hMonogamy ρ hPos hTrace bAB bBC bAC hAB hBC hAC).1
