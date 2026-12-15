import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Company.Accounting

/-!
# Regulation (EC) No 1606/2002 on the application of international accounting standards

Regulation (EC) No 1606/2002 of the European Parliament and of the Council of 19 July 2002 on
the application of international accounting standards (the IAS Regulation), OJ L 243,
11.9.2002, p. 1, ELI <http://data.europa.eu/eli/reg/2002/1606/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32002R1606>.

## Version used

Consolidated version 02002R1606-20080410, retrieved from CELLAR on 11 December 2026. It
includes the only amending act recorded by CELLAR, Regulation (EC) No 297/2008 of
11 March 2008, OJ L 97, 9.4.2008, p. 62 (per the M1 markers of the consolidated text it
replaced Art. 3(1) and Art. 6(2), which now refer to the regulatory procedure with scrutiny of
Art. 5a of Decision 1999/468/EC, and deleted Art. 6(3)). No later amendment is recorded.

Case law: CELLAR links the Regulation to C-528/12 Mömax Logistik and C-556/24
(Deutsche Bank and BHW Bausparkasse v ECB) (texts read). Neither operative part interprets this Regulation:
the first concerns Art. 57 of Directive 78/660/EEC, the second dismisses an appeal on
prudential supervision (the judgment only mentions that ECB measures do not call into question
the IFRS treatment applicable under this Regulation). Nothing is modelled from them.

## Checked figures and rules

* Art. 2: "international accounting standards" are IAS, IFRS and the SIC-IFRIC
  interpretations, with later amendments and future standards, issued or adopted by the IASB.
* Art. 3(1) and (2): the Commission decides on applicability; a standard "can only be adopted
  if" it is not contrary to the true and fair view principle, is conducive to the European
  public good and meets the criteria of understandability, relevance, reliability and
  comparability. The criteria are necessary, not sufficient. Art. 3(3): the standards in
  existence on entry into force had to be decided on by 31 December 2002. Art. 3(4):
  publication in full in every official language as a Commission Regulation.
* Art. 4: for each financial year starting on or after 1 January 2005, companies governed by
  the law of a Member State prepare their consolidated accounts under adopted standards if, at
  their balance sheet date, their securities (equity or debt) are admitted to trading on a
  regulated market of any Member State.
* Art. 5: Member States may permit or require adopted standards (a) for the annual accounts of
  the Art. 4 companies, (b) for the consolidated and/or annual accounts of other companies.
* Art. 6: the accounting regulatory committee; regulatory procedure with scrutiny (Art. 5a(1)
  to (4) and Art. 7 of Decision 1999/468/EC, having regard to its Art. 8).
* Art. 7(2): the Commission reports to the committee if it intends not to propose adoption.
* Art. 8: immediate communication of Art. 5 measures to the Commission and the other Member
  States.
* Art. 9: Member States may defer Art. 4 to financial years starting on or after
  1 January 2007 for (a) companies with only debt securities admitted on an EU regulated
  market, (b) companies admitted to public trading in a non-member State that, for that
  purpose, have used internationally accepted standards since a financial year that started
  before the publication of the Regulation (11 September 2002).
* Art. 10: review report by 1 July 2007.
* Art. 11: entry into force on the third day following publication, i.e. 14 September 2002.

## Assumptions

* Art. 9 reads "starting on or after January 2007"; read as 1 January 2007.
* Art. 4 governs how consolidated accounts are prepared, not whether they must be prepared:
  that follows the Accounting Directive (Directive 2013/34/EU; its Art. 23 exemptions are reused from
  `EuLaw.Company.Accounting`). The theorems about consolidated accounts therefore concern
  consolidated accounts that the company prepares.
* Where Art. 4 does not apply to the consolidated accounts of a company governed by the law
  of a Member State (financial years before 2005, an Art. 9 deferral, no admission at the
  balance sheet date), the Member State's choice for consolidated accounts under Art. 5(b)
  governs. For the years of an Art. 9 deferral this reads the derogation as taking the
  company's consolidated accounts outside Art. 4 for those years. Its annual accounts follow
  the Art. 5(a) choice whenever it is listed and governed by the law of a Member State, also
  before 2005 and during a deferral (it remains a company "referred to in Article 4").
* The references to Directive 78/660/EEC (Art. 2(3)), Directive 83/349/EEC (Art. 16(3)) and
  Directive 93/22/EEC (Art. 1(13)) are to repealed acts; they are read as references to their
  successors (the Accounting Directive 2013/34/EU and the MiFID regime). The true and fair view
  test and the qualitative criteria are Boolean inputs; `Accounting` has no true and fair view
  notion to reuse.
* A company whose securities are admitted to trading on a regulated market and which is
  governed by the law of a Member State is a public-interest entity within Art. 2(1)(a) of
  Directive 2013/34/EU; this is what links this Regulation to the consolidation exemptions of
  `Accounting`.
* Art. 6: the Art. 5a(3) path of the regulatory procedure with scrutiny is `Scrutiny`
  (opinion in favour, no opposition by the European Parliament or the Council within three
  months from the date of referral, Art. 5a(3)(c) and (d) of Decision 1999/468/EC as amended
  by Decision 2006/512/EC, consolidated version 01999D0468-20060723 read on CELLAR on
  11 December 2026). The end of the period is computed with `Date.addMonths`, without the
  Reg 1182/71 roll-over to a working day; an opposition on that day counts as within the
  period. The Art. 5a(4) path (no or a negative opinion, two and four months) is `CouncilPath`;
  the Art. 5a(5) extension or curtailment and the Art. 5a(6) urgency procedure are not
  referred to by Art. 6(2), which applies only Art. 5a(1) to (4).
  Committee rules and the Art. 10 report content are not modelled.
-/

namespace EuLaw.Company.IASRegulation

open EuLaw.Time

/-! ## Dates (Arts. 3(3), 4, 9, 10 and 11) -/

/-- Art. 11: the Regulation was published in OJ L 243 of 11 September 2002. -/
def publication : Date := ⟨2002, 9, 11⟩

/-- Art. 11: entry into force on the third day following that of publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some (.nthDayFollowing 3))

/-- Art. 11: the Regulation entered into force on 14 September 2002. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2002, 9, 14⟩ := by decide

/-- Art. 3(3): deadline for deciding on the standards in existence on entry into force. -/
def existingStandardsDeadline : Date := ⟨2002, 12, 31⟩

/-- Art. 4: first financial years caught, those starting on or after 1 January 2005. -/
def mandatoryStart : Date := ⟨2005, 1, 1⟩

/-- Art. 9: end of the optional deferral, financial years starting on or after
1 January 2007. -/
def deferredStart : Date := ⟨2007, 1, 1⟩

/-- Art. 10: the Commission's review report was due by 1 July 2007. -/
def reviewDeadline : Date := ⟨2007, 7, 1⟩

/-- Arts. 3(3), 4, 9, 10 and 11: the dates of the Regulation are in chronological order. -/
theorem dates_in_order :
    publication < entryIntoForceDate ∧ entryIntoForceDate < existingStandardsDeadline ∧
      existingStandardsDeadline < mandatoryStart ∧ mandatoryStart < deferredStart ∧
      deferredStart < reviewDeadline := by
  decide

/-! ## Standards and their adoption (Arts. 2, 3, 6 and 7) -/

/-- Art. 2: the kinds of international accounting standards. -/
inductive Kind where
  /-- International Accounting Standards. -/
  | ias
  /-- International Financial Reporting Standards. -/
  | ifrs
  /-- SIC interpretations. -/
  | sic
  /-- IFRIC interpretations. -/
  | ifric
  deriving DecidableEq, Repr

/-- Arts. 2 and 3(2): a standard, with the endorsement criteria as Boolean inputs. -/
structure Standard where
  /-- Name, e.g. "IFRS 9". -/
  name : String
  /-- Art. 2: kind of pronouncement. -/
  kind : Kind
  /-- Art. 2: issued or adopted by the International Accounting Standards Board. -/
  byIASB : Bool
  /-- Art. 3(2) first indent: not contrary to the true and fair view principle (Art. 2(3) of
  Directive 78/660/EEC, Art. 16(3) of Directive 83/349/EEC, now Directive 2013/34/EU). -/
  trueAndFair : Bool
  /-- Art. 3(2) first indent: conducive to the European public good. -/
  publicGood : Bool
  /-- Art. 3(2) second indent: understandability. -/
  understandable : Bool
  /-- Art. 3(2) second indent: relevance. -/
  relevant : Bool
  /-- Art. 3(2) second indent: reliability. -/
  reliable : Bool
  /-- Art. 3(2) second indent: comparability. -/
  comparable : Bool
  deriving DecidableEq, Repr

/-- Art. 2: the pronouncement is an "international accounting standard" for this
Regulation. -/
def Standard.isInternational (s : Standard) : Bool := s.byIASB

/-- Art. 3(2): the six endorsement criteria are all met. -/
def Standard.meetsCriteria (s : Standard) : Bool :=
  s.trueAndFair && s.publicGood && s.understandable && s.relevant && s.reliable && s.comparable

/-- Art. 6(2) with Art. 5a(3) of Decision 1999/468/EC: the regulatory procedure with scrutiny
on a draft adoption measure. -/
structure Scrutiny where
  /-- Art. 6(1): the accounting regulatory committee delivered an opinion in favour. -/
  committeeInFavour : Bool
  /-- Date on which the draft was referred to the European Parliament and the Council. -/
  referral : Date
  /-- Date of an opposition by the European Parliament or the Council, if any. -/
  opposition : Option Date
  deriving DecidableEq, Repr

/-- Art. 6(2) with Art. 5a(3)(c) of Decision 1999/468/EC: the European Parliament or the
Council may oppose within three months from the date of referral. -/
def Scrutiny.deadline (r : Scrutiny) : Date := r.referral.addMonths 3

/-- Art. 6(2): the procedure is cleared when the committee is in favour and no opposition was
made within the scrutiny period. -/
def Scrutiny.cleared (r : Scrutiny) : Bool :=
  r.committeeInFavour &&
    match r.opposition with
    | some d => decide (r.deadline < d)
    | none => true

/-- Art. 6(2) with Art. 5a(4) of Decision 1999/468/EC (read on CELLAR, as amended by Decision
2006/512/EC): where the committee is not in favour or gives no opinion, the proposal goes to the
Council, which acts within two months of referral (5a(4)(b)); a Council opposition by qualified
majority blocks it (5a(4)(c)); otherwise the European Parliament may oppose within four months
of the forwarding of the proposal (5a(4)(e), (f)); if not, the measure is adopted (5a(4)(g)). -/
structure CouncilPath where
  /-- Art. 5a(4)(a): date of referral to the Council and forwarding to the Parliament. -/
  referral : Date
  /-- Art. 5a(4)(c): date of a Council opposition, if any. -/
  councilOpposition : Option Date
  /-- Art. 5a(4)(e): date of a Parliament opposition, if any. -/
  parliamentOpposition : Option Date
  deriving DecidableEq, Repr

def CouncilPath.councilDeadline (r : CouncilPath) : Date := r.referral.addMonths 2
def CouncilPath.parliamentDeadline (r : CouncilPath) : Date := r.referral.addMonths 4

/-- Art. 5a(4)(c), (f), (g): adopted unless a timely Council or Parliament opposition. -/
def CouncilPath.adopted (r : CouncilPath) : Bool :=
  (match r.councilOpposition with
    | some d => decide (r.councilDeadline < d)
    | none => true) &&
  (match r.parliamentOpposition with
    | some d => decide (r.parliamentDeadline < d)
    | none => true)

/-- Art. 5a(4)(g): without any opposition the measure is adopted. -/
theorem councilPath_unopposed (d : Date) : (CouncilPath.mk d none none).adopted = true := rfl

/-- Art. 1: aim of the Regulation: adoption and use of international accounting standards to
harmonise the financial information of the Art. 4 companies, for transparency, comparability
and an efficient capital market and Internal Market. -/
def aims : List String :=
  ["transparency", "comparability of financial statements", "efficient capital market",
   "functioning of the Internal Market"]

/-- Art. 7(1): the Commission liaises regularly with the committee on active IASB projects and
related documents, to coordinate positions on standards that might result. -/
def liaisonRegular : Bool := true

/-- Art. 3: the adoption of a standard by the Commission. -/
structure Endorsement where
  /-- Art. 6(2): the regulatory procedure with scrutiny. -/
  scrutiny : Scrutiny
  /-- Art. 3(1): the Commission decided on applicability. -/
  commissionDecided : Bool
  /-- Art. 3(4): published in full in every official language as a Commission Regulation. -/
  publishedInFull : Bool
  deriving DecidableEq, Repr

/-- Arts. 2, 3 and 6(2): the standard is an adopted international accounting standard, usable
under Arts. 4 and 5. -/
def adopted (s : Standard) (e : Endorsement) : Bool :=
  s.isInternational && s.meetsCriteria && e.scrutiny.cleared && e.commissionDecided &&
    e.publishedInFull

/-- Art. 3(2): a standard "can only be adopted if" it meets every criterion. -/
theorem adopted_meetsCriteria {s : Standard} {e : Endorsement} (h : adopted s e = true) :
    s.meetsCriteria = true := by
  simp only [adopted, Bool.and_eq_true] at h
  exact h.1.1.1.2

/-- Art. 3(2): the true and fair view test, in particular, is necessary. -/
theorem adopted_trueAndFair {s : Standard} {e : Endorsement} (h : adopted s e = true) :
    s.trueAndFair = true := by
  have := adopted_meetsCriteria h
  simp only [Standard.meetsCriteria, Bool.and_eq_true] at this
  exact this.1.1.1.1.1

/-- Arts. 3(1) and 3(4): a standard issued by the IASB is not usable until the Commission has
decided and the Regulation is published. -/
theorem not_adopted_without_publication (s : Standard) (e : Endorsement)
    (h : e.publishedInFull = false) : adopted s e = false := by
  simp [adopted, h]

/-- Art. 6(2): an opposition within the scrutiny period blocks adoption. -/
theorem timely_opposition_blocks (s : Standard) (e : Endorsement) (d : Date)
    (ho : e.scrutiny.opposition = some d) (hd : d ≤ e.scrutiny.deadline) :
    adopted s e = false := by
  have hn : ¬ e.scrutiny.deadline < d := by
    have h1 : d.toDays ≤ e.scrutiny.deadline.toDays := hd
    intro h2
    have h3 : e.scrutiny.deadline.toDays < d.toDays := h2
    omega
  simp [adopted, Scrutiny.cleared, ho, hn]

/-- Arts. 4 and 5: the accounts prepared under adopted standards comply only if every
standard applied is adopted. -/
def compliesWithAdoptedIAS (applied : List (Standard × Endorsement)) : Bool :=
  applied.all fun p => adopted p.1 p.2

/-- Art. 7(2): the Commission must report to the committee if it does not intend to propose
the adoption of a standard. -/
def mustReportNonAdoption (intendsToPropose : Bool) : Bool := !intendsToPropose

/-! ## Who must, may or may not apply adopted standards (Arts. 4, 5 and 9) -/

/-- Art. 4: securities admitted to trading on a regulated market of any Member State at the
balance sheet date. -/
inductive Admission where
  /-- No security so admitted. -/
  | none
  /-- Only debt securities are admitted (Art. 9(a)). -/
  | debtOnly
  /-- Other securities (equity, possibly also debt) are admitted. -/
  | equity
  deriving DecidableEq, Repr

/-- Art. 4: some security is admitted to trading on an EU regulated market. -/
def Admission.listed : Admission → Bool
  | .none => false
  | _ => true

/-- Arts. 4 and 9: the facts about a company. -/
structure Company where
  /-- Art. 4: governed by the law of a Member State. -/
  governedByMSLaw : Bool
  /-- Art. 4: admission on a regulated market of any Member State at the balance sheet
  date. -/
  admission : Admission
  /-- Art. 9(b): securities admitted to public trading in a non-member State. -/
  thirdCountryTrading : Bool
  /-- Art. 9(b): start of the first financial year since which the company has used
  internationally accepted standards for that purpose, if any. -/
  intlStandardsSince : Option Date
  deriving DecidableEq, Repr

/-- Art. 4: a company referred to in Art. 4 (governed by the law of a Member State and
listed on an EU regulated market at the balance sheet date). -/
def art4Company (c : Company) : Bool := c.governedByMSLaw && c.admission.listed

/-- Art. 9(b): use of internationally accepted standards since a financial year that started
before the publication of the Regulation (strictly before 11 September 2002). -/
def Company.art9b (c : Company) : Bool :=
  c.thirdCountryTrading &&
    match c.intlStandardsSince with
    | some d => decide (d < publication)
    | none => false

/-- Art. 5: a Member State option. -/
inductive Choice where
  /-- The Member State does not exercise the option. -/
  | none
  /-- The Member State permits adopted standards. -/
  | permit
  /-- The Member State requires adopted standards. -/
  | require
  deriving DecidableEq, Repr

/-- Arts. 5 and 9: the options of the Member State whose law governs the company. -/
structure MSOptions where
  /-- Art. 9(a): deferral for debt-only issuers. -/
  deferDebtOnly : Bool
  /-- Art. 9(b): deferral for companies using internationally accepted standards. -/
  deferIntlStandards : Bool
  /-- Art. 5(a): annual accounts of the Art. 4 companies. -/
  annualArt4 : Choice
  /-- Art. 5(b): consolidated accounts of other companies. -/
  consolidatedOther : Choice
  /-- Art. 5(b): annual accounts of other companies. -/
  annualOther : Choice
  deriving DecidableEq, Repr

/-- Arts. 5 and 9: a Member State that exercises none of the options. -/
def MSOptions.minimal : MSOptions := ⟨false, false, .none, .none, .none⟩

/-- Art. 8: a Member State taking measures under Art. 5 must communicate them immediately to
the Commission and the other Member States. -/
def mustNotify (ms : MSOptions) : Bool :=
  ms.annualArt4 != .none || ms.consolidatedOther != .none || ms.annualOther != .none

/-- Art. 9: the Member State's deferral applies to the company for the financial year starting
on `fyStart`. -/
def deferred (ms : MSOptions) (c : Company) (fyStart : Date) : Bool :=
  decide (fyStart < deferredStart) &&
    ((ms.deferDebtOnly && c.admission == .debtOnly) || (ms.deferIntlStandards && c.art9b))

/-- Art. 4, with the Art. 9 derogation: adopted standards are mandatory for the consolidated
accounts of the financial year starting on `fyStart`. -/
def art4Applies (ms : MSOptions) (c : Company) (fyStart : Date) : Bool :=
  art4Company c && decide (mandatoryStart ≤ fyStart) && !deferred ms c fyStart

/-- Arts. 4 and 5: the kind of accounts. -/
inductive Accounts where
  /-- Consolidated accounts. -/
  | consolidated
  /-- Annual (individual) accounts. -/
  | annual
  deriving DecidableEq, Repr

/-- Arts. 4 and 5: the legal position of a company for a set of accounts. -/
inductive Regime where
  /-- Adopted standards are mandatory (Art. 4, or a Member State requirement under Art. 5). -/
  | mustIAS
  /-- The company may choose adopted standards (Member State permission under Art. 5). -/
  | mayIAS
  /-- Only the national rules transposing the Accounting Directive (no Art. 5 option). -/
  | nationalOnly
  /-- Art. 4: the company is not governed by the law of a Member State; the Regulation imposes
  nothing. -/
  | outOfScope
  deriving DecidableEq, Repr

/-- Art. 5: the effect of a Member State option. -/
def ofChoice : Choice → Regime
  | .none => .nationalOnly
  | .permit => .mayIAS
  | .require => .mustIAS

/-- Arts. 4, 5 and 9: the regime for the accounts of the financial year starting on `fyStart`
(the admission is the one at that year's balance sheet date). -/
def regime (ms : MSOptions) (c : Company) : Accounts → Date → Regime
  | .consolidated, fyStart =>
    if c.governedByMSLaw = false then .outOfScope
    else if art4Applies ms c fyStart then .mustIAS
    else ofChoice ms.consolidatedOther
  | .annual, _ =>
    if c.governedByMSLaw = false then .outOfScope
    else if art4Company c then ofChoice ms.annualArt4
    else ofChoice ms.annualOther

/-- Arts. 4 and 5: the frameworks a company might use. -/
inductive Framework where
  /-- International accounting standards adopted under Arts. 3 and 6(2). -/
  | adoptedIAS
  /-- National rules transposing the Accounting Directive ("national GAAP"). -/
  | nationalGAAP
  deriving DecidableEq, Repr

/-- Arts. 4 and 5: whether a framework is allowed under a regime (for `outOfScope`, this
Regulation does not restrict the choice). -/
def permitted : Regime → Framework → Bool
  | .mustIAS, f => f == .adoptedIAS
  | .mayIAS, _ => true
  | .nationalOnly, f => f == .nationalGAAP
  | .outOfScope, _ => true

/-- Arts. 4 and 5: every regime allows at least one framework (non-vacuity). -/
theorem permitted_nonempty (r : Regime) :
    permitted r .adoptedIAS = true ∨ permitted r .nationalGAAP = true := by
  cases r <;> decide

/-- Arts. 4 and 5: a mandatory regime allows exactly one framework. -/
theorem mustIAS_exclusive : permitted .mustIAS .nationalGAAP = false := by decide

/-- Helper for Art. 9: the deferral never applies to financial years starting on or after
1 January 2007. -/
theorem deferral_expired (ms : MSOptions) (c : Company) (fy : Date) (h : deferredStart ≤ fy) :
    deferred ms c fy = false := by
  have h1 : deferredStart.toDays ≤ fy.toDays := h
  have h2 : ¬ fy < deferredStart := by
    intro h3
    have h4 : fy.toDays < deferredStart.toDays := h3
    omega
  simp [deferred, h2]

/-- Helper for Art. 9: if the deferral applies to a year, it applies to every earlier year. -/
theorem deferred_anti {ms : MSOptions} {c : Company} {fy fy' : Date} (h : fy ≤ fy')
    (hd : deferred ms c fy' = true) : deferred ms c fy = true := by
  unfold deferred at hd ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hd ⊢
  refine ⟨?_, hd.2⟩
  have h1 : fy.toDays ≤ fy'.toDays := h
  have h2 : fy'.toDays < deferredStart.toDays := hd.1
  show fy.toDays < deferredStart.toDays
  omega

/-- Art. 4 with Art. 9: once adopted standards are mandatory for a company's consolidated
accounts, they stay mandatory for every later financial year (facts unchanged). -/
theorem art4Applies_mono {ms : MSOptions} {c : Company} {fy fy' : Date} (h : fy ≤ fy')
    (ha : art4Applies ms c fy = true) : art4Applies ms c fy' = true := by
  unfold art4Applies at ha ⊢
  simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at ha ⊢
  refine ⟨⟨ha.1.1, ?_⟩, ?_⟩
  · have h1 : mandatoryStart.toDays ≤ fy.toDays := ha.1.2
    have h2 : fy.toDays ≤ fy'.toDays := h
    show mandatoryStart.toDays ≤ fy'.toDays
    omega
  · cases hd : deferred ms c fy' with
    | false => rfl
    | true =>
      have := deferred_anti h hd
      rw [this] at ha
      exact absurd ha.2 (by decide)

/-- Art. 4 after the Art. 9 transition: for financial years starting on or after
1 January 2007, a company governed by the law of a Member State and listed on an EU regulated
market at the balance sheet date must use adopted standards for its consolidated accounts,
whatever options its Member State took. -/
theorem listed_consolidated_mustIAS (ms : MSOptions) (c : Company) (fy : Date)
    (hgov : c.governedByMSLaw = true) (hl : c.admission.listed = true)
    (hfy : deferredStart ≤ fy) : regime ms c .consolidated fy = .mustIAS := by
  have hd := deferral_expired ms c fy hfy
  have h0 : mandatoryStart.toDays ≤ deferredStart.toDays := by decide
  have h1 : deferredStart.toDays ≤ fy.toDays := hfy
  have hm : mandatoryStart ≤ fy := show mandatoryStart.toDays ≤ fy.toDays by omega
  simp [regime, art4Applies, art4Company, hgov, hl, hd, hm]

/-- Art. 4: a listed parent can never use national GAAP for its consolidated accounts after
the transition, under any Member State options. -/
theorem listed_parent_no_national_gaap (ms : MSOptions) (c : Company) (fy : Date)
    (hgov : c.governedByMSLaw = true) (hl : c.admission.listed = true)
    (hfy : deferredStart ≤ fy) :
    permitted (regime ms c .consolidated fy) .nationalGAAP = false := by
  rw [listed_consolidated_mustIAS ms c fy hgov hl hfy]; decide

/-- Art. 5(b): for a company with no security admitted on an EU regulated market, the
consolidated accounts follow the Member State's choice alone. -/
theorem unlisted_consolidated (ms : MSOptions) (c : Company) (fy : Date)
    (hgov : c.governedByMSLaw = true) (hn : c.admission = .none) :
    regime ms c .consolidated fy = ofChoice ms.consolidatedOther := by
  simp [regime, art4Applies, art4Company, hgov, hn, Admission.listed]

/-- Art. 5(b): a Member State requirement makes adopted standards mandatory for non-listed
groups too. -/
theorem unlisted_required (ms : MSOptions) (c : Company) (fy : Date)
    (hgov : c.governedByMSLaw = true) (hn : c.admission = .none)
    (hr : ms.consolidatedOther = .require) : regime ms c .consolidated fy = .mustIAS := by
  rw [unlisted_consolidated ms c fy hgov hn, hr]; rfl

/-- Art. 4: a company not governed by the law of a Member State is outside the Regulation,
even if listed on an EU regulated market. -/
theorem third_country_outOfScope (ms : MSOptions) (c : Company) (a : Accounts) (fy : Date)
    (h : c.governedByMSLaw = false) : regime ms c a fy = .outOfScope := by
  cases a <;> simp [regime, h]

/-- Art. 4 does not reach annual accounts: their regime is the Art. 5(a) choice. -/
theorem listed_annual (ms : MSOptions) (c : Company) (fy : Date) (h : art4Company c = true) :
    regime ms c .annual fy = ofChoice ms.annualArt4 := by
  have hg : c.governedByMSLaw = true := by
    simp only [art4Company, Bool.and_eq_true] at h; exact h.1
  simp [regime, hg, h]

/-- Art. 8: a Member State taking no Art. 5 measure has nothing to notify. -/
theorem minimal_no_notification : mustNotify MSOptions.minimal = false := by decide

/-! ## Counterexamples and witnesses -/

/-- Art. 5(b): a non-listed group governed by the law of a Member State. -/
def unlistedGroup : Company := ⟨true, .none, false, none⟩

/-- Art. 5(b) counterexample: a non-listed group may use national GAAP for its consolidated
accounts in 2027 when its Member State exercises no option, so the listed-parent theorem
needs the admission hypothesis. -/
theorem unlisted_group_national_gaap :
    regime MSOptions.minimal unlistedGroup .consolidated ⟨2027, 1, 1⟩ = .nationalOnly ∧
      permitted (regime MSOptions.minimal unlistedGroup .consolidated ⟨2027, 1, 1⟩)
        .nationalGAAP = true := by
  decide

/-- Art. 9(a): a debt-only issuer. -/
def debtIssuer : Company := ⟨true, .debtOnly, false, none⟩

/-- Art. 9(a): a Member State using the debt-only deferral and no Art. 5 option. -/
def deferringState : MSOptions := { MSOptions.minimal with deferDebtOnly := true }

/-- Art. 9(a) witness: in the financial year 2006 the deferral allows national GAAP for a
debt-only issuer, so the theorem needs the 2007 hypothesis; from 2007 it does not. -/
theorem debt_issuer_deferral :
    regime deferringState debtIssuer .consolidated ⟨2006, 1, 1⟩ = .nationalOnly ∧
      regime deferringState debtIssuer .consolidated ⟨2007, 1, 1⟩ = .mustIAS := by
  decide

/-- Art. 9(b): a company that switched to US GAAP for a non-member State listing for the
financial year starting on the day of publication is not eligible (the start must be
strictly before publication). -/
theorem art9b_strict :
    Company.art9b ⟨true, .equity, true, some ⟨2002, 9, 11⟩⟩ = false ∧
      Company.art9b ⟨true, .equity, true, some ⟨2002, 1, 1⟩⟩ = true := by
  decide

/-! ## Link with the Accounting Directive (Directive 2013/34/EU) -/

/-- Art. 4 with Art. 2(1)(a) of Directive 2013/34/EU: a company referred to in Art. 4 is a
public-interest entity. -/
def isPIE (c : Company) : Bool := art4Company c

/-- Art. 4 with Art. 23(1) and (2) of Directive 2013/34/EU: a listed parent cannot rely on the
size exemptions from consolidation, whatever the size of its group. -/
theorem listed_parent_no_size_exemption (m : Bool) (g : EuLaw.Company.Accounting.GroupSize)
    (c : Company) (h : art4Company c = true) :
    EuLaw.Company.Accounting.consolidationExempt m g (isPIE c) = false := by
  simp [isPIE, h, EuLaw.Company.Accounting.consolidationExempt]

/-- Art. 4 with Art. 23(3) of Directive 2013/34/EU: a listed intermediate parent is not
exempt either. -/
theorem listed_intermediate_not_exempt (p : EuLaw.Company.Accounting.IntermediateParent)
    (h : p.listedPIE = true) : EuLaw.Company.Accounting.intermediateExempt p = false := by
  simp [EuLaw.Company.Accounting.intermediateExempt, h]

/-- Art. 4 with Art. 23 of Directive 2013/34/EU: from financial year 2007, a listed
parent has no size exemption and its consolidated accounts must follow adopted standards. -/
theorem listed_parent_full (ms : MSOptions) (m : Bool) (g : EuLaw.Company.Accounting.GroupSize)
    (c : Company) (fy : Date) (hgov : c.governedByMSLaw = true)
    (hl : c.admission.listed = true) (hfy : deferredStart ≤ fy) :
    EuLaw.Company.Accounting.consolidationExempt m g (isPIE c) = false ∧
      regime ms c .consolidated fy = .mustIAS := by
  have h : art4Company c = true := by simp [art4Company, hgov, hl]
  exact ⟨listed_parent_no_size_exemption m g c h, listed_consolidated_mustIAS ms c fy hgov hl hfy⟩

end EuLaw.Company.IASRegulation
