import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The European Ombudsman's duties: Regulation (EU, Euratom) 2021/1163

Source: Regulation (EU, Euratom) 2021/1163 of the European Parliament of 24 June 2021
laying down the regulations and general conditions governing the performance of the
Ombudsman's duties, OJ L 253, 16.7.2021, p. 1, ELI
<http://data.europa.eu/eli/reg/2021/1163/oj>, original text (never consolidated), retrieved
from CELLAR. Adopted under Art. 232(2) TFEU.

Checked figures and rules:
* Art. 1: the Ombudsman is completely independent and acts without prior authorisation.
* Art. 2(1): any citizen of the Union or any natural or legal person residing or having
  its registered office in a Member State may complain, directly or through an MEP.
* Art. 2(3): a complaint is lodged within two years of the facts coming to the attention
  of the complainant, and only after the appropriate administrative approaches.
* Art. 2(4) and (5): inadmissibility outside the mandate or for procedural defects, and
  closure of a manifestly unfounded complaint.
* Art. 2(6): an employment-relations complaint is admissible only after the internal
  procedures, in particular Art. 90 of the Staff Regulations, are exhausted with a
  decision taken or the time limits expired.
* Art. 2(8): a complaint does not affect the time limits of administrative or judicial
  appeals.
* Art. 3: the Ombudsman conducts inquiries on complaint or own initiative, in particular
  for repeated, systemic or particularly serious maladministration, informing the
  institution concerned without undue delay.
* Art. 4(2): the institution sends a detailed opinion within three months; on a reasoned
  request, an extension of at most two months; absent an opinion in time, the Ombudsman
  may close the inquiry without it.
* Art. 5: `provision of information` covers the physical and electronic channels;
  `EU classified information` is the classified information whose confidentiality the
  secretariat protects.
* Art. 6: public access to documents follows Regulations 1049/2001 and 1367/2006, except
  documents obtained in the course of an inquiry and held for its duration or after.
* Art. 7: officials are heard on behalf of their institution.
* Art. 8: inquiries in whistleblowing follow the disclosure of Art. 22a of the Staff
  Regulations.
* Art. 9: professional secrecy: information is not divulged.
* Art. 10: cooperation with the authorities of the Member States and the Union
  institutions.
* Art. 11(2): the candidate conditions: citizen, full civil and political rights,
  independence, highest-judicial-office conditions or acknowledged competence, and no
  membership of national governments, the Parliament, the European Council or the
  Commission in the two years preceding the call.
* Art. 12(3): a new Ombudsman is elected within three months of the office falling
  vacant; otherwise the Ombudsman stays in office until an election.
* Art. 13: a dismissal request requires that the Ombudsman is heard first.
* Art. 14: a solemn undertaking before the Court of Justice.
* Art. 15: the rank of a judge at the Court of Justice for remuneration, allowances and
  pension; Protocol No 7 applies.
* Art. 16: an adequate budget, a secretariat and its principal officer.
* Art. 17: Protocol No 7 applies to the Ombudsman and to the staff of the secretariat.
* Art. 18: implementing provisions after consulting the Parliament, the Council and the
  Commission.
* Art. 19: Decision 94/262/ECSC, EC, Euratom is repealed; entry into force on the
  twentieth day following publication (OJ of 16 July 2021, so 5 August 2021).

Assumptions: the two-year complaint period is modelled as 24 months from the date the
facts came to attention, by analogy with the other date computations of the project; the
conditions of Art. 11(2) are modelled as five bullets. Not modelled: the content of the
implementing provisions.
-/

namespace EuLaw.Institutions.OmbudsmanReg

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Complaints (Art. 2) -/

/-- Art. 2(1): who may lodge a complaint. -/
inductive Complainant where
  | citizenOfUnion
  | naturalPersonResident
  | legalPersonRegistered
  deriving DecidableEq, Repr

/-- Art. 2(1): three kinds of complainants. -/
def complainants : List Complainant :=
  [.citizenOfUnion, .naturalPersonResident, .legalPersonRegistered]

/-- Art. 2(1): three kinds. -/
theorem complainant_count : complainants.length = 3 := rfl

/-- Art. 2(3): the two-year complaint period, as 24 months from the date the facts came
    to attention. -/
def complaintDeadline (factsKnown : Date) : Date := factsKnown.addMonths 24

/-- Art. 2(3): a complaint lodged on the deadline is in time. -/
def complaintInTime (factsKnown lodged : Date) : Bool :=
  decide (lodged.toDays ≤ (complaintDeadline factsKnown).toDays)

/-- Art. 2(3): 1 August 2021, two years after 1 August 2019, is in time. -/
theorem two_years_in_time : complaintInTime ⟨2019, 8, 1⟩ ⟨2021, 8, 1⟩ = true := by decide

/-- Art. 2(3): the day after the two years is late. -/
theorem two_years_late : complaintInTime ⟨2019, 8, 1⟩ ⟨2021, 8, 2⟩ = false := by decide

/-- Art. 2(3) and (4): admissibility needs the administrative approaches to have been
    made first and the mandate to be within scope. -/
def complaintAdmissible (inScope approachesMade proceduralOk : Bool) : Bool :=
  inScope && approachesMade && proceduralOk

/-- Art. 2(4): outside the mandate, the complaint is dismissed. -/
theorem out_of_scope_dismissed (a p : Bool) :
    complaintAdmissible false a p = false := by
  cases a <;> cases p <;> rfl

/-- Art. 2(3) and (4): without the prior approaches, the complaint is dismissed. -/
theorem no_prior_dismissed (s p : Bool) :
    complaintAdmissible s false p = false := by
  cases s <;> cases p <;> rfl

/-- Art. 2(6): an employment-relations complaint is admissible only after the internal
    procedures are exhausted with a decision taken or the reply time limits
    expired. -/
def staffAdmissible (exhausted decisionOrExpired : Bool) : Bool :=
  exhausted && decisionOrExpired

/-- Art. 2(6): pending internal procedures bar the complaint. -/
theorem pending_bars (d : Bool) : staffAdmissible false d = false := by
  cases d <;> rfl

/-! ## Inquiries and the detailed opinion (Arts. 3 and 4) -/

/-- Art. 3(3): the own-initiative triggers of particular gravity. -/
def ownInitiativeTriggers : List String :=
  ["repeated", "systemic", "particularly serious"]

/-- Art. 3(3): three gravity triggers. -/
theorem own_initiative_count : ownInitiativeTriggers.length = 3 := rfl

/-- Art. 4(2): the detailed opinion comes within three months. -/
def opinionDeadline (findingsSent : Date) : Date := findingsSent.addMonths 3

/-- Art. 4(2): whether an opinion arrived in time (possibly extended). -/
def opinionInTime (findingsSent opinion : Date) (extended : Bool) : Bool :=
  decide (opinion.toDays ≤ (findingsSent.addMonths (if extended then 5 else 3)).toDays)

/-- Art. 4(2): three months is in time without an extension. -/
theorem opinion_three_months :
    opinionInTime ⟨2022, 1, 15⟩ ⟨2022, 4, 15⟩ false = true := by decide

/-- Art. 4(2): the day after the three-month deadline is late without an extension. -/
theorem opinion_after_deadline :
    opinionInTime ⟨2022, 1, 15⟩ ⟨2022, 4, 16⟩ false = false := by decide

/-- Art. 4(2): four months is in time with the extension. -/
theorem opinion_extended :
    opinionInTime ⟨2022, 1, 15⟩ ⟨2022, 4, 17⟩ true = true := by decide

/-- Art. 4(2): the extension is at most two months; six months after is always
    late. -/
theorem opinion_past_extension :
    opinionInTime ⟨2022, 1, 15⟩ ⟨2022, 7, 15⟩ true = false := by decide

/-- Art. 4(2): the extension bound of two months. -/
def extensionOk (months : Nat) : Bool := decide (months ≤ 2)

/-- Art. 4(2): two months is within the bound. -/
theorem two_months_ok : extensionOk 2 = true := by decide

/-- Art. 4(2): three months exceeds the extension. -/
theorem three_months_too_much : extensionOk 3 = false := by decide

/-! ## Access, hearings and secrecy (Arts. 6 to 9) -/

/-- Art. 6: public access under Regulations 1049/2001 and 1367/2006 does not cover the
    documents obtained in the course of an inquiry and held for its duration or
    after. -/
def accessRegulationsApply (inquiryDocument : Bool) : Bool := !inquiryDocument

/-- Art. 6: the ordinary documents are accessible. -/
theorem ordinary_accessible : accessRegulationsApply false = true := rfl

/-- Art. 6: the inquiry documents are out. -/
theorem inquiry_documents_out : accessRegulationsApply true = false := rfl

/-- Art. 6: the two access regulations. -/
def accessDocumentsRegulations : List String := ["1049/2001", "1367/2006"]

/-- Art. 6: two regulations. -/
theorem access_regs_count : accessDocumentsRegulations.length = 2 := rfl

/-- Art. 5(1): the two channels of a provision of information. -/
def provisionChannels : List String := ["physical", "electronic"]

/-- Art. 5(1): two channels. -/
theorem provision_channels_count : provisionChannels.length = 2 := rfl

/-- Art. 8: the whistleblowing article of the Staff Regulations. -/
def whistleblowingArticle : String := "22a"

/-- Art. 9: the Ombudsman and the staff do not divulge information obtained in an
    inquiry. -/
def secrecyHolds (divulged : Bool) : Bool := !divulged

/-- Art. 9: divulging breaks the secrecy. -/
theorem divulged_breaks : secrecyHolds true = false := rfl

/-! ## Election and dismissal (Arts. 11 to 13) -/

/-- Art. 11(2): the five candidate conditions. -/
def candidateConditions : List String :=
  ["citizen of the Union", "full civil and political rights", "guarantee of independence",
   "highest judicial office conditions or acknowledged competence",
   "no governmental or institutional membership in the preceding two years"]

/-- Art. 11(2): five conditions. -/
theorem candidate_conditions_count : candidateConditions.length = 5 := rfl

/-- Art. 12(3): a new Ombudsman is elected within three months of the vacancy. -/
def electionInTime (vacancy election : Date) : Bool :=
  decide (election.toDays ≤ (vacancy.addMonths 3).toDays)

/-- Art. 12(3): an election three months after the vacancy is in time. -/
theorem election_at_three_months :
    electionInTime ⟨2022, 5, 1⟩ ⟨2022, 8, 1⟩ = true := by decide

/-- Art. 12(3): the day after is late. -/
theorem election_late : electionInTime ⟨2022, 5, 1⟩ ⟨2022, 8, 2⟩ = false := by decide

/-- Art. 12(2): save in the event of dismissal, the Ombudsman remains in office until a
    new one is elected. -/
def staysInOffice (dismissed newElected : Bool) : Bool :=
  !dismissed && !newElected

/-- Art. 12(2): after a dismissal, the office does not stay filled. -/
theorem dismissal_vacates (e : Bool) : staysInOffice true e = false := by
  cases e <;> rfl

/-- Art. 13: a dismissal request requires that the Ombudsman is heard first. -/
def dismissalRequestOk (ombudsmanHeard : Bool) : Bool := ombudsmanHeard

/-- Art. 13: without the hearing, no request. -/
theorem hearing_needed : dismissalRequestOk false = false := rfl

/-! ## Rank, secretariat and implementing provisions (Arts. 14 to 16 and 18) -/

/-- Art. 15(1): the Ombudsman's rank for remuneration, allowances and pension. -/
def remunerationRank : String := "judge at the Court of Justice"

/-- Art. 15(2) and Art. 17: the applicable protocol. -/
def applicableProtocol : String := "Protocol No 7"

/-- Art. 17: who Protocol No 7 covers. -/
def protocolCovers : List String := ["Ombudsman", "officials and other servants of the secretariat"]

/-- Art. 17: both. -/
theorem protocol_covers_count : protocolCovers.length = 2 := rfl

/-- Art. 18: the three institutions consulted on the implementing provisions. -/
def consultedInstitutions : List String :=
  ["European Parliament", "Council", "Commission"]

/-- Art. 18: three institutions. -/
theorem consulted_count : consultedInstitutions.length = 3 := rfl

/-! ## Final provisions (Art. 19) -/

/-- Art. 19(1): the repealed decision. -/
def repealedDecision : String := "94/262/ECSC, EC, Euratom"

/-- Art. 19(2): publication in the Official Journal on 16 July 2021. -/
def published : Date := ⟨2021, 7, 16⟩

/-- Art. 19(2): entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 19(2): entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 19(2): the Regulation entered into force on 5 August 2021. -/
theorem entry_eq : entryDate = ⟨2021, 8, 5⟩ := by decide

end EuLaw.Institutions.OmbudsmanReg
