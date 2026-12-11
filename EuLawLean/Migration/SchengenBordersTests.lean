import EuLawLean.Migration.SchengenBorders

/-!
# Regulation (EU) 2016/399: tests

Invented but realistic travellers and border control plans, checked with `#guard`.
-/

namespace EuLaw.Migration.SchengenBorders.Tests

open EuLaw.Time EuLaw.Migration.SchengenBorders

/-! ## Art. 6(1) and 6(2): the 90/180-day rule -/

-- A single stay of 90 days (1 January to 31 March 2026) is lawful; one more day is not.
#guard compliant ninetyDays
#guard !compliant [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 4, 1⟩ }]
#guard (ninetyDays.map Stay.length).sum == 90

-- On 29 June 2026 the window still reaches back to 1 January; on 30 June one day is free again.
#guard daysInWindow ninetyDays ⟨2026, 6, 29⟩ == 90
#guard remainingDays ninetyDays ⟨2026, 6, 29⟩ == 0
#guard remainingDays ninetyDays ⟨2026, 6, 30⟩ == 1

-- Counterexample: 90 days, ten days abroad, then ten more days: the 91st day falls on 10 April.
#guard shortStays.all (fun s => s.length ≤ 90)
#guard !compliant shortStays
#guard daysInWindow shortStays ⟨2026, 4, 10⟩ == 91

/-- Art. 6(1): a consultant alternating 30 days in and about 30 days out stays within the rule
    all year. -/
def alternating : List Stay :=
  [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 1, 30⟩ },
   { entryDate := ⟨2026, 3, 1⟩, exitDate := ⟨2026, 3, 30⟩ },
   { entryDate := ⟨2026, 5, 1⟩, exitDate := ⟨2026, 5, 30⟩ },
   { entryDate := ⟨2026, 7, 1⟩, exitDate := ⟨2026, 7, 30⟩ },
   { entryDate := ⟨2026, 9, 1⟩, exitDate := ⟨2026, 9, 30⟩ },
   { entryDate := ⟨2026, 11, 1⟩, exitDate := ⟨2026, 11, 30⟩ }]

#guard compliant alternating
#guard daysInWindow alternating ⟨2026, 5, 30⟩ == 90
#guard daysInWindow alternating ⟨2026, 11, 30⟩ == 90

/-- Art. 6(1): staying until 31 January instead breaks the rule on 30 May. -/
def alternatingLong : List Stay :=
  { entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 1, 31⟩ } :: alternating.tail

#guard !compliant alternatingLong
#guard daysInWindow alternatingLong ⟨2026, 5, 30⟩ == 91

/-- Art. 6(2): a year under a residence permit does not count; the short stay after it is
    lawful. -/
def formerResident : List Stay :=
  [{ entryDate := ⟨2025, 9, 1⟩, exitDate := ⟨2026, 8, 31⟩, underPermit := true },
   { entryDate := ⟨2026, 9, 1⟩, exitDate := ⟨2026, 11, 29⟩ }]

#guard compliant formerResident
#guard daysInWindow formerResident ⟨2026, 11, 29⟩ == 90

/-! ## Art. 6(1): entry conditions; Art. 14: refusal -/

/-- Art. 6(1): a visa-required tourist with a recent passport and a visa. -/
def tourist : Applicant :=
  { entry := ⟨2026, 7, 1⟩, departure := ⟨2026, 7, 20⟩, documentExpiry := some ⟨2030, 5, 1⟩,
    documentIssued := ⟨2020, 5, 2⟩, visaRequired := true, validVisa := true }

#guard meetsConditions tourist
#guard entryDecision tourist none == .admitted

/-- Art. 6(1)(a)(ii): a passport issued on 30 June 2016 is more than ten years old on 1 July
    2026. -/
def oldPassport : Applicant := { tourist with documentIssued := ⟨2016, 6, 30⟩ }
#guard refusalGrounds oldPassport == [.noValidDocument]
#guard entryDecision oldPassport none == .refused [.noValidDocument]

/-- Art. 6(1)(a)(i): valid until 20 October 2026, three months after departure: enough. -/
def tightPassport : Applicant := { tourist with documentExpiry := some ⟨2026, 10, 20⟩ }
#guard meetsConditions tightPassport
/-- Art. 6(1)(a)(i): one day short. -/
def shortPassport : Applicant := { tourist with documentExpiry := some ⟨2026, 10, 19⟩ }
#guard refusalGrounds shortPassport == [.noValidDocument]
/-- Art. 6(1)(a)(i): the same, waived in a justified case of emergency. -/
def emergencyTraveller : Applicant := { shortPassport with emergencyWaiver := true }
#guard meetsConditions emergencyTraveller

/-- Art. 6(1) and Annex V, Part B (F): back on 10 April 2026 after 90 days from 1 January. -/
def returning : Applicant :=
  { tourist with entry := ⟨2026, 4, 10⟩, departure := ⟨2026, 4, 19⟩, history := ninetyDays }
#guard refusalGrounds returning == [.alreadyStayed90]
#guard RefusalGround.alreadyStayed90.letter == some 'F'

/-- Art. 6(1): arriving on 30 June 2026 instead, one day of the earlier stay has left the
    window. -/
def returningLater : Applicant :=
  { returning with entry := ⟨2026, 6, 30⟩, departure := ⟨2026, 6, 30⟩ }
#guard meetsConditions returningLater

/-- Art. 6(1) and Annex V, Part B (F): a 100-day overstay in 2019 does not bar a short trip
    in 2026, whose 180-day periods do not reach back to 2019. -/
def pastOverstayer : Applicant :=
  { tourist with history := [{ entryDate := ⟨2019, 3, 1⟩, exitDate := ⟨2019, 6, 8⟩ }] }
#guard !compliant pastOverstayer.history
#guard meetsConditions pastOverstayer

/-- Art. 6(5)(b): a traveller without a visa, who gets one at the border. -/
def noVisa : Applicant := { tourist with validVisa := false, visaIssuedAtBorder := true }
#guard refusalGrounds noVisa == [.noValidVisa]
#guard entryDecision noVisa (some .visaAtBorder) == .admittedByDerogation .visaAtBorder
/-- Art. 6(5)(b): the visa at the border cannot cure missing means (Art. 6(1)(c)). -/
def noVisaNoMeans : Applicant := { noVisa with sufficientMeans := false }
#guard entryDecision noVisaNoMeans (some .visaAtBorder) == .refused [.noValidVisa, .noMeans]
-- Art. 6(5)(c): humanitarian grounds.
#guard entryDecision noVisaNoMeans (some .humanitarian) == .admittedByDerogation .humanitarian

/-- Art. 6(5)(a): a residence permit holder without means transits home. -/
def permitHolder : Applicant :=
  { tourist with validVisa := false, permitOrLongStayVisa := true, sufficientMeans := false }
#guard refusalGrounds permitHolder == [.noMeans]
#guard entryDecision permitHolder (some .transit) == .admittedByDerogation .transit
-- Not with a national alert.
#guard entryDecision { permitHolder with nationalAlert := true } (some .transit) ==
  .refused [.noMeans, .alert]

/-- Art. 6(1)(d) and (e): SIS alert and threat. -/
def flagged : Applicant := { tourist with sisAlert := true, threat := true }
#guard refusalGrounds flagged == [.alert, .threat]
/-- Art. 6(1)(f): no biometric data. -/
def noBiometrics : Applicant := { tourist with biometricsProvided := false }
#guard refusalGrounds noBiometrics == [.noBiometrics]
#guard RefusalGround.noBiometrics.letter == none

-- Art. 14(2) and (3): immediate effect, appeal without suspensive effect.
#guard refusalEffects.immediate && !refusalEffects.suspensive && refusalEffects.standardForm

/-! ## EES: phases, registration, stamping -/

#guard phase ⟨2025, 10, 11⟩ == .beforeEES
#guard phase ⟨2025, 10, 12⟩ == .progressive
#guard phase ⟨2026, 4, 9⟩ == .progressive
#guard phase ⟨2026, 4, 10⟩ == .transitional
#guard phase ⟨2026, 10, 6⟩ == .transitional
#guard phase ⟨2026, 10, 7⟩ == .full
#guard stampsChecked (phase ⟨2026, 6, 1⟩)
#guard !stampsChecked (phase ⟨2026, 12, 11⟩)

#guard eesRegistered .shortStay && eesRegistered .unionFamilyNoCard
#guard !eesRegistered .unionFamilyWithCard && !eesRegistered .longStayVisa

#guard stamping .beforeEES true .shortStay == none
#guard stamping .progressive true .shortStay == some .mandatory
#guard stamping .progressive true .unionFamilyWithCard == some .noStamp
#guard stamping .full true .shortStay == some .noStamp
#guard stamping .full true .residencePermit == some .optional
#guard stamping .full true .facilitatedTransit == some .mandatory
#guard stamping .full false .shortStay == some .mandatory
#guard stamping .full false .microstate == some .noStamp

#guard refusalRecord .progressive true == .both
#guard refusalRecord .full true == .ees
#guard refusalRecord .full false == .cancelledStamp

/-! ## Arts. 8, 9 and 12 -/

#guard checkLevel true == .freeMovementChecks
#guard checkLevel false == .thorough
#guard verifiesAuthorisedStay false .shortStay
#guard !verifiesAuthorisedStay false .residencePermit
#guard relaxationAllowed ⟨true, true, true⟩
#guard !relaxationAllowed ⟨true, true, false⟩
#guard relaxedPriority == .entry
#guard presumedOverstay true false false false
#guard !presumedOverstay true false false true

/-! ## Arts. 25 to 29: internal border control -/

/-- Art. 25a(5): four six-month periods for a foreseeable threat: two years. -/
def twoYears : Control := { track := .foreseeable, periods := [6, 6, 6, 6] }
#guard twoYears.valid && twoYears.total == 24
-- A fifth period needs a major exceptional situation (Art. 25a(6)).
#guard !({ twoYears with periods := [6, 6, 6, 6, 6] } : Control).valid
#guard !({ twoYears with additional := [6] } : Control).valid
#guard ({ twoYears with additional := [6], majorExceptional := true } : Control).valid
-- The further and final additional period needs the confirmation procedure: three years.
#guard !({ twoYears with additional := [6, 6], majorExceptional := true } : Control).valid
/-- Art. 25a(6): both additional periods after the confirmation procedure: three years. -/
def threeYears : Control :=
  { twoYears with additional := [6, 6], majorExceptional := true, finalConfirmed := true }
#guard threeYears.valid && threeYears.total == 36
-- No additional period before the two years are used up.
#guard !({ threeYears with periods := [6, 6, 6] } : Control).valid
-- Periods longer than six months are not allowed.
#guard !({ track := .foreseeable, periods := [12] } : Control).valid

-- Art. 25a(3): one month, then up to three months in total.
#guard ({ track := .immediate, periods := [1, 2] } : Control).valid
#guard !({ track := .immediate, periods := [2] } : Control).valid
#guard !({ track := .immediate, periods := [1, 1, 1, 1] } : Control).valid

-- Art. 29(1): six months, prolonged no more than three times.
#guard ({ track := .exceptionalCircumstances, periods := [6, 6, 6, 6] } : Control).valid
#guard !({ track := .exceptionalCircumstances, periods := [6, 6, 6, 6, 6] } : Control).valid

-- Art. 28(2): renewals as long as the emergency persists.
#guard (healthPlan 9).valid && (healthPlan 9).total == 60
#guard cap .healthEmergency == none

-- Art. 25(3) and C-368/20: months are counted per threat.
/-- Art. 25(3): two episodes for threat 1, one for threat 2. -/
def episodes : List Episode := [⟨1, 6⟩, ⟨1, 6⟩, ⟨2, 6⟩]
#guard monthsForThreat episodes 1 == 12
#guard monthsForThreat episodes 2 == 6

-- Art. 25a(4): planned for 1 March 2027, notification by 1 February 2027 (28 days before).
#guard notifiedInTime ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ false
#guard !notifiedInTime ⟨2027, 2, 2⟩ ⟨2027, 3, 1⟩ false
#guard notifiedInTime ⟨2027, 2, 20⟩ ⟨2027, 3, 1⟩ true

-- Art. 25a(6): Commission opinion within 3 months; Art. 27a(3): opinion at 12 months.
#guard opinionDue ⟨2026, 11, 30⟩ == ⟨2027, 2, 28⟩
#guard mandatoryOpinion 6 12
#guard !mandatoryOpinion 12 18
#guard riskAssessmentRequired 6 && !riskAssessmentRequired 5
#guard controlEnd ⟨2026, 10, 16⟩ 6 == ⟨2027, 4, 16⟩

/-! ## Art. 45 -/

#guard entryIntoForce == ⟨2016, 4, 12⟩

end EuLaw.Migration.SchengenBorders.Tests
