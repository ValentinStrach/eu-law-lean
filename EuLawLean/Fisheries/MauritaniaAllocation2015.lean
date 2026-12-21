import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Mauritania Protocol: Regulation (EU) 2015/2192

Source: Council Regulation (EU) 2015/2192 of 10 November 2015 on the allocation of the
fishing opportunities under the Protocol setting out the fishing opportunities and
financial contribution provided for in the Fisheries Partnership Agreement between the
European Community and the Islamic Republic of Mauritania for a period of four years,
OJ L 315, 1.12.2015, p. 72, CELEX 32015R2192, ELI
<https://eur-lex.europa.eu/eli/reg/2015/2192/oj>, as amended by Council Regulation (EU)
2017/719, consolidated text 02015R2192-20170423 retrieved from CELLAR on
20 December 2026.

Checked figures and rules:
* Art. 1: the opportunities are allocated in nine categories:
  (1) crustaceans other than spiny lobster and crab (maximum 25 vessels): Spain 4150 t,
  Italy 600 t, Portugal 250 t, total 5000 t;
  (2) black hake (non-freezer) trawlers and bottom longliners (maximum 6 vessels):
  Spain 6000 t;
  (3) other demersal vessels (maximum 6 vessels): Spain 3000 t;
  (4) tuna seiners: Spain 17 annual licences, France 8, total 25;
  (5) pole-and-line tuna vessels and surface longliners: Spain 14, France 1, total 15;
  (6) pelagic freezer trawlers (maximum 19 vessels): Germany 12560 t, France 2615 t,
  Latvia 53913 t, Lithuania 57642 t, Netherlands 62592 t, Poland 26112 t,
  United Kingdom 8531 t, Ireland 8535 t, total 232500 t, with the Netherlands the largest;
  the quarterly licences Germany 4, France 2, Latvia 20, Lithuania 22, Netherlands 16,
  Poland 8, United Kingdom 2, Ireland 2, total 76;
  (7) non-freezer pelagic vessels: Ireland 15000 t;
  (2a, inserted by Regulation 2017/719) black hake freezer trawlers (maximum 6 vessels):
  Spain black hake 3500 t, squid 1450 t, cuttlefish 600 t, total 5550 t.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not exhaust the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline to confirm non-utilisation is ten working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on 2 December 2015, the day after the 1 December 2015
  publication, with application from the signature date of the Protocol (not stated in the
  Regulation, so kept as a parameter), proved to make the application retroactive when the
  signature precedes publication.

Assumptions:
* Tonnages are in tonnes and licences in whole licences, kept in separate tables so the
  units cannot be mixed.
* A Member State can appear in several categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure, the transfers between categories 6 and 7.
-/

namespace EuLaw.Fisheries.MauritaniaAllocation2015

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the categories -/

/-- The nine allocation categories of Art. 1(1). -/
inductive Category where
  | crustaceans
  | blackHake
  | demersal
  | tunaSeiners
  | poleAndLine
  | pelagicFreezer
  | nonFreezerPelagic
  | blackHakeFreezer
  deriving DecidableEq, Repr

/-- Art. 1(1): the stated maximum number of vessels for the categories that carry one. -/
def maxVessels : Category → Nat
  | .crustaceans => 25
  | .blackHake => 6
  | .demersal => 6
  | .pelagicFreezer => 19
  | .blackHakeFreezer => 6
  | _ => 0

/-- Art. 1(1)(a): the crustacean cap is 25 vessels.
    -/
theorem crustaceans_cap : maxVessels .crustaceans = 25 := rfl

/-- Art. 1(1)(f): the pelagic freezer cap is 19 vessels.
    -/
theorem pelagic_cap : maxVessels .pelagicFreezer = 19 := rfl

/-- Art. 1(1)(h): the freezer black hake cap is 6 vessels, as the non-freezer one.
    -/
theorem blackHake_caps_equal : maxVessels .blackHakeFreezer = maxVessels .blackHake := rfl

/-! ## Art. 1: the tonnage table -/

/-- One tonnage line. -/
structure TonnageRow where
  category : Category
  memberState : String
  tonnes : Nat
  deriving Repr

/-- Art. 1: the seventeen tonnage lines. -/
def tonnageRows : List TonnageRow :=
  [⟨.crustaceans, "Spain", 4150⟩, ⟨.crustaceans, "Italy", 600⟩,
    ⟨.crustaceans, "Portugal", 250⟩, ⟨.blackHake, "Spain", 6000⟩,
    ⟨.demersal, "Spain", 3000⟩,
    ⟨.pelagicFreezer, "Germany", 12560⟩, ⟨.pelagicFreezer, "France", 2615⟩,
    ⟨.pelagicFreezer, "Latvia", 53913⟩, ⟨.pelagicFreezer, "Lithuania", 57642⟩,
    ⟨.pelagicFreezer, "Netherlands", 62592⟩, ⟨.pelagicFreezer, "Poland", 26112⟩,
    ⟨.pelagicFreezer, "United Kingdom", 8531⟩, ⟨.pelagicFreezer, "Ireland", 8535⟩,
    ⟨.nonFreezerPelagic, "Ireland", 15000⟩,
    ⟨.blackHakeFreezer, "Spain", 3500⟩, ⟨.blackHakeFreezer, "Spain", 1450⟩,
    ⟨.blackHakeFreezer, "Spain", 600⟩]

/-- Art. 1: seventeen tonnage lines.
    -/
theorem tonnage_count : tonnageRows.length = 17 := rfl

/-- The tonnage for a category. -/
def tonnageFor (cat : Category) : Nat :=
  ((tonnageRows.filter (fun r => r.category == cat)).map (·.tonnes)).foldl (· + ·) 0

/-- Art. 1(1)(a): the crustacean lines total 5000 t (4150 + 600 + 250).
    -/
theorem crustaceans_total : tonnageFor .crustaceans = 5000 := by decide

/-- Art. 1(1)(b): the black hake line is 6000 t.
    -/
theorem blackHake_total : tonnageFor .blackHake = 6000 := by decide

/-- Art. 1(1)(c): the demersal line is 3000 t.
    -/
theorem demersal_total : tonnageFor .demersal = 3000 := by decide

/-- Art. 1(1)(f): the pelagic freezer trawler lines total 232500 t.
    -/
theorem pelagicFreezer_total : tonnageFor .pelagicFreezer = 232500 := by decide

/-- Art. 1(1)(g): the non-freezer pelagic line is 15000 t.
    -/
theorem nonFreezerPelagic_total : tonnageFor .nonFreezerPelagic = 15000 := by decide

/-- Art. 1(1)(h): the freezer black hake, squid and cuttlefish lines total 5550 t.
    -/
theorem blackHakeFreezer_total : tonnageFor .blackHakeFreezer = 5550 := by decide

/-- Art. 1(1)(f): the Netherlands holds the largest pelagic freezer tonnage.
    -/
theorem netherlands_largest_pelagic :
    ((tonnageRows.filter (fun r => r.category == .pelagicFreezer)).map (·.tonnes)).foldl max 0
      = 62592 := by decide

/-- Art. 1(1)(a): Spain holds 83 % of the crustacean tonnage (4150 of 5000).
    -/
theorem spain_crustaceans_pct : 4150 * 100 = 83 * tonnageFor .crustaceans := by decide

/-! ## Art. 1: the licence tables -/

/-- One annual licence line. -/
structure LicenceRow where
  category : Category
  memberState : String
  licences : Nat
  deriving Repr

/-- Art. 1: the annual licence lines (categories 4 and 5). -/
def licenceRows : List LicenceRow :=
  [⟨.tunaSeiners, "Spain", 17⟩, ⟨.tunaSeiners, "France", 8⟩,
    ⟨.poleAndLine, "Spain", 14⟩, ⟨.poleAndLine, "France", 1⟩]

/-- The annual licences for a category. -/
def licencesFor (cat : Category) : Nat :=
  ((licenceRows.filter (fun r => r.category == cat)).map (·.licences)).foldl (· + ·) 0

/-- Art. 1(1)(d): the tuna seiner licences total 25 (17 + 8).
    -/
theorem seiners_licences : licencesFor .tunaSeiners = 25 := by decide

/-- Art. 1(1)(e): the pole-and-line and longliner licences total 15 (14 + 1).
    -/
theorem poleAndLine_licences : licencesFor .poleAndLine = 15 := by decide

/-- One quarterly licence line. -/
structure QuarterlyRow where
  memberState : String
  quarters : Nat
  deriving Repr

/-- Art. 1(1)(f): the quarterly licences held by Member States. -/
def quarterlyRows : List QuarterlyRow :=
  [⟨"Germany", 4⟩, ⟨"France", 2⟩, ⟨"Latvia", 20⟩, ⟨"Lithuania", 22⟩,
    ⟨"Netherlands", 16⟩, ⟨"Poland", 8⟩, ⟨"United Kingdom", 2⟩, ⟨"Ireland", 2⟩]

/-- Art. 1(1)(f): the quarterly licences total 76.
    -/
theorem quarterly_total : (quarterlyRows.map (·.quarters)).foldl (· + ·) 0 = 76 := by decide

/-- Art. 1(1)(f): Lithuania holds the most quarterly licences (22).
    -/
theorem quarterly_max : (quarterlyRows.map (·.quarters)).foldl max 0 = 22 := by decide

/-- Art. 1(1)(f): every holder has at least 2 quarterly licences.
    -/
theorem quarterly_min : (quarterlyRows.filter (fun r => r.quarters < 2)).length = 0 := by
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

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 315, 1.12.2015, p. 72).
    -/
def published : Date := ⟨2015, 12, 1⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 2 December 2015.
    -/
theorem entered : entryOn published = ⟨2015, 12, 2⟩ := by decide

/-- Art. 2: application from the signature date of the Protocol, kept as a parameter.
    -/
def appliesFrom (signature : Date) : Date := signature

/-- Art. 2: the application date is the signature date itself.
    -/
theorem appliesFrom_eq (signature : Date) : appliesFrom signature = signature := rfl

/-- Art. 2: a signature before the publication makes the application retroactive. -/
theorem retroactive (signature : Date) (h : signature.toDays < published.toDays) :
    appliesFrom signature < entryOn published := by
  unfold appliesFrom
  have h1 : published.toDays < (entryOn published).toDays := by
    rw [entryOn_offset]
    omega
  exact Nat.lt_trans h h1

end EuLaw.Fisheries.MauritaniaAllocation2015
