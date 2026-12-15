import EuLawLean.Time.Calendar

/-!
# Goods crossing the Green Line: Commission Regulation (EC) No 1480/2004

Source: Commission Regulation (EC) No 1480/2004 of 10 August 2004 laying down specific rules
concerning goods arriving from the areas not under the effective control of the Government of
Cyprus in the areas in which the Government exercises effective control, OJ L 272, 20.8.2004,
p. 3, ELI <http://data.europa.eu/eli/reg/2004/1480/oj>, consolidated version
02004R1480-20230306 (amendments including the updated phytosanitary references to Regulation
2019/2072), retrieved from CELLAR.

This is the companion of Regulation (EC) No 866/2004, modelled in
EuLawLean/Customs/GreenLine.lean.

Checked figures and rules:
* Art. 1: the origin of the products is determined by the Community rules of origin in force.
* Art. 2(1): the accompanying document has six particulars (description, item number, marks
  and numbers, number and kind of packages, volume and value, producer, consignor and
  consignee), is issued only after controls including at least one verification at the
  producer's premises, and follows the specimen of Annex I.
* Art. 2(2): the producer declares the origin in the areas defined in Art. 1(1) of Protocol
  No 10 of the Act of Accession 2003 and keeps all accounts available for control for at
  least three years; the consignor declares the destination (specimen in Annex II).
* Art. 2(3): the names and specimen signatures of the entrusted signatories go to the
  Commission, the Government of Cyprus and the authorities of the Eastern Sovereign Base
  Area.
* Art. 3(1): the TAIEX experts inspect all goods of Annex XI Parts A and B of Regulation
  2019/2072 at the three stages of production, harvest and marketing, ascertaining the four
  conditions (a) to (d).
* Art. 3(2): potatoes are verified to come from seed potatoes certified in a Member State, or
  in an admitted third country, or from farm-saved first offspring of certified seed potatoes.
* Art. 3(3): the phytosanitary report, signed by at least one expert, supplements the
  accompanying document; no report is issued for plants intended for planting, including
  tubers of Solanum tuberosum L.
* Art. 3(4): the lorries are sealed until the consignment crosses the line.
* Art. 4(1): compound feedingstuffs, feed additives, pre-mixtures and feedingstuffs with
  products of animal origin are prohibited, as are the products of the Decisions of Annex IV,
  with Arts. 6, 7 and 18 of Regulation 178/2002 applied mutatis mutandis. Art. 4(2): the
  health, safety, environmental and consumer rules and the counterfeit and pirated goods ban
  are ensured.
* Art. 5: no accompanying document is issued for goods subject to EU trade defence measures,
  including materials subject to them.
* Art. 6: goods arriving from the Areas and transferred to other Member States are treated as
  imports, with payment of import VAT.
* Art. 7: other emergencies under Art. 11(4) of Regulation 866/2004 include serious and
  enduring economic damage to a region of the Republic of Cyprus and risks to the Internal
  Market, in particular from the non-application in the Areas of import duties equivalent to
  the Common Customs Tariff on raw materials used in processing.
* Art. 8: monthly communication of type, volume, value, irregularities and sanctions by the
  Turkish Cypriot Chamber of Commerce and by the Republic of Cyprus, and every three months of
  the goods whose final destination was not Cyprus, with a separate mention of those destined
  for other Member States.
* Art. 9: entry into force on the third day following publication (OJ of 20 August 2004, so
  23 August 2004).

Assumptions:
- The lists of goods of Annexes I to IV are not modelled as data; the Decisions of Annex IV
  change over time.
-/

namespace EuLaw.Customs.GreenLineGoods

open EuLaw.Time

/-! ## The accompanying document (Arts. 1 and 2) -/

/-- Art. 2(1): the six particulars the accompanying document must contain. -/
def documentParticulars : List String :=
  ["description of the goods", "item number, marks and numbers", "number and kind of packages",
    "volume and value", "name and address of the producer", "consignor and consignee"]

/-- Art. 2(1): six particulars. -/
theorem particulars_count : documentParticulars.length = 6 := rfl

/-- Art. 2(1): the document is issued only after controls that include at least one
    verification at the producer's premises. -/
def premissVerified (verifications : Nat) : Bool := decide (1 ≤ verifications)

/-- Art. 2(1): one verification at the premises suffices. -/
theorem one_verification : premissVerified 1 = true := by decide

/-- Art. 2(1): without any verification the document is not issued. -/
theorem no_verification : premissVerified 0 = false := by decide

/-- Art. 2(2): the producer keeps all accounts available for at least three years. -/
def accountRetentionYears : Nat := 3

/-- Art. 2(2): the retention promise is sufficient at three years. -/
def retentionOk (years : Nat) : Bool := decide (accountRetentionYears ≤ years)

/-- Art. 2(2): exactly three years passes, the text saying "at least". -/
theorem retention_at_3 : retentionOk 3 = true := by decide

/-- Art. 2(2): two years does not. -/
theorem retention_at_2 : retentionOk 2 = false := by decide

/-- Art. 2(3): the specimen signatures are forwarded to the three authorities. -/
def signatureRecipients : List String := ["Commission", "Government of Cyprus", "Eastern Sovereign Base Area authorities"]

/-- Art. 2(3): three recipients. -/
theorem signature_recipient_count : signatureRecipients.length = 3 := rfl

/-! ## Phytosanitary inspection (Art. 3) -/

/-- Art. 3(1): the stages at which the goods are inspected. -/
inductive InspectionStage where
  | production
  | harvest
  | marketing
  deriving DecidableEq, Repr

/-- Art. 3(1): the three inspection stages. -/
def inspectionStages : List InspectionStage := [.production, .harvest, .marketing]

/-- Art. 3(1): three stages. -/
theorem stage_count : inspectionStages.length = 3 := rfl

/-- Art. 3(1)(a) to (d): the four conditions ascertained by the inspection: freedom from Union
    quarantine pests, compliance with the non-quarantine pest thresholds, compliance with the
    Annex VII introduction requirements, and compliance with the Annex V planting measures. -/
def phytosanitaryConditions : List String :=
  ["free from Union quarantine pests", "compliant with regulated non-quarantine pest thresholds",
    "compliant with Annex VII introduction requirements", "compliant with Annex V planting measures"]

/-- Art. 3(1): four conditions. -/
theorem condition_count : phytosanitaryConditions.length = 4 := rfl

/-- Art. 3(2): the admissible potato seed origins: certified in a Member State or an admitted
    third country, or farm-saved first offspring of certified seed potatoes. -/
def potatoSeedOk (certified : Bool) (firstOffspringOfCertified : Bool) : Bool :=
  certified || firstOffspringOfCertified

/-- Art. 3(2): certified seed is admissible. -/
theorem certified_ok : potatoSeedOk true false = true := by decide

/-- Art. 3(2): first offspring of certified seed is admissible. -/
theorem first_offspring_ok : potatoSeedOk false true = true := by decide

/-- Art. 3(2): anything else is not. -/
theorem uncertified_not : potatoSeedOk false false = false := by decide

/-- Art. 3(3): the report is signed by at least one expert and supplements the accompanying
    document. -/
def reportSignatureMin : Nat := 1

/-- Art. 3(3): no 'Report of Phytosanitary inspection' is issued for plants intended for
    planting, including tubers of Solanum tuberosum L. -/
def reportIssuable (forPlanting : Bool) : Bool := !forPlanting

/-- Art. 3(3): a report for potatoes intended for planting is not issued. -/
theorem planting_no_report : reportIssuable true = false := by decide

/-- Art. 3(3): the report exists for the other goods. -/
theorem consumption_report : reportIssuable false = true := by decide

/-! ## Prohibitions and trade defence (Arts. 4 and 5) -/

/-- Art. 4(1): the categories of feedingstuffs whose movement across the line is prohibited. -/
def prohibitedFeeds : List String :=
  ["compound feedingstuffs", "feed additives", "pre-mixtures",
    "feedingstuffs containing products of animal origin"]

/-- Art. 4(1): four prohibited feedingstuff categories, besides the products of the Decisions
    of Annex IV. -/
theorem prohibited_feed_count : prohibitedFeeds.length = 4 := rfl

/-- Art. 5: the accompanying document is issued only for goods free of trade defence
    measures, including materials subject to such measures. -/
def tradeDefenceOk (subjectToMeasures : Bool) : Bool := !subjectToMeasures

/-- Art. 5: goods under trade defence measures get no document. -/
theorem defence_no_document : tradeDefenceOk true = false := by decide

/-- Art. 5: the others do. -/
theorem clean_document : tradeDefenceOk false = true := by decide

/-! ## Emergencies (Art. 7) -/

/-- Art. 7: the two kinds of 'other emergencies' in the meaning of Art. 11(4) of Regulation
    (EC) No 866/2004. -/
inductive EmergencyKind where
  /-- Serious and enduring economic damage to a region of the Republic of Cyprus. -/
  | regionalEconomicDamage
  /-- Risk to the functioning of the Internal Market. -/
  | internalMarketRisk
  deriving DecidableEq, Repr

/-- Art. 7: the two emergency kinds. -/
def emergencyKinds : List EmergencyKind := [.regionalEconomicDamage, .internalMarketRisk]

/-- Art. 7: two kinds of emergency. -/
theorem emergency_kind_count : emergencyKinds.length = 2 := rfl

/-- Art. 7: an 'other emergency' is one of the two kinds, excluding other economic causes. -/
def otherEmergency (k : EmergencyKind) : Bool := k ∈ emergencyKinds

/-- Art. 7: both kinds qualify as emergencies. -/
theorem both_emergencies (k : EmergencyKind) : otherEmergency k = true := by
  cases k <;> rfl

/-! ## Communication obligations (Art. 8) -/

/-- Art. 8(3): the quarterly reports concern goods whose final destination was not Cyprus,
    with goods destined for another Member State mentioned separately. A quarterly report is
    proper when goods with a non-Cyprus destination are separately mentioned. -/
def quarterlyReportOk (destinedCyprus : Bool) (separatelyMentioned : Bool) : Bool :=
  destinedCyprus || separatelyMentioned

/-- Art. 8(3): goods destined for another Member State are separately mentioned. -/
theorem other_ms_mentioned : quarterlyReportOk false true = true := by decide

/-- Art. 8(3): a report hiding a non-Cyprus destination is not proper. -/
theorem hidden_not_ok : quarterlyReportOk false false = false := by decide

/-- Art. 8: the communication frequencies in months: 1 for the monthly type, volume and
    value reports, and 3 for the quarterly destination reports. -/
def reportPeriodsMonths : List Nat := [1, 3]

/-- Art. 8: two frequencies. -/
theorem period_count : reportPeriodsMonths.length = 2 := rfl

/-- Art. 8: twelve monthly and four quarterly reports cover the twelve months of a year. -/
theorem periods_cover_year : (12 / 1 : Nat) = 12 ∧ (12 / 3 : Nat) = 4 := by decide

/-! ## Entry into force (Art. 9) -/

/-- Art. 9: publication in the OJ on 20 August 2004. -/
def published : Date := ⟨2004, 8, 20⟩

/-- Art. 9: the third day following publication. -/
def entryIntoForce : Date := published.addDays 3

/-- Art. 9: entry into force on 23 August 2004. -/
theorem entry_eq : entryIntoForce = ⟨2004, 8, 23⟩ := by decide

end EuLaw.Customs.GreenLineGoods
