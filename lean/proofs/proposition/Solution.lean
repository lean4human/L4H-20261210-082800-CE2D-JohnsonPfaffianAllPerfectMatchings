-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.PerfectMatchings.JohnsonMatchingBound

theorem wishpool_solution : wishpool_target_prop := by
  intro k f hpos hanti hlog x hx p
  exact D5.S3.Combinatorics.PerfectMatchings.JohnsonMatchingBound.johnson_conjecture_7_1
    k f hpos hanti hlog x hx p
