import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Tariff quotas for beef, pigmeat, poultrymeat, wheat and brans (codification):
Regulation (EU) 2015/754

Source: Regulation (EU) 2015/754 of the European Parliament and of the Council of 29 April
2015 opening and providing for the administration of certain Union tariff quotas for
high-quality beef, and for pigmeat, poultrymeat, wheat and meslin, and brans, sharps and
other residues (codification of Regulation (EC) No 774/94), OJ L 123, 19.5.2015, p. 27, ELI
<http://data.europa.eu/eli/reg/2015/754/oj>, original text, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: an annual tariff quota of 20 000 tonnes for high-quality beef (CN codes 0201,
  0202, 0206 10 95 and 0206 29 91) at a duty of 20 %.
* Art. 2: an annual quota of 7 000 tonnes for pigmeat (0203 19 13 and 0203 29 15) at 0 %.
* Art. 3: an annual quota of 15 500 tonnes for poultrymeat (0207 14 10, 0207 14 50 and
  0207 14 70) at 0 %.
* Art. 4: an annual quota of 2 500 tonnes for turkey meat (0207 27 10, 0207 27 20 and
  0207 27 80) at 0 %.
* Art. 5: an annual quota of 300 000 tonnes for quality wheat (1001 11 00, 1001 19 00 and
  1001 99 00) at 0 %.
* Art. 6: an annual quota of 475 000 tonnes for brans, sharps and other residues of wheat
  and cereals other than maize and rice (2302 30 10, 2302 30 90, 2302 40 10 and
  2302 40 90), at EUR 30,60 per tonne for the codes ending in 10 and EUR 62,25 per tonne
  for the codes ending in 90.
* Art. 7 and Art. 9: delegated acts to adjust the volumes and other conditions when the
  legislator so decides, under the delegation conferred for five years from 9 April 2014
  (the codification inherits the delegation of the codified Regulation 774/94), with the
  report nine months before the end, the three-month opposition, the day-after revocation,
  the simultaneous notification and the two-plus-two-month objection.
* Art. 8: implementing acts for the administration of the quotas: provisions on the
  nature, provenance and origin of the product, on the recognising document and on the
  issue of import licences and their validity, under the examination procedure of
  Art. 10(2).
* Art. 10: the Committee for the Common Organisation of the Agricultural Markets
  (Art. 229 of Regulation 1308/2013); Art. 5 of Regulation 182/2011; the written procedure
  is terminated without result when the chair so decides or at least a quarter of the
  committee members so request.
* Art. 11: Regulation (EC) No 774/94 is repealed, with references construed as references
  to this Regulation (correlation table in Annex II).
* Art. 12: entry into force on the twentieth day following publication (OJ of 19 May 2015,
  so 8 June 2015).

Assumptions: ad valorem duties in basis points, the specific duties of Art. 6 in cents per
tonne; CN codes written without spaces. Annexes I (repeal list) and II (correlation table)
are codification annexes and are not modelled.
-/

namespace EuLaw.Customs.CodifiedTrq

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The six quotas as data (Arts. 1 to 6) -/

/-- The six product groups of the quotas. -/
inductive QuotaGroup where
  | beef | pigmeat | poultrymeat | turkey | wheat | brans
  deriving DecidableEq, Repr

/-- The six groups, in article order. -/
def quotaGroups : List QuotaGroup :=
  [.beef, .pigmeat, .poultrymeat, .turkey, .wheat, .brans]

/-- Six groups. -/
theorem group_count : quotaGroups.length = 6 := rfl

/-- Arts. 1 to 6: the annual volume of each group, in tonnes. -/
def quotaVolume : QuotaGroup → Nat
  | .beef => 20000
  | .pigmeat => 7000
  | .poultrymeat => 15500
  | .turkey => 2500
  | .wheat => 300000
  | .brans => 475000

/-- Art. 1: the beef quota is 20 000 tonnes. -/
theorem beef_volume : quotaVolume .beef = 20000 := rfl

/-- Arts. 2 to 6: the other volumes. -/
theorem other_volumes :
    quotaVolume .pigmeat = 7000 ∧ quotaVolume .poultrymeat = 15500 ∧
    quotaVolume .turkey = 2500 ∧ quotaVolume .wheat = 300000 ∧
    quotaVolume .brans = 475000 := by decide

/-- Arts. 1 to 6: the total annual volume, 820 000 tonnes. -/
theorem total_volume :
    (quotaGroups.map quotaVolume).sum = 820000 := by decide

/-- Arts. 1 to 6: the wheat and brans quotas dwarf the meat ones. -/
theorem wheat_largest :
    quotaVolume .beef < quotaVolume .wheat ∧ quotaVolume .pigmeat < quotaVolume .wheat ∧
    quotaVolume .poultrymeat < quotaVolume .wheat ∧
    quotaVolume .turkey < quotaVolume .wheat := by decide

/-- Arts. 1, 3, 4, 5, 2 and 6: the ad valorem duty of each group in basis points, where
    the duty is ad valorem; the brans quota carries specific duties per tonne. -/
def adValoremBp : QuotaGroup → Nat
  | .beef => 2000
  | .pigmeat => 0
  | .poultrymeat => 0
  | .turkey => 0
  | .wheat => 0
  | .brans => 0

/-- Art. 1: the beef quota bears 20 %, the only ad valorem duty of the list. -/
theorem beef_only_duty : (quotaGroups.filter (fun g => adValoremBp g != 0)) = [.beef] := by
  decide

/-- Art. 6: the specific duty per tonne, in euro cents, by the last pair of digits of the
    CN code: `true` for the codes ending in 10 (EUR 30,60), `false` for those ending in
    90 (EUR 62,25). -/
def bransDutyCents (endsIn10 : Bool) : Nat :=
  if endsIn10 then 3060 else 6225

/-- Art. 6: the two rates. -/
theorem brans_rates :
    bransDutyCents true = 3060 ∧ bransDutyCents false = 6225 := by decide

/-- Art. 6: the code ending in 90 costs more than twice the one ending in 10. -/
theorem brans_more_expensive :
    bransDutyCents true < bransDutyCents false ∧
    bransDutyCents false * 100 > bransDutyCents true * 200 := by decide

/-- Arts. 1 to 6: the CN codes of each group, written without spaces. -/
def cnCodes : QuotaGroup → List String
  | .beef => ["0201", "0202", "02061095", "02062991"]
  | .pigmeat => ["02031913", "02032915"]
  | .poultrymeat => ["02071410", "02071450", "02071470"]
  | .turkey => ["02072710", "02072720", "02072780"]
  | .wheat => ["10011100", "10011900", "10019900"]
  | .brans => ["23023010", "23023090", "23024010", "23024090"]

/-- Arts. 1 to 6: the count of codes per group. -/
theorem code_counts :
    (cnCodes .beef).length = 4 ∧ (cnCodes .pigmeat).length = 2 ∧
    (cnCodes .poultrymeat).length = 3 ∧ (cnCodes .turkey).length = 3 ∧
    (cnCodes .wheat).length = 3 ∧ (cnCodes .brans).length = 4 := by decide

/-- Arts. 1 to 6: 19 CN codes in total. -/
theorem total_codes : (quotaGroups.flatMap cnCodes).length = 19 := by decide

/-- Art. 6: the codes bearing the lower rate, those ending in 10. -/
def bransLowRateCodes : List String := ["23023010", "23024010"]

/-- Art. 6: two lower-rate codes. -/
theorem low_rate_codes_count : bransLowRateCodes.length = 2 := rfl

/-- Art. 6: whether a brans CN code bears the lower rate. -/
def bransLowRate (code : String) : Bool := bransLowRateCodes.contains code

/-- Art. 6: the codes ending in 10 get EUR 30,60. -/
theorem low_rate_codes :
    bransLowRate "23023010" = true ∧ bransLowRate "23024010" = true := by decide

/-- Art. 6: the codes ending in 90 get EUR 62,25. -/
theorem high_rate_codes :
    bransLowRate "23023090" = false ∧ bransLowRate "23024090" = false := by decide

/-! ## Delegated acts (Arts. 7 and 9) -/

/-- Art. 9(2): the delegation runs for five years from 9 April 2014, inherited from the
    codified Regulation 774/94. -/
def delegationFrom : Date := ⟨2014, 4, 9⟩

/-- Art. 9(2): the delegation period in months. -/
def delegationMonths : Nat := 60

/-- Art. 9(2): the end of the five-year period. -/
def delegationPeriodEnd : Date := delegationFrom.addMonths delegationMonths

/-- Art. 9(2): the first delegation period ends on 9 April 2019. -/
theorem period_end : delegationPeriodEnd = ⟨2019, 4, 9⟩ := by decide

/-- Art. 9(2): the report comes nine months before the end. -/
def reportDeadline : Date := delegationFrom.addMonths (delegationMonths - 9)

/-- Art. 9(2): the report is due by 9 July 2018. -/
theorem report_deadline : reportDeadline = ⟨2018, 7, 9⟩ := by decide

/-- Art. 9(2): an opposition not later than three months before the end stops the tacit
    extension. -/
def oppositionDeadline : Date := delegationFrom.addMonths (delegationMonths - 3)

/-- Art. 9(2): the opposition is due by 9 January 2019. -/
theorem opposition_deadline : oppositionDeadline = ⟨2019, 1, 9⟩ := by decide

/-- Art. 9(2): the delegation of the codified act predates the codification itself: the
    delegation was conferred from 9 April 2014, before this Regulation entered into
    force. -/
theorem delegation_before_entry :
    delegationFrom.toDays < (entryIntoForce ⟨2015, 5, 19⟩ (some .twentiethDay)).toDays := by
  decide

/-- Art. 9(2): the delegation is tacitly extended unless opposed in time. -/
def tacitExtension (opposedInTime : Bool) : Bool := !opposedInTime

/-- Art. 9(2): silence extends. -/
theorem extended_when_silent : tacitExtension false = true := rfl

/-- Art. 9(2): opposition stops. -/
theorem not_extended_when_opposed : tacitExtension true = false := rfl

/-- Art. 9(5): the objection period of two months, extended once by two months. -/
def objectionMaxMonths : Nat := 4

/-- Art. 9(5): at most four months of scrutiny. -/
theorem objection_max : objectionMaxMonths = 4 := rfl

/-- Art. 9(3): a revocation takes effect the day following the publication of the
    decision. -/
def revocationEffective (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 9(3): a revocation published on 1 March 2019 takes effect on 2 March 2019. -/
theorem revocation_2019 : revocationEffective ⟨2019, 3, 1⟩ = ⟨2019, 3, 2⟩ := by decide

/-! ## Administration and procedure (Arts. 8 and 10) -/

/-- Art. 8, points (a) to (c): the three kinds of provisions the implementing acts may
    lay down. -/
def adminProvisionKinds : List String :=
  ["nature, provenance and origin of the product",
   "recognition of the verifying document",
   "issue of import licences and their validity"]

/-- Art. 8: three kinds. -/
theorem admin_kinds_count : adminProvisionKinds.length = 3 := rfl

/-- Art. 10(2): the procedure for the implementing acts of Art. 8. -/
inductive Procedure where
  | advisory
  | examination
  deriving DecidableEq, Repr

/-- Art. 10(2): the examination procedure applies. -/
def art8Procedure : Procedure := .examination

/-- Art. 10(2): the procedure is examination, not advisory. -/
theorem examination_used : art8Procedure ≠ .advisory := by decide

/-- Art. 10(3): whether at least a quarter of the members request the termination of the
    written procedure. -/
def atLeastQuarter (members requesting : Nat) : Bool :=
  decide (members ≤ 4 * requesting)

/-- Art. 10(3): of eight members, two requests are a quarter. -/
theorem quarter_of_eight : atLeastQuarter 8 2 = true := by decide

/-- Art. 10(3): of eight members, one request is not. -/
theorem not_quarter : atLeastQuarter 8 1 = false := by decide

/-- Art. 10(3): the written procedure is terminated without result when the chair so
    decides or a quarter of the members so request. -/
def terminateWritten (chairDecides quarterRequests : Bool) : Bool :=
  chairDecides || quarterRequests

/-- Art. 10(3): the chair alone terminates. -/
theorem chair_terminates : terminateWritten true false = true := rfl

/-- Art. 10(3): a quarter of the members terminates. -/
theorem quarter_terminates : terminateWritten false true = true := rfl

/-- Art. 10(3): without either, the procedure runs its course. -/
theorem no_termination : terminateWritten false false = false := rfl

/-! ## Repeal and entry into force (Arts. 11 and 12) -/

/-- Art. 11: Regulation (EC) No 774/94 is repealed. -/
def repealedRegulation : String := "774/94"

/-- Art. 11: references to the repealed Regulation are construed as references to this
    one. -/
theorem repealed : repealedRegulation = "774/94" := rfl

/-- Art. 12: publication in the Official Journal on 19 May 2015. -/
def published : Date := ⟨2015, 5, 19⟩

/-- Art. 12: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 12: entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 12: the Regulation entered into force on 8 June 2015. -/
theorem entry_eq : entryDate = ⟨2015, 6, 8⟩ := by decide

end EuLaw.Customs.CodifiedTrq
