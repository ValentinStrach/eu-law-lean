import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Exercise of the Union's rights under the EU-UK agreements: Regulation (EU) 2023/657

Source: Regulation (EU) 2023/657 of the European Parliament and of the Council of 15 March 2023
laying down rules for the exercise of the Union's rights in the implementation and enforcement
of the Agreement on the withdrawal of the United Kingdom of Great Britain and Northern
Ireland from the European Union and the European Atomic Energy Community and of the Trade and
Cooperation Agreement, OJ L 83, 22.3.2023, p. 1, CELEX 32023R0657, ELI
<https://eur-lex.europa.eu/eli/reg/2023/657/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32023R0657).

Checked figures and rules:
* Art. 1: the rules for exercising the Union's rights under the Withdrawal Agreement, the
  Trade and Cooperation Agreement (TCA) and supplementing agreements, for fifteen measures
  (a) to (o), from the temporary suspension of preferential treatment (Art. 34 TCA) to the
  safeguard and rebalancing measures of the Northern Ireland Protocol.
* Art. 2: the Commission adopts the measures by implementing acts, except the fisheries
  suspension of access to Union waters, which the Council decides under Art. 43(3) TFEU; the
  measures are proportionate and effective in inducing compliance; the Commission may amend,
  suspend or repeal; a Member State request is answered or explained to the Council; after
  more than one year of rebalancing measures, a Member State may request the review clause
  of Art. 411 TCA; the examination procedure and the urgency procedure.
* Art. 3: the UK Committee, with Art. 5 of Regulation 182/2011 (examination) and Art. 8 with
  Art. 5 (urgency); the European Parliament and the Council may exercise their powers.
* Art. 4: continuous information of the Council and immediate and full information of the
  European Parliament.
* Art. 5: the Regulation applies notwithstanding other Union law on the same subject; the
  annual reports on the TCA include complaints and measures adopted under Art. 2.
* Art. 6: a review report by 12 April 2026.
* Art. 7: entry into force on the twentieth day following publication (OJ of 22 March 2023,
  so 11 April 2023).

Assumptions:
* The measures, changes and committees are counted or Booleans.
* Dates are calendar days, durations in months.
* The two agreements are treated together.

Not modelled: the individual measures' contents and the agreements themselves.
-/

namespace EuLaw.ExternalRelations.UKAgreementRights

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the measures covered -/

/-- Art. 1(2): the measures covered by the Regulation, (a) to (o). -/
def coveredMeasures : List String :=
  ["suspension of preferential treatment", "remedial measures and suspension",
    "rebalancing measures and countermeasures", "air carrier authorisations",
    "suspension of acceptance obligations", "remedial measures (aviation)",
    "compensatory measures", "remedial measures (energy)",
    "suspension or termination of Protocol I", "temporary compensation or suspension",
    "safeguard and rebalancing measures", "measures where adjudication is not possible",
    "suspension under the Withdrawal Agreement", "remedial measures (Northern Ireland)",
    "safeguard and rebalancing measures (Northern Ireland)"]

/-- Art. 1(2): fifteen measures. -/
theorem measure_count : coveredMeasures.length = 15 := rfl

/-! ## Art. 2: exercise of the rights -/

/-- Art. 2(2): the measures are proportionate and effective in inducing compliance. -/
def measureValid (proportionate effective : Bool) : Bool := proportionate && effective

/-- Art. 2(2): both are necessary. -/
theorem both_needed : measureValid true false = false := rfl

/-- Art. 2(3): the Commission may amend, suspend or repeal a measure. -/
inductive MeasureChange where
  | amend
  | suspend
  | repeal
  deriving DecidableEq, Repr

/-- Art. 2(3): three changes. -/
def measureChanges : List MeasureChange := [.amend, .suspend, .repeal]

/-- Art. 2(3): three changes. -/
theorem change_count : measureChanges.length = 3 := rfl

/-- Art. 2(4): a Member State request is answered positively or explained to the Council. -/
def requestHandled (respondedPositively informsCouncil : Bool) : Bool :=
  respondedPositively || informsCouncil

/-- Art. 2(4): a negative response requires information to the Council. -/
theorem council_informed : requestHandled false false = false := rfl

/-- Art. 2(5): the review clause may be requested after more than one year of rebalancing measures, in months. -/
def reviewRequestable (months : Nat) : Bool := decide (12 < months)

/-- Art. 2(5): after exactly twelve months, not yet. -/
theorem at_twelve_months : reviewRequestable 12 = false := rfl

/-- Art. 2(5): after thirteen, yes. -/
theorem at_thirteen_months : reviewRequestable 13 = true := rfl

/-- Art. 2(1): the fisheries suspension of access to Union waters is excluded from the Commission's power. -/
def commissionCompetence (fisheriesAccess : Bool) : Bool := !fisheriesAccess

/-- Art. 2(1): the Commission does not decide the fisheries suspension. -/
theorem fisheries_council : commissionCompetence true = false := rfl

/-- Art. 2(8): the Council decides it under Art. 43(3) TFEU. -/
def councilDecides (isCouncil : Bool) : Bool := isCouncil

/-! ## Art. 3: committee -/

/-- Art. 3(2): the examination procedure. -/
def examination (examinationProcedure : Bool) : Bool := examinationProcedure

/-- Art. 3(3): the urgency procedure. -/
def urgency (urgencyProcedure : Bool) : Bool := urgencyProcedure

/-- Art. 3(4): the European Parliament and the Council may exercise their powers. -/
def institutionsMayAct (mayAct : Bool) : Bool := mayAct

/-! ## Art. 4: information -/

/-- Art. 4(1): the Council is kept continuously informed. -/
def councilInformed (informed : Bool) : Bool := informed

/-- Art. 4(2): the European Parliament is kept immediately and fully informed. -/
def parliamentInformed (informed : Bool) : Bool := informed

/-! ## Art. 6: review -/

/-- Art. 6: the review report deadline. -/
def reviewDeadline : Date := ⟨2026, 4, 12⟩

/-! ## Art. 7: entry into force -/

/-- Publication in the Official Journal (OJ L 83, 22.3.2023, p. 1). -/
def published : Date := ⟨2023, 3, 22⟩

/-- Art. 7: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 7: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 7: entry into force on 11 April 2023. -/
theorem inForce_day : inForce.toDays = (⟨2023, 4, 11⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 6: the review comes after entry into force. -/
theorem review_after_entry : inForce.toDays < reviewDeadline.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.ExternalRelations.UKAgreementRights
