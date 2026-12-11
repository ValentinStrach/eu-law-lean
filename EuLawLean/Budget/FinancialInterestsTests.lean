import EuLawLean.Budget.FinancialInterests

/-!
# Regulation (EC, Euratom) No 2988/95: tests with stylised cases

Every case is invented: dates, operators and amounts are not those of any real decision. Some
cases borrow the setting of a judgment (export refunds, storage aid, a Cohesion Fund project)
to exercise the rule that the judgment states.
-/

namespace EuLaw.Budget.FinancialInterestsTests

open EuLaw.Time EuLaw.Budget.FinancialInterests

/-! ## Arts. 10 and 11: dates -/

-- Art. 11: published on 23 December 1995, in force on the third day after.
#guard entryIntoForce == ⟨1995, 12, 26⟩
-- Art. 10: Regulation 2185/96 followed in November 1996 and applies from 1997.
#guard decide (entryIntoForce < onTheSpotRulesAdopted)

/-! ## Art. 1: irregularity -/

/-- An exporter declares a destination the goods never reach and receives a refund. -/
def falseDeclaration : Conduct :=
  { infringesEULaw := true, byEconomicOperator := true,
    prejudice := some .unjustifiedExpenditure }

#guard falseDeclaration.isIrregularity
-- The false declaration is caught before payment: the refund "would have" been unjustified.
#guard ({ falseDeclaration with occurred := false } : Conduct).isIrregularity
-- C-465/10, point 2: the paying agency knew of the breach when it granted the aid.
#guard ({ falseDeclaration with authorityAware := true } : Conduct).isIrregularity
-- A breach with no effect on the budget is not an irregularity.
#guard !({ falseDeclaration with prejudice := none } : Conduct).isIrregularity
-- Nor is a mistake of the paying agency itself.
#guard !({ falseDeclaration with byEconomicOperator := false } : Conduct).isIrregularity
-- Customs duties evaded are own resources.
#guard ({ falseDeclaration with prejudice := some .ownResources } : Conduct).isIrregularity

/-! ## Art. 2(2): legality of penalties -/

-- A sectoral penalty rule of 2001 covers an irregularity of 2005.
#guard penaltyBasis (some ⟨2001, 12, 11⟩) none ⟨2005, 3, 1⟩ == some .sectoral
-- C-367/09: the sectoral rule came in 2007; national law of 1999 is the basis.
#guard penaltyBasis (some ⟨2007, 4, 1⟩) (some ⟨1999, 5, 20⟩) ⟨2005, 3, 1⟩ == some .national
-- Neither existed before the irregularity: no penalty.
#guard penaltyBasis (some ⟨2007, 4, 1⟩) none ⟨2005, 3, 1⟩ == none
-- A rule adopted on the day of the irregularity is not prior to it.
#guard penaltyBasis (some ⟨2005, 3, 1⟩) none ⟨2005, 3, 1⟩ == none

-- C-295/02: an aid reduction of EUR 5 000 under the old rule, EUR 1 200 under the new one.
#guard applicablePenalty 500000 (some 120000) == 120000
-- A later, harsher rule is not applied to the earlier irregularity.
#guard applicablePenalty 500000 (some 800000) == 500000
-- The penalty is repealed before the decision.
#guard applicablePenalty 500000 (some 0) == 0
#guard applicablePenalty 500000 none == 500000

/-! ## Art. 3(1): start of the period -/

/-- An export refund: the false declaration is lodged on 10 February 2010 and the refund is
    granted on 15 April 2010 (C-59/14: the prejudice occurs with the decision to grant). -/
def refund : Proceedings :=
  { irregularity := { conduct := ⟨2010, 2, 10⟩, prejudice := some ⟨2010, 4, 15⟩ } }

#guard refund.start == ⟨2010, 4, 15⟩
#guard refund.years == 4
#guard Date.ofDays refund.expiry == ⟨2014, 4, 15⟩
#guard !refund.timeBarred ⟨2014, 4, 15⟩
#guard refund.timeBarred ⟨2014, 4, 16⟩

/-- A continuous irregularity: a contract awarded in breach of the procurement rules is
    performed from 1 September 2011 to 31 May 2013 (C-465/10, point 3). -/
def continuous : Proceedings :=
  { irregularity := { conduct := ⟨2011, 9, 1⟩, ceased := some ⟨2013, 5, 31⟩ } }

#guard continuous.start == ⟨2013, 5, 31⟩
#guard Date.ofDays continuous.expiry == ⟨2017, 5, 31⟩

-- C-52/14, point 4: yearly storage declarations from 2005 to 2009, then 2013 and 2014. The
-- declaration of 1 July 2013 comes exactly four years after that of 2009: no link, and the
-- repeated irregularity ceased on 1 July 2009.
#guard chainEnd ⟨2005, 7, 1⟩
    [⟨2006, 7, 1⟩, ⟨2007, 7, 1⟩, ⟨2009, 7, 1⟩, ⟨2013, 7, 1⟩, ⟨2014, 7, 1⟩] == ⟨2009, 7, 1⟩
-- One day earlier, the gap is shorter than four years and the chain goes on to 2014.
#guard chainEnd ⟨2005, 7, 1⟩
    [⟨2006, 7, 1⟩, ⟨2007, 7, 1⟩, ⟨2009, 7, 1⟩, ⟨2013, 6, 30⟩, ⟨2014, 7, 1⟩] == ⟨2014, 7, 1⟩
#guard linked ⟨2009, 7, 1⟩ ⟨2013, 6, 30⟩
#guard !linked ⟨2009, 7, 1⟩ ⟨2013, 7, 1⟩

/-- C-278/07 to C-280/07, point 2: an irregularity of 1 June 1993, before the Regulation
    entered into force, is governed by it, and the period runs from 1993. -/
def before1995 : Proceedings := { irregularity := { conduct := ⟨1993, 6, 1⟩ } }

#guard decide (before1995.start < entryIntoForce)
#guard Date.ofDays before1995.expiry == ⟨1997, 6, 1⟩

/-! ## Art. 3(1): interruption and absolute limit -/

/-- An audit report naming the consignments is sent to the exporter on 3 March 2014. -/
def audited : Proceedings := { refund with acts := [{ notified := some ⟨2014, 3, 3⟩ }] }

#guard Date.ofDays audited.expiry == ⟨2018, 3, 3⟩

/-- A second act on 20 November 2017 would carry the period to 2021, but limitation takes
    effect eight years after the start (fourth subparagraph). -/
def chained : Proceedings :=
  { refund with acts := [{ notified := some ⟨2014, 3, 3⟩ }, { notified := some ⟨2017, 11, 20⟩ }] }

#guard Date.ofDays (chained.ordinaryEnd 4) == ⟨2021, 11, 20⟩
#guard Date.ofDays (chained.absoluteEnd 4) == ⟨2018, 4, 15⟩
#guard Date.ofDays chained.expiry == ⟨2018, 4, 15⟩
#guard chained.timeBarred ⟨2018, 4, 16⟩

-- An act notified one day after the four years comes too late to interrupt anything.
#guard Date.ofDays ({ refund with acts := [{ notified := some ⟨2014, 4, 16⟩ }] } : Proceedings).expiry
  == ⟨2014, 4, 15⟩
-- An internal report never sent to the exporter does not interrupt the period.
#guard Date.ofDays ({ refund with acts := [{ notified := none }] } : Proceedings).expiry
  == ⟨2014, 4, 15⟩
-- C-52/14, point 3: a general letter that names no transaction does not either.
#guard Date.ofDays ({ refund with
    acts := [{ notified := some ⟨2014, 3, 3⟩, precise := false }] } : Proceedings).expiry
  == ⟨2014, 4, 15⟩
-- C-52/14, point 1: the customs investigation office is competent for acts of investigation
-- even though another agency pays and recovers the refunds, so its act counts.
#guard ({ notified := some ⟨2014, 3, 3⟩ } : Act).effective == some ⟨2014, 3, 3⟩

/-! ## Art. 3(1) and (3): sectoral and national periods -/

-- A sectoral rule sets three years.
#guard Date.ofDays ({ refund with sectoralYears := some 3 } : Proceedings).expiry == ⟨2013, 4, 15⟩
-- A sectoral rule cannot go below three years, and a longer one is not a sectoral period.
#guard regulationYears (some 2) == 3
#guard regulationYears (some 6) == 4

/-- A national five-year period that enters into force on 19 June 2012, while the four years
    are still running (C-584/15, point 5). -/
def national5 : Proceedings :=
  { refund with national := some { years := 5, inForce := some ⟨2012, 6, 19⟩ } }

#guard national5.years == 5
#guard Date.ofDays national5.expiry == ⟨2015, 4, 15⟩
-- With a five-year period, the absolute limit is ten years.
#guard Date.ofDays (national5.absoluteEnd national5.years) == ⟨2020, 4, 15⟩

-- The same period entering into force one day after the four years had run does not revive
-- the proceedings.
#guard ({ refund with
    national := some { years := 5, inForce := some ⟨2014, 4, 16⟩ } } : Proceedings).years == 4

/-- C-201/10 and C-202/10: a 30-year period of the general civil law. -/
def thirtyYears : Proceedings := { refund with national := some { years := 30 } }

#guard thirtyYears.years == 4
#guard Date.ofDays thirtyYears.expiry == ⟨2014, 4, 15⟩
-- A ten-year period that the national court finds disproportionate is treated alike.
#guard ({ refund with
    national := some { years := 10, proportionate := false } } : Proceedings).years == 4

/-! ## Arts. 3(1) and 6(1): suspension -/

/-- The proceedings of `chained` are suspended for 400 days, from 1 January 2015 to
    5 February 2016, while the exporter is prosecuted for fraud on the same facts. -/
def suspended : Proceedings :=
  { chained with suspensions := [⟨⟨2015, 1, 1⟩, ⟨2016, 2, 5⟩⟩] }

-- The absolute limit moves by 400 days, from 15 April 2018 to 20 May 2019.
#guard Date.ofDays (suspended.absoluteEnd 4) == ⟨2019, 5, 20⟩
#guard Date.ofDays suspended.expiry == ⟨2019, 5, 20⟩
-- Under the other reading, no absolute limit applies and the second act counts in full.
#guard Date.ofDays (suspended.limitAlt 4) == ⟨2021, 11, 20⟩

/-! ## Art. 3(1): multiannual programmes -/

/-- A Cohesion Fund project whose approval decision sets 31 December 2008 as the end date
    (C-436/15). A contract is wrongly awarded on 1 February 2003. -/
def project : Proceedings :=
  { irregularity := { conduct := ⟨2003, 2, 1⟩ }, programmeEnd := some ⟨2008, 12, 31⟩ }

-- Four years would end on 1 February 2007; the period runs until the programme ends, and the
-- irregularity is time-barred the day after (C-436/15, paragraph 68).
#guard Date.ofDays project.expiry == ⟨2008, 12, 31⟩
#guard !project.timeBarred ⟨2008, 12, 31⟩
#guard project.timeBarred ⟨2009, 1, 1⟩

-- An irregularity of 10 May 2005 in the same project: the four years end after the programme,
-- so the rule changes nothing (it only extends, paragraph 69).
#guard Date.ofDays ({ project with irregularity := { conduct := ⟨2005, 5, 10⟩ } } : Proceedings).expiry
  == ⟨2009, 5, 10⟩

/-- An audit finding notified on 1 June 2008, more than four years after the irregularity but
    while the programme is running, interrupts the period; the absolute limit of eight years
    from 1 February 2003 then applies. -/
def projectAudited : Proceedings := { project with acts := [{ notified := some ⟨2008, 6, 1⟩ }] }

#guard Date.ofDays projectAudited.expiry == ⟨2011, 2, 1⟩
-- Outside a multiannual programme the same act would come too late.
#guard Date.ofDays ({ projectAudited with programmeEnd := none } : Proceedings).expiry
  == ⟨2007, 2, 1⟩

-- The counterexample of the module: a programme ending in 2023 keeps an irregularity of 2012
-- open beyond eight years.
#guard Date.ofDays programmeCase.expiry == ⟨2023, 12, 31⟩

/-! ## Art. 3(2) and (3): implementing the penalty decision -/

/-- A fine that becomes final on 1 June 2015 and is never pursued. -/
def idle : Enforcement := { final := ⟨2015, 6, 1⟩ }

#guard Date.ofDays idle.expiry == ⟨2018, 6, 1⟩
#guard idle.timeBarred ⟨2018, 6, 2⟩

-- Interruptions under national law every two and a half years: no limit of twice the period.
#guard Date.ofDays chainedEnforcement.expiry == ⟨2025, 12, 1⟩

/-- Art. 3(3): a national period of five years, and a stay of enforcement for the first half
    of 2016 (182 days). -/
def national : Enforcement :=
  { final := ⟨2015, 6, 1⟩, nationalYears := some 5,
    suspensions := [⟨⟨2016, 1, 1⟩, ⟨2016, 7, 1⟩⟩] }

#guard national.years == 5
#guard Date.ofDays national.expiry == ⟨2020, 11, 30⟩
-- A national period of two years is not longer and is disregarded.
#guard ({ idle with nationalYears := some 2 } : Enforcement).years == 3

/-! ## Art. 4: administrative measures -/

/-- A refund of EUR 10 000 wrongly received, with flat-rate interest of 3.5 %. -/
def recovery : Withdrawal := { advantage := 1000000, interest := .flatRate 350 }

#guard recovery.amount == 1035000
-- Where the rules provide for no interest, only the advantage is withdrawn.
#guard ({ advantage := 1000000 } : Withdrawal).amount == 1000000
-- A security of EUR 15 000 is lost only up to the amount due; one of EUR 4 000 is lost whole.
#guard recovery.securityLost 1500000 == 1035000
#guard recovery.securityLost 400000 == 400000

/-- Art. 4(3): goods exported and re-imported at once, only to collect the refund. -/
def roundTrip : Arrangement := { artificialConditions := true, contraryToObjectives := true }

#guard roundTrip.outcome true == .withdrawn
#guard roundTrip.outcome false == .notObtained
#guard ({ roundTrip with artificialConditions := false } : Arrangement).outcome true == .kept

-- Art. 4(4): recovery is a measure; the less severe rule of Art. 2(2) is for penalties only,
-- while limitation covers both.
#guard !Response.measure.subjectToArt2
#guard Response.penalty.subjectToArt2
#guard Response.measure.subjectToLimitation

/-! ## Art. 5: administrative penalties -/

-- A negligent over-declaration: exclusion from the scheme for the following year.
#guard ({ fault := .negligent, penalty := .exclusion } : PenaltyCase).permitted
-- An innocent error: the same exclusion, if essential and not equivalent to a criminal penalty.
#guard ({ fault := .noFault, penalty := .exclusion } : PenaltyCase).permitted
-- An innocent error: no fine that is equivalent to a criminal penalty.
#guard !({ fault := .noFault, penalty := .fine, equivalentToCriminal := true } : PenaltyCase).permitted
-- Unless it comes from sectoral rules that existed on 26 December 1995.
#guard ({ fault := .noFault, penalty := .fine, equivalentToCriminal := true,
          preexistingSectoralRule := true } : PenaltyCase).permitted
-- Art. 5(1)(g): another economic penalty needs sectoral rules adopted by the Council.
#guard !({ fault := .intentional, penalty := .otherEconomic } : PenaltyCase).permitted
#guard ({ fault := .intentional, penalty := .otherEconomic,
          inCouncilSectoralRules := true } : PenaltyCase).permitted

-- Art. 5(1)(b): EUR 10 000 wrongly received, a 20 % additional sum and EUR 350 of interest.
#guard surcharge 1000000 2000 35000 == 1235000

/-! ## Art. 6: criminal proceedings -/

/-- The exporter is prosecuted for fraud on the same refund. -/
def prosecution : CriminalProceedings := { initiated := true, samePerson := true, sameFacts := true }

#guard maySuspend {} prosecution
-- A prosecution of the haulier, not of the exporter, does not allow suspension.
#guard !maySuspend {} { prosecution with samePerson := false }
-- Art. 6(5): an aid reduction built into the support scheme is applied regardless.
#guard !maySuspend { integralToSupportSystem := true } prosecution
-- Unless that penalty is itself equivalent to a criminal penalty.
#guard maySuspend { integralToSupportSystem := true, equivalentToCriminal := true } prosecution

-- Art. 6(2) and (3): resumption.
#guard !resumes .pending false
#guard resumes .notContinued false
#guard resumes .concluded false
#guard !resumes .concluded true
#guard resumes .arrangement false

-- Art. 6(4): a fine of EUR 5 000 is prescribed; the criminal court imposed EUR 2 000.
#guard resumedPenalty 500000 200000 true == 300000
#guard resumedPenalty 500000 200000 false == 500000
-- A criminal fine above the prescribed penalty leaves nothing to add.
#guard resumedPenalty 500000 700000 true == 0

/-! ## Art. 7: persons concerned -/

-- C-367/09: a supervisory agency that issued a false certificate took part in the
-- irregularity; a penalty still needs a clear legal basis.
#guard ({ legalCapacity := true, role := .tookPart } : Operator).withinArt7
#guard ({ legalCapacity := true, role := .tookPart } : Operator).penalisable true
#guard !({ legalCapacity := true, role := .tookPart } : Operator).penalisable false
-- A guarantor under a duty to answer for the exporter.
#guard ({ legalCapacity := true, role := .responsible } : Operator).withinArt7
-- A customer with no part in the irregularity.
#guard !({ legalCapacity := true, role := .unconnected } : Operator).withinArt7

/-! ## Art. 9: checks by the Commission -/

-- A check on the spot on 14 May 1996 under sectoral rules, announced on 2 May.
#guard ({ day := ⟨1996, 5, 14⟩, sectoralBasis := true, informed := some ⟨1996, 5, 2⟩ } : OnTheSpot).lawful
-- The same check without telling the Member State.
#guard !({ day := ⟨1996, 5, 14⟩, sectoralBasis := true, informed := none } : OnTheSpot).lawful
-- No sectoral rule in 1996: no basis before Regulation 2185/96 applies.
#guard !({ day := ⟨1996, 5, 14⟩, sectoralBasis := false, informed := some ⟨1996, 5, 2⟩ } : OnTheSpot).lawful
#guard ({ day := ⟨1997, 5, 14⟩, sectoralBasis := false, informed := some ⟨1997, 5, 2⟩ } : OnTheSpot).lawful
-- Information sent after the check does not count.
#guard !({ day := ⟨1997, 5, 14⟩, sectoralBasis := false, informed := some ⟨1997, 5, 20⟩ } : OnTheSpot).lawful

end EuLaw.Budget.FinancialInterestsTests
