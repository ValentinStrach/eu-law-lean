import EuLawLean.Competition.Reg2988_74

/-!
# Regulation (EEC) No 2988/74: tests with stylised cases

Every case is invented: dates, undertakings and procedures are not those of any real decision.
-/

namespace EuLaw.Competition.Reg2988_74Tests

open EuLaw.Time EuLaw.Competition.Reg2988_74

/-! ## Arts. 7, 7a and 8: scope -/

-- Art. 7a: a cartel fine under Regulation 1/2003 is outside the Regulation.
#guard !applies .reg1_2003 ⟨2026, 12, 11⟩
-- A fine under Regulation No 11 (transport rates) is inside.
#guard applies .reg11 ⟨2026, 12, 11⟩
-- Art. 8: nothing before 1 January 1975.
#guard !applies .reg11 ⟨1974, 12, 31⟩
#guard applies .reg11 ⟨1975, 1, 1⟩
-- Art. 7: an infringement of 1970 sanctioned in 1976 is covered.
#guard appliesToInfringement .pre2004 ⟨1970, 4, 1⟩ ⟨1976, 3, 1⟩

/-! ## Arts. 1 to 3: proceedings -/

/-- A carrier applies discriminatory rates (Regulation No 11) from 1 February 2016 until
    10 March 2019 (continuing infringement, Art. 1(2)). A request for information is notified
    to two participants on 28 January and 1 February 2021 (Art. 2(1): the first notification
    counts), and a statement of objections on 15 December 2023. -/
def rates : Proceedings :=
  { infringement := { kind := .other, committed := ⟨2016, 2, 1⟩, ceased := some ⟨2019, 3, 10⟩ },
    interruptions := [⟨.requestForInformation, [⟨2021, 2, 1⟩, ⟨2021, 1, 28⟩]⟩,
                      ⟨.statementOfObjections, [⟨2023, 12, 15⟩]⟩] }

#guard rates.infringement.start == ⟨2019, 3, 10⟩
#guard rates.interruptionDates == [⟨2021, 1, 28⟩, ⟨2023, 12, 15⟩]
-- Five years from the statement of objections; the ten-year limit (10 March 2029) is later.
#guard Date.ofDays rates.expiry == ⟨2028, 12, 15⟩
#guard !rates.timeBarred ⟨2027, 6, 30⟩
#guard rates.timeBarred ⟨2028, 12, 16⟩
-- Art. 2(2): the same limit for every participant.
#guard rates.expiryFor "carrier A" == rates.expiryFor "carrier B"

/-- A request for information one day after the five years: the period had expired. -/
def late : Proceedings :=
  { infringement := { kind := .other, committed := ⟨2010, 3, 1⟩ },
    interruptions := [⟨.requestForInformation, [⟨2015, 3, 2⟩]⟩] }

#guard Date.ofDays late.expiry == ⟨2015, 3, 1⟩
#guard late.timeBarred ⟨2016, 1, 1⟩

/-- Art. 2(1): an investigative action that is never notified to a participant has no
    effect. -/
def unnotified : Proceedings :=
  { infringement := { kind := .other, committed := ⟨2010, 3, 1⟩ },
    interruptions := [⟨.otherInvestigativeAction, []⟩] }

#guard Date.ofDays unnotified.expiry == ⟨2015, 3, 1⟩

/-- Interruptions every four years cannot go beyond ten years (Art. 2(3)). -/
def chain : Proceedings :=
  { infringement := { kind := .other, committed := ⟨2005, 6, 30⟩ },
    interruptions := [⟨.commencement, [⟨2009, 6, 1⟩]⟩, ⟨.statementOfObjections, [⟨2013, 5, 1⟩]⟩,
                      ⟨.otherInvestigativeAction, [⟨2016, 4, 1⟩]⟩] }

#guard Date.ofDays chain.expiry == ⟨2015, 6, 30⟩
#guard chain.timeBarred ⟨2016, 1, 1⟩
-- Art. 3: 400 days before the Court move the limit to 3 August 2016.
def chainBeforeCourt : Proceedings :=
  { chain with courtProceedings := [⟨⟨2014, 3, 1⟩, ⟨2015, 4, 5⟩⟩] }

#guard chainBeforeCourt.suspensionDays == 400
#guard Date.ofDays chainBeforeCourt.expiry == ⟨2016, 8, 3⟩
#guard !chainBeforeCourt.timeBarred ⟨2016, 1, 1⟩

/-- Art. 1(1)(a): a late notification of an agreement on 5 May 2020: three years. -/
def notification : Proceedings :=
  { infringement := { kind := .applicationsOrNotifications, committed := ⟨2020, 5, 5⟩ } }

#guard Date.ofDays notification.expiry == ⟨2023, 5, 5⟩
#guard notification.timeBarred ⟨2023, 5, 8⟩
-- Art. 2(3): six years at most for Art. 1(1)(a) infringements.
#guard Date.ofDays ({ notification with
    interruptions := [⟨.requestForInformation, [⟨2023, 1, 1⟩]⟩,
                      ⟨.statementOfObjections, [⟨2025, 12, 1⟩]⟩] } : Proceedings).expiry
  == ⟨2026, 5, 5⟩

-- The same facts read under Art. 25 of Regulation 1/2003 give the same limit.
#guard rates.expiry == rates.toReg1.expiry
#guard chainBeforeCourt.expiry == chainBeforeCourt.toReg1.expiry

/-! ## Arts. 4 to 6: enforcement -/

/-- A fine whose decision becomes final on 1 June 2015, never pursued: five years. -/
def idle : Enforcement := { final := ⟨2015, 6, 1⟩ }

#guard Date.ofDays idle.expiry == ⟨2020, 6, 1⟩
#guard idle.timeBarred ⟨2020, 6, 2⟩

-- Art. 5(2): enforcement actions every four years keep the decision alive, with no
-- absolute limit (compare Art. 2(3)).
#guard Date.ofDays chainedEnforcement.expiry == ⟨2032, 3, 1⟩
#guard !chainedEnforcement.timeBarred ⟨2031, 1, 1⟩

/-- Art. 6(a): three years to pay are allowed from 1 June 2015; the first enforcement action
    on 15 January 2021 still falls within the suspended period and starts a fresh five years.
    The suspension before it is spent. -/
def timeToPay : Enforcement :=
  { final := ⟨2015, 6, 1⟩, timeToPay := [⟨⟨2015, 6, 1⟩, ⟨2018, 6, 1⟩⟩],
    steps := [(.enforcementAction, ⟨2021, 1, 15⟩)] }

#guard timeToPay.suspensionDays == 1096
#guard timeToPay.anchor == ⟨2021, 1, 15⟩
#guard Date.ofDays timeToPay.expiry == ⟨2026, 1, 15⟩

-- Without the time to pay, the same action comes too late and has no effect.
#guard Date.ofDays ({ timeToPay with timeToPay := [] } : Enforcement).expiry == ⟨2020, 6, 1⟩

/-- Art. 5(1)(a) and 6(b): a decision varying the amount is notified on 10 January 2019, then
    the Court suspends enforcement for 366 days from 1 January 2020. -/
def varied : Enforcement :=
  { final := ⟨2015, 6, 1⟩, steps := [(.variation, ⟨2019, 1, 10⟩)],
    courtSuspension := [⟨⟨2020, 1, 1⟩, ⟨2021, 1, 1⟩⟩] }

#guard varied.suspensionDays == 366
#guard Date.ofDays varied.expiry == ⟨2025, 1, 10⟩

end EuLaw.Competition.Reg2988_74Tests
