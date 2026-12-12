import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026
import EuLawLean.InternalMarket.AerosolDispensers

/-!
# Directive 2007/45/EC on nominal quantities for prepacked products

ELI <https://eur-lex.europa.eu/eli/dir/2007/45/oj>, OJ L 247, 21.9.2007, pp. 17-20.
Checked on 12 December 2026 against the English OJ and the sole CELLAR consolidation
<https://eur-lex.europa.eu/eli/dir/2007/45/2007-10-11/ita> (02007L0045-20071011).
The Italian corrigendum 32007L0045R(01), OJ L 175, 2.7.2011, p. 30, concerns the
aromatised wine definition in Annex section 2. The six volume rows agree. The English
article cache therefore uses the original act, as returned by the repository fetcher.
No further textual amendment or pending amending proposal was identified.

The external shochu derogation is material even though the Annex itself is unchanged.
See <https://eur-lex.europa.eu/eli/reg/2018/1670/oj> and
<https://eur-lex.europa.eu/eli/reg/2019/787/oj>. Case C-3/99, Cidrerie Ruwet, concerned
the earlier regime (recital 3). The rule below is the express prohibition in Art. 2(1).

Assumptions and limits

* Dates supplied are valid civil dates. Fixed dates include the named day. We use the
  calendar conventions of Regulation 1182/71, Arts. 4 and 5, without weekend adjustment.
* Volumes are positive nominal contents, exact to one microlitre. The caller supplies
  legally classified goods and coherent packaging facts. There is no rounding, sampling
  of actual fills, determination of origin or reconstruction of successor CN codes.
* A decision concerns only interference on nominal-quantity grounds under this Directive.
  It cannot authorise marketing under other legislation. National ranges and compliance
  with Treaty principles are factual inputs. No State is assumed to have used an option.
-/

namespace EuLaw.InternalMarket.NominalQuantities

open EuLaw.Time EuLaw.Institutions

/-! ## When the rules apply -/

/-- Art. 10, first paragraph. Exclude publication day and count 20 calendar days
    (Regulation 1182/71, Arts. 3(1), 4(1) and 4(2)). -/
def entryIntoForce : Date :=
  Date.ofDays (Reg1182_71.Period.lastDay ⟨2007, 9, 21⟩ (.days 20))

/-- Art. 8(1), first subparagraph. Deadline for adoption and publication. -/
def transpositionDeadline : Date := ⟨2008, 10, 11⟩

/-- Art. 8(1), second subparagraph, and Art. 10, second paragraph. National measures
    apply from this date, as do Arts. 2, 6 and 7 expressly. -/
def application : Date := ⟨2009, 4, 11⟩

/-- Arts. 8(1) and 10. The implementation period separates entry from application. -/
theorem implementation_calendar :
    entryIntoForce = ⟨2007, 10, 11⟩ ∧ entryIntoForce < transpositionDeadline ∧
    transpositionDeadline < application := by decide

/-! ## The six rows of the Annex -/

/-- Art. 3 and Annex section 1. Convert whole millilitres to microlitres. -/
def ml (n : Nat) : Nat := n * 1000

/-- Art. 3 and Annex sections 1 and 2, in table order. -/
inductive Category where
  | stillWine | yellowWine | sparklingWine | liqueurWine | aromatisedWine | spiritDrinks
  deriving DecidableEq, Repr

/-- Art. 3 and Annex section 1. Endpoints and the exhaustive list inside them, in ml. -/
structure Row where
  lowerMl : Nat
  upperMl : Nat
  sizesMl : List Nat
  deriving DecidableEq, Repr

/-- Art. 3 and Annex section 1, rows 1 to 6. The interval is independent of the
    smallest and largest listed sizes. In particular both endpoints matter for yellow wine. -/
def row : Category → Row
  | .stillWine      => ⟨100, 1500, [100, 187, 250, 375, 500, 750, 1000, 1500]⟩
  | .yellowWine     => ⟨100, 1500, [620]⟩
  | .sparklingWine  => ⟨125, 1500, [125, 200, 375, 750, 1500]⟩
  | .liqueurWine    => ⟨100, 1500, [100, 200, 375, 500, 750, 1000, 1500]⟩
  | .aromatisedWine => ⟨100, 1500, [100, 200, 375, 500, 750, 1000, 1500]⟩
  | .spiritDrinks   => ⟨100, 2000, [100, 200, 350, 500, 700, 1000, 1500, 1750, 2000]⟩

/-- Art. 3 and Annex section 1. Each list is strictly increasing and contained in its
    own closed interval. No listed volume can disappear through an inconsistent bound. -/
theorem rows_well_formed (c : Category) :
    (row c).sizesMl.Pairwise (· < ·) ∧
    (row c).sizesMl.all (fun n => decide ((row c).lowerMl ≤ n ∧ n ≤ (row c).upperMl)) = true := by
  cases c <;> decide

/-- Art. 3 and Annex section 1. Both endpoints are included. -/
def inInterval (c : Category) (q : Nat) : Bool :=
  decide (ml (row c).lowerMl ≤ q ∧ q ≤ ml (row c).upperMl)

/-- Arts. 2(1) and 3, Annex section 1. Outside the interval Art. 3 imposes no size
    condition. This is the Annex alone, before the external derogation for shochu. -/
def annexAllows (c : Category) (q : Nat) : Bool :=
  !inInterval c q || decide (q ∈ (row c).sizesMl.map ml)

/-- Art. 3 and Annex section 1. For arbitrary precision within the chosen unit,
    no other nominal quantity passes inside any of the six intervals. -/
theorem inside_iff_listed {c : Category} {q : Nat} (h : inInterval c q = true) :
    annexAllows c q = true ↔ ∃ n ∈ (row c).sizesMl, ml n = q := by
  simp [annexAllows, h, List.mem_map]

/-- Arts. 2(1) and 3. Moving either side of the interval removes the size restriction. -/
theorem outside_allowed {c : Category} {q : Nat}
    (h : q < ml (row c).lowerMl ∨ ml (row c).upperMl < q) :
    annexAllows c q = true := by
  have hn : ¬ (ml (row c).lowerMl ≤ q ∧ q ≤ ml (row c).upperMl) := by omega
  simp [annexAllows, inInterval, hn]

/-- Art. 3 and Annex section 1, row 2. The yellow wine rule is a singleton,
    including when the proposed volume is exactly 100 or 1500 ml. -/
theorem yellow_wine_iff {q : Nat} (h : inInterval .yellowWine q = true) :
    annexAllows .yellowWine q = true ↔ q = ml 620 := by
  simp [annexAllows, h, row]

/-- Art. 3 and Annex section 2, row 2. Côtes du Jura, Arbois, L'Etoile,
    Château-Chalon and the residual case. -/
inductive Origin where
  | cotesDuJura | arbois | lEtoile | chateauChalon | other
  deriving DecidableEq, Repr

/-- Art. 3 and Annex section 2. The caller resolves the cited classifications and
    their legal successors. Within Regulation 1493/1999, Art. 1(2)(b), distinguish
    sparkling wine (Annex I points 15 to 18) and liqueur wine (point 14) first.
    For the residual wine class, the specified bottle is the Clavelin in Regulation
    753/2002, Annex I point 3 (see also Delegated Regulation 2019/33, Annex VII
    point 3). The proposed nominal contents are tested separately from bottle type.
    The last two rows refer to Regulation 1601/91, Art. 2(1)(a), and Regulation
    1576/89, Art. 1(2). Single distilled shochu is as in EU-Japan EPA Annex 2-D. -/
inductive Drink where
  | wine (origin : Origin) (specifiedBottle : Bool)
  | sparklingWine
  | liqueurWine
  | aromatisedWine
  | spirit (singleDistilledShochu potStill bottledInJapan : Bool)
  deriving DecidableEq, Repr

/-- Art. 3 and Annex section 2. Yellow wine takes priority over ordinary still wine only
    with both a listed designation and the specified bottle. Other inputs correspond to
    CN 2204 10, 2204 21 to 2204 29, 2205 and 2208 respectively, as cited in the Annex. -/
def category : Drink → Category
  | .wine origin bottle => if origin != .other && bottle then .yellowWine else .stillWine
  | .sparklingWine => .sparklingWine
  | .liqueurWine => .liqueurWine
  | .aromatisedWine => .aromatisedWine
  | .spirit .. => .spiritDrinks

/-- Art. 3 and Annex section 2, first two rows. Neither factor alone suffices. -/
theorem yellow_classification (o : Origin) (b : Bool) :
    category (.wine o b) = .yellowWine ↔ o ≠ .other ∧ b = true := by
  cases o <;> cases b <;> decide

/-! ## External derogation to the sixth row -/

/-- Art. 3 and Annex section 1, row 6. Distinguish the two legal bases from the
    period without a special size permission. -/
inductive ShochuBasis where
  | none | reg110_2008 | reg2019_787
  deriving DecidableEq, Repr

/-- Art. 3 and Annex section 1, row 6. Regulation 2018/1670, Arts. 1 and 2, inserted
    Art. 24a of Regulation 110/2008 from EU-Japan EPA entry (OJ L 9, 11.1.2019,
    22019X0111(01)). Regulation 2019/787, Arts. 48, 49(1) and 51(1), took over on
    25 May 2021. The earlier repeal of Chapter III did not affect Art. 24a in Chapter IV. -/
def shochuBasis (d : Date) : ShochuBasis :=
  if d < ⟨2019, 2, 1⟩ then .none
  else if d < ⟨2021, 5, 25⟩ then .reg110_2008 else .reg2019_787

/-- Art. 3, Annex section 1, row 6, derogated from by Regulation 2019/787, Art. 48
    (previously Regulation 110/2008, Art. 24a). All three facts must hold. -/
def specialSizes (d : Date) (drink : Drink) (q : Nat) : Bool :=
  shochuBasis d != .none && drink == .spirit true true true && (q == ml 720 || q == ml 1800)

/-- Arts. 2(1) and 3 with Annex section 1 and the Art. 48 shochu derogation.
    The trade rule adds two sizes, preserving every ordinary permitted size. -/
def sizeAllowed (d : Date) (drink : Drink) (q : Nat) : Bool :=
  annexAllows (category drink) q || specialSizes d drink q

/-- Art. 3, Annex section 1 and Regulation 2019/787, Art. 48. Any departure from
    the table requires the exact product, a live legal basis and one of the two sizes. -/
theorem exception_iff (d : Date) (drink : Drink) (q : Nat)
    (h : annexAllows (category drink) q = false) :
    sizeAllowed d drink q = true ↔ shochuBasis d ≠ .none ∧ drink = .spirit true true true ∧
      (q = ml 720 ∨ q = ml 1800) := by
  simp [sizeAllowed, h, specialSizes, and_assoc]

/-- Art. 3, Annex section 1, row 6. Both exceptions fall within the ordinary
    spirits interval and would fail the Annex on its own. -/
theorem shochu_sizes_need_derogation :
    inInterval .spiritDrinks (ml 720) = true ∧ inInterval .spiritDrinks (ml 1800) = true ∧
    annexAllows .spiritDrinks (ml 720) = false ∧
    annexAllows .spiritDrinks (ml 1800) = false := by decide

/-! ## The unit to be examined -/

/-- Art. 3 and Art. 5. One nominal volume of one classified product, in microlitres. -/
structure UnitPack where
  drink : Drink
  volume : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1) and (2). The first two parts are mandatory in both grouped cases.
    Multipacks may mix products. In a composite the inner packages are not for separate
    sale and the quantities are nominal shares of a single product. We assume their sum
    is the declared outer quantity. Where only the outer nominal value is known, supply
    that value directly as a single unit. -/
inductive Pack where
  | single (unit : UnitPack)
  | multipack (first second : UnitPack) (rest : List UnitPack)
  | composite (drink : Drink) (first second : Nat) (rest : List Nat)
  deriving Repr

/-- Arts. 3 and 5. For a multipack inspect every individual prepackage. For a
    composite inspect only the nominal quantity of the whole prepackage. -/
def units : Pack → List UnitPack
  | .single u => [u]
  | .multipack a b rest => a :: b :: rest
  | .composite drink a b rest => [⟨drink, a + b + rest.sum⟩]

/-- Arts. 3 and 5. Apply the relevant row and any derogation to each legal unit. -/
def packAllowed (d : Date) (p : Pack) : Bool :=
  (units p).all fun u => sizeAllowed d u.drink u.volume

/-- Art. 5(1). A single offending unit anywhere defeats the multipack, whatever
    the aggregate volume or the classification of the other units. -/
theorem offending_unit (d : Date) (a b u : UnitPack) (rest : List UnitPack)
    (hu : u ∈ a :: b :: rest) (h : sizeAllowed d u.drink u.volume = false) :
    packAllowed d (.multipack a b rest) = false := by
  unfold packAllowed
  rw [units]
  apply Bool.eq_false_iff.mpr
  intro hall
  have := List.all_eq_true.mp hall u hu
  simp [h] at this

/-- Art. 5(2). Redistribution between inner packages preserves the result when
    the outer nominal quantity stays fixed. -/
theorem same_outer_volume (d : Date) (drink : Drink) (a b x y : Nat) (r s : List Nat)
    (h : a + b + r.sum = x + y + s.sum) :
    packAllowed d (.composite drink a b r) = packAllowed d (.composite drink x y s) := by
  simp only [packAllowed, units, h]

/-! ## Temporary national options -/

/-- Art. 2(2), both subparagraphs. Other products have no such option. -/
inductive Sector where
  | milk | butter | driedPasta | coffee | whiteSugar
  deriving DecidableEq, Repr

/-- Art. 2(2). Read "until" as including the last day, in line with Regulation
    1182/71, Art. 4(3). A contrary exclusive reading differs only on that date. -/
def lastDay : Sector → Date
  | .milk | .butter | .driedPasta | .coffee => ⟨2012, 10, 11⟩
  | .whiteSugar => ⟨2013, 10, 11⟩

/-- Art. 2(2). Facts in the State concerned for the sector being assessed. "Currently"
    is an existing mandatory range when the Directive entered into force. Treaty
    compatibility, expressly recalled in the first subparagraph, is assumed necessary
    for both options. The duty to notify under Art. 9(2) is assessed separately. -/
structure NationalRule where
  alreadyMandatory : Bool
  treatyCompatible : Bool
  deriving Repr

/-- Art. 2(2) and Art. 10, second paragraph. Permission to retain a rule, without
    deciding that a State exercised it or that a particular pack breaks that rule. -/
def mayMaintain (d : Date) (s : Sector) (r : NationalRule) : Bool :=
  r.alreadyMandatory && r.treatyCompatible && decide (application ≤ d ∧ d ≤ lastDay s)

/-- Art. 2(2). Requiring strict precedence would remove exactly the final day
    of the relevant period for an otherwise qualifying national rule. -/
theorem exclusive_reading_difference (s : Sector) (d : Date)
    (hd : application ≤ d) :
    (mayMaintain d s ⟨true, true⟩ = true ∧ ¬ d < lastDay s) ↔
      d.toDays = (lastDay s).toDays := by
  simp only [mayMaintain, Bool.and_eq_true, decide_eq_true_eq, hd, true_and]
  change (d.toDays ≤ (lastDay s).toDays ∧ ¬ d.toDays < (lastDay s).toDays) ↔ _
  omega

/-- Art. 2(2). A later date in the same derogation cannot create a fresh right
    to maintain a national range. -/
theorem maintenance_at_earlier_date (s : Sector) (r : NationalRule) {d e : Date}
    (hd : application ≤ d) (hle : d ≤ e) (h : mayMaintain e s r = true) :
    mayMaintain d s r = true := by
  simp only [mayMaintain, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, hd, Nat.le_trans hle h.2.2⟩

/-- Art. 2(2). Even an existing Treaty-compatible range loses its exception
    once the white sugar period has ended. -/
theorem all_options_expired (s : Sector) (r : NationalRule) {d : Date}
    (h : lastDay .whiteSugar < d) : mayMaintain d s r = false := by
  have bound : lastDay s ≤ lastDay .whiteSugar := by cases s <;> decide
  have hn : ¬ d ≤ lastDay s := fun hd => Nat.not_le_of_lt h (Nat.le_trans hd bound)
  simp [mayMaintain, hn]

/-! ## Aerosol dispensers -/

/-- Art. 4(1). Total nominal capacity of the container in ml is a separate
    indication from the nominal volume of its contents. Clarity is a factual input. -/
structure CapacityLabel where
  container : AerosolDispensers.Container
  indicatedMl : Option Nat
  unambiguous : Bool
  deriving Repr

/-- Art. 4(1). Use the dispenser definition from Directive 75/324/EEC, Art. 2.
    Art. 4(1) itself does not impose that Directive's capacity cut-offs. -/
def capacityOk (l : CapacityLabel) : Bool :=
  !AerosolDispensers.isAerosolDispenser l.container ||
    (l.indicatedMl == some l.container.capacityMl && l.unambiguous)

/-- Art. 4(2) and Art. 8(1), with Directive 75/324/EEC, Art. 8(1)(e).
    For a dispenser subject to both instruments, discharge only the net-weight
    requirement in the existing marking test from the date of application. The
    capacity indication under Art. 4(1) is checked separately by the market decision. -/
def markingOk (d : Date) (capacityMl : Nat) (f : AerosolDispensers.Flammability)
    (flammableComponents : Bool) (m : AerosolDispensers.Marking) : Bool :=
  AerosolDispensers.markingOk capacityMl f flammableComponents
    (if application ≤ d then { m with netWeight := true } else m)

/-- Art. 4(2). Omitting the weight alone can no longer change the marking result. -/
theorem weight_optional {d : Date} (hd : application ≤ d) (cap : Nat)
    (f : AerosolDispensers.Flammability) (fc : Bool) (m : AerosolDispensers.Marking) :
    markingOk d cap f fc { m with netWeight := false } = markingOk d cap f fc m := by
  simp [markingOk, hd]

/-- Art. 4(2). The derogation leaves the net volume requirement intact. -/
theorem volume_still_required (d : Date) (cap : Nat) (f : AerosolDispensers.Flammability)
    (fc : Bool) (m : AerosolDispensers.Marking) (h : m.netVolume = false) :
    markingOk d cap f fc m = false := by
  unfold markingOk
  split <;> simp [AerosolDispensers.markingOk, h]

/-! ## Scope and market decision -/

/-- Art. 1(1) and (2), incorporating Directive 76/211/EEC, Art. 2(1) and (2).
    Assess the combination of the product and its packaging, with common sale
    circumstances across the pack. The weight and volume limits of Art. 1 of
    Directive 76/211/EEC are absent from this cross-reference. -/
structure Presentation where
  packaged : Bool
  purchaserPresent : Bool
  predetermined : Bool
  changeRequiresOpeningOrVisibleModification : Bool
  dutyFreeShop : Bool := false
  consumptionOutsideEU : Bool := false
  deriving Repr

/-- Art. 1(1), Art. 2(2) and Art. 3. Distinguish Annex products, the five
    transitional sectors, and other products including bread (recital 10). -/
inductive Product where
  | annex (pack : Pack)
  | transitional (sector : Sector) (rule : NationalRule)
  | other
  deriving Repr

/-- Art. 1(2). The duty-free exclusion is confined to the Annex. -/
def listed : Product → Bool
  | .annex _ => true
  | _ => false

/-- Art. 1. Both sale conditions must hold together for the exclusion to operate. -/
def inScope (p : Presentation) (product : Product) : Bool :=
  p.packaged && !p.purchaserPresent && p.predetermined &&
    p.changeRequiresOpeningOrVisibleModification &&
    !(listed product && p.dutyFreeShop && p.consumptionOutsideEU)

/-- Arts. 2(1), 3 and 5. Only goods listed in the Annex face an EU size restriction. -/
def euSizeOk (d : Date) : Product → Bool
  | .annex pack => packAllowed d pack
  | _ => true

/-- Arts. 1 to 4. A national option does not imply refusal. A capacity defect
    identifies a labelling obligation, independently of any sanctions. -/
inductive Decision where
  | beforeApplication | outsideScope | sizeProhibited | capacityDefect
  | nationalOption | freeMovement
  deriving DecidableEq, Repr

/-- Arts. 1 to 5 and Art. 8(1). Assess one offer. Supply a label for a dispenser
    even when its indication is missing. For simultaneous defects the size bar
    is reported first. The distinct marking test for Directive 75/324/EEC concerns
    matters beyond the nominal-quantity grounds assessed here. -/
def assess (d : Date) (p : Presentation) (goods : Product)
    (label : Option CapacityLabel := none) : Decision :=
  if d < application then .beforeApplication
  else if !inScope p goods then .outsideScope
  else if !euSizeOk d goods then .sizeProhibited
  else if label.any (fun l => !capacityOk l) then .capacityDefect
  else if let .transitional sector rule := goods then
    if mayMaintain d sector rule then .nationalOption else .freeMovement
  else .freeMovement

/-- Arts. 1 to 3 and 5. For in-scope Annex products without an aerosol issue,
    free movement on these grounds is equivalent to compliance by every legal unit. -/
theorem free_movement_iff {d : Date} {p : Presentation} {pack : Pack}
    (hd : application ≤ d) (hs : inScope p (.annex pack) = true) :
    assess d p (.annex pack) = .freeMovement ↔
      ∀ u ∈ units pack, sizeAllowed d u.drink u.volume = true := by
  have hn : ¬ d < application := Nat.not_lt_of_le hd
  simp [assess, hn, hs, euSizeOk, packAllowed]

/-- Art. 2(2). For an in-scope non-aerosol, a State may only continue an existing
    Treaty-compatible rule during the period for that sector. -/
theorem national_option_iff {d : Date} {p : Presentation} (s : Sector) (r : NationalRule)
    (hd : application ≤ d) (hs : inScope p (.transitional s r) = true) :
    assess d p (.transitional s r) = .nationalOption ↔
      r.alreadyMandatory = true ∧ r.treatyCompatible = true ∧ d ≤ lastDay s := by
  have hn : ¬ d < application := Nat.not_lt_of_le hd
  simp [assess, hn, hs, euSizeOk, mayMaintain, hd, and_assoc]

/-- Arts. 2(1) and 2(2). Once both periods have ended, the national option
    cannot qualify free movement for any of the five sectors. -/
theorem transitional_free {d : Date} {p : Presentation} (s : Sector) (r : NationalRule)
    (hd : lastDay .whiteSugar < d) (hs : inScope p (.transitional s r) = true) :
    assess d p (.transitional s r) = .freeMovement := by
  have ha : application ≤ lastDay .whiteSugar := by decide
  have hn : ¬ d < application := Nat.not_lt_of_le (Nat.le_trans ha (Nat.le_of_lt hd))
  simp [assess, hn, hs, euSizeOk, all_options_expired s r hd]

/-! ## Repeals, metrology and implementation -/

/-- Art. 6 and Art. 10, second paragraph. CELEX identifiers of the two directives
    repealed by this act at the given date. -/
def repealed (d : Date) : List String :=
  if application ≤ d then ["31975L0106", "31980L0232"] else []

/-- Art. 7 and Art. 10, second paragraph. Effect on Art. 1 of Directive 76/211/EEC.
    Given a prepackage intended for sale in constant units predetermined by the packer,
    q is its nominal weight in mg or volume in microlitres. The exemption for the liquids
    formerly covered by Directive 75/106/EEC disappears. The other limits stay in place. -/
def metrologyScope (d : Date) (formerLiquid : Bool) (q : Nat) : Bool :=
  (!formerLiquid || decide (application ≤ d)) && decide (5000 ≤ q ∧ q ≤ 10000000)

/-- Arts. 6, 7 and 10. For these liquids, once the other metrology conditions
    hold, the repeal and removal of the exclusion take effect on the same day. -/
theorem simultaneous_switch (d : Date) (q : Nat) (hq : 5000 ≤ q ∧ q ≤ 10000000) :
    metrologyScope d true q = true ↔ "31975L0106" ∈ repealed d := by
  by_cases h : application ≤ d <;> simp [metrologyScope, hq, repealed, h]

/-- Art. 8(1) and (2). The adopting State supplies dates and evidence. "Forthwith"
    is a factual assessment. The State chooses the method of reference. -/
structure Transposition where
  adopted : Date
  published : Date
  applicableFrom : Date
  informedCommissionForthwith : Bool
  referenceInMeasures : Bool
  referenceAtPublication : Bool
  mainTextsCommunicated : Bool
  deriving Repr

/-- Art. 8(1) and (2). Check the measures needed to implement the Directive, the
    alternative reference methods and the two separate Commission communications. -/
def transpositionOk (t : Transposition) : Bool :=
  decide (t.adopted ≤ transpositionDeadline ∧ t.published ≤ transpositionDeadline) &&
    t.applicableFrom == application && t.informedCommissionForthwith &&
    (t.referenceInMeasures || t.referenceAtPublication) && t.mainTextsCommunicated

/-- Art. 9(1). The first report is due by 11 October 2015. Subsequent deadlines
    follow the statutory ten-year cycle independently of actual submission dates. -/
def reportDue (n : Nat) : Date := ⟨2015 + 10 * n, 10, 11⟩

/-- Art. 9(1). Consecutive deadlines keep the day and month ten years apart. -/
theorem report_cycle (n : Nat) :
    reportDue (n + 1) = ⟨(reportDue n).year + 10, (reportDue n).month, (reportDue n).day⟩ := by
  simp [reportDue, Nat.mul_add, Nat.add_assoc]

/-- Art. 9(1). Commission evidence for a particular reporting cycle. The submission
    date is the date by which all indicated recipients had received the report. -/
structure Report where
  submitted : Date
  parliament : Bool
  council : Bool
  economicAndSocialCommittee : Bool
  coversApplicationAndEffects : Bool
  revisionNecessary : Bool
  proposalAttached : Bool
  deriving Repr

/-- Art. 9(1). All three recipients are mandatory. The revision proposal is conditional. -/
def reportOk (n : Nat) (r : Report) : Bool :=
  decide (r.submitted ≤ reportDue n) && r.parliament && r.council &&
    r.economicAndSocialCommittee && r.coversApplicationAndEffects &&
    (!r.revisionNecessary || r.proposalAttached)

/-- Art. 9(2). The sector, period, mandatory range and interval actually used by
    a Member State. Use ml for milk and grams for solids, and compare the sizes
    in canonical ascending order. This record serves to compare the notification
    to the practice, independently of whether that practice was lawful. -/
structure RetainedRange where
  sector : Sector
  first : Date
  last : Date
  sizes : List Nat
  lower : Nat
  upper : Nat
  deriving DecidableEq, Repr

/-- Art. 9(2). For each retained range, the Commission must receive all four
    particulars by 11 April 2009. Allow more than one communication per State. -/
def notificationOk (applied : List RetainedRange) (notices : List (Date × RetainedRange)) :
    Bool :=
  applied.all fun r => notices.any fun msg => decide (msg.1 ≤ application) && msg.2 == r

/-- Art. 9(2). One timely communication per actual derogation is necessary and
    sufficient. A missing range cannot be made good by repeating a different one. -/
theorem notification_iff (applied : List RetainedRange) (notices : List (Date × RetainedRange)) :
    notificationOk applied notices = true ↔
      ∀ r ∈ applied, ∃ msg ∈ notices, msg.1 ≤ application ∧ msg.2 = r := by
  simp [notificationOk]

/-- Art. 9(3). Evidence of the Commission's monitoring of Art. 2(2). Supply the
    date of observation after transposition and the State reports used. The result
    of considering follow-up may be negative. No duty to extend a range follows. -/
structure Monitoring where
  ownFindingsUsed : Bool
  reportsUsed : List MemberState
  marketObserved : Date
  followUpConsideredInLightOfResults : Bool
  deriving Repr

/-- Art. 9(3). Assess a monitoring exercise given the transposition date and the
    list of States concerned whose reports are available. Observation is assumed to
    be on a later civil day. The adequacy of the evidence is external. -/
def monitoringOk (transposed : Date) (concerned : List MemberState) (m : Monitoring) : Bool :=
  m.ownFindingsUsed && concerned.all (fun s => decide (s ∈ m.reportsUsed)) &&
    decide (transposed < m.marketObserved) && m.followUpConsideredInLightOfResults

/-- Art. 11. The Directive addresses every Member State. Use the shared present-day
    membership for current addressees. Historical membership is not inferred from it. -/
def addressees : List MemberState := allStates

/-- Art. 11. No Member State in the shared enumeration is excluded. -/
theorem every_member_addressed (s : MemberState) : s ∈ addressees := by
  cases s <;> decide

end EuLaw.InternalMarket.NominalQuantities
