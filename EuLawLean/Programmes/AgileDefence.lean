import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Programme for agile and rapid defence innovation: Regulation (EU) 2026/2387

Source: Regulation (EU) 2026/2387 of the European Parliament and of the Council of 21 October
2026 on establishing the Programme for agile and rapid defence innovation (AGILE) and
amending Regulations (EU) 2024/795 and (EU) 2026/467, OJ L, 2026/2387, 3.11.2026, CELEX
32026R2387, ELI <https://eur-lex.europa.eu/eli/reg/2026/2387/oj>, retrieved from CELLAR on
16 December 2026 (never consolidated; the CELEX text carries version 32026R2387).

Checked figures and rules:
* Art. 1: the Programme runs from 1 January 2027 to 31 December 2027, with its objectives,
  budget, forms of funding and rules.
* Art. 2: ten definitions (legal entity, control, defence product, emerging and disruptive
  defence product, executive management structure, results, SMEs, background information,
  and others).
* Art. 3: the general objective (SME innovation for emerging and disruptive defence
  products, EDTIB competitiveness, reduced strategic dependencies) and two specific
  objectives (accelerate innovation cycles, increase uptake).
* Art. 4: an indicative envelope of EUR 115 000 000 in current prices for 2027, multi-year
  commitments, appropriations beyond 2027 and technical and administrative assistance.
* Art. 5: amounts of additional resources.
* Art. 6: alternative, combined and cumulative funding in synergy with other programmes.
* Arts. 7 and 10: associated third countries and their participation.
* Art. 8: implementation under Regulation 2024/2509, direct or indirect management.
* Art. 9: eligibility criteria.
* Art. 11: award criteria in the work programme.
* Art. 12: selection and award procedure.
* Art. 13: inducement intervention, a form of award procedure.
* Art. 14: financing up to 100 % of the eligible costs.
* Art. 15: ownership of results, free of control by non-associated third countries, Member
  States' export policies respected, technology transfers under Directive 2009/43/EC and
  Regulation 2021/821, and transfers to non-associated third countries within three years
  of the final payment subject to prior notification and approval.
* Art. 16: security of supply.
* Art. 17: the committee (Regulation 182/2011), with the EEAS and the EDA.
* Art. 18: the relationship with Directive 2009/81/EC.
* Arts. 19 and 20: amendments to Regulations 2024/795 and 2026/467.
* Art. 21: the rules on classified information.
* Art. 22: audits.
* Art. 23: information, communication and publicity.
* Art. 24: monitoring, evaluation and review, with a report by 1 July 2028 including six
  items (SME participation, geographical distribution, thematic distribution, expenditure by
  type, effectiveness of award procedures, uptake).
* Art. 25: entry into force on the day following publication (OJ of 3 November 2026, so
  4 November 2026).

Assumptions:
* Amounts are in euro, the Programme period in dates.
* The conditions (eligibility, third-country association, security of supply) are Booleans.
* The 100 % funding rate is a percentage in whole numbers.

Not modelled: the Annexes and the work programme.
-/

namespace EuLaw.Programmes.AgileDefence

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Programme period -/

/-- Art. 1: the first day of the Programme. -/
def programmeStart : Date := ⟨2027, 1, 1⟩

/-- Art. 1: the last day of the Programme. -/
def programmeEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 1: the Programme lasts one year, the day after its end being the first anniversary of its start. -/
theorem one_year :
    programmeStart.toDays < programmeEnd.toDays ∧
      programmeEnd.toDays + 1 = (⟨2028, 1, 1⟩ : Date).toDays := by
  decide

/-! ## Art. 2: definitions -/

/-- Art. 2: the number of definitions. -/
def definitionCount : Nat := 10

/-- Art. 2: ten definitions. -/
theorem ten_definitions : definitionCount = 10 := rfl

/-- Art. 2(4): an emerging defence product both transforms defence affairs radically and is
    exploitable at the end of the action. -/
def emergingProduct (radicalTransform exploitableByEnd : Bool) : Bool :=
  radicalTransform && exploitableByEnd

/-- Art. 2(4): both characteristics are needed. -/
theorem emerging_needs_both : emergingProduct true false = false := rfl

/-! ## Art. 3: objectives -/

/-- Art. 3(2): the two specific objectives. -/
def specificObjectives : List String :=
  ["accelerate the innovation cycles of SMEs", "increase the uptake of their products"]

/-- Art. 3(2): two specific objectives. -/
theorem specific_count : specificObjectives.length = 2 := rfl

/-! ## Arts. 4 and 5: budget -/

/-- Art. 4(1): the indicative envelope, in euro. -/
def envelope : Nat := 115000000

/-- Art. 4(1): the envelope is positive. -/
theorem envelope_positive : 0 < envelope := by decide

/-- Art. 4(1): an allocation is within the envelope. -/
def withinEnvelope (allocated : Nat) : Bool := decide (allocated ≤ envelope)

/-- Art. 4(1): exactly the envelope is allowed. -/
theorem at_envelope : withinEnvelope 115000000 = true := rfl

/-- Art. 4(1): above it is not. -/
theorem above_envelope : withinEnvelope 115000001 = false := rfl

/-- Art. 5: additional resources add to the envelope. -/
def totalResources (additional : Nat) : Nat := envelope + additional

/-- Art. 5: the total is never below the envelope. -/
theorem resources_not_below (a : Nat) : envelope ≤ totalResources a := Nat.le_add_right _ _

/-! ## Art. 6: combined and cumulative funding -/

/-- Art. 6(1): a contribution from another Union programme is possible if the same costs are not covered twice. -/
def mayCombine (sameCostsCovered : Bool) : Bool := !sameCostsCovered

/-- Art. 6(1): double financing of the same costs is not allowed. -/
theorem no_double_financing : mayCombine true = false := rfl

/-- Art. 6(1): with distinct costs, the combination is allowed. -/
theorem combination_allowed : mayCombine false = true := rfl

/-! ## Arts. 7 to 13: participation and procedure -/

/-- Art. 7(1): an associated third country may take part. -/
def associated (isAssociated : Bool) : Bool := isAssociated

/-- Art. 8(1): direct management, or indirect with the entities of Regulation 2024/2509. -/
def directManagement (indirect : Bool) : Bool := !indirect

/-- Art. 9(1): eligible entities are established in the Union or an associated country. -/
def eligible (establishedInUnionOrAssociated : Bool) : Bool := establishedInUnionOrAssociated

/-- Art. 12: award requires eligibility and the award criteria met. -/
def awarded (eligibleEntity criteriaMet : Bool) : Bool := eligibleEntity && criteriaMet

/-- Art. 12: both are necessary. -/
theorem award_needs_both : awarded true false = false := rfl

/-! ## Art. 14: funding rate -/

/-- Art. 14: up to 100 % of the eligible costs. -/
def fundingRateOk (ratePercent : Nat) : Bool := decide (ratePercent ≤ 100)

/-- Art. 14: 100 % is allowed. -/
theorem rate_at_100 : fundingRateOk 100 = true := rfl

/-- Art. 14: above 100 % is not. -/
theorem rate_above : fundingRateOk 101 = false := rfl

/-! ## Art. 15: ownership of results -/

/-- Art. 15(1): no control or restriction by a non-associated third country. -/
def thirdCountryControlAllowed (nonAssociated : Bool) : Bool := !nonAssociated

/-- Art. 15(1): a non-associated control is not allowed. -/
theorem non_associated_control_refused : thirdCountryControlAllowed true = false := rfl

/-- Art. 15(4): a transfer to a non-associated third country within three years of the final payment needs notification and approval. -/
def notificationRequired (yearsSinceFinalPayment : Nat) : Bool :=
  decide (yearsSinceFinalPayment ≤ 3)

/-- Art. 15(4): at three years, required. -/
theorem notification_at_3 : notificationRequired 3 = true := rfl

/-- Art. 15(4): at four years, not. -/
theorem notification_at_4 : notificationRequired 4 = false := rfl

/-! ## Arts. 16 to 18: security of supply, committee, procurement -/

/-- Art. 16: security of supply for the defence supply chains. -/
def supplySecure (establishedInUnion : Bool) : Bool := establishedInUnion

/-- Art. 17(2): the European External Action Service and the European Defence Agency, as observers. -/
def votingMember (observer : Bool) : Bool := !observer

/-- Art. 17(2): an observer does not vote. -/
theorem observer_not_voting : votingMember true = false := rfl

/-- Art. 18: defence procurement contracts follow Directive 2009/81/EC. -/
def directiveApplies (isDefenceProcurement : Bool) : Bool := isDefenceProcurement

/-! ## Arts. 19 to 23: amendments, classified information, audits, publicity -/

/-- Art. 19 and 20: the amending acts, each with an article. -/
def amendedArticles : List Nat := [19, 20]

/-- Art. 19 and 20: two amending articles. -/
theorem amended_count : amendedArticles.length = 2 := rfl

/-- Art. 21(1): the Member State where the recipient is established assesses the sensitive nature. -/
def assessesSensitive (isMemberState : Bool) : Bool := isMemberState

/-- Art. 22: audits of the Union contribution. -/
def auditNeeded (unionContribution : Bool) : Bool := unionContribution

/-- Art. 23(1): the recipients acknowledge the Union funding. -/
def acknowledgesFunding (acknowledged : Bool) : Bool := acknowledged

/-- Art. 23(1): without the acknowledgement, non-compliant. -/
theorem acknowledgement_required : acknowledgesFunding false = false := rfl

/-! ## Art. 24: monitoring -/

/-- Art. 24(3): the evaluation report deadline. -/
def evaluationDeadline : Date := ⟨2028, 7, 1⟩

/-- Art. 24(3): the evaluation comes after the end of the Programme. -/
theorem evaluation_after_end : programmeEnd.toDays < evaluationDeadline.toDays := by decide

/-- Art. 24(3): the six items of the report. -/
def reportItems : List String :=
  ["SME participation", "geographical distribution", "thematic distribution",
    "expenditure by type", "effectiveness of award procedures", "uptake"]

/-- Art. 24(3): six items. -/
theorem report_item_count : reportItems.length = 6 := rfl

/-! ## Art. 25: entry into force -/

/-- Publication in the Official Journal (OJ L, 2026/2387, 3.11.2026). -/
def published : Date := ⟨2026, 11, 3⟩

/-- Art. 25: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 25: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 25: entry into force on 4 November 2026. -/
theorem inForce_day : inForce.toDays = (⟨2026, 11, 4⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 1 and 25: the Regulation is in force before the Programme starts. -/
theorem in_force_before_programme : inForce.toDays < programmeStart.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Programmes.AgileDefence
