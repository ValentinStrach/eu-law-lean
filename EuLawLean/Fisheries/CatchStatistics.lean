import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 218/2009: nominal catch statistics for the north-east Atlantic

Regulation (EC) No 218/2009 of the European Parliament and of the Council of 11 March 2009 on
the submission of nominal catch statistics by Member States fishing in the north-east Atlantic
(recast) (OJ L 87, 31.3.2009, p. 70), ELI <http://data.europa.eu/eli/reg/2009/218/oj>.

Source: consolidated version 02009R0218-20140110 (10 January 2014), retrieved from CELLAR on
11 December 2026. It includes the two amending acts recorded by CELLAR: M1, Council Regulation
(EU) No 517/2013 (OJ L 158, 10.6.2013, p. 1), which inserted Croatia (`HRV`) in the country codes
of Annex V; and M2, Regulation (EU) No 1350/2013 (OJ L 351, 21.12.2013, p. 1), which inserted
Art. 2(3) (delegated acts amending Annexes I to III), replaced Art. 5 (exercise of the
delegation) and inserted Art. 6(3) (annual examination with the Member States). CELLAR records
no later amending act. Pending proposals were not checked against their text; none is modelled.
No judgment of the Court of Justice is linked to the act by CELLAR; none is relied on.

Units: weights in kilograms (product or live weight), submitted catches in tonnes; conversion
factors to live weight in basis points (10 000 = whole fish). Countries are ISO 3-alpha codes as
in Annexes IV and V (the Annex V list also contains non-member countries).

Reuse: deadlines use Regulation 1182/71 (`EuLaw.Time.Reg1182_71.periodEndDate`); entry into
force uses `EuLaw.Institutions.OfficialJournal.entryIntoForce`. The other Fisheries modules
(`Quotas`, `Control`, `LandingObligation`) have no species list or ICES region type that matches
Annexes I and II (`LandingObligation.Area` only separates the Mediterranean from other waters),
so this module defines its own coding lists.

## Checked figures and rules

* Art. 1, first paragraph: each Member State submits data on the annual nominal catches of
  vessels registered in or flying the flag of that Member State fishing in the north-east
  Atlantic. Annex III: the ICES statistical area is FAO statistical area 27.
* Art. 1, second paragraph: nominal catches include all fishery products landed or transhipped at
  sea, in whatever form; they exclude quantities discarded at sea, consumed on board or used as
  bait on board after capture, and aquaculture production. They are recorded as the live weight
  equivalent of the landings or transhipments, to the nearest tonne. The act gives no conversion
  factors.
* Art. 2(1): nominal catches of each species of Annex I in each statistical fishing region of
  Annex II (defined in Annex III). Annex I, first paragraph: species marked with an asterisk (76
  identifiers) must be reported individually; the others are optional as to individual
  identification but are then included in aggregate categories; unlisted species may be
  submitted if clearly identified. Annex I has 291 entries; one 3-alpha identifier is printed
  `OCTs` (octopuses).
* Art. 2(2): data for each calendar year are submitted within six months of the end of the year;
  no submission for species/region combinations without recorded catches; species of minor
  importance may be included in an aggregated item provided that its weight does not exceed 10 %
  by weight of the total catch in that Member State "in that month".
* Art. 2(3) (M2): delegated acts may amend Annexes I to III (species, areas, descriptions,
  permitted aggregation) only where necessary for economic and technical developments, without
  changing the optional nature of the information or imposing a significant additional burden,
  and duly justified (cost-effectiveness, Art. 14(3)(c) of Regulation 223/2009).
* Art. 3: sampling techniques may be used for parts of the fleet where complete coverage would
  involve excessive administrative procedures, unless CFP provisions dictate otherwise; details
  and the proportion of data so derived go in the Art. 6(1) report.
* Art. 4: data are submitted on magnetic medium in the Annex IV format, or in the Annex V format,
  or, with the prior approval of the Commission, in another form or on another medium.
* Art. 5 (M2): delegation for five years from 10 January 2014 (the entry into force of
  Regulation 1350/2013, published on 21 December 2013), report not later than nine months before
  the end of the period, tacit extension for identical periods unless the European Parliament or
  the Council opposes not later than three months before the end of each period (para. 2);
  revocation at any time, effective the day after publication or at a later date specified, without
  affecting delegated acts in force (para. 3); simultaneous notification (para. 4); objection
  period of two months from notification, extended by two months at the initiative of either
  institution, and earlier entry into force if both inform the Commission they will not object
  (para. 5).
* Art. 6(1): detailed methodological report by 1 January 1993 (representativeness and
  reliability); Art. 6(2): modifications notified within three months of their introduction;
  Art. 6(3) (M2): yearly examination with the Member States (qualitative).
* Art. 7: Regulation (EEC) No 3880/91 is repealed; references to it are read according to the
  correlation table of Annex VII.
* Art. 8: entry into force on the twentieth day following publication (31 March 2009), so on
  20 April 2009.
* Annex II: 66 regions, 54 ICES divisions or subdivisions and 12 Baltic subdivisions (BAL 22 to
  BAL 32, with 28-1 and 28-2); note 3: "unknown" and aggregate regions only where detailed
  information is not available.
* Annex IV: fixed records of 26 bytes: country (bytes 1 to 4), year (5 to 6), FAO area (7 to 8,
  27), division (9 to 15), species (16 to 18), catch in tonnes (19 to 26); numeric fields right
  justified with leading blanks, alphanumeric fields left justified with trailing blanks; less
  than half a unit recorded as -1, unknown quantities as -2.
* Annex V: variable length records with fields separated by a colon (country, year, FAO area,
  division, species, catch); less than half a unit recorded as -1; 34 country codes (27 Member
  States, GBR and its three parts, ISL, NOR, TUR).

## Assumptions

* Art. 1: a Member State reports for a vessel registered in it or flying its flag; a vessel
  registered in one Member State and flagged in another falls under both (the text does not
  say which prevails).
* Art. 1: the conversion to live weight is product weight times a conversion factor given as an
  input (the act fixes none); "to the nearest tonne" rounds half a tonne up.
* Art. 2(2): the 10 % ceiling is checked month by month, as written, against the Member State's
  total catch of the month (an input), although the data are annual.
* Annex I and Art. 2(2): species marked with an asterisk may not be put in the aggregated item for
  species of minor importance (Annex I says they "must" be reported); optional species with a
  catch must be reported individually or in the aggregated item.
* Art. 2(2) and Art. 6(2): the six-month and three-month periods follow Regulation 1182/71, with
  the end of the year being 31 December; holidays are an input.
* Art. 5(2): the five-year periods run from 10 January in steps of 60 months; the report and
  opposition deadlines are taken 51 and 57 months after the start of each period.
* Art. 5(5): the objection period follows Regulation 1182/71 (months).
* Annex IV: the year is written as its last two digits, right justified ("e.g. 90 = 1990"); the
  printed "- 1" and "- 2" are the numbers -1 and -2. Region labels are written as in Annex II;
  `BAL 28-1` and `BAL 28-2` (8 characters) do not fit the 7-byte division field.
* Annex V has no code for unknown quantities, so such a record is not encodable in that format.

## Not modelled

The coordinates of Annex III, the 210 optional species of Annex I not sampled here, the Annex IV
magnetic media specifications and the transmission method of Annex V, part B.
-/

namespace EuLaw.Fisheries.CatchStatistics

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-- Annex II, notes 1 and 2: kind of statistical fishing region. -/
inductive RegionKind where
  /-- An ICES division. -/
  | division
  /-- An ICES subdivision. -/
  | subdivision
  /-- A Baltic subdivision (`BAL`), defined by the International Baltic Sea Fishery Commission. -/
  | baltic
  deriving DecidableEq, Repr

/-- Annex I: the 76 species marked with an asterisk (reported individually) and a sample of
    optional species (`FBR`, `TRS`, `SOS`, `FLX`, `SWX`), by FAO 3-alpha identifier. -/
inductive Species where
  /-- European eel (Anguilla anguilla). -/
  | ELE
  /-- Atlantic salmon (Salmo salar). -/
  | SAL
  /-- Megrim n.e.i. (Lepidorhombus whiffiagonis). -/
  | MEG
  /-- Megrims n.e.i. (Lepidorhombus spp.). -/
  | LEZ
  /-- Turbot (Psetta maxima). -/
  | TUR
  /-- Brill (Scophthalmus rhombus). -/
  | BLL
  /-- Atlantic halibut (Hippoglossus hippoglossus). -/
  | HAL
  /-- European plaice (Pleuronectes platessa). -/
  | PLE
  /-- Greenland halibut (Reinhardtius hippoglossoides). -/
  | GHL
  /-- Witch flounder (Glyptocephalus cynoglossus). -/
  | WIT
  /-- Long-rough dab (Hippoglossoides platessoides). -/
  | PLA
  /-- Common dab (Limanda limanda). -/
  | DAB
  /-- Lemon sole (Microstomus kitt). -/
  | LEM
  /-- European flounder (Platichthys flesus). -/
  | FLE
  /-- Common sole (Solea solea). -/
  | SOL
  /-- SOO Soles spp. (Solea spp.). -/
  | SOO
  /-- Tusk (= cusk) (Brosme brosme). -/
  | USK
  /-- Atlantic cod (Gadus morhua). -/
  | COD
  /-- European hake (Merluccius merluccius). -/
  | HKE
  /-- Ling (Molva molva). -/
  | LIN
  /-- Blue ling (Molva dypterygia (= byrkelange)). -/
  | BLI
  /-- Haddock (Melanogrammus aeglefinus). -/
  | HAD
  /-- Saithe (= pollock = coalfish) (Pollachius virens). -/
  | POK
  /-- Pollack (Pollachius pollachius). -/
  | POL
  /-- Norway pout (Trisopterus esmarkii). -/
  | NOP
  /-- Blue whiting (= poutassou) (Micromesistius poutassou). -/
  | WHB
  /-- Whiting (Merlangius merlangus). -/
  | WHG
  /-- Atlantic wolf-fish (= catfish) (Anarhichas lupus). -/
  | CAA
  /-- Spotted wolf-fish (Anarhichas minor). -/
  | CAS
  /-- Sand eels (= sand lances) (Ammodytes spp.). -/
  | SAN
  /-- Atlantic redfishes (Sebastes spp.). -/
  | RED
  /-- Gurnards n.e.i. (Triglidae). -/
  | GUX
  /-- Monk (= anglerfish) (Lophius piscatorius). -/
  | MON
  /-- Monkfishes n.e.i. (Lophius spp.). -/
  | MNZ
  /-- Wolf-fishes (= catfishes) n.e.i. (Anarhichas spp.). -/
  | CAT
  /-- Beaked redfish (Sebastes mentella). -/
  | REB
  /-- Golden redfish (Sebastes marinus). -/
  | REG
  /-- Red gurnard (Aspitrigla (= Trigla) cuculus). -/
  | GUR
  /-- Grey gurnard (Eutrigla (= Trigla) gurnardus). -/
  | GUG
  /-- Capelin (Mallotus villosus). -/
  | CAP
  /-- Atlantic horse mackerel (Trachurus trachurus). -/
  | HOM
  /-- Jack and horse mackerels n.e.i. (Trachurus spp.). -/
  | JAX
  /-- Atlantic herring (Clupea harengus). -/
  | HER
  /-- European sardine (= pilchard) (Sardina pilchardus). -/
  | PIL
  /-- Sprat (Sprattus sprattus). -/
  | SPR
  /-- European anchovy (Engraulis encrasicolus). -/
  | ANE
  /-- Chub mackerel (Scomber japonicus). -/
  | MAS
  /-- Atlantic mackerel (Scomber scombrus). -/
  | MAC
  /-- Porbeagle (Lamna nasus). -/
  | POR
  /-- Picked (= spiny) dogfish (Squalus acanthias). -/
  | DGS
  /-- Dogfish sharks n.e.i. (Squalidae). -/
  | DGX
  /-- Skates n.e.i. (Raja spp.). -/
  | SKA
  /-- Dogfishes and hounds (Squalidae, Scyliorhinidae). -/
  | DGH
  /-- Edible crab (Cancer pagurus). -/
  | CRE
  /-- Palinurid spiny lobsters n.e.i. (Palinurus spp.). -/
  | CRW
  /-- European lobster (Homarus gammarus). -/
  | LBE
  /-- Norway lobster (Nephrops norvegicus). -/
  | NEP
  /-- Common prawn (Palaemon serratus). -/
  | CPR
  /-- Northern prawn (Pandalus borealis). -/
  | PRA
  /-- Common shrimp (Crangon crangon). -/
  | CSH
  /-- Penaeus shrimps n.e.i. (Penaeus spp.). -/
  | PEN
  /-- Palaemonid shrimps (Palaemonidae). -/
  | PAL
  /-- Pink (= pandalid) shrimps (Pandalus spp.). -/
  | PAN
  /-- Crangonid shrimps (Crangonidae). -/
  | CRN
  /-- European flat oyster (Ostrea edulis). -/
  | OYF
  /-- Cupped oyster n.e.i. (Crassostrea spp.). -/
  | OYC
  /-- Blue mussel (Mytilus edulis). -/
  | MUS
  /-- Common scallop (Pecten maximus). -/
  | SCE
  /-- Queen scallop (Aequipecten opercularis). -/
  | QSC
  /-- Scallops n.e.i. (Pectinidae). -/
  | SCX
  /-- Common cuttlefish (Sepia officinalis). -/
  | CTC
  /-- Common squids (Loligo spp.). -/
  | SQC
  /-- Short-finned squid (Illex illecebrosus). -/
  | SQI
  /-- Squids n.e.i. (Loliginidae, Ommastrephidae). -/
  | SQU
  /-- Cuttlefishes n.e.i. (Sepiidae, Sepiolidae). -/
  | CTL
  /-- European flying squid (Todarodes sagittatus). -/
  | SQE
  /-- Freshwater breams n.e.i. (Abramis spp.). -/
  | FBR
  /-- Sea trout (Salmo trutta trutta). -/
  | TRS
  /-- Sand sole (Pegusa lascaris). -/
  | SOS
  /-- Flatfishes n.e.i. (Pleuronectiformes). -/
  | FLX
  /-- Seaweeds n.e.i. (ex Algae). -/
  | SWX
  deriving DecidableEq, Repr

/-- Annex I: the 3-alpha identifier (Annex IV bytes 16 to 18). -/
def Species.code : Species → String
  | .ELE => "ELE"
  | .SAL => "SAL"
  | .MEG => "MEG"
  | .LEZ => "LEZ"
  | .TUR => "TUR"
  | .BLL => "BLL"
  | .HAL => "HAL"
  | .PLE => "PLE"
  | .GHL => "GHL"
  | .WIT => "WIT"
  | .PLA => "PLA"
  | .DAB => "DAB"
  | .LEM => "LEM"
  | .FLE => "FLE"
  | .SOL => "SOL"
  | .SOO => "SOO"
  | .USK => "USK"
  | .COD => "COD"
  | .HKE => "HKE"
  | .LIN => "LIN"
  | .BLI => "BLI"
  | .HAD => "HAD"
  | .POK => "POK"
  | .POL => "POL"
  | .NOP => "NOP"
  | .WHB => "WHB"
  | .WHG => "WHG"
  | .CAA => "CAA"
  | .CAS => "CAS"
  | .SAN => "SAN"
  | .RED => "RED"
  | .GUX => "GUX"
  | .MON => "MON"
  | .MNZ => "MNZ"
  | .CAT => "CAT"
  | .REB => "REB"
  | .REG => "REG"
  | .GUR => "GUR"
  | .GUG => "GUG"
  | .CAP => "CAP"
  | .HOM => "HOM"
  | .JAX => "JAX"
  | .HER => "HER"
  | .PIL => "PIL"
  | .SPR => "SPR"
  | .ANE => "ANE"
  | .MAS => "MAS"
  | .MAC => "MAC"
  | .POR => "POR"
  | .DGS => "DGS"
  | .DGX => "DGX"
  | .SKA => "SKA"
  | .DGH => "DGH"
  | .CRE => "CRE"
  | .CRW => "CRW"
  | .LBE => "LBE"
  | .NEP => "NEP"
  | .CPR => "CPR"
  | .PRA => "PRA"
  | .CSH => "CSH"
  | .PEN => "PEN"
  | .PAL => "PAL"
  | .PAN => "PAN"
  | .CRN => "CRN"
  | .OYF => "OYF"
  | .OYC => "OYC"
  | .MUS => "MUS"
  | .SCE => "SCE"
  | .QSC => "QSC"
  | .SCX => "SCX"
  | .CTC => "CTC"
  | .SQC => "SQC"
  | .SQI => "SQI"
  | .SQU => "SQU"
  | .CTL => "CTL"
  | .SQE => "SQE"
  | .FBR => "FBR"
  | .TRS => "TRS"
  | .SOS => "SOS"
  | .FLX => "FLX"
  | .SWX => "SWX"

/-- Annex I, first paragraph: species marked with an asterisk must be reported individually. -/
def Species.mandatory : Species → Bool
  | .FBR => false
  | .TRS => false
  | .SOS => false
  | .FLX => false
  | .SWX => false
  | _ => true

/-- Annex I: every species constructor modelled here. -/
def allSpecies : List Species :=
  [.ELE, .SAL, .MEG, .LEZ, .TUR, .BLL, .HAL, .PLE, .GHL, .WIT, .PLA, .DAB, .LEM, .FLE, .SOL, .SOO,
   .USK, .COD, .HKE, .LIN, .BLI, .HAD, .POK, .POL, .NOP, .WHB, .WHG, .CAA, .CAS, .SAN, .RED, .GUX,
   .MON, .MNZ, .CAT, .REB, .REG, .GUR, .GUG, .CAP, .HOM, .JAX, .HER, .PIL, .SPR, .ANE, .MAS, .MAC,
   .POR, .DGS, .DGX, .SKA, .DGH, .CRE, .CRW, .LBE, .NEP, .CPR, .PRA, .CSH, .PEN, .PAL, .PAN, .CRN,
   .OYF, .OYC, .MUS, .SCE, .QSC, .SCX, .CTC, .SQC, .SQI, .SQU, .CTL, .SQE, .FBR, .TRS, .SOS, .FLX,
   .SWX]

/-- Annex II: the 66 statistical fishing regions of the north-east Atlantic (54 ICES divisions
    or subdivisions and 12 Baltic subdivisions `BAL`). -/
inductive Region where
  /-- Annex II: ICES division Ia. -/
  | Ia
  /-- Annex II: ICES division Ib. -/
  | Ib
  /-- Annex II: ICES subdivision IIa 1. -/
  | IIa1
  /-- Annex II: ICES subdivision IIa 2. -/
  | IIa2
  /-- Annex II: ICES subdivision IIb 1. -/
  | IIb1
  /-- Annex II: ICES subdivision IIb 2. -/
  | IIb2
  /-- Annex II: ICES division IIIa. -/
  | IIIa
  /-- Annex II: ICES division IIIb, c. -/
  | IIIbc
  /-- Annex II: ICES division IVa. -/
  | IVa
  /-- Annex II: ICES division IVb. -/
  | IVb
  /-- Annex II: ICES division IVc. -/
  | IVc
  /-- Annex II: ICES subdivision Va 1. -/
  | Va1
  /-- Annex II: ICES subdivision Va 2. -/
  | Va2
  /-- Annex II: ICES subdivision Vb 1a. -/
  | Vb1a
  /-- Annex II: ICES subdivision Vb 1b. -/
  | Vb1b
  /-- Annex II: ICES subdivision Vb 2. -/
  | Vb2
  /-- Annex II: ICES division VIa. -/
  | VIa
  /-- Annex II: ICES subdivision VIb 1. -/
  | VIb1
  /-- Annex II: ICES subdivision VIb 2. -/
  | VIb2
  /-- Annex II: ICES division VIIa. -/
  | VIIa
  /-- Annex II: ICES division VIIb. -/
  | VIIb
  /-- Annex II: ICES subdivision VIIc 1. -/
  | VIIc1
  /-- Annex II: ICES subdivision VIIc 2. -/
  | VIIc2
  /-- Annex II: ICES division VIId. -/
  | VIId
  /-- Annex II: ICES division VIIe. -/
  | VIIe
  /-- Annex II: ICES division VIIf. -/
  | VIIf
  /-- Annex II: ICES division VIIg. -/
  | VIIg
  /-- Annex II: ICES division VIIh. -/
  | VIIh
  /-- Annex II: ICES subdivision VIIj 1. -/
  | VIIj1
  /-- Annex II: ICES subdivision VIIj 2. -/
  | VIIj2
  /-- Annex II: ICES subdivision VIIk 1. -/
  | VIIk1
  /-- Annex II: ICES subdivision VIIk 2. -/
  | VIIk2
  /-- Annex II: ICES division VIIIa. -/
  | VIIIa
  /-- Annex II: ICES division VIIIb. -/
  | VIIIb
  /-- Annex II: ICES division VIIIc. -/
  | VIIIc
  /-- Annex II: ICES subdivision VIIId 1. -/
  | VIIId1
  /-- Annex II: ICES subdivision VIIId 2. -/
  | VIIId2
  /-- Annex II: ICES subdivision VIIIe 1. -/
  | VIIIe1
  /-- Annex II: ICES subdivision VIIIe 2. -/
  | VIIIe2
  /-- Annex II: ICES division IXa. -/
  | IXa
  /-- Annex II: ICES subdivision IXb 1. -/
  | IXb1
  /-- Annex II: ICES subdivision IXb 2. -/
  | IXb2
  /-- Annex II: ICES subdivision Xa 1. -/
  | Xa1
  /-- Annex II: ICES subdivision Xa 2. -/
  | Xa2
  /-- Annex II: ICES division Xb. -/
  | Xb
  /-- Annex II: ICES subdivision XIIa 1. -/
  | XIIa1
  /-- Annex II: ICES subdivision XIIa 2. -/
  | XIIa2
  /-- Annex II: ICES subdivision XIIa 3. -/
  | XIIa3
  /-- Annex II: ICES subdivision XIIa 4. -/
  | XIIa4
  /-- Annex II: ICES division XIIb. -/
  | XIIb
  /-- Annex II: ICES division XIIc. -/
  | XIIc
  /-- Annex II: ICES division XIVa. -/
  | XIVa
  /-- Annex II: ICES subdivision XIVb 1. -/
  | XIVb1
  /-- Annex II: ICES subdivision XIVb 2. -/
  | XIVb2
  /-- Annex II: BAL 22. -/
  | BAL22
  /-- Annex II: BAL 23. -/
  | BAL23
  /-- Annex II: BAL 24. -/
  | BAL24
  /-- Annex II: BAL 25. -/
  | BAL25
  /-- Annex II: BAL 26. -/
  | BAL26
  /-- Annex II: BAL 27. -/
  | BAL27
  /-- Annex II: BAL 28-1. -/
  | BAL28_1
  /-- Annex II: BAL 28-2. -/
  | BAL28_2
  /-- Annex II: BAL 29. -/
  | BAL29
  /-- Annex II: BAL 30. -/
  | BAL30
  /-- Annex II: BAL 31. -/
  | BAL31
  /-- Annex II: BAL 32. -/
  | BAL32
  deriving DecidableEq, Repr

/-- Annex II: the label of the region (Annex IV bytes 9 to 15, Annex V "Division"). -/
def Region.code : Region → String
  | .Ia => "Ia"
  | .Ib => "Ib"
  | .IIa1 => "IIa 1"
  | .IIa2 => "IIa 2"
  | .IIb1 => "IIb 1"
  | .IIb2 => "IIb 2"
  | .IIIa => "IIIa"
  | .IIIbc => "IIIb, c"
  | .IVa => "IVa"
  | .IVb => "IVb"
  | .IVc => "IVc"
  | .Va1 => "Va 1"
  | .Va2 => "Va 2"
  | .Vb1a => "Vb 1a"
  | .Vb1b => "Vb 1b"
  | .Vb2 => "Vb 2"
  | .VIa => "VIa"
  | .VIb1 => "VIb 1"
  | .VIb2 => "VIb 2"
  | .VIIa => "VIIa"
  | .VIIb => "VIIb"
  | .VIIc1 => "VIIc 1"
  | .VIIc2 => "VIIc 2"
  | .VIId => "VIId"
  | .VIIe => "VIIe"
  | .VIIf => "VIIf"
  | .VIIg => "VIIg"
  | .VIIh => "VIIh"
  | .VIIj1 => "VIIj 1"
  | .VIIj2 => "VIIj 2"
  | .VIIk1 => "VIIk 1"
  | .VIIk2 => "VIIk 2"
  | .VIIIa => "VIIIa"
  | .VIIIb => "VIIIb"
  | .VIIIc => "VIIIc"
  | .VIIId1 => "VIIId 1"
  | .VIIId2 => "VIIId 2"
  | .VIIIe1 => "VIIIe 1"
  | .VIIIe2 => "VIIIe 2"
  | .IXa => "IXa"
  | .IXb1 => "IXb 1"
  | .IXb2 => "IXb 2"
  | .Xa1 => "Xa 1"
  | .Xa2 => "Xa 2"
  | .Xb => "Xb"
  | .XIIa1 => "XIIa 1"
  | .XIIa2 => "XIIa 2"
  | .XIIa3 => "XIIa 3"
  | .XIIa4 => "XIIa 4"
  | .XIIb => "XIIb"
  | .XIIc => "XIIc"
  | .XIVa => "XIVa"
  | .XIVb1 => "XIVb 1"
  | .XIVb2 => "XIVb 2"
  | .BAL22 => "BAL 22"
  | .BAL23 => "BAL 23"
  | .BAL24 => "BAL 24"
  | .BAL25 => "BAL 25"
  | .BAL26 => "BAL 26"
  | .BAL27 => "BAL 27"
  | .BAL28_1 => "BAL 28-1"
  | .BAL28_2 => "BAL 28-2"
  | .BAL29 => "BAL 29"
  | .BAL30 => "BAL 30"
  | .BAL31 => "BAL 31"
  | .BAL32 => "BAL 32"

/-- Annex II, notes 1 and 2: ICES division, ICES subdivision or Baltic subdivision. -/
def Region.kind : Region → RegionKind
  | .Ia => .division
  | .Ib => .division
  | .IIa1 => .subdivision
  | .IIa2 => .subdivision
  | .IIb1 => .subdivision
  | .IIb2 => .subdivision
  | .IIIa => .division
  | .IIIbc => .division
  | .IVa => .division
  | .IVb => .division
  | .IVc => .division
  | .Va1 => .subdivision
  | .Va2 => .subdivision
  | .Vb1a => .subdivision
  | .Vb1b => .subdivision
  | .Vb2 => .subdivision
  | .VIa => .division
  | .VIb1 => .subdivision
  | .VIb2 => .subdivision
  | .VIIa => .division
  | .VIIb => .division
  | .VIIc1 => .subdivision
  | .VIIc2 => .subdivision
  | .VIId => .division
  | .VIIe => .division
  | .VIIf => .division
  | .VIIg => .division
  | .VIIh => .division
  | .VIIj1 => .subdivision
  | .VIIj2 => .subdivision
  | .VIIk1 => .subdivision
  | .VIIk2 => .subdivision
  | .VIIIa => .division
  | .VIIIb => .division
  | .VIIIc => .division
  | .VIIId1 => .subdivision
  | .VIIId2 => .subdivision
  | .VIIIe1 => .subdivision
  | .VIIIe2 => .subdivision
  | .IXa => .division
  | .IXb1 => .subdivision
  | .IXb2 => .subdivision
  | .Xa1 => .subdivision
  | .Xa2 => .subdivision
  | .Xb => .division
  | .XIIa1 => .subdivision
  | .XIIa2 => .subdivision
  | .XIIa3 => .subdivision
  | .XIIa4 => .subdivision
  | .XIIb => .division
  | .XIIc => .division
  | .XIVa => .division
  | .XIVb1 => .subdivision
  | .XIVb2 => .subdivision
  | .BAL22 => .baltic
  | .BAL23 => .baltic
  | .BAL24 => .baltic
  | .BAL25 => .baltic
  | .BAL26 => .baltic
  | .BAL27 => .baltic
  | .BAL28_1 => .baltic
  | .BAL28_2 => .baltic
  | .BAL29 => .baltic
  | .BAL30 => .baltic
  | .BAL31 => .baltic
  | .BAL32 => .baltic

/-- Annex II: the list of statistical fishing regions, in the order of the Annex. -/
def annexII : List Region :=
  [.Ia, .Ib, .IIa1, .IIa2, .IIb1, .IIb2, .IIIa, .IIIbc, .IVa, .IVb, .IVc, .Va1, .Va2, .Vb1a,
   .Vb1b, .Vb2, .VIa, .VIb1, .VIb2, .VIIa, .VIIb, .VIIc1, .VIIc2, .VIId, .VIIe, .VIIf, .VIIg,
   .VIIh, .VIIj1, .VIIj2, .VIIk1, .VIIk2, .VIIIa, .VIIIb, .VIIIc, .VIIId1, .VIIId2, .VIIIe1,
   .VIIIe2, .IXa, .IXb1, .IXb2, .Xa1, .Xa2, .Xb, .XIIa1, .XIIa2, .XIIa3, .XIIa4, .XIIb, .XIIc,
   .XIVa, .XIVb1, .XIVb2, .BAL22, .BAL23, .BAL24, .BAL25, .BAL26, .BAL27, .BAL28_1, .BAL28_2,
   .BAL29, .BAL30, .BAL31, .BAL32]

/-- Annex II: the region counts (66 in all, 54 ICES and 12 Baltic). -/
theorem annexII_length : annexII.length = 66 ∧
    (annexII.filter (fun r => r.kind != .baltic)).length = 54 ∧
    (annexII.filter (fun r => r.kind == .baltic)).length = 12 := by
  decide

/-- Annex I: 76 species are marked with an asterisk. -/
theorem mandatory_count : (allSpecies.filter Species.mandatory).length = 76 := by
  decide

/-- Annex II: every modelled region is in the list of the Annex. -/
theorem annexII_complete (r : Region) : r ∈ annexII := by
  cases r <;> decide

/-! ## Art. 1: scope and nominal catches -/

/-- Annex III: the ICES statistical area is FAO statistical area 27 (north-east Atlantic). -/
def northEastAtlantic : Nat := 27

/-- Art. 1, first paragraph: a fishing vessel, with its State of registration, its flag State and
    the FAO major fishing area where it fishes. -/
structure Vessel where
  /-- State of registration (ISO 3-alpha). -/
  registeredIn : String
  /-- Flag State (ISO 3-alpha). -/
  flag : String
  /-- FAO major fishing area. -/
  faoArea : Nat
  deriving DecidableEq, Repr

/-- Art. 1, first paragraph: Member State `ms` submits the catches of `v` when the vessel is
    registered in or flies the flag of `ms` and fishes in the north-east Atlantic. -/
def reportsFor (ms : String) (v : Vessel) : Bool :=
  (v.registeredIn == ms || v.flag == ms) && v.faoArea == northEastAtlantic

/-- Art. 1: no Member State reports catches made outside the north-east Atlantic. -/
theorem reportsFor_area {ms : String} {v : Vessel} (h : reportsFor ms v = true) :
    v.faoArea = northEastAtlantic := by
  unfold reportsFor at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  exact h.2

/-- Art. 1: the flag State always reports a vessel fishing in the north-east Atlantic. -/
theorem flag_reports (v : Vessel) (h : v.faoArea = northEastAtlantic) :
    reportsFor v.flag v = true := by
  simp [reportsFor, h]

/-- Art. 1, second paragraph: what happens to a quantity caught. -/
inductive Disposition where
  /-- Landed. -/
  | landed
  /-- Transhipped at sea. -/
  | transhippedAtSea
  /-- Discarded at sea after capture. -/
  | discardedAtSea
  /-- Consumed on board. -/
  | consumedOnBoard
  /-- Used as bait on board. -/
  | usedAsBait
  deriving DecidableEq, Repr

/-- Art. 1, second paragraph: only landings and transhipments at sea count. -/
def Disposition.counts : Disposition → Bool
  | .landed | .transhippedAtSea => true
  | _ => false

/-- Art. 1, second paragraph: one quantity of a species from a region, in product weight, with
    the conversion factor to live weight (basis points, an input). -/
structure Operation where
  /-- Species (Annex I). -/
  species : Species
  /-- Statistical fishing region (Annex II). -/
  region : Region
  /-- Landed, transhipped, discarded, consumed or used as bait. -/
  disposition : Disposition
  /-- Aquaculture production. -/
  aquaculture : Bool
  /-- Product weight in kilograms, in whatever form. -/
  productKg : Nat
  /-- Conversion factor to live weight, in basis points. -/
  factorBp : Nat
  deriving DecidableEq, Repr

/-- Art. 1, second paragraph: the operation is part of the nominal catch (landed or
    transhipped, and not aquaculture). -/
def Operation.counts (o : Operation) : Bool := o.disposition.counts && !o.aquaculture

/-- Art. 1, second paragraph: live weight equivalent in kilograms. -/
def Operation.liveWeightKg (o : Operation) : Nat := o.productKg * o.factorBp / 10000

/-- Art. 1 and Art. 2(1): nominal catch in live weight (kg) of species `s` in region `r`. -/
def nominalCatchKg (ops : List Operation) (s : Species) (r : Region) : Nat :=
  ((ops.filter (fun o => o.counts && o.species == s && o.region == r)).map
    Operation.liveWeightKg).sum

/-- Art. 1, second paragraph: discards, consumption on board, bait and aquaculture never change
    the nominal catch. -/
theorem nominalCatch_excluded (o : Operation) (ops : List Operation) (s : Species) (r : Region)
    (h : o.counts = false) : nominalCatchKg (o :: ops) s r = nominalCatchKg ops s r := by
  simp [nominalCatchKg, h]

/-- Art. 1: the nominal catch never decreases when an operation is added. -/
theorem nominalCatch_mono (o : Operation) (ops : List Operation) (s : Species) (r : Region) :
    nominalCatchKg ops s r ≤ nominalCatchKg (o :: ops) s r := by
  unfold nominalCatchKg
  rw [List.filter_cons]
  split <;> simp

/-- Art. 1, second paragraph, and Annex IV, note (b): live weight to the nearest tonne (half a
    tonne rounds up). -/
def nearestTonne (kg : Nat) : Nat := (kg + 500) / 1000

/-- Art. 1: rounding to the nearest tonne is monotone. -/
theorem nearestTonne_mono {a b : Nat} (h : a ≤ b) : nearestTonne a ≤ nearestTonne b := by
  unfold nearestTonne
  omega

/-- Art. 1: the rounded figure is within half a tonne of the live weight. -/
theorem nearestTonne_close (kg : Nat) :
    nearestTonne kg * 1000 ≤ kg + 500 ∧ kg < nearestTonne kg * 1000 + 500 := by
  unfold nearestTonne
  omega

/-- Annex IV, notes (b) to (d), and Annex V, notes (a) and (b): the catch field. -/
inductive CatchField where
  /-- Tonnes of live weight. -/
  | tonnes (n : Nat)
  /-- Less than half a unit, recorded as -1. -/
  | lessThanHalf
  /-- Unknown quantity, recorded as -2 (Annex IV only). -/
  | unknown
  deriving DecidableEq, Repr

/-- Annex IV, notes (b) to (d): the catch field for a live weight in kilograms (`none` when
    unknown). Zero catches need no record (Art. 2(2)). -/
def catchField : Option Nat → CatchField
  | none => .unknown
  | some kg => if kg < 500 then .lessThanHalf else .tonnes (nearestTonne kg)

/-- Annex IV, notes (c) and (d): the number written in the catch field. -/
def CatchField.value : CatchField → Int
  | .tonnes n => n
  | .lessThanHalf => -1
  | .unknown => -2

/-- Annex IV, note (c): a catch written in tonnes is at least one tonne, so -1 and positive
    figures never overlap. -/
theorem catchField_tonnes_pos {kg n : Nat} (h : catchField (some kg) = .tonnes n) : 1 ≤ n := by
  by_cases hk : kg < 500
  · simp [catchField, hk] at h
  · simp only [catchField, hk, ↓reduceIte, CatchField.tonnes.injEq] at h
    subst h
    unfold nearestTonne
    omega

/-! ## Art. 2: data to be submitted -/

/-- Art. 2(2): no submission is required for a combination without recorded catches. -/
def submissionRequired (kg : Nat) : Bool := kg > 0

/-- Art. 2(1) and Annex I: a combination must be reported individually when the species is
    marked with an asterisk and has a catch. -/
def mustReportIndividually (s : Species) (kg : Nat) : Bool := s.mandatory && submissionRequired kg

/-- Art. 2(1) and (2): a submission, with the species/region combinations identified
    individually and the species put in the aggregated item for species of minor importance. -/
structure Submission where
  /-- Combinations reported individually. -/
  individual : List (Species × Region)
  /-- Species included in the aggregated item. -/
  aggregated : List Species
  deriving Repr

/-- Art. 2(1) and Annex I: every asterisk species with a catch in a region is reported
    individually for that region. -/
def complete (ops : List Operation) (sub : Submission) : Bool :=
  allSpecies.all fun s => annexII.all fun r =>
    !mustReportIndividually s (nominalCatchKg ops s r) || sub.individual.contains (s, r)

/-- Annex I, first paragraph: an optional species with a catch is reported individually or
    included in an aggregate category. -/
def optionalAccounted (ops : List Operation) (sub : Submission) : Bool :=
  allSpecies.all fun s => annexII.all fun r =>
    s.mandatory || !submissionRequired (nominalCatchKg ops s r) ||
      sub.individual.contains (s, r) || sub.aggregated.contains s

/-- Art. 2(2) and Annex I (assumption): the aggregated item holds no asterisk species. -/
def aggregateContentOk (sub : Submission) : Bool := sub.aggregated.all fun s => !s.mandatory

/-- Art. 2(2), third sentence: the aggregated item for species of minor importance does not
    exceed 10 % by weight of the Member State's total catch in that month. -/
def minorAggregateOk (aggregatedKg totalKg : Nat) : Bool := decide (10 * aggregatedKg ≤ totalKg)

/-- Art. 2(2): the 10 % ceiling, month by month (pairs of aggregated and total kilograms). -/
def monthlyAggregatesOk (months : List (Nat × Nat)) : Bool :=
  months.all fun m => minorAggregateOk m.1 m.2

/-- Arts. 1 and 2 and Annex I: the submission is complete and its aggregation lawful. -/
def wellFormed (ops : List Operation) (sub : Submission) (months : List (Nat × Nat)) : Bool :=
  complete ops sub && optionalAccounted ops sub && aggregateContentOk sub &&
    monthlyAggregatesOk months

/-- Art. 2(2): an asterisk species is never in a lawful aggregated item. -/
theorem aggregate_excludes_mandatory {sub : Submission} {s : Species}
    (h : aggregateContentOk sub = true) (hs : s ∈ sub.aggregated) : s.mandatory = false := by
  unfold aggregateContentOk at h
  rw [List.all_eq_true] at h
  simpa using h s hs

/-- Art. 2(2): a larger monthly total never makes a lawful aggregate unlawful. -/
theorem minorAggregate_mono_total {a t t' : Nat} (h : minorAggregateOk a t = true) (ht : t ≤ t') :
    minorAggregateOk a t' = true := by
  simp only [minorAggregateOk, decide_eq_true_eq] at *
  omega

/-- Art. 2(2): a smaller aggregate stays lawful. -/
theorem minorAggregate_anti {a a' t : Nat} (h : minorAggregateOk a t = true) (ha : a' ≤ a) :
    minorAggregateOk a' t = true := by
  simp only [minorAggregateOk, decide_eq_true_eq] at *
  omega

/-- Art. 2(2): exactly 10 % is allowed, 11 % is not. -/
theorem minorAggregate_bound : minorAggregateOk 100 1000 = true ∧ minorAggregateOk 110 1000 = false :=
  by decide

/-- Annex II, note 3: an aggregate or "unknown" region is used only when detailed information is
    not available. -/
inductive AreaUsed where
  /-- A detailed region of Annex II. -/
  | region (r : Region)
  /-- An aggregate or "unknown" region. -/
  | aggregateOrUnknown
  deriving DecidableEq, Repr

/-- Annex II, note 3: lawfulness of the area used, given whether detailed information exists. -/
def areaUseOk (detailAvailable : Bool) : AreaUsed → Bool
  | .region _ => true
  | .aggregateOrUnknown => !detailAvailable

/-- Art. 2(2): the end of the calendar year of the data. -/
def yearEnd (y : Nat) : Date := ⟨y, 12, 31⟩

/-- Art. 2(2): data for year `y` are submitted within six months of the end of the year
    (Regulation 1182/71; `hol` are the holidays). -/
def submissionDeadline (hol : List Date) (y : Nat) : Date :=
  periodEndDate hol (yearEnd y) (.months 6)

/-- Helper for Art. 2(2): six months after 31 December is 30 June of the next year. -/
theorem yearEnd_addMonths_six (y : Nat) : (yearEnd y).addMonths 6 = ⟨y + 1, 6, 30⟩ := by
  have h1 : (y * 12 + (12 - 1) + 6) / 12 = y + 1 := by omega
  have h2 : (y * 12 + (12 - 1) + 6) % 12 + 1 = 6 := by omega
  simp only [yearEnd, Date.addMonths, h1, h2]
  simp [daysInMonth]

/-- Art. 2(2): the deadline is never before 30 June of the following year. -/
theorem june30_le_deadline (hol : List Date) (y : Nat) :
    (Date.mk (y + 1) 6 30).toDays ≤ (submissionDeadline hol y).toDays := by
  have h1 := lastDay_le_periodEnd hol (yearEnd y) (.months 6)
  have h2 := (Date.ofDays_spec (periodEnd hol (yearEnd y) (.months 6))).2
  simp only [Period.lastDay, yearEnd_addMonths_six] at h1
  unfold submissionDeadline periodEndDate
  omega

/-- Art. 2(2): the submission is late when made after the deadline. -/
def late (hol : List Date) (y : Nat) (submitted : Date) : Bool :=
  decide ((submissionDeadline hol y).toDays < submitted.toDays)

/-- Art. 2(3) (M2): conditions for a delegated act amending Annexes I to III. -/
structure AnnexAmendment where
  /-- Necessary to take account of economic and technical developments. -/
  necessary : Bool
  /-- Changes the optional nature of the required information. -/
  changesOptionalNature : Bool
  /-- Imposes a significant additional burden on Member States or respondents. -/
  significantBurden : Bool
  /-- Duly justified (cost-effectiveness, Art. 14(3)(c) of Regulation 223/2009). -/
  justified : Bool
  deriving DecidableEq, Repr

/-- Art. 2(3), second and third subparagraphs: the delegated act may be adopted. -/
def AnnexAmendment.permitted (a : AnnexAmendment) : Bool :=
  a.necessary && !a.changesOptionalNature && !a.significantBurden && a.justified

/-! ## Arts. 3, 4 and 6: sampling, format, methodological reports -/

/-- Art. 3, first sentence: sampling is permitted for parts of the fleet where complete coverage
    would involve excessive administrative procedures, unless CFP provisions dictate otherwise. -/
def samplingPermitted (cfpDictatesOtherwise excessiveProcedures : Bool) : Bool :=
  !cfpDictatesOtherwise && excessiveProcedures

/-- Art. 6(1) and Art. 3, second sentence: content of the methodological report. -/
structure MethodReport where
  /-- How the catch data are derived. -/
  derivation : Bool
  /-- Degree of representativeness. -/
  representativeness : Bool
  /-- Degree of reliability. -/
  reliability : Bool
  /-- Details of the sampling procedures (Art. 3). -/
  samplingDetails : Bool
  /-- Proportion of the total data derived by sampling (Art. 3). -/
  samplingProportion : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) and Art. 3: the report is complete (sampling details only when sampling is used). -/
def MethodReport.complete (usesSampling : Bool) (r : MethodReport) : Bool :=
  r.derivation && r.representativeness && r.reliability &&
    (!usesSampling || (r.samplingDetails && r.samplingProportion))

/-- Art. 6(1): the first report was due by 1 January 1993. -/
def firstReportDue : Date := ⟨1993, 1, 1⟩

/-- Art. 6(2): modifications are notified within three months of their introduction. -/
def modificationDeadline (hol : List Date) (introduced : Date) : Date :=
  periodEndDate hol introduced (.months 3)

/-- Art. 6(2): the deadline is not before the introduction of the modification. -/
theorem introduced_le_modificationDeadline (hol : List Date) {d : Date} (hd : d.Valid) :
    d.toDays ≤ (modificationDeadline hol d).toDays := by
  have h1 := lastDay_le_periodEnd hol d (.months 3)
  have h2 := (Date.ofDays_spec (periodEnd hol d (.months 3))).2
  have h3 := Date.toDays_le_addMonths hd 3
  simp only [Period.lastDay] at h1
  unfold modificationDeadline periodEndDate
  omega

/-- Art. 4: the format of the submission. -/
inductive Format where
  /-- Magnetic medium in the format of Annex IV. -/
  | annexIV
  /-- The format of Annex V. -/
  | annexV
  /-- Another form or medium. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4: Annexes IV and V are always allowed, another form or medium only with the prior
    approval of the Commission. -/
def formatAllowed (f : Format) (priorApproval : Bool) : Bool :=
  match f with
  | .annexIV | .annexV => true
  | .other => priorApproval

/-- Annex IV: widths of the six fields (bytes 1-4, 5-6, 7-8, 9-15, 16-18, 19-26). -/
def annexIVWidths : List Nat := [4, 2, 2, 7, 3, 8]

/-- Annex IV: a record is 26 bytes long. -/
theorem annexIVWidths_sum : annexIVWidths.sum = 26 := by decide

/-- Annex IV, note (a): alphanumeric fields are left justified with trailing blanks. -/
def padRight (s : String) (n : Nat) : String := s ++ "".pushn ' ' (n - s.length)

/-- Annex IV, note (a): numeric fields are right justified with leading blanks. -/
def padLeft (s : String) (n : Nat) : String := "".pushn ' ' (n - s.length) ++ s

/-- Annexes IV and V: one catch record. -/
structure Record where
  /-- Country (ISO 3-alpha, or the 4-letter parts of the United Kingdom in Annex V). -/
  country : String
  /-- Year of the catches. -/
  year : Nat
  /-- Statistical fishing region (Annex II). -/
  region : Region
  /-- Species (Annex I). -/
  species : Species
  /-- Quantity (catch field). -/
  quantity : CatchField
  deriving DecidableEq, Repr

/-- Annex IV: the fields of a record, before padding (the year as its last two digits). -/
def Record.fields (r : Record) : List String :=
  [r.country, toString (r.year % 100), toString northEastAtlantic, r.region.code, r.species.code,
    toString r.quantity.value]

/-- Annex IV: the fixed-length record, or `none` when a field is too long for its bytes. -/
def Record.annexIV (r : Record) : Option String :=
  if (r.fields.zip annexIVWidths).all (fun p => decide (p.1.length ≤ p.2)) then
    some (padRight r.country 4 ++ padLeft (toString (r.year % 100)) 2 ++
      toString northEastAtlantic ++ padRight r.region.code 7 ++ padRight r.species.code 3 ++
      padLeft (toString r.quantity.value) 8)
  else none

/-- Annex V, part A: the colon-separated record; unknown quantities have no code there. -/
def Record.annexV (r : Record) : Option String :=
  match r.quantity with
  | .unknown => none
  | c => some s!"{r.country}:{r.year}:{northEastAtlantic}:{r.region.code}:{r.species.code}:{c.value}"

/-- Annex V, note (c), with Croatia inserted by M1 (Regulation 517/2013): the country codes. -/
def annexVCountries : List String :=
  ["AUT", "BEL", "BGR", "CYP", "CZE", "DEU", "DNK", "ESP", "EST", "FIN", "FRA", "GBR", "GBRA",
    "GBRB", "GBRC", "GRC", "HRV", "HUN", "IRL", "ISL", "ITA", "LTU", "LUX", "LVA", "MLT", "NLD",
    "NOR", "POL", "PRT", "ROU", "SVK", "SVN", "SWE", "TUR"]

/-- Annex V, note (c): 34 country codes. -/
theorem annexVCountries_length : annexVCountries.length = 34 := rfl

/-! ## Art. 5: delegation of power (M2) -/

/-- Art. 5(2): the delegation runs from 10 January 2014. -/
def delegationStart : Date := ⟨2014, 1, 10⟩

/-- Art. 5(2): 10 January 2014 is the entry into force of Regulation 1350/2013, published on
    21 December 2013 (twentieth day). -/
theorem delegationStart_eq : entryIntoForce ⟨2013, 12, 21⟩ none = delegationStart := by
  decide

/-- Art. 5(2): start of the `k`-th five-year period (the first is `k = 0`). -/
def periodStart (k : Nat) : Date := delegationStart.addMonths (60 * k)

/-- Art. 5(2): the Commission's report, nine months before the end of period `k`. -/
def reportDue (k : Nat) : Date := delegationStart.addMonths (60 * k + 51)

/-- Art. 5(2): last day for the Parliament or the Council to oppose extension of period `k`. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * k + 57)

/-- Helper for Art. 5(2): `addMonths` is monotone in the number of months (calendar keys). -/
theorem addMonths_key_mono_right (d : Date) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).key ≤ (d.addMonths b).key := by
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  · have h1 := Nat.min_le_right d.day
      (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
        ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
    have h2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
        ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
    simp only [Date.addMonths, Date.key]
    omega

/-- Art. 5(2): the report comes before the opposition deadline, which comes before the next
    period starts. -/
theorem art5_order (k : Nat) : reportDue k ≤ oppositionDeadline k ∧
    oppositionDeadline k ≤ periodStart (k + 1) := by
  have hv : delegationStart.Valid := by decide
  constructor
  · exact Date.toDays_le_of_key_le (Date.addMonths_valid hv _) (Date.addMonths_valid hv _)
      (addMonths_key_mono_right _ (by omega))
  · exact Date.toDays_le_of_key_le (Date.addMonths_valid hv _) (Date.addMonths_valid hv _)
      (addMonths_key_mono_right _ (by omega))

/-- Art. 5(2): the first period: report by 10 April 2018, opposition by 10 October 2018, next
    period from 10 January 2019. -/
theorem art5_first_period : reportDue 0 = ⟨2018, 4, 10⟩ ∧ oppositionDeadline 0 = ⟨2018, 10, 10⟩ ∧
    periodStart 1 = ⟨2019, 1, 10⟩ := by
  decide

/-- Art. 5(2): the delegation applies in period `k` unless an extension was opposed at the end
    of an earlier period `j < k`, or it was revoked (Art. 5(3)). -/
def delegationInPeriod (opposedAt : Option Nat) (revoked : Bool) (k : Nat) : Bool :=
  !revoked && match opposedAt with
    | none => true
    | some j => decide (k ≤ j)

/-- Art. 5(3): a revocation takes effect the day after its publication or at a later date it
    specifies. -/
def revocationEffect (published : Date) (later : Option Date) : Date :=
  match later with
  | none => published.addDays 1
  | some d => if (published.addDays 1).toDays ≤ d.toDays then d else published.addDays 1

/-- Art. 5(3): a revocation never takes effect on or before the day of its publication. -/
theorem revocation_after_publication (p : Date) (l : Option Date) :
    p.toDays < (revocationEffect p l).toDays := by
  have h : (p.addDays 1).toDays = p.toDays + 1 := (Date.ofDays_spec _).2
  unfold revocationEffect
  split
  · omega
  · split <;> omega

/-- Art. 5(4) and (5): a notified delegated act. -/
structure DelegatedAct where
  /-- Date of simultaneous notification to the Parliament and the Council (Art. 5(4)). -/
  notified : Date
  /-- Objection period extended by two months. -/
  extended : Bool
  /-- The European Parliament objects. -/
  parliamentObjects : Bool
  /-- The Council objects. -/
  councilObjects : Bool
  /-- Both informed the Commission that they will not object. -/
  bothWaive : Bool
  deriving DecidableEq, Repr

/-- Art. 5(5): end of the objection period, two months or, if extended, four months. -/
def objectionPeriodEnd (hol : List Date) (a : DelegatedAct) : Date :=
  periodEndDate hol a.notified (.months (if a.extended then 4 else 2))

/-- Art. 5(5): the act may enter into force on day `d`: no objection and either the period has
    expired or both institutions waived it. -/
def mayEnterIntoForce (hol : List Date) (a : DelegatedAct) (d : Date) : Bool :=
  !a.parliamentObjects && !a.councilObjects &&
    (a.bothWaive || decide ((objectionPeriodEnd hol a).toDays < d.toDays))

/-- Art. 5(5): an objection by either institution prevents entry into force. -/
theorem objection_blocks (hol : List Date) (a : DelegatedAct) (d : Date)
    (h : a.parliamentObjects = true ∨ a.councilObjects = true) :
    mayEnterIntoForce hol a d = false := by
  unfold mayEnterIntoForce
  rcases h with h | h <;> simp [h]

/-! ## Arts. 7 and 8: repeal and entry into force -/

/-- Art. 7(2) and Annex VII: correlation table between Regulation 3880/91 (left) and this
    Regulation (right); `none` is a dash. -/
def correlation : List (Option String × Option String) :=
  [(some "Article 1", some "Article 1"), (some "Article 2", some "Article 2"),
    (some "Article 3", some "Article 3"),
    (some "Article 4, first subparagraph", some "Article 4, first paragraph"),
    (none, some "Article 4, second paragraph"),
    (some "Article 4, second subparagraph", some "Article 4, third paragraph"),
    (some "Article 5(1) and (2)", some "Article 5(1) and (2)"), (some "Article 5(3)", none),
    (some "Article 6(1) and (2)", some "Article 6(1) and (2)"), (some "Article 6(3)", none),
    (some "Article 6(4)", some "Article 6(3)"), (none, some "Article 7"),
    (some "Article 7", some "Article 8"), (some "Annex I", some "Annex I"),
    (some "Annex II", some "Annex II"), (some "Annex III", some "Annex III"),
    (some "Annex IV", some "Annex IV"), (none, some "Annex V"), (none, some "Annex VI"),
    (none, some "Annex VII")]

/-- Art. 7(2): the provision of this Regulation read in place of a provision of the repealed
    Regulation 3880/91 (`none` if it has no counterpart). -/
def readAs (old : String) : Option String :=
  (correlation.find? (fun p => p.1 == some old)).bind (·.2)

/-- Art. 8: publication in the Official Journal (OJ L 87, 31.3.2009). -/
def published : Date := ⟨2009, 3, 31⟩

/-- Art. 8: entry into force on the twentieth day following publication, 20 April 2009. -/
theorem art8_entryIntoForce : entryIntoForce published none = ⟨2009, 4, 20⟩ := by
  decide

/-- Non-vacuity of Arts. 1 and 2: a Member State with no catch in the area meets every
    requirement with an empty submission. -/
theorem wellFormed_witness : wellFormed [] ⟨[], []⟩ [] = true := by
  decide

/-! ## Art. 3, second sentence, and Art. 6(1) and (3): reports and their examination -/

/-- Art. 3, second sentence: when sampling is used, its details and the proportion of the data
    derived by it go in the Art. 6(1) report; Art. 6(1), second sentence: the Commission, with
    the Member States, draws up a summary of the reports; Art. 6(3): once a year, the Commission
    examines with the Member States the methodological reports, data availability and
    reliability. -/
structure ReportCycle where
  usesSampling : Bool
  report : MethodReport
  summaryDrawnUp : Bool
  examinedThisYear : Bool
  deriving DecidableEq, Repr

def ReportCycle.ok (r : ReportCycle) : Bool :=
  r.report.complete r.usesSampling && r.summaryDrawnUp && r.examinedThisYear

/-- Art. 3: a Member State that samples but omits the sampling proportion breaches Art. 3. -/
theorem sampling_needs_proportion (r : ReportCycle) (hs : r.usesSampling = true)
    (hp : r.report.samplingProportion = false) : r.ok = false := by
  simp [ReportCycle.ok, MethodReport.complete, hs, hp]

/-- Art. 3: where CFP provisions dictate otherwise, no sampling is permitted. -/
theorem cfp_overrides (e : Bool) : samplingPermitted true e = false := by
  simp [samplingPermitted]

end EuLaw.Fisheries.CatchStatistics
