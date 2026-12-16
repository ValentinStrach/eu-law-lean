import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Application for authorisation of a crypto-asset service provider: Regulation (EU) 2025/305

Source: Commission Delegated Regulation (EU) 2025/305 of 31 October 2024 supplementing
Regulation (EU) 2023/1114 with regard to regulatory technical standards specifying the
information to be included in an application for authorisation as a crypto-asset service
provider, OJ L, 2025/305, 31.3.2025, CELEX 32025R0305, ELI
<https://eur-lex.europa.eu/eli/reg_del/2025/305/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32025R0305).

Checked figures and rules:
* The Regulation details the application under Art. 62 of Regulation (EU) 2023/1114 (MiCA).
  Each article corresponds to one point of Art. 62(2): Art. 2 to (d) (programme of
  operations), Art. 3 to (e) (prudential requirements), Art. 4 to (f) and (i) (governance,
  internal control and conflicts of interest), Arts. 5 and 6 also to (i) (business continuity,
  money laundering), Art. 7 to (g) (management body), Art. 8 to (h) (qualifying holdings),
  Art. 9 to (j) (ICT systems), Art. 10 to (k) (segregation and safekeeping), Art. 11 to (l)
  (complaints), Art. 12 to (m) (custody policy), Art. 13 to (n) (trading platform), Art. 14 to
  (o) (exchange), Art. 15 to (p) (execution policy), Art. 16 to (q) (advice, portfolio
  management), Art. 17 to (r) (transfer services); Art. 1 gives the general information and
  Art. 18 the entry into force.
* Art. 1: the general information items (a) to (l).
* Art. 2: the programme of operations for the three years following the authorisation, with
  items (a) to (n), and the procedures for reception and transmission of orders and placing.
* Art. 3: the prudential safeguards and the forecast for the first three business years.
* Art. 18: entry into force on the twentieth day following publication (OJ of 31 March 2025,
  so 20 April 2025).

Assumptions:
* The MiCA points are numbered as their letter rank (a is 0, d is 3, r is 17).
* The information items are counted, not reproduced.

Not modelled: the detailed information requirements of Arts. 4 to 17 beyond the MiCA point
they specify (the act is marked partial for this reason).
-/

namespace EuLaw.Finance.CaspApplication

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The articles and the MiCA points they specify -/

/-- The MiCA Art. 62(2) point specified by each article of this Regulation (a is 0), `none`
    for the general and final articles. -/
def micaPoint : Nat → Option Nat
  | 2 => some 3
  | 3 => some 4
  | 4 => some 5
  | 5 => some 8
  | 6 => some 8
  | 7 => some 6
  | 8 => some 7
  | 9 => some 9
  | 10 => some 10
  | 11 => some 11
  | 12 => some 12
  | 13 => some 13
  | 14 => some 14
  | 15 => some 15
  | 16 => some 16
  | 17 => some 17
  | _ => none

/-- Art. 1 is general and specifies no MiCA point. -/
theorem art1_general : micaPoint 1 = none := rfl

/-- Art. 18 (entry into force) specifies no MiCA point. -/
theorem art18_none : micaPoint 18 = none := rfl

/-- Art. 2 specifies point (d) of Art. 62(2). -/
theorem art2_point_d : micaPoint 2 = some 3 := rfl

/-- Art. 4 specifies point (f) first. -/
theorem art4_point_f : micaPoint 4 = some 5 := rfl

/-- Arts. 5 and 6 both address point (i), as Art. 4 does second. -/
theorem arts5_6_point_i : micaPoint 5 = some 8 ∧ micaPoint 6 = some 8 := ⟨rfl, rfl⟩

/-- The points specified by the articles 2 to 17, without repetition. -/
def coveredPoints : List Nat :=
  (((List.range 16).map (· + 2)).filterMap micaPoint).eraseDups

/-- Sixteen articles cover fifteen points, because three of them address point (i). -/
theorem fifteen_points : coveredPoints.length = 15 := rfl

/-- The last article specifying a point is Art. 17. -/
theorem art17_point_r : micaPoint 17 = some 17 := rfl

/-! ## Art. 1: general information -/

/-- Art. 1: the general information items (a) to (l). -/
def generalInfoItems : List String :=
  ["legal name and contact", "commercial name", "LEI", "contact point", "legal form",
    "incorporation date and Member State", "instruments of constitution",
    "head office address", "branches", "website and social media",
    "non-legal-person documentation", "trading platform address"]

/-- Art. 1: twelve items. -/
theorem general_info_count : generalInfoItems.length = 12 := rfl

/-! ## Art. 2: programme of operations -/

/-- Art. 2(1): the programme covers the three years following the authorisation. -/
def programmeYears : Nat := 3

/-- Art. 2(1): the items (a) to (n) of the programme. -/
def programmeItems : List String :=
  ["group strategy", "affiliated entities", "services and crypto-assets", "other activities",
    "offers to the public", "jurisdictions", "types of clients", "means of access",
    "marketing", "resources", "outsourcing policy", "outsourced entities",
    "forecast accounting plan", "exchange and other activities"]

/-- Art. 2(1): fourteen items. -/
theorem programme_count : programmeItems.length = 14 := rfl

/-- Art. 2(1): the forecast is given at individual level and, where applicable, group and
    sub-group level. -/
def consolidatedForecast (group : Bool) : Bool := group

/-! ## Art. 3: prudential requirements -/

/-- Art. 3(1)(b)(i): the forecast covers the first three business years. -/
def prudentialForecastYears : Nat := 3

/-- Art. 3(1)(c): the financial statements of the last three years.
    (The same three-year horizon as the programme.) -/
theorem three_year_horizons : programmeYears = prudentialForecastYears := rfl

/-- Art. 3(1)(a): the prudential safeguards are covered by own funds or an insurance policy.
    -/
def safeguardsCovered (ownFunds insurance : Bool) : Bool := ownFunds || insurance

/-- Art. 3(1)(a): neither is not enough. -/
theorem safeguards_need_a_cover : safeguardsCovered false false = false := rfl

/-! ## Art. 18: entry into force -/

/-- Publication in the Official Journal (OJ L, 2025/305, 31.3.2025). -/
def published : Date := ⟨2025, 3, 31⟩

/-- Art. 18: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 18: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 18: entry into force on 20 April 2025. -/
theorem inForce_day : inForce.toDays = (⟨2025, 4, 20⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Finance.CaspApplication
