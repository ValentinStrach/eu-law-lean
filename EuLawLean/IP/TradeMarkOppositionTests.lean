import EuLawLean.IP.TradeMarkOpposition

/-!
# Opposition to an EU mark for notebooks, pens and paper

The goods identifiers below represent adjudicated categories. The earlier right 11 covers
notebooks and pens; right 22 independently protects pens. Dates of receipt are established.
-/

namespace EuLaw.IP.TradeMarkOpposition.Tests

open EuLaw.Time
open EuLaw.IP.TradeMarkOpposition

private def day (m d : Nat) : Date := ⟨2026, m, d⟩
private def filed : Date := day 3 12
private def right (id : Nat) : NoticeRight := ⟨id, some filed, some filed⟩
private def notice : Notice :=
  { published := day 3 4, filed, feePaid := some (day 6 4), commonRequirements := some filed,
    rights := [right 11, right 22] }

/- Art. 5. The three-month period includes 4 June. Even an earlier notice needs a valid fee.
   If a notice is late but its fee timely, the Office retains the fee. -/
#guard notice.admission [] (day 6 3) == .awaiting
#guard notice.admission [] (day 6 4) == .admitted [11,22]
#guard { notice with filed := day 6 4 }.admission [] (day 6 5) == .admitted [11,22]
#guard { notice with filed := day 6 5 }.admission [] (day 6 5) == .inadmissible
#guard { notice with feePaid := none }.admission [] (day 6 5) == .notEntered 0
#guard { notice with feePaid := some (day 6 5) }.admission [] (day 6 5) == .notEntered 32000
#guard { notice with filed := day 3 3 }.filingDay == day 3 5
#guard { notice with filed := day 3 3 }.admission [] (day 6 4) == .admitted [11,22]
#guard noAdmissionCosts .inadmissible true && notifyApplicant .inadmissible
#guard !noAdmissionCosts .inadmissible false && notifyApplicant (.notEntered 32000)
#guard { notice with commonRequirements := some (day 6 5) }.admission [] (day 6 8) == .inadmissible
#guard { notice with rights := [{ right 11 with identifiedAndGrounds := none }, right 22] }.admission []
  (day 6 8) == .admitted [22]

/- Art. 5(4),(5). Compulsory translation: one month after 4 June is Saturday 4 July.
   Subsequent Monday is an Office closure in this example. Ordinary deficiencies have their
   own two-month period after the invitation, unlike absence of a timely ground. -/
#guard { notice with translation := .required (some (day 7 7)) }.admission [day 7 6] (day 7 7) ==
  .admitted [11,22]
#guard { notice with translation := .required (some (day 7 8)) }.admission [day 7 6] (day 7 8) ==
  .inadmissible
-- An incomplete translation eliminates only untranslated rights; the remaining rights proceed.
#guard { notice with
    translation := .incompleteVersion (day 7 3),
    rights := [{right 11 with identifiedAndGrounds := none}, right 22]
  }.admission [] (day 7 6) == .admitted [22]
#guard { notice with rights := [], translation := .incompleteVersion (day 7 3)
  }.admission [] (day 7 3) == .awaiting
#guard { notice with rights := [], translation := .incompleteVersion (day 7 3)
  }.admission [] (day 7 6) == .inadmissible
private def incomplete : Notice :=
  { notice with rights := [{ right 11 with otherParticulars := none }] }
#guard incomplete.admission [] (day 6 8) == .inviteCorrection
private def invited : Notice := { incomplete with invitationForOtherDefects := some (day 6 8) }
#guard invited.admission [] (day 8 9) == .awaiting
#guard invited.admission [] (day 8 10) == .inadmissible
#guard { invited with rights := [{ right 11 with otherParticulars := some (day 8 10) }] }.admission []
  (day 8 10) == .admitted [11]
#guard { invited with rights := [{ right 11 with otherParticulars := some (day 8 11) }] }.admission []
  (day 8 11) == .inadmissible

/- Art. 6. The communication fixes the two-month calendar period. The following day is
   the start of the adversarial phase. Twenty-four months are measured from initial receipt. -/
private def cooling : Cooling := { receipt := day 6 8 }
private def extended : Cooling :=
  { cooling with
    opponentRequest := some (day 8 6), applicantRequest := some (day 8 7),
    extensionGranted := true }
#guard cooling.lastDay == (day 8 8).toDays
#guard cooling.adversarialStart == day 8 9
#guard cooling.earliestSubstantiationEnd [] == (day 10 8).toDays
#guard extended.lastDay == (⟨2028,6,8⟩ : Date).toDays
#guard { extended with applicantRequest := some (day 8 10) }.lastDay == cooling.lastDay
#guard { extended with applicantRequest := none }.lastDay == cooling.lastDay
#guard cooling.event (day 8 8) .applicationWithdrawn == .closedNoCosts 32000
#guard cooling.event (day 8 9) .applicationWithdrawn == .outsideCooling
#guard cooling.event (day 7 15) .allContestedGoodsDeleted == .closedNoCosts 32000
#guard cooling.event (day 7 15) .settlementCommunicated == .closedNoCosts 0
#guard cooling.event (day 7 15) .parallelRefusal == .closedNoCosts 0
#guard cooling.event (day 7 15) (.someContestedGoodsDeleted false) == .inviteOpponent
#guard cooling.event (day 7 15) (.someContestedGoodsDeleted true) == .closedNoCosts 32000

/- Art. 7(2)-(4). The Italian registration is proved by a reference to a recognised
   database. The translation is timely and the registration outlasts the allotted period. -/
private def cert : Document :=
  ⟨some (day 10 1), true, true, false, some (day 10 8)⟩
#guard cert.provesRegistration (day 10 9) (day 10 8)
#guard !cert.provesRegistration (day 10 8) (day 10 8)
#guard !{ cert with recognisedSource := false }.usable (day 10 8)
#guard !{ cert with translation := some (day 10 9) }.usable (day 10 8)

private def sufficient : Evidence := ⟨some (day 9 10), .sufficient, none⟩
private def added : Supplement := ⟨day 11 27, true, true, true⟩
private def supplemented : Evidence := ⟨some (day 9 10), .relevantButInsufficient, some added⟩
private def olderMark : EarlierCase :=
  { id := 11, substantiation := sufficient, registrationStart := some ⟨2020,11,15⟩ }
private def otherMark : EarlierCase := { id := 22, substantiation := sufficient }
private def against (r fromGood toGood : Nat) : Comparison :=
  ⟨r, fromGood, toGood, .marks { signs := .identical, goods := .identical }⟩
private def record : Record :=
  { notice, applicationGoods := [1,2,3], specifiedGoods := some [1,2],
    cases := [olderMark], comparisons := [against 11 1 1, against 11 2 2, against 11 3 3],
    contestedFiling := day 2 2, validPriority := some ⟨2025,11,15⟩,
    adversarialStart := cooling.adversarialStart, substantiationEnd := day 10 8,
    observationsEnd := day 11 20 }

/- Art. 6, EUIPO Guidelines, Part C 6.2.1.1. Withdrawal of the application takes
   priority over examining a notice: on 3 June it was filed and paid; on 5 June
   the applicant withdraws. The Office never needs to send a finding of admissibility. -/
private def paidOnThird : Notice := { notice with filed := day 6 3, feePaid := some (day 6 3) }
private def withdrawn : Record :=
  { record with notice := paidOnThird, closureEvent := some (day 6 5, .applicationWithdrawn) }
#guard withdrawn.decide [] (day 6 5) == .early (.closedNoCosts 32000)
#guard { withdrawn with cooling := some cooling }.decide [] (day 6 5) == .early (.closedNoCosts 32000)
#guard { withdrawn with notice.rights := [] }.decide [] (day 6 5) == .early (.closedNoCosts 32000)
#guard { withdrawn with closureEvent := some (day 6 5, .allContestedGoodsDeleted) }.decide [] (day 6 5) ==
  .early (.closedNoCosts 32000)
#guard paidOnThird.earlyEvent [] none (day 6 5) (.someContestedGoodsDeleted false) == .assessAdmissionAndInviteOpponent
#guard paidOnThird.earlyEvent [] (some cooling) (day 7 1) (.someContestedGoodsDeleted false) == .inviteOpponent
#guard paidOnThird.earlyEvent [] none (day 6 5) .oppositionWithdrawnWithoutRestriction == .closedNoCosts 0
#guard { paidOnThird with feePaid := none }.earlyEvent [] none (day 6 5) .applicationWithdrawn == .outsideCooling
#guard paidOnThird.earlyEvent [] (some cooling) (day 8 9) .applicationWithdrawn == .outsideCooling
-- Even without a preliminary communication in the record, an established adversarial
-- start prevents using the early refund after that date.
#guard { withdrawn with closureEvent := some (day 8 9, .applicationWithdrawn) }.decide [] (day 8 9) ==
  .closedAfterCooling
#guard { withdrawn with closureEvent := some (day 8 9, .someContestedGoodsDeleted false)
  }.decide [] (day 8 9) == .inviteAfterRestriction

/- Arts. 7 and 8. No default judgment when the applicant says nothing. A substantively
   insufficient file differs from an inadmissible notice. A first, wholly late exhibit
   cannot rescue an otherwise empty file. -/
#guard record.decide [] (day 10 7) == .awaitEvidence
#guard { record with substantiationEnd := day 10 7 }.decide [] (day 12 11) == .invalidSchedule
#guard record.decide [] (day 11 19) == .awaitEvidence
#guard record.decide [] (day 11 20) == .refuseGoods [1,2]
#guard { record with comparisons := [] }.decide [] (day 11 20) == .rejectAsUnfounded
#guard { record with notice.feePaid := none }.decide [] (day 11 20) == .admission (.notEntered 0)
#guard { record with cases := [{ olderMark with substantiation := {} }] }.decide [] (day 10 8) ==
  .rejectAsUnfounded
#guard { record with cases := [{ olderMark with substantiation := supplemented }] }.decide [] (day 11 26) ==
  .rejectAsUnfounded
#guard { record with cases := [{ olderMark with substantiation := supplemented }] }.decide [] (day 11 27) ==
  .refuseGoods [1,2]
#guard !{ supplemented with filed := none }.sufficient (day 10 8) (day 12 11)
#guard !{ supplemented with supplement := some { added with sameRequirement := false }
  }.sufficient (day 10 8) (day 12 11)
#guard !{ supplemented with supplement := some { added with admittedByOffice := false }
  }.sufficient (day 10 8) (day 12 11)

/- C-337/22 P and T-551/24. Registration was proved before the substantiation deadline,
   but the sole right's definitive loss of protection takes effect on the decision day. -/
private def expires : EarlierCase := { olderMark with ceasedOn := some (day 11 21) }
private def finite : Record := { record with notice.rights := [right 11], cases := [expires] }
#guard finite.decide [] (day 11 20) == .refuseGoods [1,2]
#guard finite.decide [] (day 11 21) == .closedNoSurvivingRight
#guard { record with cases := [expires, otherMark], comparisons := [against 11 1 1, against 22 2 2]
  }.decide [] (day 11 21) == .refuseGoods [2]

/- Art. 10. The five-year requirement is reached exactly at the priority date.
   The applicant files the unconditional separate request on its last day. Dated
   invoices and catalogues establish genuine use for notebooks but not pens. -/
private def request : ProofRequest := ⟨day 11 20, true, true⟩
private def invoices : GoodsProof :=
  { earlierGood := 1, file := sufficient, indications := some ⟨true,true,true,true⟩,
    acts := [{date := ⟨2020,11,15⟩, goods := 1}] }
private def challenged : EarlierCase :=
  { olderMark with useRequest := some request, proofDeadline := some (day 12 11), proofs := [invoices] }
private def challenge : Record := { record with cases := [challenged] }

#guard record.reference == (⟨2025,11,15⟩ : Date)
#guard request.inTime notice.filingDay (day 11 20)
#guard { request with filed := day 7 1 }.inTime notice.filingDay (day 11 20)
#guard !{ request with separateDocument := false }.inTime notice.filingDay (day 11 20)
#guard !{ request with unconditional := false }.inTime notice.filingDay (day 11 20)
#guard !{ request with filed := day 11 21 }.inTime notice.filingDay (day 11 20)
#guard challenge.decide [] (day 12 10) == .awaitEvidence
#guard { challenge with cases := [{ challenged with proofDeadline := none }] }.decide [] (day 12 11) ==
  .awaitEvidence
#guard challenge.decide [] (day 12 11) == .refuseGoods [1]
-- Another substantiated earlier right suffices for all challenged goods, even while
-- proof is still outstanding on the first. The comparison must rely on the other right.
private def independentRights : Record :=
  { challenge with
    cases := [{ challenged with proofDeadline := none }, otherMark],
    comparisons := [against 22 1 1, against 22 1 2] }
#guard independentRights.decide [] (day 11 20) == .awaitEvidence
#guard { independentRights with decideOnSufficientRights := true }.decide [] (day 11 20) == .refuseGoods [1,2]
#guard { independentRights with decideOnSufficientRights := true, comparisons := [against 22 1 1]
  }.decide [] (day 11 20) == .awaitEvidence
#guard { challenge with cases := [{ challenged with proofDeadline := some (day 11 19) }] }.decide []
  (day 12 11) == .invalidSchedule
#guard { challenge with cases := [{ challenged with proofs := [] }] }.decide [] (day 12 11) ==
  .rejectAsUnfounded
#guard { challenge with cases := [{ challenged with proofs := [], registrationStart := some ⟨2020,11,16⟩ }] }.decide []
  (day 12 11) == .refuseGoods [1,2]
#guard { challenge with cases := [{ challenged with proofs := [], useRequest := some {request with unconditional := false} }] }.decide []
  (day 12 11) == .refuseGoods [1,2]
#guard !{ invoices with indications := some ⟨true,true,false,true⟩ }.shown (day 12 11) (day 12 11)
  ⟨2020,11,15⟩ ⟨2025,11,15⟩
#guard !{ invoices with acts := [{date := ⟨2025,11,15⟩, goods := 1}] }.shown (day 12 11) (day 12 11)
  ⟨2020,11,15⟩ ⟨2025,11,15⟩
#guard { invoices with indications := none, acts := [], reasons := true }.shown (day 12 11) (day 12 11)
  ⟨2020,11,15⟩ ⟨2025,11,15⟩
#guard { challenge with
    cases := [{challenged with proofs := []}, otherMark], comparisons := [against 11 1 1, against 22 2 2]
  }.decide [] (day 12 11) == .refuseGoods [2]

/- Art. 10(7). Only a discretionary supplement to timely relevant material can show use.
   The same late invoices cannot be used before filing or if the Office refused admission. -/
private def addInvoices : GoodsProof :=
  { invoices with
    file := { filed := some (day 12 10), weight := .relevantButInsufficient,
              supplement := some ⟨day 12 15, true, true, true⟩ },
    acts := [], additionalActs := invoices.acts }
private def invoiceCase (p : GoodsProof) : Record :=
  { challenge with cases := [{ challenged with proofs := [p] }] }
#guard (invoiceCase addInvoices).decide [] (day 12 14) == .rejectAsUnfounded
#guard (invoiceCase addInvoices).decide [] (day 12 15) == .refuseGoods [1]
#guard (invoiceCase { addInvoices with file.supplement := some ⟨day 12 15,true,false,true⟩
  }).decide [] (day 12 15) == .rejectAsUnfounded

/- Art. 9(3)-(4). EUR 160 only on final refusal of the whole application and only
   for an opposition suspended before commencement of its own adversarial phase. -/
#guard parallelRefund (day 8 8) (day 8 9) (day 11 20) (day 11 19) == none
#guard parallelRefund (day 8 8) (day 8 9) (day 11 20) (day 11 20) == some 16000
#guard parallelRefund (day 8 9) (day 8 9) (day 11 20) (day 11 20) == some 0

/- Arts. 80-82. One case can use the former notice, evidentiary or suspension rules
   and the newer proof-request rules. Old notice alone does not freeze the whole file. -/
private def history : History :=
  ⟨⟨2017,9,29⟩, ⟨2017,10,1⟩, ⟨2017,9,30⟩, ⟨2017,10,2⟩, ⟨2017,9,28⟩⟩
#guard entry == (⟨2018,5,14⟩ : Date)
#guard !predecessorRepealed ⟨2018,5,13⟩ && predecessorRepealed entry
#guard history.regime ⟨2018,5,13⟩ .proofRequest == .beforeEntry
#guard history.regime entry .notice == .formerRules
#guard history.regime entry .substantiationAndExamination == .current
#guard history.regime entry .suspension == .formerRules
#guard history.regime entry .proofRequest == .current
#guard history.regime entry .timeLimit == .formerRules
#guard history.regime entry .proofRequest != history.regime entry .suspension
private def historic : Record :=
  { record with
    notice.published := ⟨2017,9,1⟩, notice.filed := ⟨2017,9,29⟩,
    formerAdmission := some (.admitted [11]) }
#guard historic.decide [] (day 12 11) == .refuseGoods [1,2]
#guard { historic with formerAdmission := none }.decide [] (day 12 11) == .admission .outsideCurrentRules
#guard { historic with adversarialStart := ⟨2017,9,30⟩ }.decide [] (day 12 11) == .formerProcedure

end EuLaw.IP.TradeMarkOpposition.Tests
