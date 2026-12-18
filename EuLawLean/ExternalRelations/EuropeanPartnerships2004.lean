import EuLawLean.Time.Reg1182_71

/-!
# Council Regulation (EC) No 533/2004: European Partnerships

Source: Council Regulation (EC) No 533/2004 of 22 March 2004 on the establishment of European
partnerships in the framework of the stabilisation and association process, OJ L 86,
24.3.2004, p. 1, <https://eur-lex.europa.eu/eli/reg/2004/533/oj>, consolidated version
02004R0533-20080318, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02004R0533-20080318>) on 18 December 2026.

Checked figures and rules:
* Art. 1: European Partnerships for Albania, Bosnia and Herzegovina, Montenegro and Serbia
  including Kosovo as defined by UN Security Council Resolution 1244, a framework covering
  priorities and progress in the stabilisation and association process, including regional
  cooperation.
* Art. 1a (inserted later): Accession Partnerships for Croatia and the former Yugoslav Republic
  of Macedonia, under the Copenhagen criteria.
* Art. 2: the Council decides on the principles, priorities and conditions of the partnerships,
  and on subsequent adjustments.
* Art. 3: entry into force on the third day following publication.

Assumptions and readings:
* The partners are modelled as a list; Kosovo being part of Serbia is recorded as the absence of
  a separate entry.
* The third-day period is a Regulation (EEC, Euratom) No 1182/71 period; the OJ of 24 March 2004
  being a Wednesday, it ends on Monday 29 March 2004 (the third day being a Saturday).
-/

namespace EuLaw.ExternalRelations.EuropeanPartnerships2004

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1 and Art. 1a: the partners -/

/-- Art. 1: the partners of the European Partnerships.
-/
def europeanPartners : List String :=
  ["Albania", "Bosnia and Herzegovina", "Montenegro", "Serbia"]

theorem europeanPartners_count : europeanPartners.length = 4 := rfl

theorem europeanPartners_distinct : europeanPartners.eraseDups.length = 4 := by decide

/-- Art. 1: Serbia is a partner, and Kosovo is included in it rather than listed apart.
-/
theorem serbia_partner : "Serbia" ∈ europeanPartners := by decide

theorem kosovo_not_separate : "Kosovo" ∉ europeanPartners := by decide

/-- Art. 1a: the two countries with Accession Partnerships.
-/
def accessionPartners : List String :=
  ["Croatia", "former Yugoslav Republic of Macedonia"]

theorem accessionPartners_count : accessionPartners.length = 2 := rfl

theorem accessionPartners_distinct : accessionPartners.eraseDups.length = 2 := by decide

/-- The two lists share no country.
-/
theorem no_overlap :
    europeanPartners.all (fun p => !accessionPartners.contains p) = true := by
  decide

/-- Six countries are covered in all.
-/
theorem total_countries : (europeanPartners ++ accessionPartners).length = 6 := rfl

/-! ## Art. 2: the elements of the Council decision -/

/-- Art. 2: the three elements.
-/
inductive PartnershipElement where
  | principles
  | priorities
  | conditions
  deriving DecidableEq, Repr

/-- Art. 2: the three elements.
-/
def partnershipElements : List PartnershipElement :=
  [.principles, .priorities, .conditions]

theorem partnershipElements_count : partnershipElements.length = 3 := rfl

theorem partnershipElements_distinct : partnershipElements.eraseDups.length = 3 := by decide

/-! ## Art. 3: entry into force -/

/-- Publication date, from the OJ reference ("L 086, 24/03/2004"). -/
def publicationDate : Date := ⟨2004, 3, 24⟩

/-- Art. 3: the third-day period.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 3)

/-- Art. 3: the period never ends before the third day.
-/
theorem entry_not_before_third_day : publicationDate.toDays + 3 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 3

/-- Art. 3: the period ends on Monday 29 March 2004, the third day being a Saturday.
-/
theorem entry_is_monday : entryDay = (⟨2004, 3, 29⟩ : Date).toDays := by
  decide

/-- Adoption date, from the title ("22 March 2004"). -/
def adoptionDate : Date := ⟨2004, 3, 22⟩

/-- Art. 3: entry into force comes after adoption.
-/
theorem entry_after_adoption : adoptionDate.toDays < entryDay := by
  decide

end EuLaw.ExternalRelations.EuropeanPartnerships2004
