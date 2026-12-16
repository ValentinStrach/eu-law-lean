import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Equivalence of third-country accounting standards: Commission Regulation (EC)
No 1569/2007

Source: Commission Regulation (EC) No 1569/2007 of 21 December 2007 establishing a
mechanism for the determination of equivalence of accounting standards applied by third
country issuers of securities pursuant to Directives 2003/71/EC and 2004/109/EC of the
European Parliament and of the Council, OJ L 340, 22.12.2007, p. 66, ELI
<http://data.europa.eu/eli/reg/2007/1569/oj>, consolidated version
02007R1569-20150101 (Regulation 2015/1905 removing the transitional period after its
expiry), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the conditions under which third-country Generally Accepted Accounting
  Principles may be considered equivalent to IFRS (Regulation 1606/2002).
* Art. 2: equivalence where the statements enable investors to make a similar assessment
  of the issuer and so are likely to make the same acquisition, retention or disposal
  decisions.
* Art. 3: the mechanism: a decision on the Commission's initiative, on a Member State
  authority's application or on a third-country accounting or market authority's
  application, made public.
* Art. 4 (before its 2015 deletion): the acceptance of third-country statements for a
  transitional period starting after 31 December 2008 and expiring no later than
  31 March 2016, on a public commitment either to converge (with an effectively
  implemented programme) or to adopt IFRS before that date; the decision by the
  comitology procedure of Arts. 24 of Directive 2003/71/EC and 27(2) of Directive
  2004/109/EC; regular review reported to the Parliament; amendment where the conditions
  are no longer met; ESMA consulted first.
* Art. 5: entry into force on the third day following publication (OJ of
  22 December 2007, so 25 December 2007).

Assumptions: none. Not modelled: the comitology content of the two referred articles.
-/

namespace EuLaw.Finance.AccountingEquivalence

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Equivalence (Arts. 1 and 2) -/

/-- Art. 2: equivalence is assessed by the similarity of the investors' assessment, so of
    their decisions. -/
def equivalent (sameAssessment : Bool) : Bool := sameAssessment

/-- Art. 2: a similar assessment makes the standards equivalent. -/
theorem equivalent_similar : equivalent true = true := rfl

/-- Art. 2: a different assessment does not. -/
theorem not_equivalent_different : equivalent false = false := rfl

/-- Art. 2: the decision types compared, acquisition, retention and disposal. -/
def decisionTypes : List String := ["acquisition", "retention", "disposal"]

/-- Art. 2: three decision types. -/
theorem decision_count : decisionTypes.length = 3 := rfl

/-! ## The mechanism (Art. 3) -/

/-- Art. 3: who may set the mechanism in motion. -/
inductive Initiator where
  /-- The Commission itself. -/
  | commission
  /-- The competent authority of a Member State. -/
  | memberStateAuthority
  /-- The accounting or market supervision authority of a third country. -/
  | thirdCountryAuthority
  deriving DecidableEq, Repr

/-- Art. 3: three initiators. -/
def initiators : List Initiator := [.commission, .memberStateAuthority, .thirdCountryAuthority]

/-- Art. 3: three. -/
theorem initiator_count : initiators.length = 3 := rfl

/-- Art. 3: a determination is made public. -/
def determinationPublic (isEquivalenceDetermination : Bool) : Bool := isEquivalenceDetermination

/-- Art. 3: an equivalence determination must be public. -/
theorem public_determination : determinationPublic true = true := rfl

/-! ## The transitional period (Art. 4, before its 2015 deletion) -/

/-- Art. 4(1): the transitional period starts after 31 December 2008. -/
def transitionalStart : Date := ⟨2008, 12, 31⟩

/-- Art. 4(1): and expires no later than 31 March 2016. -/
def transitionalEnd : Date := ⟨2016, 3, 31⟩

/-- Art. 4(1): whether a day falls in the transitional period. -/
def inTransitional (d : Date) : Bool :=
  decide (transitionalStart.toDays < d.toDays) && decide (d.toDays ≤ transitionalEnd.toDays)

/-- Art. 4(1): 31 December 2008 is not inside (the period starts after it). -/
theorem before_start : inTransitional ⟨2008, 12, 31⟩ = false := by decide

/-- Art. 4(1): 1 January 2009 is inside. -/
theorem at_start : inTransitional ⟨2009, 1, 1⟩ = true := by decide

/-- Art. 4(1): the last day of the period is 31 March 2016. -/
theorem at_end : inTransitional ⟨2016, 3, 31⟩ = true := by decide

/-- Art. 4(1): 1 April 2016 is outside. -/
theorem after_end : inTransitional ⟨2016, 4, 1⟩ = false := by decide

/-- Art. 4(1): the period spans more than seven years. -/
theorem span_years : 2555 ≤ transitionalEnd.toDays - transitionalStart.toDays := by decide

/-- Art. 4(1): acceptance rests on either a convergence commitment or an adoption
    commitment. -/
def accepted (convergenceCommitment adoptionCommitment : Bool) : Bool :=
  convergenceCommitment || adoptionCommitment

/-- Art. 4(1): with neither commitment, no acceptance. -/
theorem neither_no_acceptance : accepted false false = false := rfl

/-- Art. 4(1): convergence alone suffices. -/
theorem convergence_suffices : accepted true false = true := rfl

/-- Art. 4(1): adoption alone suffices. -/
theorem adoption_suffices : accepted false true = true := rfl

/-- Art. 4(4): a failure of the conditions leads to amending the decision. -/
def amendRequired (conditionsMet : Bool) : Bool := !conditionsMet

/-- Art. 4(4): conditions met, no amendment. -/
theorem no_amendment : amendRequired true = false := rfl

/-- Art. 4(4): conditions failed, amendment. -/
theorem amendment : amendRequired false = true := rfl

/-- Art. 4(5): ESMA is consulted first. -/
def esmaConsulted : Bool := true

/-! ## Entry into force (Art. 5) -/

/-- Art. 5: publication in the Official Journal on 22 December 2007. -/
def published : Date := ⟨2007, 12, 22⟩

/-- Art. 5: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 5: the Regulation entered into force on 25 December 2007. -/
theorem entry_eq : entryDate = ⟨2007, 12, 25⟩ := by decide

end EuLaw.Finance.AccountingEquivalence
