import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.CriminalProcedure.PresumptionOfInnocence
import EuLawLean.CriminalProcedure.VictimsRights

/-!
# Directive 2011/36/EU: trafficking in human beings

Source: Directive 2011/36/EU of the European Parliament and of the Council of 5 April 2011 on
preventing and combating trafficking in human beings and protecting its victims, and replacing
Council Framework Decision 2002/629/JHA, OJ L 101, 15.4.2011, p. 1, ELI
<http://data.europa.eu/eli/dir/2011/36/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32011L0036> and the consolidated version
`02011L0036-20240714`).

## Version used and amendments checked

The only amending act recorded by CELLAR is Directive (EU) 2024/1712 of 13 June 2024
(OJ L, 2024/1712, 24.6.2024, ELI <http://data.europa.eu/eli/dir/2024/1712/oj>), read on CELLAR
(`32024L1712`). It entered into force on the twentieth day after publication, 14 July 2024
(its Art. 3), the date of the consolidated version, and Member States had to comply with it by
15 July 2026 (its Art. 2(1)). On 11 December 2026 the amended wording is therefore the one due,
and this module models the amended wording. The original wording (read in `32011L0036`) is
modelled only where the two differ for the offence: the forms of exploitation of Art. 2(3), the
surrogacy proviso of Art. 2(5), Art. 4(3), the optional sanctions of Art. 6 and the new offence of
Art. 18a (`Version`). Art. 7 (seizure and confiscation) was deleted by Directive 2024/1712
(its Art. 1(5)). Pending proposals were not checked against their text; none is modelled.

Denmark is not bound (recital 36 of the 2011 Directive, recital 37 of Directive 2024/1712);
Ireland opted in to both (recital 34 of 2011, recital 36 of 2024/1712). The `State` type of
`PresumptionOfInnocence` is reused, and `VictimsRights.isChild` and `VictimsRights.presumedChild`
(Directive 2012/29/EU, to which Arts. 11, 12 and 14 refer) are reused for the age rules.
No judgment of the Court of Justice is linked to the Directive by CELLAR; none is cited.

## Checked figures and rules

* Art. 2(1): act (recruitment, transportation, transfer, harbouring, reception, including the
  exchange or transfer of control), means (threat or use of force, other coercion, abduction,
  fraud, deception, abuse of power or of a position of vulnerability, payments or benefits to
  achieve the consent of a person having control over another), purpose of exploitation; the
  acts must be intentional. Art. 2(2): position of vulnerability. Art. 2(3): forms of
  exploitation as a minimum; surrogacy, forced marriage and illegal adoption added by 2024/1712.
  Art. 2(4): consent irrelevant where any means was used. Art. 2(5): a child is trafficked even
  without any means, except (since 2024/1712) for the exploitation of surrogacy unless the
  surrogate mother is a child. Art. 2(6): child means below 18.
* Art. 3: incitement, aiding and abetting, and attempt are punishable.
* Art. 4(1): maximum penalty of at least five years; Art. 4(2): at least 10 years where the
  victim was particularly vulnerable (child victims at least), criminal organisation, life
  endangered deliberately or by gross negligence, serious violence or particularly serious harm.
  Art. 4(3): public officials and (since 2024/1712) ICT dissemination of sexual images are
  aggravating circumstances under national law, with no figure. Art. 4(4): Art. 3 offences,
  effective, proportionate and dissuasive penalties, no figure.
* Art. 5: liability of legal persons for offences under Arts. 2, 3 and 18a(1) committed for their
  benefit by a person with a leading position (power of representation, decisions, control) or
  made possible by lack of supervision; States, public bodies exercising State authority and
  public international organisations are not legal persons (5(4)).
* Art. 6: fines are mandatory; the other sanctions of points (a) to (h) are optional examples
  (point (h), publication, where there is a public interest). The original wording had five.
* Art. 8: authorities are entitled (not obliged) not to prosecute or punish victims for acts
  they were compelled to commit as a direct consequence of trafficking.
* Art. 9: investigation not dependent on the victim's report, proceedings continue after a
  withdrawn statement (Arts. 2, 3, 18a(1)); prosecution after majority (Arts. 2 and 3).
* Art. 10: mandatory jurisdiction (territory in whole or in part, nationals), optional grounds
  with information to the Commission, and the waiver of the conditions of 10(3) ("shall" for
  nationals, "may" for the optional grounds; Arts. 2 and 3 only).
* Arts. 11 and 11a: assistance from a reasonable-grounds indication, not conditional on
  cooperation, consensual and informed, minimum content; right to apply for international
  protection while assisted. Art. 12: free legal counselling and representation where resources
  are insufficient; the four points of 12(4).
* Arts. 13 to 16: presumption of minority (13(2)), guardian (14(2)), representative (15(1)),
  free legal aid for children unless they have sufficient resources (15(2)), interview rules
  (15(3)), unaccompanied children (16(3), 16(4)). Art. 17: access to compensation schemes.
* Art. 18a: knowingly using services of a trafficking victim exploited to render them.
* Art. 19: national anti-trafficking coordinators, mandatory and optional tasks.
  Art. 19a(3): statistics by 30 September, at the latest 31 December, for the previous year.
  Art. 19b: action plans by 15 July 2028, reviewed at most every 5 years, communicated within
  3 months.
* Arts. 21 to 25: Framework Decision 2002/629/JHA replaced; transposition 6 April 2013; reports
  6 April 2015, 6 April 2016 and 15 July 2030; entry into force on publication (15 April 2011).

## Assumptions

* The national offence is the object of comparison: the Directive sets minimum rules, so the
  model says what a Member State must make punishable (`mustBePunishable`), never what it may
  not punish. An unlisted form of exploitation (`other`) is not required, which does not mean it
  may not be punished.
* One purpose of exploitation per charge; several purposes are several charges.
* Surrogacy, forced marriage and illegal adoption mean the form as such. Recital 6 of Directive
  2024/1712 says such conduct could already fall within the original offence where all its
  criteria were met: such conduct is charged under the form listed in 2011 (for instance
  forced labour or services, or sexual exploitation), and the original wording is not read as
  excluding it.
* Art. 2(5): a surrogacy charge without a recorded age of the surrogate mother
  (`surrogateMotherAge = none`) is treated as one with an adult surrogate mother.
* Art. 9(2): the age of majority is national law; `majorityDate` takes 18 as the usual case.
* Art. 19b: three months and five years are counted with `Date.addMonths`, without the
  working-day extension of Regulation 1182/71.
* The means "payments or benefits to achieve the consent of a person having control" is not the
  victim's consent; the victim's consent is a separate input, which Art. 2 never uses as an
  element. Art. 2(4) is modelled as a constraint on national law: a consent defence is compliant
  only if it never removes liability where the Directive requires it.
* Art. 2(5) second sentence: "the surrogate mother" is an input distinct from the trafficked
  person (the person involved may be the child born of the surrogacy).
* "Particularly vulnerable" (Art. 4(2)(a)) is an input; a child victim is always particularly
  vulnerable, not conversely. The presumption of minority of Art. 13(2) serves assistance under
  Arts. 14 and 15 only and is not used for Arts. 2(5) or 4(2)(a).
* Art. 23(1) still refers to "Article 18(4)", which the replaced Art. 18 no longer contains; the
  report date is modelled as written.
* Qualitative duties (effective, proportionate and dissuasive; appropriate; sufficient period)
  are Boolean inputs assessed by the national authority or court.

Not modelled: Art. 1 (subject matter), Art. 18 (prevention), Art. 18b (training) and Art. 20
(EU anti-trafficking coordinator) as rules with no computable content; Art. 19a(2) beyond the
list of data items.
-/

namespace EuLaw.CriminalProcedure.Trafficking

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates, versions and addressees (Arts. 21 to 25) -/

/-- Date of adoption of the Directive (5 April 2011), Art. 24 read with the signature. -/
def adoption : Date := ⟨2011, 4, 5⟩

/-- Art. 24: publication in OJ L 101 of 15 April 2011. -/
def publication : Date := ⟨2011, 4, 15⟩

/-- Art. 24: entry into force on the day of publication. -/
def entryIntoForce : Date := publication

/-- Art. 22(1): transposition deadline, 6 April 2013. -/
def transpositionDeadline : Date := ⟨2013, 4, 6⟩

/-- Art. 23(1): first Commission report on compliance, 6 April 2015. -/
def complianceReportDue : Date := ⟨2015, 4, 6⟩

/-- Art. 23(2): Commission report on the criminalisation of the use of services, 6 April 2016. -/
def useOfServicesReportDue : Date := ⟨2016, 4, 6⟩

/-- Art. 23(3) (added by Directive 2024/1712): Commission report, 15 July 2030. -/
def amendedReportDue : Date := ⟨2030, 7, 15⟩

/-- Directive 2024/1712: publication in the OJ L series on 24 June 2024 (Art. 3 of that act
    starts from it). -/
def amendmentPublication : Date := ⟨2024, 6, 24⟩

/-- Directive 2024/1712, Art. 3: entry into force on the twentieth day after publication. -/
def amendmentInForce : Date :=
  Institutions.OfficialJournal.entryIntoForce amendmentPublication none

/-- Directive 2024/1712, Art. 2(1): Member States comply by 15 July 2026. -/
def amendmentTransposition : Date := ⟨2026, 7, 15⟩

/-- Wording of the Directive whose obligations are due (Art. 22 and Directive 2024/1712,
    Art. 2(1)). -/
inductive Version where
  /-- The 2011 wording (Art. 22(1): from 6 April 2013). -/
  | original
  /-- The wording as amended by Directive 2024/1712 (from 15 July 2026). -/
  | amended2024
  deriving DecidableEq, Repr

/-- Helper for Arts. 2(3), 2(5), 4(3), 6 and 18a: does the wording contain the 2024/1712
    amendments? -/
def Version.amended : Version → Bool
  | .original => false
  | .amended2024 => true

/-- Art. 22(1) and Directive 2024/1712, Art. 2(1): the wording whose obligations are due on a
    date; `none` before 6 April 2013. -/
def obligationsVersion (d : Date) : Option Version :=
  if d < transpositionDeadline then none
  else if d < amendmentTransposition then some .original
  else some .amended2024

/-- Art. 25 with recitals 34 and 36 (2011) and recitals 36 and 37 of Directive 2024/1712:
    Denmark is not bound; Ireland opted in under Protocol No 21. -/
def bound : State → Bool
  | .denmark => false
  | .ireland => true
  | .otherMemberState => true

/-- Art. 21: Framework Decision 2002/629/JHA is replaced for the Member States taking part. -/
def frameworkDecisionReplaced (s : State) : Bool := bound s

/-- Directive 2024/1712, Art. 3: in force on 14 July 2024, the date of the consolidated
    version. -/
theorem amendmentInForce_eq : amendmentInForce = ⟨2024, 7, 14⟩ := by decide

/-- Arts. 22 to 24 and Directive 2024/1712: the dates are in order. -/
theorem dates_in_order :
    adoption ≤ entryIntoForce ∧ entryIntoForce ≤ transpositionDeadline ∧
    transpositionDeadline ≤ complianceReportDue ∧ complianceReportDue ≤ useOfServicesReportDue ∧
    useOfServicesReportDue ≤ amendmentPublication ∧ amendmentPublication ≤ amendmentInForce ∧
    amendmentInForce ≤ amendmentTransposition ∧ amendmentTransposition ≤ amendedReportDue := by
  decide

/-- Directive 2024/1712, Art. 2(1): on 11 December 2026 the amended wording is due. -/
theorem amended_applies_on_11_december_2026 :
    obligationsVersion ⟨2026, 12, 11⟩ = some .amended2024 := by decide

/-- Art. 25: Denmark is the only Member State not bound. -/
theorem bound_iff (s : State) : bound s = false ↔ s = .denmark := by
  cases s <;> decide

/-! ## Art. 2: the offence -/

/-- Art. 2(1): the acts. -/
inductive Act where
  /-- Art. 2(1): recruitment. -/
  | recruitment
  /-- Art. 2(1): transportation. -/
  | transportation
  /-- Art. 2(1): transfer. -/
  | transfer
  /-- Art. 2(1): harbouring. -/
  | harbouring
  /-- Art. 2(1): reception. -/
  | reception
  /-- Art. 2(1): exchange or transfer of control over the person. -/
  | exchangeOfControl
  deriving DecidableEq, Repr

/-- Art. 2(1): the means. -/
inductive Means where
  /-- Art. 2(1): threat of force. -/
  | threatOfForce
  /-- Art. 2(1): use of force. -/
  | useOfForce
  /-- Art. 2(1): other forms of coercion. -/
  | otherCoercion
  /-- Art. 2(1): abduction. -/
  | abduction
  /-- Art. 2(1): fraud. -/
  | fraud
  /-- Art. 2(1): deception. -/
  | deception
  /-- Art. 2(1): abuse of power. -/
  | abuseOfPower
  /-- Art. 2(1) and (2): abuse of a position of vulnerability. -/
  | abuseOfVulnerability
  /-- Art. 2(1): giving or receiving payments or benefits to achieve the consent of a person
      having control over another person. -/
  | paymentsToControllingPerson
  deriving DecidableEq, Repr

/-- Art. 2(3): forms of exploitation. -/
inductive Exploitation where
  /-- Art. 2(3): exploitation of the prostitution of others. -/
  | prostitution
  /-- Art. 2(3): other forms of sexual exploitation. -/
  | otherSexual
  /-- Art. 2(3): forced labour or services, including begging. -/
  | forcedLabourOrServices
  /-- Art. 2(3): slavery or practices similar to slavery. -/
  | slavery
  /-- Art. 2(3): servitude. -/
  | servitude
  /-- Art. 2(3): exploitation of criminal activities. -/
  | criminalActivities
  /-- Art. 2(3): removal of organs. -/
  | organRemoval
  /-- Art. 2(3) as amended by Directive 2024/1712: exploitation of surrogacy. -/
  | surrogacy
  /-- Art. 2(3) as amended by Directive 2024/1712: exploitation of forced marriage. -/
  | forcedMarriage
  /-- Art. 2(3) as amended by Directive 2024/1712: exploitation of illegal adoption. -/
  | illegalAdoption
  /-- Art. 2(3) ("as a minimum"): a form added by national law only. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(3): the forms listed in a wording; the three forms added by Directive 2024/1712 are
    not listed in the original wording. -/
def Exploitation.listedIn (v : Version) : Exploitation → Bool
  | .surrogacy | .forcedMarriage | .illegalAdoption => v.amended
  | .other => false
  | _ => true

/-- Helper for Art. 2(5): is the purpose the exploitation of surrogacy? -/
def Exploitation.isSurrogacy : Exploitation → Bool
  | .surrogacy => true
  | _ => false

/-- Art. 2(2): a position of vulnerability exists where the person has no real or acceptable
    alternative but to submit to the abuse. -/
def positionOfVulnerability (noRealOrAcceptableAlternative : Bool) : Bool :=
  noRealOrAcceptableAlternative

/-- Art. 2(1) and (2): a means counts; abuse of vulnerability needs a position of
    vulnerability. -/
def Means.counts (noRealAlternative : Bool) : Means → Bool
  | .abuseOfVulnerability => positionOfVulnerability noRealAlternative
  | _ => true

/-- The facts of a charge under Art. 2. -/
structure Conduct where
  /-- Art. 2(1): the act, if any. -/
  act : Option Act
  /-- Art. 2(1): the act was intentional. -/
  intentional : Bool
  /-- Art. 2(1): the means used (possibly none). -/
  means : List Means
  /-- Art. 2(2): the person had no real or acceptable alternative but to submit. -/
  noRealAlternative : Bool
  /-- Art. 2(1) and (3): the purpose of exploitation (one per charge). -/
  purpose : Exploitation
  /-- Art. 2(5) and (6): age of the person subjected to the act. -/
  victimAge : Nat
  /-- Art. 2(5) second sentence: age of the surrogate mother, if the purpose is surrogacy. -/
  surrogateMotherAge : Option Nat
  /-- Art. 2(4): the victim consented to the exploitation, intended or actual. -/
  victimConsent : Bool
  deriving Repr

/-- Art. 2(1): at least one means was used. -/
def meansUsed (c : Conduct) : Bool := c.means.any (Means.counts c.noRealAlternative)

/-- Art. 2(5) and (6): the conduct involves a child, a person below 18. -/
def childInvolved (c : Conduct) : Bool := VictimsRights.isChild c.victimAge

/-- Art. 2(5) second sentence and (6): the surrogate mother is a child. -/
def surrogateMotherChild (c : Conduct) : Bool :=
  match c.surrogateMotherAge with
  | some a => VictimsRights.isChild a
  | none => false

/-- Art. 2(5): the child rule (no means needed) applies; since Directive 2024/1712 not to the
    exploitation of surrogacy unless the surrogate mother is a child. -/
def childRuleApplies (v : Version) (c : Conduct) : Bool :=
  childInvolved c && (!v.amended || !c.purpose.isSurrogacy || surrogateMotherChild c)

/-- Art. 2(1) and (5): the means element is satisfied, by a means or by the child rule. -/
def meansOrChild (v : Version) (c : Conduct) : Bool := meansUsed c || childRuleApplies v c

/-- Art. 2: the conduct must be punishable as trafficking in human beings under the wording
    `v` (a minimum: Member States may go further). -/
def mustBePunishable (v : Version) (c : Conduct) : Bool :=
  c.intentional && c.act.isSome && c.purpose.listedIn v && meansOrChild v c

/-- Art. 2(4) and (5): the victim's consent is irrelevant where a means was used, and for a
    child within Art. 2(5). -/
def consentIrrelevant (v : Version) (c : Conduct) : Bool := meansOrChild v c

/-- Art. 2: a national offence (a predicate on the facts) complies if it makes punishable every
    conduct that must be punishable. -/
def Compliant (v : Version) (national : Conduct → Bool) : Prop :=
  ∀ c, mustBePunishable v c = true → national c = true

/-- Art. 2(4): a national offence with a general consent defence. -/
def withConsentDefence (base : Conduct → Bool) (c : Conduct) : Bool :=
  base c && !c.victimConsent

/-- Art. 2(4): a national offence whose consent defence is confined to cases where the
    Directive does not declare consent irrelevant. -/
def withConfinedConsentDefence (v : Version) (base : Conduct → Bool) (c : Conduct) : Bool :=
  base c && (consentIrrelevant v c || !c.victimConsent)

/-- Art. 2: consent is not an element of the offence. -/
theorem mustBePunishable_consent (v : Version) (c : Conduct) (b : Bool) :
    mustBePunishable v { c with victimConsent := b } = mustBePunishable v c := rfl

/-- Art. 2(4): where a means was used, consent is irrelevant. -/
theorem consent_irrelevant_of_means (v : Version) (c : Conduct) (h : meansUsed c = true) :
    consentIrrelevant v c = true := by
  simp [consentIrrelevant, meansOrChild, h]

/-- Arts. 2(4) and 2(5): consent is irrelevant in every case that must be punishable. -/
theorem consentIrrelevant_of_mustBePunishable (v : Version) (c : Conduct)
    (h : mustBePunishable v c = true) : consentIrrelevant v c = true := by
  simp only [mustBePunishable, Bool.and_eq_true] at h
  exact h.2

/-- Art. 2(4): a consent defence confined to cases where consent is not irrelevant complies. -/
theorem confinedConsentDefence_compliant (v : Version) :
    Compliant v (withConfinedConsentDefence v (mustBePunishable v)) := by
  intro c h
  simp [withConfinedConsentDefence, h, consentIrrelevant_of_mustBePunishable v c h]

/-- Witness for Art. 2(4): an adult deceived into forced labour who agreed to the work. -/
def deceivedConsentingAdult : Conduct :=
  { act := some .recruitment, intentional := true, means := [.deception],
    noRealAlternative := false, purpose := .forcedLabourOrServices, victimAge := 30,
    surrogateMotherAge := none, victimConsent := true }

/-- Art. 2(4): a general consent defence does not comply, under either wording. -/
theorem consentDefence_not_compliant (v : Version) :
    ¬ Compliant v (withConsentDefence (mustBePunishable v)) := by
  intro h
  have := h deceivedConsentingAdult (by cases v <;> decide)
  cases v <;> exact absurd this (by decide)

/-- Art. 2(5): for a child no means is needed, if the purpose is not surrogacy or the
    surrogate mother is a child. -/
theorem child_no_means_needed (v : Version) (c : Conduct) (hc : childInvolved c = true)
    (hi : c.intentional = true) (ha : c.act.isSome = true) (hl : c.purpose.listedIn v = true)
    (hs : c.purpose.isSurrogacy = false ∨ surrogateMotherChild c = true) :
    mustBePunishable v c = true := by
  simp only [mustBePunishable, meansOrChild, childRuleApplies, hc, hi, ha, hl]
  rcases hs with hs | hs <;> simp [hs]

/-- Art. 2(5) with Art. 2(4): for a child within Art. 2(5) consent is irrelevant even without
    any means. -/
theorem child_consent_irrelevant (v : Version) (c : Conduct) (hc : childInvolved c = true)
    (hs : c.purpose.isSurrogacy = false) : consentIrrelevant v c = true := by
  simp [consentIrrelevant, meansOrChild, childRuleApplies, hc, hs]

/-- Art. 2(1): for an adult, without a means the conduct need not be punishable. -/
theorem adult_needs_means (v : Version) (c : Conduct) (hc : childInvolved c = false)
    (hm : meansUsed c = false) : mustBePunishable v c = false := by
  simp [mustBePunishable, meansOrChild, childRuleApplies, hc, hm]

/-- Art. 2(1): without intent the conduct need not be punishable. -/
theorem unintentional_not_required (v : Version) (c : Conduct) (h : c.intentional = false) :
    mustBePunishable v c = false := by
  simp [mustBePunishable, h]

/-- Counterexample to Art. 2(5) without the proviso: a newborn transferred for the
    exploitation of an adult surrogate mother, with no means. -/
def newbornSurrogacy : Conduct :=
  { act := some .transfer, intentional := true, means := [], noRealAlternative := false,
    purpose := .surrogacy, victimAge := 0, surrogateMotherAge := some 30,
    victimConsent := false }

/-- Art. 2(5) second sentence: the child rule does not reach surrogacy with an adult
    surrogate mother. -/
theorem surrogacy_proviso : mustBePunishable .amended2024 newbornSurrogacy = false := by decide

/-- Art. 2(5) second sentence: a child surrogate mother is covered without any means. -/
theorem child_surrogate_covered :
    mustBePunishable .amended2024
      { newbornSurrogacy with victimAge := 16, surrogateMotherAge := some 16 } = true := by
  decide

/-- Art. 2(3): the exploitation of surrogacy as such was not a listed form in the original
    wording (recital 6 of Directive 2024/1712: such conduct could already fall under a form
    listed in 2011, which is then the purpose charged). -/
theorem surrogacy_not_listed_2011 (c : Conduct) (h : c.purpose = .surrogacy) :
    mustBePunishable .original c = false := by
  simp [mustBePunishable, h, Exploitation.listedIn, Version.amended]

/-- Art. 2 as amended by Directive 2024/1712 extends the original wording. -/
theorem amended_extends_original (c : Conduct) (h : mustBePunishable .original c = true) :
    mustBePunishable .amended2024 c = true := by
  cases hp : c.purpose <;>
    simp_all [mustBePunishable, meansOrChild, childRuleApplies, Exploitation.listedIn,
      Exploitation.isSurrogacy, Version.amended]

/-- Art. 2(1) and (2): abuse of vulnerability without a position of vulnerability is not a
    means. -/
theorem vulnerability_needs_position :
    meansUsed { deceivedConsentingAdult with means := [.abuseOfVulnerability] } = false := by
  decide

/-- Non-vacuity for Art. 2: the deceived adult must be punishable under both wordings. -/
theorem deceivedConsentingAdult_punishable (v : Version) :
    mustBePunishable v deceivedConsentingAdult = true := by
  cases v <;> decide

/-! ## Art. 3 and the offences reached by each provision -/

/-- Art. 3: forms of participation that must be punishable. -/
inductive Participation where
  /-- Art. 3: inciting. -/
  | incitement
  /-- Art. 3: aiding and abetting. -/
  | aidingAbetting
  /-- Art. 3: attempting. -/
  | attempt
  deriving DecidableEq, Repr

/-- Art. 3: every listed form of participation in an Art. 2 offence is punishable. -/
def participationPunishable : Participation → Bool := fun _ => true

/-- The offences of the Directive: Art. 2, Art. 3 and Art. 18a(1). -/
inductive Offence where
  /-- Art. 2: trafficking in human beings. -/
  | trafficking
  /-- Art. 3: incitement, aiding and abetting, attempt. -/
  | ancillary
  /-- Art. 18a(1) (added by Directive 2024/1712): knowing use of services of a victim. -/
  | useOfServices
  deriving DecidableEq, Repr

/-- Art. 18a: the offence exists in a wording; Art. 18a(1) only since Directive 2024/1712. -/
def Offence.exists (v : Version) : Offence → Bool
  | .useOfServices => v.amended
  | _ => true

/-- Arts. 4, 5, 8, 9, 10, 11(2) and 15: provisions whose scope is defined by a list of
    offences. -/
inductive Provision where
  /-- Art. 4(1) to (3): penalties for Art. 2 offences. -/
  | art4_1to3
  /-- Arts. 5 and 6(2): liability and sanctions of legal persons. -/
  | art5
  /-- Art. 8: non-prosecution of victims for acts compelled by Art. 2 acts. -/
  | art8
  /-- Art. 9(1): investigation not dependent on a report. -/
  | art9_1
  /-- Art. 9(2) to (4): prosecution after majority, training, investigative tools. -/
  | art9_2to4
  /-- Art. 10(1) and (2): jurisdiction. -/
  | art10_1and2
  /-- Art. 10(3): waiver of conditions for offences outside the territory. -/
  | art10_3
  /-- Arts. 11(2) and 15(3) to (5): assistance and child interviews. -/
  | art11_2and15
  deriving DecidableEq, Repr

/-- Arts. 4, 5, 6(2), 8, 9, 10, 11(2) and 15: the offences each provision reaches. Arts. 5,
    6(2), 9(1) and 10(1)-(2) reach Arts. 2, 3 and 18a(1); Arts. 9(2)-(4), 10(3), 11(2) and
    15(3)-(5) reach Arts. 2 and 3; Arts. 4(1)-(3) and 8 reach Art. 2 only. -/
def Provision.reaches : Provision → Offence → Bool
  | _, .trafficking => true
  | .art4_1to3, _ => false
  | .art8, _ => false
  | .art5, _ => true
  | .art9_1, _ => true
  | .art10_1and2, _ => true
  | .art9_2to4, o => o == .ancillary
  | .art10_3, o => o == .ancillary
  | .art11_2and15, o => o == .ancillary

/-- Arts. 9(2), 10(3) and 15: the Art. 18a offence is outside the provisions limited to
    Arts. 2 and 3. -/
theorem useOfServices_outside_art10_3 :
    Provision.reaches .art10_3 .useOfServices = false ∧
    Provision.reaches .art9_2to4 .useOfServices = false ∧
    Provision.reaches .art11_2and15 .useOfServices = false := by decide

/-- Art. 5(1): legal persons can be liable for every offence of the Directive. -/
theorem art5_reaches_all (o : Offence) : Provision.reaches .art5 o = true := by
  cases o <;> rfl

/-! ## Art. 4: penalties -/

/-- Art. 4(2): circumstances that raise the minimum maximum to 10 years. -/
inductive Aggravation where
  /-- Art. 4(2)(a): particularly vulnerable victim (child victims at least). -/
  | particularlyVulnerable
  /-- Art. 4(2)(b): within the framework of a criminal organisation (FD 2008/841/JHA). -/
  | criminalOrganisation
  /-- Art. 4(2)(c): life endangered deliberately or by gross negligence. -/
  | endangeredLife
  /-- Art. 4(2)(d): serious violence or particularly serious harm, physical or psychological. -/
  | seriousViolenceOrHarm
  deriving DecidableEq, Repr

/-- Art. 4(1), (2) and (4), Art. 18a(2): minimum of the national maximum penalty in years;
    `none` where the Directive sets no figure (Art. 3 offences, Art. 18a). A child victim is
    always particularly vulnerable (Art. 4(2)(a)). -/
def minMaxYears (o : Offence) (aggr : List Aggravation) (childVictim : Bool) : Option Nat :=
  match o with
  | .trafficking => some (if childVictim || !aggr.isEmpty then 10 else 5)
  | _ => none

/-- Art. 4: the national maximum complies with the minimum of the Directive. -/
def nationalMaxCompliant (o : Offence) (aggr : List Aggravation) (childVictim : Bool)
    (nationalMaxYears : Nat) : Bool :=
  match minMaxYears o aggr childVictim with
  | some m => decide (m ≤ nationalMaxYears)
  | none => true

/-- Art. 4(1): the basic offence, at least five years. -/
theorem basic_five : minMaxYears .trafficking [] false = some 5 := rfl

/-- Art. 4(2)(a): a child victim raises the minimum to 10 years. -/
theorem child_ten (aggr : List Aggravation) : minMaxYears .trafficking aggr true = some 10 := by
  simp [minMaxYears]

/-- Art. 4(2): any one aggravation raises the minimum to 10 years. -/
theorem aggravated_ten (a : Aggravation) (aggr : List Aggravation) (b : Bool) :
    minMaxYears .trafficking (a :: aggr) b = some 10 := by
  simp [minMaxYears]

/-- Art. 4(1) and (2): the minimum is between 5 and 10 years. -/
theorem minMaxYears_bounds (aggr : List Aggravation) (b : Bool) :
    ∃ m, minMaxYears .trafficking aggr b = some m ∧ 5 ≤ m ∧ m ≤ 10 := by
  simp only [minMaxYears]
  split <;> exact ⟨_, rfl, by omega, by omega⟩

/-- Art. 4: compliance is monotone in the national maximum. -/
theorem nationalMaxCompliant_mono (o : Offence) (aggr : List Aggravation) (b : Bool)
    {x y : Nat} (hxy : x ≤ y) (h : nationalMaxCompliant o aggr b x = true) :
    nationalMaxCompliant o aggr b y = true := by
  unfold nationalMaxCompliant at *
  split at h <;> simp_all <;> omega

/-- Art. 4: an eight-year maximum is enough for the basic offence but not for a child victim. -/
theorem eight_years_example :
    nationalMaxCompliant .trafficking [] false 8 = true ∧
    nationalMaxCompliant .trafficking [] true 8 = false := by decide

/-- Art. 4(3): aggravating circumstances under national law, with no figure. -/
inductive NationalAggravating where
  /-- Art. 4(3)(a): committed by public officials in the performance of their duties. -/
  | publicOfficial
  /-- Art. 4(3)(b) (added by Directive 2024/1712): dissemination of sexual images of the
      victim by means of information and communication technologies. -/
  | ictSexualImages
  deriving DecidableEq, Repr

/-- Art. 4(3): the circumstances to be regarded as aggravating in a wording. -/
def nationalAggravating (v : Version) : List NationalAggravating :=
  if v.amended then [.publicOfficial, .ictSexualImages] else [.publicOfficial]

/-! ## Arts. 5 and 6: legal persons -/

/-- Art. 5(1)(a) to (c): the bases of a leading position. -/
inductive LeadingBasis where
  /-- Art. 5(1)(a): power of representation. -/
  | representation
  /-- Art. 5(1)(b): authority to take decisions on behalf of the legal person. -/
  | decisions
  /-- Art. 5(1)(c): authority to exercise control within the legal person. -/
  | control
  deriving DecidableEq, Repr

/-- The facts relevant to Art. 5. -/
structure EntityCase where
  /-- Art. 5(4): legal personality under the applicable law. -/
  hasLegalPersonality : Bool
  /-- Art. 5(4): a State or public body in the exercise of State authority. -/
  stateAuthority : Bool
  /-- Art. 5(4): a public international organisation. -/
  internationalOrganisation : Bool
  /-- Arts. 5(1) and (2): the offence committed. -/
  offence : Offence
  /-- Arts. 5(1) and (2): committed for the benefit of the legal person. -/
  forBenefit : Bool
  /-- Art. 5(1): committed by a person with a leading position, on this basis. -/
  leader : Option LeadingBasis
  /-- Art. 5(2): committed by a person under its authority, made possible by the lack of
      supervision or control by a leading person. -/
  lackOfSupervision : Bool
  deriving Repr

/-- Art. 5(4): the entity is a legal person for the Directive. -/
def isLegalPerson (e : EntityCase) : Bool :=
  e.hasLegalPersonality && !e.stateAuthority && !e.internationalOrganisation

/-- Art. 5(1) and (2): the legal person can be held liable. Liability does not exclude
    proceedings against the natural persons (Art. 5(3)). -/
def legalPersonLiable (v : Version) (e : EntityCase) : Bool :=
  isLegalPerson e && e.offence.exists v && Provision.reaches .art5 e.offence && e.forBenefit &&
    (e.leader.isSome || e.lackOfSupervision)

/-- Art. 5(4): a public body exercising State authority is never liable. -/
theorem state_not_liable (v : Version) (e : EntityCase) (h : e.stateAuthority = true) :
    legalPersonLiable v e = false := by
  simp [legalPersonLiable, isLegalPerson, h]

/-- Arts. 5(1) and (2): no benefit, no liability. -/
theorem no_benefit_not_liable (v : Version) (e : EntityCase) (h : e.forBenefit = false) :
    legalPersonLiable v e = false := by
  simp [legalPersonLiable, h]

/-- Art. 5 and Art. 18a: no liability for the use of services under the original wording. -/
theorem useOfServices_original (e : EntityCase) (h : e.offence = .useOfServices) :
    legalPersonLiable .original e = false := by
  simp [legalPersonLiable, h, Offence.exists, Version.amended]

/-- Art. 6(2): sanctions on legal persons. -/
inductive Sanction where
  /-- Art. 6(2): criminal or non-criminal fines (mandatory). -/
  | fine
  /-- Art. 6(2)(a): exclusion from public benefits or aid. -/
  | exclusionFromBenefits
  /-- Art. 6(2)(b) (added by Directive 2024/1712): exclusion from public funding. -/
  | exclusionFromPublicFunding
  /-- Art. 6(2)(c): disqualification from business activities. -/
  | disqualification
  /-- Art. 6(2)(d) (added by Directive 2024/1712): withdrawal of permits. -/
  | withdrawalOfPermits
  /-- Art. 6(2)(e): judicial supervision. -/
  | judicialSupervision
  /-- Art. 6(2)(f): judicial winding-up. -/
  | windingUp
  /-- Art. 6(2)(g): closure of establishments. -/
  | closure
  /-- Art. 6(2)(h) (added by Directive 2024/1712): publication of the judicial decision, where
      there is a public interest. -/
  | publication
  deriving DecidableEq, Repr

/-- Art. 6(2): the optional sanctions listed in a wording (the list is open: "such as"). -/
def listedOptional (v : Version) : List Sanction :=
  if v.amended then
    [.exclusionFromBenefits, .exclusionFromPublicFunding, .disqualification,
      .withdrawalOfPermits, .judicialSupervision, .windingUp, .closure, .publication]
  else [.exclusionFromBenefits, .disqualification, .judicialSupervision, .windingUp, .closure]

/-- Art. 6(2): the national range of sanctions for legal persons complies if it includes
    fines; the other sanctions are optional examples ("such as"). -/
def art6Compliant (available : List Sanction) : Bool := available.contains .fine

/-- Art. 6(2): without fines the range does not comply. -/
theorem fines_mandatory (l : List Sanction) (h : l.contains .fine = false) :
    art6Compliant l = false := h

/-! ## Arts. 8 to 10 -/

/-- Art. 8: the competent authorities are entitled (not obliged) not to prosecute or punish a
    victim for acts compelled as a direct consequence of an Art. 2 act. -/
def mayRefrainFromProsecuting (victim compelledAsDirectConsequence : Bool) : Bool :=
  victim && compelledAsDirectConsequence

/-- Art. 9(1): national rules comply if investigation does not depend on the victim's report
    and proceedings may continue after the victim withdraws the statement. -/
def art9_1Compliant (dependsOnVictimReport continuesAfterWithdrawal : Bool) : Bool :=
  !dependsOnVictimReport && continuesAfterWithdrawal

/-- Art. 9(2): the date the victim reaches majority (18), from which a sufficient period for
    prosecution must remain where the nature of the act calls for it. -/
def majorityDate (birth : Date) : Date := birth.addMonths (18 * 12)

/-- Art. 10: links between an offence and a Member State. -/
inductive Link where
  /-- Art. 10(1)(a): committed in whole or in part in the territory. -/
  | territory
  /-- Art. 10(1)(b): the offender is a national. -/
  | offenderNational
  /-- Art. 10(2)(a): the victim is a national or habitual resident. -/
  | victimNationalOrResident
  /-- Art. 10(2)(b): for the benefit of a legal person established in the territory. -/
  | legalPersonEstablished
  /-- Art. 10(2)(c): the offender is a habitual resident. -/
  | offenderResident
  deriving DecidableEq, Repr

/-- Art. 10(1): the Member State must establish jurisdiction on this link. -/
def Link.mandatory : Link → Bool
  | .territory | .offenderNational => true
  | _ => false

/-- Art. 10(1): jurisdiction must be established for an offence of the Directive if any link
    is mandatory. -/
def jurisdictionRequired (v : Version) (o : Offence) (links : List Link) : Bool :=
  o.exists v && Provision.reaches .art10_1and2 o && links.any Link.mandatory

/-- Art. 10(2): a Member State establishing jurisdiction on a non-mandatory link must inform
    the Commission. -/
def mustInformCommission (l : Link) (establishes : Bool) : Bool := establishes && !l.mandatory

/-- Art. 10(3): rule on the conditions of double criminality and of a report or denunciation
    from the place of the offence. -/
inductive ConditionRule where
  /-- Art. 10(3): the Member State shall ensure its jurisdiction is not subject to them. -/
  | mustBeWaived
  /-- Art. 10(3): the Member State may waive them. -/
  | mayBeWaived
  /-- Art. 10(3) does not address the case. -/
  | notAddressed
  deriving DecidableEq, Repr

/-- Art. 10(3): for Arts. 2 and 3 offences committed outside the territory, the conditions must
    be waived for nationals (10(1)(b)) and may be waived on the grounds of 10(2). -/
def art10_3Rule (o : Offence) (l : Link) : ConditionRule :=
  if !Provision.reaches .art10_3 o then .notAddressed
  else match l with
    | .territory => .notAddressed
    | .offenderNational => .mustBeWaived
    | _ => .mayBeWaived

/-- Art. 10(1): an offence committed in part in the territory always requires jurisdiction. -/
theorem territory_requires (v : Version) (o : Offence) (h : o.exists v = true)
    (links : List Link) : jurisdictionRequired v o (.territory :: links) = true := by
  cases o <;> simp_all [jurisdictionRequired, Provision.reaches, Link.mandatory]

/-- Art. 10(3): conditions must be waived for nationals only for Arts. 2 and 3 offences. -/
theorem art10_3_useOfServices : art10_3Rule .useOfServices .offenderNational = .notAddressed := by
  decide

/-! ## Arts. 11 to 17: assistance, support and protection of victims -/

/-- Art. 11(2), (3) and (5): assistance is owed from a reasonable-grounds indication, whatever
    the victim's cooperation, and given only with the victim's informed consent. -/
def assistanceProvided (reasonableGrounds cooperates informedConsent : Bool) : Bool :=
  let _ := cooperates
  reasonableGrounds && informedConsent

/-- Art. 11(3): assistance does not depend on cooperation with the investigation. -/
theorem assistance_independent_of_cooperation (r i : Bool) :
    assistanceProvided r false i = assistanceProvided r true i := rfl

/-- Art. 11(5): items of assistance. -/
inductive AssistanceItem where
  /-- Art. 11(5) and (5a): appropriate and safe accommodation, shelters included. -/
  | accommodation
  /-- Art. 11(5): material assistance. -/
  | materialAssistance
  /-- Art. 11(5): necessary medical treatment, psychological assistance included. -/
  | medicalTreatment
  /-- Art. 11(5): counselling and information. -/
  | counsellingAndInformation
  /-- Art. 11(5): translation and interpretation services, where appropriate. -/
  | translationInterpretation
  deriving DecidableEq, Repr

/-- Art. 11(5): the minimum items; translation and interpretation where appropriate. -/
def minimumAssistance (interpretationAppropriate : Bool) : List AssistanceItem :=
  [.accommodation, .materialAssistance, .medicalTreatment, .counsellingAndInformation] ++
    (if interpretationAppropriate then [.translationInterpretation] else [])

/-- Art. 11(5): the assistance offered covers the minimum items. -/
def art11_5Compliant (interpretationAppropriate : Bool) (offered : List AssistanceItem) : Bool :=
  (minimumAssistance interpretationAppropriate).all offered.contains

/-- Art. 11(4)(a) to (c): tasks of the referral mechanisms, plus the focal point. -/
inductive ReferralTask where
  /-- Art. 11(4)(a): minimum standards for detection and early identification. -/
  | identificationStandards
  /-- Art. 11(4)(b): referral to the most appropriate support. -/
  | referral
  /-- Art. 11(4)(c): cooperation arrangements with the asylum authorities. -/
  | asylumCooperation
  /-- Art. 11(4): focal point for cross-border referral. -/
  | crossBorderFocalPoint
  deriving DecidableEq, Repr

/-- Art. 11a(2): a national rule complies if receiving assistance as a victim never bars an
    application for international protection. -/
def art11aCompliant (applicationBarredWhileAssisted : Bool) : Bool := !applicationBarredWhileAssisted

/-- Art. 12(2): legal counselling and representation are free of charge for a victim without
    sufficient financial resources. -/
def adultLegalAidFree (sufficientResources : Bool) : Bool := !sufficientResources

/-- Art. 12(4)(a) to (d): what specific treatment avoids, as far as possible. -/
inductive SecondaryVictimisation where
  /-- Art. 12(4)(a): unnecessary repetition of interviews. -/
  | repeatedInterviews
  /-- Art. 12(4)(b): visual contact with defendants. -/
  | visualContact
  /-- Art. 12(4)(c): evidence in open court. -/
  | openCourt
  /-- Art. 12(4)(d): unnecessary questioning on private life. -/
  | privateLifeQuestions
  deriving DecidableEq, Repr

/-- Art. 13(2): presumption of minority for assistance under Arts. 14 and 15, reusing
    `VictimsRights.presumedChild` (Directive 2012/29/EU, Art. 24(2)). -/
def presumedChildForAssistance (age : Option Nat) (reasonsToBelieveChild : Bool) : Bool :=
  VictimsRights.presumedChild age reasonsToBelieveChild

/-- Art. 14(2): a guardian or representative must be appointed from identification where the
    holders of parental responsibility are precluded by a conflict of interest. -/
def guardianRequired (child identified parentsPrecluded : Bool) : Bool :=
  child && identified && parentsPrecluded

/-- Art. 14(2): a different guardian or representative in case of conflict with the
    guardian. -/
def replaceGuardian (conflictWithGuardian : Bool) : Bool := conflictWithGuardian

/-- Art. 15(1) and Art. 16(4): a representative must be appointed in proceedings where the
    parents are precluded by a conflict of interest, or the child is unaccompanied or separated. -/
def representativeRequired (child parentsPrecluded unaccompaniedOrSeparated : Bool) : Bool :=
  child && (parentsPrecluded || unaccompaniedOrSeparated)

/-- Art. 15(2): legal counselling and representation are free for a child victim unless the
    child has sufficient financial resources. -/
def childLegalAidFree (sufficientResources : Bool) : Bool := !sufficientResources

/-- Art. 15(3)(a) to (f): conditions of interviews with child victims. -/
structure ChildInterviews where
  /-- Art. 15(3)(a): without unjustified delay after reporting. -/
  withoutUnjustifiedDelay : Bool
  /-- Art. 15(3)(b): in adapted premises where necessary. -/
  adaptedPremises : Bool
  /-- Art. 15(3)(c): by or through trained professionals where necessary. -/
  trainedProfessionals : Bool
  /-- Art. 15(3)(d): the same persons, if possible and where appropriate. -/
  samePersons : Bool
  /-- Art. 15(3)(e): as few as possible, only where strictly necessary. -/
  limitedNumber : Bool
  /-- Art. 15(3)(f): accompaniment allowed unless a reasoned decision excludes the person. -/
  accompanimentAllowed : Bool
  deriving Repr

/-- Art. 15(3): interviews comply if every condition is met. -/
def ChildInterviews.compliant (i : ChildInterviews) : Bool :=
  i.withoutUnjustifiedDelay && i.adaptedPremises && i.trainedProfessionals && i.samePersons &&
    i.limitedNumber && i.accompanimentAllowed

/-- Art. 16(3): a guardian is appointed to an unaccompanied child victim where appropriate. -/
def unaccompaniedGuardian (unaccompanied appropriate : Bool) : Bool := unaccompanied && appropriate

/-- Art. 17: victims have access to the existing schemes of compensation for victims of violent
    crimes of intent. -/
def compensationAccess (victim : Bool) : Bool := victim

/-- Arts. 12(2) and 15(2): the defaults differ only in wording; both are free exactly when the
    resources are insufficient. -/
theorem legal_aid_same (b : Bool) : adultLegalAidFree b = childLegalAidFree b := rfl

/-- Art. 13(2): an uncertain age with reasons to believe gives assistance as a child. -/
theorem presumed_child_uncertain : presumedChildForAssistance none true = true := rfl

/-! ## Art. 18a: use of services of a victim -/

/-- Art. 18a(1): the facts of the use of services. -/
structure ServiceUse where
  /-- Art. 18a(1): an intentional act. -/
  intentional : Bool
  /-- Art. 18a(1): services provided by a victim of an Art. 2 offence were used. -/
  usedServicesOfVictim : Bool
  /-- Art. 18a(1): the victim is exploited to render such services. -/
  exploitedToRender : Bool
  /-- Art. 18a(1): the user knows that the provider is a victim of an Art. 2 offence. -/
  knowsVictim : Bool
  deriving Repr

/-- Art. 18a(1): the use of services must be a criminal offence (only since Directive
    2024/1712; Art. 18a(2): effective, proportionate and dissuasive penalties, no figure). -/
def userOffence (v : Version) (s : ServiceUse) : Bool :=
  v.amended && s.intentional && s.usedServicesOfVictim && s.exploitedToRender && s.knowsVictim

/-- Art. 18a(1): without knowledge there is no offence. -/
theorem no_knowledge_no_offence (v : Version) (s : ServiceUse) (h : s.knowsVictim = false) :
    userOffence v s = false := by
  simp [userOffence, h]

/-- Art. 18a: no such offence was required under the original wording. -/
theorem userOffence_original (s : ServiceUse) : userOffence .original s = false := rfl

/-- Non-vacuity for Art. 18a(1). -/
theorem userOffence_witness : userOffence .amended2024 ⟨true, true, true, true⟩ = true := rfl

/-! ## Arts. 19, 19a and 19b: coordinators, statistics and action plans -/

/-- Art. 19(2): tasks of the national anti-trafficking coordinator. -/
inductive CoordinatorTask where
  /-- Art. 19(2): assessments of trends. -/
  | trendAssessment
  /-- Art. 19(2): measuring results, gathering statistics included. -/
  | measuringResults
  /-- Art. 19(2): reporting. -/
  | reporting
  /-- Art. 19(2)(a): contingency response plans (optional). -/
  | contingencyPlans
  /-- Art. 19(2)(b): promoting, coordinating and financing programmes (optional). -/
  | programmes
  deriving DecidableEq, Repr

/-- Art. 19(2): the mandatory tasks. -/
def mandatoryTasks : List CoordinatorTask := [.trendAssessment, .measuringResults, .reporting]

/-- Art. 19(1) and (2): a coordinator or equivalent mechanism with adequate resources and at
    least the mandatory tasks. -/
def art19Compliant (established adequateResources : Bool) (tasks : List CoordinatorTask) :
    Bool :=
  established && adequateResources && mandatoryTasks.all tasks.contains

/-- Art. 19a(3): statistics for `year`, due in principle by 30 September of the next year. -/
def statisticsDue (year : Nat) : Date := ⟨year + 1, 9, 30⟩

/-- Art. 19a(3): where that is not possible, at the latest by 31 December of the next year. -/
def statisticsLatest (year : Nat) : Date := ⟨year + 1, 12, 31⟩

/-- Art. 19a(3): the statistics for `year` are transmitted in time. -/
def statisticsOnTime (year : Nat) (septemberPossible : Bool) (sent : Date) : Bool :=
  decide (sent ≤ if septemberPossible then statisticsDue year else statisticsLatest year)

/-- Art. 19b(1): national anti-trafficking action plans adopted by 15 July 2028. -/
def actionPlanDeadline : Date := ⟨2028, 7, 15⟩

/-- Art. 19b(1): the next review or update is due at the latest five years after adoption or
    the last update. -/
def actionPlanReviewDue (lastAdoptedOrUpdated : Date) : Date :=
  lastAdoptedOrUpdated.addMonths (5 * 12)

/-- Art. 19b(3): the plan and every update are communicated to the Commission within three
    months from adoption. -/
def actionPlanCommunicationDue (adopted : Date) : Date := adopted.addMonths 3

/-- Art. 19a(3): the latest date is never before the normal date. -/
theorem statisticsDue_le_latest (y : Nat) : statisticsDue y ≤ statisticsLatest y := by
  show (statisticsDue y).toDays ≤ (statisticsLatest y).toDays
  simp only [statisticsDue, statisticsLatest, Date.toDays, daysBeforeMonth]
  omega

/-- Art. 19b(1) and (3): for a plan adopted on the deadline, communication is due on
    15 October 2028 and the review on 15 July 2033. -/
theorem actionPlan_dates :
    actionPlanCommunicationDue actionPlanDeadline = ⟨2028, 10, 15⟩ ∧
    actionPlanReviewDue actionPlanDeadline = ⟨2033, 7, 15⟩ := by decide

/-- Art. 19b(3): communication is due after adoption (for a valid date). -/
theorem actionPlan_communication_after {d : Date} (hd : d.Valid) :
    d ≤ actionPlanCommunicationDue d := Date.toDays_le_addMonths hd 3

end EuLaw.CriminalProcedure.Trafficking
