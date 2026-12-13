-- Changed by Big O Speedrun on 2026-12-13 for a verifier smoke fixture; see FIXTURE.md.
import Submission.OAI.Combinatorics.ContingencyTables.Sampling.PhysicalRepairGraph
import Submission.OAI.Combinatorics.ContingencyTables.Transport.FiniteExchangeDegree
import Submission.OAI.Combinatorics.ContingencyTables.Transport.FiniteRepairDegree
import Submission.ContingencyTablesStatement

namespace OAI

/-! # The manuscript's finite neighbor bound on the physical small graph -/

namespace ContingencyTables.SmallGraphProfiles

open scoped Classical
open SmallContextCoordinates SmallContextFibres PhysicalCompletionFibres FirstPaperProfiles
open CompletionCounts SmallContextEnumeration RowMajorEnumeration IntegerWeightedTransport

universe u

variable {I J : Type u} [Fintype I] [Fintype J] [LinearOrder I] [LinearOrder J]




end ContingencyTables.SmallGraphProfiles

end OAI
