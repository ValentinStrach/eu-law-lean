import EuLawLean.Statistics.NACERev1

/-! Tests for Regulation (EEC) No 3037/90 on NACE Rev. 1. -/

namespace EuLaw.Statistics.NACERev1

open EuLaw.Time

-- Art. 2: levels and codes.
#guard levels.length == 5
#guard codeLength .section == 1
#guard codeLength .class == 4
#guard codeKind .subsection == .letters
#guard codeKind .division == .digits

-- Art. 1: purpose and scope.
#guard statisticalOnly "statistics" == true
#guard statisticalOnly "taxation" == false
#guard obligesCollection "France" == false

-- Art. 4: aggregation.
#guard maySubdivide true == false
#guard maySubdivide false == true
#guard authorisationReviewed 1 == true

-- Arts. 6 to 9: Commission and committee.
#guard afterConsultation true == true
#guard chairedByCommission == true
#guard committeeMatters.length == 2

-- Art. 11: transition.
#guard withinTransition ⟨1993, 1, 1⟩ == true
#guard withinTransition ⟨1995, 1, 1⟩ == false

end EuLaw.Statistics.NACERev1
