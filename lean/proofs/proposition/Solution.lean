-- trureturing-ref: d3d64fcabef9ec7557ee5adaadd879db909158e6
import Target
import D5.S3.Combinatorics.ArithmeticRamsey.GaiserZavhorodkoConsecutive

theorem wishpool_solution : wishpool_target_prop := by
  intro ℓ hℓ
  simpa only [GaiserZavhorodko.HasRed, GaiserZavhorodko.InColour] using
    (GaiserZavhorodko.exactEndpointConsecutive hℓ)
