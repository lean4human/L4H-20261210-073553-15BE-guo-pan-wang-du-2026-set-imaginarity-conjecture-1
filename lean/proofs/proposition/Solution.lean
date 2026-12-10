-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.Information.SetImaginarity.PrintedConjecture

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, D5.S3.Quantum.Information.SetImaginarity.PrintedConjecture.claim,
    D5.S3.Quantum.Information.SetImaginarity.PrintedConjecture.CommonRealBasis,
    D5.S3.Quantum.Information.SetImaginarity.PrintedConjecture.traceWord] using
    D5.S3.Quantum.Information.SetImaginarity.PrintedConjecture.result
