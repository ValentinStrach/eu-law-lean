import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Temporary trade-liberalisation measures for Armenia: Regulation (EU) 2026/2269

Source: Regulation (EU) 2026/2269 of the European Parliament and of the Council of 7 October
2026 on temporary trade-liberalisation measures applicable to certain products originating in
the Republic of Armenia, OJ L, 2026/2269, 9.10.2026, CELEX 32026R2269, ELI
<https://eur-lex.europa.eu/eli/reg/2026/2269/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32026R2269). Adopted under Art. 207(2)
TFEU, in the framework of the Comprehensive and Enhanced Partnership Agreement (Regulation
2018/104 and the agreement 2018/104).

Checked figures and rules:
* Art. 1: the products of Annex I are exempted from ad valorem duties, those of Annex II
  within Union tariff quotas; the quotas are managed under Arts. 49 to 54 of Implementing
  Regulation 2015/2447.
* Art. 2: the four conditions: (a) compliance with the rules of origin of Delegated
  Regulation 2015/2446 and Implementing Regulation 2015/2447; (b) close administrative
  cooperation; (c) no new duties or restrictions by Armenia, unless duly justified and
  notified; (d) respect for democratic principles, the rule of law, human rights and
  counter-proliferation, per Arts. 2 and 9 of the Partnership Agreement; an invoice
  declaration by a REX-registered exporter.
* Art. 3: suspension by implementing act on sufficient evidence, under the examination
  procedure; a Member State's request on condition (c) gets a reasoned opinion within four
  months.
* Art. 4: safeguard measures where imports adversely affect the market, under the
  examination procedure; the assessment within four months; the factors (a) and (b); a
  provisional measure on a Member State request in critical circumstances, adopted within
  21 days and lasting at most 120 days (advisory procedure); a notice with at most 10 days
  for views.
* Art. 5: the Customs Code Committee for Art. 3(1) and the Committee on Safeguards for
  Art. 4(1); the examination procedure (Art. 5 of Regulation 182/2011) and the advisory one
  (Art. 4).
* Art. 6: reporting in the Partnership Committee in trade configuration.
* Art. 7: entry into force on the day following publication (OJ of 9 October 2026, so
  10 October 2026), application until 11 October 2028.

Assumptions:
* The product Annexes are not modelled: a product is treated as listed in Annex I, II or
  neither.
* Days are calendar days and months calendar months.
* The conditions and the market factors are Booleans.

Not modelled: the product lists of Annexes I and II.
-/

namespace EuLaw.Trade.ArmeniaTradeMeasures

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the measures -/

/-- Art. 1(1): the two kinds of measure. -/
inductive MeasureKind where
  | fullExemption
  | quotaExemption
  deriving DecidableEq, Repr

/-- Art. 1(1): which Annex each kind concerns. -/
def concernsAnnex : MeasureKind → Nat
  | .fullExemption => 1
  | .quotaExemption => 2

/-- Art. 1(1): a product is admitted for a measure if it is listed in the right Annex. -/
def admitted (kind : MeasureKind) (annexI annexII : Bool) : Bool :=
  match kind with
  | .fullExemption => annexI
  | .quotaExemption => annexII

/-- Art. 1(1)(a): the Annex I product is duty-exempt. -/
theorem annexI_exempt : admitted .fullExemption true false = true := rfl

/-- Art. 1(1)(a): an Annex II product is not exempt from ad valorem duties. -/
theorem annexII_not_exempt : admitted .fullExemption false true = false := rfl

/-- Art. 1(1)(b): the Annex II product is admitted within the quota. -/
theorem annexII_quota : admitted .quotaExemption false true = true := rfl

/-- Art. 1(2): the quotas are managed by the Commission. -/
def quotaManaged (byCommission : Bool) : Bool := byCommission

/-! ## Art. 2: conditions -/

/-- Art. 2: the four conditions, (a) to (d). -/
def conditions : List String :=
  ["rules of origin", "administrative cooperation", "no new Armenian trade barriers",
    "democratic principles and non-proliferation"]

/-- Art. 2: four conditions. -/
theorem condition_count : conditions.length = 4 := rfl

/-- Art. 2: all four conditions are needed. -/
def entitled (origin adminCooperation noNewDuties democraticPrinciples : Bool) : Bool :=
  origin && adminCooperation && noNewDuties && democraticPrinciples

/-- Art. 2: without origin compliance, no entitlement. -/
theorem no_entitlement_without_origin : entitled false true true true = false := rfl

/-- Art. 2: without administrative cooperation, no entitlement. -/
theorem no_entitlement_without_cooperation : entitled true false true true = false := rfl

/-- Art. 2: with all four, entitlement. -/
theorem entitled_all : entitled true true true true = true := rfl

/-- Art. 2: a REX-registered exporter may make the invoice declaration. -/
def invoiceDeclaration (rexRegistered : Bool) : Bool := rexRegistered

/-! ## Art. 3: suspension -/

/-- Art. 3(1): suspension needs sufficient evidence of non-compliance. -/
def maySuspend (sufficientEvidence : Bool) : Bool := sufficientEvidence

/-- Art. 3(1): without evidence, no suspension. -/
theorem no_suspension_without_evidence : maySuspend false = false := rfl

/-- Art. 3(2): the reasoned opinion on a Member State's request within four months. -/
def opinionDeadline (request : Date) : Date := request.addMonths 4

/-- Art. 3(2): four months after the request. -/
theorem opinion_deadline (d : Date) : opinionDeadline d = d.addMonths 4 := rfl

/-! ## Art. 4: safeguards -/

/-- Art. 4(1): a measure is imposed only on adverse effects on the market. -/
def adverseEffect (importsAdverse : Bool) : Bool := importsAdverse

/-- Art. 4(2): the assessment is concluded within four months. -/
def assessmentMonths : Nat := 4

/-- Art. 4(4): the days to adopt a provisional measure after the request. -/
def adoptionDays : Nat := 21

/-- Art. 4(4): the maximum duration of a provisional measure. -/
def provisionalDays : Nat := 120

/-- Art. 4(4): the adoption period is shorter than the measure's duration. -/
theorem adoption_shorter : adoptionDays < provisionalDays := by decide

/-- Art. 4(4): a provisional measure needs both a Member State request and critical
    circumstances. -/
def provisionalAllowed (requested criticalCircumstances : Bool) : Bool :=
  requested && criticalCircumstances

/-- Art. 4(4): both are needed. -/
theorem provisional_needs_both : provisionalAllowed true false = false := rfl

/-- Art. 4(5): interested parties may submit views within 10 days of the notice. -/
def viewsOpen (days : Nat) : Bool := decide (days ≤ 10)

/-- Art. 4(5): at 10 days, still open. -/
theorem views_at_10 : viewsOpen 10 = true := rfl

/-- Art. 4(5): at 11 days, closed. -/
theorem views_at_11 : viewsOpen 11 = false := rfl

/-- Art. 4(3): the assessment factors (a) and (b). -/
def assessmentFactors : List String :=
  ["increase in imports", "effect on production and prices"]

/-- Art. 4(3): two factors. -/
theorem factor_count : assessmentFactors.length = 2 := rfl

/-! ## Art. 5: committees -/

/-- The two committees. -/
inductive Committee where
  | customsCode
  | safeguards
  deriving DecidableEq, Repr

/-- Art. 5(1) and (2): the committee of each article. -/
def committeeFor : Nat → Option Committee
  | 3 => some .customsCode
  | 4 => some .safeguards
  | _ => none

/-- Art. 5: the two committees are distinct. -/
theorem committees_distinct : committeeFor 3 ≠ committeeFor 4 := by decide

/-- Art. 5(3): the examination procedure. -/
def examination (procedure : Bool) : Bool := procedure

/-- Art. 5(4): the advisory procedure. -/
def advisory (procedure : Bool) : Bool := procedure

/-! ## Art. 6: reporting -/

/-- Art. 6: reporting in the Partnership Committee. -/
def reports (partnershipCommittee : Bool) : Bool := partnershipCommittee

/-- Art. 6: the report is made there. -/
theorem reports_in_committee : reports true = true := rfl

/-! ## Art. 7: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2026/2269, 9.10.2026). -/
def published : Date := ⟨2026, 10, 9⟩

/-- Art. 7: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 7: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 7: entry into force on 10 October 2026. -/
theorem inForce_day : inForce.toDays = (⟨2026, 10, 10⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 7: the end of application, 11 October 2028. -/
def appliesUntil : Date := ⟨2028, 10, 11⟩

/-- Art. 7: the end of application comes after entry into force. -/
theorem application_after_entry : inForce.toDays < appliesUntil.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Trade.ArmeniaTradeMeasures
