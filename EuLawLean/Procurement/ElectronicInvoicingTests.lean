import EuLawLean.Procurement.ElectronicInvoicing

/-!
# Directive 2014/55/EU: receipt of electronic invoices

The procurement examples use 2026 tables and whole euros net of VAT. The transition
examples instead take an already classified historical award as input. They do not
apply current procurement thresholds retroactively.
-/

namespace EuLaw.Procurement.ElectronicInvoicing.Tests

open EuLaw.Time

/-! ## Art. 1. Scope follows the contract, not the size of an instalment. -/

private def cityServices : Procurement := { type := .services, authority := .subCentral }

-- The award value is exactly at the threshold. A small monthly invoice can qualify.
private def cleaning := publicAward thresholds2026 cityServices 216000 false

#guard cleaning.covered
#guard !(publicAward thresholds2026 cityServices 215999 false).covered
#guard (publicAward thresholds2026 { cityServices with authority := .central } 140000 false).covered

-- An in-house service is excluded even above threshold.
#guard !(publicAward thresholds2026 cityServices 300000
  (InHouse.inHouse .sole [⟨90, 100⟩, ⟨95, 100⟩, ⟨91, 100⟩] .none)).covered

-- A municipal water company procures meter maintenance. A purchase of water itself
-- is excluded under Art. 23(a) of 2014/25, as is an unrelated activity under Art. 19.
private def waterCompany : Utilities.Entity := { majorityCapital := true, activities := [.water] }

private def meters : Utilities.Contract :=
  { purpose := some .water, procurement := cityServices, value := 432000 }

private def waterAward := utilityAward Utilities.utilThresholds2026 waterCompany

#guard (waterAward meters).covered
#guard !(waterAward { meters with value := 431999 }).covered
#guard !(waterAward { meters with purpose := none }).covered
#guard !(waterAward { meters with exposed := true }).covered
private def waterPurchase : Utilities.Contract :=
  { meters with
    procurement := { cityServices with type := .supplies }
    exclusions := [.waterPurchase] }

#guard !(waterAward waterPurchase).covered

-- A parking concession with operating risk and payment by the city to the operator.
-- Pure exploitation without invoiced payment and excluded awards fail independently.
private def parking (payment : Bool) (facts : Concessions.Facts) (estimate : Nat) :=
  concessionAward { kind := .services } facts false Concessions.threshold2026
    estimate estimate payment

private def municipal : Concessions.Facts :=
  { kind := .services, awarder := .contractingAuthority }

#guard (parking true municipal 5404000).covered
#guard !(parking false municipal 5404000).covered
#guard !(parking true municipal 5403999).covered
#guard !(parking true { municipal with exclusiveRightPublic := true } 6000000).covered

-- A sensitive service within Directive 2009/81/EC. The treaty derogation concerns
-- the upstream regime. The invoice-specific exception is tested only after it.
private def secureService : DefenceProcurement.Contract :=
  { subject := .sensitiveWorksServices, type := .services, value := 432000 }

private def sensitive := defenceAward .consolidated secureService

#guard (sensitive {}).covered
#guard (sensitive { declaredSecret := true }).covered
#guard (sensitive { specialMeasuresRequired := true }).covered
#guard (sensitive { noLessIntrusiveMeans := true }).covered
#guard !(sensitive { declaredSecret := true, noLessIntrusiveMeans := true }).covered
#guard !(sensitive { specialMeasuresRequired := true, noLessIntrusiveMeans := true }).covered
#guard !(defenceAward .consolidated { secureService with value := 431999 } {}).covered
#guard !(defenceAward .consolidated { secureService with treatyDerogation := true } {}).covered

/-! ## Arts. 2, 6 and 7. A structured monthly service invoice presented to the city. -/

private def bill : Invoice :=
  { issuer := .awardee
    fromPerformance := true
    format := ⟨true, true, true, true⟩
    groupValid := fun _ => true
    otherSemanticRules := true
    message := .ublInvoice
    syntaxValid := true }

private def city := Recipient.authority .subCentral
private def todayExample : Date := ⟨2026, 12, 1⟩
private def due (i : Invoice) := required cleaning i city none todayExample

#guard due bill
#guard due { bill with issuer := .winningGroup }
#guard due { bill with issuer := .groupMember }
#guard !due { bill with issuer := .subcontractor }
#guard !due { bill with issuer := .other }
#guard !due { bill with fromPerformance := false }
#guard !required .outside bill city none todayExample
#guard !required cleaning bill .other none todayExample
#guard required (waterAward meters) bill (.entity .subCentral) none todayExample
#guard required (parking true municipal 5500000) bill city none todayExample
#guard !required (sensitive { declaredSecret := true, noLessIntrusiveMeans := true })
  bill (.authority .central) none todayExample

-- A scanned PDF alone and a message losing its structure during transmission.
#guard !due { bill with format := ⟨false, false, false, false⟩ }
#guard !due { bill with format := { bill.format with transmittedStructured := false } }
#guard !due { bill with format := { bill.format with receivedStructured := false } }
#guard !due { bill with format := { bill.format with automaticallyProcessable := false } }

-- Art. 6(e), (m). A semantic defect is independent of valid XML and a listed dialect.
#guard !due { bill with groupValid := fun e => e != .payee }
#guard !due { bill with groupValid := fun e => e != .vatBreakdown }
#guard !due { bill with otherSemanticRules := false }
#guard !due { bill with message := .unlisted }
#guard !due { bill with message := .cii16B, syntaxValid := false }
#guard due { bill with message := .cii16B }
#guard due { bill with message := .ublCreditNote }

-- A UBL-only receiving system still fails. The Directive does not require the fourth case.
#guard !supportsList (fun m => m == .ublInvoice || m == .ublCreditNote)
#guard !supportsList (fun m => m == .cii16B || m == .ublInvoice)
#guard supportsList Message.listed
#guard breach cleaning bill city none todayExample true false
#guard breach cleaning bill city none todayExample false false
#guard !breach cleaning bill city none todayExample true true
#guard !breach cleaning { bill with message := .unlisted } city none todayExample false false

/-! ## Arts. 4, 5 and 10. Hypothetical ballots using the common 2026 population table. -/

private def unanimous := EuLaw.Institutions.ballot2026 fun _ => .inFavour
private def opposed := EuLaw.Institutions.ballot2026 fun _ => .against
private def abstentions := EuLaw.Institutions.ballot2026 fun _ => .abstain

#guard formalObjection .memberState true true
#guard formalObjection .europeanParliament true true
#guard !formalObjection .other true true
#guard !formalObjection .memberState true false
#guard examination abstentions == .mayAdopt
#guard objectionResult .notPublished .publish opposed == none
#guard objectionResult .notPublished .withdraw unanimous == none
#guard objectionResult .published .withdraw opposed == none
#guard objectionResult .published .withdraw unanimous == some .notPublished
#guard objectionResult .notPublished .publishWithRestriction unanimous ==
  some .publishedWithRestriction
#guard !objectionFollowUp true true true false
#guard objectionFollowUp true true false false
#guard !revisionAllowed .standard (.directExamination unanimous) true
#guard revisionAllowed .syntaxList (.directExamination unanimous) false
#guard !revisionAllowed .syntaxList (.directExamination opposed) false
#guard revisionAllowed .syntaxList (.request true) false
#guard !revisionAllowed .standard (.request true) false
#guard revisionAllowed .standard (.request true) true

/-! ## Arts. 3, 11, 12 and 13. Publication, ordinary application and optional delay. -/

#guard !readyToPublish true false
#guard !readyToPublish false true
#guard readyToPublish true true
#guard entryIntoForce == ⟨2014, 5, 26⟩
#guard referencePublication == ⟨2017, 10, 17⟩
#guard ordinaryDate == ⟨2019, 4, 18⟩
#guard latestDate == ⟨2020, 4, 18⟩
#guard latestDate.weekday == .saturday

private def delayed := some latestDate
private def ministry := Recipient.authority .central
private def historical (r : Recipient) (p : Option Date) (day : Date) :=
  required .publicContract bill r p day

-- General transposition alone does not activate Art. 7.
#guard !historical ministry none generalDeadline
#guard !historical ministry none ⟨2019, 4, 17⟩
#guard historical ministry delayed ⟨2019, 4, 18⟩
#guard historical .centralPurchasingBody delayed ordinaryDate
#guard historical city none ordinaryDate
#guard !historical city delayed ordinaryDate
#guard !historical city delayed ⟨2020, 4, 17⟩
#guard historical city delayed ⟨2020, 4, 18⟩

-- A public undertaking and a central entity on the utilities route.
#guard !required .utility bill (.entity .subCentral) delayed ordinaryDate
#guard required .utility bill (.entity .central) delayed ordinaryDate
#guard required .utility bill (.entity .subCentral) delayed latestDate

-- An intermediate date is possible. An excessive postponement cannot defeat the cap.
private def autumn : Option Date := some ⟨2019, 10, 1⟩
#guard !historical city autumn ⟨2019, 9, 30⟩
#guard historical city autumn ⟨2019, 10, 1⟩
#guard historical city (some ⟨2021, 1, 1⟩) latestDate
#guard applicationDate city (some generalDeadline) == ordinaryDate

-- Timely legislation with deferred application. Deferral does not relax publication.
private def byNovember : Measures := ⟨⟨2018, 11, 5⟩, ⟨2018, 11, 20⟩, generalDeadline⟩
private def phased : Measures := ⟨⟨2019, 3, 20⟩, ordinaryDate, latestDate⟩

#guard byNovember.generalCompliance true true
#guard !byNovember.generalCompliance false true
#guard !byNovember.generalCompliance true false
#guard !phased.generalCompliance true true
#guard phased.receiptTimely city delayed
#guard !phased.receiptTimely city none
#guard !phased.receiptTimely .centralPurchasingBody delayed
#guard !({ phased with published := ⟨2019, 4, 19⟩ } : Measures).receiptTimely city delayed

-- The review is measured from the maximum date even for States that did not defer.
#guard reviewDeadline == ⟨2023, 4, 18⟩
#guard reviewComplete reviewDeadline true true true true false false
#guard !reviewComplete reviewDeadline true true true true true false
#guard !reviewComplete ⟨2023, 4, 19⟩ true true true true true true

/-! ## Art. 8. Processing does not make every reuse or disclosure lawful. -/

#guard usePermitted true false false false true
#guard !usePermitted true false false false false
#guard usePermitted true true false false false
#guard !usePermitted false true true true true
#guard publicationPermitted true false true true
#guard !publicationPermitted true false true false
#guard !publicationPermitted false true true true

end EuLaw.Procurement.ElectronicInvoicing.Tests
