import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.Languages
import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2019/517 on the .eu top-level domain

ELI <https://eur-lex.europa.eu/eli/reg/2019/517/oj>, OJ L 91, 29.3.2019, p. 25.
Checked on 12 December 2026. CELLAR lists consolidation 02019R0517-20190329
(Finnish only, including corrigendum 32019R0517R(01), OJ L 221, 10.7.2020, p. 164).
The English text remains 32019R0517. No subsequent amending act was identified.
The supplement 2020/1083, implementing acts 2020/857 and 2022/1862 and designation
decision 2021/1878 are separate instruments. The lists in 2022/1862 are inputs.

Art. 1(1)-(2) covers .eu and its available script variants, leaving national ccTLD
arrangements alone. All functions below concern such names. Dates are valid civil
dates. The historical comparison starts at publication. The allocation, enforcement
and operational rules in Chapter II concern the regime from 13 October 2022.
Use the dated entry points for actual requests and changes of holder circumstances.
Facts such as establishment, the merits of disputes, technical validity and national
law compliance require external findings. No finding is inferred from a postal address.

The EU text and its EEA application are distinguished. See EEA Agreement, Annex XI,
point 5o, Joint Committee Decision 83/2020, Art. 1 (OJ L 78, 16.3.2023, p. 30),
<https://eur-lex.europa.eu/eli/dec/2023/532/oj>. For the EEA reading, references
to Union law in Art. 4(4)-(5) and Art. 11(f) mean the EEA Agreement.
The model does not resolve territorial exceptions under the Treaties, interpret
individual contracts, implement IDN protocols or reproduce the general GDPR test.
Commission supervision, the advisory group and retained Union rights (Arts. 13 to 15)
are outside the model.
-/

namespace EuLaw.Digital.EuDomain

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions
open EuLaw.Institutions.Languages

/-! ## Effective dates and personal scope -/

/-- Art. 1(1)-(2). Available script variants of .eu fall within the same
framework. A national country-code domain is governed by its own arrangements. -/
inductive Tld where
  | eu | variant (available : Bool) | national | other
  deriving DecidableEq, Repr

/-- Art. 1(1)-(2). Scope of the .eu rules, independent of the applicant. -/
def Tld.covered : Tld → Bool
  | .eu => true
  | .variant available => available
  | .national | .other => false

/-- Art. 22, first paragraph. Count twenty calendar days after publication. -/
def entry : Date := (Date.mk 2019 3 29).addDays 20

/-- Art. 22, third paragraph. Only the amendment in Art. 20 starts on this date. -/
def amendment : Date := ⟨2019, 10, 19⟩

/-- Art. 22, second paragraph. General application of the new regime. -/
def application : Date := ⟨2022, 10, 13⟩

/-- Arts. 20 to 22. Distinguish entry into force from the two application dates. -/
inductive Phase where
  | beforeEntry | inForceOnly | amended733 | current
  deriving DecidableEq, Repr

/-- Arts. 20 to 22. The first two phases still use the original eligibility test. -/
def phase (d : Date) : Phase :=
  if d < entry then .beforeEntry
  else if d < amendment then .inForceOnly
  else if d < application then .amended733
  else .current

/-- Art. 21. Both 733/2002 and 874/2004 cease to apply at the same handover. -/
def predecessorsRepealed (d : Date) : Bool := decide (application ≤ d)

/-- Arts. 20 to 22. There is neither a gap nor an overlap at repeal. -/
theorem current_iff_repeal (d : Date) :
    phase d = .current ↔ predecessorsRepealed d = true := by
  have h₁ : entry.toDays < amendment.toDays := by decide
  have h₂ : amendment.toDays < application.toDays := by decide
  simp only [phase, predecessorsRepealed, decide_eq_true_eq]
  change (if d.toDays < entry.toDays then Phase.beforeEntry
    else if d.toDays < amendment.toDays then .inForceOnly
    else if d.toDays < application.toDays then .amended733 else .current) = .current ↔
      application.toDays ≤ d.toDays
  split
  · simp only [reduceCtorEq, false_iff] <;> omega
  split
  · simp only [reduceCtorEq, false_iff] <;> omega
  split <;> simp <;> omega

/-- Art. 3 and Art. 20. The literal EU test, the EEA extension and the Registry's
published rollout date for EEA citizenship are separate readings. -/
inductive Scope where
  | eu | eea | eurid
  deriving DecidableEq, Repr

/-- Art. 3(a)-(d). A legally relevant jurisdiction. A Member State constructor means
territory within scope for this purpose. Switzerland, for example, is outside. -/
inductive Place where
  | member (state : MemberState)
  | iceland | liechtenstein | norway | uk | outside
  deriving DecidableEq, Repr

/-- Art. 3(b)-(d) and Art. 20(ii)-(iv). EEA residence and establishment already
qualified under the former regime (Annex XI, former point 5oa). UK connections
count through the transition under Withdrawal Agreement Arts. 126 and 127(6),
see also COM(2020) 324 final on .eu domain names. -/
def territorial (s : Scope) (d : Date) : Place → Bool
  | .member _ => true
  | .uk => decide (d < ⟨2021, 1, 1⟩)
  | .iceland | .liechtenstein | .norway => s != .eu
  | .outside => false

/-- Art. 3(a) and Art. 20(i). Decision 83/2020 entered into force on 1 August
2021 (EEA Annex XI, note to point 5o). EURid gives 2 August for its rollout,
<https://eurid.eu/en/knowledge-centre/rules-for-eu-domains/>. UK nationality
alone ceased to confer Union citizenship on withdrawal (C-673/20, paras 55-58).
We use citizenship status for this limb and keep UK residence separate. -/
def citizenship (s : Scope) (d : Date) : Place → Bool
  | .member _ => true
  | .uk => decide (d < ⟨2020, 2, 1⟩)
  | .iceland | .liechtenstein | .norway =>
    match s with
    | .eu => false
    | .eea => decide (Date.mk 2021 8 1 ≤ d)
    | .eurid => decide (Date.mk 2021 8 2 ≤ d)
  | .outside => false

/-- Art. 3(a)-(d) and Art. 20. Multiple nationalities and places of establishment
are possible. For an undertaking supply actual establishments and, for the historical
comparison, the three connecting factors in original Art. 4(2)(b)(i) of 733/2002.
For an organisation the national law reservation is assessed per establishment. -/
inductive Party where
  | person (nationalities : List Place) (residence : Place)
  | undertaking (established : List Place) (office administration business : Place)
  | organisation (established : List (Place × Bool))
  deriving DecidableEq, Repr

/-- Art. 3(a)-(d) and Art. 20(i)-(iv). Citizenship takes priority so that a citizen
resident in a Member State is never classified as a non-citizen resident. -/
inductive Basis where
  | citizen | resident | undertaking | organisation
  deriving DecidableEq, Repr

/-- Arts. 3, 20 and 22. Before 19 October 2019 apply original Art. 4(2)(b)
of 733/2002. From then on the four alternatives are identical across the 2022
handover. Establishment is an assessed fact, without imposing all three locations
required of the Registry by Art. 9(1). The national law proviso is treated as
a separate condition for an organisation to rely on that establishment. -/
def basis (s : Scope) (d : Date) : Party → Option Basis
  | .person ns r =>
    if amendment ≤ d ∧ ns.any (citizenship s d) then some .citizen
    else if territorial s d r then some .resident else none
  | .undertaking es o a b =>
    let sites := if d < amendment then [o, a, b] else es
    if sites.any (territorial s d) then some .undertaking else none
  | .organisation es =>
    if es.any (fun e => territorial s d e.1 && e.2) then some .organisation else none

/-- Arts. 3 and 20. Eligibility to request one or more names, independent of availability. -/
def eligible (s : Scope) (d : Date) (p : Party) : Bool := (basis s d p).isSome

/-- Art. 20, replacing Art. 4(2)(b) of 733/2002. The amended registration
obligation runs through any accredited .eu Registrar for the interim period. -/
def interimRequest (s : Scope) (d : Date) (p : Party) (accredited : Bool) : Bool :=
  phase d == .amended733 && accredited && eligible s d p

/-- Art. 3(a) and Art. 20(i). Moving abroad cannot defeat a qualifying citizenship,
even if it is only one of several nationalities. -/
theorem citizen_abroad (s : Scope) (d : Date) (h : amendment ≤ d)
    (ns : List Place) (m : MemberState) (hm : Place.member m ∈ ns) (r : Place) :
    basis s d (.person ns r) = some .citizen := by
  have hc : ns.any (citizenship s d) = true :=
    List.any_eq_true.mpr ⟨.member m, hm, rfl⟩
  simp [basis, h, hc]

/-- Art. 3(b) and Art. 20(ii). With no qualifying nationality, residence
is both necessary and sufficient. This includes stateless residents. -/
theorem residence_decides (s : Scope) (d : Date) (ns : List Place) (r : Place)
    (h : ns.any (citizenship s d) = false) :
    eligible s d (.person ns r) = territorial s d r := by
  cases hr : territorial s d r <;> simp [eligible, basis, h, hr]

/-- Art. 19(2)-(3). Deadline for the Commission to take the designation and
contracting measures. The old contract runs through 12 October 2022. -/
def transitionOnTime (designationMeasures contractMeasures : Date) : Bool :=
  decide (designationMeasures ≤ Date.mk 2021 10 12 ∧ contractMeasures ≤ Date.mk 2021 10 12)

/-- Art. 19(2)-(3). Which Registry contract governs during the transition and after it. -/
inductive Contract where
  | former | replacement
  deriving DecidableEq, Repr

/-- Art. 19(2)-(3). The switch does not depend on compliance with the earlier deadline. -/
def governingContract (d : Date) : Contract :=
  if d < application then .former else .replacement

/-- Arts. 19(2)-(3), 21 and 22. The old contract cannot survive repeal
and the replacement is never effective before it. -/
theorem contract_and_repeal (d : Date) :
    governingContract d = .replacement ↔ predecessorsRepealed d = true := by
  simp only [governingContract, predecessorsRepealed, decide_eq_true_eq]
  change (if d.toDays < application.toDays then Contract.former else .replacement) =
    .replacement ↔ application.toDays ≤ d.toDays
  split <;> simp <;> omega

/-! ## Existing registrations, changes of facts and remedies -/

/-- Art. 4(2). Expiry here means expiry without renewal. A renewed registration
continues to exclude another application just like an unexpired one. -/
inductive Status where
  | free | registered | renewed | expired | revoked
  deriving DecidableEq, Repr

/-- Art. 4(2). A registration still subsists. -/
def Status.live (st : Status) : Bool := st == .registered || st == .renewed

/-- Art. 19(1). At the handover retain the existing holder's rights for the
same name registered under Art. 4(2)(b) of 733/2002. No fresh eligibility test
at the switch, no revival of expired names and no priority for other names.
The argument is the status immediately before the handover. -/
def protectedAtHandover (under733 : Bool) (st : Status) : Bool := under733 && st.live

/-- Art. 4(3)(a)-(c). Assess the holder now. The last flag is a breach of
registration requirements under Art. 11(b)-(c), not any breach of contract.
The power is discretionary and needs no prior dispute process. -/
structure Holding where
  status : Status
  holder : Party
  registryDebt : Bool := false
  requestBreach : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(3) and Art. 19(1). Continuity at handover is read without a permanent
exemption from later review. Only this Regulation's own-initiative power is tested. -/
def mayRevoke (s : Scope) (d : Date) (h : Holding) : Bool :=
  predecessorsRepealed d && h.status.live &&
    (h.registryDebt || !eligible s d h.holder || h.requestBreach)

/-- Art. 4(3). Isolate the effect of this power from court orders and expiry. -/
def afterReview (s : Scope) (d : Date) (h : Holding) (exercise : Bool) : Status :=
  if exercise && mayRevoke s d h then .revoked else h.status

/-- Art. 19(1) and Art. 4(3). A holder protected at the switch keeps a live
registration without a new application. This is compatible with later exercise
of the power to revoke, if the holder then ceases to qualify. -/
theorem retained_without_reapplication (s : Scope) (h : Holding)
    (prior : protectedAtHandover true h.status = true) :
    (afterReview s application h false).live = true := by
  simpa [protectedAtHandover, afterReview] using prior

/-- Art. 4(3)(b). A change in the facts or law can remove an existing basis.
The two snapshots concern the same party, without a transfer. -/
def lostEligibility (s : Scope) (thenDate now : Date) (former current : Party) : Bool :=
  decide (thenDate < now) && eligible s thenDate former && !eligible s now current

/-- Art. 4(3)(b). Loss makes revocation available for a live registration
but does not itself bring about expiry, revocation or a fresh allocation. -/
theorem effect_of_loss (s : Scope) (d₀ d : Date) (p : Party) (h : Holding)
    (ht : predecessorsRepealed d = true) (hl : h.status.live = true)
    (loss : lostEligibility s d₀ d p h.holder = true) :
    afterReview s d h true = .revoked ∧ (afterReview s d h false).live = true := by
  have he : eligible s d h.holder = false := by
    simp only [lostEligibility, Bool.and_eq_true, Bool.not_eq_true'] at loss
    exact loss.2
  simp [afterReview, mayRevoke, ht, hl, he]

/-- Art. 4(3)(a)-(c). Restoring eligibility removes only the eligibility ground. -/
theorem restored (s : Scope) (d : Date) (h : Holding)
    (ht : predecessorsRepealed d = true) (hl : h.status.live = true)
    (he : eligible s d h.holder = true) :
    mayRevoke s d h = (h.registryDebt || h.requestBreach) := by
  simp [mayRevoke, ht, hl, he]

/-- Art. 4(4). The proceeding must be appropriate and follow Art. 11.
A complaint alone is represented by absence of a completed proceeding. -/
inductive Procedure where
  | adr | judicial
  deriving DecidableEq, Repr

/-- Art. 4(4)(a)-(b). The established right belongs to the protected name.
Holder rights and legitimate interest are assessed at registration. -/
structure Dispute where
  completed : Option Procedure
  protectedRight : Bool
  identicalOrConfusing : Bool
  holderRight : Bool
  legitimateInterest : Bool
  badFaithRegistration : Bool
  badFaithUse : Bool
  deriving DecidableEq, Repr

/-- Art. 4(4). Either no right and no legitimate interest, or bad faith
at registration or in use. The common procedural and similarity tests remain. -/
def disputeGround (c : Dispute) : Bool :=
  c.completed.isSome && c.protectedRight && c.identicalOrConfusing &&
    ((!c.holderRight && !c.legitimateInterest) || c.badFaithRegistration || c.badFaithUse)

/-- Art. 4(4)(b). Even a holder with a legitimate interest may face a remedy
for subsequent bad-faith use. The protected right and procedure are still needed. -/
theorem interest_is_no_defence_to_bad_faith (c : Dispute)
    (hi : c.legitimateInterest = true) :
    disputeGround c = (c.completed.isSome && c.protectedRight &&
      c.identicalOrConfusing && (c.badFaithRegistration || c.badFaithUse)) := by
  simp [disputeGround, hi]

/-- Art. 4(6). Necessary condition for any transfer under the current regime.
Other contractual conditions of transfer remain outside this test. -/
def transferGate (s : Scope) (d : Date) (recipient : Party) : Bool :=
  predecessorsRepealed d && eligible s d recipient

/-- Art. 4(4),(6). The subsequent transfer remedy additionally requires that
revocation under this procedure has occurred and a transfer is necessary. -/
def disputeTransfer (s : Scope) (d : Date) (c : Dispute) (revoked necessary : Bool)
    (recipient : Party) : Bool :=
  disputeGround c && revoked && necessary && transferGate s d recipient

/-- Art. 4(6). Even a successful claimant cannot take a name if ineligible. -/
theorem no_ineligible_transfer (s : Scope) (d : Date) (p : Party)
    (he : eligible s d p = false) (c : Dispute) (revoked necessary : Bool) :
    disputeTransfer s d c revoked necessary p = false := by
  simp [disputeTransfer, transferGate, he]

/-- Art. 4(5). A final decision is also a decision. Stages are notifications
to the Registry, distinct from the period of validity of the order. -/
inductive Notification where
  | none | decision | final
  deriving DecidableEq, Repr

/-- Art. 4(5). Findings under Union law or compatible national law.
The EEA court and governing law are assessed under Annex XI, point 5o. -/
structure Order where
  competentCourt : Bool := false
  qualifyingLaw : Bool := false
  defamatory : Bool := false
  racist : Bool := false
  againstPublicPolicy : Bool := false
  againstPublicSecurity : Bool := false
  notification : Notification := .none
  stillValid : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(5), first sentence. A court of a Member State and one listed finding
are required. The facts refer to the order at the time of the decision. -/
def Order.qualifies (o : Order) : Bool :=
  o.competentCourt && o.qualifyingLaw &&
    (o.defamatory || o.racist || o.againstPublicPolicy || o.againstPublicSecurity)

/-- Art. 4(5). The first two duties arise on notification. The third is a
continuing bar for as long as the order is valid, including after revocation. -/
structure CourtDuties where
  blockOnNotice : Bool
  revokeOnNotice : Bool
  barNewRegistration : Bool
  deriving DecidableEq, Repr

/-- Art. 4(5). The future bar concerns a name subject to a valid order.
Notification is expressly required for blocking and revoking the existing name. -/
def duties (o : Order) : CourtDuties :=
  ⟨o.qualifies && o.notification != .none, o.qualifies && o.notification == .final,
   o.qualifies && o.stillValid⟩

/-- Art. 4(5). A final notice requiring revocation also triggers blocking. -/
theorem revocation_includes_block (o : Order) (h : (duties o).revokeOnNotice = true) :
    (duties o).blockOnNotice = true := by
  simp [duties] at h
  simp [duties, h.1, h.2]

/-! ## Reservation and first correct request -/

/-- Art. 6(3)(a)-(b). The two possible national notifications. -/
inductive Listing where
  | prohibited (nationalProhibition : Bool)
  | reserved (recognisedGeoTerm affectsPoliticalOrTerritorialOrganisation : Bool)
  deriving DecidableEq, Repr

/-- Art. 6(3). A new notification cannot displace an existing registration
or reservation. The geographic restriction applies only to the reserved list. -/
def mayNotify (alreadyReserved : Bool) (st : Status) (listing : Listing) : Bool :=
  !alreadyReserved && !st.live && match listing with
    | .prohibited prohibited => prohibited
    | .reserved recognised affects => recognised && affects

/-- Art. 6(1)-(2). Special uses outside ordinary allocation. -/
inductive SpecialUse where
  | operations (necessaryUnderContract : Bool)
  | unionBody (commissionInstruction directlyUnderEu : Bool)
  deriving DecidableEq, Repr

/-- Art. 6(1)-(2). Authority to reserve or register for either special use. -/
def specialAuthority : SpecialUse → Bool
  | .operations necessary => necessary
  | .unionBody instruction direct => instruction && direct

/-- Art. 6(3)-(4), Art. 10(i) and Implementing Regulation 2022/1862, Arts. 1-2.
Use the applicable adopted lists, not merely a notification. A blocked name or
a prohibited alpha-2 code is closed. For a reserved name supply the indicated
State(s). Names already set aside for Art. 6(1)-(2) uses are also closed here. -/
inductive Access where
  | publicName | closed | statesOnly (listed : List Place)
  deriving DecidableEq, Repr

/-- Art. 4(1), Art. 6(3)(b) and Art. 11(b). A request as received by the
Registry. State capacity must be independently verified. An establishment
in that State gives no such capacity. -/
structure Request where
  applicant : Party
  technicallyCorrect : Bool
  actingForState : Option Place := none
  deriving DecidableEq, Repr

/-- Art. 6(3)(b). A reserved name is available only at the second level and
only to the indicated authorities. -/
def Access.admits (rule : Access) (secondLevel : Bool) (r : Request) : Bool :=
  match rule with
  | .publicName => true
  | .closed => false
  | .statesOnly xs => secondLevel && r.actingForState.any (fun x => xs.contains x)

/-- Art. 4(1), Art. 6(3) and Art. 10(e),(i). Test a single candidate for the name. -/
def admissible (s : Scope) (d : Date) (rule : Access) (secondLevel : Bool)
    (r : Request) : Bool :=
  r.technicallyCorrect && eligible s d r.applicant && rule.admits secondLevel r

/-- Art. 4(1)-(2),(5) and Art. 10(e). Requests for the same name are in strict
Registry receipt order, including any technical tie resolution. A correction is
a new receipt. The result is the required allocation under the modelled rules.
Other holds such as contractual quarantine are assumed cleared. -/
def allocate (s : Scope) (d : Date) (st : Status) (o : Order) (rule : Access)
    (secondLevel : Bool) (queue : List Request) (tld : Tld := .eu) : Option Request :=
  if tld.covered && predecessorsRepealed d && !st.live && !(duties o).barNewRegistration then
    queue.find? (admissible s d rule secondLevel)
  else none

/-- Art. 4(1). A prefix of unsuccessful requests cannot displace the first
correct eligible applicant, regardless of any later requests. -/
theorem first_correct (s : Scope) (d : Date) (rule : Access) (level : Bool)
    (early late : List Request) (winner : Request)
    (ht : predecessorsRepealed d = true)
    (skip : ∀ r ∈ early, admissible s d rule level r = false)
    (ok : admissible s d rule level winner = true) :
    allocate s d .free {} rule level (early ++ winner :: late) = some winner := by
  simp only [allocate, Tld.covered, ht, Status.live, duties, Order.qualifies]
  change (early ++ winner :: late).find? (admissible s d rule level) = some winner
  induction early with
  | nil => simp [ok]
  | cons r rs ih =>
    have hr := skip r (by simp)
    have tail := ih (fun x hx => skip x (by simp [hx]))
    simpa [List.find?, hr] using tail

/-- Art. 4(2),(5). Neither a still-live registration nor a valid judicial bar
can be defeated by an otherwise successful request. -/
theorem unavailable (tld : Tld) (s : Scope) (d : Date) (st : Status) (o : Order)
    (rule : Access) (level : Bool) (queue : List Request)
    (stop : st.live = true ∨ (duties o).barNewRegistration = true) :
    allocate s d st o rule level queue tld = none := by
  rcases stop with h | h <;> simp [allocate, h]

/-! ## Registration services and the designated Registry -/

/-- Art. 5(1) and Art. 2(3). For a character belonging to the given language,
test when support is required. Standards and IDN protocol permission are inputs. -/
def characterRequired (d : Date) (language : Lang) (standard idnAllowed : Bool) : Bool :=
  decide (officialOn language d) && standard && idnAllowed

/-- Art. 5(2). Prohibitions on choosing law and forum apply to Registry to
Registrar and Registrar to registrant contracts. Absence of a designation is
permitted. A conflict with Brussels I bis or a protected international instrument
is referred for separate assessment, never silently approved. -/
inductive ChoiceReview where
  | complies | prohibited | externalReview
  deriving DecidableEq, Repr

/-- Art. 5(2). Test both designations, including an arbitral or other body.
The place of the chosen law stands for the State whose law is designated. -/
def reviewChoices (s : Scope) (d : Date) (law forum : Option Place)
    (externalIssue : Bool) : ChoiceReview :=
  if externalIssue then .externalReview
  else if [law, forum].all (fun choice => choice.all (territorial s d)) then .complies
  else .prohibited

/-- Art. 7(1). The accreditation procedure needs prior Commission approval
as well as reasonable terms, transparency, equal access and easy public access. -/
def accreditationComplies (reasonable transparent nonDiscriminatory approvedInAdvance
    publiclyAccessible : Bool) : Bool :=
  reasonable && transparent && nonDiscriminatory && approvedInAdvance && publiclyAccessible

/-- Art. 7(2). Attributes are equivalence classes assessed on the merits.
Compare two accredited Registrars in like circumstances offering equivalent
services and compare each with the Registry's own equivalent offering. -/
structure Terms where
  conditions : Nat
  serviceQuality : Nat
  informationQuality : Nat
  deriving DecidableEq, Repr

/-- Art. 7(2). Pairwise equal treatment alone does not establish parity
with the Registry. Only include genuinely comparable offerings. -/
def parity (registrars : List Terms) (own : Option Terms) : Bool :=
  match registrars with
  | [] => true
  | first :: rest =>
    rest.all (fun r => r.conditions == first.conditions) &&
    own.all (fun t => (first :: rest).all (fun r => r == t))

/-- Art. 8(1)-(3),(5). Ordinary designation requires completion of the
delegated eligibility and selection procedure and implementing principles.
The immediately applicable route derogates only from paragraphs 1 to 3. -/
inductive Designation where
  | ordinary (delegatedProcedureComplete implementingPrinciplesAdopted : Bool)
  | immediate (imperativeUrgency immediatelyApplicableAct : Bool)
  deriving DecidableEq, Repr

/-- Art. 8(3),(5). Is there authority to designate via the chosen route? -/
def Designation.authorised : Designation → Bool
  | .ordinary complete principles => complete && principles
  | .immediate urgent act => urgent && act

/-- Art. 8(4) and Art. 11(a)-(g). Minimum contract content. Each policy
denotes substantive provision for its subject. Authority access must be for
crime prevention, detection, investigation or prosecution on a qualifying
legal basis, with checks and balances. -/
inductive Term where
  | services | supervision | registryObligations
  | adr | requestProcedures | eligibilityChecks | dataChecks | speculation
  | abuse | timelyBadFaithDetection | revocation | intellectualProperty
  | safeguardedAuthorityAccess | amendmentProcedure
  deriving DecidableEq, Repr

/-- Art. 8(4) and Art. 11(a)-(g). Identify omissions, allowing additional terms. -/
def missingTerms (included : List Term) : List Term :=
  let minimum : List Term :=
    [.services, .supervision, .registryObligations, .adr, .requestProcedures,
     .eligibilityChecks, .dataChecks, .speculation, .abuse, .timelyBadFaithDetection,
     .revocation, .intellectualProperty, .safeguardedAuthorityAccess, .amendmentProcedure]
  minimum.filter (fun t => !included.contains t)

/-- Art. 8(4)-(5). A contract remains required after urgent designation.
Use a half-open term and count renewals since the last selection, including
the proposed one. The act allows one renewal without fresh selection. -/
def validAppointment (route : Designation) (start : Date) (finish : Option Date)
    (renewals : Nat) (terms : List Term) : Bool :=
  route.authorised && finish.any (fun d => decide (start < d)) &&
    decide (renewals ≤ 1) && (missingTerms terms).isEmpty

/-- Art. 8(4)-(5). Urgency cannot authorise a second renewal without selection. -/
theorem no_second_renewal (route : Designation) (start : Date) (finish : Option Date)
    (terms : List Term) (n : Nat) (h : 2 ≤ n) :
    validAppointment route start finish n terms = false := by
  have hn : ¬ n ≤ 1 := by omega
  simp [validAppointment, hn]

/-- Art. 9(1). All three locations are required for the not-for-profit Registry.
This tests the basic act, without the additional selection criteria of 2020/1083. -/
def registryQualifies (s : Scope) (d : Date) (nonProfit : Bool)
    (office administration business : Place) : Bool :=
  nonProfit && [office, administration, business].all (territorial s d)

/-- Art. 9(2). Fees are optional. A direct cost nexus must be shown for each
charge. No exact equality or numerical cap is inferred. -/
def chargesComply (costLinks : List Bool) : Bool := costLinks.all id

/-- Art. 10(d),(f),(g). Prior consent to the delegation contract, access to
safeguarded ADR for both categories of contracting parties without prejudice to
court proceedings, and the two database duties. -/
structure ServiceDuties where
  delegationWithPriorConsent : Bool
  registrarADR : Bool
  registrantADR : Bool
  proceduralGuarantees : Bool
  courtAccessPreserved : Bool
  databasesAvailable : Bool
  databasesIntact : Bool
  deriving DecidableEq, Repr

/-- Art. 10(d),(f),(g). Contractual ADR and database availability cannot
substitute for access to courts or for database integrity. -/
def ServiceDuties.met (a : ServiceDuties) : Bool :=
  a.delegationWithPriorConsent && a.registrarADR && a.registrantADR &&
    a.proceduralGuarantees && a.courtAccessPreserved && a.databasesAvailable &&
    a.databasesIntact

/-- Art. 10(h). The Registry pays for an escrow agreement with Commission
consent and the Commission as beneficiary. Each deposit date records delivery
of an up-to-date electronic copy to that agent. -/
structure Escrow where
  registryPays : Bool
  consent : Bool
  reputableAgent : Bool
  agentEstablished : Place
  commissionBeneficiary : Bool
  deposits : List Date
  deriving DecidableEq, Repr

/-- Art. 10(h). Every calendar day of the review interval, including weekends.
Dates before the interval and duplicate deposits cannot fill a missed day. -/
def escrowComplies (s : Scope) (first : Date) (days : Nat) (a : Escrow) : Bool :=
  a.registryPays && a.consent && a.reputableAgent &&
    territorial s first a.agentEstablished && a.commissionBeneficiary &&
    (List.range days).all (fun k => a.deposits.contains (first.addDays k))

/-- Art. 10(h). Extending a review interval cannot cure a missed deposit. -/
theorem escrow_prefix (s : Scope) (first : Date) (a : Escrow) {m n : Nat}
    (hmn : m ≤ n) (h : escrowComplies s first n a = true) :
    escrowComplies s first m a = true := by
  simp only [escrowComplies, Bool.and_eq_true, List.all_eq_true] at h ⊢
  exact ⟨h.1, fun k hk => h.2 k (List.mem_range.mpr (Nat.lt_of_lt_of_le
    (List.mem_range.mp hk) hmn))⟩

/-- Art. 10(k). The published Art. 11 principles and procedures must be
available in every official language of the Union institutions. -/
def missingLanguages (d : Date) (published : List Lang) : List Lang :=
  (officialLanguages d).filter (fun l => !published.contains l)

/-- Art. 10(l). Two successive compliance audits, at most two calendar years
apart. The second must be independent, funded by the Registry and reported to
the Commission. Assume a maximum calendar gap, with no weekend postponement. -/
def auditComplies (previous next : Date) (independent registryPays reported : Bool) : Bool :=
  decide (previous < next ∧ next ≤ previous.addMonths 24) &&
    independent && registryPays && reported

/-- Art. 12(1)-(2) and Art. 2(4). The WHOIS facility is for security, stability
and resilience. Each element must be proportionate to that purpose. Neither
public disclosure of all fields nor unrestricted access follows from inclusion. -/
structure Whois where
  diligentlyManaged : Bool
  accurate : Bool
  upToDate : Bool
  relevantAdminContacts : Bool
  relevantHolderData : Bool
  excessiveFields : List String
  gdprCompliant : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1)-(2). GDPR compliance is a separate input alongside data quality,
completeness and minimisation. -/
def Whois.complies (w : Whois) : Bool :=
  w.diligentlyManaged && w.accurate && w.upToDate && w.relevantAdminContacts &&
    w.relevantHolderData && w.excessiveFields.isEmpty && w.gdprCompliant

/-! ## Commission procedures and time limits -/

/-- Art. 16(1)-(3). The regular performance assessment uses the Art. 10(l)
audit results. The earlier reviews concern cooperation with EUIPO and other
agencies and simple procedures for SMEs, then possible extension of Art. 9. -/
inductive Assessment where
  | performance (cycle : Nat)
  | cooperationAndProcedures
  | registryCriteria
  deriving DecidableEq, Repr

/-- Art. 16(1)-(3). Calendar dates as specified, including the express 2020
deadline before general application. The first cycle is numbered zero. -/
def Assessment.due : Assessment → Date
  | .performance n => ⟨2027 + 3 * n, 10, 13⟩
  | .cooperationAndProcedures => ⟨2020, 6, 30⟩
  | .registryCriteria => ⟨2024, 10, 13⟩

/-- Art. 16(4). The obligation to report to both Parliament and Council
covers paragraphs 1 and 2. A proposal under paragraph 3 is discretionary. -/
def assessmentComplies (a : Assessment) (completed : Date)
    (reportedToParliament reportedToCouncil : Bool) : Bool :=
  decide (completed ≤ a.due) &&
    (a == .registryCriteria || (reportedToParliament && reportedToCouncil))

/-- Art. 16(1). The statutory schedule stays anchored to the first deadline
even if actual assessments are early or late. -/
theorem three_year_cycle (n : Nat) :
    (Assessment.performance (n + 1)).due.year =
      (Assessment.performance n).due.year + 3 := by
  simp only [Assessment.due]
  omega

/-- Art. 6(4), Art. 8(2) and Art. 17(1)-(2). For adoption of national lists
and contract principles use the Communications Committee examination procedure
under Art. 5 of 182/2011. Assume all States participate and ordinary subject
matter, without a special no-opinion bar. -/
def committeeOutcome (ballot : Ballot) : Comitology.Outcome :=
  Comitology.examinationOutcome {} ballot

/-- Art. 8(5) and Art. 17(3). After immediate designation the Commission must
submit the act to the committee within the Art. 8(3) period of 182/2011. -/
def submissionInTime (holidays : List Date) (adoption submitted : Date) : Bool :=
  decide (adoption ≤ submitted ∧
    submitted.toDays ≤ Comitology.art8SubmissionDeadline holidays adoption)

/-- Art. 8(5) and Art. 17(3). The immediate act is limited to six months.
A negative examination opinion requires repeal under Art. 8(4) of 182/2011.
This tests whether the act may be maintained after the vote. -/
def mayMaintainImmediateAct (adoption today : Date) (op : Comitology.Opinion) : Bool :=
  decide (adoption ≤ today ∧ today.toDays ≤ Comitology.art8ValidityEnd adoption) &&
    Comitology.art8RemainsInForce true op

/-- Art. 18(2). Last day of each five-year delegation period if reached.
Count 18 April 2019 as the first day (EUR-Lex gives 17 April 2024 as the
initial end). The first period is numbered zero. -/
def delegationEnd (n : Nat) : Date := ⟨2024 + 5 * n, 4, 17⟩

/-- Art. 18(2). Report nine months before the end of the first period.
Use calendar subtraction from the inclusive last day, without postponement
for a backwards calculation. -/
def delegationReportDue : Date := ⟨(delegationEnd 0).year - 1, 7, 17⟩

/-- Art. 18(2). Either institution can prevent tacit extension up to and
including three calendar months before the end. Inputs are oppositions within
this period of delegation. A separate revocation can end it earlier. -/
def tacitExtension (n : Nat) (parliament council : Option Date) : Bool :=
  let limit := Date.mk (delegationEnd n).year 1 17
  ![parliament, council].any (fun opposition => opposition.any (fun d => decide (d ≤ limit)))

/-- Art. 18(3). Revocation by Parliament or Council operates from the day
after publication or a specified later day. It leaves acts in force intact. -/
def revocationEffective (publication : Date) (specified : Option Date) : Date :=
  let tomorrow := publication.addDays 1
  match specified with
  | some d => if tomorrow < d then d else tomorrow
  | none => tomorrow

/-- Art. 18(6). Simultaneous notification is assumed. Either institution
may add two months to the initial two, once in total. Apply the common period
rules to the full interval from notification. -/
def objectionEnd (holidays : List Date) (notice : Date)
    (parliamentExtends councilExtends : Bool) : Nat :=
  periodEnd holidays notice (.months (if parliamentExtends || councilExtends then 4 else 2))

/-- Art. 18(6). Test the scrutiny condition at the start of a day. Replies
are those already received, objections are timely, and early clearance
requires both institutions. Expiry is at the end of the computed last day. -/
def scrutinyCleared (holidays : List Date) (notice today : Date)
    (parliamentExtends councilExtends parliamentObjects councilObjects
     parliamentWaives councilWaives : Bool) : Bool :=
  decide (notice ≤ today) && !(parliamentObjects || councilObjects) &&
    ((parliamentWaives && councilWaives) ||
     decide (objectionEnd holidays notice parliamentExtends councilExtends < today.toDays))

/-- Art. 18(6). Joint requests for an extension cannot produce six months. -/
theorem one_extension (holidays : List Date) (notice : Date) :
    objectionEnd holidays notice true true = objectionEnd holidays notice true false ∧
    objectionEnd holidays notice true true = objectionEnd holidays notice false true := by
  exact ⟨rfl, rfl⟩

end EuLaw.Digital.EuDomain
