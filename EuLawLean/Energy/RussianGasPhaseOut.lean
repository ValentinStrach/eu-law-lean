import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Phasing out Russian natural gas imports: Regulation (EU) 2026/261

Source: Regulation (EU) 2026/261 of the European Parliament and of the Council of 26 January
2026 on phasing out Russian natural gas imports and preparing the phase-out of Russian oil
imports, improving monitoring of potential energy dependencies and amending Regulation (EU)
2017/1938, OJ L, 2026/261, 2.2.2026, CELEX 32026R0261, ELI
<https://eur-lex.europa.eu/eli/reg/2026/261/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32026R0261).

Checked figures and rules:
* Art. 1: the framework against exposure through natural gas trade with Russia and the
  preparation of the oil phase-out.
* Art. 2: natural gas is CN 2711 11 00 and 2711 21 00 (LNG and gaseous), mixtures included,
  long-term (over one year) and short-term contracts, import and importer, country of
  production: extracted in Russia, or liquefied or regasified there and so treated as Russian.
* Art. 3: the prohibition of pipeline gas and of LNG that originates in or is exported from
  Russia, including LNG in mixtures.
* Art. 4: temporary exemptions for existing contracts: short-term contracts (concluded before
  17 June 2025, unamended) LNG from 25 April 2026 and pipeline gas from 17 June 2026;
  long-term LNG from 1 January 2027 and long-term pipeline gas from 30 September 2027, or
  1 November 2027 in a Member State where the Commission confirmed by 15 September 2027 a risk
  of missing the 2027 storage filling target.
* Art. 5: prior authorisation of imports of Russian gas, with information five working days
  before entry; exemption for exporters above 5 bcm to the Union in 2024 that restrict
  Russian gas or have no import infrastructure; presumption for gas from Russia or Belarus,
  seven working days of evidence at Strandzha 1, five working days for transit; storage
  monitoring.
* Art. 6: monitoring by customs, competent and regulatory authorities, OLAF, EPPO, ACER and
  the Commission.
* Art. 7: cooperation and information exchange, with ACER reports by 1 July 2026 and
  1 July 2027.
* Art. 8: penalties effective, proportionate and dissuasive, at least 3,5 % of worldwide
  turnover, EUR 40 million or 300 % of the transaction turnover for legal persons, and
  EUR 2,5 million for natural persons; Member States notify by 4 February 2028.
* Art. 9: national diversification plans.
* Art. 10: monitoring of energy dependencies.
* Art. 11: amendment of Regulation 2017/1938.
* Art. 12: delegated acts and committee.
* Art. 13: the report by 4 February 2028 and the temporary suspension of Chapter II in an
  emergency, for at most four weeks at a time, renewable only while the emergency continues
  and only for short-term contracts.
* Art. 14: entry into force on the day following publication (OJ of 2 February 2026, so
  3 February 2026); Art. 3 applies from 18 March 2026, save Art. 4, and Art. 5 from
  18 February 2026; without prejudice to the LNG prohibition of Regulation 833/2014.

Assumptions:
- The exemptions are modelled by their date table, in days.
- The bcm volumes are integers (billions of cubic metres) and the penalties in euros.
- Dates are calendar days.

Not modelled: the Annexes and the detailed contractual quantities definitions of Art. 2.
-/

namespace EuLaw.Energy.RussianGasPhaseOut

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: country of production -/

/-- Art. 2(29): Russia is the country of production if the gas was extracted there, or processed (liquefied or regasified) there. -/
def producedInRussia (extractedInRussia processedInRussia : Bool) : Bool :=
  extractedInRussia || processedInRussia

/-- Art. 2(29): gas extracted in Russia, processed elsewhere, is Russian. -/
theorem extracted_in_russia : producedInRussia true false = true := rfl

/-- Art. 2(29): gas extracted elsewhere but processed in Russia is treated as Russian. -/
theorem processed_in_russia : producedInRussia false true = true := rfl

/-- Art. 2(29): otherwise it is not Russian. -/
theorem produced_elsewhere : producedInRussia false false = false := rfl

/-! ## Art. 3: prohibitions -/

/-- The two forms of natural gas. -/
inductive GasForm where
  | pipeline
  | lng
  deriving DecidableEq, Repr

/-- Art. 3: the import of Russian gas is prohibited. -/
def prohibited (russianOrigin : Bool) : Bool := russianOrigin

/-- Art. 3: a Russian origin is prohibited. -/
theorem russian_prohibited : prohibited true = true := rfl

/-- Art. 3(2): LNG contained in mixtures follows the same prohibition. -/
def mixtureProhibited (containsRussianLng : Bool) : Bool := containsRussianLng

/-- Art. 3(2): a mixture with Russian LNG is prohibited. -/
theorem mixture_with_russian : mixtureProhibited true = true := rfl

/-! ## Art. 4: temporary exemptions for existing contracts -/

/-- The kind of supply contract. -/
inductive ContractKind where
  | shortTerm
  | longTerm
  deriving DecidableEq, Repr

/-- Art. 4: the date from which the prohibition applies to contracts concluded before
    17 June 2025 and not amended. -/
def prohibitionDate : ContractKind → GasForm → Date
  | .shortTerm, .lng => ⟨2026, 4, 25⟩
  | .shortTerm, .pipeline => ⟨2026, 6, 17⟩
  | .longTerm, .lng => ⟨2027, 1, 1⟩
  | .longTerm, .pipeline => ⟨2027, 9, 30⟩

/-- Art. 4(1) and (3): for LNG, the short-term exemption ends before the long-term one. -/
theorem lng_dates :
    (prohibitionDate .shortTerm .lng).toDays < (prohibitionDate .longTerm .lng).toDays := by
  decide

/-- Art. 4(1) and (2): for pipeline gas, the same order. -/
theorem pipeline_dates :
    (prohibitionDate .shortTerm .pipeline).toDays <
      (prohibitionDate .longTerm .pipeline).toDays := by
  decide

/-- Art. 4(2): the Commission confirms a storage-filling risk by this date. -/
def riskDecisionDeadline : Date := ⟨2027, 9, 15⟩

/-- Art. 4(2): the fallback date for that Member State. -/
def fallbackDate : Date := ⟨2027, 11, 1⟩

/-- Art. 4(2): the decision comes before the ordinary prohibition date. -/
theorem decision_before_date :
    riskDecisionDeadline.toDays < (prohibitionDate .longTerm .pipeline).toDays := by decide

/-- Art. 4(2): the fallback comes after it. -/
theorem fallback_later :
    (prohibitionDate .longTerm .pipeline).toDays < fallbackDate.toDays := by decide

/-! ## Art. 5: prior authorisation -/

/-- Art. 5(3): five working days of information before entry. -/
def workingDaysBeforeEntry : Nat := 5

/-- Art. 5(4): the exporter threshold, in bcm exported to the Union in 2024. -/
def exporterThresholdBcm : Nat := 5

/-- Art. 5(4): an exporter is above the threshold. -/
def aboveThreshold (bcm : Nat) : Bool := decide (exporterThresholdBcm < bcm)

/-- Art. 5(4): 5 bcm is not above. -/
theorem at_five : aboveThreshold 5 = false := rfl

/-- Art. 5(4): 6 bcm is. -/
theorem at_six : aboveThreshold 6 = true := rfl

/-- Art. 5(4): the exemption needs the threshold and one of the two conditions. -/
def exempted (thresholdMet restrictsRussianGas noImportInfrastructure : Bool) : Bool :=
  thresholdMet && (restrictsRussianGas || noImportInfrastructure)

/-- Art. 5(4): without the threshold there is no exemption. -/
theorem no_exemption_without_threshold : exempted false true true = false := rfl

/-- Art. 5(8): the days of evidence at Strandzha 1. -/
def strandzhaDays : Nat := 7

/-- Art. 5(8): more days than the ordinary five. -/
theorem strandzha_longer : workingDaysBeforeEntry < strandzhaDays := by decide

/-- Art. 5(7): gas entering from Russia or Belarus is presumed Russian. -/
def presumedRussian (fromRussiaOrBelarus : Bool) : Bool := fromRussiaOrBelarus

/-! ## Arts. 6 and 7: monitoring and information -/

/-- Art. 6(1): the monitoring authorities. -/
def monitoringAuthorities : List String :=
  ["customs authorities", "competent authorities", "regulatory authorities", "OLAF", "EPPO",
    "ACER", "Commission"]

/-- Art. 6(1): seven authorities. -/
theorem authority_count : monitoringAuthorities.length = 7 := rfl

/-- Art. 7(6): the first ACER report. -/
def acerReport2026 : Date := ⟨2026, 7, 1⟩

/-- Art. 7(6): the second ACER report. -/
def acerReport2027 : Date := ⟨2027, 7, 1⟩

/-- Art. 7(6): the reports are one year apart, in order. -/
theorem acer_reports_ordered : acerReport2026.toDays < acerReport2027.toDays := by decide

/-! ## Art. 8: penalties -/

/-- Art. 8(2): the maximum penalty for legal persons is at least each of the three amounts.
    -/
def penaltySufficient (imposed a b c : Nat) : Bool :=
  decide (a ≤ imposed) && decide (b ≤ imposed) && decide (c ≤ imposed)

/-- Art. 8(2): a maximum equal to the three floors satisfies them. -/
theorem at_floors : penaltySufficient 40 40 40 40 = true := rfl

/-- Art. 8(2): below one floor it fails. -/
theorem below_floor : penaltySufficient 39 40 40 40 = false := rfl

/-- Art. 8(2): the minimum maximum for natural persons, in euro. -/
def naturalPersonMinimum : Nat := 2500000

/-- Art. 8(4): the notification deadline. -/
def penaltyNotificationDeadline : Date := ⟨2028, 2, 4⟩

/-! ## Arts. 9 to 12: national plans, monitoring, amendment, delegation -/

/-- Art. 9(1): each Member State establishes a diversification plan. -/
def planEstablished (established : Bool) : Bool := established

/-- Art. 9(1): without a plan, the obligation fails. -/
theorem plan_required : planEstablished false = false := rfl

/-- Art. 10: assessing security of supply depends on the sector's data. -/
def dependencyAssessed (dataAvailable : Bool) : Bool := dataAvailable

/-- Art. 12: delegated acts and committee acts. -/
def delegatedAct (delegated : Bool) : Bool := delegated

/-! ## Art. 13: suspension -/

/-- Art. 13(2): a suspension lasts at most four weeks at a time. -/
def suspensionWeeks : Nat := 4

/-- Art. 13(2): renewal requires the emergency to continue. -/
def renewed (emergencyContinues : Bool) : Bool := emergencyContinues

/-- Art. 13(2): without the emergency, no renewal. -/
theorem no_renewal_without_emergency : renewed false = false := rfl

/-! ## Art. 14: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2026/261, 2.2.2026). -/
def published : Date := ⟨2026, 2, 2⟩

/-- Art. 14: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 14: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 14: entry into force on 3 February 2026. -/
theorem inForce_day : inForce.toDays = (⟨2026, 2, 3⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 14: Art. 5 applies from 18 February 2026. -/
def art5From : Date := ⟨2026, 2, 18⟩

/-- Art. 14: Art. 3 applies from 18 March 2026. -/
def art3From : Date := ⟨2026, 3, 18⟩

/-- Art. 14: entry into force, then Art. 5, then Art. 3. -/
theorem dates_ordered :
    inForce.toDays < art5From.toDays ∧ art5From.toDays < art3From.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Energy.RussianGasPhaseOut
