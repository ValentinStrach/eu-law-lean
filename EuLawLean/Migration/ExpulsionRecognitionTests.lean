import EuLawLean.Migration.ExpulsionRecognition

/-!
# Directive 2001/40/EC (mutual recognition of expulsion decisions): tests

Invented but realistic cases checked with `#guard`: the grounds of Art. 3(1), the exclusion of
family members of mobile Union citizens, consultation of the permit-issuing State, the
enforcement procedure of Art. 6, and compensation under Art. 7 and Decision 2004/191.
-/

namespace EuLaw.Migration.ExpulsionRecognition.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Migration.ExpulsionRecognition

/-! ## Dates (Arts. 7, 8, 9; Decision 2004/191, Art. 5) -/

#guard entryIntoForceDate == ⟨2001, 6, 2⟩
#guard transposedInTime ⟨2002, 12, 2⟩ && !transposedInTime ⟨2002, 12, 3⟩
#guard !art7Timely ⟨2002, 12, 2⟩ && art7Timely ⟨2002, 12, 1⟩
#guard !art7Timely decisionAdopted
#guard decisionEffective == ⟨2004, 2, 28⟩

/-! ## Recitals 6 to 8 and Decision 2004/191, recitals 6 to 9 -/

#guard positionAtAdoption .unitedKingdom == .optedIn
#guard positionAtAdoption .denmark == .notBoundMayTranspose
#guard positionAtAdoption .ireland == .notStated
#guard positionAtAdoption .norway == .schengenAssociated
#guard decisionPosition .ireland == .notBound
#guard decisionPosition .unitedKingdom == .boundExceptSchengenArt24

/-! ## Art. 3(1)(a), first indent: conviction -/

-- A Moroccan national convicted in Spain of theft punishable by up to three years, expelled
-- as a present threat, now found in France.
def theft : Decision := { basis := .conviction true 36, threatBased := true }
#guard art3Case theft == some .a1
#guard recognisable {} "ES" "FR" theft

-- Exactly one year qualifies; a minor offence punishable by six months does not.
#guard art3Case { basis := .conviction true 12, threatBased := true } == some .a1
#guard art3Case { basis := .conviction true 11, threatBased := true } == none
#guard art3Case { basis := .conviction true 6, threatBased := true } == none

-- A conviction in a third country is not the first indent.
#guard art3Case { basis := .conviction false 60, threatBased := true } == none

-- The conviction alone, without a decision based on a serious and present threat: outside.
#guard art3Case { basis := .conviction true 60, threatBased := false } == none

/-! ## Art. 3(1)(a), second indent, and Art. 3(1)(b) -/

def terrorPlot : Decision := { basis := .seriousGrounds, threatBased := true }
#guard art3Case terrorPlot == some .a2
#guard art3Case { basis := .seriousGrounds } == none

-- An overstayer with an expired visa: point (b), no threat needed.
def overstay : Decision := { basis := .entryOrResidence }
#guard art3Case overstay == some .b
#guard recognisable {} "IT" "AT" overstay

-- Unrelated basis (e.g. a decision for reasons not listed in Art. 3(1)).
#guard art3Case { basis := .other, threatBased := true } == none

/-! ## Arts. 1, 2, last subparagraph of Art. 3(1): exclusions -/

#guard !recognisable {} "ES" "ES" theft
#guard !recognisable { thirdCountryNational := false } "ES" "FR" theft
#guard !recognisable { familyMemberOfMobileCitizen := true } "ES" "FR" theft
#guard !recognisable { presentInEnforcingState := false } "ES" "FR" theft
#guard !recognisable {} "ES" "FR" { theft with rescindedOrSuspended := true }
#guard !recognisable {} "ES" "FR" { theft with administrativeAuthority := false }

-- Art. 1(3) with Art. 2(2) of Directive 2004/38: spouse, child of 25 not dependent, sibling.
def spouse : EuLaw.Citizenship.FamilyMembers.Person := { relation := .spouse }
def adultChild : EuLaw.Citizenship.FamilyMembers.Person := { relation := .descendant, age := 25 }
def sibling : EuLaw.Citizenship.FamilyMembers.Person := { relation := .otherRelative }
#guard art1_3Excluded spouse true
#guard !art1_3Excluded spouse false
#guard !art1_3Excluded adultChild true
#guard !art1_3Excluded sibling true

/-! ## Art. 3(1)(a), second subparagraph: residence permits -/

def permitFromBE : Person := { permitIssuer := some "BE" }
#guard toConsult permitFromBE "ES" "FR" theft == ["ES", "BE"]
#guard toConsult { permitIssuer := some "FR" } "ES" "FR" theft == ["ES"]
#guard toConsult { permitIssuer := some "ES" } "ES" "FR" theft == ["ES"]
#guard toConsult {} "ES" "FR" theft == []
#guard toConsult permitFromBE "IT" "FR" overstay == []
#guard permitWithdrawalAllowed theft true && !permitWithdrawalAllowed theft false
#guard !permitWithdrawalAllowed overstay true

/-! ## Arts. 1(2), 3(2), 3(3), 4, 5, 6: enforcement -/

#guard governingLaw "ES" "FR" == "FR"
#guard enforcementAllowed {} "ES" "FR" theft {}
#guard !enforcementAllowed {} "ES" "FR" theft { noConflictFound := false }
#guard !enforcementAllowed {} "ES" "FR" theft { enforceabilityCertified := false }
#guard !enforcementAllowed {} "ES" "FR" theft { dublinOrReadmissionConflict := true }
#guard !enforcementAllowed {} "ES" "FR" theft { remedyAvailable := false }
#guard !enforcementAllowed {} "ES" "FR" theft { humanRightsRespected := false }
#guard Timeline.inOrder ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩, some ⟨2026, 3, 10⟩⟩
#guard !Timeline.inOrder ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩, none⟩
#guard !Timeline.inOrder ⟨⟨2026, 3, 10⟩, ⟨2026, 3, 9⟩, some ⟨2026, 3, 10⟩⟩
#guard dataUseAllowed .directive && !dataUseAllowed .other

/-! ## C-448/19: a long-term resident in Spain -/

-- Within the first indent, but Art. 12 of Directive 2003/109 still requires an individual
-- assessment of an actual and sufficiently serious threat.
#guard art3Case { basis := .conviction true 13, threatBased := true } == some .a1
#guard !EuLaw.Migration.LongTermResidents.expulsionAllowed .publicPolicy false
#guard EuLaw.Migration.LongTermResidents.expulsionAllowed .publicPolicy true

/-! ## Art. 7 and Decision 2004/191: compensation -/

#guard compensationDue false && !compensationDue true

-- Removal from France to Lagos for Spain: flight EUR 820 against an IATA tariff of EUR 750,
-- three escorts (no agreement), per diem EUR 120 and hotel EUR 90 each, 100 days of detention
-- at EUR 80 from 1 March 2026, visa EUR 60, emergency doctor EUR 150.
def removal : Costs :=
  { flightActual := 82000, flightIATA := 75000, administrative := 6000,
    perDiemPerEscort := 12000, accommodationPerEscort := 9000, escorts := 3,
    returneeDailyRate := 8000, stayStart := ⟨2026, 3, 1⟩, stayEnd := ⟨2026, 6, 9⟩,
    medical := 15000 }
#guard escortsCounted removal == 2
#guard stayDays removal == 100
#guard stayCapDays ⟨2026, 3, 1⟩ == 92
#guard returneeDaysCounted removal == 92
-- 75000 + 6000 + 2 * 21000 + 92 * 8000 + 15000 = 874000
#guard reimbursable removal == 874000
#guard reimbursable { removal with moreEscortsAgreed := true, longerStayAgreed := true } == 959000
-- Train journey: actual EUR 140, second class fare EUR 95.
#guard reimbursable { surfaceActual := 14000, surfaceSecondClass := 9500 } == 9500

-- Art. 3(2): decision issued before 28 February 2004, or more than four years old.
#guard !claimAdmissible ⟨2004, 2, 27⟩ ⟨2004, 6, 1⟩
#guard claimAdmissible ⟨2004, 2, 28⟩ ⟨2004, 6, 1⟩
#guard claimAdmissible ⟨2022, 3, 15⟩ ⟨2026, 3, 15⟩
#guard !claimAdmissible ⟨2022, 3, 15⟩ ⟨2026, 3, 16⟩

-- Art. 3(3): enforcement on 9 June 2026; one year ends on Wednesday 9 June 2027.
#guard !mayReject [] ⟨2026, 6, 9⟩ ⟨2027, 6, 9⟩
#guard mayReject [] ⟨2026, 6, 9⟩ ⟨2027, 6, 10⟩

-- Art. 3(5) and (6): request received Friday 13 March 2026: reply by Monday 15 June 2026
-- (13 June 2026 is a Saturday); accepted 15 June 2026: payment by Tuesday 15 September 2026.
#guard replyDeadline [] ⟨2026, 3, 13⟩ == ⟨2026, 6, 15⟩
#guard paymentDeadline [] ⟨2026, 6, 15⟩ == ⟨2026, 9, 15⟩

end EuLaw.Migration.ExpulsionRecognition.Tests
