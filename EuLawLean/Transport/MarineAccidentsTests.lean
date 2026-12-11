import EuLawLean.Transport.MarineAccidents

/-!
# Directive 2009/18/EC: concrete cases

Ships, places and dates are invented illustrations.
-/

namespace EuLaw.Transport.MarineAccidents.Tests

open EuLaw.Time
open EuLaw.Transport.MarineAccidents

/-! ## Dates (Arts. 20(2), 23, 25 and 26; Directive 2024/3017) -/

#guard inForce2009 = ⟨2009, 6, 17⟩
#guard amendInForce = ⟨2024, 12, 26⟩
#guard versionBinding ⟨2027, 6, 26⟩ = .original
#guard versionBinding ⟨2027, 6, 27⟩ = .amended
#guard versionBinding ⟨2026, 12, 11⟩ = .original

/-! ## Art. 2: scope -/

/-- Art. 2(1)(a), (b): a Maltese bulk carrier grounding in the Greek territorial sea. -/
def greekGrounding : Casualty :=
  { ships := [{}], severity := .verySerious, occurred := ⟨2026, 3, 15⟩,
    zone := .territorialSea, watersOfMemberState := true }

/-- Art. 2(1): a Panamanian ship sinking on the high seas with no Union interest. -/
def panamaHighSeas : Casualty :=
  { ships := [{ flagMemberState := false }], severity := .verySerious, occurred := ⟨2026, 4, 2⟩ }

/-- Art. 2(1)(b): the same Panamanian ship sinking in Italian internal waters. -/
def panamaInGenoa : Casualty :=
  { panamaHighSeas with zone := .internalWaters, watersOfMemberState := true }

/-- Art. 2(1)(c): the Panamanian ship on the high seas, with Union nationals among the dead. -/
def panamaWithInterest : Casualty := { panamaHighSeas with otherSubstantialInterest := true }

/-- Art. 2(1)(b): a casualty in the EEZ of a Member State is not in its territorial sea. -/
def panamaInEEZ : Casualty := { panamaHighSeas with zone := .eez, watersOfMemberState := true }

/-- Art. 2(2)(a): two warships colliding in the Baltic. -/
def warshipCollision : Casualty :=
  { ships := [{ kind := .warship }, { kind := .warship }], severity := .verySerious,
    occurred := ⟨2026, 5, 5⟩, zone := .territorialSea, watersOfMemberState := true }

/-- Art. 2(2): a warship colliding with a merchant ship: not "only" excluded ships. -/
def warshipAndFerry : Casualty :=
  { warshipCollision with ships := [{ kind := .warship }, {}] }

/-- Art. 2(2)(b): a crewed sailing yacht chartered with 20 paying passengers. -/
def charterYacht : Ship :=
  { kind := .pleasureNotInTrade, crewed := true, commercialPassengers := 20 }

/-- Art. 2(2)(b): a private yacht with 6 guests. -/
def privateYacht : Ship := { kind := .pleasureNotInTrade, crewed := true, commercialPassengers := 6 }

/-- Art. 2(2)(c): a Rhine barge on the Rhine. -/
def rhineBarge : Ship := { kind := .inlandWaterway, inInlandWaterways := true }

/-- Art. 2(2)(c): an inland waterway vessel at sea is not excluded. -/
def bargeAtSea : Ship := { kind := .inlandWaterway, inInlandWaterways := false }

#guard greekGrounding.inScope .amended
#guard !panamaHighSeas.inScope .amended
#guard panamaInGenoa.inScope .amended
#guard panamaWithInterest.inScope .amended
#guard !panamaInEEZ.inScope .amended
#guard !warshipCollision.inScope .amended
#guard warshipAndFerry.inScope .amended
#guard !charterYacht.excluded .amended
#guard privateYacht.excluded .amended
#guard rhineBarge.excluded .amended
#guard !bargeAtSea.excluded .amended

/-! ## Art. 5: treatment -/

#guard treatment .amended greekGrounding = .mandatory
#guard treatment .original greekGrounding = .mandatory
#guard treatment .amended panamaInGenoa = .mandatory
#guard treatment .amended panamaHighSeas = .outOfScope
#guard treatment .amended warshipCollision = .outOfScope

-- Art. 5(1)(a), (b): Malta (flag) and Greece (coast) must each ensure an investigation.
#guard mustEnsureInvestigation .amended greekGrounding { flagState := true }
#guard mustEnsureInvestigation .amended greekGrounding { coastalState := true }
#guard !mustEnsureInvestigation .amended greekGrounding {}

/-- Art. 5(2): a 12-metre trawler capsizing off Brittany with loss of life. -/
def bretonTrawler : Casualty :=
  { ships := [{ kind := .fishing, lengthCm := 1200 }], severity := .verySerious,
    occurred := ⟨2027, 12, 31⟩, zone := .territorialSea, watersOfMemberState := true }

/-- Art. 5(1): the trawler run down by a container ship. -/
def trawlerAndBoxship : Casualty :=
  { bretonTrawler with ships := [{ kind := .fishing, lengthCm := 1200 }, {}] }

/-- Art. 5(1): a fishing vessel of exactly 15 metres is not "less than 15 metres". -/
def fifteenMetre : Casualty :=
  { bretonTrawler with ships := [{ kind := .fishing, lengthCm := 1500 }] }

/-- Art. 5(4): a small fishing vessel with a man overboard, not very serious. -/
def trawlerIncident : Casualty := { bretonTrawler with severity := .otherCasualty }

#guard treatment .original bretonTrawler = .outOfScope
#guard treatment .amended bretonTrawler = .preliminaryAssessment
#guard treatment .amended trawlerAndBoxship = .mandatory
#guard treatment .original fifteenMetre = .mandatory
#guard treatment .amended fifteenMetre = .mandatory
#guard treatment .amended trawlerIncident = .discretionary

/-- Original Art. 5(2): a serious engine-room fire on a ro-ro ferry. -/
def ferryFire : Casualty :=
  { ships := [{ roRoOrHighSpeed := true }], severity := .serious, occurred := ⟨2026, 7, 1⟩,
    zone := .internalWaters, watersOfMemberState := true }

#guard treatment .original ferryFire = .preliminaryAssessment
#guard treatment .amended ferryFire = .discretionary

/-! ## Arts. 5(2), 5(8) and 14(2): deadlines -/

#guard startDeadline greekGrounding = ⟨2026, 5, 15⟩
#guard reportDeadline greekGrounding = ⟨2027, 3, 15⟩
-- 31 December 2027 plus two months: 29 February 2028 (leap year).
#guard startDeadline bretonTrawler = ⟨2028, 2, 29⟩
#guard preliminaryDeadline .amended bretonTrawler = some ⟨2028, 2, 29⟩
#guard preliminaryDeadline .original bretonTrawler = none
#guard reportDeadline bretonTrawler = ⟨2028, 12, 31⟩
#guard startedInTime greekGrounding ⟨2026, 5, 15⟩
#guard !startedInTime greekGrounding ⟨2026, 5, 16⟩

/-! ## Art. 14: reports -/

-- Final report of the grounding only in May 2027: an interim report was due by 15 March 2027.
#guard interimRequired .amended greekGrounding (some ⟨2027, 5, 1⟩)
#guard art14_2Met .amended greekGrounding (some ⟨2027, 5, 1⟩) (some ⟨2027, 3, 10⟩)
#guard !art14_2Met .amended greekGrounding (some ⟨2027, 5, 1⟩) none
#guard !interimRequired .amended greekGrounding (some ⟨2027, 2, 1⟩)
-- The ferry fire is not very serious: no interim report under the amended text.
#guard !interimRequired .amended ferryFire none
#guard interimRequired .original ferryFire none
-- Concise reports.
#guard conciseAllowed .amended .serious true
#guard !conciseAllowed .original .serious false
#guard conciseAllowed .original .otherCasualty false
#guard !conciseAllowed .amended .verySerious true
-- Art. 12(3): a third-country-led investigation under the IMO Code, no parallel investigation.
#guard !art14Applies true false
#guard art14Applies true true

/-! ## Art. 3(11): fatal injury -/

#guard fatalInjury ⟨2026, 1, 10⟩ ⟨2026, 2, 9⟩
#guard !fatalInjury ⟨2026, 1, 10⟩ ⟨2026, 2, 10⟩

/-! ## Arts. 7, 8, 9, 11, 17 and 20 -/

#guard launchingState (some "Greece") "Italy" = "Greece"
#guard launchingState none "Italy" = "Italy"
#guard responsibleState "Italy" none = "Italy"
#guard responsibleState "Italy" (some "Malta") = "Malta"

/-- Art. 8(1): an authority within the ministry that also regulates shipping. -/
def ministryUnit : Authority :=
  { impartial := true, permanent := true, adequatelyResourced := true,
    independentOfConflictingParties := false }

#guard !ministryUnit.compliant
#guard { ministryUnit with independentOfConflictingParties := true }.compliant

#guard !disclosureAllowed .statements false true
#guard disclosureAllowed .statements true false
#guard disclosureAllowed .vdrRecordings false true
#guard !disclosureAllowed .vdrRecordings true false

#guard costRule true = .freeOfCharge
#guard costRule false = .reimbursementAgreed

#guard emcipNotificationRequired bretonTrawler
#guard !emcipNotificationRequired trawlerIncident
#guard emcipNotificationRequired ferryFire

#guard objectionPeriodEnd ⟨2025, 3, 31⟩ false = ⟨2025, 5, 31⟩
#guard objectionPeriodEnd ⟨2025, 3, 31⟩ true = ⟨2025, 7, 31⟩

end EuLaw.Transport.MarineAccidents.Tests
