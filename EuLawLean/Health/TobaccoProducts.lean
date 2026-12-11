import EuLawLean.Time.Calendar

/-!
# Tobacco Products Directive 2014/40/EU

Directive 2014/40/EU of the European Parliament and of the Council of 3 April 2014 on the
approximation of the laws, regulations and administrative provisions of the Member States
concerning the manufacture, presentation and sale of tobacco and related products and repealing
Directive 2001/37/EC, ELI http://data.europa.eu/eli/dir/2014/40/oj.

Version used: consolidated text 02014L0040-20231023, which includes Commission Delegated
Directive 2014/109/EU (Annex II picture library) and Commission Delegated Directive (EU)
2022/2100 (withdrawal of certain exemptions for heated tobacco products, inserted in Art. 7(12)
and Art. 11(1)). No later amending act is recorded by CELLAR.

## Checked figures and rules
* Art. 2: definitions of cigarette (10), roll-your-own tobacco (3), tobacco for oral use (8),
  novel tobacco product (14), electronic cigarette (16), refill container (17), characterising
  flavour (25), unit packet (30), cross-border distance sales (34).
* Art. 3(1): emission levels of cigarettes not greater than 10 mg tar, 1 mg nicotine and 10 mg
  carbon monoxide per cigarette.
* Art. 5(1): ingredients and emissions reported by brand and type; for products already on
  the market by 20 November 2016; for new or modified products before placing on the market.
* Art. 7(1), (6), (7): prohibition of characterising flavours, of the listed additives and of
  flavourings in components. Art. 7(12): products other than cigarettes, roll-your-own tobacco
  and heated tobacco products are exempt from paras 1 and 7 only. Art. 7(14): for products with
  a characterising flavour whose Union-wide sales volumes represent 3 % or more of a product
  category, the Article applies from 20 May 2020. Art. 7(15): not applicable to tobacco for
  oral use.
* Art. 10(1): combined health warnings on unit packets and outside packaging of tobacco
  products for smoking, covering 65 % of both the external front and back surface (point (c));
  top edge with a three-year transitional exemption from 20 May 2016 (point (e)); on unit
  packets of cigarettes the combined health warning is at least 44 mm high and 52 mm wide
  (point (g)).
* Art. 11(1): Member States may exempt tobacco products for smoking other than cigarettes,
  roll-your-own tobacco, waterpipe tobacco and heated tobacco products from Art. 10.
* Art. 14(1): cigarette packets cuboid with at least 20 cigarettes; roll-your-own packets
  cuboid, cylindrical or a pouch, with at least 30 g of tobacco.
* Art. 15(1), (13) and Art. 16(1), (3): unique identifier and security feature, from
  20 May 2019 for cigarettes and roll-your-own tobacco and from 20 May 2024 for other products.
* Art. 17: tobacco for oral use prohibited, without prejudice to Art. 151 of the Act of
  Accession of Austria, Finland and Sweden (taken as an input).
* Art. 18(1), (2), (4): cross-border distance sales may be prohibited; otherwise registration
  in the Member State of establishment and of the consumer (only the latter for retail outlets
  established outside the Union), no sales before confirmation, age verification.
* Art. 19(1): novel tobacco products notified six months before the intended placing on the
  market.
* Art. 20(1), (2), (3)(a), (b): electronic cigarettes and refill containers; not applicable to
  products authorised under Directive 2001/83/EC or subject to Directive 93/42/EEC; notification
  six months before placing (within six months of 20 May 2016 for products already on the
  market); refill containers at most 10 ml, cartridges and tanks at most 2 ml, liquid at most
  20 mg/ml of nicotine.
* Art. 29(1): Member States apply the measures from 20 May 2016.

## Assumptions
* Art. 3(1): emissions are given in micrograms per cigarette, as measured under Art. 4.
* Art. 10(1)(c) says "cover 65 %"; it is read as "at least 65 %" of each of the front and back
  surfaces, checked separately (a larger warning is not a breach of point (c)).
* Art. 7(14) defers "the provisions of this Article" as a whole, not only the prohibition of
  menthol; it is modelled as deferring Art. 7 to 20 May 2020 for any product with a
  characterising flavour whose share of Union-wide sales in its category is 3 % or more
  (300 basis points). Menthol cigarettes were the main case; the text is not menthol-specific.
* Art. 7(12): heated tobacco products are not exempt, as in the consolidated version
  02014L0040-20231023 (Delegated Directive 2022/2100, consolidated with effect from that date).
  Dates before that are not distinguished for heated tobacco products.
* Arts. 19(1) and 20(2): "six months before" is counted with `Date.addMonths`: the notification
  date plus six months must not be after the intended placing date.
* Art. 10(1)(e): the three years from 20 May 2016 end on 20 May 2019, which is excluded from
  the transitional exemption.
* Art. 20(3)(a): the liquid reservoir of a disposable electronic cigarette is treated as a
  cartridge or tank, so the 2 ml limit applies to it.
* Qualitative duties (toxicity of additives, reasons for ingredients, data storage contracts,
  age verification functioning) are Boolean inputs.

No CJEU case law is cited: the operative parts were not read in this run.
Not modelled: Arts. 3(2) to (4) (delegated acts, national notifications), 4 (measurement
methods), 6 (priority list of additives), 8, 9, 12 and 13 (general labelling provisions,
general warnings, smokeless products, product presentation), 14(2) (opening and lid), 21 and 22
(herbal products for smoking), 23 to 28 (cooperation and enforcement, free movement, committee,
competent authorities, delegation, report), Annexes.
-/

namespace EuLaw.Health.TobaccoProducts

open EuLaw.Time

/-! ## Dates -/

/-- Art. 29(1): Member States apply the measures from 20 May 2016. -/
def applicationDate : Date := ⟨2016, 5, 20⟩
/-- Art. 7(14): deferred application date for products with a characterising flavour whose
    Union-wide sales represent 3 % or more of a product category. -/
def flavourPhaseOut : Date := ⟨2020, 5, 20⟩
/-- Arts. 15(13) and 16(3): traceability and security feature for cigarettes and roll-your-own
    tobacco. -/
def traceCigarettes : Date := ⟨2019, 5, 20⟩
/-- Arts. 15(13) and 16(3): traceability and security feature for other tobacco products. -/
def traceOthers : Date := ⟨2024, 5, 20⟩
/-- Art. 5(1), second subparagraph: reporting deadline for products already on the market. -/
def reportingDeadline : Date := ⟨2016, 11, 20⟩

/-! ## Product categories (Art. 2) -/

/-- Art. 2: the product categories used by the Directive. -/
inductive Category where
  /-- Art. 2(10). -/
  | cigarette
  /-- Art. 2(3). -/
  | rollYourOwn
  /-- Art. 2(2). -/
  | pipe
  /-- Art. 2(13), deemed a tobacco product for smoking. -/
  | waterpipe
  /-- Art. 2(11). -/
  | cigar
  /-- Art. 2(12). -/
  | cigarillo
  /-- Art. 2(6). -/
  | chewing
  /-- Art. 2(7). -/
  | nasal
  /-- Art. 2(8). -/
  | oral
  /-- Art. 7(12), second subparagraph: novel tobacco product heated to produce an emission;
      `forSmoking` says whether it is a tobacco product for smoking or smokeless. -/
  | heated (forSmoking : Bool)
  /-- Art. 2(14): other novel tobacco product; `forSmoking` as in Art. 19(4). -/
  | novel (forSmoking : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(5) and (9): a tobacco product for smoking is one other than a smokeless tobacco
    product (chewing, nasal, oral). -/
def Category.forSmoking : Category → Bool
  | .chewing | .nasal | .oral => false
  | .heated s | .novel s => s
  | _ => true

/-- Art. 2(14)(a): a novel tobacco product falls outside the nine listed categories (heated
    tobacco products are novel products, Art. 7(12)). -/
def Category.isNovel : Category → Bool
  | .heated _ | .novel _ => true
  | _ => false

/-- Arts. 15(13) and 16(3): cigarettes and roll-your-own tobacco form the first group. -/
def Category.isCigOrRYO : Category → Bool
  | .cigarette | .rollYourOwn => true
  | _ => false

/-! ## Art. 3: maximum emission levels -/

/-- Art. 3(1): measured emissions of one cigarette, in micrograms. -/
structure Emissions where
  /-- Tar, Art. 2(20). -/
  tar : Nat
  /-- Nicotine, Art. 2(19). -/
  nicotine : Nat
  /-- Carbon monoxide. -/
  co : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1)(a): 10 mg tar per cigarette, in micrograms. -/
def maxTar : Nat := 10000
/-- Art. 3(1)(b): 1 mg nicotine per cigarette, in micrograms. -/
def maxNicotine : Nat := 1000
/-- Art. 3(1)(c): 10 mg carbon monoxide per cigarette, in micrograms. -/
def maxCO : Nat := 10000

/-- Art. 3(1): emission levels "shall not be greater than" the three limits. -/
def emissionsCompliant (e : Emissions) : Bool :=
  e.tar ≤ maxTar && e.nicotine ≤ maxNicotine && e.co ≤ maxCO

/-- Art. 3(1): compliance is exactly the three bounds. -/
theorem emissionsCompliant_iff (e : Emissions) :
    emissionsCompliant e = true ↔ e.tar ≤ 10000 ∧ e.nicotine ≤ 1000 ∧ e.co ≤ 10000 := by
  simp only [emissionsCompliant, maxTar, maxNicotine, maxCO, Bool.and_eq_true, and_assoc]
  exact ⟨fun ⟨a, b, c⟩ => ⟨of_decide_eq_true a, of_decide_eq_true b, of_decide_eq_true c⟩,
    fun ⟨a, b, c⟩ => ⟨decide_eq_true a, decide_eq_true b, decide_eq_true c⟩⟩

/-- Art. 3(1)(a): a cigarette exceeding the tar limit is non-compliant. -/
theorem tar_excess (e : Emissions) (h : 10000 < e.tar) : emissionsCompliant e = false := by
  cases hc : emissionsCompliant e
  · rfl
  · have := (emissionsCompliant_iff e).1 hc; omega

/-- Art. 3(1)(b): a cigarette exceeding the nicotine limit is non-compliant. -/
theorem nicotine_excess (e : Emissions) (h : 1000 < e.nicotine) :
    emissionsCompliant e = false := by
  cases hc : emissionsCompliant e
  · rfl
  · have := (emissionsCompliant_iff e).1 hc; omega

/-- Art. 3(1)(c): a cigarette exceeding the carbon monoxide limit is non-compliant. -/
theorem co_excess (e : Emissions) (h : 10000 < e.co) : emissionsCompliant e = false := by
  cases hc : emissionsCompliant e
  · rfl
  · have := (emissionsCompliant_iff e).1 hc; omega

/-- Art. 3(1): "not greater than": a cigarette exactly at the three limits complies. -/
theorem at_limits_compliant : emissionsCompliant ⟨10000, 1000, 10000⟩ = true := by decide

/-- Art. 3(1): lowering every emission preserves compliance (monotonicity). -/
theorem emissions_mono (a b : Emissions) (ht : a.tar ≤ b.tar) (hn : a.nicotine ≤ b.nicotine)
    (hc : a.co ≤ b.co) (hb : emissionsCompliant b = true) : emissionsCompliant a = true := by
  have := (emissionsCompliant_iff b).1 hb
  exact (emissionsCompliant_iff a).2 ⟨by omega, by omega, by omega⟩

/-! ## Art. 5: reporting of ingredients and emissions -/

/-- Art. 5(1): the submission for a product. -/
structure Report where
  /-- Art. 5(1)(a): list of all ingredients with quantities, by descending weight. -/
  ingredientList : Bool
  /-- Art. 5(1)(b): emission levels of Art. 3(1) and (4). -/
  emissionLevels : Bool
  /-- Art. 5(2): statement of reasons and REACH/CLP status of ingredients. -/
  reasonsAndStatus : Bool
  /-- Art. 5(3): toxicological data. -/
  toxicologicalData : Bool
  /-- Date of submission. -/
  submitted : Date

/-- Art. 5(1) to (3): the report is complete. -/
def Report.complete (r : Report) : Bool :=
  r.ingredientList && r.emissionLevels && r.reasonsAndStatus && r.toxicologicalData

/-- Art. 5(1), second and fourth subparagraphs: deadline of the report; products on the market
    on 20 May 2016 report by 20 November 2016, new or modified products before placing on the
    market (`placing`). -/
def reportDeadline (alreadyOnMarket : Bool) (placing : Date) : Date :=
  if alreadyOnMarket then reportingDeadline else placing

/-- Art. 5(1): the report is complete and in time. For a new product it must precede the
    placing on the market ("prior to"). -/
def reportCompliant (r : Report) (alreadyOnMarket : Bool) (placing : Date) : Bool :=
  r.complete &&
    (if alreadyOnMarket then decide (r.submitted ≤ reportingDeadline)
     else decide (r.submitted < placing))

/-! ## Art. 7: regulation of ingredients -/

/-- Art. 7: the facts of a tobacco product relevant to ingredients. -/
structure Ingredients where
  /-- Art. 2(25): clearly noticeable smell or taste other than tobacco. -/
  characterisingFlavour : Bool
  /-- Art. 7(6)(a) to (e): contains one of the listed additives (for (d), only relevant for
      tobacco products for smoking; the input already applies that condition). -/
  prohibitedAdditive : Bool
  /-- Art. 7(7): flavourings in components or features modifying smell, taste or smoke
      intensity; or tobacco or nicotine in filters, papers or capsules. -/
  flavouredComponent : Bool
  /-- Art. 7(9): additives in quantities increasing toxicity, addictiveness or CMR properties
      to a significant or measurable degree. -/
  harmfulQuantity : Bool
  /-- Art. 7(14): share of Union-wide sales volumes of the product category, basis points. -/
  categoryShareBp : Nat
  deriving DecidableEq, Repr

/-- Art. 7(12): products other than cigarettes, roll-your-own and heated tobacco products are
    exempt from the prohibitions of paras 1 and 7. -/
def exemptFrom7_1and7 : Category → Bool
  | .cigarette | .rollYourOwn | .heated _ => false
  | _ => true

/-- Art. 7(14): the date from which Art. 7 applies to the product: 20 May 2020 for a product
    with a characterising flavour and a share of 3 % or more, otherwise 20 May 2016 (Art. 29). -/
def art7AppliesFrom (i : Ingredients) : Date :=
  if i.characterisingFlavour && decide (300 ≤ i.categoryShareBp) then flavourPhaseOut
  else applicationDate

/-- Art. 7(1), (6), (7), (9), (12), (14), (15): the product is prohibited on date `d` on
    ingredient grounds. -/
def art7Prohibited (c : Category) (i : Ingredients) (d : Date) : Bool :=
  c != .oral && decide (art7AppliesFrom i ≤ d) &&
    ((!exemptFrom7_1and7 c && (i.characterisingFlavour || i.flavouredComponent)) ||
      i.prohibitedAdditive || i.harmfulQuantity)

/-- Art. 7(1) and (12): a flavoured cigarette is prohibited from 20 May 2020 at the latest. -/
theorem flavoured_cigarette_prohibited (i : Ingredients) (h : i.characterisingFlavour = true)
    (d : Date) (hd : flavourPhaseOut ≤ d) : art7Prohibited .cigarette i d = true := by
  have h1 : (art7AppliesFrom i).toDays ≤ d.toDays := by
    unfold art7AppliesFrom
    split
    · exact hd
    · have : applicationDate.toDays ≤ flavourPhaseOut.toDays := by decide
      exact Nat.le_trans this hd
  have h2 : decide (art7AppliesFrom i ≤ d) = true := decide_eq_true h1
  simp [art7Prohibited, h2, h, exemptFrom7_1and7]

/-- Art. 7(12): a flavoured cigar (not a cigarette, roll-your-own or heated product) is not
    caught by the flavour ban alone (counterexample to "all flavoured tobacco is banned"). -/
theorem flavoured_cigar_allowed :
    art7Prohibited .cigar ⟨true, false, true, false, 0⟩ ⟨2026, 12, 11⟩ = false := by decide

/-- Art. 7(12) as amended by Delegated Directive 2022/2100: a flavoured heated tobacco product
    is prohibited. -/
theorem flavoured_heated_prohibited :
    art7Prohibited (.heated false) ⟨true, false, false, false, 0⟩ ⟨2026, 12, 11⟩ = true := by
  decide

/-- Art. 7(15): Art. 7 does not apply to tobacco for oral use (Art. 17 bans it instead). -/
theorem oral_outside_art7 (i : Ingredients) (d : Date) : art7Prohibited .oral i d = false := by
  simp [art7Prohibited]

/-- Art. 7(14): before 20 May 2020 a menthol cigarette brand with 3 % or more of sales was not
    yet prohibited. -/
theorem menthol_2019_allowed :
    art7Prohibited .cigarette ⟨true, false, false, false, 500⟩ ⟨2019, 12, 31⟩ = false := by
  decide

/-! ## Art. 10: combined health warnings -/

/-- Art. 10(1): a unit packet or outside packaging, areas in mm², dimensions in mm. -/
structure Packet where
  /-- External front surface. -/
  frontArea : Nat
  /-- External back surface. -/
  backArea : Nat
  /-- Area of the combined health warning on the front. -/
  frontWarning : Nat
  /-- Area of the combined health warning on the back. -/
  backWarning : Nat
  /-- Art. 10(1)(d): same text warning and photograph on both sides. -/
  sameOnBothSides : Bool
  /-- Art. 10(1)(b): smoking cessation information included. -/
  cessationInfo : Bool
  /-- Art. 10(1)(e): warning at the top edge. -/
  atTopEdge : Bool
  /-- Art. 10(1)(g): height of the combined health warning, mm. -/
  warningHeight : Nat
  /-- Art. 10(1)(g): width of the combined health warning, mm. -/
  warningWidth : Nat
  deriving DecidableEq, Repr

/-- Art. 10(1)(c): the warning covers 65 % of a surface (read as at least 65 %). -/
def covers65 (warning surface : Nat) : Bool := 65 * surface ≤ 100 * warning

/-- Art. 10(1)(c): monotonicity: a larger warning still covers 65 %. -/
theorem covers65_mono {w w' s : Nat} (h : w ≤ w') (hc : covers65 w s = true) :
    covers65 w' s = true := by
  simp [covers65] at *; omega

/-- Art. 10(1)(e): the transitional exemption for the top-edge position lasts three years from
    20 May 2016. -/
def topEdgeExemptionEnd : Date := applicationDate.addMonths 36

/-- Art. 11(1): products for smoking which Member States may exempt from Art. 10 (not
    cigarettes, roll-your-own, waterpipe or heated tobacco products). -/
def mayBeExemptFromArt10 (c : Category) : Bool :=
  c.forSmoking &&
    match c with
    | .cigarette | .rollYourOwn | .waterpipe | .heated _ => false
    | _ => true

/-- Art. 10(1)(c), (d), (b), (e), (g): the combined health warning of a packet of a product in
    category `c` on date `d`, meaningful only for tobacco products for smoking not exempted under
    Art. 11(1); `topEdgeExempt` is a national tax-stamp exemption under point (e),
    relevant only until the end of the transitional period. -/
def warningCompliant (c : Category) (p : Packet) (topEdgeExempt : Bool) (d : Date) : Bool :=
  covers65 p.frontWarning p.frontArea && covers65 p.backWarning p.backArea &&
    p.sameOnBothSides && p.cessationInfo &&
    (p.atTopEdge || (topEdgeExempt && decide (d < topEdgeExemptionEnd))) &&
    (c != .cigarette || (decide (44 ≤ p.warningHeight) && decide (52 ≤ p.warningWidth)))

/-- Art. 10(1)(c): a compliant warning covers at least 65 % of the front and of the back. -/
theorem warning_area (c : Category) (p : Packet) (e : Bool) (d : Date)
    (h : warningCompliant c p e d = true) :
    65 * p.frontArea ≤ 100 * p.frontWarning ∧ 65 * p.backArea ≤ 100 * p.backWarning := by
  simp [warningCompliant, covers65] at h
  exact ⟨h.1.1.1.1.1, h.1.1.1.1.2⟩

/-- Art. 10(1)(c): the 65 % applies to each surface: 100 % on the front and 30 % on the back
    average 65 % but fail (counterexample). -/
theorem average_not_enough :
    warningCompliant .cigarette ⟨3000, 3000, 3000, 900, true, true, true, 58, 55⟩ false
      ⟨2026, 12, 11⟩ = false := by decide

/-- Art. 10(1), non-vacuity: a cigarette packet 88 mm by 55 mm with a warning 58 mm by 55 mm
    on each side complies. -/
theorem warning_witness :
    warningCompliant .cigarette ⟨4840, 4840, 3190, 3190, true, true, true, 58, 55⟩ false
      ⟨2026, 12, 11⟩ = true := by decide

/-- Art. 10(1)(g): 65 % is not enough on a small packet: a packet 50 mm by 52 mm with a warning
    33 mm by 52 mm covers 66 % but the warning is lower than 44 mm (counterexample). -/
theorem small_packet_fails :
    warningCompliant .cigarette ⟨2600, 2600, 1716, 1716, true, true, true, 33, 52⟩ false
      ⟨2026, 12, 11⟩ = false := by decide

/-! ## Art. 14: unit packets -/

/-- Art. 14(1): shape of a unit packet. -/
inductive Shape where
  /-- Cuboid. -/
  | cuboid
  /-- Cylindrical. -/
  | cylindrical
  /-- Pouch, Art. 2(31). -/
  | pouch
  /-- Any other shape. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 14(1): contents of a unit packet: number of cigarettes or weight of tobacco in
    grams. -/
structure UnitPacket where
  /-- Shape. -/
  shape : Shape
  /-- Number of cigarettes (cigarettes). -/
  sticks : Nat
  /-- Weight of tobacco in grams (roll-your-own). -/
  grams : Nat
  deriving DecidableEq, Repr

/-- Art. 14(1): shape and minimum content for cigarettes and roll-your-own tobacco; other
    categories are not regulated by Art. 14. -/
def packetCompliant (c : Category) (u : UnitPacket) : Bool :=
  match c with
  | .cigarette => u.shape == .cuboid && decide (20 ≤ u.sticks)
  | .rollYourOwn => u.shape != .other && decide (30 ≤ u.grams)
  | _ => true

/-- Art. 14(1): a cigarette packet of fewer than 20 cigarettes is non-compliant. -/
theorem small_pack_banned (u : UnitPacket) (h : u.sticks < 20) :
    packetCompliant .cigarette u = false := by
  simp [packetCompliant]; omega

/-- Art. 14(1): a cylindrical cigarette packet is non-compliant even with 20 cigarettes. -/
theorem cylindrical_cigarettes_banned : packetCompliant .cigarette ⟨.cylindrical, 20, 0⟩ = false := by
  decide

/-- Art. 14(1): a 30 g pouch of roll-your-own tobacco complies. -/
theorem pouch_30g_ok : packetCompliant .rollYourOwn ⟨.pouch, 0, 30⟩ = true := by decide

/-! ## Arts. 15 and 16: traceability and security feature -/

/-- Arts. 15(13) and 16(3): date from which the unique identifier and the security feature
    are required for a category. -/
def traceabilityFrom (c : Category) : Date :=
  if c.isCigOrRYO then traceCigarettes else traceOthers

/-- Art. 15(1) and Art. 16(1): marking of a unit packet. -/
structure Marking where
  /-- Art. 15(1): unique identifier, irremovable, indelible, not hidden. -/
  uniqueIdentifier : Bool
  /-- Art. 16(1): tamper-proof security feature with visible and invisible elements. -/
  securityFeature : Bool
  deriving DecidableEq, Repr

/-- Arts. 15(1), (13) and 16(1), (3): the marking required on date `d`. -/
def markingCompliant (c : Category) (m : Marking) (d : Date) : Bool :=
  !decide (traceabilityFrom c ≤ d) || (m.uniqueIdentifier && m.securityFeature)

/-- Arts. 15(13) and 16(3): the dates are in order: application, cigarettes, phase-out of
    flavours, other products. -/
theorem dates_in_order :
    applicationDate < traceCigarettes ∧ traceCigarettes < flavourPhaseOut ∧
      flavourPhaseOut < traceOthers := by decide

/-- Arts. 15(13) and 16(3): marking requirements bind other products later than cigarettes. -/
theorem traceability_le (c : Category) : traceCigarettes ≤ traceabilityFrom c := by
  unfold traceabilityFrom
  split
  · exact Nat.le_refl _
  · decide

/-- Art. 10(1)(e): the transitional exemption ends on 20 May 2019. -/
theorem topEdge_end : topEdgeExemptionEnd = ⟨2019, 5, 20⟩ := by decide

/-! ## Art. 17: tobacco for oral use -/

/-- Art. 17: tobacco for oral use is prohibited, except in a Member State covered by Art. 151
    of the Act of Accession of Austria, Finland and Sweden (`accessionDerogation`). -/
def oralProhibited (c : Category) (accessionDerogation : Bool) : Bool :=
  c == .oral && !accessionDerogation

/-! ## Art. 18: cross-border distance sales -/

/-- Art. 18: a retail outlet engaging in cross-border distance sales to a consumer. -/
structure DistanceSale where
  /-- Art. 18(1): the destination Member State prohibits cross-border distance sales. -/
  destinationProhibits : Bool
  /-- Art. 2(34): the retail outlet is established in a Member State. -/
  establishedInUnion : Bool
  /-- Art. 18(1): registered with the Member State of establishment. -/
  registeredEstablishment : Bool
  /-- Art. 18(1): registered with the Member State of the consumer. -/
  registeredDestination : Bool
  /-- Art. 18(2): confirmation of registration received. -/
  confirmationReceived : Bool
  /-- Art. 18(4): age verification system at the time of sale. -/
  ageVerification : Bool
  deriving DecidableEq, Repr

/-- Art. 18(1), (2), (4): the sale is lawful. -/
def distanceSaleLawful (s : DistanceSale) : Bool :=
  !s.destinationProhibits && s.registeredDestination &&
    (!s.establishedInUnion || s.registeredEstablishment) &&
    s.confirmationReceived && s.ageVerification

/-- Art. 18(1): no sale into a Member State that prohibits cross-border distance sales. -/
theorem prohibited_destination (s : DistanceSale) (h : s.destinationProhibits = true) :
    distanceSaleLawful s = false := by
  simp [distanceSaleLawful, h]

/-- Art. 18(1): an outlet established outside the Union registers only in the Member State of
    the consumer. -/
theorem third_country_outlet :
    distanceSaleLawful ⟨false, false, false, true, true, true⟩ = true := by decide

/-! ## Arts. 19 and 20(2): notification six months before placing -/

/-- Arts. 19(1) and 20(2): notification in time: the notification date plus six months is not
    after the intended placing on the market. -/
def notifiedInTime (notified placing : Date) : Bool := decide (notified.addMonths 6 ≤ placing)

/-- Art. 20(2): for e-cigarettes already on the market on 20 May 2016, the notification was due
    within six months of that date. -/
def legacyEcigDeadline : Date := applicationDate.addMonths 6

/-- Art. 20(2): the legacy deadline is 20 November 2016. -/
theorem legacyEcigDeadline_eq : legacyEcigDeadline = ⟨2016, 11, 20⟩ := by decide

/-- Arts. 19(1) and 20(2): notifying earlier keeps the notification in time (monotonicity in
    the notification date, for valid dates). -/
theorem notifiedInTime_mono {a b p : Date} (ha : a.Valid) (hb : b.Valid) (hab : a ≤ b)
    (h : notifiedInTime b p = true) : notifiedInTime a p = true := by
  unfold notifiedInTime at *
  have h1 : b.addMonths 6 ≤ p := of_decide_eq_true h
  have h2 : a.addMonths 6 ≤ b.addMonths 6 := Date.addMonths_mono ha hb hab 6
  exact decide_eq_true (Nat.le_trans h2 h1)

/-! ## Art. 20(3): electronic cigarettes and refill containers -/

/-- Art. 20: kind of related product. -/
inductive EcigKind where
  /-- Art. 2(17): refill container. -/
  | refillContainer
  /-- Art. 2(16): cartridge or tank. -/
  | cartridgeOrTank
  /-- Art. 2(16): disposable electronic cigarette. -/
  | disposable
  deriving DecidableEq, Repr

/-- Art. 20(3)(a), (b): a product containing nicotine liquid; volume in microlitres,
    nicotine concentration in micrograms per ml. -/
structure Ecig where
  /-- Kind. -/
  kind : EcigKind
  /-- Volume of nicotine-containing liquid, microlitres. -/
  volumeUl : Nat
  /-- Nicotine concentration, micrograms per ml. -/
  nicotineUgPerMl : Nat
  /-- Art. 20(1), second subparagraph: authorised under Directive 2001/83/EC or subject to
      Directive 93/42/EEC. -/
  medicinalOrDevice : Bool
  /-- Art. 20(3)(c): contains additives listed in Art. 7(6). -/
  art7_6Additive : Bool
  /-- Art. 20(3)(g): child- and tamper-proof, protected against breakage and leakage. -/
  childProof : Bool
  deriving DecidableEq, Repr

/-- Art. 20(3)(a): 10 ml for refill containers, 2 ml for cartridges and tanks, in
    microlitres. The volume of a disposable e-cigarette's own reservoir is read as a tank
    (Assumption: a disposable has a cartridge or tank). -/
def maxVolumeUl : EcigKind → Nat
  | .refillContainer => 10000
  | .cartridgeOrTank => 2000
  | .disposable => 2000

/-- Art. 20(3)(b): 20 mg/ml, in micrograms per ml. -/
def maxNicotineUgPerMl : Nat := 20000

/-- Art. 20(1), (3)(a), (b), (c), (g): the product may be placed on the market under the
    Directive; products outside its scope (Art. 20(1), second subparagraph) are not assessed. -/
def ecigCompliant (e : Ecig) : Bool :=
  e.medicinalOrDevice ||
    (decide (e.volumeUl ≤ maxVolumeUl e.kind) && decide (e.nicotineUgPerMl ≤ maxNicotineUgPerMl) &&
      !e.art7_6Additive && e.childProof)

/-- Art. 20(3)(b): a liquid above 20 mg/ml of nicotine is non-compliant (within the scope). -/
theorem ecig_nicotine_excess (e : Ecig) (hs : e.medicinalOrDevice = false)
    (h : 20000 < e.nicotineUgPerMl) : ecigCompliant e = false := by
  have h2 : decide (e.nicotineUgPerMl ≤ maxNicotineUgPerMl) = false :=
    decide_eq_false (by unfold maxNicotineUgPerMl; omega)
  simp only [ecigCompliant, hs, h2, Bool.false_or, Bool.and_false, Bool.false_and]

/-- Art. 20(3)(a): a refill container above 10 ml is non-compliant (within the scope). -/
theorem refill_volume_excess (e : Ecig) (hs : e.medicinalOrDevice = false)
    (hk : e.kind = .refillContainer) (h : 10000 < e.volumeUl) : ecigCompliant e = false := by
  simp [ecigCompliant, hs, hk, maxVolumeUl]
  omega

/-- Art. 20(3)(a): a cartridge or tank above 2 ml is non-compliant (within the scope). -/
theorem tank_volume_excess (e : Ecig) (hs : e.medicinalOrDevice = false)
    (hk : e.kind = .cartridgeOrTank) (h : 2000 < e.volumeUl) : ecigCompliant e = false := by
  simp [ecigCompliant, hs, hk, maxVolumeUl]
  omega

/-- Art. 20(3)(a), (b): a compliant product within scope meets both bounds. -/
theorem ecig_bounds (e : Ecig) (hs : e.medicinalOrDevice = false) (h : ecigCompliant e = true) :
    e.volumeUl ≤ 10000 ∧ e.nicotineUgPerMl ≤ 20000 := by
  simp [ecigCompliant, hs, maxNicotineUgPerMl, decide_eq_true_eq] at h
  have hv : maxVolumeUl e.kind ≤ 10000 := by cases e.kind <;> decide
  exact ⟨Nat.le_trans h.1.1.1 hv, of_decide_eq_true h.1.1.2⟩

/-- Art. 20(3)(a): a 5 ml refill container is fine but a 5 ml tank is not (the limit depends on
    the kind). -/
theorem tank_5ml_banned :
    ecigCompliant ⟨.refillContainer, 5000, 18000, false, false, true⟩ = true ∧
      ecigCompliant ⟨.cartridgeOrTank, 5000, 18000, false, false, true⟩ = false := by decide

end EuLaw.Health.TobaccoProducts
