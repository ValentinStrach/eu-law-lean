import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2019/1021 on persistent organic pollutants (recast)

Source: consolidated version 02019R1021-20260930 (CELLAR,
<http://publications.europa.eu/resource/celex/02019R1021-20260930>), ELI
<http://data.europa.eu/eli/reg/2019/1021/oj>, OJ L 169, 25.6.2019, p. 45. The consolidation
includes M1 to M18 (last: Delegated Regulation (EU) 2026/1423, chlorpyrifos, OJ 10.9.2026) and
corrigenda C1 to C4.

Amending acts after the consolidation, read in this run:
* Delegated Regulation (EU) 2026/1972 (OJ 12.11.2026): adds to Part A of Annex I the entry
  "long-chain perfluorocarboxylic acids (C9-C21 PFCAs), their salts and related compounds";
  applies from 16 December 2026 (its Art. 2). Modelled in part (points 1, 2, 3, 6 and 7).
* Delegated Regulation (EU) 2026/2035 (OJ 18.11.2026): adds to Part A of Annex I the entry
  "medium-chain chlorinated paraffins (MCCPs)"; applies from 16 December 2026. Modelled in part
  (points 1, 2 and 3(a), (c), (g)).
* Regulation (EU) 2026/2382 (OJ 3.11.2026, in force on the twentieth day following publication,
  23 November 2026), Art. 4: adds Art. 2(14) ("defence readiness"), Art. 3(4a) (defence readiness
  taken into account in socio-economic information under Annex F to the Convention) and a
  subparagraph in Art. 13(1) (Member States may exempt from Art. 13 reporting on grounds of
  defence, without undermining Convention reporting). Unlike for REACH, CLP and the Biocidal
  Products Regulation, it adds no general defence exemption from Art. 3.
* Regulation (EU) 2025/2457 (M17, in force 1 January 2026): Art. 8(1)(i) and 8(1a), Art. 13(2),
  Art. 15(2), Art. 18, Art. 21b, review clauses in Annex IV.
* Regulation (EU) 2022/2400 (M7): applies from 10 June 2023 (its Art. 3); it set the present
  Annex IV and Annex V values and inserted Art. 21a.

## Checked figures and rules

* Art. 22: entry into force on the twentieth day following publication (25 June 2019), i.e.
  15 July 2019. Art. 21: Regulation (EC) No 850/2004 is repealed; Art. 21 states no date, so the
  repeal takes effect with the entry into force, 15 July 2019 (Art. 4(2) also uses that date).
* Art. 3(1): manufacturing, placing on the market and use of Annex I substances, on their own, in
  mixtures or in articles, are prohibited, subject to Art. 4. Art. 3(2): Annex II restrictions;
  Annex II (Parts A and B) has no entry in the consolidated version.
* Art. 4(1): Art. 3 does not apply to (a) laboratory-scale research or a reference standard;
  (b) an unintentional trace contaminant as specified in the Annex I entries.
* Art. 4(2): for a substance added after 15 July 2019, Art. 3 does not apply for six months to
  articles produced before or on the date the Regulation became applicable to the substance;
  nor to articles already in use before or on that date (or the date under 850/2004, whichever
  first).
* Art. 4(3): closed-system site-limited intermediates of Part A substances only with an annotation
  in the Annex and conditions (a) to (d); communication to the other Member States, the
  Commission and the Agency within one month of the notification to the Secretariat. No
  modelled entry carries such an annotation.
* Art. 5(1): a stockpile with no permitted use is managed as waste under Art. 7. Art. 5(2): a
  stockpile greater than 50 kg whose use is permitted is notified within 12 months of the date
  the Regulation (or 850/2004, whichever first) became applicable to the substance, and annually
  thereafter until the deadline for restricted use.
* Art. 6(1): release inventories for Annex III substances within two years of the entry into
  force of this Regulation or 850/2004, whichever first. Annex III Part A: PCDD/PCDF, PCB;
  Part B: HCB, PAHs (four indicators for inventories), pentachlorobenzene, hexachlorobutadiene,
  polychlorinated naphthalenes.
* Art. 7(2) and Annex V Part 1: waste with Annex IV substances is disposed of or recovered by
  D9, D10, R1 (not PCB waste) or R4 (listed metal-industry residues, not PCB waste) so that the
  POP content is destroyed or irreversibly transformed. Art. 7(3): operations that may lead to
  recovery, recycling, reclamation or re-use of the POP itself are prohibited. Art. 7(4)(a):
  other management if the content is below the Annex IV limits. Art. 7(4)(b) and Annex V Part 2:
  permanent storage of listed wastes up to the Part 2 maxima under conditions (i) to (iv); the
  maxima apply only to hazardous-waste landfills, not to underground storage or salt mines
  (footnote 1).
* Annex IV (micrograms per kg in this file): PFOS 50 mg/kg; DDT, HCB, PCB 50 mg/kg;
  pentachlorophenol 100 mg/kg; SCCPs 1 500 mg/kg; HBCDD 500 mg/kg; PFOA and PFHxS 1 mg/kg
  (acid and salts) and 40 mg/kg (sum of related compounds); PBDE sum 500 mg/kg until
  29 December 2025, 350 mg/kg from 30 December 2025, 200 mg/kg from 30 December 2027 ("or, if
  higher", the Annex I point 2 sum: proved never higher); PCDD/PCDF and dl-PCBs 5 micrograms
  TEQ/kg with the TEFs of Annex V Part 2. Methoxychlor, UV-328, Dechlorane Plus, chlorpyrifos,
  C9-C21 PFCAs and MCCPs have no Annex IV entry.
* Art. 21a: PCDD/PCDF and dl-PCBs in fly ash from biomass units 10 micrograms/kg until
  30 December 2023, 5 from 31 December 2023; ashes and soot from private households
  15 micrograms/kg (PCDD/PCDF only) until 31 December 2024, 5 (with dl-PCBs) from 1 January 2025.
* Annex V Part 2 maxima: PFOS and PCB 50 mg/kg; DDT, HCB 5 000 mg/kg; HBCDD, PCP 1 000 mg/kg;
  SCCPs 10 000 mg/kg; PBDE sum 10 000 mg/kg; PCDD/PCDF and dl-PCBs 5 mg/kg; PFOA and PFHxS
  50 mg/kg (acid and salts), 2 000 mg/kg (related compounds).
* Art. 8(1)(d), (e): comments within eight weeks; 8(1)(i): report within 12 months of the
  request; 8(1a): SEAC opinion at the latest 9 months after the report.
* Art. 13(1): report updated annually where new data, at least every three years.
* Art. 14: penalty rules notified by 16 July 2020 at the latest.
* Art. 18(2): delegation for five years from 1 January 2026, report not later than nine months
  before the end; 18(6): objection period two months, extended by two months.
* Art. 19: competent authorities designated within three months of entry into force.

## Annex I entries modelled (trace limits of Art. 4(1)(b), in micrograms per kg)

Representative set, as in the consolidated version and the two acts applying from
16 December 2026: tetra-, penta-, hexa-, hepta- and decaBDE (point 1: 10 mg/kg in substances;
point 2: sum 10 mg/kg in mixtures and articles, recovered material 500, 350 from 30 December
2025, 200 from 30 December 2027; toys and childcare products with recovered material 500, 350
from 30 December 2025, 10 from 17 May 2027; none for food contact materials; EEE under RoHS
derogation; decaBDE aircraft and vehicle spare parts); PFOS (0,025 mg/kg; related compounds
1 mg/kg); DDT (no specification); HCB (10 mg/kg); PCB (articles in use; equipment above
0,005 % and 0,05 dm3 removed by 31 December 2025); HBCDD (75 mg/kg; 100 mg/kg recycled
polystyrene for EPS/XPS building insulation); pentachlorophenol (5 mg/kg); SCCPs (derogation
below 1 % in substances and mixtures, below 0,15 % in articles); PFOA (0,025 mg/kg; related
1 mg/kg; 20 mg/kg related in transported isolated intermediates; PTFE micropowders 1 mg/kg until
18 August 2023; installed Class B foam 1 and 10 mg/kg until 3 August 2028; cleaned fluorine-free
foam 10 mg/kg sum; derogations of points 5, 6, 7, 8 and 9); PFHxS (0,025 mg/kg; related 1 mg/kg;
concentrated foams 0,1 mg/kg); methoxychlor and chlorpyrifos (0,01 mg/kg); UV-328 (100 mg/kg
from 4 August 2025, 10 from 4 August 2027, 1 from 4 August 2029; derogations of point 2);
Dechlorane Plus (1 000 mg/kg until 15 April 2028, 1 mg/kg after; derogations of point 2);
C9-C21 PFCAs (0,025 mg/kg; related 0,26 mg/kg); MCCPs (1 000 mg/kg; 20 000 mg/kg recovered
cable material in road furniture until 16 December 2028).
Not modelled: the other Part A entries (chlordane, HCH and lindane, dieldrin, endrin, heptachlor,
endosulfan, chlordecone, aldrin, pentachlorobenzene, mirex, toxaphene, hexabromobiphenyl,
hexachlorobutadiene, polychlorinated naphthalenes, dicofol), PFOA points 4 (micropowders beyond
the date), 10 and 11, the C9-C14 / C15-C21 split of the C9-C21 PFCA entry (points 4, 5, 8 to 11),
MCCP points 3(b), (d) to (f), (h), (i) and 4 to 8, labelling duties (decaBDE point 6, HBCDD
point 3), PFOS point 4 (chromium plating until 7 September 2025), decaBDE points 3(b)(i), 4 and 7,
SCCP point 2(a), HBCDD point 2, UV-328 point 3, Dechlorane Plus points 3 to 5, and the
correlation table of Annex VII to which Art. 21, second paragraph, refers.

## Dates of application of the later entries

Each amending delegated act states "twentieth day following publication" (read in this run):
PFHxS (2023/1608, OJ 8.8.2023): 28 August 2023; methoxychlor (2024/2570, OJ 27.9.2024):
17 October 2024; UV-328 (2025/843, OJ 15.7.2025): 4 August 2025; Dechlorane Plus (2025/1930,
OJ 25.9.2025): 15 October 2025; PBDE point 2 (2025/1482, OJ 28.10.2025): 17 November 2025;
chlorpyrifos (2026/1423, OJ 10.9.2026): 30 September 2026. PFOA: Delegated Regulation 2020/784
"shall apply from 4 July 2020" (OJ L 188I, 15.6.2020, in force on 5 July 2020).

## Units

Concentrations are natural numbers of micrograms per kg (ppb): 0,01 mg/kg = 10,
0,025 mg/kg = 25, 1 mg/kg = 1 000, 1 % = 10 000 000. Masses of stockpiles in grams. TEFs are
scaled by 100 000 (0,00003 = 3), congener concentrations are in ng/kg, so a TEQ is compared with
limit x 1 000 x 100 000 without division. For PCDD/PCDF in `Presence` (Annexes IV and V
through `mayBeOtherwiseManaged` and `permanentStorageAllowed`), `main` is the TEQ in nanograms per
kg: 5 micrograms/kg = 5 000, 5 mg/kg = 5 000 000; `pcddfRoutes` derives it from congeners.

## Assumptions

* "Until D" is inclusive (permitted on D), "from D" and "as of D" start on D, "after D" starts the
  day after D.
* Where an entry gives several trace limit values for the same product (a general value and a
  value for a particular use), the exemption applies if any of them is met. All components of an
  entry (acid and salts, related compounds) must meet the limits of the same alternative.
  "PFHxS, its salts and PFHxS-related compounds" in concentrated foams (0,1 mg/kg) is read as the
  sum.
* PBDE point 2 "upon entry into force of this Regulation" refers to the amending act (17 November
  2025).
* Earlier versions of entries are not modelled: every Annex I entry returns its present values
  for any date from its listing (several were amended later, e.g. PFOS by M12, HCB by M6,
  pentachlorophenol by M5, HBCDD by M10, PFOA points 4a and 4b by M13, PBDE point 2 by M16).
  Annex IV and Annex V Part 2 values are those applying from 10 June 2023 (Regulation 2022/2400,
  Art. 3); earlier values are not modelled, except the transitional values of Art. 21a.
* PBDE point 2: "except for food contact materials" in point 2(a) to (c) is read literally, so
  PBDEs in food contact materials (mixtures or articles) have no trace exemption at all.
* Art. 4(2) six-month period: runs from the date of applicability and ends on the same date six
  months later (Reg. 1182/71, Art. 3(2)(c)), without the working-day extension.
* For substances listed under Regulation 850/2004, the date 850/2004 became applicable was not
  read; Art. 4(2) second subparagraph is then not modelled and only the entry-specific
  "articles in use" rules apply.
* decaBDE point 3(b)(ii), "until 2036": read as until 31 December 2036.
* PFOA point 6: "all releases are contained" (b) and "sites where all releases can be contained"
  (c) are one input.
* Art. 5(2) second subparagraph (safe management) is read as applying to the stockpiles of
  Art. 5(2), i.e. above 50 kg with permitted use; "annually thereafter" as each anniversary.
* Qualitative conditions (Art. 4(3)(a) to (d), Art. 7(4)(b)(i) to (iv), Annex V permanent storage
  conditions, decaBDE type approval and reporting, R4 eligible residues) are Boolean inputs.

Not modelled: Arts. 9 to 12, 15 to 17, 20, 21b (programmatic or institutional); Art. 6(2) and
6(3) beyond inputs; Art. 21, second paragraph (Annex VII correlation table). No CJEU judgment is linked to this act by CELLAR; none is cited. Pending
proposals were not checked against their text; none is modelled. The Chemicals REACH modules
(`EuLaw.Chemicals.REACH.Restrictions`) have no generic concentration helper; the units and the
"until/from" conventions follow them.
-/

namespace EuLaw.Chemicals.POPs

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Entry into force, repeal and dates of application -/

/-- Art. 22: publication in OJ L 169 of 25 June 2019. -/
def published : Date := ⟨2019, 6, 25⟩

/-- Art. 22: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 22: the Regulation entered into force on 15 July 2019. -/
theorem inForce_eq : inForce = ⟨2019, 7, 15⟩ := by decide

/-- Art. 21: regime governing persistent organic pollutants on a date. -/
inductive Regime where
  /-- Regulation (EC) No 850/2004, repealed by Art. 21. -/
  | reg850_2004
  /-- Regulation (EU) 2019/1021. -/
  | reg2019_1021
  deriving DecidableEq, Repr

/-- Art. 21 and 22: Regulation 850/2004 applies until the day before the entry into force of this
    Regulation, which repeals it. -/
def regime (d : Date) : Regime :=
  if inForce ≤ d then .reg2019_1021 else .reg850_2004

/-- Art. 21: 850/2004 still governed 14 July 2019; this Regulation governs from 15 July 2019. -/
theorem repeal_date :
    regime ⟨2019, 7, 14⟩ = .reg850_2004 ∧ regime ⟨2019, 7, 15⟩ = .reg2019_1021 := by decide

/-- Annex I (PFOA entry): Art. 2 of Delegated Regulation 2020/784, "shall apply from 4 July 2020". -/
def pfoaFrom : Date := ⟨2020, 7, 4⟩

/-- Annex I (PFOA entry): Delegated Regulation 2020/784 was published on 15 June 2020 and entered
    into force on 5 July 2020, one day after its date of application. -/
theorem pfoa_applies_before_entry_into_force :
    pfoaFrom < entryIntoForce ⟨2020, 6, 15⟩ (some .twentiethDay) := by decide

/-- Annex I (PFHxS entry): Delegated Regulation 2023/1608, OJ 8.8.2023, twentieth day. -/
def pfhxsFrom : Date := entryIntoForce ⟨2023, 8, 8⟩ (some .twentiethDay)

/-- Annex I (methoxychlor entry): Delegated Regulation 2024/2570, OJ 27.9.2024, twentieth day. -/
def methoxychlorFrom : Date := entryIntoForce ⟨2024, 9, 27⟩ (some .twentiethDay)

/-- Annex I (UV-328 entry): Delegated Regulation 2025/843, OJ 15.7.2025, twentieth day. -/
def uv328From : Date := entryIntoForce ⟨2025, 7, 15⟩ (some .twentiethDay)

/-- Annex I (Dechlorane Plus entry): Delegated Regulation 2025/1930, OJ 25.9.2025, twentieth
    day. -/
def dechloraneFrom : Date := entryIntoForce ⟨2025, 9, 25⟩ (some .twentiethDay)

/-- Annex I (chlorpyrifos entry): Delegated Regulation 2026/1423, OJ 10.9.2026, twentieth day. -/
def chlorpyrifosFrom : Date := entryIntoForce ⟨2026, 9, 10⟩ (some .twentiethDay)

/-- Annex I (C9-C21 PFCA entry): Art. 2 of Delegated Regulation 2026/1972, applies from
    16 December 2026. -/
def lcPfcaFrom : Date := ⟨2026, 12, 16⟩

/-- Annex I (MCCP entry): Art. 2 of Delegated Regulation 2026/2035, applies from
    16 December 2026. -/
def mccpFrom : Date := ⟨2026, 12, 16⟩

/-- Annex IV and V, Art. 21a: Art. 3 of Regulation 2022/2400, applies from 10 June 2023. -/
def reg2022_2400From : Date := ⟨2023, 6, 10⟩

/-- Art. 2(14), 3(4a) and 13(1): Regulation 2026/2382, OJ 3.11.2026, twentieth day. -/
def defenceAmendmentFrom : Date := entryIntoForce ⟨2026, 11, 3⟩ (some .twentiethDay)

/-- Annex I: the twentieth-day computations give 28 August 2023 (PFHxS), 17 October 2024
    (methoxychlor), 4 August 2025 (UV-328, matching its first limit "from 4 August 2025"),
    15 October 2025 (Dechlorane Plus), 30 September 2026 (chlorpyrifos, the date of the
    consolidated version) and 23 November 2026 (Regulation 2026/2382). -/
theorem amendment_dates :
    pfhxsFrom = ⟨2023, 8, 28⟩ ∧ methoxychlorFrom = ⟨2024, 10, 17⟩ ∧
    uv328From = ⟨2025, 8, 4⟩ ∧ dechloraneFrom = ⟨2025, 10, 15⟩ ∧
    chlorpyrifosFrom = ⟨2026, 9, 30⟩ ∧ defenceAmendmentFrom = ⟨2026, 11, 23⟩ := by decide

/-! ## Substances (Annexes I, III and IV) -/

/-- Annexes I and IV: the substances modelled (see the module docstring for the selection). -/
inductive Substance where
  | tetraBDE | pentaBDE | hexaBDE | heptaBDE | decaBDE
  | pfos | ddt | hcb | pcb | hbcdd | pcp | sccp
  | pfoa | pfhxs | methoxychlor | uv328 | dechloranePlus | chlorpyrifos
  | lcPfca | mccp
  /-- PCDD/PCDF and dl-PCBs: Annexes III and IV only, not Annex I. -/
  | pcddf
  deriving DecidableEq, Repr

/-- Annexes I and IV: all modelled substances. -/
def Substance.all : List Substance :=
  [.tetraBDE, .pentaBDE, .hexaBDE, .heptaBDE, .decaBDE, .pfos, .ddt, .hcb, .pcb, .hbcdd, .pcp,
   .sccp, .pfoa, .pfhxs, .methoxychlor, .uv328, .dechloranePlus, .chlorpyrifos, .lcPfca, .mccp,
   .pcddf]

/-- Annex I, PBDE entries (point 2) and Annex IV: the five polybromodiphenyl ethers. -/
def Substance.isPBDE : Substance → Bool
  | .tetraBDE | .pentaBDE | .hexaBDE | .heptaBDE | .decaBDE => true
  | _ => false

/-- Annex I: date from which a modelled substance is listed under this Regulation (`none`: not
    in Annex I). Substances carried over from 850/2004 are listed from 15 July 2019. -/
def annexIFrom : Substance → Option Date
  | .pfoa => some pfoaFrom
  | .pfhxs => some pfhxsFrom
  | .methoxychlor => some methoxychlorFrom
  | .uv328 => some uv328From
  | .dechloranePlus => some dechloraneFrom
  | .chlorpyrifos => some chlorpyrifosFrom
  | .lcPfca => some lcPfcaFrom
  | .mccp => some mccpFrom
  | .pcddf => none
  | _ => some inForce

/-- Art. 3(1) and Annex I: the substance is listed on `d`. -/
def listedInAnnexI (s : Substance) (d : Date) : Bool :=
  match annexIFrom s with
  | some f => decide (f ≤ d)
  | none => false

/-- Art. 3(2) and Annex II: substances subject to restrictions. Parts A and B are empty in the
    consolidated version. -/
def annexII : List Substance := []

/-- Art. 3(2): no substance is currently restricted under Annex II. -/
theorem annexII_empty (s : Substance) : s ∉ annexII := by simp [annexII]

/-- Annex III: substances subject to release reduction provisions. -/
inductive ReleaseSubstance where
  | pcddf | pcb | hcb | pahs | pentachlorobenzene | hexachlorobutadiene | pcn
  deriving DecidableEq, Repr

/-- Annex III, Part A. -/
def annexIIIPartA : List ReleaseSubstance := [.pcddf, .pcb]

/-- Annex III, Part B. -/
def annexIIIPartB : List ReleaseSubstance :=
  [.hcb, .pahs, .pentachlorobenzene, .hexachlorobutadiene, .pcn]

/-- Annex III, footnote 4: the four PAH indicators for emission inventories. -/
def pahIndicators : List String :=
  ["benzo(a)pyrene", "benzo(b)fluoranthene", "benzo(k)fluoranthene", "indeno(1,2,3-cd)pyrene"]

/-- Art. 10(1): comparable monitoring data are provided for Part A substances; Part B substances
    are only assessed for mandatory monitoring (Art. 10(2)). -/
def monitoringRequired (r : ReleaseSubstance) : Bool := annexIIIPartA.contains r

/-! ## Art. 4(1)(b): unintentional trace contaminants -/

/-- Art. 3(1): substances on their own, in mixtures or in articles. -/
inductive Form where
  | substance | mixture | article
  deriving DecidableEq, Repr

/-- Annex I: particular products singled out by the modelled entries. -/
inductive Situation where
  | general
  /-- PBDE point 2: food contact materials under Regulation 1935/2004. -/
  | foodContact
  /-- PBDE point 2(b): mixtures or articles containing or made of recovered material. -/
  | recoveredMaterial
  /-- PBDE point 2(c): toys and childcare products containing or made of recovered material. -/
  | childProductRecovered
  /-- PFOA point 3, C9-C21 PFCA point 3: transported isolated intermediate (REACH Art. 3(15)(c),
      strictly controlled conditions) for fluorochemicals with at most 6 perfluoro carbons. -/
  | transportedIntermediate
  /-- PFOA point 4: PTFE micropowders transported or treated to reduce the PFOA content. -/
  | ptfeMicropowder
  /-- PFOA point 4a, C9-C21 PFCA point 6: Class B fire-fighting foam already installed. -/
  | installedClassBFoam
  /-- PFOA point 4b, C9-C21 PFCA point 7: fluorine-free foam from cleaned equipment. -/
  | cleanedFluorineFreeFoam
  /-- PFHxS point 3: concentrated foam mixtures for producing other foam mixtures. -/
  | concentratedFoam
  /-- HBCDD point 1: recycled polystyrene for EPS and XPS building insulation. -/
  | recycledPolystyreneInsulation
  /-- MCCP point 2: recovered cable material used in road furniture or fence blocks. -/
  | recoveredCableRoadFurniture
  deriving DecidableEq, Repr

/-- Annex I: measured content, in micrograms per kg. `main`: the substance itself and its salts
    (for PBDEs in mixtures or articles, the sum of the five; for C9-C21 PFCAs, their sum);
    `related`: the sum of related compounds (PFOS, PFOA, PFHxS, C9-C21 PFCAs). -/
structure Presence where
  main : Nat
  related : Nat := 0
  deriving DecidableEq, Repr

/-- Helper for Art. 4(1)(b): componentwise order on contents. -/
def Presence.le (p q : Presence) : Prop := p.main ≤ q.main ∧ p.related ≤ q.related

/-- Helper for Art. 4(1)(b): "equal to or below" an optional bound. -/
def within (bound : Option Nat) (x : Nat) : Bool :=
  match bound with
  | none => true
  | some b => decide (x ≤ b)

/-- Art. 4(1)(b) and Annex I: one set of limit values ("equal to or below") for the substance
    and its salts, for related compounds, and for their sum. -/
structure TraceLimit where
  main : Option Nat := none
  related : Option Nat := none
  total : Option Nat := none
  deriving Repr

/-- Art. 4(1)(b): the content stays within every bound of the limit set. -/
def TraceLimit.allows (l : TraceLimit) (p : Presence) : Bool :=
  within l.main p.main && within l.related p.related && within l.total (p.main + p.related)

/-- Annex I: a limit on the substance only. -/
def mainOnly (m : Nat) : TraceLimit := { main := some m }

/-- Annex I, PFAS entries: limits on the acid and salts and on related compounds. -/
def pfasLimit (m r : Nat) : TraceLimit := { main := some m, related := some r }

/-- Annex I, PFAS entries: a limit on the sum of the acid, salts and related compounds. -/
def sumLimit (t : Nat) : TraceLimit := { total := some t }

/-- Annex I, PBDE point 2(b) and Annex IV: first change of values, 30 December 2025. -/
def pbdeStep1 : Date := ⟨2025, 12, 30⟩

/-- Annex I, PBDE point 2(b) and Annex IV: second change of values, 30 December 2027. -/
def pbdeStep2 : Date := ⟨2027, 12, 30⟩

/-- Annex I, PBDE point 2(c): 10 mg/kg as of 17 May 2027. -/
def pbdeChildStep : Date := ⟨2027, 5, 17⟩

/-- Annex I, PBDE point 2(a): 10 mg/kg sum in mixtures and articles. -/
def pbdeGeneral : Nat := 10000

/-- Annex I, PBDE point 2(b): recovered material, 500, then 350 as of 30 December 2025, then
    200 mg/kg as of 30 December 2027. -/
def pbdeRecovered (d : Date) : Nat :=
  if d.toDays < pbdeStep1.toDays then 500000
  else if d.toDays < pbdeStep2.toDays then 350000 else 200000

/-- Annex I, PBDE point 2(c): toys and childcare products with recovered material, 500, then 350
    as of 30 December 2025, then 10 mg/kg as of 17 May 2027. -/
def pbdeChild (d : Date) : Nat :=
  if d.toDays < pbdeStep1.toDays then 500000
  else if d.toDays < pbdeChildStep.toDays then 350000 else 10000

/-- Annex I, UV-328 point 1(b): 10 mg/kg from 4 August 2027. -/
def uv328Step2 : Date := ⟨2027, 8, 4⟩

/-- Annex I, UV-328 point 1(c): 1 mg/kg from 4 August 2029. -/
def uv328Step3 : Date := ⟨2029, 8, 4⟩

/-- Annex I, UV-328 point 1: 100 mg/kg (from 4 August 2025), 10 mg/kg from 4 August 2027,
    1 mg/kg from 4 August 2029. -/
def uv328Limit (d : Date) : Nat :=
  if d.toDays < uv328Step2.toDays then 100000
  else if d.toDays < uv328Step3.toDays then 10000 else 1000

/-- Annex I, Dechlorane Plus point 1: last day of the 1 000 mg/kg value, 15 April 2028. -/
def dechloraneStep : Date := ⟨2028, 4, 15⟩

/-- Annex I, Dechlorane Plus point 1: 1 000 mg/kg until 15 April 2028, 1 mg/kg after. -/
def dechloraneLimit (d : Date) : Nat :=
  if d.toDays ≤ dechloraneStep.toDays then 1000000 else 1000

/-- Annex I, PFOA point 4a and C9-C21 PFCA point 6: installed foam values until 3 August 2028. -/
def installedFoamEnd : Date := ⟨2028, 8, 3⟩

/-- Annex I, PFOA point 4: PTFE micropowder value until 18 August 2023. -/
def micropowderEnd : Date := ⟨2023, 8, 18⟩

/-- Annex I, MCCP point 2: recovered cable value until 16 December 2028. -/
def mccpCableEnd : Date := ⟨2028, 12, 16⟩

/-- Art. 4(1)(b) and Annex I: the alternative trace limit sets of an entry for a product (empty
    list: no trace exemption, as for DDT, PCB, SCCPs, or PBDEs in food contact materials). -/
def traceLimits (s : Substance) (f : Form) (sit : Situation) (d : Date) : List TraceLimit :=
  match s with
  | .tetraBDE | .pentaBDE | .hexaBDE | .heptaBDE | .decaBDE =>
    match f with
    | .substance => [mainOnly 10000]
    | _ =>
      match sit with
      | .foodContact => []
      | .recoveredMaterial => [mainOnly pbdeGeneral, mainOnly (pbdeRecovered d)]
      | .childProductRecovered => [mainOnly pbdeGeneral, mainOnly (pbdeChild d)]
      | _ => [mainOnly pbdeGeneral]
  | .pfos => [pfasLimit 25 1000]
  | .hcb => [mainOnly 10000]
  | .hbcdd =>
    match sit with
    | .recycledPolystyreneInsulation => [mainOnly 75000, mainOnly 100000]
    | _ => [mainOnly 75000]
  | .pcp => [mainOnly 5000]
  | .pfoa =>
    match sit with
    | .transportedIntermediate =>
      if f = .substance then [pfasLimit 25 1000, pfasLimit 25 20000] else [pfasLimit 25 1000]
    | .ptfeMicropowder =>
      if d ≤ micropowderEnd then [pfasLimit 25 1000, pfasLimit 1000 1000]
      else [pfasLimit 25 1000]
    | .installedClassBFoam =>
      if d ≤ installedFoamEnd then [pfasLimit 25 1000, pfasLimit 1000 10000]
      else [pfasLimit 25 1000]
    | .cleanedFluorineFreeFoam => [pfasLimit 25 1000, sumLimit 10000]
    | _ => [pfasLimit 25 1000]
  | .pfhxs =>
    match sit with
    | .concentratedFoam => [pfasLimit 25 1000, sumLimit 100]
    | _ => [pfasLimit 25 1000]
  | .methoxychlor => [mainOnly 10]
  | .chlorpyrifos => [mainOnly 10]
  | .uv328 => [mainOnly (uv328Limit d)]
  | .dechloranePlus => [mainOnly (dechloraneLimit d)]
  | .lcPfca =>
    match sit with
    | .transportedIntermediate =>
      if f = .substance then [pfasLimit 25 260, sumLimit 10000] else [pfasLimit 25 260]
    | .installedClassBFoam =>
      if d ≤ installedFoamEnd then [pfasLimit 25 260, pfasLimit 1000 10000]
      else [pfasLimit 25 260]
    | .cleanedFluorineFreeFoam => [pfasLimit 25 260, sumLimit 10000]
    | _ => [pfasLimit 25 260]
  | .mccp =>
    match sit with
    | .recoveredCableRoadFurniture =>
      if d ≤ mccpCableEnd then [mainOnly 1000000, mainOnly 20000000] else [mainOnly 1000000]
    | _ => [mainOnly 1000000]
  | .ddt | .pcb | .sccp | .pcddf => []

/-! ## Specific exemptions in Annex I and Art. 4(2) -/

/-- Art. 3(1): the controlled activities. -/
inductive Activity where
  | manufacture | placing | use
  deriving DecidableEq, Repr

/-- Annex I, fourth column: purposes for which a modelled entry allows manufacturing, placing on
    the market or use. -/
inductive Purpose where
  | none
  /-- PBDE point 3, decaBDE point 3(c): electrical and electronic equipment under RoHS. -/
  | eeeRoHS
  /-- decaBDE point 3(a): aircraft type-approved as required; `continuingNeed` justified. -/
  | aircraftManufacture (continuingNeed : Bool)
  /-- decaBDE point 3(b)(ii): spare parts for motor vehicles produced before 15 July 2019. -/
  | vehicleSpareParts (endOfServiceLife : Date)
  /-- PFOA point 5(a), (b), (d): semiconductors, photographic coatings, invasive and
      implantable medical devices. -/
  | pfoaUntil2025
  /-- PFOA point 5(c), (e): worker protective textiles, PTFE and PVDF manufacture. -/
  | pfoaUntil2023
  /-- PFOA point 9: non-implantable medical devices, latex printing inks, plasma nano-coatings. -/
  | pfoaUntil2020
  /-- PFOA point 6: use of Class B foam already installed in systems. -/
  | installedFoam (training testing releasesContained : Bool)
  /-- PFOA point 7: perfluorooctyl bromide for pharmaceutical products. -/
  | pharmaPerfluorooctylBromide
  /-- UV-328 point 2(a) to (f). -/
  | uv328Listed
  /-- UV-328 point 2(g), Dechlorane Plus point 2(d): spare parts, until the end of service life
      or 31 December 2043, whichever is earlier. -/
  | sparePartsCapped (endOfServiceLife : Date)
  /-- UV-328 point 2(h), Dechlorane Plus point 2(e): medical spare parts, until the end of
      service life. -/
  | medicalSpareParts (endOfServiceLife : Date)
  /-- UV-328 point 2(i): aircraft spare parts. -/
  | aircraftSpareParts
  /-- Dechlorane Plus point 2(a) to (c): aerospace, space and defence, medical imaging,
      radiotherapy. -/
  | dechloraneListed
  /-- MCCP point 3(a): metalworking fluids. -/
  | mccpMetalworking
  /-- MCCP point 3(c)(i): flexible PVC wires and cables in construction. -/
  | mccpConstructionCables
  /-- MCCP point 3(c)(ii): flexible PVC wires and cables in medical devices. -/
  | mccpMedicalCables
  /-- MCCP point 3(g): ammunition pyrotechnic defence devices. -/
  | mccpDefencePyrotechnics
  deriving DecidableEq, Repr

/-- Art. 3 and 4: a product as presented to the model. -/
structure Product where
  form : Form
  situation : Situation := .general
  presence : Presence
  purpose : Purpose := .none
  /-- Art. 4(1)(a): laboratory-scale research or reference standard. -/
  labScale : Bool := false
  /-- Art. 4(2) first subparagraph: production date of the article. -/
  produced : Option Date := none
  /-- Art. 4(2) second subparagraph and entries: the article is already in use since this date. -/
  inUseSince : Option Date := none
  deriving Repr

/-- Art. 4(1)(b): the content is an unintentional trace contaminant within an Annex I limit. -/
def traceExempt (s : Substance) (p : Product) (d : Date) : Bool :=
  (traceLimits s p.form p.situation d).any (fun l => l.allows p.presence)

/-- Annex I, UV-328 and Dechlorane Plus: cap of the spare-part exemptions, 31 December 2043. -/
def sparePartsCap : Date := ⟨2043, 12, 31⟩

/-- Annex I: the specific exemptions of the modelled entries ("until D" inclusive). -/
def derogation (s : Substance) (a : Activity) (p : Product) (d : Date) : Bool :=
  match s, p.purpose with
  | .tetraBDE, .eeeRoHS | .pentaBDE, .eeeRoHS | .hexaBDE, .eeeRoHS | .heptaBDE, .eeeRoHS
  | .decaBDE, .eeeRoHS => true
  | .decaBDE, .aircraftManufacture cn =>
    decide (d ≤ (if cn then (⟨2027, 3, 2⟩ : Date) else ⟨2023, 12, 18⟩))
  | .decaBDE, .vehicleSpareParts e => decide (d ≤ e) && decide (d ≤ (⟨2036, 12, 31⟩ : Date))
  | .sccp, _ =>
    match p.form with
    | .article => decide (p.presence.main < 1500000)
    | _ => decide (p.presence.main < 10000000)
  | .pfoa, .pfoaUntil2025 => decide (d ≤ (⟨2025, 7, 4⟩ : Date))
  | .pfoa, .pfoaUntil2023 => decide (d ≤ (⟨2023, 7, 4⟩ : Date))
  | .pfoa, .pfoaUntil2020 => decide (d ≤ (⟨2020, 12, 3⟩ : Date))
  | .pfoa, .installedFoam training testing contained =>
    a == .use && decide (d ≤ (⟨2025, 12, 3⟩ : Date)) && !training && (!testing || contained) &&
      (decide (d < (⟨2023, 1, 1⟩ : Date)) || contained)
  | .pfoa, .pharmaPerfluorooctylBromide => a == .use
  | .uv328, .uv328Listed =>
    a != .manufacture && p.form == .article && decide (d ≤ (⟨2030, 8, 4⟩ : Date))
  | .uv328, .sparePartsCapped e =>
    a != .manufacture && p.form == .article && decide (d ≤ e) && decide (d ≤ sparePartsCap)
  | .uv328, .medicalSpareParts e => a != .manufacture && p.form == .article && decide (d ≤ e)
  | .uv328, .aircraftSpareParts =>
    a != .manufacture && p.form == .article && decide (d ≤ (⟨2030, 12, 31⟩ : Date))
  | .dechloranePlus, .dechloraneListed => a != .manufacture && decide (d ≤ (⟨2030, 2, 26⟩ : Date))
  | .dechloranePlus, .sparePartsCapped e =>
    a != .manufacture && decide (d ≤ e) && decide (d ≤ sparePartsCap)
  | .dechloranePlus, .medicalSpareParts e => a != .manufacture && decide (d ≤ e)
  | .mccp, .mccpMetalworking => decide (d ≤ (⟨2036, 12, 31⟩ : Date))
  | .mccp, .mccpConstructionCables => decide (d ≤ (⟨2028, 12, 16⟩ : Date))
  | .mccp, .mccpMedicalCables => decide (d ≤ (⟨2031, 12, 16⟩ : Date))
  | .mccp, .mccpDefencePyrotechnics => decide (d ≤ (⟨2041, 12, 31⟩ : Date))
  | _, _ => false

/-- Art. 4(2) first subparagraph: for a substance added after 15 July 2019, Art. 3 does not
    apply for six months to articles produced before or on the date of applicability. -/
def sixMonthArticle (s : Substance) (produced d : Date) : Bool :=
  match annexIFrom s with
  | some f =>
    decide (inForce < f) && decide (produced ≤ f) &&
      decide (d.toDays ≤ Period.lastDay f (.months 6))
  | none => false

/-- Art. 4(2) second subparagraph: articles already in use before or on the date this Regulation
    became applicable to a substance added after 15 July 2019. -/
def art42InUse (s : Substance) (inUse : Date) : Bool :=
  match annexIFrom s with
  | some f => decide (inForce < f) && decide (inUse ≤ f)
  | none => false

/-- Annex I: entry-specific "articles already in use" rules allowing use: tetra- to heptaBDE and
    PFOS before 25 August 2010, decaBDE before 15 July 2019, PFOA before 4 July 2020 (point 8),
    PCB at the entry into force, SCCPs (point 2(b)) on or before 10 July 2012. -/
def entryInUse (s : Substance) (inUse : Date) : Bool :=
  match s with
  | .tetraBDE | .pentaBDE | .hexaBDE | .heptaBDE | .pfos => decide (inUse < (⟨2010, 8, 25⟩ : Date))
  | .decaBDE => decide (inUse < inForce)
  | .pfoa => decide (inUse < pfoaFrom)
  | .pcb => decide (inUse ≤ inForce)
  | .sccp => decide (inUse ≤ (⟨2012, 7, 10⟩ : Date))
  | _ => false

/-- Art. 4(2) and Annex I: the article rules (six-month period, articles already in use). -/
def articleTransition (s : Substance) (a : Activity) (p : Product) (d : Date) : Bool :=
  p.form == .article &&
    ((match p.produced with
      | some pr => sixMonthArticle s pr d
      | none => false) ||
     (match p.inUseSince with
      | some u => art42InUse s u || (a == .use && entryInUse s u)
      | none => false))

/-- Art. 3(1) and 4: the activity is prohibited on `d`. -/
def prohibited (s : Substance) (a : Activity) (p : Product) (d : Date) : Bool :=
  listedInAnnexI s d && !p.labScale && !traceExempt s p d && !derogation s a p d &&
    !articleTransition s a p d

/-! ## Art. 4(3): closed-system site-limited intermediates -/

/-- Art. 4(3)(a): annotation in Annex I for closed-system site-limited intermediate use. None of
    the modelled entries carries one. -/
def intermediateAnnotation (_s : Substance) : Bool := false

/-- Art. 4(3)(b) to (d): conditions demonstrated by the manufacturer. -/
structure IntermediateCase where
  transformsIntoNonPOP : Bool
  closedSystemNoExposure : Bool
  manufacturingDetailsGiven : Bool
  deriving Repr

/-- Art. 4(3): a Member State may notify the Secretariat and permit the intermediate use. -/
def intermediatePermitted (s : Substance) (c : IntermediateCase) : Bool :=
  intermediateAnnotation s && c.transformsIntoNonPOP && c.closedSystemNoExposure &&
    c.manufacturingDetailsGiven

/-- Art. 4(3), third subparagraph: communication to the other Member States, the Commission and
    the Agency within one month of the notification to the Secretariat (day number). -/
def intermediateCommunicationDue (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months 1)

/-! ## Art. 5: stockpiles -/

/-- Art. 5: duty of the holder of a stockpile (Art. 2(13)). -/
inductive StockpileDuty where
  /-- Art. 5(1): no use permitted: manage as waste under Art. 7. -/
  | manageAsWaste
  /-- Art. 5(2): use permitted, greater than 50 kg: notify and manage safely. -/
  | notifyAndManageSafely
  /-- Use permitted, 50 kg or less: no Art. 5 duty. -/
  | noArt5Duty
  deriving DecidableEq, Repr

/-- Art. 5(1) and (2): the duty for a stockpile of `grams` (greater than 50 kg = 50 000 g). -/
def stockpileDuty (usePermitted : Bool) (grams : Nat) : StockpileDuty :=
  if !usePermitted then .manageAsWaste
  else if grams > 50000 then .notifyAndManageSafely else .noArt5Duty

/-- Art. 5(2): the first notification is due within 12 months of the date the Regulation (or
    850/2004) became applicable to the substance, or of the relevant amendment (day number). -/
def firstStockpileNotification (hol : List Date) (applicable : Date) : Nat :=
  periodEnd hol applicable (.months 12)

/-- Art. 5(2): the `k`-th annual notification (k = 0 is the first), on each anniversary. -/
def stockpileNotificationDate (applicable : Date) (k : Nat) : Date :=
  applicable.addMonths (12 * (k + 1))

/-- Art. 5(2): the `k`-th notification is still due if it falls on or before the deadline for
    restricted use of Annex I. -/
def stockpileNotificationRequired (applicable useDeadline : Date) (k : Nat) : Bool :=
  decide (stockpileNotificationDate applicable k ≤ useDeadline)

/-- Art. 5(2): the first notification is never due before twelve months have run. -/
theorem firstStockpileNotification_ge (hol : List Date) (applicable : Date) :
    (applicable.addMonths 12).toDays ≤ firstStockpileNotification hol applicable :=
  lastDay_le_periodEnd hol applicable (.months 12)

/-- Art. 5(2): exactly 50 kg is not notifiable; 50 kg and one gram is. -/
theorem stockpile_threshold :
    stockpileDuty true 50000 = .noArt5Duty ∧ stockpileDuty true 50001 = .notifyAndManageSafely ∧
    stockpileDuty false 1 = .manageAsWaste := by decide

/-! ## Art. 6: release reduction -/

/-- Helper for Art. 6(1): the earlier of two dates. -/
def earlier (a b : Date) : Date := if a ≤ b then a else b

/-- Art. 6(1): inventories within two years of the entry into force of this Regulation or of
    850/2004 (input), whichever came first (day number). -/
def inventoryDeadline (hol : List Date) (reg850InForce : Date) : Nat :=
  periodEnd hol (earlier inForce reg850InForce) (.years 2)

/-! ## Art. 7 and Annexes IV and V: waste -/

/-- Annex IV: concentration limit of Art. 7(4)(a), in micrograms per kg. -/
structure WasteLimit where
  main : Nat
  related : Option Nat := none
  deriving Repr

/-- Annex IV, PBDE row: base values 500 mg/kg until 29 December 2025, 350 from 30 December 2025,
    200 from 30 December 2027. -/
def pbdeAnnexIVBase (d : Date) : Nat :=
  if d.toDays < pbdeStep1.toDays then 500000
  else if d.toDays < pbdeStep2.toDays then 350000 else 200000

/-- Annex IV, PBDE row (b) and (c): the sum set out in Annex I, point 2, for mixtures and
    articles (the highest of points 2(a), (b) and (c)). -/
def pbdePoint2Max (d : Date) : Nat := max pbdeGeneral (max (pbdeRecovered d) (pbdeChild d))

/-- Annex IV, PBDE row: (a) 500 mg/kg; (b) and (c) the base value "or, if higher", the Annex I
    point 2 sum. -/
def pbdeAnnexIV (d : Date) : Nat :=
  if d.toDays < pbdeStep1.toDays then 500000 else max (pbdeAnnexIVBase d) (pbdePoint2Max d)

/-- Annex IV, PBDE row: the "if higher" clause never raises the value, since the Annex I point 2
    values never exceed the base values. -/
theorem pbdeAnnexIV_ifHigher_inert (d : Date) : pbdeAnnexIV d = pbdeAnnexIVBase d := by
  have h1 : pbdeStep1.toDays < pbdeChildStep.toDays := by decide
  have h2 : pbdeChildStep.toDays < pbdeStep2.toDays := by decide
  unfold pbdeAnnexIV pbdeAnnexIVBase pbdePoint2Max pbdeRecovered pbdeChild pbdeGeneral
  repeat' split
  all_goals first | decide | (exfalso; omega)

/-- Annex IV, PBDE row: the limit never exceeds 500 mg/kg. -/
theorem pbdeAnnexIV_le (d : Date) : pbdeAnnexIV d ≤ 500000 := by
  rw [pbdeAnnexIV_ifHigher_inert]
  unfold pbdeAnnexIVBase
  repeat' split
  all_goals decide

/-- Annex IV: limits of the substances other than PBDEs (none: not in Annex IV). PCDD/PCDF and
    dl-PCBs: 5 micrograms TEQ per kg, here 5 000 ng TEQ per kg, the general value (for the
    Art. 21a wastes use `pcddfRoutes`). -/
def annexIVFixed : Substance → Option WasteLimit
  | .pfos => some ⟨50000, none⟩
  | .ddt => some ⟨50000, none⟩
  | .hcb => some ⟨50000, none⟩
  | .pcb => some ⟨50000, none⟩
  | .hbcdd => some ⟨500000, none⟩
  | .pcp => some ⟨100000, none⟩
  | .sccp => some ⟨1500000, none⟩
  | .pfoa => some ⟨1000, some 40000⟩
  | .pfhxs => some ⟨1000, some 40000⟩
  | .pcddf => some ⟨5000, none⟩
  | _ => none

/-- Annex IV: concentration limit of a substance on `d` (PBDEs: sum of the five). -/
def annexIVLimit (s : Substance) (d : Date) : Option WasteLimit :=
  if s.isPBDE then some ⟨pbdeAnnexIV d, none⟩ else annexIVFixed s

/-- Art. 7(4)(a): content "below" the Annex IV limit (strict). -/
def WasteLimit.below (l : WasteLimit) (p : Presence) : Bool :=
  decide (p.main < l.main) &&
    (match l.related with
     | none => true
     | some r => decide (p.related < r))

/-- Art. 7(4)(a): the waste may be otherwise disposed of or recovered under Union law. A substance
    not in Annex IV is not regulated by Art. 7 (Art. 3(6)). -/
def mayBeOtherwiseManaged (s : Substance) (d : Date) (p : Presence) : Bool :=
  match annexIVLimit s d with
  | some l => l.below p
  | none => true

/-- Art. 21a: the kinds of waste with transitional PCDD/PCDF values. -/
inductive DioxinWaste where
  /-- Art. 21a(1): fly ash from biomass units for heat and power production. -/
  | biomassFlyAsh
  /-- Art. 21a(2): ashes and soot from private households. -/
  | householdAshSoot
  | other
  deriving DecidableEq, Repr

/-- Art. 21a(1): last day of the 10 micrograms/kg value, 30 December 2023. -/
def biomassTransitionEnd : Date := ⟨2023, 12, 30⟩

/-- Art. 21a(2): last day of the 15 micrograms/kg value, 31 December 2024. -/
def householdTransitionEnd : Date := ⟨2024, 12, 31⟩

/-- Annex IV and Art. 21a: PCDD/PCDF (and dl-PCB) limit in micrograms TEQ per kg, for dates
    from 10 June 2023. -/
def pcddfLimit (w : DioxinWaste) (d : Date) : Nat :=
  match w with
  | .biomassFlyAsh => if d.toDays ≤ biomassTransitionEnd.toDays then 10 else 5
  | .householdAshSoot => if d.toDays ≤ householdTransitionEnd.toDays then 15 else 5
  | .other => 5

/-- Art. 21a(2): the 15 micrograms/kg value for household ashes counts PCDD/PCDF only; otherwise
    dl-PCBs are included (Annex IV, footnote 2). -/
def pcddfIncludesDlPcb (w : DioxinWaste) (d : Date) : Bool :=
  match w with
  | .householdAshSoot => decide (householdTransitionEnd.toDays < d.toDays)
  | _ => true

/-- Art. 21a: from 1 January 2025 every waste has the 5 micrograms/kg limit. -/
theorem pcddf_uniform_from_2025 (w : DioxinWaste) (d : Date)
    (h : householdTransitionEnd.toDays < d.toDays) : pcddfLimit w d = 5 := by
  have h1 : biomassTransitionEnd.toDays < householdTransitionEnd.toDays := by decide
  cases w
  · show (if d.toDays ≤ biomassTransitionEnd.toDays then 10 else 5) = 5
    split
    · exfalso; omega
    · rfl
  · show (if d.toDays ≤ householdTransitionEnd.toDays then 15 else 5) = 5
    split
    · exfalso; omega
    · rfl
  · rfl

/-- Annex V Part 2, TEF table: congeners of PCDD, PCDF and dl-PCBs. -/
inductive Congener where
  | tcdd2378 | pecdd12378 | hxcdd123478 | hxcdd123678 | hxcdd123789 | hpcdd1234678 | ocdd
  | tcdf2378 | pecdf12378 | pecdf23478 | hxcdf123478 | hxcdf123678 | hxcdf123789 | hxcdf234678
  | hpcdf1234678 | hpcdf1234789 | ocdf
  | pcb77 | pcb81 | pcb105 | pcb114 | pcb118 | pcb123 | pcb126 | pcb169 | pcb156 | pcb157
  | pcb167 | pcb189
  deriving DecidableEq, Repr

/-- Annex V Part 2: the congener is a dioxin-like PCB. -/
def Congener.isDlPcb : Congener → Bool
  | .pcb77 | .pcb81 | .pcb105 | .pcb114 | .pcb118 | .pcb123 | .pcb126 | .pcb169 | .pcb156
  | .pcb157 | .pcb167 | .pcb189 => true
  | _ => false

/-- Annex V Part 2: toxic equivalency factor scaled by 100 000. -/
def tef : Congener → Nat
  | .tcdd2378 | .pecdd12378 => 100000
  | .hxcdd123478 | .hxcdd123678 | .hxcdd123789 => 10000
  | .hpcdd1234678 => 1000
  | .ocdd => 30
  | .tcdf2378 => 10000
  | .pecdf12378 => 3000
  | .pecdf23478 => 30000
  | .hxcdf123478 | .hxcdf123678 | .hxcdf123789 | .hxcdf234678 => 10000
  | .hpcdf1234678 | .hpcdf1234789 => 1000
  | .ocdf => 30
  | .pcb77 => 10
  | .pcb81 => 30
  | .pcb126 => 10000
  | .pcb169 => 3000
  | .pcb105 | .pcb114 | .pcb118 | .pcb123 | .pcb156 | .pcb157 | .pcb167 | .pcb189 => 3

/-- Annex IV footnote 2 and Annex V Part 2: TEQ (ng/kg x 100 000) of congener concentrations in
    ng/kg, with or without dl-PCBs. -/
def teq (withDlPcb : Bool) (sample : List (Congener × Nat)) : Nat :=
  (sample.filter (fun x => withDlPcb || !x.1.isDlPcb)).foldr (fun x acc => x.2 * tef x.1 + acc) 0

/-- Art. 7(4)(a), Annex IV and Art. 21a: the PCDD/PCDF content is below the limit. -/
def pcddfBelow (w : DioxinWaste) (d : Date) (sample : List (Congener × Nat)) : Bool :=
  decide (teq (pcddfIncludesDlPcb w d) sample < pcddfLimit w d * 1000 * 100000)

/-- Annex V Part 1: disposal and recovery operations. -/
inductive Operation where
  | D9 | D10 | R1 | R4 | other
  deriving DecidableEq, Repr

/-- Art. 7(2), 7(3) and Annex V Part 1: the operation is permitted (R1 and R4 exclude PCB waste;
    R4 only for the listed metal-industry residues and processes; never an operation recovering
    the POP itself). -/
def part1Permitted (op : Operation) (containsPCB r4Eligible recoversPOP : Bool) : Bool :=
  !recoversPOP &&
    match op with
    | .D9 | .D10 => true
    | .R1 => !containsPCB
    | .R4 => !containsPCB && r4Eligible
    | .other => false

/-- Annex V Part 2: storage locations. -/
inductive StorageSite where
  | hardRock | saltMine | hazardousLandfill
  deriving DecidableEq, Repr

/-- Annex V Part 2: maximum concentration limits, in micrograms per kg (PBDEs: sum; PCDD/PCDF
    and dl-PCBs: 5 mg/kg, here in ng TEQ per kg). -/
def part2Limit : Substance → Option WasteLimit
  | .tetraBDE | .pentaBDE | .hexaBDE | .heptaBDE | .decaBDE => some ⟨10000000, none⟩
  | .pfos => some ⟨50000, none⟩
  | .ddt => some ⟨5000000, none⟩
  | .hcb => some ⟨5000000, none⟩
  | .pcb => some ⟨50000, none⟩
  | .hbcdd => some ⟨1000000, none⟩
  | .pcp => some ⟨1000000, none⟩
  | .sccp => some ⟨10000000, none⟩
  | .pfoa => some ⟨50000, some 2000000⟩
  | .pfhxs => some ⟨50000, some 2000000⟩
  | .pcddf => some ⟨5000000, none⟩
  | _ => none

/-- Annex V Part 2: waste codes (Decision 2000/532/EC) to which Art. 7(4)(b) applies. -/
def part2Codes : List String :=
  ["100103", "100114", "100116", "100207", "100304", "100308", "100309", "100319", "100321",
   "100329", "100401", "100402", "100404", "100405", "100406", "100503", "100505", "100603",
   "100606", "100808", "100815", "100909", "161101", "161103", "170106", "170503", "170504",
   "170902", "170903", "190107", "190111", "190113", "190115", "190402", "190403", "200141"]

/-- Art. 7(4)(b) and Annex V Part 2, footnote 1: the content is "up to" the maxima; the maxima
    apply only to hazardous-waste landfills. -/
def withinPart2 (s : Substance) (site : StorageSite) (p : Presence) : Bool :=
  match part2Limit s with
  | none => false
  | some l =>
    match site with
    | .hazardousLandfill =>
      decide (p.main ≤ l.main) &&
        (match l.related with
         | none => true
         | some r => decide (p.related ≤ r))
    | _ => true

/-- Art. 7(4)(b)(i) to (iv) and Annex V Part 2, conditions (1) to (3) of permanent storage. -/
structure PermanentStorageCase where
  wasteCode : String
  site : StorageSite
  /-- (i): decontamination not feasible, destruction not preferable, authorised. -/
  decontaminationNotFeasible : Bool
  /-- (ii): information on the POP content given. -/
  contentInformed : Bool
  /-- (iii): Union law and implementing measures respected. -/
  unionLawRespected : Bool
  /-- (iv): other Member States, the Agency and the Commission informed. -/
  othersInformed : Bool
  /-- Condition (1), third indent: solidified or partly stabilised where feasible (landfills). -/
  solidified : Bool
  /-- Condition (2): Directive 1999/31/EC and Decision 2003/33/EC respected. -/
  landfillLawRespected : Bool
  /-- Condition (3): the operation is environmentally preferable. -/
  environmentallyPreferable : Bool
  deriving Repr

/-- Art. 7(4)(b): exceptional permanent storage is allowed. -/
def permanentStorageAllowed (s : Substance) (p : Presence) (c : PermanentStorageCase) : Bool :=
  part2Codes.contains c.wasteCode && withinPart2 s c.site p && c.decontaminationNotFeasible &&
    c.contentInformed && c.unionLawRespected && c.othersInformed &&
    (c.site != .hazardousLandfill || c.solidified) && c.landfillLawRespected &&
    c.environmentallyPreferable

/-- Art. 7: the routes open to the holder of POP waste. -/
inductive WasteRoute where
  /-- Art. 7(2): destruction or irreversible transformation (Annex V Part 1). -/
  | destroy
  /-- Art. 7(4)(a): other disposal or recovery under Union law. -/
  | otherwise
  /-- Art. 7(4)(b): permanent storage (Annex V Part 2). -/
  | permanentStorage
  deriving DecidableEq, Repr

/-- Art. 7(2) and (4): the permitted routes. -/
def wasteRoutes (s : Substance) (d : Date) (p : Presence) (c : Option PermanentStorageCase) :
    List WasteRoute :=
  [.destroy] ++ (if mayBeOtherwiseManaged s d p then [.otherwise] else []) ++
    (match c with
     | some c => if permanentStorageAllowed s p c then [.permanentStorage] else []
     | none => [])

/-- Helper for Art. 7(4)(b) and Annex V Part 2: TEQ in ng per kg rounded up, so that comparing it
    "up to" a whole number of ng is exact. -/
def teqNgCeil (withDlPcb : Bool) (sample : List (Congener × Nat)) : Nat :=
  (teq withDlPcb sample + 99999) / 100000

/-- Art. 7(2) and (4), Annex IV, Annex V Part 2 and Art. 21a: the permitted routes for waste
    containing PCDD/PCDF and dl-PCBs, from congener concentrations (ng/kg). -/
def pcddfRoutes (w : DioxinWaste) (d : Date) (sample : List (Congener × Nat))
    (c : Option PermanentStorageCase) : List WasteRoute :=
  [.destroy] ++ (if pcddfBelow w d sample then [.otherwise] else []) ++
    (match c with
     | some c =>
       if permanentStorageAllowed .pcddf ⟨teqNgCeil true sample, 0⟩ c then [.permanentStorage]
       else []
     | none => [])

/-- Annex IV and Annex V Part 2: for the substances other than PBDEs, every Annex IV limit is at
    most the Part 2 maximum. -/
theorem annexIV_le_part2_fixed :
    Substance.all.all (fun s =>
      match annexIVFixed s, part2Limit s with
      | some l, some m => decide (l.main ≤ m.main)
      | none, _ => true
      | some _, none => false) = true := by decide

/-- Annex IV and Annex V Part 2: for PBDEs the Annex IV limit is below the Part 2 maximum on
    every date. -/
theorem pbde_annexIV_le_part2 (d : Date) : pbdeAnnexIV d ≤ 10000000 := by
  have := pbdeAnnexIV_le d
  omega

/-- Art. 7(4) for PFOS: on a hazardous-waste landfill the Annex IV limit (below 50 mg/kg) and the
    Part 2 maximum (up to 50 mg/kg) leave only exactly 50 mg/kg for Art. 7(4)(b). -/
theorem pfos_landfill_window (d : Date) (x : Nat) :
    (mayBeOtherwiseManaged .pfos d ⟨x, 0⟩ = false ∧
      withinPart2 .pfos .hazardousLandfill ⟨x, 0⟩ = true) ↔ x = 50000 := by
  simp only [mayBeOtherwiseManaged, annexIVLimit, Substance.isPBDE, annexIVFixed,
    WasteLimit.below, withinPart2, part2Limit, Bool.false_eq_true, ↓reduceIte, Bool.and_true,
    decide_eq_false_iff_not, decide_eq_true_eq]
  omega

/-- Art. 7(6) with Art. 17 of Directive 2008/98/EC: control and traceability apply to waste
    containing an Annex IV substance. -/
def traceabilityRequired (s : Substance) (d : Date) : Bool := (annexIVLimit s d).isSome

/-! ## PCB equipment (Annex I, PCB entry) -/

/-- Annex I, PCB entry: deadline to identify and remove equipment, 31 December 2025. -/
def pcbRemovalDeadline : Date := ⟨2025, 12, 31⟩

/-- Annex I, PCB entry: equipment containing more than 0,005 % PCBs (50 000 micrograms per kg)
    and volumes greater than 0,05 dm3 (50 cm3). -/
def pcbEquipmentToRemove (pcbUgPerKg volumeCm3 : Nat) : Bool :=
  decide (pcbUgPerKg > 50000) && decide (volumeCm3 > 50)

/-- Annex I, PCB entry: the removal duty is overdue after 31 December 2025. -/
def pcbRemovalOverdue (pcbUgPerKg volumeCm3 : Nat) (stillInUse : Bool) (d : Date) : Bool :=
  pcbEquipmentToRemove pcbUgPerKg volumeCm3 && stillInUse && decide (pcbRemovalDeadline < d)

/-! ## Arts. 8, 13, 14, 18, 19: deadlines -/

/-- Art. 8(1)(d), (e) and 8(1a): comments within eight weeks of the notice (day number). -/
def commentDeadline (hol : List Date) (notice : Date) : Nat := periodEnd hol notice (.weeks 8)

/-- Art. 8(1)(i): the Agency's report within 12 months of the Commission's request. -/
def agencyReportDue (hol : List Date) (request : Date) : Nat := periodEnd hol request (.months 12)

/-- Art. 8(1a), third subparagraph: SEAC opinion at the latest 9 months after the report. -/
def seacOpinionDue (hol : List Date) (report : Date) : Nat := periodEnd hol report (.months 9)

/-- Art. 13(1), second subparagraph: the report is updated annually where new data exist, and at
    least every three years. -/
def reportUpdateDue (lastUpdate : Date) (newData : Bool) : Date :=
  lastUpdate.addMonths (if newData then 12 else 36)

/-- Art. 13(1), last subparagraph (Regulation 2026/2382): from 23 November 2026 a Member State
    may exempt information from the report on grounds of defence, provided Convention reporting
    is not undermined. -/
def defenceReportingExemption (d : Date) (defenceGround undermineConvention : Bool) : Bool :=
  decide (defenceAmendmentFrom ≤ d) && defenceGround && !undermineConvention

/-- Art. 14: penalty rules notified by 16 July 2020 at the latest (unless notified earlier). -/
def penaltyNotificationDeadline : Date := ⟨2020, 7, 16⟩

/-- Art. 14: notification on time. -/
def penaltiesNotifiedOnTime (notifiedBefore : Bool) (notified : Date) : Bool :=
  notifiedBefore || decide (notified ≤ penaltyNotificationDeadline)

/-- Art. 18(2): start of the five-year delegation period, 1 January 2026. -/
def delegationStart : Date := ⟨2026, 1, 1⟩

/-- Art. 18(2): the delegation runs for five years, until the day before this date. -/
def delegationPeriodEnd : Date := delegationStart.addMonths 60

/-- Art. 18(2): the Commission's report is due nine months before the end of the period. -/
def delegationReportDue : Date := delegationStart.addMonths 51

/-- Art. 18(2): the period ends on 31 December 2030 (the next one starts on 1 January 2031) and
    the report is due by 1 April 2030. -/
theorem delegation_dates :
    delegationPeriodEnd = ⟨2031, 1, 1⟩ ∧ delegationReportDue = ⟨2030, 4, 1⟩ := by decide

/-- Art. 18(6): end of the objection period (two months, extended by two months on request). -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 19: designation of competent authorities within three months of the entry into force. -/
def competentAuthorityDue (hol : List Date) : Nat := periodEnd hol inForce (.months 3)

/-! ## Theorems -/

/-- Helper for Art. 4(1)(b): "equal to or below" is preserved when the content decreases. -/
theorem within_mono {b : Option Nat} {x y : Nat} (h : x ≤ y) (hy : within b y = true) :
    within b x = true := by
  cases b with
  | none => rfl
  | some b =>
    simp only [within, decide_eq_true_eq] at *
    omega

/-- Helper for Art. 4(1)(b): a limit set allowing a content allows any smaller content. -/
theorem TraceLimit.allows_mono (l : TraceLimit) {p q : Presence} (h : p.le q)
    (hq : l.allows q = true) : l.allows p = true := by
  obtain ⟨h1, h2⟩ := h
  simp only [TraceLimit.allows, Bool.and_eq_true] at *
  obtain ⟨⟨a, b⟩, c⟩ := hq
  exact ⟨⟨within_mono h1 a, within_mono h2 b⟩, within_mono (by omega) c⟩

/-- Art. 4(1)(b): if a product is a trace contaminant, so is the same product with less of the
    substance. -/
theorem traceExempt_mono (s : Substance) (p : Product) (q : Presence) (d : Date)
    (h : q.le p.presence) (hp : traceExempt s p d = true) :
    traceExempt s { p with presence := q } d = true := by
  simp only [traceExempt, List.any_eq_true] at *
  obtain ⟨l, hl, ha⟩ := hp
  exact ⟨l, hl, l.allows_mono h ha⟩

/-- Art. 4(1)(a): laboratory-scale research and reference standards are never prohibited. -/
theorem labScale_not_prohibited (s : Substance) (a : Activity) (p : Product) (d : Date)
    (h : p.labScale = true) : prohibited s a p d = false := by
  simp [prohibited, h]

/-- Art. 3(1): nothing is prohibited for a substance not (yet) listed in Annex I. -/
theorem not_listed_not_prohibited (s : Substance) (a : Activity) (p : Product) (d : Date)
    (h : listedInAnnexI s d = false) : prohibited s a p d = false := by
  simp [prohibited, h]

/-- Annex I: the C9-C21 PFCA and MCCP entries apply from 16 December 2026, not the day before. -/
theorem new_entries_from_16_december_2026 :
    listedInAnnexI .lcPfca ⟨2026, 12, 15⟩ = false ∧ listedInAnnexI .lcPfca ⟨2026, 12, 16⟩ = true ∧
    listedInAnnexI .mccp ⟨2026, 12, 15⟩ = false ∧ listedInAnnexI .mccp ⟨2026, 12, 16⟩ = true := by
  decide

/-- Annex I, PCDD/PCDF: an unintentional by-product listed only in Annexes III and IV, never
    prohibited under Art. 3. -/
theorem pcddf_not_in_annexI (a : Activity) (p : Product) (d : Date) :
    prohibited .pcddf a p d = false :=
  not_listed_not_prohibited _ _ _ _ rfl

/-- Annex I, UV-328 point 1: the trace limit never increases over time. -/
theorem uv328Limit_antitone {d e : Date} (h : d.toDays ≤ e.toDays) :
    uv328Limit e ≤ uv328Limit d := by
  have h1 : uv328Step2.toDays < uv328Step3.toDays := by decide
  unfold uv328Limit
  repeat' split
  all_goals first | decide | (exfalso; omega)

/-- Annex I, Dechlorane Plus point 1: the trace limit never increases over time. -/
theorem dechloraneLimit_antitone {d e : Date} (h : d.toDays ≤ e.toDays) :
    dechloraneLimit e ≤ dechloraneLimit d := by
  unfold dechloraneLimit
  repeat' split
  all_goals first | decide | (exfalso; omega)

/-- Annex I, PBDE point 2(b): the recovered-material limit never increases over time. -/
theorem pbdeRecovered_antitone {d e : Date} (h : d.toDays ≤ e.toDays) :
    pbdeRecovered e ≤ pbdeRecovered d := by
  have h1 : pbdeStep1.toDays < pbdeStep2.toDays := by decide
  unfold pbdeRecovered
  repeat' split
  all_goals first | decide | (exfalso; omega)

/-- Annex I, PBDE point 2(c): from 17 May 2027 the toy and childcare value equals the general
    10 mg/kg value, so recovered material no longer helps. -/
theorem pbdeChild_general_from_2027 (d : Date) (h : pbdeChildStep.toDays ≤ d.toDays) :
    pbdeChild d = pbdeGeneral := by
  have h1 : pbdeStep1.toDays < pbdeChildStep.toDays := by decide
  unfold pbdeChild pbdeGeneral
  repeat' split
  all_goals first | rfl | (exfalso; omega)

/-- Annex I, UV-328 point 2(g): after 31 December 2043 the capped spare-part exemption is spent,
    whatever the service life. -/
theorem uv328_spareParts_capped (a : Activity) (p : Product) (e d : Date)
    (hp : p.purpose = .sparePartsCapped e) (hd : sparePartsCap < d) :
    derogation .uv328 a p d = false := by
  have hn : decide (d ≤ sparePartsCap) = false :=
    decide_eq_false (fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hd h'))
  simp only [derogation, hp, hn, Bool.and_false]

/-- Art. 4(2) and Annex I, PFOA point 8: an article first in use on 4 July 2020 is covered by
    Art. 4(2) ("before or on") but not by point 8 ("before"). -/
theorem pfoa_art42_vs_point8 :
    art42InUse .pfoa ⟨2020, 7, 4⟩ = true ∧ entryInUse .pfoa ⟨2020, 7, 4⟩ = false := by decide

/-- Art. 4(2): the six-month period is not available for substances carried over from 850/2004. -/
theorem sixMonth_only_new (pr d : Date) : sixMonthArticle .ddt pr d = false := by
  have : decide (inForce < inForce) = false := by decide
  simp [sixMonthArticle, annexIFrom, this]

/-- Art. 4(3): no modelled substance can currently be used as a closed-system site-limited
    intermediate. -/
theorem no_intermediate_use (s : Substance) (c : IntermediateCase) :
    intermediatePermitted s c = false := by
  simp [intermediatePermitted, intermediateAnnotation]

/-- Art. 3(1): non-vacuity witness: a ski jacket with 0,5 mg/kg PFOA placed on the market on
    11 December 2026 is prohibited. -/
theorem pfoa_jacket_prohibited :
    prohibited .pfoa .placing { form := .article, presence := ⟨500, 0⟩ } ⟨2026, 12, 11⟩ = true := by
  decide

end EuLaw.Chemicals.POPs
