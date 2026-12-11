import EuLawLean.Time.Reg1182_71
import EuLawLean.Chemicals.Articles
import EuLawLean.Chemicals.CLP
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 649/2012 (PIC Regulation): export and import of hazardous chemicals

ELI: <http://data.europa.eu/eli/reg/2012/649/oj>. Source: consolidated version
02012R0649-20261001 (1 October 2026), retrieved from CELLAR. It includes all ten amending acts
recorded by CELLAR (M1 Delegated Regulation (EU) No 1078/2014 to M10 Delegated Regulation
(EU) 2026/1278 of 9 June 2026, OJ L, 12.8.2026); all of them are delegated acts amending the
Annexes (Annex I, Annex V and, for M7 to M10, other Annexes under Art. 23(4)). The Articles
modelled here are those of the 2012 text. No amending act is dated after the consolidated
version. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(2): exclusions (narcotics, radioactive materials, wastes, chemical weapons, food,
  feedingstuffs, GMOs, medicinal products save Art. 3(5)(b)). Art. 2(3): chemicals exported for
  research or analysis in quantities unlikely to affect health or the environment and not
  exceeding 10 kg from each exporter to each importing country per calendar year are outside the
  Regulation, but need a special reference identification number in the export declaration.
* Art. 3(4), (7) to (11): articles, chemicals subject to export notification, qualifying for PIC
  notification, subject to the PIC procedure, banned and severely restricted chemicals.
* Art. 7(2) and Annex I: Part 1 export notification, Part 2 PIC notification (also Part 1), Part 3
  PIC procedure. Annex I, Part 2, heading: Part 2 does not include chemicals already in Part 3.
* Art. 8(1): Part 1 substances, and mixtures containing them at a concentration that triggers CLP
  labelling, regardless of intended use. Art. 8(2): the exporter notifies the designated national
  authority (DNA) of its Member State no later than 35 days before the expected date of the first
  export, then of the first export each calendar year no later than 35 days before it; the DNA
  forwards a complete notification to the Agency (ECHA) no later than 25 days before; ECHA ensures
  receipt by the importing country no later than 15 days before. Art. 8(3): no acknowledgement of
  the first notification within 30 days of dispatch triggers a second notification by ECHA.
  Art. 8(4): a new (revised) notification after amendments of Union legislation on marketing, use
  or labelling, or a change of mixture composition altering the label. Art. 8(5): emergency
  exemption; consultation of the Commission deemed made without dissent within 10 days.
  Art. 8(6): the obligations cease for PIC chemicals once the importing Party has given its import
  response and the Commission has forwarded it, unless that Party explicitly requires continued
  notification; or once the importing country has waived notification and the waiver has been
  forwarded.
* Art. 9(1): notifications received are in the Database within 15 days; the DNA of the importing
  Member State gets a copy within 10 days.
* Art. 10(1): annual report of quantities exported in the preceding year, during the first quarter.
* Art. 11(2): PIC notification no later than 90 days after the date on which the final regulatory
  action is to be applied; Art. 11(4): information within 60 days of the request; Art. 11(5):
  amendments notified no later than 60 days after application.
* Art. 13(1): Union import decision no later than nine months after dispatch of the decision
  guidance document.
* Art. 14(4): exporters comply with import responses no later than six months after the
  Secretariat first informs the Commission. Art. 14(6): Part 2 or 3 substances, and mixtures
  containing them at a CLP labelling concentration, are not exported unless (a) explicit consent
  was sought and received, or (b) for Part 3, the latest circular shows that the importing Party
  consents; for Part 2 chemicals exported to OECD countries the DNA may, case by case, waive
  explicit consent if the chemical is licensed, registered or authorised there; reminders after
  30 days. Art. 14(7): the DNA may let the export proceed if no evidence of a ban in the importing
  country exists, no response to the request was received within 60 days after all reasonable
  efforts, and (a) the chemical is licensed, registered or authorised there, or (b) the intended
  use is outside the listed category and the chemical was used or imported there in the last five
  years; for Part 3, (b) is not available for CMR 1A/1B, PBT or vPvB chemicals. Art. 14(8):
  explicit consent is renewed by the end of the third calendar year after it was given (unless its
  terms say otherwise), with 12 more months pending a response to a new request; a decision under
  Art. 14(7) is valid for at most 12 months. Art. 14(10): no export later than six months before
  the expiry date, unless impracticable.
* Art. 15(1): articles containing Part 2 or 3 substances unreacted, or mixtures containing them at
  a CLP labelling concentration, are subject to export notification. Art. 15(2): chemicals and
  articles listed in Annex V are not exported.
* Art. 16(2): transit information to the DNA no later than 30 days before the first transit and
  8 days before each subsequent one; Art. 16(4): forwarded no later than 15 days before the first.
* Art. 17(1), (3), (4): CLP packaging and labelling unless conflicting with the importing country's
  requirements, safety data sheet, languages.
* Art. 19(1), (2): reference identification numbers in the export declaration (ordinary number
  for notified exports, special number for exempted or ceased ones).
* Art. 23(2): inclusion in Part 1 if banned or severely restricted in any subcategory; in Part 2
  if banned or severely restricted at the level of the category (pesticides, industrial
  chemicals).
* Art. 31: entry into force on the twentieth day after publication (OJ L 201, 27.7.2012), that is
  16 August 2012; application from 1 March 2014.

## Differences from the brief

* Art. 8(2): the importing country does not acknowledge as a condition of export; Art. 8(3) only
  makes ECHA send a second notification if no acknowledgement of the first notification is
  received within 30 days. ECHA (not the DNA) must also ensure receipt 15 days before the export.
* Art. 14(7): the 60-day route is a discretionary DNA decision, subject to the absence of evidence
  of a ban in the importing country and to condition (a) or (b), and lasts at most 12 months
  (Art. 14(8)(b)).
* Art. 15(2) applies only within the scope of the Regulation: under Art. 2(2) and 2(3) the
  Regulation, including the export ban, does not apply (for instance up to 10 kg of a chemical for
  research or analysis). The theorem `annexV_never_exported` therefore assumes `inScope`, and
  `research_annexV_outside` shows the gap.

## Assumptions

* "No later than k days before the export" is read as at least k calendar days between the act
  and the export day; Reg 1182/71 has no rule on periods counted backwards from a future event.
  Forward periods ("within 30 days", "60 days", "12 months", "nine months") use
  `Reg1182_71.Period.lastDay` (Art. 3(1) and (2)), without the Art. 3(4) extension to the next
  working day, because the relevant holidays are often those of a third country.
* Art. 8(2): the model checks the notification of the first export of each calendar year (and of
  any export needing a revision under Art. 8(4)); later exports of the same year are covered by
  it. The duties of the DNA and ECHA (25 and 15 days) are checked separately and do not condition
  the lawfulness of the export, since the text does not make them conditions.
* Art. 8(5) exemption is modelled only as a full exemption (input).
* Art. 14(4): the import response binds exports from the day six months after the Secretariat's
  information (Art. 3(2)(c) of Reg 1182/71 for the month count).
* Art. 14(6): the OECD waiver applies only to Part 2 chemicals (Part 2 excludes Part 3 chemicals
  by its heading).
* Art. 14(8)(a): the explicit consent is valid up to 31 December of the third calendar year after
  the year it was given; the continuation runs 12 months from the end of that period.
* Art. 14(10): "not later than six months before its expiry date" is read as: the export date plus
  six months (Date.addMonths) is not after the expiry date.
* Art. 23(2): a category is banned or severely restricted when at least one of its subcategories
  is and each of its subcategories is either banned or severely restricted or has no use (the
  model's `notUsed`), e.g. atrazine, banned as a plant protection product (p(1)) and listed in
  Part 2 as a pesticide.
* "A concentration that triggers labelling obligations under Regulation (EC) No 1272/2008" is an
  input; `Form.mixtureOfGcl` computes it with the CLP generic and specific concentration limits
  (`EuLaw.Chemicals.CLP.triggers`) where the listed substance carries such a classification.
* Annex V is a selection of entries (data); the per-entry exceptions (e.g. PFOS as mist
  suppressant, mercury compounds for laboratory research) are an input `annexV`, true when the
  chemical or article falls under an entry and none of its exceptions applies.
* Qualitative conditions (evidence from official sources, reasonable efforts, complete
  notification, OECD licensing, DNA discretion) are Boolean inputs.

Not modelled: the Database and the tasks of ECHA and the Commission (Arts. 4 to 6, 12, 18, 20
to 22, 24 to 27), penalties (Art. 28), Art. 29 transitional reading of CLP references, repeal of
Reg 689/2008 (Art. 30), Annexes II to IV and VI (information requirements, transit list), the
annual information of importers in Art. 10(1) second subparagraph, the fees of Art. 8(8).
-/

namespace EuLaw.Chemicals.PIC

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Art. 31) -/

/-- Art. 31: publication in the Official Journal (OJ L 201, 27.7.2012, p. 60). -/
def published : Date := ⟨2012, 7, 27⟩

/-- Art. 31, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 31, second paragraph: the Regulation applies from 1 March 2014. -/
def application : Date := ⟨2014, 3, 1⟩

/-- Art. 31: entry into force on 16 August 2012. -/
theorem entryIntoForce_eq : entryIntoForceDate = ⟨2012, 8, 16⟩ := by decide

/-- Art. 31: entry into force precedes application. -/
theorem entryIntoForce_before_application : entryIntoForceDate < application := by decide

/-! ## Scope (Art. 2) and objects (Art. 3) -/

/-- Art. 2(2)(a) to (h): exclusions from the Regulation. `medicinal` covers only products not
    covered by Art. 3(5)(b) (Art. 2(2)(h)). -/
inductive Excluded where
  | narcotics | radioactive | waste | chemicalWeapons | food | feed | gmo | medicinal
  deriving DecidableEq, Repr

/-- Art. 3(1), (2), (3) and (4): what is exported. `mixture t`: a mixture containing the listed
    substance, `t` meaning a concentration that triggers labelling obligations under Regulation
    (EC) No 1272/2008 (Arts. 8(1), 14(6), 15(1)(b)). `article u`: an article (Art. 3(4)), `u`
    meaning it contains a substance of Part 2 or 3 of Annex I in unreacted form, or a mixture
    containing one at such a concentration (Art. 15(1)). -/
inductive Form where
  | substance
  | mixture (labelTriggered : Bool)
  | article (containsListed : Bool)
  deriving DecidableEq, Repr

/-- Art. 3(1) and 3(4): substances and mixtures are chemicals; articles are not. -/
def Form.isChemical : Form → Bool
  | .substance | .mixture _ => true
  | .article _ => false

/-- Arts. 8(1) and 14(6): a mixture whose listed component carries a classification with a
    generic or specific concentration limit under CLP triggers classification, hence labelling,
    when the concentration reaches the limit (reuses `EuLaw.Chemicals.CLP.triggers`). -/
def Form.mixtureOfGcl (c : CLP.GclComponent) : Form := .mixture (CLP.triggers c.cls [c])

/-- Art. 2(3): 10 kg, in grams. -/
def researchCapGrams : Nat := 10000

/-- Art. 2(3), first subparagraph: chemicals exported for research or analysis in quantities
    unlikely to affect human health or the environment (`research`) and not exceeding 10 kg from
    the exporter to the importing country in the calendar year (`grams`, this export included). -/
def researchExempt (f : Form) (research : Bool) (grams : Nat) : Bool :=
  f.isChemical && research && decide (grams ≤ researchCapGrams)

/-- Art. 2(3): a smaller quantity stays exempt. -/
theorem researchExempt_mono (f : Form) (r : Bool) {a b : Nat} (hab : a ≤ b)
    (h : researchExempt f r b = true) : researchExempt f r a = true := by
  simp only [researchExempt, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1, by omega⟩

/-- Art. 2(3): articles never benefit from the research exemption (it concerns chemicals). -/
theorem research_not_articles (u r : Bool) (g : Nat) :
    researchExempt (.article u) r g = false := rfl

/-! ## Annex I (Arts. 7 and 23) -/

/-- Art. 7(2) and Annex I: the Parts in which a chemical is listed. -/
structure Listing where
  part1 : Bool := false
  part2 : Bool := false
  part3 : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(2), second subparagraph, and Annex I: Part 2 chemicals are also in Part 1 (export
    notification), and Part 2 does not include chemicals already in Part 3 (heading of Part 2). -/
def Listing.WellFormed (l : Listing) : Bool := (!l.part2 || l.part1) && !(l.part2 && l.part3)

/-- Art. 7(2): a well-formed Part 2 listing is also a Part 1 listing. -/
theorem Listing.part1_of_part2 (l : Listing) (hw : l.WellFormed = true) (h2 : l.part2 = true) :
    l.part1 = true := by
  simp [Listing.WellFormed, h2] at hw
  exact hw.1

/-- Art. 3(10) and (11): status of a chemical in a subcategory after Union final regulatory
    action. `notUsed`: the chemical has no use in that subcategory. -/
inductive Restriction where
  | allowed | notUsed | severelyRestricted | banned
  deriving DecidableEq, Repr

/-- Art. 3(10) and (11): banned or severely restricted. -/
def Restriction.bsr : Restriction → Bool
  | .severelyRestricted | .banned => true
  | _ => false

/-- Art. 3(5), (6) and Art. 23(2): status in the four subcategories: p(1) plant protection
    products, p(2) other pesticides, i(1) industrial chemicals for professionals, i(2) for the
    public. -/
structure UnionAction where
  p1 : Restriction := .allowed
  p2 : Restriction := .allowed
  i1 : Restriction := .allowed
  i2 : Restriction := .allowed
  deriving DecidableEq, Repr

/-- Art. 23(2), first subparagraph: banned or severely restricted in any subcategory, hence
    included in Part 1 of Annex I. -/
def qualifiesPart1 (a : UnionAction) : Bool := [a.p1, a.p2, a.i1, a.i2].any Restriction.bsr

/-- Art. 23(2), second subparagraph (see Assumptions): banned or severely restricted at the level
    of a category made of the subcategories `x` and `y`. -/
def categoryBsr (x y : Restriction) : Bool :=
  (x.bsr || y.bsr) && (x.bsr || x == .notUsed) && (y.bsr || y == .notUsed)

/-- Art. 23(2), second subparagraph: qualifies for PIC notification, hence Part 2 of Annex I
    (unless already in Part 3, heading of Part 2). -/
def qualifiesPart2 (a : UnionAction) : Bool := categoryBsr a.p1 a.p2 || categoryBsr a.i1 a.i2

/-- Helper for Art. 23(2): a category-level restriction has a restricted subcategory. -/
theorem categoryBsr_some (x y : Restriction) (h : categoryBsr x y = true) :
    x.bsr = true ∨ y.bsr = true := by
  simp only [categoryBsr, Bool.and_eq_true, Bool.or_eq_true] at h
  exact h.1.1

/-- Art. 23(2): every chemical qualifying for Part 2 also qualifies for Part 1. -/
theorem part2_imp_part1 (a : UnionAction) (h : qualifiesPart2 a = true) :
    qualifiesPart1 a = true := by
  simp only [qualifiesPart2, Bool.or_eq_true] at h
  rcases h with h | h
  · rcases categoryBsr_some _ _ h with h' | h' <;> simp [qualifiesPart1, h']
  · rcases categoryBsr_some _ _ h with h' | h' <;> simp [qualifiesPart1, h']

/-! ## Annex V (Art. 15(2)) -/

/-- Annex V: Part 1 (persistent organic pollutants under the Stockholm Convention) or Part 2
    (other chemicals and articles, in particular mercury). -/
inductive AnnexVPart where
  | pops | other
  deriving DecidableEq, Repr

/-- Annex V: one entry (description and part); exceptions stated in the entry are not data. -/
structure AnnexVEntry where
  name : String
  part : AnnexVPart
  deriving DecidableEq, Repr

/-- Annex V, a selection of entries in the version of 1 October 2026 (Part 1 has entries from
    aldrin to methoxychlor, Part 2 thirteen mercury entries). -/
def annexV : List AnnexVEntry :=
  [⟨"Aldrin", .pops⟩, ⟨"Chlordane", .pops⟩, ⟨"Chlordecone", .pops⟩, ⟨"Dicofol", .pops⟩,
   ⟨"Dieldrin", .pops⟩, ⟨"DDT", .pops⟩, ⟨"Endosulfan", .pops⟩, ⟨"Endrin", .pops⟩,
   ⟨"Heptachlor", .pops⟩, ⟨"Hexachlorobenzene", .pops⟩, ⟨"Mirex", .pops⟩,
   ⟨"Pentachlorophenol and its salts and esters", .pops⟩,
   ⟨"PFHxS, its salts and PFHxS-related compounds", .pops⟩,
   ⟨"PFOA, its salts and PFOA-related compounds", .pops⟩,
   ⟨"PFOS, its salts and perfluorooctane sulfonyl fluoride", .pops⟩,
   ⟨"Polychlorinated biphenyls (PCBs)", .pops⟩, ⟨"Short-chain chlorinated paraffins", .pops⟩,
   ⟨"Toxaphene", .pops⟩, ⟨"UV-328", .pops⟩, ⟨"Dechlorane Plus", .pops⟩,
   ⟨"Methoxychlor", .pops⟩,
   ⟨"Cosmetic soaps containing mercury", .other⟩,
   ⟨"Metallic mercury (at least 95 % by weight)", .other⟩,
   ⟨"Mercury compounds (entry 3)", .other⟩,
   ⟨"Batteries or accumulators with more than 0,0005 % of mercury by weight", .other⟩,
   ⟨"Cosmetics with mercury and mercury compounds", .other⟩]

/-- Annex V: the entry named `n` is in the (selected) list. -/
def inAnnexV (n : String) : Bool := annexV.any (·.name == n)

/-! ## The export case -/

/-- Art. 8(6): facts on which the export notification obligations cease. -/
structure CessationFacts where
  /-- Art. 8(6)(b): the importing country is a Party to the Convention. -/
  importerIsParty : Bool := false
  /-- Art. 8(6)(b): it has given the Secretariat its import response (Art. 10(2) Convention). -/
  importResponseGiven : Bool := false
  /-- Art. 8(6)(c): the Commission was informed and forwarded the response. -/
  responseForwarded : Bool := false
  /-- Art. 8(6), second subparagraph: the Party explicitly requires continued notification. -/
  continuedNotificationRequired : Bool := false
  /-- Art. 8(6), third subparagraph (a): the importing country waived notification. -/
  waiverByImporter : Bool := false
  /-- Art. 8(6), third subparagraph (b): the waiver was forwarded and is in the Database. -/
  waiverForwarded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14(7): facts on which the DNA may let an export proceed without explicit consent. -/
structure WaiverFacts where
  /-- Art. 14(6)(a): date of the request for explicit consent. -/
  requested : Date
  /-- Art. 14(7): a response was received within the 60 days. -/
  responseReceived : Bool := false
  /-- Art. 14(7): all reasonable efforts were made. -/
  reasonableEfforts : Bool := true
  /-- Art. 14(7): evidence from official sources of a ban or severe restriction in the importing
      country. -/
  evidenceOfBan : Bool := false
  /-- Art. 14(7)(a): evidence that the chemical is licensed, registered or authorised there. -/
  licensed : Bool := false
  /-- Art. 14(7)(b): intended use outside the listed category, confirmed by the importer. -/
  useOutsideListedCategory : Bool := false
  /-- Art. 14(7)(b): used in or imported into the country in the last five years. -/
  usedInLastFiveYears : Bool := false
  /-- Art. 14(7), second subparagraph: CLP and REACH Annex XIII hazard profile. -/
  hazards : REACH.Articles.Hazards := {}

/-- Art. 14(6) and (7): the basis on which the export of a Part 2 or 3 chemical proceeds. -/
inductive ConsentBasis where
  /-- Art. 14(6)(a) and 14(8)(a): explicit consent given on `givenOn`; `terms`: end of validity
      set by its terms, if any; `newRequestPending`: a new request awaits a response. -/
  | explicitConsent (givenOn : Date) (terms : Option Date) (newRequestPending : Bool)
  /-- Art. 14(6)(b): the latest circular shows that the importing Party consents. -/
  | circular (consents : Bool)
  /-- Art. 14(6), second subparagraph: OECD waiver (licensed there, DNA decision). -/
  | oecd (licensedThere : Bool) (dnaDecision : Bool)
  /-- Art. 14(7) and 14(8)(b): DNA decision of `decided` after no response. -/
  | noResponse (w : WaiverFacts) (decided : Date) (dnaDecision : Bool) (responseSince : Bool)
  /-- No basis. -/
  | absent

/-- One export of a chemical or article from the Union to one importing country (Arts. 2, 8, 14,
    15). -/
structure ExportCase where
  /-- Expected date of export. -/
  exportDate : Date
  /-- Art. 2(2). -/
  excluded : Option Excluded := none
  /-- Art. 2(3): research or analysis, in quantities unlikely to affect health or environment. -/
  research : Bool := false
  /-- Art. 2(3): grams exported to the importing country this calendar year, this export
      included. -/
  gramsThisYear : Nat := 0
  form : Form := .substance
  listing : Listing := {}
  /-- Art. 15(2): falls under an Annex V entry, no exception of the entry applying. -/
  annexV : Bool := false
  /-- Art. 8(2): earlier exports of the chemical to the same country. -/
  priorExports : List Date := []
  /-- Art. 8(4): a revised notification is needed. -/
  revision : Bool := false
  /-- Art. 8(2): date of the exporter's notification to the DNA covering this export. -/
  notifiedOn : Option Date := none
  /-- Art. 8(5): emergency exemption granted. -/
  emergencyExemption : Bool := false
  cessation : CessationFacts := {}
  /-- Art. 14(6), second subparagraph: importing country is an OECD country. -/
  importerOecd : Bool := false
  consent : ConsentBasis := .absent
  /-- Art. 14(10): expiry date, if any. -/
  expiry : Option Date := none
  /-- Art. 14(10): intrinsic properties make the six-month rule impracticable. -/
  expiryImpracticable : Bool := false

/-- Arts. 2(2), 2(3) and 31: the Regulation applies to the export. -/
def inScope (c : ExportCase) : Bool :=
  decide (application.toDays ≤ c.exportDate.toDays) && c.excluded.isNone &&
    !researchExempt c.form c.research c.gramsThisYear

/-! ## Export notification (Arts. 8 and 15(1)) -/

/-- Art. 8(2): 35 days (exporter to DNA). -/
def notifyLead : Nat := 35
/-- Art. 8(2): 25 days (DNA to ECHA). -/
def forwardLead : Nat := 25
/-- Art. 8(2): 15 days (receipt by the importing country). -/
def receiptLead : Nat := 15

/-- Art. 8(2): an act done on `act` is "no later than `k` days before" `exportDate`. -/
def timely (act exportDate : Date) (k : Nat) : Bool := decide (act.toDays + k ≤ exportDate.toDays)

/-- Art. 8(2): the last day on which an act due `k` days before `exportDate` can be done. -/
def latestDate (exportDate : Date) (k : Nat) : Date := Date.ofDays (exportDate.toDays - k)

/-- Art. 8(2): timeliness is acting on or before the latest date. -/
theorem timely_iff_le_latest (act e : Date) (k : Nat) (hk : k ≤ e.toDays) :
    timely act e k = true ↔ act.toDays ≤ (latestDate e k).toDays := by
  unfold timely latestDate
  rw [(Date.ofDays_spec _).2]
  simp only [decide_eq_true_eq]
  omega

/-- Art. 8(2): an earlier act is also timely. -/
theorem timely_mono {a b : Date} (e : Date) (k : Nat) (hab : a.toDays ≤ b.toDays)
    (h : timely b e k = true) : timely a e k = true := by
  simp only [timely, decide_eq_true_eq] at *
  omega

/-- Art. 8(2): the three latest dates are 10 days apart, in the order exporter, DNA, ECHA. -/
theorem art8_deadlines_ordered (e : Date) (h : notifyLead ≤ e.toDays) :
    (latestDate e notifyLead).toDays + 10 = (latestDate e forwardLead).toDays ∧
    (latestDate e forwardLead).toDays + 10 = (latestDate e receiptLead).toDays := by
  unfold latestDate notifyLead forwardLead receiptLead at *
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  omega

/-- Arts. 8(1) and 15(1): export notification applies to Part 1 substances, mixtures containing
    them at a CLP labelling concentration, and articles containing Part 2 or 3 substances. -/
def notificationApplies : Listing → Form → Bool
  | l, .substance => l.part1
  | l, .mixture t => l.part1 && t
  | l, .article u => (l.part2 || l.part3) && u

/-- Art. 8(6): the obligations of Art. 8(2) to (4) have ceased. -/
def ceased (l : Listing) (f : CessationFacts) : Bool :=
  (l.part3 && f.importerIsParty && f.importResponseGiven && f.responseForwarded &&
      !f.continuedNotificationRequired) ||
    (f.waiverByImporter && f.waiverForwarded)

/-- Art. 8(6), second subparagraph: a Party requiring continued notification keeps the
    obligations alive unless it waived notification (third subparagraph). -/
theorem continued_notification_kept (l : Listing) (f : CessationFacts)
    (hc : f.continuedNotificationRequired = true) (hw : f.waiverByImporter = false) :
    ceased l f = false := by
  simp [ceased, hc, hw]

/-- Art. 8(6)(a): the first route concerns only chemicals subject to the PIC procedure. -/
theorem ceased_needs_pic_or_waiver (l : Listing) (f : CessationFacts) (h3 : l.part3 = false)
    (hw : f.waiverByImporter = false) : ceased l f = false := by
  simp [ceased, h3, hw]

/-- Art. 8(2): no earlier export of the chemical to that country in the same calendar year. -/
def firstOfYear (prior : List Date) (e : Date) : Bool :=
  !(prior.any (fun p => p.year == e.year && decide (p.toDays < e.toDays)))

/-- Arts. 8(2), 8(4), 8(5), 8(6): this export must be preceded by a notification. -/
def notificationRequired (c : ExportCase) : Bool :=
  notificationApplies c.listing c.form && !ceased c.listing c.cessation &&
    !c.emergencyExemption && (firstOfYear c.priorExports c.exportDate || c.revision)

/-- Art. 8(2): the exporter's notification obligation is met. -/
def notificationOk (c : ExportCase) : Bool :=
  !notificationRequired c ||
    match c.notifiedOn with
    | some n => timely n c.exportDate notifyLead
    | none => false

/-- Art. 8(2): an earlier notification still complies. -/
theorem notificationOk_earlier (c : ExportCase) (n n' : Date) (hc : c.notifiedOn = some n)
    (hle : n'.toDays ≤ n.toDays) (h : notificationOk c = true) :
    notificationOk { c with notifiedOn := some n' } = true := by
  unfold notificationOk at *
  rw [hc] at h
  simp only [Bool.or_eq_true] at *
  rcases h with h | h
  · exact Or.inl h
  · exact Or.inr (timely_mono _ _ hle h)

/-- Art. 8(2): the DNA forwarded a complete notification in time (duty of the DNA). -/
def dnaForwardOk (forwarded e : Date) : Bool := timely forwarded e forwardLead

/-- Art. 8(2), third subparagraph: receipt by the importing country in time (duty of ECHA). -/
def receiptOk (received e : Date) : Bool := timely received e receiptLead

/-- Art. 8(3): ECHA must send a second notification when no acknowledgement of the first was
    received within 30 days of its dispatch; `today` is after that period. -/
def secondNotificationDue (dispatch : Date) (ack : Option Date) (today : Date) : Bool :=
  let last := (Period.days 30).lastDay dispatch
  decide (last < today.toDays) &&
    match ack with
    | some a => decide (last < a.toDays)
    | none => true

/-- Art. 8(5): the DNA's decision is deemed made in consultation with the Commission when no
    dissenting response came within 10 days of sending the details. -/
def emergencyConsultationDeemed (sent : Date) (dissentWithin10 : Bool) (today : Date) : Bool :=
  !dissentWithin10 && decide ((Period.days 10).lastDay sent < today.toDays)

/-! ## Explicit consent (Art. 14) -/

/-- Art. 14(6): explicit consent (or a circular) is needed for Part 2 or 3 substances and for
    mixtures containing them at a CLP labelling concentration; not for articles (Art. 15(1)). -/
def consentApplies : Listing → Form → Bool
  | l, .substance => l.part2 || l.part3
  | l, .mixture t => (l.part2 || l.part3) && t
  | _, .article _ => false

/-- Art. 15(1): articles are subject only to export notification, not to explicit consent. -/
theorem article_no_consent (l : Listing) (u : Bool) : consentApplies l (.article u) = false := rfl

/-- Art. 14(8)(a): end of the third calendar year after the consent was given. -/
def consentEnd (g : Date) : Date := ⟨g.year + 3, 12, 31⟩

/-- Art. 14(8)(a) and second subparagraph: an explicit consent given on `g` covers an export on
    `e`: until the end of its period, or 12 more months while a new request is pending. -/
def explicitValid (g : Date) (terms : Option Date) (pending : Bool) (e : Date) : Bool :=
  let stop := terms.getD (consentEnd g)
  decide (g.toDays ≤ e.toDays) &&
    (decide (e.toDays ≤ stop.toDays) ||
      (pending && decide (e.toDays ≤ (stop.addMonths 12).toDays)))

/-- Art. 14(8)(a): a consent covers exports on the day it is given. -/
theorem explicitValid_at_grant (g : Date) (hg : g.Valid) : explicitValid g none false g = true := by
  have hv : (consentEnd g).Valid :=
    ⟨show 1 ≤ g.year + 3 by omega, show 1 ≤ 12 by decide, show 12 ≤ 12 by decide,
      show 1 ≤ 31 by decide, show 31 ≤ daysInMonth (g.year + 3) 12 by simp [daysInMonth]⟩
  have hk : g.key ≤ (consentEnd g).key := by
    have := daysInMonth_le g.year g.month
    obtain ⟨_, _, hm, _, hd⟩ := hg
    show g.year * 10000 + g.month * 100 + g.day ≤ (g.year + 3) * 10000 + 12 * 100 + 31
    omega
  have := Date.toDays_le_of_key_le hg hv hk
  simp [explicitValid, this]

/-- Art. 14(8), second subparagraph: a pending new request only extends validity. -/
theorem explicitValid_pending (g e : Date) (t : Option Date)
    (h : explicitValid g t false e = true) : explicitValid g t true e = true := by
  simp only [explicitValid, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq,
    Bool.false_and, Bool.true_and] at *
  obtain ⟨h1, h2⟩ := h
  refine ⟨h1, ?_⟩
  rcases h2 with h2 | h2
  · exact Or.inl h2
  · exact absurd h2 (by simp)

/-- Art. 14(7), second subparagraph: CMR category 1A or 1B, PBT or vPvB (reuses the CLP and
    REACH Annex XIII profile of `REACH.Articles`). -/
def severeHazard (h : REACH.Articles.Hazards) : Bool :=
  REACH.Articles.isCat1 h.carcinogenic || REACH.Articles.isCat1 h.mutagenic ||
    REACH.Articles.isCat1 h.reprotoxic || h.pbt || h.vpvb

/-- Art. 14(7): 60 days. -/
def waiverWindow : Nat := 60

/-- Art. 14(7): the DNA may decide on `decided` that the export proceeds without explicit
    consent. -/
def waiverEligible (l : Listing) (w : WaiverFacts) (decided : Date) : Bool :=
  (l.part2 || l.part3) && !w.evidenceOfBan && !w.responseReceived && w.reasonableEfforts &&
    decide ((Period.days waiverWindow).lastDay w.requested < decided.toDays) &&
    (w.licensed ||
      (w.useOutsideListedCategory && w.usedInLastFiveYears && !(l.part3 && severeHazard w.hazards)))

/-- Art. 14(7): no decision before the 60 days from the request have run out. -/
theorem waiver_after_60_days (l : Listing) (w : WaiverFacts) (d : Date)
    (h : waiverEligible l w d = true) : w.requested.toDays + 60 < d.toDays := by
  simp only [waiverEligible, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨_, h5⟩, _⟩ := h
  simpa [Period.lastDay, waiverWindow] using h5

/-- Art. 14(7), second subparagraph: a Part 3 chemical that is CMR 1A/1B, PBT or vPvB can use
    the waiver only on the basis of point (a) (licensed, registered or authorised). -/
theorem waiver_part3_severe_needs_licence (l : Listing) (w : WaiverFacts) (d : Date)
    (h3 : l.part3 = true) (hs : severeHazard w.hazards = true) (hl : w.licensed = false) :
    waiverEligible l w d = false := by
  simp [waiverEligible, h3, hs, hl]

/-- Art. 14(7): evidence of a ban in the importing country excludes the waiver. -/
theorem waiver_excluded_by_ban (l : Listing) (w : WaiverFacts) (d : Date)
    (hb : w.evidenceOfBan = true) : waiverEligible l w d = false := by
  simp [waiverEligible, hb]

/-- Art. 14(8)(b): a decision under Art. 14(7) is valid for at most 12 months. -/
def waiverValid (decided e : Date) : Bool :=
  decide (decided.toDays ≤ e.toDays) && decide (e.toDays ≤ (Period.months 12).lastDay decided)

/-- Art. 14(8)(b): a waiver never covers an export more than 12 months after the decision. -/
theorem waiverValid_bound (d e : Date) (h : waiverValid d e = true) :
    e.toDays ≤ (d.addMonths 12).toDays := by
  simp only [waiverValid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 14(6) to (8): the basis on which the export proceeds is valid. -/
def basisValid (c : ExportCase) : Bool :=
  match c.consent with
  | .explicitConsent g t p => explicitValid g t p c.exportDate
  | .circular ok => c.listing.part3 && ok
  | .oecd lic dna => c.listing.part2 && c.importerOecd && lic && dna
  | .noResponse w d dna resp =>
      dna && !resp && waiverEligible c.listing w d && waiverValid d c.exportDate
  | .absent => false

/-- Art. 14(6): the consent requirement is met. -/
def consentOk (c : ExportCase) : Bool := !consentApplies c.listing c.form || basisValid c

/-- Art. 14(10): the six-month expiry rule is met. -/
def expiryOk (c : ExportCase) : Bool :=
  match c.expiry with
  | some x => c.expiryImpracticable || decide ((c.exportDate.addMonths 6).toDays ≤ x.toDays)
  | none => true

/-- Art. 14(4): an import response communicated by the Secretariat on `informed` binds exports
    from six months later. -/
def importResponseBinding (informed e : Date) : Bool :=
  decide ((Period.months 6).lastDay informed ≤ e.toDays)

/-- Art. 14(6), third subparagraph: ECHA sends a reminder when no response was received within
    30 days of the request. -/
def reminderDue (requested today : Date) (responded : Bool) : Bool :=
  !responded && decide ((Period.days 30).lastDay requested < today.toDays)

/-! ## The export decision -/

/-- Arts. 8, 14 and 15: a requirement that is not met. -/
inductive Defect where
  | notification | consent | expiry
  deriving DecidableEq, Repr

/-- Arts. 2, 8, 14 and 15: outcome for an export. -/
inductive Decision where
  /-- Arts. 2(2), 2(3), 31: the Regulation does not apply. -/
  | outOfScope
  /-- Art. 15(2): export ban. -/
  | banned
  /-- Arts. 8 and 14: requirements not met. -/
  | blocked (ds : List Defect)
  /-- The export may proceed. -/
  | permitted
  deriving DecidableEq, Repr

/-- Arts. 8 and 14: the defects among notification, consent and expiry. -/
def defectsOf (n k e : Bool) : List Defect :=
  (if n then [] else [.notification]) ++ (if k then [] else [.consent]) ++
    (if e then [] else [.expiry])

/-- Arts. 2, 15(2), 8 and 14: decision from scope, Annex V status and the three requirements;
    the export ban comes before any notification or consent. -/
def decisionOf (s v n k e : Bool) : Decision :=
  if !s then .outOfScope
  else if v then .banned
  else if n && k && e then .permitted
  else .blocked (defectsOf n k e)

/-- Arts. 2, 8, 14 and 15: the decision for an export. -/
def exportDecision (c : ExportCase) : Decision :=
  decisionOf (inScope c) c.annexV (notificationOk c) (consentOk c) (expiryOk c)

/-- Helper for Arts. 8, 14, 15: characterisation of permission. -/
theorem decisionOf_permitted_iff (s v n k e : Bool) :
    decisionOf s v n k e = .permitted ↔
      s = true ∧ v = false ∧ n = true ∧ k = true ∧ e = true := by
  cases s <;> cases v <;> cases n <;> cases k <;> cases e <;> decide

/-- Arts. 8, 14, 15: an export is permitted exactly when it is in scope, not banned, notified in
    time where required, covered by consent where required and far enough from expiry. -/
theorem permitted_iff (c : ExportCase) :
    exportDecision c = .permitted ↔
      inScope c = true ∧ c.annexV = false ∧ notificationOk c = true ∧ consentOk c = true ∧
        expiryOk c = true :=
  decisionOf_permitted_iff _ _ _ _ _

/-- Art. 15(2): within the scope of the Regulation, an Annex V chemical or article is banned,
    whatever the notification, consent, dates or Annex I listing. -/
theorem annexV_banned (c : ExportCase) (hs : inScope c = true) (hv : c.annexV = true) :
    exportDecision c = .banned := by
  unfold exportDecision
  rw [hs, hv]
  rfl

/-- Art. 15(2): an Annex V chemical or article can never be exported (within the scope of the
    Regulation, Arts. 2(2), 2(3), 31). -/
theorem annexV_never_exported (c : ExportCase) (hs : inScope c = true) (hv : c.annexV = true) :
    exportDecision c ≠ .permitted := by
  rw [annexV_banned c hs hv]
  decide

/-- Art. 15(2) and Art. 14(6): even an explicit consent valid on the export date does not lift
    the export ban. -/
theorem annexV_consent_irrelevant (c : ExportCase) (g : Date) (hs : inScope c = true)
    (hv : c.annexV = true) :
    exportDecision { c with consent := .explicitConsent g none false } = .banned :=
  annexV_banned _ hs hv

/-- Art. 2(3): counterexample to an unconditional ban: research quantities of an Annex V
    chemical are outside the Regulation (but need a special reference number, `requiredRin`). -/
theorem research_annexV_outside (c : ExportCase) (hf : c.form.isChemical = true)
    (hr : c.research = true) (hg : c.gramsThisYear ≤ researchCapGrams) :
    exportDecision c = .outOfScope := by
  have : researchExempt c.form c.research c.gramsThisYear = true := by
    simp [researchExempt, hf, hr, hg]
  unfold exportDecision decisionOf
  simp [inScope, this]

/-- Art. 8(2): notifying earlier never turns a permitted export into a refused one. -/
theorem permitted_earlier_notification (c : ExportCase) (n n' : Date)
    (hc : c.notifiedOn = some n) (hle : n'.toDays ≤ n.toDays)
    (h : exportDecision c = .permitted) :
    exportDecision { c with notifiedOn := some n' } = .permitted := by
  rw [permitted_iff] at *
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  exact ⟨h1, h2, notificationOk_earlier c n n' hc hle h3, h4, h5⟩

/-- Art. 14(6): a permitted export of a Part 2 or 3 substance rests on a valid basis. -/
theorem permitted_has_basis (c : ExportCase) (h : exportDecision c = .permitted)
    (ha : consentApplies c.listing c.form = true) : basisValid c = true := by
  rw [permitted_iff] at h
  have := h.2.2.2.1
  simp [consentOk, ha] at this
  exact this

/-! ## Reference identification numbers (Art. 19) -/

/-- Art. 19 and Art. 2(3): kind of reference identification number in the export declaration. -/
inductive Rin where
  /-- Art. 19(1): the number of the export notification (Art. 8(2), (4)). -/
  | notification
  /-- Arts. 2(3) and 19(2): special number obtained through the Database. -/
  | special
  deriving DecidableEq, Repr

/-- Arts. 2(3), 19(1) and 19(2): the number required in the export declaration, if any. -/
def requiredRin (c : ExportCase) : Option Rin :=
  if c.excluded.isSome then none
  else if researchExempt c.form c.research c.gramsThisYear then some .special
  else if notificationApplies c.listing c.form then
    (if ceased c.listing c.cessation || c.emergencyExemption then some .special
     else some .notification)
  else none

/-- Art. 2(3), second subparagraph: research exports still carry a special number. -/
theorem research_needs_special_rin (c : ExportCase) (hx : c.excluded = none)
    (h : researchExempt c.form c.research c.gramsThisYear = true) :
    requiredRin c = some .special := by
  simp [requiredRin, hx, h]

/-! ## Other time limits (Arts. 9, 10, 11, 13, 16) -/

/-- Art. 9(1): last day for making a received export notification available in the Database
    (15 days) and for sending a copy to the DNA of the importing Member State (10 days). -/
def art9Deadlines (receipt : Date) : Date × Date :=
  (Date.ofDays ((Period.days 15).lastDay receipt), Date.ofDays ((Period.days 10).lastDay receipt))

/-- Art. 10(1): window (first quarter of the next year) for the annual information on exports
    of year `y`. -/
def art10Window (y : Nat) : Date × Date := (⟨y + 1, 1, 1⟩, ⟨y + 1, 3, 31⟩)

/-- Art. 11(2): last day for the PIC notification: 90 days after the date on which the final
    regulatory action is to be applied. -/
def picNotificationDeadline (applied : Date) : Date :=
  Date.ofDays ((Period.days 90).lastDay applied)

/-- Art. 11(5): last day to notify an amended final regulatory action (60 days). -/
def amendedActionDeadline (applied : Date) : Date :=
  Date.ofDays ((Period.days 60).lastDay applied)

/-- Art. 11(4), second subparagraph: exporters or importers provide information within 60 days
    of the request. -/
def informationDeadline (request : Date) : Date :=
  Date.ofDays ((Period.days 60).lastDay request)

/-- Art. 13(1): the Union import decision is communicated no later than nine months after the
    dispatch of the decision guidance document. -/
def importDecisionDeadline (dispatch : Date) : Date :=
  Date.ofDays ((Period.months 9).lastDay dispatch)

/-- Art. 16(2): transit information is given no later than 30 days before the first transit
    movement and 8 days before each subsequent one. -/
def transitInfoTimely (info transit : Date) (first : Bool) : Bool :=
  timely info transit (if first then 30 else 8)

/-- Art. 16(4): the Commission forwards the information no later than 15 days before the first
    transit movement. -/
def transitForwardTimely (fwd transit : Date) : Bool := timely fwd transit 15

/-- Art. 16(2): the first transit needs more notice than the following ones. -/
theorem transit_first_stricter (info transit : Date)
    (h : transitInfoTimely info transit true = true) :
    transitInfoTimely info transit false = true := by
  simp [transitInfoTimely, timely] at *
  omega

/-! ## Information accompanying exports (Art. 17) -/

/-- Art. 17(1), (3), (4): CLP packaging and labelling (unless conflicting with the importing
    country's requirements), a safety data sheet sent to the importer, and label and sheet in the
    languages of the destination as far as practicable. -/
def accompanyingInfoOk (clpLabel conflictWithImporter sds languages : Bool) : Bool :=
  (clpLabel || conflictWithImporter) && sds && languages

end EuLaw.Chemicals.PIC
