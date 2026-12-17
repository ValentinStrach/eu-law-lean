import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Commission Implementing Regulation (EU) 2015/1976: reporting of irregularities (FEAD)

Source: Commission Implementing Regulation (EU) 2015/1976 of 8 July 2015 setting out the
frequency and the format of the reporting of irregularities concerning the Fund for European
Aid to the Most Deprived, under Regulation (EU) No 223/2014 of the European Parliament and of
the Council, OJ L 293, 10.11.2015, p. 26, ELI
<http://data.europa.eu/eli/reg_impl/2015/1976/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32015R1976>) on 17 December 2026.

## Legal status on 17 December 2026

* In force. Never amended: CELLAR has no consolidated version (no `02015R1976-*` CELEX), the
  article list is the original five articles.
* Art. 5: entry into force on the day following publication. The OJ of 10 November 2015 puts it
  on 11 November 2015, although the Regulation is dated 8 July 2015.

## Provisions modelled

* Art. 1: subject matter, the frequency and format of the irregularity reports under the sixth
  subparagraph of Art. 30(2) of Regulation (EU) No 223/2014.
* Art. 2(1): the initial report on each quarter is sent within two months following the end of
  the quarter, as a period in months under Regulation (EEC, Euratom) No 1182/71 (Art. 3).
* Art. 2(2): the follow-up report is sent as soon as possible, so the Regulation fixes no day
  and no deadline is computed for it.
* Art. 2(3): an irregularity discovered or supposed to have occurred, with possible
  repercussions outside the Member State's territory, is reported immediately and names the
  other Member States concerned.
* Art. 3: the information is sent by electronic means, through the Irregularity Management
  System.
* Art. 4(1), (2): amounts are denominated in euro; a Member State outside the euro area
  converts under Art. 43 of Regulation (EU) No 223/2014, or with the most recent monthly
  accounting rate published by the Commission when the expenditure is not yet in the
  certifying authority's accounts.
* Art. 5: entry into force.

## Assumptions and readings

* "Within two months following the end of each quarter" is read as a period in months under
  Regulation 1182/71: the same day number two months after the last day of the quarter, moved
  to the next working day when it is a Saturday, a Sunday or a public holiday. Holidays are a
  parameter, as everywhere in this repository, and the concrete dates below are computed
  without holidays.
* Which exchange rate applies is modelled (`RateSource`); the rate itself and the conversion of
  an amount are inputs, since Art. 43 of Regulation 223/2014 is not modelled here.
* Not modelled: the content of the reports listed in Arts. 3 and 4 of Delegated Regulation
  (EU) 2015/1972, the technical format of the Irregularity Management System, and the
  Regulation's application to the 2014-2020 programming period.
-/

namespace EuLaw.Regional.FEADIrregularities

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 5: entry into force -/

/-- OJ L 293 of 10 November 2015. -/
def publication : Date := ⟨2015, 11, 10⟩

/-- Art. 5: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 5 is a one-day offset from publication. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 11 November 2015. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2015, 11, 11⟩ := by decide

/-! ## Art. 2(1): deadline of the quarterly initial report -/

/-- The four quarters of the reporting year. -/
inductive Quarter where
  | q1
  | q2
  | q3
  | q4
  deriving DecidableEq, Repr

/-- The last month of a quarter. -/
def Quarter.lastMonth : Quarter → Nat
  | .q1 => 3
  | .q2 => 6
  | .q3 => 9
  | .q4 => 12

/-- The last day of a quarter. -/
def quarterEnd (y : Nat) (q : Quarter) : Date :=
  ⟨y, q.lastMonth, daysInMonth y q.lastMonth⟩

/-- Art. 2(1): day number at whose end the initial report for a quarter is due, two months
    after the quarter's end under Regulation 1182/71 (holidays are a parameter). -/
def initialReportDeadline (hol : List Date) (y : Nat) (q : Quarter) : Nat :=
  Reg1182_71.periodEnd hol (quarterEnd y q) (.months 2)

/-- The same, as a date. -/
def initialReportDeadlineDate (hol : List Date) (y : Nat) (q : Quarter) : Date :=
  Date.ofDays (initialReportDeadline hol y q)

/-- Art. 3(4) of Regulation 1182/71: the deadline is never a Saturday, a Sunday or a holiday. -/
theorem initialReportDeadline_isWorking (hol : List Date) (y : Nat) (q : Quarter) :
    Reg1182_71.isWorkingDay hol (initialReportDeadline hol y q) = true :=
  Reg1182_71.periodEnd_isWorking hol _ _

/-- A report sent on the deadline is in time; `inTime` is the text's "within". -/
def inTime (sent deadline : Nat) : Bool := decide (sent ≤ deadline)

/-! ## Art. 2(3): immediate report of a cross-border irregularity -/

/-- An irregularity as Art. 2(3) sees it. -/
structure Irregularity where
  /-- It has been discovered (the text also covers one "supposed to have occurred"). -/
  discovered : Bool
  supposed : Bool
  /-- It may have repercussions outside the Member State's territory. -/
  crossBorder : Bool
  deriving DecidableEq, Repr

/-- Art. 2(3): the immediate report is due when the irregularity was discovered or is supposed
    to have occurred and may have repercussions outside the territory. -/
def mustReportImmediately (i : Irregularity) : Bool :=
  (i.discovered || i.supposed) && i.crossBorder

/-- Without possible cross-border repercussions there is no immediate report, whatever was
    found. -/
theorem no_immediate_without_crossBorder (i : Irregularity) (h : i.crossBorder = false) :
    mustReportImmediately i = false := by
  cases i with
  | mk d s c =>
    simp only at h
    subst h
    simp [mustReportImmediately]

/-- A discovered irregularity with cross-border repercussions is reported immediately. -/
theorem immediate_when_discovered_crossBorder :
    mustReportImmediately ⟨true, false, true⟩ = true := rfl

/-- A suspicion is enough: the text says "discovered or supposed to have occurred". -/
theorem immediate_when_supposed_crossBorder :
    mustReportImmediately ⟨false, true, true⟩ = true := rfl

/-! ## Art. 3: format of the report -/

/-- The ways a report could reach the Commission. -/
inductive Channel where
  | ims
  | email
  | paper
  deriving DecidableEq, Repr

/-- Art. 3: only the Irregularity Management System is the prescribed electronic means. -/
def acceptedChannel : Channel → Bool
  | .ims => true
  | .email => false
  | .paper => false

theorem ims_accepted : acceptedChannel .ims = true := rfl

theorem paper_not_accepted : acceptedChannel .paper = false := rfl

theorem email_not_accepted : acceptedChannel .email = false := rfl

/-! ## Art. 4: amounts in euro -/

/-- Where the euro amount reported comes from. -/
inductive RateSource where
  | euro
  | article43
  | mostRecentMonthly
  deriving DecidableEq, Repr

/-- Art. 4: amounts are in euro (Art. 4(1)); a non-euro Member State converts under Art. 43 of
    Regulation 223/2014, or with the most recent monthly accounting rate when the expenditure
    is not yet in the certifying authority's accounts (Art. 4(2)). -/
def conversionSource (euroMember registeredInAccounts : Bool) : RateSource :=
  match euroMember, registeredInAccounts with
  | true, _ => .euro
  | false, true => .article43
  | false, false => .mostRecentMonthly

/-- A Member State that has adopted the euro keeps its amounts as they are, whether or not the
    expenditure is registered. -/
theorem euroMember_keeps_euro (b : Bool) : conversionSource true b = .euro := rfl

/-- Registered expenditure of a non-euro Member State is converted at the Art. 43 rate. -/
theorem registered_converts_at_article43 : conversionSource false true = .article43 := rfl

/-- Unregistered expenditure is converted at the most recent monthly accounting rate. -/
theorem unregistered_converts_at_monthly_rate :
    conversionSource false false = .mostRecentMonthly := rfl

/-- The two rates for a non-euro Member State differ. -/
theorem unregistered_differs :
    conversionSource false false ≠ conversionSource false true := by decide

end EuLaw.Regional.FEADIrregularities
