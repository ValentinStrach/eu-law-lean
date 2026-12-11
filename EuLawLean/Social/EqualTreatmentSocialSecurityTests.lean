import EuLawLean.Social.EqualTreatmentSocialSecurity

/-!
# Tests: Directive 79/7/EEC

The facts of C-9/91 (United Kingdom state pension, contribution periods of 44 years for men and
39 for women, pensionable ages 65 and 60), C-102/88 (Dutch incapacity allowance limited to
previous earnings for part-time workers) and Case 71/85 (unemployment benefit refused to married
women who are not breadwinners), plus invented cases. The figures used for C-102/88 are
illustrative; the judgment only finds considerably fewer male than female part-time workers.
The threshold of 20000 basis points ("twice as many") is an illustrative parameter.
-/

namespace EuLaw.Social.EqualTreatmentSocialSecurityTests

open EuLaw.Time EuLaw.Social.EqualTreatmentSocialSecurity

/-- Counts reading, twice as many. -/
def counts2 : Params := ⟨.counts, 20000⟩

/-- Proportions reading, twice the share. -/
def props2 : Params := ⟨.proportions, 20000⟩

/-- A Member State keeping Art. 7(1)(a) and different pensionable ages (the United Kingdom in
    C-9/91). -/
def ukLike : MemberState := { kept := [.a], differentPensionableAges := true }

/-- A Member State with equal pensionable ages that keeps no exclusion. -/
def noExclusions : MemberState := { kept := [], differentPensionableAges := false }

/-! ## Art. 2: personal scope -/

#guard Status.employed.inScope
#guard Status.selfEmployed.inScope
#guard (Status.interrupted .illness).inScope
#guard (Status.interrupted .involuntaryUnemployment).inScope
#guard !(Status.interrupted .other).inScope
#guard Status.seekingEmployment.inScope
#guard Status.retired.inScope
#guard Status.invalided.inScope
#guard !Status.outsideWorkingPopulation.inScope

/-! ## Art. 3: material scope -/

#guard (Scheme.statutory .sickness).inScope
#guard (Scheme.statutory .accidentsAtWork).inScope
#guard (Scheme.socialAssistance true).inScope
#guard !(Scheme.socialAssistance false).inScope
#guard !Scheme.survivors.inScope
#guard !(Scheme.family none).inScope
#guard (Scheme.family (some .oldAge)).inScope
#guard !Scheme.occupational.inScope

/-! ## C-9/91: pensionable age and contribution periods -/

/-- Different pensionable ages (65 and 60). -/
def pensionAge : Rule :=
  { person := .employed, scheme := .statutory .oldAge, aspect := .scopeAndAccess,
    treatment := .direct, matter := .pensionableAge }

/-- Men contribute 44 years, women 39, for the same full basic pension: necessarily linked to the
    different pensionable ages (C-9/91, paragraphs 16 to 19). -/
def contributionPeriods : Rule :=
  { person := .employed, scheme := .statutory .oldAge, aspect := .contributions,
    treatment := .direct, matter := .linkedToPensionableAge true }

#guard pensionAge.compliant ukLike counts2
#guard contributionPeriods.compliant ukLike counts2
-- Without the exclusion kept, both breach Art. 4(1) and must be abolished (Art. 5).
#guard !pensionAge.compliant noExclusions counts2
#guard contributionPeriods.mustAbolish noExclusions counts2
-- A difference not necessarily linked (say, a lower sickness benefit for men over 60) is not
-- covered even in the United Kingdom-like State.
/-- A lower sickness benefit for men over 60, not necessarily linked to pensionable age. -/
def unlinkedSickness : Rule :=
  { person := .employed, scheme := .statutory .sickness, aspect := .benefitCalculation,
    treatment := .direct, matter := .linkedToPensionableAge false }

#guard !unlinkedSickness.compliant ukLike counts2
-- Keeping (a) with equal pensionable ages covers no linked difference.
#guard !contributionPeriods.compliant { ukLike with differentPensionableAges := false } counts2

/-! ## Art. 7(1)(b) to (e) -/

/-- All exclusions kept. -/
def allKept : MemberState := { kept := [.a, .b, .c, .d, .e], differentPensionableAges := true }

#guard allKept.excluded .childRearing
#guard allKept.excluded (.derivedEntitlement .female .oldAge)
#guard !allKept.excluded (.derivedEntitlement .female .unemployment)
#guard !allKept.excluded (.derivedEntitlement .male .oldAge)
#guard allKept.excluded (.dependantIncrease .female .invalidity true)
#guard !allKept.excluded (.dependantIncrease .female .invalidity false)
#guard !allKept.excluded (.dependantIncrease .female .sickness true)
#guard !allKept.excluded (.dependantIncrease .male .oldAge true)
#guard allKept.excluded (.option true)
#guard !allKept.excluded (.option false)
#guard !allKept.excluded .other
-- Only (b) kept: the child-rearing advantage is covered, pensionable age is not.
#guard ({ kept := [.b], differentPensionableAges := true } : MemberState).excluded .childRearing
#guard !({ kept := [.b], differentPensionableAges := true } : MemberState).excluded
  .pensionableAge

/-! ## Art. 7(2) and Art. 8(2): review -/

#guard allKept.reviewDutiesMet
#guard !({ allKept with periodicallyExamined := false } : MemberState).reviewDutiesMet
#guard ({ noExclusions with reasonsCommunicated := false } : MemberState).reviewDutiesMet
-- A missed review does not revive Art. 4(1) against the kept matter.
#guard ({ ukLike with periodicallyExamined := false } : MemberState).excluded .pensionableAge

/-! ## C-102/88: part-time workers and the incapacity allowance -/

/-- Illustrative figures: of 100000 insured women, 30000 worked part time; of 120000 insured
    men, 4000. -/
def partTimeFigures : Figures := ⟨30000, 100000, 4000, 120000⟩

#guard Disparity.holds counts2 (.figures partTimeFigures)
#guard Disparity.holds props2 (.figures partTimeFigures)
#guard partTimeFigures.muchLarger counts2 .female
#guard !partTimeFigures.muchLarger counts2 .male

/-- The reason put forward (an allowance above previous earnings would be unjust) fails,
    since many other recipients receive more than their previous income (paragraph 16). -/
def ruzius : Rule :=
  { person := .invalided, scheme := .statutory .invalidity, aspect := .benefitCalculation,
    treatment := .indirect (.figures partTimeFigures) ⟨false, true⟩ }

#guard !ruzius.compliant noExclusions counts2
#guard !ruzius.compliant noExclusions props2
-- With an objective justification unrelated to sex, the same rule complies.
#guard ({ ruzius with treatment := .indirect (.figures partTimeFigures) ⟨true, true⟩ } :
  Rule).compliant noExclusions counts2
-- Remedy: the part-time worker gets the minimum subsistence income applied to others
-- (EUR 60.00 a day instead of EUR 27.50, in cents).
#guard amountOwed (ruzius.treatment.discriminatory counts2) 2750 6000 == 6000
#guard amountOwed false 2750 6000 == 2750

-- A disparity of 1.5 times meets a threshold of 1.2 but not 2.
#guard Disparity.holds ⟨.counts, 12000⟩ (.figures ⟨150, 1000, 100, 1000⟩)
#guard !Disparity.holds counts2 (.figures ⟨150, 1000, 100, 1000⟩)
-- No disparity: equal numbers.
#guard !Disparity.holds counts2 (.figures ⟨100, 1000, 100, 1000⟩)

/-! ## Case 71/85: married women and unemployment benefit -/

/-- The breadwinner rule applied only to married women. -/
def breadwinner : Rule :=
  { person := .interrupted .involuntaryUnemployment, scheme := .statutory .unemployment,
    aspect := .scopeAndAccess, treatment := .direct }

#guard !breadwinner.compliant allKept counts2
#guard breadwinner.mustAbolish allKept counts2

/-! ## Art. 4(2) and Art. 3(2) -/

/-- A maternity benefit paid only to women. -/
def maternity : Rule :=
  { person := .employed, scheme := .statutory .sickness, treatment := .direct,
    maternityProtection := true }

#guard maternity.compliant noExclusions counts2

/-- A widow's pension with no widower's equivalent: survivors' benefits, outside Art. 3. -/
def widowsPension : Rule :=
  { person := .retired, scheme := .survivors, treatment := .direct }

#guard widowsPension.compliant noExclusions counts2

/-- A child supplement to an invalidity benefit paid only to fathers: a family benefit granted as
    an increase of an Art. 3(1)(a) benefit, so in scope. -/
def childSupplement : Rule :=
  { person := .invalided, scheme := .family (some .invalidity), aspect := .benefitCalculation,
    treatment := .direct }

#guard !childSupplement.compliant allKept counts2

/-! ## Art. 6 -/

#guard Remedies.compliant ⟨true, true⟩
#guard !Remedies.compliant ⟨false, true⟩

/-! ## Arts. 8 and 9: dates -/

#guard transpositionDeadline == ⟨1984, 12, 23⟩
#guard reportInformationDeadline == ⟨1985, 12, 23⟩
#guard computedTranspositionLastDay == ⟨1984, 12, 22⟩
#guard computedReportLastDay == ⟨1985, 12, 22⟩
#guard !directlyApplicable ⟨1984, 12, 22⟩
#guard directlyApplicable ⟨1984, 12, 23⟩
#guard directlyApplicable ⟨2026, 12, 11⟩

end EuLaw.Social.EqualTreatmentSocialSecurityTests
