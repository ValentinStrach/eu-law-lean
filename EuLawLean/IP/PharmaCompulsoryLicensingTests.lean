import EuLawLean.IP.PharmaCompulsoryLicensing

/-!
# Tests: Regulation (EC) No 816/2006

Realistic scenarios checked with `#guard` and `by decide`. Holiday lists other than weekends are
left empty (`[]`) where relevant.
-/

namespace EuLaw.IP.PharmaCompulsoryLicensing.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
  EuLaw.IP.PharmaCompulsoryLicensing

/-- Day number of a date, to compare with computed deadlines. -/
def d (y m dd : Nat) : Nat := Date.toDays ⟨y, m, dd⟩

/-! ## Entry into force and review (Arts. 19 and 20) -/

-- Art. 20: adopted 17 May 2006, published 9 June 2006 (OJ L 157, p. 1), in force 29 June 2006.
#guard adopted == ⟨2006, 5, 17⟩
#guard published == ⟨2006, 6, 9⟩
#guard entryIntoForce == ⟨2006, 6, 29⟩
example : entryIntoForce = ⟨2006, 6, 29⟩ := by decide
example : adopted < published ∧ published < entryIntoForce := by decide
-- Art. 20 with Regulation 1182/71: the 20-day period from 9 June 2006 ends on the same day.
#guard periodEndDate [] published (.days 20) == ⟨2006, 6, 29⟩
example : periodEndDate [] ⟨2006, 6, 9⟩ (.days 20) = ⟨2006, 6, 29⟩ := by decide
-- The OJ citation and the ELI.
#guard publicationRef.cite == "OJ L 157, 9.6.2006, p. 1"
#guard eli .reg 2006 816 == "http://data.europa.eu/eli/reg/2006/816/oj"

-- Art. 19: first report three years after entry into force, then every three years.
#guard firstReviewReport == ⟨2009, 6, 29⟩
#guard reviewReport 2 == ⟨2012, 6, 29⟩
#guard reviewReport 3 == ⟨2015, 6, 29⟩
example : entryIntoForce < reviewReport 1 ∧ reviewReport 1 < reviewReport 2 := by decide
example : reviewTopics.length = 4 := by decide

/-! ## Eligible importing countries (Arts. 4 and 5) -/

-- Art. 4(a): a least-developed country on the UN list.
def ldc : Country :=
  { isLDC := true, isWTOMember := false, notifiedTRIPs := false, isOECDLowIncome := false,
    gnpPerCapitaCents := 0, notifiedCommission := false, declaredNoImportUse := false }
#guard eligibleImportingCountry ldc

-- Art. 4(b): a non-LDC WTO member that notified the Council for TRIPs.
def wtoNotifier : Country :=
  { ldc with isLDC := false, isWTOMember := true, notifiedTRIPs := true }
#guard eligibleImportingCountry wtoNotifier

-- Art. 4 second paragraph: a WTO member that declared it will not use the system is out.
def wtoOptOut : Country := { wtoNotifier with declaredNoImportUse := true }
#guard !eligibleImportingCountry wtoOptOut
example : eligibleImportingCountry wtoOptOut = false := by decide

-- Art. 4(c): a non-WTO OECD low-income country below USD 745 GNP per capita that notified the
-- Commission: 74 499 cents qualifies, 74 500 cents does not.
def nonWtoLow : Country :=
  { isLDC := false, isWTOMember := false, notifiedTRIPs := false, isOECDLowIncome := true,
    gnpPerCapitaCents := 74499, notifiedCommission := true, declaredNoImportUse := false }
#guard eligibleImportingCountry nonWtoLow
#guard !eligibleImportingCountry { nonWtoLow with gnpPerCapitaCents := 74500 }
example : eligibleImportingCountry { nonWtoLow with gnpPerCapitaCents := 74499 } = true := by
  decide
example : eligibleImportingCountry { nonWtoLow with gnpPerCapitaCents := 74500 } = false := by
  decide
-- Art. 4(c): without the notification to the Commission there is no route (c).
#guard !eligibleImportingCountry { nonWtoLow with notifiedCommission := false }

-- Art. 5(b): the non-WTO declaration must serve public health, not industrial or commercial
-- policy, and adopt the paragraph 4 measures of the Decision.
#guard nonWTODeclarationOk true false true
#guard !nonWTODeclarationOk true true true
#guard !nonWTODeclarationOk false false true
-- Art. 5(c): termination for breach needs the views of the Art. 6(3)(f) bodies considered.
#guard mayTerminateForBreach true true
#guard !mayTerminateForBreach true false
#guard !mayTerminateForBreach false true

/-! ## Application, verification and prior negotiation (Arts. 6 to 9 and 11) -/

def goodApp : Application :=
  { applicantDetails := true, productNames := true, amount := 100000, importingCountries := [ldc],
    priorNegotiationEvidence := true, specificRequest := true, multiCountryDisclosed := true,
    waiver := false, quantityOk := true }

-- Art. 6(3): a complete application; Art. 11: it is not refused.
#guard goodApp.complete
#guard !shallRefuse goodApp
example : (!shallRefuse goodApp) = true ↔ goodApp.complete = true := by
  exact grant_iff_complete goodApp

-- Art. 6(3)(f): without the specific request the application is refused (Art. 11).
#guard !({ goodApp with specificRequest := false } : Application).complete
#guard shallRefuse { goodApp with specificRequest := false }
-- Art. 6(3)(d): no importing country, no application.
#guard !({ goodApp with importingCountries := [] } : Application).complete
-- Art. 9: without waiver and without negotiation evidence, incomplete.
#guard !({ goodApp with priorNegotiationEvidence := false } : Application).complete
-- Art. 9(2): the waiver cures the missing negotiation evidence.
#guard ({ goodApp with priorNegotiationEvidence := false, waiver := true } :
  Application).complete

-- Art. 8(2): the quantity bound is exact: 100 of 100 passes, 101 of 100 fails.
#guard quantityWithinNotified 100 100
#guard !quantityWithinNotified 101 100
example : totalWithinNotified (100 + 0) 100 = quantityWithinNotified 100 100 := by
  exact total_eq_requested 100 0 100 rfl

-- Art. 9(1): at least 30 days of unsuccessful prior negotiation, application on day 100.
#guard negotiationEvidenceOk 100 70 true
#guard negotiationEvidenceOk 100 69 true
#guard !negotiationEvidenceOk 100 71 true
#guard !negotiationEvidenceOk 100 99 true
#guard !negotiationEvidenceOk 100 70 false
example : negotiationEvidenceOk 100 70 true = true := by decide
example : negotiationEvidenceOk 100 69 true = true := by decide
example : negotiationEvidenceOk 100 71 true = false := by decide

-- Art. 9(2): waiver grounds remove the requirement; without one it stands.
#guard negotiationEvidenceRequired (some .nationalEmergency) == false
#guard negotiationEvidenceRequired (some .extremeUrgency) == false
#guard negotiationEvidenceRequired (some .publicNonCommercialUse) == false
#guard negotiationEvidenceRequired none

-- Art. 7: the rights-holder is notified without delay and heard before the grant.
#guard rightsHolderHeard true true
#guard !rightsHolderHeard false true

/-! ## Licence conditions and remuneration (Art. 10) -/

def goodTerms : LicenceTerms :=
  { nonExclusive := true, nonAssignable := true, quantityCap := true, durationIndicated := true,
    exportOnly := true, labelled := true, websitePosted := true, importLicenceRequired := true,
    booksAndRecords := true, remuneration := true }

-- Art. 10(1) to (9): all ten conditions fulfilled.
#guard goodTerms.conditionsFulfilled
-- Art. 10(5): dropping the labelling fails the conditions.
#guard !({ goodTerms with labelled := false } : LicenceTerms).conditionsFulfilled
-- Art. 10(9): dropping the remuneration fails the conditions.
#guard !({ goodTerms with remuneration := false } : LicenceTerms).conditionsFulfilled
example : goodTerms.conditionsFulfilled = true := by decide
example : ({ goodTerms with labelled := false } : LicenceTerms).conditionsFulfilled = false := by
  decide

-- Art. 10(5): all four labelling particulars.
def goodLabelling : Labelling :=
  { compulsoryLicenceIndication := true, authorityNameAndReference := true,
    exclusiveExportStatement := true, distinguishingFeaturesToCustoms := true }
#guard goodLabelling.complete
#guard !({ goodLabelling with exclusiveExportStatement := false } : Labelling).complete

-- Art. 10(6): both website items plus the address communicated.
def goodPosting : WebsitePosting :=
  { quantitiesAndCountries := true, distinguishingFeatures := true, addressCommunicated := true }
#guard goodPosting.complete
#guard !({ goodPosting with addressCommunicated := false } : WebsitePosting).complete

-- Art. 10(9)(a): the 4 % cap. A EUR 100 000 total price (10 000 000 cents) caps the remuneration
-- at EUR 4 000 (400 000 cents); one cent more is outside the cap.
#guard withinRemunerationCap 400000 10000000
#guard !withinRemunerationCap 400001 10000000
#guard withinRemunerationCap 4 100
#guard !withinRemunerationCap 5 100
example : withinRemunerationCap 5 100 = false := by decide
example : withinRemunerationCap 400000 10000000 = true ∧ 25 * 400000 ≤ 10000000 := by
  have h : withinRemunerationCap 400000 10000000 = true := by decide
  exact ⟨h, (cap_iff_quarter 400000 10000000).mp h⟩
-- Art. 10(9)(a): the cap implies remuneration ≤ price.
example : ∀ r p : Nat, withinRemunerationCap r p = true → r ≤ p := cap_le_price

-- Art. 12: the six TRIPS notification details.
def goodNotice : TRIPSNotification :=
  { licenseeNameAddress := true, products := true, quantity := true, exportCountries := true,
    duration := true, websiteAddress := true }
#guard goodNotice.complete
#guard !({ goodNotice with websiteAddress := false } : TRIPSNotification).complete

/-! ## Customs prohibition and detention clock (Arts. 13 to 15) -/

-- Art. 13(1): all four procedures prohibited.
#guard importProhibited .releaseForFreeCirculation && importProhibited .reExport &&
  importProhibited .suspensiveProcedure && importProhibited .freeZoneOrFreeWarehouse
example : ∀ p : ImportProcedure, importProhibited p = true := importProhibited_all

-- Art. 13(2): re-export allowed only to a cited importing country.
#guard reExportAllowed ldc [ldc, wtoNotifier]
#guard !reExportAllowed wtoOptOut [ldc, wtoNotifier]

-- Art. 14(1): detention on Monday 5 January 2026. The initial 10-working-day period ends on
-- Monday 19 January 2026; the maximum extension (10 more working days) ends on Monday 2 February
-- 2026, a working day.
#guard initialDetentionEnd [] ⟨2026, 1, 5⟩ == d 2026 1 19
#guard maxDetentionEnd [] ⟨2026, 1, 5⟩ == d 2026 2 2
#guard isWorkingDay [] (maxDetentionEnd [] ⟨2026, 1, 5⟩)
example : initialDetentionEnd [] ⟨2026, 1, 5⟩ ≤ maxDetentionEnd [] ⟨2026, 1, 5⟩ :=
  initial_le_maxDetention [] ⟨2026, 1, 5⟩
example : d 2026 1 5 + 20 ≤ maxDetentionEnd [] ⟨2026, 1, 5⟩ :=
  maxDetention_lower [] ⟨2026, 1, 5⟩
example : isWorkingDay [] (maxDetentionEnd [] ⟨2026, 1, 5⟩) = true := by decide
-- Art. 14(1): release on expiry once the formalities are complied with.
#guard releasedAfterExpiry true
#guard !releasedAfterExpiry false
-- Art. 14(3), (5), (6): seizure reported, release when no violation, expenses on the importer.
#guard seizureReportedToCommission true true true
#guard !seizureReportedToCommission true true false
#guard releasedIfNoViolation false true
#guard !releasedIfNoViolation true true
#guard expensesOnImporter
-- Art. 15: the personal luggage exception needs all three facts.
#guard luggageException true true true
#guard !luggageException false true true

/-! ## Termination and modification (Art. 16) and appeals (Art. 17) -/

-- Art. 16(1): termination only when conditions are disrespected, with the licensee protected.
#guard mayTerminate false true
#guard !mayTerminate true true
#guard !mayTerminate false false
-- Art. 16(2), (3): notification and redirection or disposal.
#guard terminationNotified true
#guard redirectOrDispose true true
#guard !redirectOrDispose false true
-- Art. 16(4): the 25 % additional-quantity threshold. 25 of 100 is within, 26 of 100 is not;
-- with an Art. 9(2) waiver no further negotiation evidence is required at all.
#guard withinAdditionalCap 25 100
#guard !withinAdditionalCap 26 100
#guard furtherNegotiationEvidenceRequired false 26 100
#guard !furtherNegotiationEvidenceRequired false 25 100
#guard !furtherNegotiationEvidenceRequired true 101 100
example : withinAdditionalCap 25 100 = true ∧ withinAdditionalCap 26 100 = false := by
  constructor <;> decide
example : ∀ a o : Nat, withinAdditionalCap a o = true → 4 * a ≤ o :=
  fun a o => (additional_cap_iff a o).mp

-- Art. 17: appeals to the national body with possible suspensory effect.
#guard appealHeardByNationalBody
#guard suspensoryEffectPossible

/-! ## Medicinal product procedures (Art. 18) -/

-- Art. 18(1): both procedure routes exist and are distinct.
#guard ScientificProcedure.unionScientificOpinion ≠ ScientificProcedure.nationalProcedure
-- Art. 18(2): generics of an authorised reference product get the data-protection waiver.
#guard dataProtectionWaived true
#guard !dataProtectionWaived false

/-! ## Union compulsory licence, committee and Northern Ireland (Arts. 18a to 18c) -/

-- Art. 18a(1): one Member State does not trigger the Union licence, two do.
#guard !unionLicenceTrigger ["DE"]
#guard unionLicenceTrigger ["DE", "FR"]
example : unionLicenceTrigger ["DE"] = false := single_member_state_no_union_licence "DE"
example : unionLicenceTrigger ["DE", "FR"] = true := two_member_states_trigger "DE" "FR"

-- Art. 18a(2), (3): a complete application with the Member States specified, derogating from
-- Art. 6(2) multi-country disclosure; Art. 10 conditions fulfilled, whole-Union scope.
#guard unionApplicationComplete goodApp true
#guard unionApplicationComplete { goodApp with multiCountryDisclosed := false } true
#guard !({ goodApp with multiCountryDisclosed := false } : Application).complete
#guard !unionApplicationComplete goodApp false
#guard unionLicenceTermsOk goodTerms true
#guard !unionLicenceTermsOk goodTerms false

-- Art. 18a(4): the mutatis mutandis articles per implementing act.
#guard mutatisMutandisArticles .grant == []
#guard mutatisMutandisArticles .reject == ["Art. 11"]
#guard mutatisMutandisArticles .modify == ["Art. 5(c)", "Art. 16"]
#guard mutatisMutandisArticles .terminate == ["Art. 5(c)", "Art. 16"]

-- Art. 18b: committee name and the no-opinion rule.
#guard committeeName == "Compulsory Licensing Committee"
#guard noOpinionBarsDraft
#guard CommitteeReference.art5Of182_2011 ≠ CommitteeReference.art8WithArt5Of182_2011

-- Art. 18c: the United Kingdom in respect of Northern Ireland is excluded.
#guard ukNorthernIrelandExcluded

end EuLaw.IP.PharmaCompulsoryLicensing.Tests
