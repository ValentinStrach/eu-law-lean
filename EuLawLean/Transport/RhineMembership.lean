import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Calendar

/-!
# Council Regulation (EEC) No 2919/85: vessels belonging to Rhine navigation

OJ L 280, 22.10.1985, p. 4, <https://eur-lex.europa.eu/eli/reg/1985/2919/oj/eng>.
Original text, CELEX 31985R2919. No subsequent consolidation, amendment or corrigendum
identified on CELLAR on 12 December 2026. The four Council articles incorporate a second
instrument with nine separately numbered articles.

Additional Protocol 2, Protocol of Signature para. 3, first sentence, accords equal status to
Community States. Its separate route for reciprocal third-country treatment is outside this
certificate. <https://ccr-zkr.org/files/conventions/ProtAdd2_en.pdf>.
EEA Agreement, Annex XIII, point 43, extends Commission reporting to EFTA States and excludes
Council Art. 3 from the EEA incorporation. Switzerland participates under the Rhine Convention.
<https://www.efta.int/sites/default/files/media/documents/legal-texts/eea/the-eea-agreement/Annexes%20to%20the%20Agreement/annex13a.pdf#page=58>.

A State identifies the country of the designated authority. National procedures for designating
individual offices, proving facts, and protecting commercial secrets remain national inputs.
The CCNR separates the operator's attestation from the document identifying the vessel.
<https://www.ccr-zkr.org/en/vessels-belonging-rhine-navigation>.
-/

namespace EuLaw.Transport.RhineMembership

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-- Names remain stable when legal participation changes. Use `other` for other countries. -/
inductive State where
  | member (state : MemberState)
  | switzerland | iceland | liechtenstein | norway | other (name : String)
  deriving DecidableEq, Repr

inductive Status where
  | unionAndConvention | otherUnion | conventionOnly | eeaEfta | outside
  deriving DecidableEq, Repr

abbrev Participation := State → Status

/-- Annex Art. 1. Snapshot at 12 December 2026. Historical cases must supply the participation
    applicable at the time, including the date of extension under the EEA Agreement. -/
def participation2026 : Participation
  | .member .belgium | .member .france | .member .germany | .member .netherlands =>
    .unionAndConvention
  | .member _ => .otherUnion
  | .switzerland => .conventionOnly
  | .iceland | .liechtenstein | .norway => .eeaEfta
  | .other _ => .outside

def participates (p : Participation) (s : State) : Bool := p s != .outside

/-- Annex Art. 9(1), in force with Additional Protocol 2. See the CCNR consolidated Convention:
    <https://www.ccr-zkr.org/sites/default/files/2025-02/convrev_en.pdf>. -/
def treatyStart : Date := ⟨1985, 2, 1⟩

/-- Council Arts. 1 and 4: publication, binding force and direct application in Member States. -/
def unionStart : Date := ⟨1985, 10, 22⟩

/-- Council Art. 4 and Annex Art. 9(2): two transitional years for carriage and presentation. -/
def carriageStart : Date := ⟨1987, 2, 1⟩

/-- The Council Regulation itself binds directly from publication in a Member State. Treaty
    parties could already apply the annex under the Convention before publication. -/
def unionApplies (p : Participation) (s : State) (d : Date) : Bool :=
  d.Valid && decide (unionStart ≤ d) && (p s == .unionAndConvention || p s == .otherUnion)

/-- Commencement under the applicable instrument. In historical cases the participation input
    must exclude a State before its accession or the effective date of its equal status. -/
def schemeApplies (p : Participation) (s : State) (d : Date) : Bool :=
  d.Valid && participates p s && decide ((if p s == .conventionOnly ||
    p s == .unionAndConvention then treatyStart else unionStart) ≤ d)

/-- Annex Art. 3. Nationality and domicile/usual residence (registered office for a legal
    person) may connect to different participating States. -/
structure Links where
  nationalities : List State
  homes : List State
  deriving Repr

def Links.qualified (x : Links) (p : Participation) : Bool :=
  x.nationalities.any (participates p) && x.homes.any (participates p)

/-- Annex Art. 3(4). The competent State's exceptional decision for this undertaking follows
    actual CCNR consultation, preserves the Protocol's objective and complies with any applicable
    CCNR general conditions. The grant may concern either or both specified majorities. -/
structure ExceptionGrant where
  grantingState : State
  previousConsultation : Bool
  objectivePreserved : Bool
  generalConditionsMet : Bool
  managementMajority : Bool
  financialMajority : Bool
  deriving Repr

def ExceptionGrant.permits (g : ExceptionGrant) (p : Participation)
    (which : ExceptionGrant → Bool) : Bool :=
  participates p g.grantingState && g.previousConsultation && g.objectivePreserved &&
    g.generalConditionsMet && which g

/-- Complete allocation to ultimate holders, in common integer units within each column.
    Include indirect holdings, consolidate each person, and avoid counting an intermediary and
    its beneficiary twice. The voting-share column is distinct from the number of votes. -/
structure Holding where
  person : Links
  beneficial : Nat
  votingShares : Nat
  votes : Nat
  deriving Repr

/-- Annex Art. 3(2) is a prohibition on an adverse majority. Exactly half does not itself
    constitute such a majority. The authority supplies the attribution of interests. -/
def adverseMajority (p : Participation) (holders : List Holding) (weight : Holding → Nat) : Bool :=
  let adverse := holders.filter (fun h => !(h.person.qualified p))
  2 * (adverse.map weight).sum > (holders.map weight).sum

structure Firm where
  /-- Country in which formed and under whose law constituted. -/
  formed : State
  seat : State
  principalBusiness : State
  operatingBase : State
  /-- Complete roster, one entry per person managing or directing the undertaking. -/
  directors : List Links
  holdings : List Holding
  grant : Option ExceptionGrant := none
  deriving Repr

def Firm.nexus (f : Firm) (p : Participation) : Bool :=
  participates p f.formed && f.seat == f.formed && f.principalBusiness == f.formed &&
    f.operatingBase == f.formed

/-- Annex Art. 3(1)(c)(cc),(2),(4). The nationality requirement concerns a majority. The
    residence/seat clause refers to the managers themselves (compare the French relative
    clauses in the OJ), so a nationality waiver does not waive their residence requirement. The three separate financial majority tests are applied to the same undertaking.
    An exception concerns that undertaking and the majority requirement actually waived. -/
def Firm.qualifies (f : Firm) (p : Participation) : Bool :=
  let nationals := f.directors.filter (fun d => d.nationalities.any (participates p))
  let majority := 2 * nationals.length > f.directors.length
  let adverse := [Holding.beneficial, Holding.votingShares, Holding.votes].any
    (adverseMajority p f.holdings)
  f.nexus p && !f.directors.isEmpty && f.directors.all (fun d => d.homes.any (participates p)) &&
    (decide majority || f.grant.any (fun g => g.permits p ExceptionGrant.managementMajority)) &&
    (!adverse || f.grant.any (fun g => g.permits p ExceptionGrant.financialMajority))

/-- Annex Art. 4(2) reaches every director and every direct or indirect beneficial owner
    of the private firm in the managing ownership block, including small minority holdings. -/
def Firm.allPersonalLinks (f : Firm) (p : Participation) : Bool :=
  f.directors.all (fun d => d.qualified p) &&
    f.holdings.all (fun h => h.beneficial == 0 || h.person.qualified p)

inductive Entity where
  | person (links : Links)
  | publicBody (lawOf seat : State)
  | company (firm : Firm)
  deriving Repr

def Entity.qualifies (p : Participation) : Entity → Bool
  | .person x => x.qualified p
  | .publicBody law seat => participates p law && law == seat
  | .company f => f.qualifies p

def Entity.homes : Entity → List State
  | .person x => x.homes
  | .publicBody _ seat => [seat]
  | .company f => [f.seat]

structure Subject where
  entity : Entity
  /-- Complete look-through list under Annex Art. 3(3), empty if acting on own account. -/
  beneficiaries : List Entity := []
  deriving Repr

def Subject.qualifies (s : Subject) (p : Participation) : Bool :=
  s.entity.qualifies p && s.beneficiaries.all (Entity.qualifies p)

structure CoOwner where
  id : String
  subject : Subject
  share : Nat
  /-- Member of the block actually managing the joint ownership. -/
  managing : Bool
  deriving Repr

def CoOwner.qualifies (h : CoOwner) (p : Participation) : Bool :=
  h.subject.qualifies p && match h.subject.entity with
    | .company f => f.allPersonalLinks p
    | _ => true

inductive Ownership where
  | sole (id : String) (subject : Subject)
  | joint (owners : List CoOwner)
  deriving Repr

def Ownership.contains (id : String) : Ownership → Bool
  | .sole owner _ => owner == id
  | .joint owners => owners.any (fun h => h.id == id)

/-- Annex Arts. 3 and 4. Shares use the same integer unit for all co-owners. The roster is
    complete. Passive holdings count in the denominator. The managing block is a finding about
    actual management; merely holding enough shares cannot confer the qualification. -/
def Ownership.qualifies (p : Participation) : Ownership → Bool
  | .sole _ s => s.qualifies p
  | .joint owners =>
    let managing := owners.filter CoOwner.managing
    decide (2 ≤ owners.length) && decide (owners.map CoOwner.id).Nodup &&
      owners.all (fun h => h.share > 0) &&
      decide (2 * (managing.map CoOwner.share).sum > (owners.map CoOwner.share).sum) &&
      managing.all (fun h => h.qualifies p)

/-- Annex Art. 2(2). The first co-owner to apply matters only in the fallback and need not be
    a manager. If no co-owner has applied, there is no such connecting factor. -/
def Ownership.fallbackHomes (firstApplyingOwner : Option String) : Ownership → List State
  | .sole _ s => s.entity.homes
  | .joint owners => ((owners.find? (fun o => some o.id == firstApplyingOwner)).map
      (fun o => o.subject.entity.homes)).getD []

structure Vessel where
  /-- Registered in a public register; no such entry is represented by none. -/
  registration : Option State
  ownership : Ownership
  firstApplyingCoOwner : Option String := none
  /-- None when operated by the owner(s); otherwise the separately identified operator. -/
  distinctOperator : Option (String × Subject) := none
  deriving Repr

/-- Annex Art. 2(1),(2). The same allocation governs issue and withdrawal. The fallback
    expressly includes cancellation. A public entry outside the participating States does
    not block the fallback. Each decision assumes a designated authority of the given State. -/
def Vessel.authority (v : Vessel) (p : Participation) (s : State) : Bool :=
  participates p s && match v.registration.filter (participates p) with
    | some registered => s == registered
    | none => (v.ownership.fallbackHomes v.firstApplyingCoOwner).contains s

/-- Annex Art. 5(1): an operator distinct from the owner must independently satisfy Art. 3. -/
def Vessel.qualifies (v : Vessel) (p : Participation) : Bool :=
  v.ownership.qualifies p && v.distinctOperator.all (fun op => op.2.qualifies p)

/-- Annex Art. 5(2): authority for the separate operator evidence, for issue or withdrawal.
    The CCNR recommends a separate operator certificate for cross-border cases. This does
    not transfer the power to issue the vessel's own certificate under Art. 2. -/
def Vessel.operatorAuthority (v : Vessel) (p : Participation) (s : State) : Bool :=
  participates p s && v.distinctOperator.any (fun op => op.2.entity.homes.contains s)

/-- Annex Art. 6(1): any owner, co-owner or operator may apply. The necessary information
    includes whatever proof is required under the applicable national procedure (Art. 8(1)). -/
def Vessel.eligibleForIssue (v : Vessel) (p : Participation) (authority : State) (onDay : Date)
    (applicant : String) (allInformationTrueAndNecessary : Bool) : Bool :=
  schemeApplies p authority onDay && v.authority p authority &&
    (v.ownership.contains applicant || v.distinctOperator.any (fun op => op.1 == applicant)) &&
    allInformationTrueAndNecessary && v.qualifies p

/-- Annex Art. 6(2): per person and change, assess immediate written notice to the issuing
    authority. Immediacy is a finding on the facts; the act supplies no number of days. -/
def changeNotice (changeToOwnIssuanceCircumstances immediately inWriting
    toIssuingAuthority : Bool) : Bool :=
  !changeToOwnIssuanceCircumstances || (immediately && inWriting && toIssuingAuthority)

inductive Verification where
  | outsideCompetence | mayVerify | mustWithdraw
  deriving DecidableEq, Repr

/-- Annex Art. 6(3). A competent authority may check at any time. An established loss of a
    substantive Art. 3, 4 or 5 condition requires withdrawal of an existing document. -/
def Vessel.verification (v : Vessel) (p : Participation) (authority : State) : Verification :=
  if !v.authority p authority then .outsideCompetence
  else if v.qualifies p then .mayVerify else .mustWithdraw

inductive Form where
  | specialDocument | membershipEndorsementOnExistingVesselDocument | other
  deriving DecidableEq, Repr

/-- Annex Art. 7(1). Each field records correct identification of the actual vessel and
    parties, not simply the presence of some text. The registration particular may record the
    absence of registration in an Art. 2(2) case. Identity includes the person's appropriate
    name or business name and domicile/usual residence/registered office. -/
structure Particulars where
  vesselName : Bool
  vesselNumber : Bool
  registrationParticular : Bool
  vesselType : Bool
  vesselCategory : Bool
  ownersIdentified : Bool
  operatorIdentified : Bool
  deriving Repr

def documentConforms (v : Vessel) (form : Form) (x : Particulars) : Bool :=
  form != .other && x.vesselName && x.vesselNumber && x.registrationParticular &&
    x.vesselType && x.vesselCategory && x.ownersIdentified &&
    (v.distinctOperator.isNone || x.operatorIdentified)

/-- Council Art. 4 and Annex Arts. 7(2), 9(2). For a vessel exercising Rhine membership,
    carriage is mandatory even without a demand; production is a separate duty on demand. -/
def carriageCompliant (day : Date) (onBoard inspectionDemand produced : Bool) : Bool :=
  day.Valid && (decide (day < carriageStart) || (onBoard && (!inspectionDemand || produced)))

/-- Council Art. 2(1) and Annex Arts. 2(4), 8(1): both kinds of circulation via the CCNR.
    EEA Annex XIII point 43(a) also requires Commission information for EFTA communications.
    In Art. 2(1) the EU copy must be simultaneous. -/
inductive Communication where
  | designatedAuthorities | nationalImplementingMeasures | consultationDossier
  deriving DecidableEq, Repr

/-- For the dossier, the CCNR receives the consultation request itself. For the other two
    communications, it circulates the information to the other participating States. -/
def communicationCompliant (status : Status) (what : Communication)
    (sentViaCCNR commissionCopy simultaneous : Bool) : Bool :=
  status != .outside && sentViaCCNR && match status with
    | .conventionOnly => true
    | .unionAndConvention | .otherUnion | .eeaEfta =>
      commissionCopy && (what == .consultationDossier || simultaneous)
    | .outside => false

/-- Annex Art. 8(1): implementing provisions, particularly procedure and burden of proof,
    together with their circulation. The precise content is for each State. -/
def implementingMeasures (status : Status) (necessaryProvisions procedure proof
    sentViaCCNR commissionCopy simultaneous : Bool) : Bool :=
  necessaryProvisions && procedure && proof &&
    communicationCompliant status .nationalImplementingMeasures sentViaCCNR commissionCopy simultaneous

/-- Annex Art. 8(2): cooperate under national legislation and communicate necessary
    information subject to commercial confidentiality. Assessed per item of information. -/
def cooperation (withinNationalLaw cooperating disclosureNecessary
    disclosurePermittedByConfidentiality communicated : Bool) : Bool :=
  withinNationalLaw && cooperating &&
    (!(disclosureNecessary && disclosurePermittedByConfidentiality) || communicated) &&
    (!communicated || disclosurePermittedByConfidentiality)

/-- Council Art. 3: distinct Council decisions, each on Commission proposal by qualified
    majority. Voting outcomes are supplied for the applicable date. Point 43(b) of EEA
    Annex XIII excludes this article in the EEA incorporation. -/
structure CouncilDecision where
  commissionProposal : Bool
  councilQualifiedMajority : Bool
  deriving Repr

def CouncilDecision.adopted (d : CouncilDecision) : Bool :=
  d.commissionProposal && d.councilQualifiedMajority

/-- Only EU States also party to the Convention adopt the EU joint position in the CCNR. -/
def representsUnion (status : Status) : Bool := status == .unionAndConvention

def generalConditionsProcedure (ccnrEnvisages : Bool) (position : CouncilDecision)
    (partyStatesAdoptPositionInCCNR conditionsEstablished : Bool)
    (unionIntroduction : CouncilDecision) : Bool :=
  (!ccnrEnvisages || (position.adopted && partyStatesAdoptPositionInCCNR)) &&
    (!conditionsEstablished || (ccnrEnvisages && unionIntroduction.adopted))

/-- Annex Art. 9(3): both amendments and supplements require the original enactment procedure. -/
def revisionPermitted (originalEnactmentProcedureFollowed : Bool) : Bool :=
  originalEnactmentProcedureFollowed

/-- A majority exception cannot cure an operating base in a different State, even where
    both States participate (Annex Art. 3(1)(c)(bb),(4)). -/
theorem wrong_base_prevents_qualification (f : Firm) (p : Participation)
    (h : f.operatingBase ≠ f.formed) : f.qualifies p = false := by
  simp [Firm.qualifies, Firm.nexus, beq_eq_false_iff_ne.mpr h]

/-- Public registration in a participating State excludes every other vessel authority,
    regardless of the owner or operator's residence (Annex Arts. 2 and 5). -/
theorem registered_authority_exclusive (v : Vessel) (p : Participation) (r s : State)
    (reg : v.registration = some r) (member : participates p r = true) (different : s ≠ r) :
    v.authority p s = false := by
  simp [Vessel.authority, reg, Option.filter, member, beq_eq_false_iff_ne.mpr different]

/-- Failure of either side's substantive qualification bars a new issue and obliges the
    competent authority to withdraw an existing document (Annex Arts. 3 to 6). -/
theorem loss_blocks_issue_and_requires_withdrawal (v : Vessel) (p : Participation)
    (s : State) (d : Date) (applicant : String) (evidence : Bool)
    (competent : v.authority p s = true) (loss : v.qualifies p = false) :
    v.eligibleForIssue p s d applicant evidence = false ∧ v.verification p s = .mustWithdraw := by
  simp [Vessel.eligibleForIssue, Vessel.verification, competent, loss]

end EuLaw.Transport.RhineMembership
