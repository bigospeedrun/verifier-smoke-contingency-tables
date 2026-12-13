-- Changed by Big O Speedrun on 2026-12-13 for a verifier smoke fixture; see FIXTURE.md.
import Submission.OAI.Combinatorics.ContingencyTables.Sampling.PhysicalLargeProfiles
import Submission.OAI.Combinatorics.ContingencyTables.Transport.CompletionCounts
import Submission.ContingencyTablesStatement

namespace OAI

/-! # The first paper's supported assignments are its physical large choices -/

namespace ContingencyTables.FirstPaperProfiles

open scoped BigOperators Classical
open LargePairEnumeration PhysicalLargeProfiles CompletionCounts

variable {I J : Type*}




variable [Fintype I] [Fintype J]


end ContingencyTables.FirstPaperProfiles

end OAI
