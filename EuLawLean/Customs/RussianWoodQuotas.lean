import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Allocation of the tariff-rate quotas for Russian wood exports:
Regulation (EU) No 1217/2012

Source: Regulation (EU) No 1217/2012 of the European Parliament and of the Council of
12 December 2012 on the allocation of tariff-rate quotas applying to exports of wood from
the Russian Federation to the European Union, OJ L 351, 20.12.2012, p. 34, ELI
<http://data.europa.eu/eli/reg/2012/1217/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the Commission adopts implementing acts on the method of allocating quota
  authorisations (Art. 5(2) of the Protocol) and on the management of the quantities
  allocated to exports to the Union, under the examination procedure, maintaining the
  legal effects of the transitional measures of Implementing Regulation 498/2012.
* Art. 2: the Wood Committee of Art. 5 of Decision 2012/105/EU, a committee under
  Regulation 182/2011, may examine any matter raised by the Commission or requested by a
  Member State; the examination procedure of Art. 5 of Regulation 182/2011 applies.
* Art. 3: entry into force on the day of publication: published on 20 December 2012.

Assumptions: none. Not modelled: the Agreement and the Protocol themselves and the
detailed allocation rules, left to the implementing acts.
-/

namespace EuLaw.Customs.RussianWoodQuotas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Implementing powers (Art. 1) -/

/-- The Protocol article on the allocation method. -/
def allocationProvision : String := "Article 5(2) of the Protocol"

/-- As stated. -/
theorem allocation_eq : allocationProvision = "Article 5(2) of the Protocol" := rfl

/-- The legal effects of the transitional measures are maintained (Art. 1(2)). -/
inductive TransitionalEffect where
  | preserved
  | repealed
  deriving DecidableEq, Repr

/-- Implementing acts preserve them. -/
def implementingEffect : TransitionalEffect := .preserved

/-- They are not repealed. -/
theorem not_repealed : implementingEffect ≠ .repealed := by decide

/-! ## The Wood Committee (Art. 2) -/

/-- The committee may examine a matter raised by the Commission or requested by a Member
    State. -/
def mayExamine (raisedByCommission requestedByMemberState : Bool) : Bool :=
  raisedByCommission || requestedByMemberState

/-- Raised by the Commission, examined. -/
theorem commission_route : mayExamine true false = true := rfl

/-- Requested by a Member State, examined. -/
theorem member_state_route : mayExamine false true = true := rfl

/-- Neither, not examined. -/
theorem no_route : mayExamine false false = false := rfl

/-- The examination procedure of Art. 5 of Regulation 182/2011. -/
def examinationProvision : String := "Article 5 of Regulation (EU) No 182/2011"

/-- As stated. -/
theorem examination_eq : examinationProvision = "Article 5 of Regulation (EU) No 182/2011" :=
  rfl

/-! ## Entry into force (Art. 3) -/

/-- Published on 20 December 2012 (OJ L 351). -/
def publishedOn : Date := ⟨2012, 12, 20⟩

/-- Art. 3: entry on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The entry is the publication day. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- Which is 20 December 2012. -/
theorem inForceOn_eq : inForceOn = ⟨2012, 12, 20⟩ := rfl

end EuLaw.Customs.RussianWoodQuotas
