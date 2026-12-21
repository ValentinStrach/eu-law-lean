import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Mauritania Protocol: Regulation (EU) No 1259/2012

Source: Council Regulation (EU) No 1259/2012 of 3 December 2012 on the allocation of the
fishing opportunities under the Protocol setting out the fishing opportunities and
financial contribution provided for in the Fisheries Partnership Agreement between the
European Union and the Islamic Republic of Mauritania for a period of two years, and
amending Regulation (EC) No 1801/2006, OJ L 361, 31.12.2012, p. 87, CELEX 32012R1259,
ELI <https://eur-lex.europa.eu/eli/reg/2012/1259/oj>, as amended by Council Regulation (EU)
No 680/2013, consolidated text 02012R1259-20130220 retrieved from CELLAR on
20 December 2026.

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated in eight categories:
  (a) crustaceans other than spiny lobster and crab (maximum 36 vessels): Spain 4150 t,
  Italy 600 t, Portugal 250 t, total 5000 t;
  (b) black hake trawlers and bottom longliners (maximum 11 vessels): Spain 4000 t;
  (c) other demersal vessels (maximum 9 vessels): Spain 2500 t;
  (d) crab vessels: Spain 200 t;
  (e) tuna seiners (Regulation 680/2013): Spain 17 licences, France 8, total 25;
  (f) pole-and-line tuna vessels and surface longliners (Regulation 680/2013):
  Spain 18 licences, France 1, total 19;
  (g) pelagic freezer trawlers: Germany 15396 t, France 3205 t, Latvia 66087 t,
  Lithuania 70658 t, Netherlands 76727 t, Poland 32008 t, United Kingdom 10457 t,
  Ireland 10462 t, total 285000 t, with the Netherlands the largest;
  (h) non-freezer pelagic vessels: Ireland 15000 t.
  The quarterly licences are held as follows: Germany 8, France 4, Latvia 40,
  Lithuania 44, Netherlands 32, Poland 16, Ireland 4, United Kingdom 4, total 152,
  each holder proved to have at least 4, Lithuania the most.
* Art. 1: at any one time a maximum of 19 vessels may be deployed in Mauritanian waters,
  and a maximum of 16 quarterly licences from category 8 may be added to category 7.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline to confirm non-utilisation is ten working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: Article 2 of Regulation (EC) No 1801/2006 is repealed (recorded, the repealed
  provision is not modelled).
* Art. 3: entry into force on 1 January 2013, the day after the 31 December 2012
  publication, with application from the signature date of the Protocol (not stated in the
  Regulation, so kept as a parameter), proved to make the application retroactive when the
  signature precedes publication.

Assumptions:
* Tonnages are in tonnes and licences in whole licences, kept in separate tables so the
  units cannot be mixed.
* A Member State can appear in several categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure, the repealed Article 2 of Regulation 1801/2006, the transfers
between categories 7 and 8.
-/

namespace EuLaw.Fisheries.MauritaniaAllocation2012

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the eight categories -/

/-- The eight allocation categories of Art. 1(1). -/
inductive Category where
  | crustaceans
  | blackHake
  | demersal
  | crab
  | tunaSeiners
  | poleAndLine
  | pelagicFreezer
  | nonFreezerPelagic
  deriving DecidableEq, Repr

/-- Art. 1(1): the stated maximum number of vessels for the categories that carry one. -/
def maxVessels : Category → Nat
  | .crustaceans => 36
  | .blackHake => 11
  | .demersal => 9
  | _ => 0

/-- Art. 1: the vessel cap of the pelagic freezer trawlers, stated in the text. -/
def maxPelagicVessels : Nat := 19

/-- Art. 1: the quarterly licences of category 8 transferable to category 7. -/
def transferableQuarterlyLicences : Nat := 16

/-- Art. 1(1)(a): the crustacean cap is 36 vessels.
    -/
theorem crustaceans_cap : maxVessels .crustaceans = 36 := rfl

/-- Art. 1(1)(b): the black hake cap is 11 vessels.
    -/
theorem blackHake_cap : maxVessels .blackHake = 11 := rfl

/-- Art. 1(1)(c): the demersal cap is 9 vessels.
    -/
theorem demersal_cap : maxVessels .demersal = 9 := rfl

/-! ## Art. 1: the tonnage table -/

/-- One tonnage line. -/
structure TonnageRow where
  memberState : String
  category : Category
  tonnes : Nat
  deriving Repr

/-- Art. 1: the tonnage lines (tonnes). -/
def tonnageRows : List TonnageRow :=
  [⟨"Spain", .crustaceans, 4150⟩, ⟨"Italy", .crustaceans, 600⟩,
    ⟨"Portugal", .crustaceans, 250⟩, ⟨"Spain", .blackHake, 4000⟩,
    ⟨"Spain", .demersal, 2500⟩, ⟨"Spain", .crab, 200⟩,
    ⟨"Germany", .pelagicFreezer, 15396⟩, ⟨"France", .pelagicFreezer, 3205⟩,
    ⟨"Latvia", .pelagicFreezer, 66087⟩, ⟨"Lithuania", .pelagicFreezer, 70658⟩,
    ⟨"Netherlands", .pelagicFreezer, 76727⟩, ⟨"Poland", .pelagicFreezer, 32008⟩,
    ⟨"United Kingdom", .pelagicFreezer, 10457⟩, ⟨"Ireland", .pelagicFreezer, 10462⟩,
    ⟨"Ireland", .nonFreezerPelagic, 15000⟩]

/-- Art. 1: fifteen tonnage lines.
    -/
theorem tonnage_count : tonnageRows.length = 15 := rfl

/-- The tonnage for a category. -/
def tonnageFor (cat : Category) : Nat :=
  ((tonnageRows.filter (fun r => r.category == cat)).map (·.tonnes)).foldl (· + ·) 0

/-- Art. 1(1)(a): the crustacean lines total 5000 t (4150 + 600 + 250).
    -/
theorem crustaceans_total : tonnageFor .crustaceans = 5000 := by decide

/-- Art. 1(1)(b): the black hake line is 4000 t.
    -/
theorem blackHake_total : tonnageFor .blackHake = 4000 := by decide

/-- Art. 1(1)(c): the demersal line is 2500 t.
    -/
theorem demersal_total : tonnageFor .demersal = 2500 := by decide

/-- Art. 1(1)(d): the crab line is 200 t.
    -/
theorem crab_total : tonnageFor .crab = 200 := by decide

/-- Art. 1(1)(g): the pelagic freezer trawler lines total 285000 t.
    -/
theorem pelagicFreezer_total : tonnageFor .pelagicFreezer = 285000 := by decide

/-- Art. 1(1)(h): the non-freezer pelagic line is 15000 t.
    -/
theorem nonFreezerPelagic_total : tonnageFor .nonFreezerPelagic = 15000 := by decide

/-- Art. 1(1)(a): Spain holds 83 % of the crustacean tonnage (4150 of 5000).
    -/
theorem spain_crustaceans_pct : 4150 * 100 = 83 * tonnageFor .crustaceans := by decide

/-- Art. 1(1)(g): the Netherlands holds the largest pelagic freezer tonnage.
    -/
theorem netherlands_largest_pelagic :
    ((tonnageRows.filter (fun r => r.category == .pelagicFreezer)).map (·.tonnes)).foldl max 0
      = 76727 := by decide

/-- Art. 1(1)(g): the pelagic freezer tonnage exceeds the other tonnage lines combined.
    -/
theorem pelagic_dominates :
    tonnageFor .crustaceans + tonnageFor .blackHake + tonnageFor .demersal +
      tonnageFor .crab + tonnageFor .nonFreezerPelagic < tonnageFor .pelagicFreezer := by
  decide

/-! ## Art. 1: the licence table -/

/-- One licence line. -/
structure LicenceRow where
  memberState : String
  category : Category
  licences : Nat
  deriving Repr

/-- Art. 1: the licence lines (categories 5 and 6, as amended by Regulation 680/2013). -/
def licenceRows : List LicenceRow :=
  [⟨"Spain", .tunaSeiners, 17⟩, ⟨"France", .tunaSeiners, 8⟩,
    ⟨"Spain", .poleAndLine, 18⟩, ⟨"France", .poleAndLine, 1⟩]

/-- The licences for a category. -/
def licencesFor (cat : Category) : Nat :=
  ((licenceRows.filter (fun r => r.category == cat)).map (·.licences)).foldl (· + ·) 0

/-- Art. 1(1)(e): the tuna seiner licences total 25 (17 + 8).
    -/
theorem seiners_licences : licencesFor .tunaSeiners = 25 := by decide

/-- Art. 1(1)(f): the pole-and-line and longliner licences total 19 (18 + 1).
    -/
theorem poleAndLine_licences : licencesFor .poleAndLine = 19 := by decide

/-- Art. 1: 44 licences in all.
    -/
theorem licence_total : licencesFor .tunaSeiners + licencesFor .poleAndLine = 44 := by decide

/-! ## Art. 1: the quarterly licences -/

/-- One quarterly licence line. -/
structure QuarterlyRow where
  memberState : String
  quarters : Nat
  deriving Repr

/-- Art. 1: the quarterly licences held by Member States. -/
def quarterlyRows : List QuarterlyRow :=
  [⟨"Germany", 8⟩, ⟨"France", 4⟩, ⟨"Latvia", 40⟩, ⟨"Lithuania", 44⟩,
    ⟨"Netherlands", 32⟩, ⟨"Poland", 16⟩, ⟨"Ireland", 4⟩, ⟨"United Kingdom", 4⟩]

/-- Art. 1: eight holders.
    -/
theorem quarterly_count : quarterlyRows.length = 8 := rfl

/-- Art. 1: the quarterly licences total 152.
    -/
theorem quarterly_total : (quarterlyRows.map (·.quarters)).foldl (· + ·) 0 = 152 := by decide

/-- Art. 1: Lithuania holds the most quarterly licences (44).
    -/
theorem quarterly_max : (quarterlyRows.map (·.quarters)).foldl max 0 = 44 := by decide

/-- Art. 1: every holder has at least 4 quarterly licences.
    -/
theorem quarterly_min : (quarterlyRows.filter (fun r => r.quarters < 4)).length = 0 := by
  decide

/-! ## Art. 1(4): the confirmation deadline -/

/-- Art. 1(4): the deadline to confirm non-utilisation, in working days from the
    Commission's information. -/
def confirmationDeadlineWorkingDays : Nat := 10

/-- Art. 1(4): ten working days are two full working weeks.
    -/
theorem deadline_two_weeks : confirmationDeadlineWorkingDays = 2 * 5 := by decide

/-- Art. 1(4): the deadline of ten working days, from a Monday: fourteen calendar days.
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

/-! ## Art. 3: entry into force and application -/

/-- Publication in the Official Journal (OJ L 361, 31.12.2012, p. 87).
    -/
def published : Date := ⟨2012, 12, 31⟩

/-- Art. 3: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 3: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 3: the Regulation entered into force on 1 January 2013.
    -/
theorem entered : entryOn published = ⟨2013, 1, 1⟩ := by decide

/-- Art. 3: application from the signature date of the Protocol, kept as a parameter.
    -/
def appliesFrom (signature : Date) : Date := signature

/-- Art. 3: the application date is the signature date itself.
    -/
theorem appliesFrom_eq (signature : Date) : appliesFrom signature = signature := rfl

/-- Art. 3: a signature before the publication makes the application retroactive. -/
theorem retroactive (signature : Date) (h : signature.toDays < published.toDays) :
    appliesFrom signature < entryOn published := by
  unfold appliesFrom
  have h1 : published.toDays < (entryOn published).toDays := by
    rw [entryOn_offset]
    omega
  exact Nat.lt_trans h h1

end EuLaw.Fisheries.MauritaniaAllocation2012
