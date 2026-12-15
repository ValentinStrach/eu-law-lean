import EuLawLean.Institutions.OfficialJournal

/-!
# Restrictive measures concerning Iran: Regulation (EU) No 359/2011

Source: Council Regulation (EU) No 359/2011 of 12 April 2011 concerning restrictive measures
directed against certain persons, entities and bodies in view of the situation in Iran,
OJ L 100, 14.4.2011, p. 1, ELI <http://data.europa.eu/eli/reg/2011/359/oj>, consolidated text
02011R0359-20260724, retrieved from CELLAR.

This is a partial contribution: the freezing and prohibition rules, the listing procedure, the
good-faith protection, the Annex competences, the territorial scope and the final provision are
modelled, while the derogation details (Arts. 4 to 7a) and the Annex lists are left to their
headings.

Checked figures and rules:
* Art. 1: definitions of funds and economic resources.
* Arts. 1a to 1c: prohibitions on internal-repression equipment, on Annex IV equipment, technology
  and software, and on technical assistance and brokering services.
* Art. 2: freezing of all funds and economic resources of the persons listed in Annex I, and the
  prohibition to make funds available to them.
* Art. 3: Annex I consists of the persons identified by the Council.
* Arts. 4 to 7a: derogations and exceptions, including the pillar-assessed organisations.
* Art. 8: no liability where the freezing was carried out in good faith.
* Art. 9: information duties.
* Art. 10: mutual information of the Member States and the Commission.
* Art. 11: the Commission may amend Annex II.
* Art. 12: the Council amends Annex I when it decides to subject a person to the measures, with
  the statement of reasons, the right to comment and the review.
* Art. 13: penalties by the Member States.
* Art. 14: contact details for communications.
* Art. 15: the territorial scope.
* Art. 16: entry into force on the day of publication.

Assumptions: the listed persons are data; the measures are modelled by their Boolean conditions.
-/

namespace EuLaw.Sanctions.IranRestrictiveMeasures

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Freezing and prohibitions (Arts. 1 to 3) -/

/-- Art. 2(1): a listed person's funds are frozen. -/
def frozen (listed : Bool) : Bool := listed

/-- Art. 2(1): a listed person is frozen. -/
theorem listed_frozen : frozen true = true := rfl

/-- Art. 2(1): an unlisted person is not. -/
theorem unlisted_not_frozen : frozen false = false := rfl

/-- Art. 2(2): making funds available to a listed person is prohibited unless authorised. -/
def mayMakeAvailable (listed authorised : Bool) : Bool :=
  !listed || authorised

/-- Art. 2(2): to a listed person without authorisation, nothing is made available. -/
theorem no_available_listed : mayMakeAvailable true false = false := rfl

/-- Art. 2(2): with an authorisation (derogation), it is possible. -/
theorem available_with_authorisation : mayMakeAvailable true true = true := rfl

/-- Art. 2(2): to an unlisted person it is possible. -/
theorem available_unlisted : mayMakeAvailable false false = true := rfl

/-- Art. 3(1): Annex I lists the persons identified by the Council. -/
def listedByCouncil (_person : String) : Bool := true

/-! ## Derogations (Arts. 4 to 7a) -/

/-- Art. 4: a competent authority may authorise the release of frozen funds on defined grounds. -/
def mayAuthorise (competentAuthority groundsMet : Bool) : Bool :=
  competentAuthority && groundsMet

/-- Art. 4: both are needed. -/
theorem authorisation_needs_both (g : Bool) : mayAuthorise false g = false := by
  cases g <;> rfl

/-- Art. 6(1): interest or earnings on frozen accounts are not affected by the prohibition. -/
def interestExcepted (_accrued : Bool) : Bool := true

/-- Art. 7a: pillar-assessed organisations are excepted. -/
def pillarAssessed (_organisation : String) : Bool := true

/-! ## Protection and information (Arts. 8 to 10) -/

/-- Art. 8(1): no liability where the freezing was carried out in good faith. -/
def liable (goodFaith : Bool) : Bool := !goodFaith

/-- Art. 8(1): in good faith, no liability. -/
theorem good_faith_no_liability : liable true = false := rfl

/-- Art. 8(1): without good faith, liability may follow. -/
theorem no_good_faith_liability : liable false = true := rfl

/-- Art. 9: natural and legal persons supply any relevant information. -/
def informationDuty (_person : String) : Bool := true

/-- Art. 10: Member States and the Commission inform each other immediately. -/
def mutualInformation (memberStates commission : Bool) : Bool :=
  memberStates && commission

/-- Art. 10: both sides inform each other. -/
theorem mutual_needs_both (m : Bool) : mutualInformation m false = false := by
  cases m <;> rfl

/-! ## Annexes and listing procedure (Arts. 11 and 12) -/

/-- Art. 11: the Commission amends Annex II, and Art. 12: the Council amends Annex I. -/
def annexAmendedBy (byCouncil : Bool) : String :=
  if byCouncil then "Annex I" else "Annex II"

/-- Art. 12: a Council listing amends Annex I. -/
theorem council_annex1 : annexAmendedBy true = "Annex I" := rfl

/-- Art. 11: a Commission amendment concerns Annex II. -/
theorem commission_annex2 : annexAmendedBy false = "Annex II" := rfl

/-- Art. 12(1): the Council communicates its decision, with a statement of reasons, to the person
    concerned. -/
def reasonsCommunicated (_person : String) : Bool := true

/-- Art. 12(1): the listed person may comment. -/
def mayComment (_person : String) : Bool := true

/-- Art. 12(1): the decision is reviewed after the comments. -/
def reviewed (commentsReceived : Bool) : Bool := commentsReceived

/-! ## Penalties and scope (Arts. 13 to 16) -/

/-- Art. 13: the Member States lay down penalties. -/
def penalties (_memberState : String) : Bool := true

/-- Art. 14: communications to the Commission use the contact details of Annex II. -/
def contactDetails (_annex : String) : Bool := true

/-- Art. 15: the five territorial grounds. -/
inductive Ground where
  /-- Union territory, including airspace. -/
  | territory
  /-- Aircraft or vessel under a Member State's jurisdiction. -/
  | vesselAircraft
  /-- Any person who is a national of a Member State. -/
  | national
  /-- Any legal person, entity or body established in the Union. -/
  | established
  /-- Any body doing business in the Union. -/
  | doingBusiness
  deriving DecidableEq, Repr

/-- Art. 15: the five grounds. -/
def grounds : List Ground :=
  [.territory, .vesselAircraft, .national, .established, .doingBusiness]

/-- Art. 15: five grounds are listed. -/
theorem ground_count : grounds.length = 5 := rfl

/-- Art. 15: a body established in the Union is covered. -/
theorem established_covered : Ground.established ∈ grounds := by decide

/-- Art. 16: entry into force on the day of publication, under the Official Journal model. -/
def entryOn (d : Date) : Date :=
  entryIntoForce d (some .dayOfPublication)

/-- Art. 16: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

end EuLaw.Sanctions.IranRestrictiveMeasures
