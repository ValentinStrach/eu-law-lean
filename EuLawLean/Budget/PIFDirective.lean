import EuLawLean.Budget.EPPO
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2017/1371: the fight against fraud to the Union's financial interests by means of criminal law (PIF Directive)

## Sources

* Directive (EU) 2017/1371 of the European Parliament and of the Council of 5 July 2017 on the
  fight against fraud to the Union's financial interests by means of criminal law,
  OJ L 198, 28.7.2017, p. 29, CELEX 32017L1371, ELI
  <http://data.europa.eu/eli/dir/2017/1371/oj>.
* Version used: consolidated version 02017L1371-20260531, retrieved from CELLAR on
  11 December 2026. It includes the only amending act recorded by CELLAR, Directive (EU)
  2026/1021 of 29 April 2026 on combatting corruption (M1). By the M1 markers of the
  consolidated text it replaced Art. 2(1)(c), Art. 4(2), Art. 7(3), (4) and (6), Arts. 8 and 9,
  and Art. 12(2) to (9) (separate floors for bribery and misappropriation).
* Directive (EU) 2026/1021, OJ L, 2026/1021, 11.5.2026, ELI
  <http://data.europa.eu/eli/dir/2026/1021/oj>, read on CELLAR on 11 December 2026: Art. 36
  amends this Directive, Art. 37(1) sets the transposition deadline at 1 June 2028 (1 June 2029
  only for its own Arts. 20(5) and 21, which do not concern this Directive), and Art. 39 sets
  entry into force on the twentieth day after publication (31 May 2026).
* The original text of Arts. 7 and 12 (OJ L 198, 28.7.2017, CELEX 32017L1371, read on CELLAR on
  11 December 2026) is modelled as `Version.original`, the 2026 text as `Version.amended2026`;
  `versionAt` switches at the transposition deadline.
* The offences are the type `EuLaw.Budget.EPPO.PifOffence` of the EPPO module (Regulation
  2017/1939, Art. 22(1) of which refers to this Directive); the EUR 10 million and EUR 10 000
  thresholds are those of that module (`EPPO.vatThreshold`, `EPPO.lowDamageThreshold`), and
  the bridge theorems below show that the EPPO's material competence implies the scope of
  Art. 2(2) of this Directive.
* Regulation 2988/95 (`EuLaw.Budget.FinancialInterests`) defines the administrative
  irregularity (its `Conduct` and `Prejudice`), which needs no intent; the criminal offences of
  this Directive are a separate layer with their own conduct elements, so they are not built on
  that type. Art. 14 keeps the administrative penalties of Arts. 4 and 5 of that Regulation
  alongside criminal proceedings.
* Entry into force uses `EuLaw.Institutions.OfficialJournal.entryIntoForce`.

No judgment of the Court of Justice is cited.

## Checked figures and rules

* Art. 2(1): Union's financial interests (Union budget, budgets of the institutions, bodies,
  offices and agencies or managed and monitored by them); legal person (excluding States,
  public bodies in the exercise of State authority and public international organisations).
* Art. 2(2): VAT own resources only for serious offences: intentional acts of Art. 3(2)(d)
  connected with the territory of two or more Member States and a total damage of at least
  EUR 10 000 000.
* Art. 3: the four kinds of fraud (non-procurement expenditure, procurement expenditure with
  the unlawful-gain condition, revenue other than VAT, VAT in cross-border fraudulent schemes),
  criminal when intentional.
* Art. 4: money laundering of property derived from the offences, passive and active bribery in
  the public sector damaging or likely to damage the Union's financial interests,
  misappropriation; public official (Art. 4(4)).
* Art. 5: incitement and aiding and abetting of every offence of Arts. 3 and 4; attempt only of
  Art. 3 and Art. 4(3).
* Art. 6: liability of legal persons for offences committed for their benefit by a person
  with a leading position (representation, decision, control) or made possible by a lack of
  supervision.
* Art. 9: penalties for legal persons must include criminal or non-criminal fines.
* Art. 7 (as amended; original text in `Version.original`): imprisonment as maximum penalty for Arts. 3 and 4; at least four years where
  considerable damage or advantage (Art. 3, Art. 4(1) and (3), and Art. 4(2) without breach of
  duty), at least five years for bribery in breach of duty; considerable presumed above
  EUR 100 000 and always for in-scope VAT fraud; non-criminal penalties allowed below
  EUR 10 000 only for Art. 3(2)(a) to (c) and Art. 4(1) and (3).
* Art. 8: commission within a criminal organisation is an aggravating circumstance.
* Art. 11: mandatory jurisdiction (territory, nationality, Staff Regulations with opt-out),
  optional extensions to be notified, no victim-report condition for nationality jurisdiction.
* Art. 12 (original): prosecution at least five years (three if interruptible) and enforcement
  at least five years for every offence.
* Art. 12 (as amended): prosecution at least five years (three if interruptible) for Art. 3, Art. 4(1) and
  Art. 5, at least eight years (five if interruptible) for Art. 4(2) and (3), where the offence
  is punishable by at least four years; enforcement at least five years (three) and ten years
  (five) respectively.
* Art. 16: the Convention of 26 July 1995 is replaced with effect from 6 July 2019.
* Art. 17: transposition and application by 6 July 2019.
* Art. 18: Commission reports by 6 July 2021, 2022 and 2024.
* Art. 19: entry into force on the twentieth day after publication (17 August 2017).

## Assumptions

* Art. 2(2): the "total damage" is an input in cents; the model does not split it between the
  Union and the Member States.
* Art. 3(2)(b): "at least when committed in order to make an unlawful gain" is a minimum; the
  model gives the conduct Member States must criminalise, not the wider conduct they may.
* Art. 7(3): the presumption of considerable damage or advantage is modelled as a sufficient
  condition; below EUR 100 000 the finding that damage is considerable is a Boolean input
  (national law or the court).
* Art. 7(4): "damage of less than EUR 10 000 or an advantage of less than EUR 10 000" is read as
  requiring both the damage and the advantage involved to be below EUR 10 000.
* Art. 12: incitement, aiding and abetting and attempt (Art. 5) fall in the five-year group of
  Art. 12(2) and (6) even when the principal offence is bribery or misappropriation, following
  the letter of Art. 12(2), (4), (6) and (8).
* Art. 12(6) and (8): "or alternatively" lets each Member State choose the trigger (a penalty of
  more than one year imposed, or an offence punishable by at least four years); the choice is
  an input.
* Directive 2026/1021: the amended text is in force from 31 May 2026, but Member States must
  comply with it only from 1 June 2028 (its Art. 37(1)). The model treats the original text of
  Arts. 7 and 12 as the obligation binding Member States before 1 June 2028 and the amended
  text from that date (`versionAt`). The other amendments (Arts. 2(1)(c), 4(2), 7(6), 8, 9)
  change wording or add references to Directive 2026/1021 and are not switched.
* Art. 12(4) original: the five-year enforcement period "may include extensions" from
  interruption or suspension; the model reads it as a five-year floor with no derogation.

## Not modelled

Art. 1 (subject matter), Art. 10 (freezing and confiscation under Directive 2014/42), Art. 13
(recovery), Art. 14 (interaction with administrative penalties), Art. 15 (cooperation with
OLAF, Eurojust and the EPPO), Art. 20 (addressees), the qualitative duty of Art. 12(1), and the
additional penalties of Art. 7(6) and Art. 9(2) by reference to Directive 2026/1021.
-/

namespace EuLaw.Budget.PIFDirective

open EuLaw.Time
open EuLaw.Budget.EPPO (PifOffence)

/-! ## Arts. 16 to 19: dates -/

/-- Art. 19: published in OJ L 198 of 28 July 2017. -/
def published : Date := ⟨2017, 7, 28⟩

/-- Art. 19: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 19: the Directive entered into force on 17 August 2017. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2017, 8, 17⟩ := by decide

/-- Art. 17(1): transposition deadline and date of application of the national measures. -/
def transpositionDeadline : Date := ⟨2019, 7, 6⟩

/-- Art. 16: the 1995 Convention and its Protocols are replaced with effect from 6 July 2019 for
    the Member States bound by the Directive. -/
def conventionReplaced : Date := ⟨2019, 7, 6⟩

/-- Art. 16: the 1995 Convention still governs a Member State bound by the Directive on date
    `d` only before 6 July 2019. -/
def conventionApplies (bound : Bool) (d : Date) : Bool := !bound || decide (d < conventionReplaced)

/-- Art. 18(1), (4) and (3): the three Commission reports, due 6 July 2021, 2022 and 2024. -/
def reportDates : List Date := [⟨2021, 7, 6⟩, ⟨2022, 7, 6⟩, ⟨2024, 7, 6⟩]

/-- Art. 18: the reports follow the application date of Art. 17(1). -/
theorem reports_after_application :
    ∀ d ∈ reportDates, transpositionDeadline < d := by decide

/-! ## Art. 2: definitions and scope -/

/-- Art. 2(1)(a): where a revenue, expenditure or asset comes from or is due to. -/
inductive Source where
  /-- Art. 2(1)(a)(i): the Union budget. -/
  | unionBudget
  /-- Art. 2(1)(a)(ii): the budget of a Union institution, body, office or agency. -/
  | bodyBudget
  /-- Art. 2(1)(a)(ii): a budget directly or indirectly managed and monitored by them. -/
  | managedBudget
  /-- Any other budget (national, regional, private). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): the revenue, expenditure or asset is part of the Union's financial interests. -/
def Source.financialInterest : Source → Bool
  | .other => false
  | _ => true

/-- Art. 2(1)(b): kinds of entity. -/
inductive Entity where
  /-- An entity having legal personality under the applicable law (company, association). -/
  | privateEntity
  /-- A State. -/
  | state
  /-- A public body in the exercise of State authority. -/
  | publicBodyExercisingAuthority
  /-- A public body with legal personality acting outside the exercise of State authority. -/
  | publicBodyOther
  /-- A public international organisation. -/
  | internationalOrganisation
  /-- An entity without legal personality. -/
  | noLegalPersonality
  deriving DecidableEq, Repr

/-- Art. 2(1)(b): the entity is a legal person for the purposes of the Directive. -/
def Entity.isLegalPerson : Entity → Bool
  | .privateEntity | .publicBodyOther => true
  | _ => false

/-- Art. 2(2): EUR 10 000 000, in cents (equal to `EPPO.vatThreshold`). -/
def vatSeriousThreshold : Nat := 1_000_000_000

/-- Art. 2(2): the threshold of the Directive is the one Art. 22(1) of Regulation 2017/1939
    copies. -/
theorem vatSeriousThreshold_eq : vatSeriousThreshold = EPPO.vatThreshold := rfl

/-- Art. 2(2): the facts relevant to a VAT offence. -/
structure VatFacts where
  /-- Art. 2(2): the acts or omissions are intentional. -/
  intentional : Bool
  /-- Art. 2(2): number of Member States with whose territory the acts are connected. -/
  memberStates : Nat
  /-- Art. 2(2): total damage, in cents. -/
  totalDamage : Nat
  deriving DecidableEq, Repr

/-- Art. 2(2): a serious offence against the common VAT system. -/
def VatFacts.serious (v : VatFacts) : Bool :=
  v.intentional && decide (2 ≤ v.memberStates) && decide (vatSeriousThreshold ≤ v.totalDamage)

/-- Art. 2(2): the Directive applies to the offence; for VAT own resources only if serious. -/
def inScope (o : PifOffence) (v : VatFacts) : Bool :=
  !o.isVAT || v.serious

/-- Art. 2(2): VAT fraud is in scope only if intentional, cross-border and of at least
    EUR 10 million. -/
theorem vat_inScope_iff (v : VatFacts) :
    inScope .vatFraud v = true ↔
      v.intentional = true ∧ 2 ≤ v.memberStates ∧ vatSeriousThreshold ≤ v.totalDamage := by
  simp [inScope, PifOffence.isVAT, VatFacts.serious, and_assoc]

/-- Art. 2(2): offences other than VAT fraud are always in scope. -/
theorem nonVat_inScope (o : PifOffence) (h : o ≠ .vatFraud) (v : VatFacts) :
    inScope o v = true := by
  cases o <;> simp_all [inScope, PifOffence.isVAT]

/-- Art. 2(2), counterexample: a domestic VAT fraud of EUR 50 million is out of scope. -/
theorem domestic_vat_out :
    inScope .vatFraud ⟨true, 1, 5_000_000_000⟩ = false := by decide

/-- Art. 2(2), counterexample: a cross-border VAT fraud of EUR 9 999 999.99 is out of scope. -/
theorem small_vat_out :
    inScope .vatFraud ⟨true, 3, 999_999_999⟩ = false := by decide

/-- Art. 2(2), non-vacuity: a carousel in three Member States with EUR 12 million of damage. -/
theorem carousel_in : inScope .vatFraud ⟨true, 3, 1_200_000_000⟩ = true := by decide

/-- Art. 2(2) and Art. 22(1) of Regulation 2017/1939: the EPPO test of seriousness coincides
    with that of the Directive for intentional acts. -/
theorem eppo_vatSerious_eq (c : EPPO.Case) :
    c.vatSerious = (VatFacts.serious ⟨true, c.memberStatesConnected, c.totalDamage⟩) := rfl

/-- Art. 2(2) and Art. 22(1) of Regulation 2017/1939: an offence within the EPPO's material
    competence, committed intentionally, is within the scope of the Directive. -/
theorem eppo_competence_inScope (c : EPPO.Case) (h : c.materialCompetence = true) :
    inScope c.offence ⟨true, c.memberStatesConnected, c.totalDamage⟩ = true := by
  simp only [EPPO.Case.materialCompetence, Bool.and_eq_true] at h
  simp only [inScope, ← eppo_vatSerious_eq]
  exact h.2

/-! ## Art. 3: fraud -/

/-- Art. 3(1): an offence of Art. 3 (the four kinds of fraud). -/
def isFraud : PifOffence → Bool
  | .expenditureFraud | .procurementFraud | .revenueFraud | .vatFraud => true
  | _ => false

/-- Art. 3(2): the acts or omissions of a fraud case. -/
structure FraudConduct where
  /-- Art. 3(2), point (i): use or presentation of false, incorrect or incomplete statements or
      documents. -/
  falseDocuments : Bool := false
  /-- Art. 3(2), point (ii): non-disclosure of information in violation of a specific
      obligation. -/
  nonDisclosure : Bool := false
  /-- Art. 3(2)(a)(iii), (b)(iii) and (c)(iii): misapplication of funds, assets or a legally
      obtained benefit. -/
  misapplication : Bool := false
  /-- Art. 3(2)(d)(iii): presentation of correct VAT statements to disguise non-payment or
      the wrongful creation of rights to VAT refunds. -/
  disguisingCorrectStatements : Bool := false
  /-- Art. 3(2): the effect required (misappropriation or wrongful retention of funds, or the
      diminution of resources of the Union budget). -/
  effect : Bool := false
  /-- Art. 3(2)(b)(iii): the misapplication damages the Union's financial interests. -/
  damagesInterests : Bool := false
  /-- Art. 3(2)(b): committed to make an unlawful gain by causing a loss to the Union's
      financial interests. -/
  unlawfulGain : Bool := false
  /-- Art. 3(2)(d): committed in a cross-border fraudulent scheme. -/
  crossBorderScheme : Bool := false
  /-- Art. 3(1): committed intentionally. -/
  intentional : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2): the conduct falls within the definition of the kind of fraud `o`. -/
def FraudConduct.fits (c : FraudConduct) : PifOffence → Bool
  | .expenditureFraud => ((c.falseDocuments || c.nonDisclosure) && c.effect) || c.misapplication
  | .procurementFraud =>
      c.unlawfulGain &&
        (((c.falseDocuments || c.nonDisclosure) && c.effect) ||
          (c.misapplication && c.damagesInterests))
  | .revenueFraud => (c.falseDocuments || c.nonDisclosure || c.misapplication) && c.effect
  | .vatFraud =>
      c.crossBorderScheme &&
        (((c.falseDocuments || c.nonDisclosure) && c.effect) || c.disguisingCorrectStatements)
  | _ => false

/-- Arts. 2(2) and 3(1): Member States must make the conduct a criminal offence. -/
def FraudConduct.mustCriminalise (c : FraudConduct) (o : PifOffence) (v : VatFacts) : Bool :=
  c.intentional && c.fits o && inScope o v

/-- Art. 3(2)(b): without the aim of an unlawful gain, a procurement fraud need not be
    criminalised. -/
theorem procurement_needs_gain (c : FraudConduct) (h : c.unlawfulGain = false) (v : VatFacts) :
    c.mustCriminalise .procurementFraud v = false := by
  simp [FraudConduct.mustCriminalise, FraudConduct.fits, h]

/-- Art. 3(1): negligent fraud need not be criminalised. -/
theorem fraud_needs_intent (c : FraudConduct) (h : c.intentional = false) (o : PifOffence)
    (v : VatFacts) : c.mustCriminalise o v = false := by
  simp [FraudConduct.mustCriminalise, h]

/-! ## Art. 4: other offences -/

/-- Art. 4(4): the capacity of a person as regards the definition of public official. -/
inductive Capacity where
  /-- Art. 4(4)(a)(i), first indent: official or contract staff under the Staff Regulations. -/
  | unionOfficial
  /-- Art. 4(4)(a)(i), second indent: seconded to the Union with equivalent functions. -/
  | seconded
  /-- Art. 4(4)(a)(i), second subparagraph: member or staff of an institution, body, office or
      agency, assimilated to Union officials. -/
  | memberOfInstitution
  /-- Art. 4(4)(a)(ii): national official of a Member State or third country, including
      executive, administrative, judicial and (assimilated) legislative office holders. -/
  | nationalOfficial
  /-- Art. 4(4)(b): any other person assigned and exercising a public service function involving
      the management of or decisions concerning the Union's financial interests. -/
  | publicServiceFunction
  /-- A private person. -/
  | privatePerson
  deriving DecidableEq, Repr

/-- Art. 4(4): the person is a public official. -/
def Capacity.isPublicOfficial : Capacity → Bool
  | .privatePerson => false
  | _ => true

/-- Art. 4(2) and (3): the facts of a bribery or misappropriation case. -/
structure OfficialConduct where
  /-- Art. 4(4): capacity of the official concerned. -/
  official : Capacity
  /-- Art. 4(2)(a): the official requests or receives an advantage or accepts a promise. -/
  requestsOrReceives : Bool := false
  /-- Art. 4(2)(b): a person promises, offers or gives an advantage to the official. -/
  promisesOrGives : Bool := false
  /-- Art. 4(2): the act or refraining is in breach of the official's duties (Art. 7(3)). -/
  breachOfDuty : Bool := false
  /-- Art. 4(3): the official is directly or indirectly entrusted with the funds or assets. -/
  entrusted : Bool := false
  /-- Art. 4(3): funds committed or disbursed, or assets used, contrary to their purpose. -/
  contraryToPurpose : Bool := false
  /-- Art. 4(2) and (3): the Union's financial interests are damaged (or, for bribery, likely
      to be damaged). -/
  damagesInterests : Bool := false
  /-- Art. 4(2) and (3): committed intentionally. -/
  intentional : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(2)(a): passive bribery in the public sector. -/
def OfficialConduct.passiveBribery (c : OfficialConduct) : Bool :=
  c.intentional && c.official.isPublicOfficial && c.requestsOrReceives && c.damagesInterests

/-- Art. 4(2)(b): active bribery in the public sector. -/
def OfficialConduct.activeBribery (c : OfficialConduct) : Bool :=
  c.intentional && c.official.isPublicOfficial && c.promisesOrGives && c.damagesInterests

/-- Art. 4(3): misappropriation. -/
def OfficialConduct.misappropriation (c : OfficialConduct) : Bool :=
  c.intentional && c.official.isPublicOfficial && c.entrusted && c.contraryToPurpose &&
    c.damagesInterests

/-- Art. 4(1): money laundering (Art. 1(3) of Directive 2015/849) must be criminal where the
    property derives from an offence covered by the Directive. -/
def moneyLaunderingCovered (launderingUnder2015_849 derivedFromPifOffence : Bool) : Bool :=
  launderingUnder2015_849 && derivedFromPifOffence

/-- Art. 4(2) and (3): a private person cannot commit passive bribery or misappropriation. -/
theorem private_not_passive (c : OfficialConduct) (h : c.official = .privatePerson) :
    c.passiveBribery = false ∧ c.misappropriation = false := by
  simp [OfficialConduct.passiveBribery, OfficialConduct.misappropriation, h,
    Capacity.isPublicOfficial]

/-- Art. 4(2): a bribery offence. -/
def isBribery : PifOffence → Bool
  | .passiveCorruption | .activeCorruption => true
  | _ => false

/-! ## Art. 5: incitement, aiding and abetting, attempt -/

/-- Art. 5: the form of participation in an offence. -/
inductive Participation where
  /-- Arts. 3 and 4: the offence itself. -/
  | principal
  /-- Art. 5(1): inciting. -/
  | incitement
  /-- Art. 5(1): aiding and abetting. -/
  | aiding
  /-- Art. 5(2): attempt. -/
  | attempt
  deriving DecidableEq, Repr

/-- Arts. 3 to 5: the participation must be punishable as a criminal offence. -/
def punishable (o : PifOffence) : Participation → Bool
  | .principal | .incitement | .aiding => true
  | .attempt => isFraud o || o == .misappropriation

/-- Art. 5(2): attempted money laundering or bribery need not be punishable. -/
theorem attempt_not_required :
    punishable .moneyLaundering .attempt = false ∧
      punishable .passiveCorruption .attempt = false ∧
      punishable .activeCorruption .attempt = false := by decide

/-- Art. 5(2): attempted fraud is always punishable. -/
theorem attempt_fraud (o : PifOffence) (h : isFraud o = true) :
    punishable o .attempt = true := by simp [punishable, h]

/-! ## Arts. 6 and 9: legal persons -/

/-- Art. 6(1)(a) to (c): the bases of a leading position. -/
structure LeadingPosition where
  /-- Art. 6(1)(a): power of representation. -/
  representation : Bool := false
  /-- Art. 6(1)(b): authority to take decisions on behalf of the legal person. -/
  decision : Bool := false
  /-- Art. 6(1)(c): authority to exercise control. -/
  control : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(1): the person has a leading position. -/
def LeadingPosition.any (l : LeadingPosition) : Bool := l.representation || l.decision || l.control

/-- Art. 6: facts relevant to the liability of a legal person. -/
structure LegalPersonCase where
  /-- Art. 2(1)(b): the entity. -/
  entity : Entity
  /-- Art. 6(1) and (2): the offence (of Arts. 3, 4 or 5) was committed for its benefit. -/
  forBenefit : Bool
  /-- Art. 6(1): leading position of the perpetrator, if the perpetrator is a leader. -/
  perpetratorPosition : LeadingPosition := {}
  /-- Art. 6(2): committed by a person under its authority. -/
  byPersonUnderAuthority : Bool := false
  /-- Art. 6(2): lack of supervision or control by a leader made the offence possible. -/
  lackOfSupervision : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): the legal person can be held liable. -/
def LegalPersonCase.liable (c : LegalPersonCase) : Bool :=
  c.entity.isLegalPerson && c.forBenefit &&
    (c.perpetratorPosition.any || (c.byPersonUnderAuthority && c.lackOfSupervision))

/-- Art. 2(1)(b) and Art. 6: a State is never liable under the Directive. -/
theorem state_not_liable (c : LegalPersonCase) (h : c.entity = .state) : c.liable = false := by
  simp [LegalPersonCase.liable, h, Entity.isLegalPerson]

/-- Art. 9: the penalties provided for a liable legal person. -/
structure LegalPersonPenalties where
  /-- Art. 9(2): criminal or non-criminal fines. -/
  fines : Bool
  /-- Art. 9(1): effective, proportionate and dissuasive (a judgement). -/
  effective : Bool
  deriving DecidableEq, Repr

/-- Art. 9: national law complies if it includes fines and the penalties are effective. -/
def LegalPersonPenalties.compliant (p : LegalPersonPenalties) : Bool := p.fines && p.effective

/-! ## Directive 2026/1021: the two versions of Arts. 7 and 12 -/

/-- Art. 36 of Directive 2026/1021: the version of Arts. 7 and 12 of this Directive. -/
inductive Version where
  /-- Arts. 7 and 12 as adopted in 2017. -/
  | original
  /-- Arts. 7 and 12 as amended by Art. 36 of Directive 2026/1021. -/
  | amended2026
  deriving DecidableEq, Repr

/-- Art. 39 of Directive 2026/1021: published in the OJ L series on 11 May 2026. -/
def amendmentPublished : Date := ⟨2026, 5, 11⟩

/-- Art. 39 of Directive 2026/1021: entry into force on the twentieth day after publication. -/
def amendmentInForce : Date := Institutions.OfficialJournal.entryIntoForce amendmentPublished none

/-- Art. 39 of Directive 2026/1021: in force on 31 May 2026, the date of the consolidated text. -/
theorem amendmentInForce_eq : amendmentInForce = ⟨2026, 5, 31⟩ := by decide

/-- Art. 37(1) of Directive 2026/1021: transposition deadline, 1 June 2028. -/
def amendmentDeadline : Date := ⟨2028, 6, 1⟩

/-- Arts. 7 and 12 with Art. 37(1) of Directive 2026/1021: the version binding Member States on
    date `d` (see Assumptions). -/
def versionAt (d : Date) : Version :=
  if amendmentDeadline ≤ d then .amended2026 else .original

/-- Art. 37(1) of Directive 2026/1021: on 11 December 2026 the original Arts. 7 and 12 still
    bind; from 1 June 2028 the amended ones do. -/
theorem versionAt_examples :
    versionAt ⟨2026, 12, 11⟩ = .original ∧ versionAt ⟨2028, 5, 31⟩ = .original ∧
      versionAt ⟨2028, 6, 1⟩ = .amended2026 := by decide

/-- Art. 37(1) of Directive 2026/1021: the deadline follows entry into force. -/
theorem amendment_dates_ordered : amendmentInForce < amendmentDeadline := by decide

/-! ## Arts. 7 and 8: penalties for natural persons -/

/-- Art. 7(3): EUR 100 000, in cents. -/
def considerableThreshold : Nat := 10_000_000

/-- Art. 7(4): EUR 10 000, in cents (equal to `EPPO.lowDamageThreshold`). -/
def minorThreshold : Nat := 1_000_000

/-- Art. 7(4) and Art. 25(2) of Regulation 2017/1939 use the same EUR 10 000. -/
theorem minorThreshold_eq : minorThreshold = EPPO.lowDamageThreshold := rfl

/-- Art. 7(3), fourth and fifth subparagraphs: the damage or advantage is presumed considerable
    (above EUR 100 000, or always for VAT fraud within Art. 2(2)). -/
def presumedConsiderable (o : PifOffence) (damageOrAdvantage : Nat) : Bool :=
  o.isVAT || decide (considerableThreshold < damageOrAdvantage)

/-- Art. 7(3): the damage or advantage is considerable: presumed, or so found otherwise. -/
def considerable (o : PifOffence) (damageOrAdvantage : Nat) (foundOtherwise : Bool) : Bool :=
  presumedConsiderable o damageOrAdvantage || foundOtherwise

/-- Art. 7(2): the maximum penalty must provide for imprisonment (Arts. 3 and 4). -/
def imprisonmentRequired : Participation → Bool
  | .principal => true
  | _ => false

/-- Art. 7(3): the minimum, in months, of the maximum term of imprisonment that national law
    must provide (0 means: no floor). Original: four years for every offence of Arts. 3 and 4;
    amended: five years for bribery in breach of duty. -/
def minimumMaximumMonths (v : Version) (o : PifOffence) (p : Participation)
    (breachOfDuty considerable : Bool) : Nat :=
  if p = .principal ∧ considerable = true then
    (if v = .amended2026 ∧ isBribery o ∧ breachOfDuty = true then 60 else 48)
  else 0

/-- Art. 7(3): above EUR 100 000 every offence of Arts. 3 and 4 is punishable by a maximum of at
    least four years. -/
theorem four_years_above_100k (v : Version) (o : PifOffence) (b x : Bool) (amount : Nat)
    (h : considerableThreshold < amount) :
    48 ≤ minimumMaximumMonths v o .principal b (considerable o amount x) := by
  have hc : considerable o amount x = true := by
    simp [considerable, presumedConsiderable, h]
  unfold minimumMaximumMonths
  split
  · split <;> omega
  · next hn => exact absurd ⟨rfl, hc⟩ hn

/-- Art. 7(3), third subparagraph: bribery in breach of duty above EUR 100 000 carries at least
    five years. -/
theorem five_years_breach (o : PifOffence) (ho : isBribery o = true) (x : Bool) (amount : Nat)
    (h : considerableThreshold < amount) :
    minimumMaximumMonths .amended2026 o .principal true (considerable o amount x) = 60 := by
  have hc : considerable o amount x = true := by
    simp [considerable, presumedConsiderable, h]
  simp [minimumMaximumMonths, hc, ho]

/-- Art. 7(3), fifth subparagraph: in-scope VAT fraud always requires at least four years. -/
theorem vat_always_four_years (v : Version) (amount : Nat) (b x : Bool) :
    minimumMaximumMonths v .vatFraud .principal b (considerable .vatFraud amount x) = 48 := by
  simp [minimumMaximumMonths, considerable, presumedConsiderable, PifOffence.isVAT,
    isBribery]

/-- Art. 7(3), counterexample: EUR 100 000 exactly is not presumed considerable ("more than"). -/
theorem exactly_100k_not_presumed :
    presumedConsiderable .expenditureFraud 10_000_000 = false := by decide

/-- Art. 7(4): the offences for which non-criminal penalties may be provided below EUR 10 000:
    Art. 3(2)(a) to (c) and every offence of Art. 4 (original), or only Art. 4(1) and (3)
    (amended). -/
def minorOptionApplies : Version → PifOffence → Bool
  | _, .expenditureFraud | _, .procurementFraud | _, .revenueFraud | _, .moneyLaundering
  | _, .misappropriation => true
  | .original, .passiveCorruption | .original, .activeCorruption => true
  | _, _ => false

/-- Art. 7(4): Member States may provide for penalties other than criminal penalties. -/
def nonCriminalAllowed (v : Version) (o : PifOffence) (damage advantage : Nat) : Bool :=
  minorOptionApplies v o && decide (damage < minorThreshold) && decide (advantage < minorThreshold)

/-- Art. 7(4) as amended, counterexample: the option never covers bribery or VAT fraud. -/
theorem no_option_bribery_vat (d a : Nat) :
    nonCriminalAllowed .amended2026 .passiveCorruption d a = false ∧
      nonCriminalAllowed .amended2026 .activeCorruption d a = false ∧
      nonCriminalAllowed .amended2026 .vatFraud d a = false := by
  simp [nonCriminalAllowed, minorOptionApplies]

/-- Arts. 7(3) and (4): the option of Art. 7(4) and the presumption of Art. 7(3) never meet. -/
theorem option_not_considerable (v : Version) (o : PifOffence) (d : Nat)
    (h : nonCriminalAllowed v o d d = true) :
    presumedConsiderable o d = false := by
  simp only [nonCriminalAllowed, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨ho, hd⟩, _⟩ := h
  have hv : o.isVAT = false := by
    cases v <;> cases o <;> simp_all [minorOptionApplies, PifOffence.isVAT]
  simp only [presumedConsiderable, hv, Bool.false_or, decide_eq_false_iff_not]
  unfold minorThreshold at hd
  unfold considerableThreshold
  omega

/-- Art. 8, first paragraph: commission within a criminal organisation (Framework Decision
    2008/841/JHA) must be an aggravating circumstance. -/
def aggravating (withinCriminalOrganisation : Bool) : Bool := withinCriminalOrganisation

/-! ## Art. 11: jurisdiction -/

/-- Art. 11: the connecting factors of an offence with a Member State. -/
structure JurisdictionFacts where
  /-- Art. 11(1)(a): committed in whole or in part within its territory. -/
  inTerritory : Bool := false
  /-- Art. 11(1)(b): the offender is a national. -/
  national : Bool := false
  /-- Art. 11(2): the offender is subject to the Staff Regulations at the time. -/
  staffRegulations : Bool := false
  /-- Art. 11(2), second sentence: the Member State refrains from that rule (and informed the
      Commission). -/
  staffOptOut : Bool := false
  /-- Art. 11(3)(a): the offender is a habitual resident. -/
  habitualResident : Bool := false
  /-- Art. 11(3)(b): committed for the benefit of a legal person established there. -/
  benefitOfEstablishedLegalPerson : Bool := false
  /-- Art. 11(3)(c): the offender is one of its officials acting in official duty. -/
  ownOfficial : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2): the Member State must establish jurisdiction. -/
def JurisdictionFacts.mandatory (f : JurisdictionFacts) : Bool :=
  f.inTerritory || f.national || (f.staffRegulations && !f.staffOptOut)

/-- Art. 11(3): the Member State may extend jurisdiction to an offence outside its territory,
    informing the Commission. -/
def JurisdictionFacts.optionalExtension (f : JurisdictionFacts) : Bool :=
  !f.inTerritory && (f.habitualResident || f.benefitOfEstablishedLegalPerson || f.ownOfficial)

/-- Art. 11(4): jurisdiction based on nationality alone may not depend on a victim's report or a
    denunciation by the State of the place of the offence. -/
def JurisdictionFacts.reportConditionAllowed (f : JurisdictionFacts) : Bool :=
  !(f.national && !f.inTerritory)

/-- Art. 11(4): for a national offending abroad, no report condition is allowed. -/
theorem national_abroad_no_condition (f : JurisdictionFacts) (hn : f.national = true)
    (ht : f.inTerritory = false) : f.reportConditionAllowed = false ∧ f.mandatory = true := by
  simp [JurisdictionFacts.reportConditionAllowed, JurisdictionFacts.mandatory, hn, ht]

/-! ## Art. 12: limitation periods -/

/-- Art. 12: the two groups of offences. -/
inductive LimitationGroup where
  /-- Art. 12(2), (3), (6) and (7): Art. 3, Art. 4(1) and Art. 5. -/
  | general
  /-- Art. 12(4), (5), (8) and (9): Art. 4(2) and (3). -/
  | corruption
  deriving DecidableEq, Repr

/-- Art. 12: the group of an offence, by its form of participation. -/
def limitationGroup (o : PifOffence) : Participation → LimitationGroup
  | .principal =>
      match o with
      | .passiveCorruption | .activeCorruption | .misappropriation => .corruption
      | _ => .general
  | _ => .general

/-- Art. 12(2) to (5): the minimum prosecution period, in years; `interruptible` takes the
    derogation of Art. 12(3) or (5). Original Art. 12(2) and (3): five or three years for every
    offence. -/
def prosecutionFloor : Version → LimitationGroup → Bool → Nat
  | .original, _, false => 5
  | .original, _, true => 3
  | .amended2026, .general, false => 5
  | .amended2026, .general, true => 3
  | .amended2026, .corruption, false => 8
  | .amended2026, .corruption, true => 5

/-- Art. 12(6) to (9): the minimum enforcement period after final conviction, in years.
    Original Art. 12(4): five years for every offence, with no shorter derogation. -/
def enforcementFloor : Version → LimitationGroup → Bool → Nat
  | .original, _, _ => 5
  | .amended2026, .general, false => 5
  | .amended2026, .general, true => 3
  | .amended2026, .corruption, false => 10
  | .amended2026, .corruption, true => 5

/-- Art. 12(2) and (4): the floor applies to offences punishable by at least four years. -/
def prosecutionCompliant (v : Version) (g : LimitationGroup) (nationalMaxMonths years : Nat)
    (interruptible : Bool) : Bool :=
  !decide (48 ≤ nationalMaxMonths) || decide (prosecutionFloor v g interruptible ≤ years)

/-- Art. 12(6)(a) and (b), (8)(a) and (b): the trigger chosen by the Member State. -/
inductive EnforcementTrigger where
  /-- Art. 12(6)(a) and (8)(a): a penalty of imprisonment of more than one year. -/
  | imposedOverOneYear
  /-- Art. 12(6)(b) and (8)(b): imprisonment for an offence punishable by at least four years. -/
  | offenceFourYears
  deriving DecidableEq, Repr

/-- Art. 12(6) and (8): the enforcement floor applies to the penalty imposed. -/
def enforcementTriggered (t : EnforcementTrigger) (imposedMonths nationalMaxMonths : Nat) : Bool :=
  match t with
  | .imposedOverOneYear => decide (12 < imposedMonths)
  | .offenceFourYears => decide (0 < imposedMonths) && decide (48 ≤ nationalMaxMonths)

/-- Art. 12(6) to (9): the national enforcement period complies. -/
def enforcementCompliant (v : Version) (g : LimitationGroup) (t : EnforcementTrigger)
    (imposedMonths nationalMaxMonths years : Nat) (interruptible : Bool) : Bool :=
  !enforcementTriggered t imposedMonths nationalMaxMonths ||
    decide (enforcementFloor v g interruptible ≤ years)

/-- Art. 12: the end of a period of `years` years from `d`. -/
def periodEnd (d : Date) (years : Nat) : Date := d.addMonths (12 * years)

/-- Art. 12(3), (5), (7) and (9): the derogation never raises the floor. -/
theorem derogation_le (v : Version) (g : LimitationGroup) :
    prosecutionFloor v g true ≤ prosecutionFloor v g false ∧
      enforcementFloor v g true ≤ enforcementFloor v g false := by
  cases v <;> cases g <;> decide

/-- Art. 12: the floors for bribery and misappropriation are at least those of the other
    offences. -/
theorem corruption_ge_general (v : Version) (i : Bool) :
    prosecutionFloor v .general i ≤ prosecutionFloor v .corruption i ∧
      enforcementFloor v .general i ≤ enforcementFloor v .corruption i := by
  cases v <;> cases i <;> decide

/-- Art. 12(2) to (5): compliance is monotone in the national period. -/
theorem prosecutionCompliant_mono (v : Version) (g : LimitationGroup) (m : Nat) (i : Bool)
    {y₁ y₂ : Nat} (hy : y₁ ≤ y₂) (h : prosecutionCompliant v g m y₁ i = true) :
    prosecutionCompliant v g m y₂ i = true := by
  simp only [prosecutionCompliant, Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not,
    decide_eq_true_eq] at h ⊢
  omega

/-- Art. 12(6) to (9): compliance is monotone in the national period. -/
theorem enforcementCompliant_mono (v : Version) (g : LimitationGroup) (t : EnforcementTrigger)
    (a m : Nat) (i : Bool) {y₁ y₂ : Nat} (hy : y₁ ≤ y₂)
    (h : enforcementCompliant v g t a m y₁ i = true) :
    enforcementCompliant v g t a m y₂ i = true := by
  unfold enforcementCompliant at h ⊢
  cases ht : enforcementTriggered t a m
  · simp
  · simp only [ht, Bool.not_true, Bool.false_or, decide_eq_true_eq] at h ⊢
    omega

/-- Art. 12: the end of the period is monotone in the date of the offence. -/
theorem periodEnd_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) (y : Nat) :
    periodEnd a y ≤ periodEnd b y := Date.addMonths_mono ha hb h _

/-- Art. 12: the period never ends before the offence. -/
theorem le_periodEnd {d : Date} (hd : d.Valid) (y : Nat) : d ≤ periodEnd d y :=
  Date.toDays_le_addMonths hd _

/-- Art. 12(2) and (4) as amended, counterexample: a five-year period without interruption
    suffices for fraud but not for bribery; it sufficed for both under the original Art. 12(2). -/
theorem five_years_not_for_bribery :
    prosecutionCompliant .amended2026 .general 48 5 false = true ∧
      prosecutionCompliant .amended2026 .corruption 48 5 false = false ∧
      prosecutionCompliant .original .corruption 48 5 false = true := by decide

/-- Art. 12(2): no floor for an offence punishable by less than four years. -/
theorem no_floor_below_four_years (v : Version) (g : LimitationGroup) (y : Nat) (i : Bool) :
    prosecutionCompliant v g 36 y i = true := by
  simp [prosecutionCompliant]

/-- Art. 12, non-vacuity: aiding a bribery falls in the general group (letter of Art. 12(2)). -/
theorem aiding_bribery_general : limitationGroup .activeCorruption .aiding = .general := rfl

/-! ## Directive 2026/1021: the amended rules compared with the original ones -/

/-- Art. 7(3): the amended penalty floor is never lower than the original one. -/
theorem minimumMaximumMonths_stricter (o : PifOffence) (p : Participation) (b c : Bool) :
    minimumMaximumMonths .original o p b c ≤ minimumMaximumMonths .amended2026 o p b c := by
  unfold minimumMaximumMonths
  split
  · split <;> split <;> simp_all
  · omega

/-- Art. 7(4): the amended option for non-criminal penalties is narrower than the original. -/
theorem nonCriminal_stricter (o : PifOffence) (d a : Nat)
    (h : nonCriminalAllowed .amended2026 o d a = true) :
    nonCriminalAllowed .original o d a = true := by
  cases o <;> simp_all [nonCriminalAllowed, minorOptionApplies]

/-- Art. 7(4), counterexample: the original text allowed non-criminal penalties for a bribe
    below EUR 10 000; the amended text does not. -/
theorem small_bribe_option_removed :
    nonCriminalAllowed .original .passiveCorruption 800_000 800_000 = true ∧
      nonCriminalAllowed .amended2026 .passiveCorruption 800_000 800_000 = false := by decide

/-- Art. 12(2) to (5): the amended prosecution floor is never lower than the original one. -/
theorem prosecutionFloor_stricter (g : LimitationGroup) (i : Bool) :
    prosecutionFloor .original g i ≤ prosecutionFloor .amended2026 g i := by
  cases g <;> cases i <;> decide

/-- Art. 12(2) to (5): a national period complying with the amended text complies with the
    original one. -/
theorem prosecutionCompliant_stricter (g : LimitationGroup) (m y : Nat) (i : Bool)
    (h : prosecutionCompliant .amended2026 g m y i = true) :
    prosecutionCompliant .original g m y i = true := by
  have hf := prosecutionFloor_stricter g i
  simp only [prosecutionCompliant, Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not,
    decide_eq_true_eq] at h ⊢
  omega

/-- Art. 12(6) and (8): without the derogation, the amended enforcement floor is never lower. -/
theorem enforcementFloor_stricter (g : LimitationGroup) :
    enforcementFloor .original g false ≤ enforcementFloor .amended2026 g false := by
  cases g <;> decide

/-- Art. 12(7), counterexample: the amended text lets the enforcement period for fraud fall to
    three years if interruptible, below the five years of the original Art. 12(4). -/
theorem enforcement_derogation_relaxed :
    enforcementFloor .amended2026 .general true < enforcementFloor .original .general true ∧
      enforcementCompliant .amended2026 .general .imposedOverOneYear 18 60 3 true = true ∧
      enforcementCompliant .original .general .imposedOverOneYear 18 60 3 true = false := by
  decide

/-- Arts. 7 and 12 at a date: the floors binding Member States on `d`. -/
def prosecutionFloorAt (d : Date) (g : LimitationGroup) (i : Bool) : Nat :=
  prosecutionFloor (versionAt d) g i

/-- Art. 12 with Art. 37(1) of Directive 2026/1021: the binding prosecution floor never goes
    down over time. -/
theorem prosecutionFloorAt_mono {d₁ d₂ : Date} (h : d₁ ≤ d₂) (g : LimitationGroup) (i : Bool) :
    prosecutionFloorAt d₁ g i ≤ prosecutionFloorAt d₂ g i := by
  unfold prosecutionFloorAt versionAt
  by_cases h1 : amendmentDeadline ≤ d₁
  · have h2 : amendmentDeadline ≤ d₂ := Nat.le_trans h1 h
    simp only [h1, h2, ite_true]
    exact Nat.le_refl _
  · simp only [h1, ite_false]
    split
    · exact prosecutionFloor_stricter g i
    · exact Nat.le_refl _

end EuLaw.Budget.PIFDirective
