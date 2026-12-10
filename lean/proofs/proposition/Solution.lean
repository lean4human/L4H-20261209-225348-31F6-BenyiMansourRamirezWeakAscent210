-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Combinatorics.WeakAscent.WeakAscentSemiBaxter

open D5.S3.Combinatorics.WeakAscent

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, BenyiMansourRamirez210.weakAvoiders,
    BenyiMansourRamirez210.permAvoiders, BenyiMansourRamirez210.IsWeakAscent,
    BenyiMansourRamirez210.wasc, BenyiMansourRamirez210.Contains210,
    BenyiMansourRamirez210.ContainsV2413, WeakAscentDefs.claim,
    WeakAscentDefs.weakAvoiders, WeakAscentDefs.permAvoiders, WeakAscentDefs.IsWeakAscent,
    WeakAscentDefs.wasc, WeakAscentDefs.Contains210, WeakAscentDefs.ContainsV2413]
    using WeakAscentSemiBaxter.result
