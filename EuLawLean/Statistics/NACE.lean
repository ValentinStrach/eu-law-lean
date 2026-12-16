import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Statistics.EuropeanStatistics

/-!
# Regulation (EC) No 1893/2006: the statistical classification of economic activities (NACE)

Regulation (EC) No 1893/2006 of the European Parliament and of the Council of 20 December 2006
establishing the statistical classification of economic activities NACE Revision 2 and amending
Council Regulation (EEC) No 3037/90 as well as certain EC Regulations on specific statistical
domains (OJ L 393, 30.12.2006, p. 1), ELI <http://data.europa.eu/eli/reg/2006/1893/oj>.

Version used: consolidated text 02006R1893-20250101 (1 January 2025), retrieved from CELLAR,
which includes:

* M1, Regulation (EC) No 295/2008 (structural business statistics, recast; OJ L 97, 9.4.2008,
  p. 13). Its Art. 14(1) expressly repeals Art. 20 (transitional double reporting of 2008
  structural business statistics in NACE Rev. 1.1 and NACE Rev. 2). The consolidated text also
  marks Art. 11 (amendments to Regulation 58/97, which Regulation 295/2008 repealed) and Annex II
  as deleted by M1; the express repeal of Art. 11 was not found in Regulation 295/2008.
* M2, Regulation (EU) 2019/1243 (OJ L 198, 25.7.2019, p. 241), in force on 26 July 2019 (the day
  following publication): Art. 6(2) replaced by a delegation to amend Annex I, Art. 6a inserted,
  Art. 7(3) (regulatory procedure with scrutiny) deleted.
* M3, Commission Delegated Regulation (EU) 2023/137 of 10 October 2022 (OJ L 19, 20.1.2023,
  p. 5), which replaces Annex I by NACE Rev. 2 Update 1 (NACE Rev. 2.1), with corrigendum C1
  (1.10.2025, heading of section U), already included in the consolidated text. Its Art. 2 (the
  dates from which NACE Rev. 2.1 applies, by domain) is not part of the consolidated text; it was
  read in the act itself (CELLAR 32023R0137).

CELLAR also lists Regulation (EU) No 70/2012 as an amending act: its Art. 10 repeals Regulation
(EC) No 1172/98, which Art. 13 amends; it does not change the text of Regulation 1893/2006. No
amending act is recorded after 2023/137, so the version used is the one in force on
11 December 2026. Pending proposals were not checked against their text; none is modelled.

The body of the Regulation still says "NACE Rev. 2": since 2023/137, Annex I (to which Art. 2(2)
refers) is NACE Rev. 2.1. Sections, divisions, groups and classes below are those of the Annex in
force unless marked Rev. 2 (the original Annex I, OJ L 393, 30.12.2006, read in CELLAR 32006R1893).

## Checked figures and rules

* Art. 1(2): the Regulation applies only to the use of NACE for statistical purposes.
* Art. 2(1): four levels: sections (letter), divisions (two digits), groups (three), classes
  (four); Art. 2(2): the classification is set out in Annex I.
* Annex I (Rev. 2.1): 22 sections A to V, 87 divisions, 287 groups, 651 classes (counted in the
  consolidated text). Rev. 2 (original Annex I): 21 sections A to U, 88 divisions, 272 groups,
  615 classes. The Rev. 2.1 divisions are the Rev. 2 divisions without division 45.
* Rev. 2.1 sections by division: A 01-03, B 05-09, C 10-33, D 35, E 36-39, F 41-43, G 46-47,
  H 49-53, I 55-56, J 58-60, K 61-63, L 64-66, M 68, N 69-75, O 77-82, P 84, Q 85, R 86-88,
  S 90-93, T 94-96, U 97-98, V 99. Rev. 2: as above up to I, but G 45-47, J 58-63, K 64-66, L 68,
  M 69-75, N 77-82, O 84, P 85, Q 86-88, R 90-93, S 94-96, T 97-98, U 99.
* Art. 3: the Commission uses NACE for all statistics classified by economic activity.
* Art. 4(1), (2): Member States use NACE or a national classification derived from it, which may
  add headings and levels and use different codes; each level except the highest consists of the
  same headings as the NACE level or of an exact breakdown of them.
* Art. 4(3): drafts to the Commission for approval before publication; conformity check within
  two months; correspondence table required.
* Art. 4(4), (5): authorised aggregation of headings, decision within three months, no
  subdivision of aggregated headings other than NACE's, periodic review.
* Art. 5(a) to (d): explanatory notes, classification guidelines, correspondence tables between
  Rev. 1.1 and Rev. 2 (both ways), consistency with other classifications.
* Art. 6(1): implementation decisions and transition measures by the regulatory procedure of
  Art. 7(2); Art. 6(2): delegated acts amending Annex I; Art. 6(3): benefits must outweigh costs
  and additional burdens stay within a reasonable limit.
* Art. 6a(2): delegation for five years from 26 July 2019, report at the latest nine months
  before the end of each period, tacit extension unless opposed at the latest three months
  before its end; Art. 6a(3): revocation takes effect the day after publication or later;
  Art. 6a(6): objection period of three months, extended by three months.
* Art. 7: Statistical Programme Committee (now the ESS Committee, Art. 28(3) of Regulation
  223/2009); Art. 5(6) period of Decision 1999/468 set at three months.
* Art. 8(1): business register units classified according to NACE; Art. 8(2): activities from
  1 January 2008; Art. 8(3): short-term statistics and the labour cost index from 1 January 2009;
  Art. 8(4): not national accounts, economic accounts for agriculture, balance of payments,
  trade in services and foreign direct investment.
* Arts. 9 to 19: amendments to Regulations 3037/90, 3924/91 (sections B and C), 1165/98
  (B to N and P to S; Annex III: Annex A B to E, Annex B F, Annex C division 47, Annex D
  divisions 45 and 46 and sections H to N and P to S), 1172/98, 530/1999 (B to N and P to S),
  2150/2002 (Annex IV: sections A to U), 450/2003 (B to S; back data B to N from 2000Q1 to
  2008Q4; Rev. 2 from 2009Q1), 48/2004 (group 24.1), 808/2004 (Annex V: C to N, R, division
  95, K after pilot studies), 1552/2005 (B to N and R to S). These letters are Rev. 2 letters.
* Art. 21: in force on the twentieth day following publication (19 January 2007); applies from
  1 January 2008.
* Delegated Regulation 2023/137, Art. 2(1): Rev. 2.1 applies to data transmissions for reference
  periods from 1 January 2025; Art. 2(2)(a) to (m): later dates by domain, the latest
  1 January 2031 (health domain of Regulation 2019/1700); point (k) (ESA 2010 Annex B) uses the
  transmission date (September 2029), point (l) second indent a data collection period, point (m)
  first indent the base year 2025. Art. 3: in force on the twentieth day following publication
  (9 February 2023).

## Case law (operative parts and reasoning read on CELLAR in this run)

* C-486/21, 10 November 2022, operative part point 4 and paragraph 96: a contracting
  authority requiring enrolment on a trade or professional register must refer to the CPV, not to
  NACE Rev. 2; Art. 1(2) limits the Regulation to statistical use.
* C-133/23, Omya, 18 April 2024: the operative part interprets Directive 2003/96 (electricity used
  for grinding limestone into fillers is not used in a mineralogical process; electricity for
  surface-treated fillers is). Its reasoning on NACE Rev. 2: "mineralogical processes" are those
  in division 23 of section C (paragraph 31); the explanatory notes are not binding but useful
  (paragraphs 35, 36); crushing and grinding without substantial transformation belong to section
  B, with substantial transformation to section C, wherever performed (paragraphs 42, 43); the
  principal activity, by value added, matters for statistical purposes (paragraph 48), but not for
  the Directive (paragraph 53).

## Assumptions

* Art. 4(2) "except for the highest" is read as the section level: national section levels are
  unconstrained, division, group and class levels must be equal to or an exact breakdown of NACE.
  An exact breakdown is a mapping of every national heading to one NACE heading of the level that
  reaches every NACE heading. Additional national levels are not constrained here.
* Art. 4(4): the subdivision of an aggregated heading "in a way different from NACE" is read as
  any subdivision other than into the very NACE headings aggregated.
* Arts. 4(3), 4(4): the two- and three-month periods run from receipt of the draft or of the
  complete request and are computed under Regulation 1182/71 (with its roll-forward to a working
  day).
* Art. 6a(2): the five-year periods end on the anniversary 26 July (2024, 2029, ...); the report
  and opposition deadlines are 26 October and 26 April before it. Art. 6a(6): the objection period
  is counted in calendar months from notification (`Date.addMonths`).
* Art. 8(2): "economic activities performed from 1 January 2008 onwards" is read as reference
  periods starting on or after that date.
* 2023/137, Art. 2: "each reference period from" a date means reference periods starting on or
  after it; "data rebased on the year 2025" covers base years 2025 and later; the "data
  collection period" of point (l) is given by its start date. Point (m) refers to Art. 6(1)(a)
  (short-term business statistics) and Art. 6(2)(c), (d) (ICT usage and e-commerce, innovation)
  of Regulation 2019/2152 (read in CELLAR 32019R2152): short-term statistics therefore switch to
  Rev. 2.1 only for data rebased on 2025. Domains not listed in Art. 2(2) (business registers,
  balance of payments) follow Art. 2(1). The national accounts excluded by Art. 8(4)(a) are
  identified with the ESA 2010 transmission programme of point (k), and "from September 2029"
  is read as from 1 September 2029. Art. 8(4) exclusions are kept for Rev. 2: for those domains
  the sectoral act decides until Rev. 2.1 applies under 2023/137.
* Rev. 2 letters in Arts. 10 to 19 are translated to Rev. 2.1 sections by division number only;
  division contents changed (e.g. division 45 disappeared, its repair activities are now group
  95.3 in section T), which the correspondence tables of Art. 5(c) govern and are not modelled.

Not modelled: the headings of the 287 groups and 651 classes (only the codes, plus a few
headings), the explanatory notes, Annexes III and IV beyond the scope clauses, the comitology
mapping of Regulation 182/2011 for the Art. 7(2) procedure.
-/

namespace EuLaw.Statistics.NACE

open EuLaw.Time

/-! ## Revisions and levels (Arts. 2, 5, 6) -/

/-- Art. 5(c), Art. 6(1)(b) and Annex I: the revisions involved: NACE Rev. 1.1 (before
    1 January 2008), Rev. 2 (original Annex I) and Rev. 2.1 (Annex I as replaced by Delegated
    Regulation 2023/137). -/
inductive Revision where
  | rev1_1
  | rev2
  | rev2_1
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) to (d): the four levels of NACE. -/
inductive Level where
  | sectionLevel
  | divisionLevel
  | groupLevel
  | classLevel
  deriving DecidableEq, Repr

/-- Art. 2(1): depth of a level, 1 for sections to 4 for classes. -/
def Level.depth : Level → Nat
  | .sectionLevel => 1
  | .divisionLevel => 2
  | .groupLevel => 3
  | .classLevel => 4

/-- Art. 2(1)(b) to (d): number of digits of the numerical code (0 for sections, which have an
    alphabetical code under Art. 2(1)(a)). -/
def Level.digits : Level → Nat
  | .sectionLevel => 0
  | .divisionLevel => 2
  | .groupLevel => 3
  | .classLevel => 4

/-- Art. 2(1)(b) to (d): below the section level, the number of digits equals the depth. -/
theorem Level.digits_eq_depth (l : Level) (h : l ≠ .sectionLevel) : l.digits = l.depth := by
  cases l <;> simp_all [Level.digits, Level.depth]

/-! ## Sections (Art. 2(1)(a), Annex I) -/

/-- Art. 2(1)(a) and Annex I as in force (Rev. 2.1): the 22 sections A to V. -/
inductive Section21 where
  | A | B | C | D | E | F | G | H | I | J | K | L | M | N | O | P | Q | R | S | T | U | V
  deriving DecidableEq, Repr

/-- Annex I (Rev. 2.1): all sections in order. -/
def Section21.all : List Section21 :=
  [.A, .B, .C, .D, .E, .F, .G, .H, .I, .J, .K, .L, .M, .N, .O, .P, .Q, .R, .S, .T, .U, .V]

/-- Annex I (Rev. 2.1): the letter of a section (Art. 2(1)(a)). -/
def Section21.letter : Section21 → Char
  | .A => 'A' | .B => 'B' | .C => 'C' | .D => 'D' | .E => 'E' | .F => 'F' | .G => 'G'
  | .H => 'H' | .I => 'I' | .J => 'J' | .K => 'K' | .L => 'L' | .M => 'M' | .N => 'N'
  | .O => 'O' | .P => 'P' | .Q => 'Q' | .R => 'R' | .S => 'S' | .T => 'T' | .U => 'U'
  | .V => 'V'

/-- Annex I (Rev. 2.1): section headings. -/
def Section21.name : Section21 → String
  | .A => "Agriculture, forestry and fishing"
  | .B => "Mining and quarrying"
  | .C => "Manufacturing"
  | .D => "Electricity, gas, steam and air conditioning supply"
  | .E => "Water supply; sewerage, waste management and remediation activities"
  | .F => "Construction"
  | .G => "Wholesale and retail trade"
  | .H => "Transportation and storage"
  | .I => "Accommodation and food service activities"
  | .J => "Publishing, broadcasting, and content production and distribution activities"
  | .K => "Telecommunication, computer programming, consulting, computing infrastructure and \
           other information service activities"
  | .L => "Financial and insurance activities"
  | .M => "Real estate activities"
  | .N => "Professional, scientific and technical activities"
  | .O => "Administrative and support service activities"
  | .P => "Public administration and defence; compulsory social security"
  | .Q => "Education"
  | .R => "Human health and social work activities"
  | .S => "Arts, sports and recreation"
  | .T => "Other service activities"
  | .U => "Activities of households as employers and undifferentiated goods- and \
           service-producing activities of households for own use"
  | .V => "Activities of extraterritorial organisations and bodies"

/-- Annex I (Rev. 2.1): the section of a two-digit division code (`none` if no such division). -/
def sectionOf21 (d : Nat) : Option Section21 :=
  if 1 ≤ d ∧ d ≤ 3 then some .A
  else if 5 ≤ d ∧ d ≤ 9 then some .B
  else if 10 ≤ d ∧ d ≤ 33 then some .C
  else if d = 35 then some .D
  else if 36 ≤ d ∧ d ≤ 39 then some .E
  else if 41 ≤ d ∧ d ≤ 43 then some .F
  else if 46 ≤ d ∧ d ≤ 47 then some .G
  else if 49 ≤ d ∧ d ≤ 53 then some .H
  else if 55 ≤ d ∧ d ≤ 56 then some .I
  else if 58 ≤ d ∧ d ≤ 60 then some .J
  else if 61 ≤ d ∧ d ≤ 63 then some .K
  else if 64 ≤ d ∧ d ≤ 66 then some .L
  else if d = 68 then some .M
  else if 69 ≤ d ∧ d ≤ 75 then some .N
  else if 77 ≤ d ∧ d ≤ 82 then some .O
  else if d = 84 then some .P
  else if d = 85 then some .Q
  else if 86 ≤ d ∧ d ≤ 88 then some .R
  else if 90 ≤ d ∧ d ≤ 93 then some .S
  else if 94 ≤ d ∧ d ≤ 96 then some .T
  else if 97 ≤ d ∧ d ≤ 98 then some .U
  else if d = 99 then some .V
  else none

/-- Original Annex I (Rev. 2, OJ L 393, 30.12.2006): the 21 sections A to U. The letters of
    Arts. 10 to 19 and Annexes III to V refer to these. -/
inductive Section2 where
  | A | B | C | D | E | F | G | H | I | J | K | L | M | N | O | P | Q | R | S | T | U
  deriving DecidableEq, Repr

/-- Original Annex I (Rev. 2): all sections in order. -/
def Section2.all : List Section2 :=
  [.A, .B, .C, .D, .E, .F, .G, .H, .I, .J, .K, .L, .M, .N, .O, .P, .Q, .R, .S, .T, .U]

/-- Original Annex I (Rev. 2): position of a section (A = 0), to express ranges such as
    "sections B to N" in Arts. 12, 14, 16, 19. -/
def Section2.idx (s : Section2) : Nat := (Section2.all.idxOf s)

/-- Arts. 12, 14, 16, 19: the sections from `a` to `b` inclusive (Rev. 2 letters). -/
def Section2.range (a b : Section2) : List Section2 :=
  Section2.all.filter (fun s => a.idx ≤ s.idx && s.idx ≤ b.idx)

/-- Original Annex I (Rev. 2): the letter of a section. -/
def Section2.letter : Section2 → Char
  | .A => 'A' | .B => 'B' | .C => 'C' | .D => 'D' | .E => 'E' | .F => 'F' | .G => 'G'
  | .H => 'H' | .I => 'I' | .J => 'J' | .K => 'K' | .L => 'L' | .M => 'M' | .N => 'N'
  | .O => 'O' | .P => 'P' | .Q => 'Q' | .R => 'R' | .S => 'S' | .T => 'T' | .U => 'U'

/-- Original Annex I (Rev. 2): section headings. -/
def Section2.name : Section2 → String
  | .A => "Agriculture, forestry and fishing"
  | .B => "Mining and quarrying"
  | .C => "Manufacturing"
  | .D => "Electricity, gas, steam and air conditioning supply"
  | .E => "Water supply; sewerage, waste management and remediation activities"
  | .F => "Construction"
  | .G => "Wholesale and retail trade; repair of motor vehicles and motorcycles"
  | .H => "Transportation and storage"
  | .I => "Accommodation and food service activities"
  | .J => "Information and communication"
  | .K => "Financial and insurance activities"
  | .L => "Real estate activities"
  | .M => "Professional, scientific and technical activities"
  | .N => "Administrative and support service activities"
  | .O => "Public administration and defence; compulsory social security"
  | .P => "Education"
  | .Q => "Human health and social work activities"
  | .R => "Arts, entertainment and recreation"
  | .S => "Other service activities"
  | .T => "Activities of households as employers; undifferentiated goods- and \
           services-producing activities of households for own use"
  | .U => "Activities of extraterritorial organisations and bodies"

/-- Original Annex I (Rev. 2): the section of a two-digit division code. -/
def sectionOf2 (d : Nat) : Option Section2 :=
  if 1 ≤ d ∧ d ≤ 3 then some .A
  else if 5 ≤ d ∧ d ≤ 9 then some .B
  else if 10 ≤ d ∧ d ≤ 33 then some .C
  else if d = 35 then some .D
  else if 36 ≤ d ∧ d ≤ 39 then some .E
  else if 41 ≤ d ∧ d ≤ 43 then some .F
  else if 45 ≤ d ∧ d ≤ 47 then some .G
  else if 49 ≤ d ∧ d ≤ 53 then some .H
  else if 55 ≤ d ∧ d ≤ 56 then some .I
  else if 58 ≤ d ∧ d ≤ 63 then some .J
  else if 64 ≤ d ∧ d ≤ 66 then some .K
  else if d = 68 then some .L
  else if 69 ≤ d ∧ d ≤ 75 then some .M
  else if 77 ≤ d ∧ d ≤ 82 then some .N
  else if d = 84 then some .O
  else if d = 85 then some .P
  else if 86 ≤ d ∧ d ≤ 88 then some .Q
  else if 90 ≤ d ∧ d ≤ 93 then some .R
  else if 94 ≤ d ∧ d ≤ 96 then some .S
  else if 97 ≤ d ∧ d ≤ 98 then some .T
  else if d = 99 then some .U
  else none

/-! ## Annex I as in force (Rev. 2.1): divisions, groups, classes -/

/-- Annex I (Rev. 2.1): the 87 divisions (two-digit codes, Art. 2(1)(b)). -/
def divisions21 : List Nat := [
  1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17,
  18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33,
  35, 36, 37, 38, 39, 41, 42, 43, 46, 47, 49, 50, 51, 52, 53, 55,
  56, 58, 59, 60, 61, 62, 63, 64, 65, 66, 68, 69, 70, 71, 72, 73,
  74, 75, 77, 78, 79, 80, 81, 82, 84, 85, 86, 87, 88, 90, 91, 92,
  93, 94, 95, 96, 97, 98, 99
]

/-- Annex I (Rev. 2.1): the 287 groups (Art. 2(1)(c)), group `dd.g` written `dd * 10 + g`. -/
def groups21 : List Nat := [
  11, 12, 13, 14, 15, 16, 17, 21, 22, 23, 24, 31, 32, 33, 51, 52,
  61, 62, 71, 72, 81, 89, 91, 99, 101, 102, 103, 104, 105, 106, 107, 108,
  109, 110, 120, 131, 132, 133, 139, 141, 142, 151, 152, 161, 162, 171, 172, 181,
  182, 191, 192, 201, 202, 203, 204, 205, 206, 211, 212, 221, 222, 231, 232, 233,
  234, 235, 236, 237, 239, 241, 242, 243, 244, 245, 251, 252, 253, 254, 255, 256,
  259, 261, 262, 263, 264, 265, 266, 267, 271, 272, 273, 274, 275, 279, 281, 282,
  283, 284, 289, 291, 292, 293, 301, 302, 303, 304, 309, 310, 321, 322, 323, 324,
  325, 329, 331, 332, 351, 352, 353, 354, 360, 370, 381, 382, 383, 390, 410, 421,
  422, 429, 431, 432, 433, 434, 435, 436, 439, 461, 462, 463, 464, 465, 466, 467,
  468, 469, 471, 472, 473, 474, 475, 476, 477, 478, 479, 491, 492, 493, 494, 495,
  501, 502, 503, 504, 511, 512, 521, 522, 523, 531, 532, 533, 551, 552, 553, 554,
  559, 561, 562, 563, 564, 581, 582, 591, 592, 601, 602, 603, 611, 612, 619, 621,
  622, 629, 631, 639, 641, 642, 643, 649, 651, 652, 653, 661, 662, 663, 681, 682,
  683, 691, 692, 701, 702, 711, 712, 721, 722, 731, 732, 733, 741, 742, 743, 749,
  750, 771, 772, 773, 774, 775, 781, 782, 791, 799, 800, 811, 812, 813, 821, 822,
  823, 824, 829, 841, 842, 843, 851, 852, 853, 854, 855, 856, 861, 862, 869, 871,
  872, 873, 879, 881, 889, 901, 902, 903, 911, 912, 913, 914, 920, 931, 932, 941,
  942, 949, 951, 952, 953, 954, 961, 962, 963, 964, 969, 970, 981, 982, 990
]

/-- Annex I (Rev. 2.1): the 651 classes (Art. 2(1)(d)), class `dd.gc` written
    `dd * 100 + g * 10 + c`. -/
def classes21 : List Nat := [
  111, 112, 113, 114, 115, 116, 119, 121, 122, 123, 124, 125, 126, 127,
  128, 129, 130, 141, 142, 143, 144, 145, 146, 147, 148, 150, 161, 162,
  163, 170, 210, 220, 230, 240, 311, 312, 321, 322, 330, 510, 520, 610,
  620, 710, 721, 729, 811, 812, 891, 892, 893, 899, 910, 990, 1011, 1012,
  1013, 1020, 1031, 1032, 1039, 1041, 1042, 1051, 1052, 1061, 1062, 1071, 1072, 1073,
  1081, 1082, 1083, 1084, 1085, 1086, 1089, 1091, 1092, 1101, 1102, 1103, 1104, 1105,
  1106, 1107, 1200, 1310, 1320, 1330, 1391, 1392, 1393, 1394, 1395, 1396, 1399, 1410,
  1421, 1422, 1423, 1424, 1429, 1511, 1512, 1520, 1611, 1612, 1621, 1622, 1623, 1624,
  1625, 1626, 1627, 1628, 1711, 1712, 1721, 1722, 1723, 1724, 1725, 1811, 1812, 1813,
  1814, 1820, 1910, 1920, 2011, 2012, 2013, 2014, 2015, 2016, 2017, 2020, 2030, 2041,
  2042, 2051, 2059, 2060, 2110, 2120, 2211, 2212, 2221, 2222, 2223, 2224, 2225, 2226,
  2311, 2312, 2313, 2314, 2315, 2320, 2331, 2332, 2341, 2342, 2343, 2344, 2345, 2351,
  2352, 2361, 2362, 2363, 2364, 2365, 2366, 2370, 2391, 2399, 2410, 2420, 2431, 2432,
  2433, 2434, 2441, 2442, 2443, 2444, 2445, 2446, 2451, 2452, 2453, 2454, 2511, 2512,
  2521, 2522, 2530, 2540, 2551, 2552, 2553, 2561, 2562, 2563, 2591, 2592, 2593, 2594,
  2599, 2611, 2612, 2620, 2630, 2640, 2651, 2652, 2660, 2670, 2711, 2712, 2720, 2731,
  2732, 2733, 2740, 2751, 2752, 2790, 2811, 2812, 2813, 2814, 2815, 2821, 2822, 2823,
  2824, 2825, 2829, 2830, 2841, 2842, 2891, 2892, 2893, 2894, 2895, 2896, 2897, 2899,
  2910, 2920, 2931, 2932, 3011, 3012, 3013, 3020, 3031, 3032, 3040, 3091, 3092, 3099,
  3100, 3211, 3212, 3213, 3220, 3230, 3240, 3250, 3291, 3299, 3311, 3312, 3313, 3314,
  3315, 3316, 3317, 3318, 3319, 3320, 3511, 3512, 3513, 3514, 3515, 3516, 3521, 3522,
  3523, 3524, 3530, 3540, 3600, 3700, 3811, 3812, 3821, 3822, 3823, 3831, 3832, 3833,
  3900, 4100, 4211, 4212, 4213, 4221, 4222, 4291, 4299, 4311, 4312, 4313, 4321, 4322,
  4323, 4324, 4331, 4332, 4333, 4334, 4335, 4341, 4342, 4350, 4360, 4391, 4399, 4611,
  4612, 4613, 4614, 4615, 4616, 4617, 4618, 4619, 4621, 4622, 4623, 4624, 4631, 4632,
  4633, 4634, 4635, 4636, 4637, 4638, 4639, 4641, 4642, 4643, 4644, 4645, 4646, 4647,
  4648, 4649, 4650, 4661, 4662, 4663, 4664, 4671, 4672, 4673, 4681, 4682, 4683, 4684,
  4685, 4686, 4687, 4689, 4690, 4711, 4712, 4721, 4722, 4723, 4724, 4725, 4726, 4727,
  4730, 4740, 4751, 4752, 4753, 4754, 4755, 4761, 4762, 4763, 4764, 4769, 4771, 4772,
  4773, 4774, 4775, 4776, 4777, 4778, 4779, 4781, 4782, 4783, 4791, 4792, 4911, 4912,
  4920, 4931, 4932, 4933, 4934, 4939, 4941, 4942, 4950, 5010, 5020, 5030, 5040, 5110,
  5121, 5122, 5210, 5221, 5222, 5223, 5224, 5225, 5226, 5231, 5232, 5310, 5320, 5330,
  5510, 5520, 5530, 5540, 5590, 5611, 5612, 5621, 5622, 5630, 5640, 5811, 5812, 5813,
  5819, 5821, 5829, 5911, 5912, 5913, 5914, 5920, 6010, 6020, 6031, 6039, 6110, 6120,
  6190, 6210, 6220, 6290, 6310, 6391, 6392, 6411, 6419, 6421, 6422, 6431, 6432, 6491,
  6492, 6499, 6511, 6512, 6520, 6530, 6611, 6612, 6619, 6621, 6622, 6629, 6630, 6811,
  6812, 6820, 6831, 6832, 6910, 6920, 7010, 7020, 7111, 7112, 7120, 7210, 7220, 7311,
  7312, 7320, 7330, 7411, 7412, 7413, 7414, 7420, 7430, 7491, 7499, 7500, 7711, 7712,
  7721, 7722, 7731, 7732, 7733, 7734, 7735, 7739, 7740, 7751, 7752, 7810, 7820, 7911,
  7912, 7990, 8001, 8009, 8110, 8121, 8122, 8123, 8130, 8210, 8220, 8230, 8240, 8291,
  8292, 8299, 8411, 8412, 8413, 8421, 8422, 8423, 8424, 8425, 8430, 8510, 8520, 8531,
  8532, 8533, 8540, 8551, 8552, 8553, 8559, 8561, 8569, 8610, 8621, 8622, 8623, 8691,
  8692, 8693, 8694, 8695, 8696, 8697, 8699, 8710, 8720, 8730, 8791, 8799, 8810, 8891,
  8899, 9011, 9012, 9013, 9020, 9031, 9039, 9111, 9112, 9121, 9122, 9130, 9141, 9142,
  9200, 9311, 9312, 9313, 9319, 9321, 9329, 9411, 9412, 9420, 9491, 9492, 9499, 9510,
  9521, 9522, 9523, 9524, 9525, 9529, 9531, 9532, 9540, 9610, 9621, 9622, 9623, 9630,
  9640, 9691, 9699, 9700, 9810, 9820, 9900
]

/-- Annex I (Rev. 2.1): a division with its section and heading. -/
structure DivisionEntry where
  /-- Two-digit code. -/
  code : Nat
  /-- Section (Rev. 2.1). -/
  sec : Section21
  /-- Heading. -/
  name : String
  deriving Repr

/-- Annex I (Rev. 2.1): headings of the 87 divisions. -/
def divisionTable21 : List DivisionEntry := [
  ⟨1, .A, "Crop and animal production, hunting and related service activities"⟩,
  ⟨2, .A, "Forestry and logging"⟩,
  ⟨3, .A, "Fishing and aquaculture"⟩,
  ⟨5, .B, "Mining of coal and lignite"⟩,
  ⟨6, .B, "Extraction of crude petroleum and natural gas"⟩,
  ⟨7, .B, "Mining of metal ores"⟩,
  ⟨8, .B, "Other mining and quarrying"⟩,
  ⟨9, .B, "Mining support service activities"⟩,
  ⟨10, .C, "Manufacture of food products"⟩,
  ⟨11, .C, "Manufacture of beverages"⟩,
  ⟨12, .C, "Manufacture of tobacco products"⟩,
  ⟨13, .C, "Manufacture of textiles"⟩,
  ⟨14, .C, "Manufacture of wearing apparel"⟩,
  ⟨15, .C, "Manufacture of leather and related products of other materials"⟩,
  ⟨16, .C, "Manufacture of wood and of products of wood and cork, except furniture; manufacture of articles of straw and plaiting materials"⟩,
  ⟨17, .C, "Manufacture of paper and paper products"⟩,
  ⟨18, .C, "Printing and reproduction of recorded media"⟩,
  ⟨19, .C, "Manufacture of coke and refined petroleum products"⟩,
  ⟨20, .C, "Manufacture of chemicals and chemical products"⟩,
  ⟨21, .C, "Manufacture of basic pharmaceutical products and pharmaceutical preparations"⟩,
  ⟨22, .C, "Manufacture of rubber and plastic products"⟩,
  ⟨23, .C, "Manufacture of other non-metallic mineral products"⟩,
  ⟨24, .C, "Manufacture of basic metals"⟩,
  ⟨25, .C, "Manufacture of fabricated metal products, except machinery and equipment"⟩,
  ⟨26, .C, "Manufacture of computer, electronic and optical products"⟩,
  ⟨27, .C, "Manufacture of electrical equipment"⟩,
  ⟨28, .C, "Manufacture of machinery and equipment n.e.c."⟩,
  ⟨29, .C, "Manufacture of motor vehicles, trailers and semi-trailers"⟩,
  ⟨30, .C, "Manufacture of other transport equipment"⟩,
  ⟨31, .C, "Manufacture of furniture"⟩,
  ⟨32, .C, "Other manufacturing"⟩,
  ⟨33, .C, "Repair, maintenance and installation of machinery and equipment"⟩,
  ⟨35, .D, "Electricity, gas, steam and air conditioning supply"⟩,
  ⟨36, .E, "Water collection, treatment and supply"⟩,
  ⟨37, .E, "Sewerage"⟩,
  ⟨38, .E, "Waste collection, recovery and disposal activities"⟩,
  ⟨39, .E, "Remediation activities and other waste management service activities"⟩,
  ⟨41, .F, "Construction of residential and non-residential buildings"⟩,
  ⟨42, .F, "Civil engineering"⟩,
  ⟨43, .F, "Specialised construction activities"⟩,
  ⟨46, .G, "Wholesale trade"⟩,
  ⟨47, .G, "Retail trade"⟩,
  ⟨49, .H, "Land transport and transport via pipelines"⟩,
  ⟨50, .H, "Water transport"⟩,
  ⟨51, .H, "Air transport"⟩,
  ⟨52, .H, "Warehousing, storage and support activities for transportation"⟩,
  ⟨53, .H, "Postal and courier activities"⟩,
  ⟨55, .I, "Accommodation"⟩,
  ⟨56, .I, "Food and beverage service activities"⟩,
  ⟨58, .J, "Publishing activities"⟩,
  ⟨59, .J, "Motion picture, video and television programme production, sound recording and music publishing activities"⟩,
  ⟨60, .J, "Programming, broadcasting, news agency and other content distribution activities"⟩,
  ⟨61, .K, "Telecommunication"⟩,
  ⟨62, .K, "Computer programming, consultancy and related activities"⟩,
  ⟨63, .K, "Computing infrastructure, data processing, hosting and other information service activities"⟩,
  ⟨64, .L, "Financial service activities, except insurance and pension funding"⟩,
  ⟨65, .L, "Insurance, reinsurance and pension funding, except compulsory social security"⟩,
  ⟨66, .L, "Activities auxiliary to financial services and insurance activities"⟩,
  ⟨68, .M, "Real estate activities"⟩,
  ⟨69, .N, "Legal and accounting activities"⟩,
  ⟨70, .N, "Activities of head offices and management consultancy"⟩,
  ⟨71, .N, "Architectural and engineering activities; technical testing and analysis"⟩,
  ⟨72, .N, "Scientific research and development"⟩,
  ⟨73, .N, "Activities of advertising, market research and public relations"⟩,
  ⟨74, .N, "Other professional, scientific and technical activities"⟩,
  ⟨75, .N, "Veterinary activities"⟩,
  ⟨77, .O, "Rental and leasing activities"⟩,
  ⟨78, .O, "Employment activities"⟩,
  ⟨79, .O, "Travel agency, tour operator and other reservation service and related activities"⟩,
  ⟨80, .O, "Investigation and security activities"⟩,
  ⟨81, .O, "Services to buildings and landscape activities"⟩,
  ⟨82, .O, "Office administrative, office support and other business support activities"⟩,
  ⟨84, .P, "Public administration and defence; compulsory social security"⟩,
  ⟨85, .Q, "Education"⟩,
  ⟨86, .R, "Human health activities"⟩,
  ⟨87, .R, "Residential care activities"⟩,
  ⟨88, .R, "Social work activities without accommodation"⟩,
  ⟨90, .S, "Arts creation and performing arts activities"⟩,
  ⟨91, .S, "Libraries, archives, museums and other cultural activities"⟩,
  ⟨92, .S, "Gambling and betting activities"⟩,
  ⟨93, .S, "Sports activities and amusement and recreation activities"⟩,
  ⟨94, .T, "Activities of membership organisations"⟩,
  ⟨95, .T, "Repair and maintenance of computers, personal and household goods, and motor vehicles and motorcycles"⟩,
  ⟨96, .T, "Personal service activities"⟩,
  ⟨97, .U, "Activities of households as employers of domestic personnel"⟩,
  ⟨98, .U, "Undifferentiated goods- and service-producing activities of private households for own use"⟩,
  ⟨99, .V, "Activities of extraterritorial organisations and bodies"⟩
]

/-- Original Annex I (Rev. 2): the 88 divisions, obtained from the section ranges. -/
def divisions2 : List Nat := (List.range 100).filter (fun d => (sectionOf2 d).isSome)

/-- Annex I (Rev. 2.1): number of divisions. -/
theorem divisions21_length : divisions21.length = 87 := rfl

set_option maxRecDepth 8000 in
/-- Annex I (Rev. 2.1): number of groups. -/
theorem groups21_length : groups21.length = 287 := rfl

set_option maxRecDepth 8000 in
/-- Annex I (Rev. 2.1): number of classes. -/
theorem classes21_length : classes21.length = 651 := rfl

/-- Original Annex I (Rev. 2): number of divisions. -/
theorem divisions2_length : divisions2.length = 88 := by decide

/-- Annex I (Rev. 2.1): the division list is exactly the set of codes to which `sectionOf21`
    assigns a section, so every division has exactly one section. -/
theorem divisions21_eq_sectioned :
    divisions21 = (List.range 100).filter (fun d => (sectionOf21 d).isSome) := by decide

/-- Annex I: the Rev. 2.1 divisions are the Rev. 2 divisions without division 45. -/
theorem divisions21_eq_rev2_minus_45 : divisions21 = divisions2.filter (· != 45) := by decide

/-- Annex I: division 45 ("Wholesale and retail trade and repair of motor vehicles and
    motorcycles" in Rev. 2) no longer exists in Rev. 2.1. -/
theorem division45_gone : sectionOf2 45 = some .G ∧ sectionOf21 45 = none := by decide

/-- Annex I (Rev. 2.1): the divisions of a section. -/
def Section21.divisions (s : Section21) : List Nat :=
  divisions21.filter (fun d => sectionOf21 d == some s)

/-- Annex I (Rev. 2.1): every section has at least one division. -/
theorem Section21.divisions_nonempty :
    Section21.all.all (fun s => !s.divisions.isEmpty) = true := by decide

/-- Annex I (Rev. 2.1): the divisions of a section form a contiguous block of the division
    list: the section never decreases along the ordered division list. -/
def sectionsMonotone : List Nat → Bool
  | a :: b :: rest =>
      (match sectionOf21 a, sectionOf21 b with
       | some x, some y => Section21.all.idxOf x ≤ Section21.all.idxOf y
       | _, _ => false) && sectionsMonotone (b :: rest)
  | _ => true

/-- Annex I (Rev. 2.1): sections are contiguous blocks of divisions. -/
theorem sections_contiguous : sectionsMonotone divisions21 = true := by decide

/-- Annex I: the same division can carry a different letter in Rev. 2 and Rev. 2.1 (division 64,
    financial services, is in section K in Rev. 2 and L in Rev. 2.1; section K of Rev. 2.1 holds
    division 62, computer programming, which was in section J). A section letter is therefore not
    stable across revisions. -/
theorem section_letter_not_stable :
    sectionOf2 64 = some .K ∧ sectionOf21 64 = some .L ∧ sectionOf2 62 = some .J ∧
      sectionOf21 62 = some .K := by decide

/-- Annex I: sections A to I keep their letters and divisions, apart from division 45. -/
theorem sections_A_to_I_stable (d : Nat) (h : d ≤ 57) (h45 : d ≠ 45) :
    (sectionOf2 d).map Section2.letter = (sectionOf21 d).map Section21.letter := by
  have : d < 58 := by omega
  revert h h45
  revert d
  decide

/-! ## Codes and hierarchy (Art. 2(1)) -/

/-- Art. 2(1)(b) to (d): a numerical code: division `dd`, group `dd.g` or class `dd.gc`. -/
inductive Code where
  | division (d : Nat)
  | group (d g : Nat)
  | cls (d g c : Nat)
  deriving DecidableEq, Repr

/-- Art. 2(1): the level of a code. -/
def Code.level : Code → Level
  | .division _ => .divisionLevel
  | .group _ _ => .groupLevel
  | .cls _ _ _ => .classLevel

/-- Art. 2(1): the heading one level up (divisions sit directly under their section, given by
    `Code.section21`). -/
def Code.parent : Code → Option Code
  | .division _ => none
  | .group d _ => some (.division d)
  | .cls d g _ => some (.group d g)

/-- Art. 2(1): the division (first two digits) of a code. -/
def Code.divisionOf : Code → Nat
  | .division d => d
  | .group d _ => d
  | .cls d _ _ => d

/-- Art. 2(1)(b) to (d): two digits for the division, one each for the group and class digit. -/
def Code.digitsOk : Code → Bool
  | .division d => d < 100
  | .group d g => d < 100 && g < 10
  | .cls d g c => d < 100 && g < 10 && c < 10

/-- Annex I (Rev. 2.1): the section of a code. -/
def Code.section21 (c : Code) : Option Section21 := sectionOf21 c.divisionOf

/-- Annex I (Rev. 2.1): a group given as `dd * 10 + g`. -/
def Code.ofGroupNum (n : Nat) : Code := .group (n / 10) (n % 10)

/-- Annex I (Rev. 2.1): a class given as `dd * 100 + g * 10 + c`. -/
def Code.ofClassNum (n : Nat) : Code := .cls (n / 100) (n / 10 % 10) (n % 10)

/-- Annex I (Rev. 2.1): whether a code is a heading of the Annex in force. -/
def Code.inAnnex21 : Code → Bool
  | .division d => divisions21.contains d
  | .group d g => g < 10 && groups21.contains (d * 10 + g)
  | .cls d g c => g < 10 && c < 10 && classes21.contains (d * 100 + g * 10 + c)

/-- Art. 2(1): the parent of a code is one level up. -/
theorem Code.parent_depth (c p : Code) (h : c.parent = some p) :
    p.level.depth + 1 = c.level.depth := by
  cases c <;> simp [Code.parent] at h <;> subst h <;> rfl

/-- Art. 2(1): a code and its parent share the division, hence the section. -/
theorem Code.parent_section (c p : Code) (h : c.parent = some p) :
    p.section21 = c.section21 := by
  cases c <;> simp [Code.parent] at h <;> subst h <;> rfl

/-- Art. 2(1): the group of a class given by number is the group given by the first three
    digits. -/
theorem Code.ofClassNum_parent (n : Nat) :
    (Code.ofClassNum n).parent = some (Code.ofGroupNum (n / 10)) := by
  simp [Code.ofClassNum, Code.parent, Code.ofGroupNum, Nat.div_div_eq_div_mul]

/-- Art. 2(1): `a` is `b` or one of its ancestors. -/
def Code.above (a b : Code) : Bool :=
  a == b || match b.parent with
    | none => false
    | some p => a == p || p.parent == some a

/-- Art. 2(1): the parent is above the code. -/
theorem Code.above_parent (c p : Code) (h : c.parent = some p) : Code.above p c = true := by
  simp [Code.above, h]

/-- Art. 2(1): two-digit rendering of a division. -/
def twoDigits (d : Nat) : String := if d < 10 then "0" ++ toString d else toString d

/-- Art. 2(1) and Annex I: printed form `01`, `01.1`, `01.11`. -/
def Code.format : Code → String
  | .division d => twoDigits d
  | .group d g => twoDigits d ++ "." ++ toString g
  | .cls d g c => twoDigits d ++ "." ++ toString g ++ toString c

/-- Helper for Art. 2(1): value of a decimal digit. -/
def digitVal (ch : Char) : Option Nat :=
  if ch.isDigit then some (ch.toNat - '0'.toNat) else none

/-- Art. 2(1) and Annex I: reads `01`, `01.1` or `01.11`. -/
def Code.parse (s : String) : Option Code :=
  match s.toList with
  | [a, b] => do
      let x ← digitVal a; let y ← digitVal b
      pure (.division (10 * x + y))
  | [a, b, '.', c] => do
      let x ← digitVal a; let y ← digitVal b; let z ← digitVal c
      pure (.group (10 * x + y) z)
  | [a, b, '.', c, e] => do
      let x ← digitVal a; let y ← digitVal b; let z ← digitVal c; let w ← digitVal e
      pure (.cls (10 * x + y) z w)
  | _ => none

/-- Art. 2(1): a three-level list of codes is a hierarchy: codes fit their digits, every group
    lies in a listed division and every class in a listed group, every division and group has at
    least one child. -/
def hierarchyOk (divs groups classes : List Nat) : Bool :=
  divs.all (fun d => d < 100 && groups.any (· / 10 == d)) &&
  groups.all (fun n => n < 1000 && divs.contains (n / 10) && classes.any (· / 10 == n)) &&
  classes.all (fun n => n < 10000 && groups.contains (n / 10))

/-- Helper for Art. 2(1): a strictly increasing list (codes listed once, in order). -/
def strictlyIncreasing : List Nat → Bool
  | a :: b :: rest => a < b && strictlyIncreasing (b :: rest)
  | _ => true

/-- Annex I (observed pattern, not a rule of Art. 2): a heading has a single sub-heading exactly
    when that sub-heading's last digit is 0 (e.g. division 99, group 99.0, class 99.00). -/
def zeroDigitPattern (parents children : List Nat) : Bool :=
  parents.all (fun p =>
    let ch := children.filter (· / 10 == p)
    (ch.length == 1) == ch.any (· % 10 == 0))

/-- Annex I (Rev. 2.1): headings of a few classes used in this module and in the case law. -/
def classNames21 : List (Nat × String) :=
  [(111, "Growing of cereals, other than rice, leguminous crops and oil seeds"),
   (811, "Quarrying of ornamental stone, limestone, gypsum, slate and other stone"),
   (2370, "Cutting, shaping and finishing of stone"),
   (2410, "Manufacture of basic iron and steel and of ferro-alloys"),
   (6210, "Computer programming activities"),
   (7711, "Rental and leasing of cars and light motor vehicles"),
   (9900, "Activities of extraterritorial organisations and bodies")]

/-! ## Use for statistical purposes only (Arts. 1(2), 3) -/

/-- Art. 1(2): purposes for which a classification of activities may be used. -/
inductive Purpose where
  | statistical
  | publicProcurement
  | taxation
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2): the Regulation governs only statistical use. -/
def regulationGoverns (p : Purpose) : Bool := p == .statistical

/-- Art. 1(2): non-statistical uses are outside the Regulation. -/
theorem governs_only_statistics (p : Purpose) : regulationGoverns p = true ↔ p = .statistical := by
  cases p <;> decide

/-- C-486/21, operative part point 4 (and paragraph 96, relying on Art. 1(2)): the nomenclature
    a contracting authority refers to when requiring enrolment on a trade or professional
    register. -/
inductive RegisterNomenclature where
  | cpv
  | nace
  deriving DecidableEq, Repr

/-- C-486/21, operative part point 4: only the CPV may be referred to, not NACE Rev. 2. -/
def concessionReferenceAllowed : RegisterNomenclature → Bool
  | .cpv => true
  | .nace => false

/-- Art. 3: the revision the Commission uses for statistics classified by economic activity,
    for a reference period starting on `d` (general rule; the domain dates are in
    `revisionFor`). -/
def commissionRevision (d : Date) : Revision :=
  if (⟨2025, 1, 1⟩ : Date) ≤ d then .rev2_1
  else if (⟨2008, 1, 1⟩ : Date) ≤ d then .rev2 else .rev1_1

/-! ## National classifications (Art. 4) -/

/-- Art. 4(2): a level of a national classification: each national heading (id) with the NACE
    heading of the corresponding level it falls in (group `dd * 10 + g`, class
    `dd * 100 + g * 10 + c`). -/
abbrev NationalLevel := List (Nat × Nat)

/-- Art. 4(2): the national level consists of headings constituting an exact breakdown of the
    NACE level: every national heading lies in one NACE heading of that level, and every NACE
    heading is covered. -/
def exactBreakdown (nat : NationalLevel) (nace : List Nat) : Bool :=
  nat.all (fun p => nace.contains p.2) && nace.all (fun h => nat.any (·.2 == h))

/-- Art. 4(2): the national level has the same headings as NACE (one national heading per NACE
    heading). -/
def sameHeadings (nat : NationalLevel) (nace : List Nat) : Bool :=
  exactBreakdown nat nace && nat.length == nace.length

/-- Art. 4(2): same headings is a special case of exact breakdown. -/
theorem sameHeadings_exact (nat : NationalLevel) (nace : List Nat)
    (h : sameHeadings nat nace = true) : exactBreakdown nat nace = true := by
  simp only [sameHeadings, Bool.and_eq_true] at h
  exact h.1

/-- Art. 4(1) to (3): a national classification derived from NACE. -/
structure NationalClassification where
  /-- Art. 4(2): highest level; unconstrained (assumption: the section level). -/
  sections : List String := []
  /-- Art. 4(2): division level. -/
  divisions : NationalLevel
  /-- Art. 4(2): group level. -/
  groups : NationalLevel
  /-- Art. 4(2): class level. -/
  classes : NationalLevel
  /-- Art. 4(2): number of additional national levels (allowed). -/
  extraLevels : Nat := 0
  /-- Art. 4(3), last sentence: a correspondence table with NACE is included. -/
  correspondenceTable : Bool

/-- Art. 4(2), (3): the structural conditions of a derived national classification against the
    Annex in force. -/
def NationalClassification.derived (n : NationalClassification) : Bool :=
  exactBreakdown n.divisions divisions21 && exactBreakdown n.groups groups21 &&
    exactBreakdown n.classes classes21 && n.correspondenceTable

/-- Art. 4(3): the stage of a national draft. -/
structure NationalDraft where
  /-- Art. 4(3): forwarded to the Commission. -/
  forwarded : Bool
  /-- Art. 4(3): approved by the Commission. -/
  approved : Bool

/-- Art. 4(3): a national classification may be published only after approval of the draft. -/
def NationalDraft.mayPublish (d : NationalDraft) : Bool := d.forwarded && d.approved

/-- Art. 4(3): day number by which the Commission checks conformity: two months from receipt of
    the draft (Regulation 1182/71). -/
def conformityCheckEnd (hol : List Date) (received : Date) : Nat :=
  Reg1182_71.periodEnd hol received (.months 2)

/-- Art. 4(4): day number by which the Commission decides on an aggregation request: three
    months from receipt of the complete request (Regulation 1182/71). -/
def aggregationDecisionEnd (hol : List Date) (received : Date) : Nat :=
  Reg1182_71.periodEnd hol received (.months 3)

/-- Art. 4(3): the conformity check never ends before two calendar months have run. -/
theorem conformityCheck_after (hol : List Date) (received : Date) :
    (Reg1182_71.Period.months 2).lastDay received ≤ conformityCheckEnd hol received :=
  Reg1182_71.lastDay_le_periodEnd hol received _

/-- Art. 4(3): a later draft never has an earlier conformity deadline. -/
theorem conformityCheck_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hol : List Date) : conformityCheckEnd hol a ≤ conformityCheckEnd hol b :=
  Reg1182_71.periodEnd_mono ha hb h hol _

/-- Art. 4(4): a later request never has an earlier decision deadline. -/
theorem aggregationDecision_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hol : List Date) : aggregationDecisionEnd hol a ≤ aggregationDecisionEnd hol b :=
  Reg1182_71.periodEnd_mono ha hb h hol _

/-- Art. 4(4): a national heading made of one NACE heading or of an authorised aggregation of
    several NACE headings. -/
def headingAllowed (authorised : List (List Nat)) (heading : List Nat) : Bool :=
  heading.length == 1 || authorised.contains heading

/-- Art. 4(4), third subparagraph: an authorised aggregate may only be subdivided into the very
    NACE headings it aggregates (assumption). -/
def aggregateSubdivisionOk (aggregate : List Nat) (subdivision : List (List Nat)) : Bool :=
  subdivision.all (·.length == 1) && subdivision.length == aggregate.length &&
    aggregate.all (fun h => subdivision.contains [h])

/-- Art. 4(4), (5): an aggregation authorisation remains valid while the periodic review finds
    it justified. -/
def authorisationStands (granted stillJustified : Bool) : Bool := granted && stillJustified

/-! ## Commission activities, implementing and delegated acts (Arts. 5, 6, 6a, 7) -/

/-- Art. 5(a) to (d): the Commission's tasks for NACE. -/
inductive CommissionTask where
  /-- Art. 5(a): explanatory notes. -/
  | explanatoryNotes
  /-- Art. 5(b): guidelines for classifying statistical units. -/
  | classificationGuidelines
  /-- Art. 5(c): correspondence tables Rev. 1.1 to Rev. 2 and back. -/
  | correspondenceTables
  /-- Art. 5(d): consistency with other classifications. -/
  | consistency
  deriving DecidableEq, Repr

/-- Art. 5: all four tasks. -/
def CommissionTask.all : List CommissionTask :=
  [.explanatoryNotes, .classificationGuidelines, .correspondenceTables, .consistency]

/-- Art. 5(c): correspondence tables are published in both directions between these revisions. -/
def correspondenceDirections : List (Revision × Revision) := [(.rev1_1, .rev2), (.rev2, .rev1_1)]

/-- Art. 6(1), (2): the measures and how they are adopted. -/
inductive Measure where
  /-- Art. 6(1)(a): decisions on implementation problems, including assignment to classes. -/
  | implementationDecision
  /-- Art. 6(1)(b): technical measures for the transition from Rev. 1.1 (breaks in series,
      double reporting, back-casting). -/
  | transitionMeasure
  /-- Art. 6(2): amendment of Annex I. -/
  | annexAmendment
  deriving DecidableEq, Repr

/-- Art. 6(1), (2) and Art. 7(2): adoption procedure. -/
inductive Procedure where
  /-- Art. 7(2): regulatory procedure of Arts. 5 and 7 of Decision 1999/468. -/
  | regulatory
  /-- Art. 6a: delegated act. -/
  | delegated
  deriving DecidableEq, Repr

/-- Art. 6(1), (2): procedure for each measure. -/
def Measure.procedure : Measure → Procedure
  | .implementationDecision | .transitionMeasure => .regulatory
  | .annexAmendment => .delegated

/-- Art. 6(3): an update is justified only if its benefits exceed its costs (in cents) and the
    additional burden remains reasonable. -/
def updateJustified (benefits costs : Nat) (burdenReasonable : Bool) : Bool :=
  costs < benefits && burdenReasonable

/-- Art. 6(3): higher benefits never make a justified update unjustified. -/
theorem updateJustified_mono {b b' c : Nat} {r : Bool} (h : b ≤ b')
    (hj : updateJustified b c r = true) : updateJustified b' c r = true := by
  simp only [updateJustified, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨by omega, hj.2⟩

/-- Art. 6a(2): start of the delegation, 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 6a(2): end of the `k`-th five-year period (k = 0 for the first, ending 26 July 2024;
    assumption: the anniversary date). -/
def delegationPeriodEnd (k : Nat) : Date := ⟨2024 + 5 * k, 7, 26⟩

/-- Art. 6a(2): report on the delegation not later than nine months before the end of a period. -/
def delegationReportDue (k : Nat) : Date := ⟨2023 + 5 * k, 10, 26⟩

/-- Art. 6a(2): opposition to the tacit extension not later than three months before the end of
    a period. -/
def extensionOppositionDeadline (k : Nat) : Date := ⟨2024 + 5 * k, 4, 26⟩

/-- Art. 6a(2): report, then opposition deadline, then end of period, in every period. -/
theorem delegation_dates_ordered (k : Nat) :
    (delegationReportDue k).key < (extensionOppositionDeadline k).key ∧
      (extensionOppositionDeadline k).key < (delegationPeriodEnd k).key := by
  simp only [delegationReportDue, extensionOppositionDeadline, delegationPeriodEnd, Date.key]
  omega

/-- Art. 6a(2): the nine-month and three-month offsets, first and second periods. -/
theorem delegation_offsets :
    (delegationReportDue 0).addMonths 9 = delegationPeriodEnd 0 ∧
      (extensionOppositionDeadline 0).addMonths 3 = delegationPeriodEnd 0 ∧
      (delegationReportDue 1).addMonths 9 = delegationPeriodEnd 1 ∧
      delegationStart.addMonths 60 = delegationPeriodEnd 0 := by decide

/-- Art. 6a(2): the period (index) during which a delegated act adopted on `d` was adopted, if
    the delegation was then running (tacit extensions assumed). -/
def delegationPeriodOf (d : Date) : Option Nat :=
  if d < delegationStart then none
  else some ((d.year - 2019 - (if d.month < 7 ∨ (d.month = 7 ∧ d.day < 26) then 1 else 0)) / 5)

/-- Art. 6a(3): a revocation takes effect the day following publication, or at the later date it
    specifies. -/
def revocationEffective (published : Date) (specified : Option Date) : Date :=
  match specified with
  | some d => if published < d then d else published.addDays 1
  | none => published.addDays 1

/-- Art. 6a(3): a revocation never takes effect on or before its publication. -/
theorem revocation_after_publication (p : Date) (s : Option Date) :
    p < revocationEffective p s := by
  have h1 : p < p.addDays 1 := by
    show p.toDays < (Date.ofDays (p.toDays + 1)).toDays
    rw [(Date.ofDays_spec _).2]; omega
  cases s with
  | none => exact h1
  | some d =>
    simp only [revocationEffective]
    split
    · assumption
    · exact h1

/-- Art. 6a(4), (5): consultation of Member State experts and simultaneous notification. -/
def delegatedActProcedureOk (expertsConsulted notifiedSimultaneously : Bool) : Bool :=
  expertsConsulted && notifiedSimultaneously

/-- Art. 6a(6): end of the objection period: three months from notification, six if extended. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 6 else 3)

/-- Art. 6a(6): a delegated act may enter into force only if neither institution objected and
    either the period has expired or both declared they will not object. -/
def mayEnterIntoForce (notified asOf : Date) (extended objected bothWaived : Bool) : Bool :=
  !objected && (bothWaived || decide (objectionPeriodEnd notified extended < asOf))

/-- Art. 6a(6): an objection always prevents entry into force. -/
theorem objection_blocks (n a : Date) (e w : Bool) : mayEnterIntoForce n a e true w = false := by
  simp [mayEnterIntoForce]

/-- Art. 6a(6): the objection period does not end before the notification. -/
theorem objectionPeriod_after {n : Date} (hn : n.Valid) (e : Bool) :
    n.key ≤ (objectionPeriodEnd n e).key :=
  Date.key_le_addMonths hn _

/-- Art. 7(1) and Art. 28(3) of Regulation 223/2009: the Statistical Programme Committee is now
    the ESS Committee (reused from `EuropeanStatistics`). -/
theorem art7_committee :
    EuropeanStatistics.OldCommittee.statisticalProgramme.construedAsESSCommittee = true := rfl

/-- Art. 7(2): the period of Art. 5(6) of Decision 1999/468, in months. -/
def councilPeriodMonths : Nat := 3

/-! ## Entry into force and implementation (Arts. 8, 21; Delegated Regulation 2023/137) -/

/-- Art. 21: publication in OJ L 393 of 30 December 2006. -/
def published : Date := ⟨2006, 12, 30⟩

/-- Art. 21, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 21, first paragraph: 19 January 2007. -/
theorem inForce_eq : inForce = ⟨2007, 1, 19⟩ := by decide

/-- Art. 21, second paragraph, and Art. 8(2): applies from 1 January 2008. -/
def appliesFrom : Date := ⟨2008, 1, 1⟩

/-- Art. 8(3): date for short-term statistics and the labour cost index. -/
def stsLciFrom : Date := ⟨2009, 1, 1⟩

/-- Art. 3 of Delegated Regulation 2023/137: publication on 20 January 2023 (OJ L 19). -/
def reg2023_137Published : Date := ⟨2023, 1, 20⟩

/-- Art. 3 of Delegated Regulation 2023/137: entry into force on the twentieth day following
    publication. -/
def reg2023_137InForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce reg2023_137Published none

/-- Art. 3 of Delegated Regulation 2023/137: 9 February 2023. -/
theorem reg2023_137InForce_eq : reg2023_137InForce = ⟨2023, 2, 9⟩ := by decide

/-- Art. 6a(2): Delegated Regulation 2023/137, adopted on 10 October 2022, was adopted in the
    first period of the delegation. -/
theorem reg2023_137_in_first_period : delegationPeriodOf ⟨2022, 10, 10⟩ = some 0 := by decide

/-- Art. 2(1) of Delegated Regulation 2023/137: general start of Rev. 2.1. -/
def rev21General : Date := ⟨2025, 1, 1⟩

/-- Art. 8 and Art. 2 of Delegated Regulation 2023/137: statistical domains with their own
    dates. -/
inductive Domain where
  /-- Art. 8(2) and 2023/137 Art. 2(1): any other domain (e.g. business registers). -/
  | general
  /-- Art. 8(3) (Regulation 1165/98) and 2023/137 Art. 2(2)(m), first indent (Art. 6(1)(a) of
      Regulation 2019/2152): short-term business statistics. -/
  | shortTerm
  /-- Art. 8(4)(c): balance of payments, trade in services, FDI (Regulation 184/2005). -/
  | balanceOfPayments
  /-- 2023/137 Art. 2(2)(a), first indent: structure of earnings (Regulation 530/1999). -/
  | earningsStructure
  /-- 2023/137 Art. 2(2)(a), second indent: level and composition of labour costs. -/
  | labourCostLevel
  /-- 2023/137 Art. 2(2)(b): waste statistics (Regulation 2150/2002). -/
  | waste
  /-- Art. 8(3) and 2023/137 Art. 2(2)(c): labour cost index (Regulation 450/2003). -/
  | labourCostIndex
  /-- Art. 8(4)(b) and 2023/137 Art. 2(2)(d): economic accounts for agriculture (138/2004). -/
  | agriculturalAccounts
  /-- 2023/137 Art. 2(2)(e): vocational training in enterprises (Regulation 1552/2005). -/
  | vocationalTraining
  /-- 2023/137 Art. 2(2)(f): job vacancies (Regulation 453/2008). -/
  | jobVacancies
  /-- 2023/137 Art. 2(2)(g): energy statistics (Regulation 1099/2008). -/
  | energy
  /-- 2023/137 Art. 2(2)(h), first indent: healthcare expenditure (1338/2008, Annex II). -/
  | healthcareExpenditure
  /-- 2023/137 Art. 2(2)(h), second indent: accidents at work (1338/2008, Annex IV). -/
  | accidentsAtWork
  /-- 2023/137 Art. 2(2)(i): air emissions accounts (691/2011, Annex I). -/
  | airEmissions
  /-- 2023/137 Art. 2(2)(i): environmentally related taxes (Annex II). -/
  | environmentalTaxes
  /-- 2023/137 Art. 2(2)(i): environmental protection expenditure (Annex IV). -/
  | environmentalProtection
  /-- 2023/137 Art. 2(2)(i): environmental goods and services sector (Annex V). -/
  | environmentalGoods
  /-- 2023/137 Art. 2(2)(i): physical energy flow accounts (Annex VI). -/
  | energyFlows
  /-- 2023/137 Art. 2(2)(j): road freight (Regulation 70/2012). -/
  | roadFreight
  /-- Art. 8(4)(a) and 2023/137 Art. 2(2)(k): national accounts, now the ESA 2010 Annex B
      transmission programme (Regulation 549/2013). -/
  | esaAnnexB
  /-- 2023/137 Art. 2(2)(l), first indent: labour force (Regulation 2019/1700). -/
  | labourForce
  /-- 2023/137 Art. 2(2)(l), first indent: income and living conditions. -/
  | incomeLiving
  /-- 2023/137 Art. 2(2)(l), second indent: education and training. -/
  | educationTraining
  /-- 2023/137 Art. 2(2)(l), third indent: consumption. -/
  | consumption
  /-- 2023/137 Art. 2(2)(l), third indent: time use. -/
  | timeUse
  /-- 2023/137 Art. 2(2)(l), fourth indent: health. -/
  | health
  /-- 2023/137 Art. 2(2)(m), second indent: Art. 6(2)(c), (d) of Regulation 2019/2152 (ICT
      usage and e-commerce, innovation). -/
  | ictInnovation
  deriving DecidableEq, Repr

/-- Art. 2 of Delegated Regulation 2023/137: kinds of trigger for Rev. 2.1. -/
inductive Trigger where
  /-- Data transmissions relating to each reference period from a date. -/
  | referencePeriodFrom (d : Date)
  /-- Point (l), second indent: each data collection period from a date. -/
  | collectionPeriodFrom (d : Date)
  /-- Point (k): data transmissions from a date. -/
  | transmissionFrom (d : Date)
  /-- Point (m), first indent: transmissions of data rebased on a year. -/
  | rebasedOn (year : Nat)
  deriving DecidableEq, Repr

/-- Art. 2 of Delegated Regulation 2023/137: the trigger of each domain. -/
def Domain.trigger : Domain → Trigger
  | .earningsStructure => .referencePeriodFrom ⟨2026, 1, 1⟩
  | .labourCostLevel => .referencePeriodFrom ⟨2028, 1, 1⟩
  | .waste => .referencePeriodFrom ⟨2026, 1, 1⟩
  | .labourCostIndex => .referencePeriodFrom ⟨2027, 1, 1⟩
  | .agriculturalAccounts => .referencePeriodFrom ⟨2028, 1, 1⟩
  | .vocationalTraining => .referencePeriodFrom ⟨2030, 1, 1⟩
  | .jobVacancies => .referencePeriodFrom ⟨2026, 1, 1⟩
  | .energy => .referencePeriodFrom ⟨2027, 1, 1⟩
  | .healthcareExpenditure => .referencePeriodFrom ⟨2027, 1, 1⟩
  | .accidentsAtWork => .referencePeriodFrom ⟨2027, 1, 1⟩
  | .airEmissions | .environmentalTaxes | .environmentalProtection | .environmentalGoods
  | .energyFlows => .referencePeriodFrom ⟨2028, 1, 1⟩
  | .roadFreight => .referencePeriodFrom ⟨2026, 1, 1⟩
  | .esaAnnexB => .transmissionFrom ⟨2029, 9, 1⟩
  | .labourForce | .incomeLiving => .referencePeriodFrom ⟨2026, 1, 1⟩
  | .educationTraining => .collectionPeriodFrom ⟨2028, 1, 1⟩
  | .consumption | .timeUse => .referencePeriodFrom ⟨2030, 1, 1⟩
  | .health => .referencePeriodFrom ⟨2031, 1, 1⟩
  | .shortTerm => .rebasedOn 2025
  | .ictInnovation => .referencePeriodFrom ⟨2026, 1, 1⟩
  | .general | .balanceOfPayments => .referencePeriodFrom rev21General

/-- Art. 2 of Delegated Regulation 2023/137: earliest date of a trigger (1 January of the base
    year for rebasing). -/
def Trigger.earliest : Trigger → Date
  | .referencePeriodFrom d | .collectionPeriodFrom d | .transmissionFrom d => d
  | .rebasedOn y => ⟨y, 1, 1⟩

/-- Art. 2 of Delegated Regulation 2023/137 and Art. 8(2): a data transmission to the Commission
    (Eurostat). -/
structure Transmission where
  /-- First day of the reference period (or data collection period). -/
  periodStart : Date
  /-- Date of transmission. -/
  transmittedOn : Date
  /-- Base year, for rebased index data. -/
  baseYear : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 2 of Delegated Regulation 2023/137: whether the trigger is met by a transmission. -/
def Trigger.met : Trigger → Transmission → Bool
  | .referencePeriodFrom d, t => decide (d ≤ t.periodStart)
  | .collectionPeriodFrom d, t => decide (d ≤ t.periodStart)
  | .transmissionFrom d, t => decide (d ≤ t.transmittedOn)
  | .rebasedOn y, t => match t.baseYear with
    | some b => decide (y ≤ b)
    | none => false

/-- Art. 8(2) to (4): first date of Rev. 2 for a domain; `none` where Art. 8(4) leaves it to the
    sectoral act. -/
def Domain.rev2From : Domain → Option Date
  | .shortTerm | .labourCostIndex => some stsLciFrom
  | .esaAnnexB | .agriculturalAccounts | .balanceOfPayments => none
  | _ => some appliesFrom

/-- Art. 8 and Art. 2 of Delegated Regulation 2023/137: the revision to use for a transmission;
    `none` if the sectoral act decides (Art. 8(4)). -/
def revisionFor (dom : Domain) (t : Transmission) : Option Revision :=
  if dom.trigger.met t then some .rev2_1
  else match dom.rev2From with
    | none => none
    | some d => if d ≤ t.periodStart then some .rev2 else some .rev1_1

/-- Art. 2(2) of Delegated Regulation 2023/137: the derogations only postpone Rev. 2.1. -/
theorem derogations_postpone (dom : Domain) : rev21General ≤ dom.trigger.earliest := by
  cases dom <;> decide

/-- Art. 2(2)(l) of Delegated Regulation 2023/137: the last domain switches on 1 January 2031. -/
theorem rev21_latest (dom : Domain) : dom.trigger.earliest ≤ ⟨2031, 1, 1⟩ := by
  cases dom <;> decide

/-- Art. 8(2), (3): no domain switched to Rev. 2 before the general date of 1 January 2008. -/
theorem art8_3_later (dom : Domain) (d : Date) (h : dom.rev2From = some d) : appliesFrom ≤ d := by
  cases dom <;> simp [Domain.rev2From] at h <;> subst h <;> decide

/-- Art. 2 of Delegated Regulation 2023/137: once Rev. 2.1 applies, it applies to every later
    transmission of the same base year. -/
theorem trigger_met_mono (tr : Trigger) (t t' : Transmission) (h : tr.met t = true)
    (h1 : t.periodStart ≤ t'.periodStart) (h2 : t.transmittedOn ≤ t'.transmittedOn)
    (h3 : t'.baseYear = t.baseYear) : tr.met t' = true := by
  cases tr with
  | referencePeriodFrom d =>
    simp only [Trigger.met, decide_eq_true_eq] at *
    exact Nat.le_trans h h1
  | collectionPeriodFrom d =>
    simp only [Trigger.met, decide_eq_true_eq] at *
    exact Nat.le_trans h h1
  | transmissionFrom d =>
    simp only [Trigger.met, decide_eq_true_eq] at *
    exact Nat.le_trans h h2
  | rebasedOn y =>
    simp only [Trigger.met] at *
    rw [h3]; exact h

/-- Art. 2 of Delegated Regulation 2023/137: for a domain triggered by reference periods, a
    reference period starting before 1 January 2025 never uses Rev. 2.1. -/
theorem no_rev21_before_2025 (dom : Domain) (d : Date) (hd : dom.trigger = .referencePeriodFrom d)
    (t : Transmission) (ht : t.periodStart < rev21General) : dom.trigger.met t = false := by
  have h := derogations_postpone dom
  rw [hd] at h ⊢
  simp only [Trigger.earliest] at h
  simp only [Trigger.met, decide_eq_false_iff_not]
  intro h'
  exact absurd (Nat.lt_of_lt_of_le ht (Nat.le_trans h h')) (Nat.lt_irrefl _)

/-- Art. 2(2)(k) of Delegated Regulation 2023/137 (counterexample to the previous theorem for
    transmission triggers): an ESA 2010 Annex B transmission in October 2029 uses Rev. 2.1 even
    for a 2020 reference period. -/
theorem esaAnnexB_backdata :
    revisionFor .esaAnnexB ⟨⟨2020, 1, 1⟩, ⟨2029, 10, 1⟩, none⟩ = some .rev2_1 := by decide

/-- Art. 8(3) and 2023/137 Art. 2(2)(c): the labour cost index used Rev. 1.1 in 2008, Rev. 2 from
    2009 and uses Rev. 2.1 from 2027. -/
theorem lci_timeline :
    revisionFor .labourCostIndex ⟨⟨2008, 10, 1⟩, ⟨2009, 1, 15⟩, none⟩ = some .rev1_1 ∧
      revisionFor .labourCostIndex ⟨⟨2026, 10, 1⟩, ⟨2027, 1, 15⟩, none⟩ = some .rev2 ∧
      revisionFor .labourCostIndex ⟨⟨2027, 1, 1⟩, ⟨2027, 4, 15⟩, none⟩ = some .rev2_1 := by
  decide

/-- Art. 8(4)(b) and 2023/137 Art. 2(2)(d): for agricultural accounts the sectoral act decided
    until 2027; from reference year 2028 Rev. 2.1 applies. -/
theorem agriculture_timeline :
    revisionFor .agriculturalAccounts ⟨⟨2027, 1, 1⟩, ⟨2028, 9, 30⟩, none⟩ = none ∧
      revisionFor .agriculturalAccounts ⟨⟨2028, 1, 1⟩, ⟨2029, 9, 30⟩, none⟩ = some .rev2_1 := by
  decide

/-- Art. 8(1): a statistical unit of a business register, classified to a class of Annex I. -/
structure RegisterUnit where
  /-- Class assigned (four-digit). -/
  code : Code

/-- Art. 8(1): the unit carries a class of the Annex in force. -/
def RegisterUnit.classified (u : RegisterUnit) : Bool :=
  u.code.level == .classLevel && u.code.inAnnex21

/-- Explanatory notes, as summarised in C-133/23, paragraph 48 (not binding, paragraph 36): the
    principal activity of a unit is the one contributing most to its value added (activities given
    as class number and value added in cents; the first one wins a tie). The top-down method is
    not modelled. -/
def principalActivity (acts : List (Nat × Nat)) : Option Nat :=
  (acts.foldl (fun best a => match best with
    | none => some a
    | some b => if b.2 < a.2 then some a else some b) none).map (·.1)

/-! ## Case law on classification (C-133/23) -/

/-- C-133/23, paragraphs 42 and 43: crushing or grinding of extracted stone. -/
structure StoneProcessing where
  /-- A physical or chemical alteration beyond fractionation (paragraph 42). -/
  substantialTransformation : Bool
  /-- Performed in the quarry (not decisive, paragraph 43). -/
  inQuarry : Bool

/-- C-133/23, paragraph 42: section B (linked to extraction) without substantial
    transformation, section C (manufacturing) with it (Rev. 2 letters, unchanged in Rev. 2.1). -/
def StoneProcessing.sectionOf (p : StoneProcessing) : Section2 :=
  if p.substantialTransformation then .C else .B

/-- C-133/23, paragraph 43: the place of the operation is irrelevant. -/
theorem StoneProcessing.place_irrelevant (s q : Bool) :
    (StoneProcessing.mk s q).sectionOf = (StoneProcessing.mk s (!q)).sectionOf := rfl

/-- C-133/23, paragraphs 31 and 53: a mineralogical process under Directive 2003/96 is one
    classified in division 23, whether or not it is the undertaking's principal activity. -/
def mineralogicalProcess (division : Nat) (_principal : Bool) : Bool := division == 23

/-- C-133/23, paragraph 53: the principal activity is irrelevant for Directive 2003/96. -/
theorem mineralogical_principal_irrelevant (d : Nat) :
    mineralogicalProcess d true = mineralogicalProcess d false := rfl

/-- C-133/23, paragraphs 42 and 31: a process without substantial transformation falls in
    section B, which never contains division 23. -/
theorem not_mineralogical_without_transformation (q : Bool) :
    (StoneProcessing.mk false q).sectionOf = .B ∧ sectionOf2 23 = some .C := by
  cases q <;> decide

/-! ## Amendments to related acts (Arts. 9 to 19, Annexes III to V) -/

/-- Arts. 9 to 19: the acts amended. -/
inductive AmendedAct where
  /-- Art. 9: Regulation 3037/90 (NACE Rev. 1). -/
  | reg3037_90
  /-- Art. 10: Regulation 3924/91 (Prodcom). -/
  | reg3924_91
  /-- Art. 12: Regulation 1165/98 (short-term statistics). -/
  | reg1165_98
  /-- Art. 13: Regulation 1172/98 (road freight; repealed by Art. 10 of Regulation 70/2012). -/
  | reg1172_98
  /-- Art. 14: Regulation 530/1999 (earnings and labour costs). -/
  | reg530_1999
  /-- Art. 15: Regulation 2150/2002 (waste). -/
  | reg2150_2002
  /-- Art. 16: Regulation 450/2003 (labour cost index). -/
  | reg450_2003
  /-- Art. 17: Regulation 48/2004 (steel). -/
  | reg48_2004
  /-- Art. 18: Regulation 808/2004 (information society). -/
  | reg808_2004
  /-- Art. 19: Regulation 1552/2005 (vocational training). -/
  | reg1552_2005
  deriving DecidableEq, Repr

/-- Arts. 9 to 19: the amending article. -/
def AmendedAct.article : AmendedAct → Nat
  | .reg3037_90 => 9 | .reg3924_91 => 10 | .reg1165_98 => 12 | .reg1172_98 => 13
  | .reg530_1999 => 14 | .reg2150_2002 => 15 | .reg450_2003 => 16 | .reg48_2004 => 17
  | .reg808_2004 => 18 | .reg1552_2005 => 19

/-- Arts. 10(1), 13, 14(1), 15(1), 16(1), 19(1): references to NACE Rev. 1 (or Rev. 1.1) replaced
    by NACE Rev. 2 throughout the text. -/
def AmendedAct.relabelled : AmendedAct → Bool
  | .reg3924_91 | .reg1172_98 | .reg530_1999 | .reg2150_2002 | .reg450_2003 | .reg1552_2005 => true
  | _ => false

/-- Art. 9: Articles 3, 10 and 12 of Regulation 3037/90 deleted. -/
def reg3037DeletedArticles : List Nat := [3, 10, 12]

/-- Arts. 9, 14(2)(b), 19(2): provisions of the amended acts deleted. -/
def AmendedAct.deleted : AmendedAct → List String
  | .reg3037_90 => ["Art. 3", "Art. 10", "Art. 12"]
  | .reg530_1999 => ["Art. 3(2)"]
  | .reg1552_2005 => ["Art. 2(2)"]
  | _ => []

/-- Arts. 10 to 19 and Annexes III to V: a scope in Rev. 2 terms: sections, plus divisions and
    groups listed individually, minus excluded divisions. -/
structure Scope2 where
  /-- Sections (Rev. 2 letters). -/
  sections : List Section2
  /-- Divisions added. -/
  divisions : List Nat := []
  /-- Groups (`dd * 10 + g`) added. -/
  groups : List Nat := []
  /-- Divisions excluded. -/
  excluded : List Nat := []

/-- Arts. 10 to 19: whether a scope covers a whole Rev. 2 division. -/
def Scope2.coversDivision (s : Scope2) (d : Nat) : Bool :=
  !s.excluded.contains d &&
    ((match sectionOf2 d with
      | some x => s.sections.contains x
      | none => false) || s.divisions.contains d)

/-- Arts. 10, 12, 14 to 19 and Annexes IV, V: scope of each amended act in Rev. 2 terms. -/
def AmendedAct.scope : AmendedAct → Option Scope2
  | .reg3924_91 => some { sections := [.B, .C] }
  | .reg1165_98 => some { sections := Section2.range .B .N ++ Section2.range .P .S }
  | .reg530_1999 => some { sections := Section2.range .B .N ++ Section2.range .P .S }
  | .reg2150_2002 => some { sections := Section2.range .A .U }
  | .reg450_2003 => some { sections := Section2.range .B .S }
  | .reg48_2004 => some { sections := [], groups := [241] }
  | .reg808_2004 =>
      some { sections := (Section2.range .C .N).filter (· != .K) ++ [.R], divisions := [95] }
  | .reg1552_2005 => some { sections := Section2.range .B .N ++ Section2.range .R .S }
  | .reg3037_90 | .reg1172_98 => none

/-- Annex III: scopes of Annexes A to D of Regulation 1165/98 as amended (Annex A: sections B to
    E, information not required for division 37 and division 39, nor for groups 38.1 and 38.2;
    Annex B: section F; Annex C: division 47; Annex D: divisions 45 and 46, sections H to N and
    P to S). -/
def stsAnnexScope : Char → Option Scope2
  | 'A' => some { sections := Section2.range .B .E, excluded := [37, 39] }
  | 'B' => some { sections := [.F] }
  | 'C' => some { sections := [], divisions := [47] }
  | 'D' => some { sections := Section2.range .H .N ++ Section2.range .P .S, divisions := [45, 46] }
  | _ => none

/-- Annex V: Section K (Rev. 2) is included in the Regulation 808/2004 module only after
    successful pilot studies (hence left out of `AmendedAct.scope`). -/
def ictModuleCoversK (pilotSuccessful : Bool) : Bool := pilotSuccessful

/-- Arts. 10 to 19: the Rev. 2 divisions covered by a scope. -/
def Scope2.divisionList (s : Scope2) : List Nat := divisions2.filter s.coversDivision

/-- Arts. 10 to 19 read with Annex I in force: the Rev. 2.1 sections containing the divisions of
    a Rev. 2 scope (translation by division number; assumption). -/
def Scope2.sections21 (s : Scope2) : List Section21 :=
  (s.divisionList.filterMap sectionOf21).eraseDups

/-- Arts. 10 to 19 misread with the letters of Annex I in force: whether a division is in a
    section bearing one of the scope's letters in Rev. 2.1. -/
def Scope2.naiveCovers21 (s : Scope2) (d : Nat) : Bool :=
  match sectionOf21 d with
  | some x => (s.sections.map Section2.letter).contains x.letter
  | none => false

/-- Art. 12(1): the short-term statistics scope "B to N and P to S" covers every Rev. 2 division
    except agriculture (01 to 03), public administration (84) and households and
    extraterritorial bodies (97 to 99). -/
theorem sts_scope (d : Nat) (hd : d < 100) :
    ((AmendedAct.reg1165_98.scope.map (·.coversDivision d)) = some true) ↔
      (d ∈ divisions2 ∧ 5 ≤ d ∧ d ≠ 84 ∧ d ≤ 96) := by
  revert d; decide

/-- Art. 15 and Annex IV: "sections A to U" cover all economic activities (every Rev. 2
    division). -/
theorem waste_scope_all (d : Nat) (hd : d ∈ divisions2) :
    (AmendedAct.reg2150_2002.scope.map (·.coversDivision d)) = some true := by
  have : ∀ d ∈ divisions2, (AmendedAct.reg2150_2002.scope.map (·.coversDivision d)) = some true :=
    by decide
  exact this d hd

/-- Art. 12(1) read with Annex I in force: by division number, "B to N and P to S" of Rev. 2
    corresponds to Rev. 2.1 sections B to O and Q to T. -/
theorem sts_scope_in_rev21 :
    (AmendedAct.reg1165_98.scope.map Scope2.sections21) =
      some [.B, .C, .D, .E, .F, .G, .H, .I, .J, .K, .L, .M, .N, .O, .Q, .R, .S, .T] := by decide

/-- Art. 12(1) (counterexample): reading the Rev. 2 letters against Annex I in force puts
    public administration (division 84, section P of Rev. 2.1) into the short-term statistics
    scope and drops rental and leasing (division 77). -/
theorem sts_naive_reading_wrong :
    (AmendedAct.reg1165_98.scope.map (·.naiveCovers21 84)) = some true ∧
      (AmendedAct.reg1165_98.scope.map (·.coversDivision 84)) = some false ∧
      (AmendedAct.reg1165_98.scope.map (·.naiveCovers21 77)) = some false ∧
      (AmendedAct.reg1165_98.scope.map (·.coversDivision 77)) = some true := by decide

/-- Art. 17: the steel industry is group 24.1, which is a group of both revisions. -/
theorem steel_group : groups21.contains 241 = true ∧ sectionOf2 24 = some .C := by decide

/-- Art. 16(3): back data for the labour cost index from 2000Q1 to 2008Q4. -/
def lciBackData (year quarter : Nat) : Bool :=
  2000 ≤ year && year ≤ 2008 && 1 ≤ quarter && quarter ≤ 4

/-- Art. 16(3): 36 quarters of back data. -/
theorem lciBackData_count :
    ((List.range 12).flatMap (fun i =>
      (List.range 6).filter (lciBackData (1998 + i)))).length = 36 := by
  decide

/-- Art. 16(3), (4): back data cover sections B to N (Rev. 2) and are transmitted with the index
    for the first quarter of 2009, the first quarter compiled in Rev. 2. -/
def lciBackDataSections : List Section2 := Section2.range .B .N

/-- Art. 16(2) and (5): sections O to S enter the labour cost index scope only as decided under
    its Art. 12(2) procedure (point (c) of its Art. 11 as replaced). -/
def lciCovers (s : Section2) (oToSIncluded : Bool) : Bool :=
  (Section2.range .B .N).contains s || ((Section2.range .O .S).contains s && oToSIncluded)

/-! ## Wave completion: Arts. 3 to 7, 12 and 15 -/

/-- Art. 3: the Commission uses NACE Rev. 2 for all statistics by economic activity. -/
def commissionUsesRev2 (byEconomicActivity : Bool) : Bool := byEconomicActivity

/-- Art. 4(3): an approved national classification is sent to the other Member States and
    includes a correspondence table with NACE Rev. 2. -/
def nationalClassificationComplete (approved correspondenceTable : Bool) : Bool :=
  approved && correspondenceTable

/-- Art. 4(4): an aggregation request is considered only with all necessary information. -/
def aggregationRequestAdmissible (allInformation incompatibility : Bool) : Bool :=
  allInformation && incompatibility

/-- Art. 4(5): authorisations are periodically reviewed by the Commission with the State. -/
def aggregationReviewParties : List String := ["Commission", "Member State concerned"]

/-- Art. 5(d): consistency with other social and economic classifications. -/
def art5Consistency : String := "other social and economic classifications"

/-- Art. 6(1): the two kinds of regulatory-procedure measures. -/
inductive Art6Measure where
  | implementationProblems | transitionRev11ToRev2
  deriving DecidableEq, Repr

/-- Art. 6(1)(b): transition issues include breaks in series, double reporting and back-casting. -/
def transitionIssues : List String := ["breaks in time series", "double reporting", "back-casting"]

/-- Art. 6(3): benefits must outweigh costs and additional burdens stay reasonable. -/
def art6_3Ok (benefits costs : Nat) (burdenReasonable : Bool) : Bool :=
  decide (costs < benefits) && burdenReasonable

/-- Art. 6a(4)-(5): experts consulted, simultaneous notification; Art. 6a(6) three plus three
    months of objection. -/
def art6aProcedure (experts simultaneous : Bool) : Bool := experts && simultaneous
def art6aObjectionMonths : Nat := 3

/-- Art. 7(1): the Statistical Programme Committee (Decision 89/382). -/
def art7CommitteeName : String := "Statistical Programme Committee (Decision 89/382/EEC, Euratom)"

/-- Art. 12: Regulation 1165/98 now covers market activities in sections B to N and P to S and
    adds points (k) first base year and (l) pre-2009 series to Art. 17. -/
def stsSections : List Char := ['B','C','D','E','F','G','H','I','J','K','L','M','N','P','Q','R','S']

theorem sts_excludes_O : stsSections.contains 'O' = false := by decide

/-- Art. 15: in Regulation 2150/2002, NACE Rev. 1 and Rev. 1.1 become NACE Rev. 2. -/
def art15Replaces : List String := ["NACE Rev. 1", "NACE Rev. 1.1"]

end EuLaw.Statistics.NACE
