import EuLawLean.Migration.ETIAS

/-!
# Regulation (EU) 2018/1240 (ETIAS): tests

Invented but realistic travellers and applications, checked with `#guard`: scope (Art. 2), the
fee and its waivers (Arts. 18 and 24), validity (Art. 36(5)), renewal and border warnings
(Arts. 15(2), 47(2)(c)), processing deadlines (Arts. 27, 30, 32), opinions and refusals
(Arts. 24, 28, 37), the Member State responsible (Art. 25), retention (Art. 54) and the
transitional period (Art. 83). The start of operations below is a hypothetical input, not a fact.
-/

namespace EuLaw.Migration.ETIAS.Tests

open EuLaw.Time EuLaw.Migration.ETIAS
open EuLaw.GDPR.Breach (hourPeriodEnd)

/-! ## Scope (Art. 2) -/

-- The visa position computed with Regulation 2018/1806 on 11 December 2026.
def ctx : VisaList.Context := { date := ⟨2026, 12, 11⟩, agreementInForce := fun _ => true }
def canadianTraveller : VisaList.Traveller := { nationality := some .canada }
def indianTraveller : VisaList.Traveller := { nationality := some .india }
def canadian : Person :=
  { visa := VisaList.decision ctx {} [] canadianTraveller, nationality := some .canada }
def indian : Person :=
  { visa := VisaList.decision ctx {} [] indianTraveller, nationality := some .india }

#guard canadian.visa == ⟨.exempt, .art4_1⟩
#guard basis canadian == some .art2_1a && requiresAuthorisation canadian
-- An Indian national needs a visa: outside ETIAS.
#guard basis indian == none && !requiresAuthorisation indian
-- Art. 2(2)(g): Andorran, Monegasque and San Marino nationals are excluded.
#guard !requiresAuthorisation { visa := ⟨.exempt, .art4_1⟩, nationality := some .andorra }
#guard !requiresAuthorisation { visa := ⟨.exempt, .art4_1⟩, nationality := some .sanMarino }
#guard exclusions { visa := ⟨.exempt, .art4_1⟩, nationality := some .monaco } == [.g]
-- Art. 2(1)(c): an American spouse of a French citizen moving to Spain, no residence card.
def spouse : Person :=
  { visa := ⟨.exempt, .art4_1⟩, nationality := some .unitedStates, familyOfUnionCitizen := true }
#guard basis spouse == some .art2_1c && requiresAuthorisation spouse
-- Art. 2(2)(b): with a residence card under Directive 2004/38 she is excluded.
#guard !requiresAuthorisation { spouse with residenceCard := true }
#guard exclusions { spouse with residenceCard := true } == [.b]
-- Art. 2(2)(c): a family member of a Swiss national with a permit under Regulation 1030/2002.
def swissFamily : Person :=
  { visa := ⟨.exempt, .art4_1⟩, nationality := some .brazil, familyOfFreeMovementTCN := true,
    residencePermit1030 := true }
#guard !requiresAuthorisation swissFamily
-- Art. 2(2)(a), (d), (e), (f): refugees resident in a Member State, permit and visa holders.
#guard !requiresAuthorisation { visa := ⟨.exempt, .art4_2c⟩, nationality := none }
#guard !requiresAuthorisation { canadian with schengenResidencePermit := true }
#guard !requiresAuthorisation { canadian with uniformVisa := true }
#guard !requiresAuthorisation { canadian with longStayVisa := true }
-- Art. 2(2)(h): local border traffic.
#guard !requiresAuthorisation { visa := ⟨.exempt, .art4_2a⟩, nationality := some .belarus }
-- Art. 2(1)(b): a refugee resident in Australia exempted by a Member State under Art. 6(2)(b).
#guard basis { visa := ⟨.exempt, .art6_2b⟩, nationality := none } == some .art2_1b
-- Art. 2(2)(i): a Japanese airline pilot in the performance of duties.
def pilot : Person :=
  { visa := ⟨.exempt, .art4_1⟩, nationality := some .japan, categories := [.crew] }
#guard exclusions pilot == [.i]
-- Art. 2(2)(j), (l): diplomatic agreement, ICT mobility.
#guard !requiresAuthorisation { canadian with diplomaticAgreement := true }
#guard !requiresAuthorisation { canadian with mobility := true }

/-! ## Fee (Arts. 18 and 24(2)(b)) -/

#guard ageAt ⟨2008, 12, 12⟩ ⟨2026, 12, 11⟩ == 17 && ageAt ⟨2008, 12, 12⟩ ⟨2026, 12, 12⟩ == 18
#guard feeCents 17 false == 0 && feeCents 18 false == 2000
-- "Above 70" in completed years (Assumptions): 70 pays, 71 does not.
#guard feeCents 70 false == 2000 && feeCents 71 false == 0
#guard ageAt ⟨1956, 3, 1⟩ ⟨2026, 12, 11⟩ == 70 && ageAt ⟨1955, 12, 11⟩ ⟨2026, 12, 11⟩ == 71
-- 29 February birthday: 18 on 1 March in a common year.
#guard ageAt ⟨2008, 2, 29⟩ ⟨2026, 2, 28⟩ == 17 && ageAt ⟨2008, 2, 29⟩ ⟨2026, 3, 1⟩ == 18
#guard applicationFee canadian ⟨1990, 5, 4⟩ ⟨2027, 6, 1⟩ == 2000
#guard applicationFee canadian ⟨2012, 5, 4⟩ ⟨2027, 6, 1⟩ == 0
-- Art. 24(2)(b): the American spouse aged 37 pays nothing.
#guard applicationFee spouse ⟨1990, 5, 4⟩ ⟨2027, 6, 1⟩ == 0

/-! ## Validity (Art. 36(5)) -/

-- Issued 15 January 2027; passport valid until 30 June 2031: three years.
def longPassport : Authorisation :=
  { issued := ⟨2027, 1, 15⟩, documentExpiry := ⟨2031, 6, 30⟩, documentNumber := 4711 }
-- Passport expiring on 1 May 2028: the passport comes first.
def shortPassport : Authorisation := { longPassport with documentExpiry := ⟨2028, 5, 1⟩ }

#guard expiry longPassport == ⟨2030, 1, 15⟩
#guard expiry shortPassport == ⟨2028, 5, 1⟩
#guard validOn longPassport 4711 ⟨2030, 1, 15⟩ && !validOn longPassport 4711 ⟨2030, 1, 16⟩
#guard !validOn longPassport 4711 ⟨2027, 1, 14⟩
#guard validOn shortPassport 4711 ⟨2028, 5, 1⟩ && !validOn shortPassport 4711 ⟨2028, 5, 2⟩
-- Art. 38(1)(c): a new passport needs a new application.
#guard !validOn longPassport 9999 ⟨2027, 6, 1⟩
-- Art. 41: revoked on 1 March 2028.
#guard !validOn { longPassport with endedOn := some ⟨2028, 3, 1⟩ } 4711 ⟨2028, 3, 1⟩
#guard validOn { longPassport with endedOn := some ⟨2028, 3, 1⟩ } 4711 ⟨2028, 2, 29⟩
-- Three years from 29 February 2028 end on 28 February 2031.
#guard expiry { longPassport with issued := ⟨2028, 2, 29⟩ } == ⟨2031, 2, 28⟩

-- Art. 15(2): renewal opens 120 days before 15 January 2030, on 17 September 2029.
#guard renewalOpens longPassport == ⟨2029, 9, 17⟩
#guard mayApplyForNew longPassport ⟨2029, 9, 17⟩ && !mayApplyForNew longPassport ⟨2029, 9, 16⟩
-- Art. 47(2)(c): the border warning from 17 October 2029.
#guard expiresWithin90 longPassport ⟨2029, 10, 17⟩ && !expiresWithin90 longPassport ⟨2029, 10, 16⟩
-- Art. 44(4): limited territorial validity, first entry on 1 March 2027.
#guard ltvLastDay ⟨2027, 3, 1⟩ == ⟨2027, 5, 30⟩

/-! ## Processing deadlines (Arts. 27, 30 and 32) -/

-- Application submitted on Monday 1 February 2027 at 10:00 (no public holidays).
def t0 : Nat := minuteOf ⟨2027, 2, 1⟩ 10 0
-- Art. 30 and 32(1): 96 hours, the hour of submission not counted: up to Friday 10:59.
#guard notificationDeadline t0 == minuteOf ⟨2027, 2, 5⟩ 11 0
#guard onTime [] t0 .direct (minuteOf ⟨2027, 2, 5⟩ 10 59)
#guard !onTime [] t0 .direct (minuteOf ⟨2027, 2, 5⟩ 11 0)
-- Art. 22(6): the Central Unit has 12 hours.
#guard centralUnitDeadline t0 == minuteOf ⟨2027, 2, 1⟩ 23 0
-- Art. 27(2): request on Wednesday 3 February, reply by Saturday 13 February, extended to
-- Monday 15 February (Art. 3(4) of Regulation 1182/71).
def req : Nat := minuteOf ⟨2027, 2, 3⟩ 9 0
#guard dayPeriodEnd [] req 10 == minuteOf ⟨2027, 2, 16⟩ 0 0
def infoTrack : Track := .additionalInfo req (minuteOf ⟨2027, 2, 15⟩ 18 0)
#guard decisionDeadline t0 infoTrack == minuteOf ⟨2027, 2, 19⟩ 19 0
#guard onTime [] t0 infoTrack (minuteOf ⟨2027, 2, 19⟩ 18 30)
-- A reply on 16 February is late (Art. 37(1)(f)).
def lateTrack : Track := .additionalInfo req (minuteOf ⟨2027, 2, 16⟩ 8 0)
#guard !onTime [] t0 lateTrack (minuteOf ⟨2027, 2, 17⟩ 8 0)
-- Art. 27(6): invitation within 72 hours, interview within 10 days, decision within 48 hours.
def ivTrack : Track :=
  .interview req (minuteOf ⟨2027, 2, 10⟩ 12 0) (minuteOf ⟨2027, 2, 12⟩ 9 0)
    (minuteOf ⟨2027, 2, 18⟩ 14 30)
#guard decisionDeadline t0 ivTrack == minuteOf ⟨2027, 2, 20⟩ 15 0
#guard onTime [] t0 ivTrack (minuteOf ⟨2027, 2, 20⟩ 14 0)
#guard !onTime [] t0 ivTrack (minuteOf ⟨2027, 2, 20⟩ 15 0)
-- The maximum period: latest decision before Thursday 4 March 2027 00:00 (Art. 32(2)).
#guard latestRequest t0 == minuteOf ⟨2027, 2, 5⟩ 10 59
#guard latestReply [] t0 == minuteOf ⟨2027, 2, 15⟩ 23 59
#guard latestInvitation [] t0 == minuteOf ⟨2027, 2, 18⟩ 23 59
#guard latestInterview [] t0 == minuteOf ⟨2027, 3, 1⟩ 23 59
#guard maxDecision [] t0 == minuteOf ⟨2027, 3, 4⟩ 0 0
-- A public holiday on Monday 15 February pushes the reply to Tuesday 16 February.
#guard latestReply [⟨2027, 2, 15⟩] t0 == minuteOf ⟨2027, 2, 16⟩ 23 59

/-! ## Opinions and refusal (Arts. 24, 26, 28, 29, 37) -/

def notified : Nat := minuteOf ⟨2027, 2, 2⟩ 8 0
#guard effectiveOpinion notified none
#guard !effectiveOpinion notified (some (minuteOf ⟨2027, 2, 4⟩ 20 59, false))
#guard effectiveOpinion notified (some (minuteOf ⟨2027, 2, 4⟩ 21 0, false))
#guard issues {}
#guard refusalGrounds { illegalImmigrationRisk := true } == [.art37_1c]
-- Art. 24(4): not for a family member.
#guard issues { illegalImmigrationRisk := true, familyMember := true }
-- Art. 24(5): a SIS alert based on illegal immigration is disregarded for a family member.
#guard issues { sisRefusalAlert := true, alertOnImmigrationGrounds := true, familyMember := true }
#guard !issues { sisRefusalAlert := true, familyMember := true }
#guard refusalGrounds { noReply := true, opinions := [true, false] } == [.art37_1f, .art28_7]
#guard !appealAvailable .revocationAtRequest && appealAvailable .refusal

/-! ## Member State responsible (Art. 25) -/

-- Member States numbered: 1 France, 2 Germany, 3 Italy, 4 Spain (first intended stay).
#guard responsible [⟨some 1, .sisRefusal, 5⟩, ⟨some 2, .other, 9⟩] 4 == 1
#guard responsible [⟨some 1, .sisRefusal, 5⟩, ⟨some 3, .sisArrest, 2⟩] 4 == 3
#guard responsible [⟨some 1, .sisRefusal, 5⟩, ⟨some 2, .sisRefusal, 8⟩] 4 == 2
#guard responsible [⟨some 1, .other, 5⟩, ⟨some 2, .other, 3⟩] 4 == 1
#guard responsible [⟨none, .other, 5⟩] 4 == 4
#guard responsible [⟨none, .sisArrest, 9⟩, ⟨some 2, .other, 1⟩] 4 == 2

/-! ## Retention (Art. 54) -/

#guard retentionEnd (.issued ⟨2030, 1, 15⟩ false) == ⟨2030, 1, 15⟩
#guard retentionEnd (.issued ⟨2030, 1, 15⟩ true) == ⟨2033, 1, 15⟩
#guard retentionEnd (.refused ⟨2027, 3, 1⟩ none) == ⟨2032, 3, 1⟩
#guard retentionEnd (.refused ⟨2027, 3, 1⟩ (some ⟨2028, 1, 10⟩)) == ⟨2028, 1, 17⟩

/-! ## Transitional period and dates (Arts. 83, 88, 96) -/

-- No Commission decision under Art. 88 found: no requirement.
#guard phase {} ⟨2026, 12, 11⟩ == .notStarted && !requirementApplies {} ⟨2026, 12, 11⟩
-- A hypothetical start on 1 April 2027, without extensions.
def tr : Transition := { start := some ⟨2027, 4, 1⟩ }
#guard phase tr ⟨2027, 3, 31⟩ == .notStarted && phase tr ⟨2027, 4, 1⟩ == .optional
#guard phase tr ⟨2027, 9, 30⟩ == .optional && phase tr ⟨2027, 10, 1⟩ == .grace
#guard phase tr ⟨2028, 3, 31⟩ == .grace && phase tr ⟨2028, 4, 1⟩ == .full
#guard !requirementApplies tr ⟨2027, 9, 30⟩ && requirementApplies tr ⟨2027, 10, 1⟩
#guard mayCrossWithout tr ⟨2027, 11, 1⟩ true true && !mayCrossWithout tr ⟨2027, 11, 1⟩ false true
#guard !mayCrossWithout tr ⟨2028, 4, 1⟩ true true
#guard carrierOk tr ⟨2027, 6, 1⟩ false false && !carrierOk tr ⟨2028, 6, 1⟩ false true
-- Extensions are capped: 6 + 12 months and 6 + 6 months at most.
def trMax : Transition := { tr with optionalExtension := 24, graceExtension := 9 }
#guard optionalEnd trMax ⟨2027, 4, 1⟩ == ⟨2028, 10, 1⟩ && graceEnd trMax ⟨2027, 4, 1⟩ == ⟨2029, 10, 1⟩
#guard entryIntoForce == ⟨2018, 10, 9⟩ && earlyApplication == entryIntoForce
#guard !generalApplication tr ⟨2027, 3, 31⟩ && generalApplication tr ⟨2027, 4, 1⟩

end EuLaw.Migration.ETIAS.Tests
