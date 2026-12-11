import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1221/2009 on the voluntary participation by organisations in a Community
  eco-management and audit scheme (EMAS)

Source: consolidated version 02009R1221-20230712 (CELLAR,
<http://publications.europa.eu/resource/celex/02009R1221-20230712>), ELI
<http://data.europa.eu/eli/reg/2009/1221/oj>, OJ L 342, 22.12.2009, p. 1. The consolidation
includes every amending act recorded by CELLAR: Council Regulation (EU) No 517/2013 (marker M1,
Annex V, Croatian wording of the logo), Commission Regulation (EU) 2017/1505 (M2, Annexes I to
III), Commission Regulation (EU) 2018/2026 (M3, Annex IV) and Commission Regulation (EU)
2023/1199 of 21 June 2023 (M4, OJ L 159, 22.6.2023, correcting certain language versions; no M4
marker appears in the English consolidated text). None of them amends an article: the articles below are the
original text of 2009. No amending act postdates the version used.

The module models the registration of organisations (Chapters II and III), the decisions of
Competent Bodies (Chapter IV) and the parts of Chapters V and VI on environmental verifiers that
have rules or time limits. Qualitative assessments (whether a review is complete, whether a
verifier is competent) are Boolean inputs. The Annexes are not transcribed, except the colour
schemes of the logo (Annex V, point 2).

Checked figures and rules:
* Art. 2(28): small organisations are SMEs under Recommendation 2003/361/EC (an input: the
  Recommendation was not read in this run) or local authorities governing fewer than 10 000
  inhabitants, or public authorities employing fewer than 250 persons with an annual budget not
  exceeding EUR 50 million or an annual balance sheet not exceeding EUR 43 million.
* Art. 3: Competent Body of the Member State where the organisation is (3(1)); single corporate
  registration with the Competent Body of the headquarters or designated management centre
  (3(2)); organisations outside the Community, including corporate registrations of non-EU sites
  only, apply in any Member State providing for it under Art. 11(1), second subparagraph, with a
  verifier accredited or licensed there (3(3)).
* Art. 4: environmental review, management system, internal audit and environmental statement
  (4(1)(a) to (d)); recognised equivalent parts need not be carried out (4(3)); evidence of
  legal compliance (4(4)); verification and validation by the same verifier (4(5)).
* Art. 5: the four documents of 5(2)(a) to (d) (fee evidence only if applicable) and the
  official language of the Member State (5(3)).
* Art. 6: full verification, validated environmental statement, forwarding, form and fee at
  least every three years (6(1)); in the intervening years an internal audit and a validated
  updated statement (6(2)); public access within one month of registration and of renewal
  (6(3)).
* Art. 7: on request of a small organisation, three years extended up to four and one year up to
  two, if the verifier confirms the three conditions of 7(1)(a) to (c); refusal with reasons
  otherwise (7(2)); a non-validated updated statement is forwarded each exempt year (7(3)).
* Art. 8(3): documents updated after a substantial change are verified and validated within six
  months.
* Art. 9(1): the audit programme covers all activities within three years, four under the Art. 7
  derogation.
* Art. 10: logo only for registered organisations while their registration is valid, always with
  the registration number (10(1)), to the Annex V specifications (10(2)), with the covered sites
  made clear for a partial corporate registration (10(3)); never on products or packaging, with
  comparative claims or confusingly with product labels (10(4)); on environmental information
  only if it refers to the latest statement and was validated on the six criteria of 10(5)(a) to
  (f). Art. 35(2): promoters may use it without a registration number, without suggesting
  registration. Annex V, point 2: three colours, black, white or grey scale.
* Art. 13: registration if the six conditions of 13(2)(a) to (f) are met; otherwise refusal with
  reasons (13(4)); refusal and invitation to reapply on an adverse supervision report (13(5)).
* Art. 14: renewal on the seven conditions of 14(1)(a) to (g); 14(1)(c) and (d) are absence of
  evidence, weaker than 13(2)(b) and (c).
* Art. 15: suspension or deletion after an unanswered non-compliance (15(1)), a failure to
  submit within two months of being required (15(3)) or an enforcement report of a breach
  (15(4)); suspension only on an adverse supervision report (15(2)); lifting of a suspension on
  satisfactory information (15(10)).
* Arts. 17(2) and 31(1): peer evaluations at least every four years.
* Art. 18(5) to (7): the checks of the verifier at registration, full renewal and update.
* Art. 19(2): validation of updated information at intervals not exceeding 12 months, subject to
  the Art. 7 derogation.
* Art. 20: request specifying the scope by NACE codes (Regulation (EC) No 1893/2006) (20(1));
  the ten competence fields of 20(2)(a) to (j); continuing development, independence, freedom
  from pressure, documented methods, organisation chart (20(3) to (7)).
* Art. 21: natural persons acting individually need all the competence and a limited scope.
* Art. 22: third countries need knowledge of the law and the official language (22(2)), deemed
  met through a contract with an independent qualified person (22(3)).
* Art. 23: supervision by the granting body at home and for third countries, by the host body in
  another Member State (23(1)); notification at least four weeks before each verification in a
  Member State (23(2)); supervision at intervals not exceeding 24 months (23(4)); termination,
  suspension or restriction only after a hearing (23(7)).
* Art. 24(1): four weeks' notice to the host Member State's body before each activity there.
* Art. 25: operation within the scope and on a written agreement (25(1)); validation conditions
  (25(8)); signed declaration upon validation (25(9)).
* Art. 27: verification in third countries (27(1)); six weeks' notice to the body of the Member
  State of registration (27(2)); supervision by the body of the Member State of accreditation,
  also notified (27(3)).
* Art. 28(3): Member States may exclude natural persons; Art. 29: consultation before suspension
  or withdrawal (29(1)), lifting of a suspension (29(4)).
* Art. 32(5): the enforcement authority informs the Competent Body within one month.
* Arts. 41(2) and 47: Member State reports every two years, Commission reports every five years.
* Art. 50: review by 11 January 2015.
* Art. 51: repeal of Regulation (EC) No 761/2001 and Decisions 2001/681/EC and 2006/193/EC
  (51(1)); modified procedures operational by 11 January 2011 (51(2)(a)); old registrations
  remain, a verification due before 11 July 2010 may be postponed by six months (51(2)(b));
  old verifiers continue (51(2)(c)).
* Art. 52: entry into force on the 20th day following publication (22 December 2009), so
  11 January 2010, consistent with the dates of Arts. 50 and 51(2).

Assumptions:
* Art. 2(28)(b): read as "local authorities governing fewer than 10 000 inhabitants" or "public
  authorities employing fewer than 250 persons and (budget at most EUR 50 million or balance
  sheet at most EUR 43 million)"; a local authority above 10 000 inhabitants may still qualify
  under the second limb. Bodies that are neither enterprises nor public authorities are not
  small.
* Art. 4(3): recognition under Art. 45(4) can replace the review, the management system and the
  internal audit, not the environmental statement.
* Art. 7(1): "or" is read inclusively: a small organisation may obtain both extensions. Years
  are whole, so "up to four years" gives a cycle of three or four years and "up to two years" a
  validation interval of one or two years.
* Arts. 6 and 7: years are counted from the registration, each yearly obligation falls due on
  the anniversary (`dueDate`), and the cycle restarts after each full renewal. In a year exempt
  under Art. 7(3) the organisation forwards the non-validated updated statement.
* Art. 8(3): the six months run from a reference date given as input (the regulation does not
  say from when).
* Art. 10(1): a suspended or deleted registration is not "valid": the logo may not be used.
* Art. 14(1)(a): the statement received must be at least the one due for the year under
  Arts. 6 and 7, ranking a full validated statement above a validated update and that above a
  non-validated update: doing more than due (validating in an exempt year) does not bar renewal.
* Art. 9(1): the four-year audit cycle applies whenever an Art. 7 derogation has been granted,
  whichever frequency was extended.
* Art. 15(1), (3) and (4) oblige the Competent Body to suspend or delete; the choice is made under
  15(5). Art. 15(2) alone obliges it to suspend and does not permit deletion.
* Art. 15(3): a submission on the last day of the two months is in time.
* Art. 20(1): scopes and activities are codes of the classification of economic activities of
  Regulation (EC) No 1893/2006, written with dots; a scope code covers
  itself and every code it prefixes ("20" covers "20.14").
* Art. 23(1)(a) and (c) together: the supervising body for a verification in a Member State is
  the body of that Member State; for a third country it is the body of the Member State of
  accreditation (23(1)(b), 27(3)).
* Months are calendar months (`Date.addMonths`), weeks seven days. The time limits of
  Arts. 6(3), 8(3), 15(3) and 32(5) follow Regulation (EEC, Euratom) No 1182/71 (`Reg1182_71`),
  so a period ending on a Saturday, Sunday or holiday (list `hol`) runs to the next working day;
  the yearly due dates of Arts. 6 and 7 and the supervision interval of Art. 23(4) are plain
  calendar dates.

No CJEU judgment is linked to the act by CELLAR; none is cited. Pending proposals were not checked
against their text; none is modelled.

Not modelled: Arts. 1, 11, 12, 16, 26, 30, 33 to 40, 42 to 46, 48, 49 (institutional duties,
promotion, Commission tasks), the content of the Annexes (review, management system, audit and
reporting requirements, the form of Annex VI, the declaration of Annex VII, the correlation
table), and the national fees of Art. 39.
-/

namespace EuLaw.Environment.EMAS

open EuLaw.Time

/-! ## Dates (Arts. 50 to 52) -/

/-- Art. 52: date of adoption, 25 November 2009. -/
def adoption : Date := ⟨2009, 11, 25⟩

/-- Art. 52: publication in OJ L 342 of 22 December 2009. -/
def publication : Date := ⟨2009, 12, 22⟩

/-- Art. 52: entry into force on the 20th day following publication, 11 January 2010. -/
def entryIntoForce : Date := ⟨2010, 1, 11⟩

/-- Art. 52: the date follows from the publication date with the default rule of Regulation
(EU) No 216/2013's module. -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce publication none = entryIntoForce := by
  decide

/-- Art. 50: the Commission reviews EMAS by 11 January 2015. -/
def reviewBy : Date := ⟨2015, 1, 11⟩

/-- Art. 51(2)(a): systems implementing the modified procedures fully operational by
11 January 2011. -/
def proceduresOperationalBy : Date := ⟨2011, 1, 11⟩

/-- Art. 51(2)(b): cut-off for the six-month postponement of the next verification. -/
def postponementCutoff : Date := ⟨2010, 7, 11⟩

/-- Art. 51(1): the acts repealed. -/
def repealedActs : List String :=
  ["Regulation (EC) No 761/2001", "Commission Decision 2001/681/EC",
   "Commission Decision 2006/193/EC"]

/-- Art. 51(2)(b): date of the next verification of an organisation registered under Regulation
(EC) No 761/2001. If it was due before 11 July 2010 it may be extended by six months in
agreement with the verifier and the Competent Bodies. -/
def transitionalVerification (due : Date) (agreed : Bool) : Date :=
  if due < postponementCutoff && agreed then due.addMonths 6 else due

/-- Art. 51(2)(b): the postponement never brings the verification forward. -/
theorem due_le_transitionalVerification {due : Date} (hd : due.Valid) (agreed : Bool) :
    due ≤ transitionalVerification due agreed := by
  unfold transitionalVerification
  split
  · exact Date.toDays_le_addMonths hd 6
  · exact Nat.le_refl _

/-- Art. 51(2)(b): no postponement for a verification due on or after 11 July 2010. -/
theorem transitionalVerification_late (due : Date) (agreed : Bool)
    (h : postponementCutoff ≤ due) : transitionalVerification due agreed = due := by
  unfold transitionalVerification
  have : ¬ due < postponementCutoff := fun h' =>
    absurd (Nat.lt_of_lt_of_le h' h) (Nat.lt_irrefl _)
  simp [this]

/-! ## Small organisations (Art. 2(28)) -/

/-- Art. 2(21) and (28): kinds of organisation relevant to the small organisation test. -/
inductive OrgKind where
  /-- An enterprise, tested under Recommendation 2003/361/EC (Art. 2(28)(a)). -/
  | enterprise
  /-- A local authority (Art. 2(28)(b), first limb). -/
  | localAuthority
  /-- Another public authority (Art. 2(28)(b), second limb, and points (i) to (iii)). -/
  | otherPublicAuthority
  /-- Any other organisation. -/
  | otherBody
  deriving DecidableEq, Repr

/-- Art. 2(28): the facts used to decide whether an organisation is small. -/
structure SizeFacts where
  /-- Art. 2(21): kind of organisation. -/
  kind : OrgKind
  /-- Art. 2(28)(a): micro, small or medium-sized enterprise under Recommendation 2003/361/EC
  (input). -/
  smeUnderRecommendation : Bool
  /-- Art. 2(28)(b): inhabitants governed by a local authority. -/
  inhabitants : Nat
  /-- Art. 2(28)(b): persons employed. -/
  staff : Nat
  /-- Art. 2(28)(b): annual budget, in euro cents. -/
  annualBudgetCents : Nat
  /-- Art. 2(28)(b): annual balance sheet, in euro cents. -/
  balanceSheetCents : Nat
  deriving DecidableEq, Repr

/-- Art. 2(28)(b): local authorities governing fewer than 10 000 inhabitants. -/
def inhabitantsLimit : Nat := 10000

/-- Art. 2(28)(b): public authorities employing fewer than 250 persons. -/
def staffLimit : Nat := 250

/-- Art. 2(28)(b): annual budget not exceeding EUR 50 million, in cents. -/
def budgetCeilingCents : Nat := 50000000 * 100

/-- Art. 2(28)(b): annual balance sheet not exceeding EUR 43 million, in cents. -/
def balanceSheetCeilingCents : Nat := 43000000 * 100

/-- Art. 2(28)(b), second limb: staff and financial tests for public authorities. -/
def smallPublicAuthority (f : SizeFacts) : Bool :=
  decide (f.staff < staffLimit) &&
    (decide (f.annualBudgetCents ≤ budgetCeilingCents) ||
      decide (f.balanceSheetCents ≤ balanceSheetCeilingCents))

/-- Art. 2(28): whether an organisation is a small organisation (see the Assumptions). -/
def isSmall (f : SizeFacts) : Bool :=
  match f.kind with
  | .enterprise => f.smeUnderRecommendation
  | .localAuthority => decide (f.inhabitants < inhabitantsLimit) || smallPublicAuthority f
  | .otherPublicAuthority => smallPublicAuthority f
  | .otherBody => false

/-- Art. 2(28)(b): a local authority governing fewer than 10 000 inhabitants is small whatever
its staff and budget. -/
theorem small_local_authority (f : SizeFacts) (hk : f.kind = .localAuthority)
    (h : f.inhabitants < 10000) : isSmall f = true := by
  simp [isSmall, hk, inhabitantsLimit, h]

/-- Art. 2(28)(b): a public authority with 250 persons or more is not small under the second
limb. -/
theorem staff_limit_strict (f : SizeFacts) (h : 250 ≤ f.staff) :
    smallPublicAuthority f = false := by
  have : decide (f.staff < staffLimit) = false := decide_eq_false (by unfold staffLimit; omega)
  simp [smallPublicAuthority, this]

/-- Art. 2(28)(b): fewer staff never makes a small public authority larger. -/
theorem smallPublicAuthority_mono_staff (f : SizeFacts) (n : Nat) (hn : n ≤ f.staff)
    (h : smallPublicAuthority f = true) : smallPublicAuthority { f with staff := n } = true := by
  simp only [smallPublicAuthority, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨Nat.lt_of_le_of_lt hn h.1, h.2⟩

/-! ## Competent Body (Art. 3) -/

/-- Art. 3: location of a site, by Member State code, or in a third country. -/
inductive SiteLoc where
  /-- A site in the Member State with that code. -/
  | inMemberState (ms : String)
  /-- A site outside the Community. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 3: whether a site is inside the Community. -/
def SiteLoc.inUnion : SiteLoc → Bool
  | .inMemberState _ => true
  | .thirdCountry => false

/-- Art. 3: an application for registration, single or corporate. -/
inductive Request where
  /-- Art. 3(1) and (3): registration of an organisation at one location. -/
  | single (loc : SiteLoc)
  /-- Art. 3(2): single corporate registration of the sites listed, with the Member State of
  the headquarters or designated management centre. -/
  | corporate (sites : List SiteLoc) (centre : String)
  deriving DecidableEq, Repr

/-- Art. 3: the Competent Body to which an application is made. -/
inductive CompetentBodyChoice where
  /-- A Competent Body of that Member State (Art. 3(1) and (2)). -/
  | memberState (ms : String)
  /-- Any Competent Body of a Member State providing for registration of organisations from
  outside the Community (Art. 3(3) and Art. 11(1), second subparagraph). -/
  | anyAcceptingThirdCountries
  deriving DecidableEq, Repr

/-- Art. 3: where the application must be made. -/
def competentBody : Request → CompetentBodyChoice
  | .single (.inMemberState ms) => .memberState ms
  | .single .thirdCountry => .anyAcceptingThirdCountries
  | .corporate sites centre =>
    if sites.any SiteLoc.inUnion then .memberState centre else .anyAcceptingThirdCountries

/-- Art. 3 and Art. 11(1): whether the Competent Body of Member State `ms` may receive the
application; `accepts ms` says whether that Member State registers organisations from outside
the Community. -/
def mayApplyIn (accepts : String → Bool) (r : Request) (ms : String) : Bool :=
  match competentBody r with
  | .memberState m => m == ms
  | .anyAcceptingThirdCountries => accepts ms

/-- Art. 3(3), second subparagraph: the verifier of an organisation from outside the Community
must be accredited or licensed in the Member State of application. -/
def thirdCountryVerifierOk (applicationMS verifierMS : String) : Bool :=
  applicationMS == verifierMS

/-- Art. 3(2): a corporate registration with at least one site in the Community goes to the
Member State of the designated centre, wherever the other sites are. -/
theorem corporate_centre (sites : List SiteLoc) (centre ms : String)
    (h : SiteLoc.inMemberState ms ∈ sites) :
    competentBody (.corporate sites centre) = .memberState centre := by
  have : sites.any SiteLoc.inUnion = true :=
    List.any_eq_true.mpr ⟨_, h, rfl⟩
  simp [competentBody, this]

/-! ## Preparation and application (Arts. 4 and 5) -/

/-- Art. 4: steps taken by an organisation wishing to be registered for the first time. -/
structure Preparation where
  /-- Art. 4(1)(a): environmental review under Annex I and Annex II, point A.3.1. -/
  environmentalReview : Bool
  /-- Art. 4(1)(b): environmental management system under Annex II. -/
  managementSystem : Bool
  /-- Art. 4(1)(c): internal audit under Annex II, point A.5.5, and Annex III. -/
  internalAudit : Bool
  /-- Art. 4(1)(d): environmental statement under Annex IV. -/
  environmentalStatement : Bool
  /-- Art. 4(3): the review is part of a system recognised under Art. 45(4). -/
  recognisedReview : Bool
  /-- Art. 4(3): the management system is recognised under Art. 45(4). -/
  recognisedSystem : Bool
  /-- Art. 4(3): the audit is recognised under Art. 45(4). -/
  recognisedAudit : Bool
  /-- Art. 4(4): material or documentary evidence of legal compliance. -/
  legalComplianceEvidence : Bool
  /-- Art. 4(5): review, system and audit verified by an accredited or licensed verifier. -/
  verified : Bool
  /-- Art. 4(5): the statement validated by that verifier. -/
  validated : Bool
  deriving DecidableEq, Repr

/-- Art. 4: whether the organisation is ready to apply (Art. 5(1)). -/
def prepared (p : Preparation) : Bool :=
  (p.environmentalReview || p.recognisedReview) && (p.managementSystem || p.recognisedSystem) &&
    (p.internalAudit || p.recognisedAudit) && p.environmentalStatement &&
    p.legalComplianceEvidence && p.verified && p.validated

/-- Art. 5(2) and (3): the application file. -/
structure Application where
  /-- Art. 5(2)(a): the validated environmental statement. -/
  validatedStatement : Bool
  /-- Art. 5(2)(b): the declaration of Art. 25(9) signed by the verifier. -/
  verifierDeclaration : Bool
  /-- Art. 5(2)(c): the completed Annex VI form. -/
  annexVIForm : Bool
  /-- Art. 5(2)(d): whether fees apply. -/
  feeApplicable : Bool
  /-- Art. 5(2)(d): evidence of payment of the fees. -/
  feeEvidence : Bool
  /-- Art. 5(3): written in an official language of the Member State of application. -/
  officialLanguage : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2)(a) to (d): the documents included (the condition of Art. 13(2)(a)). -/
def documentsComplete (a : Application) : Bool :=
  a.validatedStatement && a.verifierDeclaration && a.annexVIForm &&
    (!a.feeApplicable || a.feeEvidence)

/-- Art. 5(1) to (3): whether the organisation may validly apply. -/
def mayApply (p : Preparation) (a : Application) : Bool :=
  prepared p && documentsComplete a && a.officialLanguage

/-! ## Registration decision (Art. 13) -/

/-- Art. 13(2) and (5): the file before the Competent Body. -/
structure RegistrationFile where
  /-- Art. 13(2)(a): the application and its documents. -/
  application : Application
  /-- Art. 13(2)(b): the Competent Body has checked verification and validation under
  Arts. 25 to 27. -/
  verificationChecked : Bool
  /-- Art. 13(2)(c): satisfied that there is no evidence of breach of environmental law. -/
  noEvidenceOfBreach : Bool
  /-- Art. 13(2)(d): no relevant complaints, or complaints positively solved. -/
  complaintsResolved : Bool
  /-- Art. 13(2)(e): satisfied that all requirements of the Regulation are met. -/
  meetsRequirements : Bool
  /-- Art. 13(2)(f): registration fee received. -/
  feeReceived : Bool
  /-- Art. 13(5): written supervision report showing inadequate verifier activities. -/
  adverseSupervisionReport : Bool
  deriving DecidableEq, Repr

/-- Art. 13: outcome of an application. -/
inductive RegistrationDecision where
  /-- Art. 13(2) and (3): registration with a registration number and the logo. -/
  | register
  /-- Art. 13(4): refusal with a reasoned justification. -/
  | refuse
  /-- Art. 13(5): refusal and invitation to submit a new application. -/
  | refuseAndInviteNewApplication
  deriving DecidableEq, Repr

/-- Art. 13(2)(a) to (f): the cumulative conditions of registration. -/
def registrationConditions (r : RegistrationFile) : Bool :=
  documentsComplete r.application && r.verificationChecked && r.noEvidenceOfBreach &&
    r.complaintsResolved && r.meetsRequirements &&
    (!r.application.feeApplicable || r.feeReceived)

/-- Art. 13(2), (4) and (5): the decision of the Competent Body. -/
def registrationDecision (r : RegistrationFile) : RegistrationDecision :=
  if r.adverseSupervisionReport then .refuseAndInviteNewApplication
  else if registrationConditions r then .register
  else .refuse

/-- Art. 13(2) and (5): registration exactly when every condition holds and no adverse
supervision report was received. -/
theorem register_iff (r : RegistrationFile) :
    registrationDecision r = .register ↔
      registrationConditions r = true ∧ r.adverseSupervisionReport = false := by
  unfold registrationDecision
  cases r.adverseSupervisionReport <;> cases registrationConditions r <;> simp

/-- Art. 13(5): an adverse supervision report always leads to refusal, even with a complete
file. -/
theorem adverse_report_refuses (r : RegistrationFile) (h : r.adverseSupervisionReport = true) :
    registrationDecision r = .refuseAndInviteNewApplication := by
  simp [registrationDecision, h]

/-! ## The yearly cycle (Arts. 6, 7, 9(1), 14 and 19(2)) -/

/-- Arts. 6 and 7: the frequencies of full verification and of validated updates, in years. -/
structure Frequency where
  /-- Art. 6(1): years between full verifications (three, or up to four under Art. 7). -/
  fullYears : Nat
  /-- Art. 6(2): years between validated updated statements (one, or up to two under
  Art. 7). -/
  updateYears : Nat
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): three-yearly full verification and annual validated update. -/
def standardFrequency : Frequency := ⟨3, 1⟩

/-- Art. 7(1): the longest frequencies a Competent Body may grant to a small organisation. -/
def maxDerogation : Frequency := ⟨4, 2⟩

/-- Arts. 6 and 7(1): the longest frequencies allowed, with or without the derogation. -/
def maxFrequency (derogation : Bool) : Frequency :=
  if derogation then maxDerogation else standardFrequency

/-- Art. 6(1) "at least on a three-yearly basis" and Art. 7(1) "up to": a frequency is
lawful if it is positive and not longer than the maximum. -/
def Frequency.lawful (f : Frequency) (derogation : Bool) : Bool :=
  decide (1 ≤ f.fullYears) && decide (f.fullYears ≤ (maxFrequency derogation).fullYears) &&
    decide (1 ≤ f.updateYears) && decide (f.updateYears ≤ (maxFrequency derogation).updateYears)

/-- Art. 7(1): the request of a small organisation. -/
structure DerogationRequest where
  /-- Extend the three-yearly frequency to four years. -/
  extendFull : Bool
  /-- Extend the annual frequency to two years. -/
  extendUpdate : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1)(a) to (c): what the verifier confirms. -/
structure VerifierConfirmation where
  /-- Art. 7(1)(a): no significant environmental risks. -/
  noSignificantRisks : Bool
  /-- Art. 7(1)(b): no substantial changes planned (Art. 8). -/
  noSubstantialChangesPlanned : Bool
  /-- Art. 7(1)(c): no significant local environmental problems the organisation contributes
  to. -/
  noLocalProblems : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1): all three conditions confirmed. -/
def VerifierConfirmation.allMet (c : VerifierConfirmation) : Bool :=
  c.noSignificantRisks && c.noSubstantialChangesPlanned && c.noLocalProblems

/-- Art. 7(1) and (2): the frequencies granted, or `none` for a refusal with reasons. -/
def derogationDecision (small : Bool) (c : VerifierConfirmation) (req : DerogationRequest) :
    Option Frequency :=
  if small && c.allMet then
    some ⟨if req.extendFull then 4 else 3, if req.extendUpdate then 2 else 1⟩
  else none

/-- Art. 7(1): only small organisations benefit from the derogation. -/
theorem derogation_only_small (c : VerifierConfirmation) (req : DerogationRequest) :
    derogationDecision false c req = none := by
  simp [derogationDecision]

/-- Art. 7(2): refusal when one condition is not confirmed. -/
theorem derogation_refused (small : Bool) (c : VerifierConfirmation) (req : DerogationRequest)
    (h : c.allMet = false) : derogationDecision small c req = none := by
  simp [derogationDecision, h]

/-- Art. 7(1): whatever is granted stays within the derogation maximum. -/
theorem derogation_lawful (small : Bool) (c : VerifierConfirmation) (req : DerogationRequest)
    (f : Frequency) (h : derogationDecision small c req = some f) : f.lawful true = true := by
  unfold derogationDecision at h
  split at h
  · cases h
    cases req.extendFull <;> cases req.extendUpdate <;> decide
  · cases h

/-- Arts. 6 and 7(3): the document forwarded to the Competent Body in a year. -/
inductive YearObligation where
  /-- Art. 6(1): full verification, validated environmental statement, form and fee. -/
  | fullRenewal
  /-- Art. 6(2): internal audit, validated updated statement, form and fee. -/
  | validatedUpdate
  /-- Art. 7(3): non-validated updated statement in a year exempt under Art. 7(1). -/
  | nonValidatedUpdate
  deriving DecidableEq, Repr

/-- Arts. 6 and 7: the obligation in year `k` after registration (the cycle restarts after each
full renewal). -/
def obligationInYear (f : Frequency) (k : Nat) : YearObligation :=
  if k % f.fullYears = 0 then .fullRenewal
  else if k % f.fullYears % f.updateYears = 0 then .validatedUpdate
  else .nonValidatedUpdate

/-- Arts. 6 and 7: the due date of the obligation of year `k`, the anniversary of the
registration. -/
def dueDate (registration : Date) (k : Nat) : Date := registration.addMonths (12 * k)

/-- Arts. 6 and 7: no due date precedes the registration. -/
theorem registration_le_dueDate {d : Date} (hd : d.Valid) (k : Nat) : d ≤ dueDate d k :=
  Date.toDays_le_addMonths hd _

/-- Art. 6(1): a full renewal falls exactly in the years that are multiples of the cycle. -/
theorem fullRenewal_iff (f : Frequency) (k : Nat) :
    obligationInYear f k = .fullRenewal ↔ k % f.fullYears = 0 := by
  unfold obligationInYear
  by_cases h : k % f.fullYears = 0
  · simp [h]
  · by_cases h2 : k % f.fullYears % f.updateYears = 0 <;> simp [h, h2]

/-- Art. 6(1): every multiple of the cycle length is a full renewal year. -/
theorem fullRenewal_at_multiple (f : Frequency) (n : Nat) :
    obligationInYear f (n * f.fullYears) = .fullRenewal :=
  (fullRenewal_iff f _).mpr (Nat.mul_mod_left n f.fullYears)

/-- Art. 6(2): without the derogation, every year has a validated statement. -/
theorem standard_always_validated (k : Nat) :
    obligationInYear standardFrequency k ≠ .nonValidatedUpdate := by
  unfold obligationInYear standardFrequency
  by_cases h : k % 3 = 0 <;> simp [h, Nat.mod_one]

/-- Art. 7(3): a non-validated update is only possible where the annual frequency has been
extended. -/
theorem nonValidated_needs_extension (f : Frequency) (k : Nat)
    (h : obligationInYear f k = .nonValidatedUpdate) : f.updateYears ≠ 1 := by
  intro hu
  unfold obligationInYear at h
  rw [hu, Nat.mod_one] at h
  split at h <;> simp at h

/-- Art. 14(1)(a): the documents a Competent Body accepts for renewal. -/
def acceptedForRenewal : List YearObligation :=
  [.fullRenewal, .validatedUpdate, .nonValidatedUpdate]

/-- Arts. 6, 7(3) and 14(1)(a): what is forwarded each year is always a document Art. 14(1)(a)
accepts. -/
theorem obligation_accepted (f : Frequency) (k : Nat) :
    obligationInYear f k ∈ acceptedForRenewal := by
  unfold acceptedForRenewal
  cases obligationInYear f k <;> simp

/-- Art. 19(2) with Art. 7: under the maximum derogation two consecutive years are never both
without validation, so validations are at most two years apart. -/
theorem derogation_validation_gap (k : Nat)
    (h : obligationInYear maxDerogation k = .nonValidatedUpdate) :
    obligationInYear maxDerogation (k + 1) ≠ .nonValidatedUpdate := by
  unfold obligationInYear maxDerogation at *
  by_cases h1 : k % 4 = 0 <;> by_cases h2 : k % 4 % 2 = 0 <;>
    by_cases h3 : (k + 1) % 4 = 0 <;> by_cases h4 : (k + 1) % 4 % 2 = 0 <;>
    simp_all <;> omega

/-- Art. 7(1): under the maximum derogation the pattern is non-validated, validated,
non-validated, full renewal. -/
theorem maxDerogation_pattern :
    (List.range 4).map (fun j => obligationInYear maxDerogation (j + 1)) =
      [.nonValidatedUpdate, .validatedUpdate, .nonValidatedUpdate, .fullRenewal] := by
  decide

/-- Art. 9(1): the audit programme covers all activities within three years, four under the
derogation of Art. 7. -/
def maxAuditCycleYears (derogation : Bool) : Nat := if derogation then 4 else 3

/-- Arts. 6(1), 7(1) and 9(1): the audit cycle and the full verification cycle have the same
maximum. -/
theorem auditCycle_eq_fullCycle (d : Bool) :
    maxAuditCycleYears d = (maxFrequency d).fullYears := by
  cases d <;> rfl

/-- Art. 19(2): the verifier validates updated information at intervals not exceeding
12 months, unless the derogation of Art. 7 applies (then the granted update frequency). -/
def maxValidationIntervalMonths (f : Frequency) : Nat := 12 * f.updateYears

/-- Art. 19(2): the standard interval is 12 months. -/
theorem standard_validation_interval : maxValidationIntervalMonths standardFrequency = 12 := rfl

/-- Art. 6(3): public access to the statement within one month of registration or of the
completed renewal. -/
def publicAccessDeadline (hol : List Date) (registeredOrRenewed : Date) : Date :=
  Reg1182_71.periodEndDate hol registeredOrRenewed (.months 1)

/-- Art. 8(3): documents updated after a substantial change are verified and validated within
six months (from the reference date given, see the Assumptions). -/
def substantialChangeDeadline (hol : List Date) (reference : Date) : Date :=
  Reg1182_71.periodEndDate hol reference (.months 6)

/-! ## Renewal (Art. 14) -/

/-- Art. 14(1): the file for a renewal. -/
structure RenewalFile where
  /-- Arts. 6 and 7: the document due this year. -/
  due : YearObligation
  /-- Art. 14(1)(a): the document received, if any. -/
  received : Option YearObligation
  /-- Art. 14(1)(b): completed Annex VI form received. -/
  form : Bool
  /-- Art. 14(1)(c): evidence that verification or validation was not carried out under
  Arts. 25 to 27. -/
  evidenceOfDefectiveVerification : Bool
  /-- Art. 14(1)(d): evidence of non-compliance with environmental law. -/
  evidenceOfNonCompliance : Bool
  /-- Art. 14(1)(e): no relevant complaints, or complaints positively solved. -/
  complaintsResolved : Bool
  /-- Art. 14(1)(f): satisfied that all requirements are met. -/
  meetsRequirements : Bool
  /-- Art. 14(1)(g): whether a renewal fee applies. -/
  feeApplicable : Bool
  /-- Art. 14(1)(g): the fee received. -/
  feeReceived : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1)(a): rank of the documents (a full validated statement does more than a validated
update, which does more than a non-validated one). -/
def YearObligation.rank : YearObligation → Nat
  | .fullRenewal => 2
  | .validatedUpdate => 1
  | .nonValidatedUpdate => 0

/-- Art. 14(1)(a): whether the document received meets the obligation due. -/
def receivedOk (due : YearObligation) : Option YearObligation → Bool
  | some x => decide (due.rank ≤ x.rank)
  | none => false

/-- Art. 14(1)(b) to (g): the conditions other than the document. -/
def RenewalFile.otherConditions (r : RenewalFile) : Bool :=
  r.form && !r.evidenceOfDefectiveVerification && !r.evidenceOfNonCompliance &&
    r.complaintsResolved && r.meetsRequirements && (!r.feeApplicable || r.feeReceived)

/-- Art. 14(1): whether the Competent Body renews the registration. -/
def renews (r : RenewalFile) : Bool :=
  receivedOk r.due r.received && r.otherConditions

/-- Art. 14(1)(a): nothing received, no renewal. -/
theorem no_document_no_renewal (r : RenewalFile) (h : r.received = none) : renews r = false := by
  simp [renews, receivedOk, h]

/-- Art. 14(1)(a): sending a higher-ranked document never prevents renewal. -/
theorem renews_mono (r : RenewalFile) (x y : YearObligation) (hxy : x.rank ≤ y.rank)
    (h : renews { r with received := some x } = true) :
    renews { r with received := some y } = true := by
  simp only [renews, receivedOk, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨Nat.le_trans h.1 hxy, h.2⟩

/-! ## Suspension and deletion (Art. 15) -/

/-- Arts. 10, 13 and 15: status of an organisation on the register. -/
inductive RegisterStatus where
  /-- Registered (Art. 13(3)). -/
  | registered
  /-- Suspended (Art. 15). -/
  | suspended
  /-- Deleted (Art. 15). -/
  | deleted
  /-- Never registered. -/
  | notRegistered
  deriving DecidableEq, Repr

/-- Art. 15: the grounds before the Competent Body. -/
structure Grounds where
  /-- Art. 15(1): non-compliance believed and no satisfactory response after hearing. -/
  unansweredNonCompliance : Bool
  /-- Art. 15(2): written supervision report on inadequate verifier activities. -/
  adverseSupervisionReport : Bool
  /-- Art. 15(3): failure to submit a statement, declaration or form within two months. -/
  missedSubmission : Bool
  /-- Art. 15(4): written report of the enforcement authority on a breach. -/
  enforcementBreachReport : Bool
  deriving DecidableEq, Repr

/-- Art. 15: the measures a Competent Body is obliged and permitted to take. -/
inductive PermittedMeasures where
  /-- No ground: no measure. -/
  | noMeasure
  /-- Art. 15(2): suspension is required and deletion is not permitted. -/
  | suspensionOnly
  /-- Art. 15(1), (3) and (4): suspension or deletion, chosen under Art. 15(5). -/
  | suspensionOrDeletion
  deriving DecidableEq, Repr

/-- Art. 15(1) to (4): the measures available. -/
def permittedMeasures (g : Grounds) : PermittedMeasures :=
  if g.unansweredNonCompliance || g.missedSubmission || g.enforcementBreachReport then
    .suspensionOrDeletion
  else if g.adverseSupervisionReport then .suspensionOnly
  else .noMeasure

/-- Art. 15: a measure the Competent Body may take. -/
inductive Measure where
  /-- Suspension from the register. -/
  | suspend
  /-- Deletion from the register. -/
  | delete
  deriving DecidableEq, Repr

/-- Art. 15: whether a given measure is lawful on the grounds. -/
def measureAllowed (g : Grounds) : Measure → Bool
  | .suspend => permittedMeasures g != .noMeasure
  | .delete => permittedMeasures g == .suspensionOrDeletion

/-- Art. 15(2): a supervision report alone never permits deletion. -/
theorem supervision_report_no_deletion :
    measureAllowed ⟨false, true, false, false⟩ .delete = false := by decide

/-- Art. 15: deletion is never permitted where suspension is not. -/
theorem delete_implies_suspend (g : Grounds) (h : measureAllowed g .delete = true) :
    measureAllowed g .suspend = true := by
  unfold measureAllowed at *
  revert h
  cases permittedMeasures g <;> decide

/-- Art. 15: the register status after a measure. -/
def applyMeasure : Measure → RegisterStatus
  | .suspend => .suspended
  | .delete => .deleted

/-- Art. 15(10): a suspension is lifted on satisfactory information of compliance. -/
def liftSuspension (s : RegisterStatus) (satisfactory : Bool) : RegisterStatus :=
  if s = .suspended && satisfactory then .registered else s

/-- Art. 15(10): a deletion is not lifted. -/
theorem deletion_not_lifted (b : Bool) : liftSuspension .deleted b = .deleted := by
  simp [liftSuspension]

/-- Art. 15(3) with Art. 3 of Regulation No 1182/71: day number of the last day of the two
months to submit after being required to do so. -/
def submissionDeadlineDay (hol : List Date) (required : Date) : Nat :=
  Reg1182_71.periodEnd hol required (.months 2)

/-- Art. 15(3): the same, as a date. -/
def submissionDeadline (hol : List Date) (required : Date) : Date :=
  Reg1182_71.periodEndDate hol required (.months 2)

/-- Art. 15(3): whether the organisation missed the two months, as of `asOf`. -/
def missedSubmission (hol : List Date) (required : Date) (submitted : Option Date) (asOf : Date) :
    Bool :=
  match submitted with
  | some s => decide (submissionDeadlineDay hol required < s.toDays)
  | none => decide (submissionDeadlineDay hol required < asOf.toDays)

/-- Art. 15(3): a submission within the two months is never missed. -/
theorem timely_submission (hol : List Date) (required s asOf : Date)
    (h : s.toDays ≤ submissionDeadlineDay hol required) :
    missedSubmission hol required (some s) asOf = false := by
  simp only [missedSubmission, decide_eq_false_iff_not]
  omega

/-- Art. 15(3) with Art. 3(4) of Regulation No 1182/71: a submission on the calendar end of the
two months is always in time. -/
theorem calendar_end_in_time (hol : List Date) (required asOf : Date) :
    missedSubmission hol required (some (required.addMonths 2)) asOf = false :=
  timely_submission hol required _ asOf
    (Reg1182_71.lastDay_le_periodEnd hol required (.months 2))

/-! ## The EMAS logo (Arts. 10 and 35(2), Annex V) -/

/-- Annex V, point 2: the colour schemes of the logo. -/
inductive LogoColour where
  /-- Three colours: Pantone 355 green, 109 yellow and 286 blue. -/
  | threeColours
  /-- Black. -/
  | black
  /-- White. -/
  | white
  /-- Grey scale. -/
  | greyScale
  /-- Any other rendering. -/
  | otherColours
  deriving DecidableEq, Repr

/-- Annex V, point 2: whether the colour scheme is allowed. -/
def LogoColour.allowed : LogoColour → Bool
  | .otherColours => false
  | _ => true

/-- Arts. 10 and 35(2): who uses the logo. -/
inductive LogoUser where
  /-- An organisation with its register status (Art. 10). -/
  | organisation (status : RegisterStatus)
  /-- A Competent Body, Accreditation or Licensing Body, national authority or other
  stakeholder promoting EMAS (Art. 35(2)). -/
  | promoter
  deriving DecidableEq, Repr

/-- Arts. 10 and 35(2): one use of the logo. -/
structure LogoUse where
  /-- Who uses the logo. -/
  user : LogoUser
  /-- Art. 10(1): the logo bears the registration number. -/
  bearsRegistrationNumber : Bool
  /-- Art. 10(2) and Annex V: colour scheme. -/
  colour : LogoColour
  /-- Art. 10(2) and Annex V: the other technical specifications respected. -/
  otherSpecifications : Bool
  /-- Art. 10(4)(a): on a product or its packaging. -/
  onProductOrPackaging : Bool
  /-- Art. 10(4)(b): with comparative claims or confusable with product labels. -/
  comparativeOrConfusing : Bool
  /-- Art. 10(3): the corporate registration does not include all sites. -/
  partialCorporate : Bool
  /-- Art. 10(3): the communication makes clear which sites are covered. -/
  sitesMadeClear : Bool
  /-- Art. 35(2): the use suggests a registration that does not exist. -/
  suggestsRegistration : Bool
  deriving DecidableEq, Repr

/-- Arts. 10(1) to (4) and 35(2): whether a use of the logo is lawful. -/
def logoUseLawful (u : LogoUse) : Bool :=
  u.colour.allowed && u.otherSpecifications && !u.onProductOrPackaging &&
    !u.comparativeOrConfusing &&
    match u.user with
    | .organisation s =>
      s == .registered && u.bearsRegistrationNumber && (!u.partialCorporate || u.sitesMadeClear)
    | .promoter => !u.bearsRegistrationNumber && !u.suggestsRegistration

/-- Art. 10(4)(a): the logo is never lawful on products or packaging. -/
theorem logo_never_on_products (u : LogoUse) (h : u.onProductOrPackaging = true) :
    logoUseLawful u = false := by
  simp [logoUseLawful, h]

/-- Art. 10(1): a suspended or deleted organisation may not use the logo. -/
theorem logo_needs_registration (u : LogoUse) (s : RegisterStatus) (hs : s ≠ .registered)
    (hu : u.user = .organisation s) : logoUseLawful u = false := by
  have : (s == RegisterStatus.registered) = false := by simpa using hs
  simp [logoUseLawful, hu, this]

/-- Art. 10(5): validation of environmental information bearing the logo. -/
structure InformationValidation where
  /-- Art. 10(5): refers to the latest (updated) environmental statement. -/
  refersToLatestStatement : Bool
  /-- Art. 10(5)(a): accurate. -/
  accurate : Bool
  /-- Art. 10(5)(b): substantiated and verifiable. -/
  substantiated : Bool
  /-- Art. 10(5)(c): relevant and used in an appropriate context. -/
  relevant : Bool
  /-- Art. 10(5)(d): representative of the overall performance. -/
  representative : Bool
  /-- Art. 10(5)(e): unlikely to result in misinterpretation. -/
  notMisleading : Bool
  /-- Art. 10(5)(f): significant in relation to the overall impact. -/
  significant : Bool
  deriving DecidableEq, Repr

/-- Art. 10(5): whether published environmental information may bear the logo. -/
def informationMayBearLogo (status : RegisterStatus) (v : InformationValidation) : Bool :=
  status == .registered && v.refersToLatestStatement && v.accurate && v.substantiated &&
    v.relevant && v.representative && v.notMisleading && v.significant

/-! ## Environmental verifiers (Arts. 18 to 29) -/

/-- Art. 18(5) to (7): the stage of verification. -/
inductive Stage where
  /-- Art. 18(5): preparation for registration. -/
  | registration
  /-- Art. 18(6): renewal under Art. 6(1). -/
  | fullRenewal
  /-- Art. 18(7): renewal under Art. 6(2). -/
  | update
  deriving DecidableEq, Repr

/-- Art. 18(5) to (7): the requirements the verifier checks. -/
inductive Check where
  /-- A fully operational management system under Annex II. -/
  | operationalSystem
  /-- An audit programme planned and begun, covering at least the most significant impacts
  (Art. 18(5)(b)). -/
  | auditProgrammeBegun
  /-- An audit programme with one audit cycle completed (Art. 18(6)(b)). -/
  | auditCycleCompleted
  /-- A management review completed. -/
  | managementReview
  /-- An environmental statement under Annex IV, sectoral documents taken into account. -/
  | statement
  /-- An internal audit of performance and legal compliance (Art. 18(7)(a)). -/
  | internalAudit
  /-- Ongoing legal compliance and continuous improvement (Art. 18(7)(b)). -/
  | ongoingCompliance
  /-- An updated statement under Annex IV (Art. 18(7)(c)). -/
  | updatedStatement
  deriving DecidableEq, Repr

/-- Art. 18(5) to (7): the checks for each stage. -/
def checksFor : Stage → List Check
  | .registration => [.operationalSystem, .auditProgrammeBegun, .managementReview, .statement]
  | .fullRenewal => [.operationalSystem, .auditCycleCompleted, .managementReview, .statement]
  | .update => [.internalAudit, .ongoingCompliance, .updatedStatement]

/-- Art. 20(2)(a) to (j): the fields of competence of a verifier. -/
inductive CompetenceField where
  /-- Art. 20(2)(a): this Regulation. -/
  | regulation
  /-- Art. 20(2)(b): functioning of environmental management systems. -/
  | managementSystems
  /-- Art. 20(2)(c): sectoral reference documents under Art. 46. -/
  | sectoralDocuments
  /-- Art. 20(2)(d): legal requirements relevant to the activity. -/
  | legalRequirements
  /-- Art. 20(2)(e): environmental aspects and impacts. -/
  | aspectsAndImpacts
  /-- Art. 20(2)(f): technical aspects of the activity. -/
  | technicalAspects
  /-- Art. 20(2)(g): general functioning of the activity. -/
  | activityFunctioning
  /-- Art. 20(2)(h): environmental auditing. -/
  | auditing
  /-- Art. 20(2)(i): information audit and the statements. -/
  | informationAudit
  /-- Art. 20(2)(j): environmental dimension of products and services. -/
  | productDimension
  deriving DecidableEq, Repr

/-- Art. 20(2): the ten fields. -/
def competenceFields : List CompetenceField :=
  [.regulation, .managementSystems, .sectoralDocuments, .legalRequirements, .aspectsAndImpacts,
   .technicalAspects, .activityFunctioning, .auditing, .informationAudit, .productDimension]

/-- Art. 20(2): there are ten fields, (a) to (j). -/
theorem competenceFields_length : competenceFields.length = 10 := rfl

/-- Art. 22(2) and (3): competence for one third country. -/
structure ThirdCountryCompetence where
  /-- Art. 22(2)(a): knowledge of the environmental law of the third country. -/
  knowsLaw : Bool
  /-- Art. 22(2)(b): knowledge of its official language. -/
  knowsLanguage : Bool
  /-- Art. 22(3): contract with a qualified person or organisation. -/
  contractWithQualified : Bool
  /-- Art. 22(3): that person or organisation is independent of the organisation verified. -/
  partnerIndependent : Bool
  deriving DecidableEq, Repr

/-- Art. 22(2) and (3): the third-country requirements met, directly or by contract. -/
def ThirdCountryCompetence.ok (t : ThirdCountryCompetence) : Bool :=
  (t.knowsLaw && t.knowsLanguage) || (t.contractWithQualified && t.partnerIndependent)

/-- Arts. 20 to 22: a candidate environmental verifier. -/
structure Candidate where
  /-- Art. 21: a natural person performing verification individually. -/
  individualNaturalPerson : Bool
  /-- Art. 20(2): fields for which competence is evidenced. -/
  evidenced : List CompetenceField
  /-- Art. 20(3): continuing professional development. -/
  continuingDevelopment : Bool
  /-- Art. 20(4): external, independent, impartial and objective. -/
  independent : Bool
  /-- Art. 20(5): free from commercial, financial or other pressures. -/
  freeFromPressure : Bool
  /-- Art. 20(6): documented methods, quality control and confidentiality. -/
  documentedMethods : Bool
  /-- Art. 20(7): organisation chart and statement of legal status (organisations only). -/
  organisationChart : Bool
  /-- Art. 21(b): scope limited according to personal competence. -/
  scopeLimitedToCompetence : Bool
  /-- Art. 22: the third countries sought, with the competence for each. -/
  thirdCountries : List ThirdCountryCompetence
  deriving DecidableEq, Repr

/-- Arts. 20 to 22 and 28(3): whether accreditation or a licence may be granted, where
`naturalPersonsAllowed` is the choice of the Member State under Art. 28(3). -/
def eligible (naturalPersonsAllowed : Bool) (c : Candidate) : Bool :=
  competenceFields.all (fun x => c.evidenced.contains x) && c.continuingDevelopment &&
    c.independent && c.freeFromPressure && c.documentedMethods &&
    (if c.individualNaturalPerson then naturalPersonsAllowed && c.scopeLimitedToCompetence
     else c.organisationChart) &&
    c.thirdCountries.all ThirdCountryCompetence.ok

/-- Art. 28(3): where a Member State excludes natural persons, no individual is eligible. -/
theorem natural_person_excluded (c : Candidate) (h : c.individualNaturalPerson = true) :
    eligible false c = false := by
  simp [eligible, h]

/-- Art. 20(2): a missing field of competence bars accreditation. -/
theorem missing_field_ineligible (b : Bool) (c : Candidate) (x : CompetenceField)
    (h : c.evidenced.contains x = false) : eligible b c = false := by
  have hx : x ∈ competenceFields := by cases x <;> decide
  have : competenceFields.all (fun y => c.evidenced.contains y) = false := by
    rw [List.all_eq_false]
    exact ⟨x, hx, by show ¬ c.evidenced.contains x = true; rw [h]; decide⟩
  simp only [eligible, this, Bool.false_and]

/-- Arts. 20(1), 25(1) and 28(5): whether an activity (NACE code) is within a scope. -/
def withinScope (scope : List String) (nace : String) : Bool :=
  scope.any (fun s => s.isPrefixOf nace)

/-- Art. 23(1), 24 and 27: where a verification takes place. -/
inductive Place where
  /-- In a Member State, by code. -/
  | memberState (ms : String)
  /-- In a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 23(1)(a) to (c) and Art. 27(3): the Member State whose Accreditation or Licensing Body
supervises a verification by a verifier accredited or licensed in `home`. -/
def supervisingBody (home : String) : Place → String
  | .memberState ms => ms
  | .thirdCountry => home

/-- Art. 23(1)(a): in the Member State of accreditation, the granting body supervises. -/
theorem supervision_at_home (home : String) : supervisingBody home (.memberState home) = home :=
  rfl

/-- Arts. 23(2), 24(1) and 27(2): days of prior notice, four weeks in a Member State and six
weeks in a third country. -/
def noticeDays : Place → Nat
  | .memberState _ => 4 * 7
  | .thirdCountry => 6 * 7

/-- Arts. 23(2), 24(1), 27(2) and 27(3): the Member States whose bodies are notified, where
`registrationMS` is the Member State where the organisation applies or is registered. -/
def notifiedBodies (home registrationMS : String) : Place → List String
  | .memberState ms => [ms]
  | .thirdCountry => [registrationMS, home]

/-- Arts. 23(2), 24(1) and 27(3): the supervising body is always notified. -/
theorem supervisor_notified (home reg : String) (p : Place) :
    supervisingBody home p ∈ notifiedBodies home reg p := by
  cases p <;> simp [supervisingBody, notifiedBodies]

/-- Arts. 23(2), 24(1) and 27(2): whether notice given on `notified` is in time for a
verification starting on `start`. -/
def noticeInTime (p : Place) (notified start : Date) : Bool :=
  decide (notified.toDays + noticeDays p ≤ start.toDays)

/-- Art. 27(2): notice in time for a third country is in time for a Member State. -/
theorem thirdCountry_notice_suffices (ms : String) (n s : Date)
    (h : noticeInTime .thirdCountry n s = true) : noticeInTime (.memberState ms) n s = true := by
  unfold noticeInTime at *
  have := of_decide_eq_true h
  simp only [noticeDays] at this ⊢
  exact decide_eq_true (by omega)

/-- Art. 23(4): the latest date of the next supervision, 24 months after the last. -/
def nextSupervisionDue (last : Date) : Date := last.addMonths 24

/-- Arts. 23(7) and 29: status of an accreditation or licence. -/
inductive AccreditationStatus where
  /-- In force. -/
  | active
  /-- Suspended (Art. 29(3)). -/
  | suspended
  /-- Withdrawn or terminated (Art. 29(3)). -/
  | withdrawn
  /-- Scope restricted (Art. 23(7)). -/
  | restricted
  deriving DecidableEq, Repr

/-- Arts. 23(7) and 29(1): a measure against a verifier is lawful only after a hearing and the
consultation of the concerned parties. -/
def accreditationMeasureLawful (heard consulted : Bool) : Bool := heard && consulted

/-- Art. 29(4): a suspension is lifted on satisfactory information of compliance. -/
def liftAccreditationSuspension (s : AccreditationStatus) (satisfactory : Bool) :
    AccreditationStatus :=
  if s = .suspended && satisfactory then .active else s

/-- Art. 25(1), (8) and (9): what a verifier needs to validate a statement. -/
structure ValidationFacts where
  /-- Art. 25(1): written agreement on scope, independence and cooperation. -/
  writtenAgreement : Bool
  /-- Art. 25(8)(a): information and data reliable and correct. -/
  dataReliable : Bool
  /-- Art. 25(8)(b): no evidence of a breach of environmental law. -/
  noEvidenceOfBreach : Bool
  deriving DecidableEq, Repr

/-- Art. 25(1) and (8): whether the verifier may validate (and then issue the Art. 25(9)
declaration) for an activity with the given NACE code. -/
def mayValidate (scope : List String) (nace : String) (v : ValidationFacts) : Bool :=
  withinScope scope nace && v.writtenAgreement && v.dataReliable && v.noEvidenceOfBreach

/-- Art. 25(1): no validation outside the scope of accreditation or licence. -/
theorem no_validation_outside_scope (scope : List String) (nace : String) (v : ValidationFacts)
    (h : withinScope scope nace = false) : mayValidate scope nace v = false := by
  simp [mayValidate, h]

/-! ## Periodic duties of authorities (Arts. 17, 31, 32, 41 and 47) -/

/-- Arts. 17(2) and 31(1): peer evaluations at least every four years. -/
def peerEvaluationMaxYears : Nat := 4

/-- Art. 41(2): Member States report every two years. -/
def memberStateReportYears : Nat := 2

/-- Art. 47: the Commission reports every five years. -/
def commissionReportYears : Nat := 5

/-- Art. 32(5): the enforcement authority informs the Competent Body within one month of
becoming aware of a failure. -/
def enforcementNotificationDeadline (hol : List Date) (aware : Date) : Date :=
  Reg1182_71.periodEndDate hol aware (.months 1)

end EuLaw.Environment.EMAS
