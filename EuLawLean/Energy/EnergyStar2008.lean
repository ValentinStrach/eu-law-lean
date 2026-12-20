import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 106/2008: Energy Star labelling programme for office equipment

Source: Regulation (EC) No 106/2008 of the European Parliament and of the Council of 15 January
2008 on a Union energy-efficiency labelling programme for office equipment (recast), OJ L 39,
13.2.2008, p. 1, <https://eur-lex.europa.eu/eli/reg/2008/106/oj>, consolidated version
02008R0106-20130326 (as amended by Regulation (EU) No 174/2013), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02008R0106-20130326>) on 18 December 2026.

Checked figures and rules:
* Art. 1: objective, the Energy Star programme under the 2012/2013 Agreement with the United
  States (recorded).
* Art. 2: scope, the office equipment product groups of Annex C to the Agreement.
* Art. 3: three defined terms (Common Logo, programme participants, Common Specifications),
  participants being manufacturers, assemblers, exporters, importers, retailers and other
  bodies registered with the Commission.
* Art. 4: general principles, including voluntary participation and the coexistence of other
  voluntary schemes (recorded).
* Art. 5: registration, authorised by the Commission after verifying that the applicant agreed
  to the Common Logo user guidelines of Annex B.
* Art. 6(1) and (2): for public supply contracts with a value at or above the Art. 7 threshold
  of Directive 2004/18/EC, central government authorities, the Commission and the other Union
  institutions specify energy-efficiency requirements not less demanding than the Common
  Specifications.
* Art. 8: the European Union Energy Star Board, of national representatives and interested
  parties, with balanced participation and market-penetration monitoring.
* Art. 9: each Member State designates national representatives, with powers and coordination
  determined where more than one is designated.
* Art. 10: a work plan with a strategy for the next three years, reviewed at least once a year.
* Art. 11: the preparatory steps before a revision proposal (paragraphs 2 to 5).
* Art. 12: the Common Logo used only for covered products and per Annex B guidelines, false or
  misleading advertising prohibited.
* Art. 13: the evaluation reported at least two years before the expiry of the Agreement.
* Art. 15: Regulation (EC) No 2422/2001 repealed, references read per the Annex correlation
  table.
* Art. 16: entry into force on the 20th day following publication.

Assumptions and readings:
* The procurement threshold comparison is inclusive ("equal to or greater than").
* "Not less demanding" is read as the specified requirement being at least the Common
  Specifications, in basis points.
* No energy-consumption figures are modelled: the Regulation refers to the Agreement.
-/

namespace EuLaw.Energy.EnergyStar2008

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: scope -/

/-- Art. 2: the Regulation applies to the product groups of Annex C to the Agreement. -/
def inScope (productGroupInAnnexC : Bool) : Bool :=
  productGroupInAnnexC

theorem out_of_scope_otherwise : inScope false = false := rfl

/-! ## Art. 3: definitions -/

/-- Art. 3: the three defined terms. -/
inductive DefinedTerm where
  | commonLogo
  | programmeParticipants
  | commonSpecifications
  deriving DecidableEq, Repr

/-- Art. 3: the three definitions (a), (b) and (c). -/
def definedTerms : List DefinedTerm :=
  [.commonLogo, .programmeParticipants, .commonSpecifications]

theorem definedTerms_count : definedTerms.length = 3 := rfl

theorem definedTerms_distinct : definedTerms.eraseDups.length = 3 := by decide

/-- Art. 3(b): the kinds of body named as potential programme participants. -/
inductive ParticipantKind where
  | manufacturer
  | assembler
  | exporter
  | importer
  | retailer
  deriving DecidableEq, Repr

/-- Art. 3(b): the five named kinds, besides other persons or bodies. -/
def namedParticipantKinds : List ParticipantKind :=
  [.manufacturer, .assembler, .exporter, .importer, .retailer]

theorem namedParticipantKinds_count : namedParticipantKinds.length = 5 := rfl

theorem namedParticipantKinds_distinct : namedParticipantKinds.eraseDups.length = 5 := by decide

/-- Art. 3(b): registration with the Commission is what makes a body a participant. -/
def isParticipant (registeredWithCommission : Bool) : Bool :=
  registeredWithCommission

theorem unregistered_not_participant : isParticipant false = false := rfl

/-! ## Art. 5: registration -/

/-- Art. 5(2): the Commission authorises only after verifying Annex B compliance. -/
def mayRegister (commonLogoGuidelinesAccepted : Bool) : Bool :=
  commonLogoGuidelinesAccepted

theorem registration_needs_guidelines : mayRegister false = false := rfl

theorem registration_with_guidelines : mayRegister true = true := rfl

/-! ## Art. 6: public procurement -/

/-- Art. 6: the procurement requirement applies from the Art. 7 threshold, included
("equal to or greater than"). -/
def appliesToContract (value threshold : Nat) : Bool :=
  decide (threshold ≤ value)

theorem at_threshold_applies : appliesToContract 100 100 = true := by decide

theorem below_threshold_not_applies : appliesToContract 99 100 = false := by decide

/-- Art. 6: the specified requirement is not less demanding than the Common Specifications,
both in basis points.
-/
def meetsRequirement (specifiedBp commonBp : Nat) : Bool :=
  decide (commonBp ≤ specifiedBp)

theorem equal_is_enough : meetsRequirement 100 100 = true := by decide

theorem one_below_not_enough : meetsRequirement 99 100 = false := by decide

/-- Art. 6: a more demanding requirement is also allowed. -/
theorem more_demanding_allowed : meetsRequirement 101 100 = true := by decide

/-! ## Art. 8 and Art. 9: the Board and national representatives -/

/-- Art. 8(1): the two groups making up the EUESB. -/
def euesbComposition : List String := ["national representatives", "interested parties"]

theorem euesbComposition_count : euesbComposition.length = 2 := rfl

theorem euesbComposition_distinct : euesbComposition.eraseDups.length = 2 := by decide

/-- Art. 9: coordination is determined where more than one representative is designated. -/
def needsCoordination (representatives : Nat) : Bool :=
  decide (1 < representatives)

theorem single_representative_no_coordination : needsCoordination 1 = false := by decide

theorem two_representatives_coordination : needsCoordination 2 = true := by decide

/-! ## Art. 10: the work plan -/

/-- Art. 10: the strategy covers the subsequent three years. -/
def planHorizonYears : Nat := 3

/-- Art. 10: the work plan is reviewed at least once a year. -/
def reviewIntervalYears : Nat := 1

/-- Art. 10: the annual review falls within the three-year horizon. -/
theorem review_within_horizon : reviewIntervalYears < planHorizonYears := by decide

/-! ## Art. 11: preparatory steps -/

/-- Art. 11: the preparatory steps of paragraphs 2 to 5. -/
inductive PreparationStep where
  | proposalForRevision
  | consultationOnUsProposal
  | euesbConsidersFeasibilityStudies
  | euesbConsidersEcodesignResults
  deriving DecidableEq, Repr

/-- Art. 11: the four steps. -/
def preparationSteps : List PreparationStep :=
  [.proposalForRevision, .consultationOnUsProposal, .euesbConsidersFeasibilityStudies,
   .euesbConsidersEcodesignResults]

theorem preparationSteps_count : preparationSteps.length = 4 := rfl

theorem preparationSteps_distinct : preparationSteps.eraseDups.length = 4 := by decide

/-! ## Art. 12: the Common Logo -/

/-- Art. 12(1): the logo only for covered products and per the guidelines. -/
def mayUseCommonLogo (productCovered guidelinesFollowed : Bool) : Bool :=
  productCovered && guidelinesFollowed

theorem logo_needs_coverage : mayUseCommonLogo false true = false := rfl

theorem logo_needs_guidelines : mayUseCommonLogo true false = false := rfl

theorem logo_when_both : mayUseCommonLogo true true = true := rfl

/-! ## Art. 13: the evaluation -/

/-- Art. 13: the evaluation is reported at least two years before the expiry of the
Agreement. -/
def reviewLeadYears : Nat := 2

theorem review_before_expiry : 0 < reviewLeadYears := by decide

/-! ## Art. 16: entry into force -/

/-- Publication date, from the OJ header ("13.2.2008"). -/
def publicationDate : Date := ⟨2008, 2, 13⟩

/-- Art. 16: entry into force on the 20th day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

/-- Art. 16: entry into force is 20 days after publication, on 4 March 2008 (2008 being a leap
year).
-/
theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Art. 16: the entry date is 4 March 2008. -/
theorem entry_is_march : entryDate.toDays = (⟨2008, 3, 4⟩ : Date).toDays := by
  decide

end EuLaw.Energy.EnergyStar2008
