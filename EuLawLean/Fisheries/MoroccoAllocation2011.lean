import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Morocco Protocol: Regulation (EU) No 779/2011

Source: Council Regulation (EU) No 779/2011 of 12 July 2011 concerning the allocation of
the fishing opportunities under the Protocol between the European Union and the Kingdom of
Morocco setting out the fishing opportunities and financial compensation provided for in
the Fisheries Partnership Agreement between the European Community and the Kingdom of
Morocco, OJ L 202, 5.8.2011, p. 31, CELEX 32011R0779, ELI
<https://eur-lex.europa.eu/eli/reg/2011/779/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32011R0779).

Checked figures and rules:
* Art. 1: the licence lines are allocated as follows: small-scale north seiners,
  Spain 20; bottom longliners under 40 GT in the north, Spain 20, Portugal 7; bottom
  longliners of 40 GT to under 150 GT, Portugal 3; small-scale fishing in the south,
  Spain 20; demersal bottom longliners, Spain 7, Portugal 4; trawlers, Spain 10, Italy 1;
  pole-and-line vessels, Spain 23, France 4. Per Member State: Spain 100, Portugal 14,
  France 4, Italy 1, 119 licences in all, with Spain's share proved the majority.
* Art. 1: the industrial pelagic quota is allocated in tonnes: Germany 4850,
  Lithuania 15520, Latvia 8730, Netherlands 19400, Ireland 2500, Poland 2500,
  United Kingdom 2500, Spain 400, Portugal 1333, France 2267, proved to add up to
  exactly 60000 t, with the Netherlands the largest and three Member States at 2500 each.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008, and the deadline of Art. 10(1) is set at
  10 working days, modelled as two full working weeks, from a Monday proved to span
  fourteen calendar days.
* Art. 2: entry into force on 6 August 2011, the day after the 5 August 2011 publication,
  with application from 28 February 2011 (the provisional application of the Protocol,
  recital 6), proved to precede the entry into force by 159 days.

Assumptions:
* Licences and tonnes are kept in separate tables so the units cannot be mixed.
* A Member State can appear in several categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure, the tonnage and gear conditions per category beyond their names.
-/

namespace EuLaw.Fisheries.MoroccoAllocation2011

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the licence table -/

/-- The seven licence categories of Art. 1(1). -/
inductive LicenceCategory where
  | northSeiners
  | northBottomLonglinersUnder40
  | northBottomLonglinersOver40
  | southSmallScale
  | demersalLongliners
  | demersalTrawlers
  | poleAndLine
  deriving DecidableEq, Repr

/-- One licence line. -/
structure LicenceRow where
  category : LicenceCategory
  memberState : String
  licences : Nat
  deriving Repr

/-- Art. 1: the eleven licence lines. -/
def licenceRows : List LicenceRow :=
  [⟨.northSeiners, "Spain", 20⟩,
    ⟨.northBottomLonglinersUnder40, "Spain", 20⟩,
    ⟨.northBottomLonglinersUnder40, "Portugal", 7⟩,
    ⟨.northBottomLonglinersOver40, "Portugal", 3⟩,
    ⟨.southSmallScale, "Spain", 20⟩,
    ⟨.demersalLongliners, "Spain", 7⟩,
    ⟨.demersalLongliners, "Portugal", 4⟩,
    ⟨.demersalTrawlers, "Spain", 10⟩,
    ⟨.demersalTrawlers, "Italy", 1⟩,
    ⟨.poleAndLine, "Spain", 23⟩,
    ⟨.poleAndLine, "France", 4⟩]

/-- Art. 1: eleven licence lines.
    -/
theorem licence_count : licenceRows.length = 11 := rfl

/-- The licences for a category. -/
def licencesFor (cat : LicenceCategory) : Nat :=
  ((licenceRows.filter (fun r => r.category == cat)).map (·.licences)).foldl (· + ·) 0

/-- Art. 1: the north longliner lines under 40 GT total 27 (20 + 7).
    -/
theorem under40_licences : licencesFor .northBottomLonglinersUnder40 = 27 := by decide

/-- Art. 1: the pole-and-line lines total 27 (23 + 4).
    -/
theorem poleAndLine_licences : licencesFor .poleAndLine = 27 := by decide

/-- Art. 1: the demersal trawler lines total 11 (10 + 1).
    -/
theorem trawlers_licences : licencesFor .demersalTrawlers = 11 := by decide

/-- The total licences for one Member State. -/
def stateLicences (ms : String) : Nat :=
  ((licenceRows.filter (fun r => r.memberState == ms)).map (·.licences)).foldl (· + ·) 0

/-- Art. 1: Spain holds 100 licences.
    -/
theorem spain_licences : stateLicences "Spain" = 100 := by decide

/-- Art. 1: Portugal holds 14 licences.
    -/
theorem portugal_licences : stateLicences "Portugal" = 14 := by decide

/-- Art. 1: France holds 4 licences and Italy 1.
    -/
theorem france_italy_licences :
    stateLicences "France" = 4 ∧ stateLicences "Italy" = 1 := by decide

/-- Art. 1: 119 licences in all.
    -/
theorem licence_total :
    stateLicences "Spain" + stateLicences "Portugal" + stateLicences "France" +
      stateLicences "Italy" = 119 := by decide

/-- Art. 1: Spain holds the majority of the licences.
    -/
theorem spain_majority : 119 < 2 * stateLicences "Spain" := by decide

/-! ## Art. 1: the pelagic tonnage -/

/-- One tonnage line of the industrial pelagic quota. -/
structure TonnageRow where
  memberState : String
  tonnes : Nat
  deriving Repr

/-- Art. 1: the ten tonnage lines. -/
def tonnageRows : List TonnageRow :=
  [⟨"Germany", 4850⟩, ⟨"Lithuania", 15520⟩, ⟨"Latvia", 8730⟩, ⟨"Netherlands", 19400⟩,
    ⟨"Ireland", 2500⟩, ⟨"Poland", 2500⟩, ⟨"United Kingdom", 2500⟩, ⟨"Spain", 400⟩,
    ⟨"Portugal", 1333⟩, ⟨"France", 2267⟩]

/-- Art. 1: the pelagic quota, 60 000 tonnes.
    -/
def pelagicQuota : Nat := 60000

/-- Art. 1: the tonnage lines add up to exactly the quota.
    -/
theorem tonnage_exhausts_quota :
    (tonnageRows.map (·.tonnes)).foldl (· + ·) 0 = pelagicQuota := by decide

/-- Art. 1: the Netherlands hold the largest tonnage.
    -/
theorem netherlands_largest : (tonnageRows.map (·.tonnes)).foldl max 0 = 19400 := by decide

/-- Art. 1: Ireland, Poland and the United Kingdom hold 2500 tonnes each.
    -/
theorem three_at_2500 :
    (tonnageRows.filter (fun r => r.tonnes == 2500)).length = 3 := by decide

/-! ## Art. 1(3): the deadline -/

/-- Art. 1(3): the deadline of Art. 10(1) of Regulation 1006/2008, in working days.
    -/
def authorisationDeadlineWorkingDays : Nat := 10

/-- Art. 1(3): 10 working days are two full working weeks.
    -/
theorem deadline_two_weeks : authorisationDeadlineWorkingDays = 2 * 5 := by decide

/-- Art. 1(3): the deadline of ten working days, from a Monday: fourteen calendar days.
    -/
theorem deadline_span :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 = (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-- Art. 1(3): other Member States may apply where the opportunities are not covered.
    -/
def otherMemberStateMayApply (covered : Bool) : Bool := !covered

/-- Art. 1(3): under-applied opportunities open the fallback.
    -/
theorem uncovered_allows : otherMemberStateMayApply false = true := rfl

/-- Art. 1(3): fully covered opportunities do not.
    -/
theorem covered_blocks : otherMemberStateMayApply true = false := rfl

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 202, 5.8.2011, p. 31).
    -/
def published : Date := ⟨2011, 8, 5⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 6 August 2011.
    -/
theorem entered : entryOn published = ⟨2011, 8, 6⟩ := by decide

/-- Art. 2: the date of application, 28 February 2011 (provisional application).
    -/
def appliesFrom : Date := ⟨2011, 2, 28⟩

/-- Art. 2: application precedes entry into force: retroactive application.
    -/
theorem retroactive : appliesFrom < entryOn published := by decide

/-- Art. 2: 159 days between application and entry into force.
    -/
theorem days_between : (entryOn published).toDays - appliesFrom.toDays = 159 := by decide

end EuLaw.Fisheries.MoroccoAllocation2011
