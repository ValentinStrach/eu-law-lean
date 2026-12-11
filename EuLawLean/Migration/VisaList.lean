import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Migration.SchengenBorders

/-!
# Regulation (EU) 2018/1806: the visa lists (Annex I and Annex II)

Regulation (EU) 2018/1806 of the European Parliament and of the Council of 14 November 2018
listing the third countries whose nationals must be in possession of visas when crossing the
external borders and those whose nationals are exempt from that requirement (codification),
OJ L 303, 28.11.2018, p. 39, ELI <http://data.europa.eu/eli/reg/2018/1806/oj>, CELEX 32018R1806.
It codifies and repeals Council Regulation (EC) No 539/2001 (Art. 14, Annexes III and IV).

## Version used

Consolidated version 02018R1806-20251230 (CELLAR), which includes:

* M1, Regulation (EU) 2019/592 (OJ L 103I, 12.4.2019): Art. 6(2)(d) (refugees and stateless
  persons resident in Ireland); the United Kingdom in Annex II, Part 1, "excluding British
  nationals as referred to in Part 3"; the heading of Part 3 ("British nationals who are not
  British citizens") with the list of overseas territories and footnote (16).
* M2, Commission Delegated Regulation (EU) 2023/222, on the temporary suspension of the visa
  exemption for nationals of Vanuatu, and M4, Commission Delegated Regulation (EU) 2024/2059
  (whose subject was not read in this run): neither leaves a marker in the consolidated text,
  and M6 has since moved Vanuatu to Annex I.
* M3, Regulation (EU) 2023/850 (OJ L 110, 25.4.2023): Kosovo deleted from Annex I, Part 2, and
  added to Annex II, Part 4, with footnotes (18) to (20).
* M5, Regulation (EU) 2024/2495 (OJ L, 23.9.2024): Serbia "including" holders of Serbian
  passports issued by the Serbian Coordination Directorate (Koordinaciona uprava).
* M6, Regulation (EU) 2025/11 (OJ L, 14.1.2025): Vanuatu inserted in Annex I and deleted from
  Annex II.
* M7, Regulation (EU) 2025/2441 (OJ L, 10.12.2025): the revised suspension mechanism, Arts. 8
  and 8a to 8f, and Art. 10(3), (4) and (8) as they now read (amendment markers of the
  consolidated text).

CELLAR records no amending act after Regulation (EU) 2025/2441. The texts of the amending acts
themselves were not read in this run, so the dates from which M1 to M7 apply are not modelled:
the module models the consolidated text as it stands, plus the dates written in that text.
Implementing and delegated acts suspending the exemption under Arts. 7(e), 7(f), 8e and 8f
that do not amend the text were not searched: any suspension in force is an input
(`Suspension`), and none is asserted.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: subject matter (not modelled beyond the lists).
* Art. 2: "visa" as in Art. 2(2)(a) of the Visa Code (Regulation (EC) No 810/2009).
* Art. 3(1): nationals of Annex I countries need a visa when crossing the external borders.
  Art. 3(2): recognised refugees and stateless persons resident in an Annex I country that
  issued their travel document need a visa.
* Art. 4(1): nationals of Annex II countries are exempt for stays of no more than 90 days in
  any 180-day period (checked with `EuLaw.Migration.SchengenBorders.compliant`).
  Art. 4(2): mandatory exemptions: (a) local border traffic permit holders exercising that
  right, (b) Annex I school pupils residing in a Member State applying Decision 94/795/JHA on a
  school excursion with a teacher, (c) refugees, stateless persons and persons without
  nationality residing in a Member State that issued their travel document.
* Art. 5: new third countries formerly part of a listed country follow that listing until the
  Council decides otherwise.
* Art. 6(1)(a) to (f): optional national exceptions in both directions (diplomatic, service
  and special passports; air and sea crew; seafarers going ashore; rescue crews; inland
  waterway crews; officials of international organisations). Art. 6(2)(a) to (d): optional
  waivers (pupils resident in an Annex II country or in Switzerland or Liechtenstein; refugees
  and stateless persons resident in an Annex II country; NATO and PfP forces; refugees and
  stateless persons resident in Ireland). Art. 6(3): optional visa requirement for paid
  activity.
* Art. 7 (reciprocity): notification within 30 days of implementation (point (a)); request for
  suspension after 90 days from publication (point (c)); implementing act or report at the
  latest within six months of publication and then at intervals not exceeding six months, a
  suspension of up to six months taking effect within 90 days of entry into force (point (e));
  delegated act after 24 months, 12-month suspension taking effect within 90 days, extended by
  six months if a proposal under point (h) is made (point (f)); later notifications merged
  without extending deadlines (point (g)); proposal possible six months after entry into force
  of the delegated act (point (h)); acts expire seven days after publication of the lifting
  (point (j)).
* Art. 8(1): the suspension mechanism, triggered by a Member State notification (Art. 8b) or
  by the Commission's own analysis (Art. 8c).
* Art. 8a(1): grounds (a) to (i); Art. 8a(2): "substantial increase" means more than 30 %
  unless the Commission justifies another threshold; assessment by 31 December 2028;
  Art. 8a(3): "low recognition rate" means less than 20 %; Art. 8a(4) and (5): readmission.
* Art. 8b(1): reference period of between 2 and 12 months, grounds (a), (b), (c), (d)(i);
  Art. 8b(2): grounds (d)(ii), (d)(iii), (e), (f), (i).
* Art. 8c: Commission monitoring and analysis. Art. 8d(1): yearly reports for seven years after
  a visa liberalisation.
* Art. 8e(1): implementing act suspending the exemption for 12 months, on the Commission's
  decision or on notifications of a simple majority of Member States (grounds (a) to (f) and
  (i)); Art. 8e(4): draft within one month (Art. 8b(1) notification, Art. 8c(2) analysis,
  majority) or two months (Art. 8b(2) notification); Art. 8e(5): urgency procedure, 12 months;
  Art. 8e(6): visa required during the suspension; Art. 8e(7): no new Art. 6(1)(a) exceptions
  where diplomatic passports are covered on grounds (g) (external relations or fundamental
  rights) or (h); Art. 8e(10): lifting.
* Art. 8f(1): delegated act at the latest two months before expiry of the 12-month period,
  suspending Annex II for 24 months for all nationals; Art. 8f(2): certain categories only on
  grounds (g) (external relations or fundamental rights) or (h); Art. 8f(3): takes effect at
  the end of the implementing act; Art. 8f(6): extension of up to 24 months pending a transfer
  to Annex I, and a further 24 months for diplomatic passports on grounds (g) or (h).
* Art. 9: reports due 10 January 2018 and 29 March 2021 (spent).
* Art. 10(2) and (3): delegations of five years from 9 January 2014 (Art. 7(f)) and from
  28 March 2017 (Art. 8f), tacitly extended, report nine months and opposition three months
  before the end of each period; Art. 10(7): objection period of four months, extendable by two
  (Art. 7(f)); Art. 10(8): two months (Art. 8f).
* Art. 11(3): no opinion of the committee, no adoption.
* Art. 12(1): communication of Art. 6 measures within five working days.
* Art. 15: entry into force on the twentieth day after publication: 18 December 2018.
* Annex I: 103 States and the Palestinian Authority (104 entries). Annex II: 60 States, the
  Hong Kong and Macao SARs, five categories of British nationals who are not British citizens,
  Taiwan and Kosovo (69 entries), with footnotes (6) to (20). The two lists are disjoint
  (`annexes_disjoint`), and every entry of the enumeration is on one of them.

## Case law (read on CELLAR in this run)

* C-137/21 Parliament v Commission, 5 September 2023: action for failure to act dismissed. The
  Commission "enjoys discretion" whether to adopt the Art. 7(f) delegated act, governed by the
  three criteria of Art. 7(d) (paragraphs 195 and 199): `art7fAdopt`.
* C-634/24, 12 February 2026: Art. 4(1) with Annex II does not preclude national legislation
  making a temporary residence permit for a Russian national who also holds an Annex II
  nationality conditional on a visa or residence permit, since the Regulation "does not concern"
  the grant of a temporary right of residence (paragraphs 262 and 266, point 2 of the ruling):
  `governsResidencePermits`.

## Assumptions

* The nationality used is that of the travel document presented (`Traveller.nationality`), as
  in C-634/24, where a dual Russian and Annex II national entered without a visa.
* Recognised refugees and stateless persons (`Status`) are assessed on their residence and the
  State that issued their travel document (Arts. 3(2), 4(2)(c), 6(2)(b) and (d)), not on a
  nationality.
* Where the Regulation neither requires a visa nor grants an exemption (refugees resident in an
  Annex II country or in Ireland, persons not covered, stays beyond 90 days in any 180-day
  period of Annex II nationals) the outcome is `Outcome.national`: national law and the
  Strasbourg Agreement of 1959 decide, subject to the Art. 6(2)(b) and (d) options.
* "Member State" in Art. 4(2)(b) and (c) means a Member State applying this Regulation; Ireland,
  which Art. 6(2)(d) treats separately, is a separate residence.
* An Annex II national who does not meet the condition of a footnote (biometric passport, SAR
  passport, identity card number, agreement in force, Kosovo start date) is treated as needing a
  visa (`Ground.annexIIFootnote`).
* Footnotes (7) and (11) make the exemption apply from the entry into force of a visa waiver
  agreement; those agreements were not read in this run, so whether each is in force is an
  input (`Context.agreementInForce`).
* Footnote (20) (Kosovo): ETIAS start or 1 January 2024, whichever comes first; the ETIAS start
  date is an input (`Context.etiasStart`).
* Suspensions (Arts. 7(e), 7(f), 8e and 8f) are inputs (`Suspension`) and only override the
  Art. 4(1) exemption. National options are applied last, in the order of Art. 6, and a
  suspension does not prevent them ("without prejudice to Article 6"), except Art. 8e(7).
* "Two months before the expiry" (Art. 8f(1)) is computed as ten calendar months after the
  suspension takes effect, and a period of "five years" as 60 calendar months.
* Art. 8f(6), third subparagraph: the further 24 months for diplomatic, service and special
  passports on grounds (g) or (h) are counted once (`maxSuspensionMonths`); the text does not
  say whether that extension can be repeated.
* "Simple majority of Member States" (Art. 8e(1)(b)) is more than half of the Member States
  bound by the Regulation, an input.
-/

namespace EuLaw.Migration.VisaList

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## The lists (Annexes I and II) -/

/-- Annexes I and II: every country, entity, region and category of British nationals listed in
    either Annex, in the order of the Annexes. `northMacedonia` is written "former Yugoslav
    Republic of Macedonia" in Annex II; `drCongo` is the Democratic Republic of the Congo. -/
inductive Country where
  -- Annex I, Part 1 (States)
  | afghanistan | armenia | angola | azerbaijan | bangladesh | burkinaFaso | bahrain | burundi
  | benin | bolivia | bhutan | botswana | belarus | belize | drCongo | centralAfricanRepublic
  | congo | coteDIvoire | cameroon | china | cuba | capeVerde | djibouti | dominicanRepublic
  | algeria | ecuador | egypt | eritrea | eswatini | ethiopia | fiji | gabon | ghana | gambia
  | guinea | equatorialGuinea | guineaBissau | guyana | haiti | indonesia | india | iraq | iran
  | jamaica | jordan | kenya | kyrgyzstan | cambodia | comoros | northKorea | kuwait
  | kazakhstan | laos | lebanon | sriLanka | liberia | lesotho | libya | morocco | madagascar
  | mali | myanmar | mongolia | mauritania | maldives | malawi | mozambique | namibia | niger
  | nigeria | nepal | oman | papuaNewGuinea | philippines | pakistan | qatar | russia | rwanda
  | saudiArabia | sudan | sierraLeone | senegal | somalia | suriname | southSudan
  | saoTomeAndPrincipe | syria | chad | togo | thailand | tajikistan | turkmenistan | tunisia
  | turkey | tanzania | uganda | uzbekistan | vanuatu | vietnam | yemen | southAfrica | zambia
  | zimbabwe
  -- Annex I, Part 2 (entities not recognised as States by at least one Member State)
  | palestinianAuthority
  -- Annex II, Part 1 (States)
  | northMacedonia | andorra | unitedArabEmirates | antiguaAndBarbuda | albania | argentina
  | australia | bosniaAndHerzegovina | barbados | brunei | brazil | bahamas | canada | chile
  | colombia | costaRica | dominica | micronesia | grenada | georgia | guatemala | honduras
  | israel | japan | kiribati | saintKittsAndNevis | southKorea | saintLucia | monaco | moldova
  | montenegro | marshallIslands | mauritius | mexico | malaysia | nicaragua | nauru
  | newZealand | panama | peru | palau | paraguay | serbia | solomonIslands | seychelles
  | singapore | sanMarino | elSalvador | timorLeste | tonga | trinidadAndTobago | tuvalu
  | ukraine | unitedKingdom | unitedStates | uruguay | holySee | saintVincent | venezuela
  | samoa
  -- Annex II, Part 2 (Special Administrative Regions of the People's Republic of China)
  | hongKong | macao
  -- Annex II, Part 3 (British nationals who are not British citizens)
  | britishNationalOverseas | britishOverseasTerritoriesCitizen | britishOverseasCitizen
  | britishProtectedPerson | britishSubject
  -- Annex II, Part 4 (entities not recognised as States by at least one Member State)
  | taiwan | kosovo
  deriving DecidableEq, Repr

open Country in
/-- Annex I (consolidated version 02018R1806-20251230): third countries whose nationals must be
    in possession of a visa when crossing the external borders, Part 1 then Part 2. Vanuatu was
    inserted by Regulation (EU) 2025/11 and Kosovo deleted by Regulation (EU) 2023/850. -/
def annexI : List Country :=
  [afghanistan, armenia, angola, azerbaijan, bangladesh, burkinaFaso, bahrain, burundi, benin,
   bolivia, bhutan, botswana, belarus, belize, drCongo, centralAfricanRepublic, congo,
   coteDIvoire, cameroon, china, cuba, capeVerde, djibouti, dominicanRepublic, algeria, ecuador,
   egypt, eritrea, eswatini, ethiopia, fiji, gabon, ghana, gambia, guinea, equatorialGuinea,
   guineaBissau, guyana, haiti, indonesia, india, iraq, iran, jamaica, jordan, kenya, kyrgyzstan,
   cambodia, comoros, northKorea, kuwait, kazakhstan, laos, lebanon, sriLanka, liberia, lesotho,
   libya, morocco, madagascar, mali, myanmar, mongolia, mauritania, maldives, malawi, mozambique,
   namibia, niger, nigeria, nepal, oman, papuaNewGuinea, philippines, pakistan, qatar, russia,
   rwanda, saudiArabia, sudan, sierraLeone, senegal, somalia, suriname, southSudan,
   saoTomeAndPrincipe, syria, chad, togo, thailand, tajikistan, turkmenistan, tunisia, turkey,
   tanzania, uganda, uzbekistan, vanuatu, vietnam, yemen, southAfrica, zambia, zimbabwe,
   palestinianAuthority]

open Country in
/-- Annex II (consolidated version 02018R1806-20251230): third countries whose nationals are
    exempt for stays of no more than 90 days in any 180-day period, Parts 1 to 4. -/
def annexII : List Country :=
  [northMacedonia, andorra, unitedArabEmirates, antiguaAndBarbuda, albania, argentina, australia,
   bosniaAndHerzegovina, barbados, brunei, brazil, bahamas, canada, chile, colombia, costaRica,
   dominica, micronesia, grenada, georgia, guatemala, honduras, israel, japan, kiribati,
   saintKittsAndNevis, southKorea, saintLucia, monaco, moldova, montenegro, marshallIslands,
   mauritius, mexico, malaysia, nicaragua, nauru, newZealand, panama, peru, palau, paraguay,
   serbia, solomonIslands, seychelles, singapore, sanMarino, elSalvador, timorLeste, tonga,
   trinidadAndTobago, tuvalu, ukraine, unitedKingdom, unitedStates, uruguay, holySee,
   saintVincent, venezuela, samoa,
   hongKong, macao,
   britishNationalOverseas, britishOverseasTerritoriesCitizen, britishOverseasCitizen,
   britishProtectedPerson, britishSubject,
   taiwan, kosovo]

/-- Art. 3(1) and Annex I: whether `c` is listed in Annex I. -/
def inAnnexI (c : Country) : Bool := annexI.contains c

/-- Art. 4(1) and Annex II: whether `c` is listed in Annex II. -/
def inAnnexII (c : Country) : Bool := annexII.contains c

/-- Annex I: 104 entries (103 States and the Palestinian Authority). -/
theorem annexI_length : annexI.length = 104 := rfl

/-- Annex II: 69 entries (60 States, 2 SARs, 5 categories of British nationals, Taiwan and
    Kosovo). -/
theorem annexII_length : annexII.length = 69 := rfl

/-- Annexes I and II: no entry of Annex I is in Annex II (checked on the lists). -/
theorem annexes_disjoint : annexI.all (fun c => !annexII.contains c) = true := by decide

/-- Annexes I and II: no country is on both lists. -/
theorem not_both (c : Country) : ¬ (inAnnexI c = true ∧ inAnnexII c = true) := by
  cases c <;> decide

/-- Annexes I and II: every country of the enumeration is on one of the lists, so the
    enumeration holds exactly the 173 entries of the Annexes. -/
theorem annex_cover (c : Country) : inAnnexI c = true ∨ inAnnexII c = true := by
  cases c <;> decide

/-- Annexes I and II: a country not in Annex I is in Annex II. -/
theorem annexII_of_not_annexI {c : Country} (h : inAnnexI c = false) : inAnnexII c = true := by
  rcases annex_cover c with h1 | h1
  · rw [h] at h1; cases h1
  · exact h1

/-- Annexes I and II: no duplicates in either list. -/
theorem annexes_nodup :
    annexI.eraseDups.length = 104 ∧ annexII.eraseDups.length = 69 := by decide

/-- Art. 5: nationals of a new third country formerly part of a listed country are subject to
    Art. 3 (if the former country is in Annex I) or Art. 4 (if in Annex II), unless and until
    the Council decides otherwise (`councilDecision`, `some true` meaning visa required). -/
def successorRequiresVisa (former : Country) (councilDecision : Option Bool) : Bool :=
  match councilDecision with
  | some b => b
  | none => inAnnexI former

/-! ## Footnotes of Annex II -/

/-- Annex II, footnotes (6) to (20): the conditions attached to some entries. -/
inductive Condition where
  /-- Footnotes (6), (8), (9), (10), (12), (13), (19): biometric passport (ICAO standards). -/
  | biometric
  /-- Footnotes (7) and (11): from the entry into force of a visa waiver agreement. -/
  | agreement
  /-- Footnotes (14) and (15): Hong Kong SAR or Macao SAR passport. -/
  | sarPassport
  /-- Footnote (17): passport issued by Taiwan which includes an identity card number. -/
  | idCardNumber
  /-- Footnote (20): from the start of ETIAS or 1 January 2024, whichever comes first. -/
  | kosovoStart
  deriving DecidableEq, Repr

open Country in
/-- Annex II, footnotes (6) to (20): the conditions attached to each entry. -/
def conditions : Country → List Condition
  | northMacedonia | albania | bosniaAndHerzegovina | montenegro | serbia | georgia | moldova
  | ukraine => [.biometric]
  | unitedArabEmirates | dominica | micronesia | grenada | kiribati | saintLucia
  | marshallIslands | nauru | peru | palau | timorLeste | tonga | tuvalu | saintVincent =>
      [.agreement]
  | hongKong | macao => [.sarPassport]
  | taiwan => [.idCardNumber]
  | kosovo => [.biometric, .kosovoStart]
  | _ => []

/-- Annex II, footnote (20): the fallback date, 1 January 2024. -/
def kosovoFallback : Date := ⟨2024, 1, 1⟩

/-- Annex II, footnote (20): the exemption for Kosovo applies from the start of operations of
    ETIAS (`etias`, unknown if `none`) or from 1 January 2024, whichever comes first. -/
def kosovoStart : Option Date → Date
  | none => kosovoFallback
  | some e => if e ≤ kosovoFallback then e else kosovoFallback

/-- Annex II, footnote (20): the Kosovo exemption never starts after 1 January 2024. -/
theorem kosovoStart_le (e : Option Date) : kosovoStart e ≤ kosovoFallback := by
  cases e with
  | none => exact Nat.le_refl _
  | some e =>
    show (if e ≤ kosovoFallback then e else kosovoFallback) ≤ kosovoFallback
    by_cases h : e ≤ kosovoFallback
    · simp only [h, ↓reduceIte]
    · simp only [h, ↓reduceIte]; exact Nat.le_refl _

/-! ## The traveller -/

/-- Arts. 3(2), 4(2)(c), 6(2)(b) and (d): personal status. -/
inductive Status where
  /-- A national of a listed country travelling on that country's document. -/
  | national
  /-- A recognised refugee. -/
  | recognisedRefugee
  /-- A stateless person. -/
  | stateless
  /-- Art. 4(2)(c), 6(2)(d): another person who does not hold the nationality of any country. -/
  | noNationality
  deriving DecidableEq, Repr

/-- Arts. 3(2) and 6(2)(b): recognised refugees and stateless persons. -/
def Status.refugeeOrStateless : Status → Bool
  | .recognisedRefugee | .stateless => true
  | _ => false

/-- Arts. 4(2)(c) and 6(2)(d): refugees, stateless persons and persons without nationality. -/
def Status.withoutProtectionOfNationality : Status → Bool
  | .national => false
  | _ => true

/-- Arts. 3(2), 4(2)(b) and (c), 6(2): the place of residence. -/
inductive Residence where
  /-- A Member State applying this Regulation. -/
  | memberState
  /-- Art. 6(2)(d): Ireland. -/
  | ireland
  /-- Art. 6(2)(a): Switzerland or Liechtenstein. -/
  | switzerlandOrLiechtenstein
  /-- A listed third country. -/
  | thirdCountry (c : Country)
  /-- Anywhere else. -/
  | elsewhere
  deriving DecidableEq, Repr

/-- Art. 6(1)(a) and Art. 8e(3): the type of travel document. -/
inductive PassportKind where
  | ordinary | diplomatic | service | special
  deriving DecidableEq, Repr

/-- Art. 6(1)(a) to (f): the categories for which a Member State may provide exceptions. -/
inductive Art61Category where
  /-- Art. 6(1)(a): diplomatic, service/official or special passports. -/
  | diplomaticPassport
  /-- Art. 6(1)(b): civilian air and sea crew in the performance of their duties. -/
  | crew
  /-- Art. 6(1)(c): civilian sea crew going ashore with a seafarer's identity document. -/
  | seafarerAshore
  /-- Art. 6(1)(d): crew and members of emergency or rescue missions. -/
  | rescueMission
  /-- Art. 6(1)(e): civilian crew of ships navigating in international inland waters. -/
  | inlandWaterwaysCrew
  /-- Art. 6(1)(f): officials holding a travel document of an international organisation. -/
  | internationalOrganisation
  deriving DecidableEq, Repr

/-- Arts. 3, 4 and 6: a person crossing an external border for a short stay. -/
structure Traveller where
  /-- Arts. 3(1), 4(1): nationality, as shown by the travel document presented. -/
  nationality : Option Country
  /-- Arts. 3(2), 4(2)(c), 6(2)(b) and (d): refugee or stateless status. -/
  status : Status := .national
  /-- Arts. 3(2), 4(2)(b) and (c), 6(2): place of residence. -/
  residence : Residence := .elsewhere
  /-- Arts. 3(2), 4(2)(c), 6(2)(b) and (d): travel document issued by the State of residence
      (and, for Art. 6(2)(d), recognised by the Member State concerned). -/
  documentFromResidenceState : Bool := false
  /-- Art. 6(1)(a), Art. 8e(3): type of travel document. -/
  passportKind : PassportKind := .ordinary
  /-- Annex II, footnotes (6), (8) to (10), (12), (13), (19): biometric passport. -/
  biometricPassport : Bool := true
  /-- Annex II, footnotes (14) and (15): Hong Kong SAR or Macao SAR passport. -/
  sarPassport : Bool := false
  /-- Annex II, footnote (17): Taiwan passport with an identity card number. -/
  idCardNumber : Bool := false
  /-- Art. 4(2)(a): holds a local border traffic permit and exercises that right. -/
  localBorderTraffic : Bool := false
  /-- Arts. 4(2)(b), 6(2)(a): pupil on a school excursion in a group with a teacher. -/
  schoolExcursion : Bool := false
  /-- Art. 4(2)(b): the Member State of residence applies Decision 94/795/JHA. -/
  residenceApplies94_795 : Bool := true
  /-- Art. 6(1): the categories the person belongs to. -/
  categories : List Art61Category := []
  /-- Art. 6(2)(c): armed forces on NATO or PfP business with movement orders. -/
  natoForces : Bool := false
  /-- Art. 6(3): carries out a paid activity during the stay. -/
  paidActivity : Bool := false
  /-- Art. 4(1): past and intended stays, for the 90 days in any 180-day period rule. -/
  stays : List SchengenBorders.Stay := []

/-- Annex II, footnotes (7), (11) and (20): the facts that are not about the traveller. -/
structure Context where
  /-- The date of the border crossing. -/
  date : Date
  /-- Footnote (20): start of operations of ETIAS, `none` if unknown or not yet started. -/
  etiasStart : Option Date := none
  /-- Footnotes (7) and (11): whether the visa waiver agreement with a country is in force. -/
  agreementInForce : Country → Bool

/-- Annex II, footnotes (6) to (20): whether one condition is met. -/
def conditionMet (ctx : Context) (c : Country) (t : Traveller) : Condition → Bool
  | .biometric => t.biometricPassport
  | .agreement => ctx.agreementInForce c
  | .sarPassport => t.sarPassport
  | .idCardNumber => t.idCardNumber
  | .kosovoStart => decide (kosovoStart ctx.etiasStart ≤ ctx.date)

/-- Annex II, footnotes (6) to (20): whether all the conditions of an entry are met. -/
def conditionsMet (ctx : Context) (c : Country) (t : Traveller) : Bool :=
  (conditions c).all (conditionMet ctx c t)

/-! ## The decision (Arts. 3, 4, 6, 7, 8e, 8f) -/

/-- Arts. 3, 4 and 6: the result. `national` means the Regulation neither requires a visa nor
    exempts from it, so national law decides (see Assumptions). -/
inductive Outcome where
  | required | exempt | national
  deriving DecidableEq, Repr

/-- Arts. 7, 8e and 8f: the legal basis of a suspension of the exemption. -/
inductive SuspensionBasis where
  /-- Art. 7(e)(i): reciprocity, implementing act. -/
  | reciprocityImplementing
  /-- Art. 7(f): reciprocity, delegated act. -/
  | reciprocityDelegated
  /-- Art. 8e(1) or (5): suspension mechanism, implementing act. -/
  | mechanismImplementing
  /-- Art. 8f(1) or (2): suspension mechanism, delegated act. -/
  | mechanismDelegated
  deriving DecidableEq, Repr

/-- Arts. 3, 4, 6, 7, 8e and 8f: the provision that decides. -/
inductive Ground where
  | art3_1 | art3_2 | art4_1 | art4_2a | art4_2b | art4_2c
  /-- Annex II: a footnote condition is not met. -/
  | annexIIFootnote
  /-- Art. 4(1): the stay exceeds 90 days in a 180-day period. -/
  | beyond90of180
  /-- Arts. 7(e)(i), 7(f), 8e(6), 8f(4): a suspension applies. -/
  | suspended (b : SuspensionBasis)
  | art6_1 (c : Art61Category)
  | art6_2a | art6_2b | art6_2c | art6_2d | art6_3
  /-- Not determined by the Regulation. -/
  | notCovered
  deriving DecidableEq, Repr

/-- Arts. 3, 4 and 6: an outcome and the provision that gives it. -/
structure Decision where
  /-- The result. -/
  outcome : Outcome
  /-- The provision applied. -/
  ground : Ground
  deriving DecidableEq, Repr

/-- Arts. 3(1), 4(1), 4(2)(a) and (b), Annex II footnotes: the rule for a national of `c`. -/
def nationalBase (ctx : Context) (t : Traveller) (c : Country) : Decision :=
  if inAnnexI c then
    if t.localBorderTraffic then ⟨.exempt, .art4_2a⟩
    else if t.schoolExcursion && t.residence == .memberState && t.residenceApplies94_795 then
      ⟨.exempt, .art4_2b⟩
    else ⟨.required, .art3_1⟩
  else if !conditionsMet ctx c t then ⟨.required, .annexIIFootnote⟩
  else if !SchengenBorders.compliant t.stays then ⟨.national, .beyond90of180⟩
  else ⟨.exempt, .art4_1⟩

/-- Arts. 3(2) and 4(2)(c): the rule for refugees, stateless persons and persons without
    nationality, by residence and issuing State. -/
def residenceBase (t : Traveller) : Decision :=
  match t.residence with
  | .memberState =>
      if t.documentFromResidenceState && t.status.withoutProtectionOfNationality then
        ⟨.exempt, .art4_2c⟩
      else ⟨.national, .notCovered⟩
  | .thirdCountry c =>
      if t.documentFromResidenceState && t.status.refugeeOrStateless && inAnnexI c then
        ⟨.required, .art3_2⟩
      else ⟨.national, .notCovered⟩
  | _ => ⟨.national, .notCovered⟩

/-- Arts. 3 and 4: the result before suspensions and national options. -/
def base (ctx : Context) (t : Traveller) : Decision :=
  match t.status with
  | .national =>
      match t.nationality with
      | some c => nationalBase ctx t c
      | none => ⟨.national, .notCovered⟩
  | _ => residenceBase t

/-- Arts. 7(e)(i), 7(f), 8e and 8f: a suspension of the exemption for nationals of `country`,
    from `takesEffect` (included) to `ends` (excluded). `passportKinds = none` covers all
    nationals; otherwise only the listed types of travel document (Art. 8e(3)). -/
structure Suspension where
  /-- The Annex II country concerned. -/
  country : Country
  /-- The act adopted. -/
  basis : SuspensionBasis
  /-- Arts. 7(e)(i), 7(f), 8e(3), 8f(3): the date the suspension takes effect. -/
  takesEffect : Date
  /-- The first day on which the suspension no longer applies. -/
  ends : Date
  /-- Art. 8e(3), 8f(2): the categories covered, by type of travel document. -/
  passportKinds : Option (List PassportKind) := none
  /-- Arts. 8e(7), 8f(3): adopted on ground (g) (external relations or fundamental rights) or
      (h), so no new Art. 6(1)(a) exceptions. -/
  groundGorH : Bool := false
  deriving Repr

/-- Arts. 7(e)(i), 7(f), 8e(6), 8f(4): whether a suspension covers the traveller on date `d`. -/
def Suspension.covers (s : Suspension) (d : Date) (t : Traveller) : Bool :=
  t.status == .national && t.nationality == some s.country &&
  decide (s.takesEffect ≤ d) && decide (d < s.ends) &&
  (match s.passportKinds with
   | none => true
   | some ks => ks.contains t.passportKind)

/-- Arts. 7, 8e and 8f: the first suspension covering the traveller, if any. -/
def activeSuspension (ss : List Suspension) (d : Date) (t : Traveller) : Option Suspension :=
  ss.find? (fun s => s.covers d t)

/-- Arts. 8e(7) and 8f(3): a suspension on ground (g) or (h) covering diplomatic, service or
    special passports bars new Art. 6(1)(a) exceptions. -/
def diplomaticExceptionBarred (ss : List Suspension) (d : Date) (t : Traveller) : Bool :=
  ss.any (fun s => s.covers d t && s.groundGorH && t.passportKind != .ordinary)

/-- Arts. 7(e)(i), 7(f), 8e(6), 8f(4): a suspension replaces the Art. 4(1) exemption by a visa
    requirement. -/
def applySuspension (ss : List Suspension) (d : Date) (t : Traveller) (dec : Decision) :
    Decision :=
  if dec.ground = .art4_1 then
    match activeSuspension ss d t with
    | some s => ⟨.required, .suspended s.basis⟩
    | none => dec
  else dec

/-- Art. 6: the options a Member State has taken (Art. 12 communication). -/
structure Options where
  /-- Art. 6(1): exceptions from the visa requirement of Art. 3. -/
  waive : List Art61Category := []
  /-- Art. 6(1): exceptions from the exemption of Art. 4. -/
  impose : List Art61Category := []
  /-- Art. 6(2)(a): pupils resident in an Annex II country, Switzerland or Liechtenstein. -/
  waivePupils : Bool := false
  /-- Art. 6(2)(b): refugees and stateless persons resident in an Annex II country. -/
  waiveRefugeesAnnexII : Bool := false
  /-- Art. 6(2)(c): NATO and Partnership for Peace forces. -/
  waiveNato : Bool := false
  /-- Art. 6(2)(d): refugees and stateless persons resident in Ireland. -/
  waiveIreland : Bool := false
  /-- Art. 6(3): visa requirement for persons carrying out a paid activity. -/
  imposePaidActivity : Bool := false
  deriving Repr

/-- Art. 6(2)(a): residence in an Annex II country, Switzerland or Liechtenstein. -/
def pupilResidenceOk : Residence → Bool
  | .thirdCountry c => inAnnexII c
  | .switzerlandOrLiechtenstein => true
  | _ => false

/-- Art. 6(2)(b): refugee or stateless person resident in an Annex II country that issued the
    travel document. -/
def refugeeInAnnexII (t : Traveller) : Bool :=
  t.status.refugeeOrStateless && t.documentFromResidenceState &&
  (match t.residence with
   | .thirdCountry c => inAnnexII c
   | _ => false)

/-- Art. 6(2)(d): refugee, stateless person or person without nationality resident in Ireland
    with an Irish travel document. -/
def irelandResident (t : Traveller) : Bool :=
  t.status.withoutProtectionOfNationality && t.residence == .ireland &&
  t.documentFromResidenceState

/-- Art. 6: the national options, applied last. -/
def applyOptions (o : Options) (ss : List Suspension) (d : Date) (t : Traveller)
    (dec : Decision) : Decision :=
  match dec.outcome with
  | .required =>
      match t.categories.find? (fun c => o.waive.contains c &&
          !(c == .diplomaticPassport && diplomaticExceptionBarred ss d t)) with
      | some c => ⟨.exempt, .art6_1 c⟩
      | none =>
        if o.waivePupils && dec.ground == .art3_1 && t.schoolExcursion &&
            pupilResidenceOk t.residence then ⟨.exempt, .art6_2a⟩
        else if o.waiveNato && t.natoForces then ⟨.exempt, .art6_2c⟩
        else dec
  | .exempt =>
      match t.categories.find? (fun c => o.impose.contains c) with
      | some c => ⟨.required, .art6_1 c⟩
      | none => if o.imposePaidActivity && t.paidActivity then ⟨.required, .art6_3⟩ else dec
  | .national =>
      if o.waiveRefugeesAnnexII && refugeeInAnnexII t then ⟨.exempt, .art6_2b⟩
      else if o.waiveIreland && irelandResident t then ⟨.exempt, .art6_2d⟩
      else dec

/-- Arts. 3, 4, 6, 7, 8e and 8f: the decision procedure for a short stay. -/
def decision (ctx : Context) (o : Options) (ss : List Suspension) (t : Traveller) : Decision :=
  applyOptions o ss ctx.date t (applySuspension ss ctx.date t (base ctx t))

/-- Arts. 3 and 4: whether a visa is required. -/
def visaRequired (ctx : Context) (o : Options) (ss : List Suspension) (t : Traveller) : Bool :=
  (decision ctx o ss t).outcome == .required

/-- C-634/24, point 2 of the ruling: the Regulation does not concern the grant of a temporary
    right of residence, so Art. 4(1) and Annex II do not preclude national conditions on a
    residence permit. -/
def governsResidencePermits : Bool := false

/-! ## Properties of the decision -/

/-- Helper for Art. 6: `find?` with an always-false predicate finds nothing. -/
theorem find?_const_false {α : Type} (l : List α) (p : α → Bool) (h : ∀ a, p a = false) :
    l.find? p = none := by
  induction l with
  | nil => rfl
  | cons a t ih => simp [List.find?, h a, ih]

/-- Art. 6: without national options, the decision is unchanged. -/
theorem applyOptions_none (ss : List Suspension) (d : Date) (t : Traveller) (dec : Decision) :
    applyOptions {} ss d t dec = dec := by
  cases dec with
  | mk o g =>
    cases o <;>
      simp [applyOptions, find?_const_false]

/-- Arts. 7, 8e, 8f: without suspensions, the decision is unchanged. -/
theorem applySuspension_nil (d : Date) (t : Traveller) (dec : Decision) :
    applySuspension [] d t dec = dec := by
  simp [applySuspension, activeSuspension]

/-- Arts. 7, 8e, 8f: a suspension never creates an exemption. -/
theorem exempt_of_applySuspension {ss : List Suspension} {d : Date} {t : Traveller}
    {dec : Decision} (h : (applySuspension ss d t dec).outcome = .exempt) :
    dec.outcome = .exempt := by
  unfold applySuspension at h
  split at h
  · split at h
    · simp at h
    · exact h
  · exact h

/-- Art. 3(1): an Annex I national who is not in an Art. 4(2) situation needs a visa when no
    national option applies, whatever the suspensions. -/
theorem annexI_requires (ctx : Context) (ss : List Suspension) (t : Traveller) (c : Country)
    (hs : t.status = .national) (hn : t.nationality = some c) (hc : inAnnexI c = true)
    (hl : t.localBorderTraffic = false) (hp : t.schoolExcursion = false) :
    decision ctx {} ss t = ⟨.required, .art3_1⟩ := by
  simp [decision, applyOptions_none, base, hs, hn, nationalBase, hc, hl, hp, applySuspension]

/-- Art. 4(1): the Annex II exemption only covers nationals of Annex II countries who meet the
    footnote conditions and respect the 90 days in any 180-day period rule. -/
theorem nationalBase_art4_1 {ctx : Context} {t : Traveller} {c : Country}
    (h : (nationalBase ctx t c).ground = .art4_1) :
    inAnnexII c = true ∧ conditionsMet ctx c t = true ∧
      SchengenBorders.compliant t.stays = true := by
  unfold nationalBase at h
  cases hI : inAnnexI c with
  | true =>
    simp only [hI, ↓reduceIte] at h
    split at h
    · simp at h
    · split at h <;> simp at h
  | false =>
    simp only [hI] at h
    refine ⟨annexII_of_not_annexI hI, ?_, ?_⟩
    · cases hC : conditionsMet ctx c t
      · simp [hC] at h
      · rfl
    · cases hS : SchengenBorders.compliant t.stays
      · cases hC : conditionsMet ctx c t <;> simp [hC, hS] at h
      · rfl

/-- Art. 4(1): an Annex I national is never exempt under Art. 4(1). -/
theorem annexI_not_art4_1 {ctx : Context} {t : Traveller} {c : Country}
    (hc : inAnnexI c = true) : (nationalBase ctx t c).ground ≠ .art4_1 := by
  intro h
  have h2 := (nationalBase_art4_1 h).1
  exact not_both c ⟨hc, h2⟩

/-! ## Art. 7: reciprocity -/

/-- Art. 7(a): the Member State notifies within 30 days of the implementation of the third
    country's visa requirement. -/
def notifyDeadline (implemented : Date) : Date := implemented.addDays 30

/-- Art. 7(a), last subparagraph: no notification if the requirement is lifted before the
    deadline. -/
def notificationDue (implemented : Date) (liftedOn : Option Date) : Bool :=
  match liftedOn with
  | some l => !decide (l ≤ notifyDeadline implemented)
  | none => true

/-- Art. 7(c): from 90 days after the publication, the Member State may request a suspension. -/
def requestOpens (published : Date) : Date := published.addDays 90

/-- Art. 7(e): implementing act or report at the latest six months after publication. -/
def firstStepDeadline (published : Date) : Date := published.addMonths 6

/-- Art. 7(e): later steps at intervals not exceeding six months. -/
def nextStepDeadline (lastStep : Date) : Date := lastStep.addMonths 6

/-- Art. 7(e)(i) and 7(f): the suspension takes effect within 90 days of entry into force. -/
def latestEffect (entryIntoForce : Date) : Date := entryIntoForce.addDays 90

/-- Art. 7(e)(i): an implementing act suspends for up to six months (extendable by further
    periods of up to six months). -/
def implementingSuspensionMonths : Nat := 6

/-- Art. 7(f): the delegated act is due once 24 months have passed since publication. -/
def delegatedTrigger (published : Date) : Date := published.addMonths 24

/-- Art. 7(f) and C-137/21 (paragraphs 195 and 199): the Commission adopts the delegated act
    only if the requirement was not lifted within 24 months and, in its discretion, the criteria
    of Art. 7(d) favour it; non-lifting alone does not oblige it. -/
def art7fAdopt (published d : Date) (lifted : Bool) (pointDFavours : Bool) : Bool :=
  !lifted && decide (delegatedTrigger published ≤ d) && pointDFavours

/-- Art. 7(f): the delegated suspension lasts 12 months, plus six months if a legislative
    proposal under Art. 7(h) is submitted. -/
def delegatedSuspensionMonths (proposal : Bool) : Nat := if proposal then 18 else 12

/-- Art. 7(h): a proposal to move the country to Annex I may follow six months after the entry
    into force of the delegated act. -/
def proposalOpens (delegatedInForce : Date) : Date := delegatedInForce.addMonths 6

/-- Art. 7(g): a later notification on the same country is merged without extending the
    deadlines, which keep running from the first publication. -/
def mergedPublication (first _later : Date) : Date := first

/-- Art. 7(j): acts expire seven days after publication of the lifting for the last Member State
    concerned (`liftings`, publication dates). -/
def expiryAfterLifting (liftings : List Date) : Option Date :=
  match liftings with
  | [] => none
  | l :: ls => some ((ls.foldl (fun a b => if a ≤ b then b else a) l).addDays 7)

/-- Art. 10(7): objection period for an Art. 7(f) delegated act: four months from notification,
    extended by two months at the initiative of Parliament or Council. -/
def objectionEnd7f (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 6 else 4)

/-- Helper for Arts. 7 and 8f: adding more months never gives an earlier date. -/
theorem addMonths_le_of_le {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  rcases Nat.lt_or_ge m n with hlt | hge
  · simp only [Date.addMonths, Date.key]
    have b1 := Nat.min_le_right d.day
      (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
        ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
    have b2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
        ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
    generalize min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
        ((d.year * 12 + (d.month - 1) + m) % 12 + 1)) = a at *
    generalize min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + n) / 12)
        ((d.year * 12 + (d.month - 1) + n) % 12 + 1)) = b
    omega
  · have : m = n := Nat.le_antisymm h hge
    subst this
    exact Nat.le_refl _

/-- Art. 7: the steps are in order: request after the notification period, and the first
    implementing step before the 24-month delegated act. -/
theorem art7_order {pub : Date} (hp : pub.Valid) :
    firstStepDeadline pub ≤ delegatedTrigger pub ∧ pub < requestOpens pub := by
  refine ⟨addMonths_le_of_le hp (by decide), ?_⟩
  show pub.toDays < (pub.addDays 90).toDays
  simp

/-- Art. 7(a): the notification deadline is after the implementation. -/
theorem notify_after (impl : Date) : impl < notifyDeadline impl := by
  show impl.toDays < (impl.addDays 30).toDays
  simp

/-- C-137/21: the expiry of the 24 months does not by itself oblige the Commission to act. -/
theorem art7f_discretion (pub d : Date) : art7fAdopt pub d false false = false := by
  simp [art7fAdopt]

/-! ## Arts. 8 to 8f: the suspension mechanism -/

/-- Art. 8a(1): the grounds for suspension. -/
inductive Ground8a where
  /-- Point (a): substantial increase in refusals of entry or irregular stays. -/
  | a
  /-- Point (b): substantial increase in asylum applications with a low recognition rate. -/
  | b
  /-- Point (c): decrease in cooperation on readmission. -/
  | c
  /-- Point (d)(i): substantial increase in serious criminal offences. -/
  | dCrime
  /-- Point (d)(ii): hybrid threats. -/
  | dHybrid
  /-- Point (d)(iii): systemic deficiencies in document security. -/
  | dDocuments
  /-- Point (e): investor citizenship scheme. -/
  | e
  /-- Point (f): non-alignment of visa policy. -/
  | f
  /-- Point (g), as regards external relations or fundamental rights requirements. -/
  | gExternalOrRights
  /-- Point (g), other specific requirements of a visa liberalisation dialogue. -/
  | gOther
  /-- Point (h): deterioration in external relations. -/
  | h
  /-- Point (i): a ground set out in a short-stay visa waiver agreement. -/
  | i
  deriving DecidableEq, Repr

/-- Art. 8b(1): grounds a Member State may notify on data over a reference period. -/
def Ground8a.byDataNotification : Ground8a → Bool
  | .a | .b | .c | .dCrime => true
  | _ => false

/-- Art. 8b(2): grounds a Member State may notify without a reference period. -/
def Ground8a.byOtherNotification : Ground8a → Bool
  | .dHybrid | .dDocuments | .e | .f | .i => true
  | _ => false

/-- Arts. 8b(1) and (2): grounds a Member State may notify. -/
def Ground8a.notifiable (g : Ground8a) : Bool := g.byDataNotification || g.byOtherNotification

/-- Art. 8e(1)(b): grounds on which notifications of a simple majority of Member States oblige
    the Commission to act (points (a) to (f) and (i)). -/
def Ground8a.majorityGround : Ground8a → Bool
  | .gExternalOrRights | .gOther | .h => false
  | _ => true

/-- Arts. 8e(7), 8f(2) and 8f(6): grounds (g) on external relations or fundamental rights, and
    (h). -/
def Ground8a.externalOrRights : Ground8a → Bool
  | .gExternalOrRights | .h => true
  | _ => false

/-- Arts. 8b, 8c: grounds (g) and (h) cannot be notified by a Member State; only the
    Commission's own analysis triggers them. -/
theorem g_h_commission_only (g : Ground8a) (h : g.externalOrRights = true) :
    g.notifiable = false := by
  cases g <;> simp_all [Ground8a.externalOrRights, Ground8a.notifiable,
    Ground8a.byDataNotification, Ground8a.byOtherNotification]

/-- Art. 8e(1)(b): every ground a Member State may notify counts for the majority rule. -/
theorem notifiable_majority (g : Ground8a) (h : g.notifiable = true) :
    g.majorityGround = true := by
  cases g <;> simp_all [Ground8a.notifiable, Ground8a.majorityGround,
    Ground8a.byDataNotification, Ground8a.byOtherNotification]

/-- Art. 8a(2) and (3): the thresholds in basis points, which the Commission may replace by
    another, duly justified, in a particular case. -/
structure Thresholds where
  /-- Art. 8a(2): an increase exceeding 30 %. -/
  increaseBp : Nat := 3000
  /-- Art. 8a(3): a recognition rate below 20 %. -/
  recognitionBp : Nat := 2000
  deriving Repr

/-- Art. 8a(2): a substantial increase from `before` to `after` (counts over comparable
    periods). -/
def substantialIncrease (th : Thresholds) (before after : Nat) : Bool :=
  after * 10000 > before * (10000 + th.increaseBp)

/-- Art. 8a(3): a low recognition rate (`recognised` positive decisions out of `decided`). -/
def lowRecognitionRate (th : Thresholds) (recognised decided : Nat) : Bool :=
  recognised * 10000 < decided * th.recognitionBp

/-- Art. 8a(2): an increase of exactly 30 % is not substantial (strictly "exceeding"). -/
theorem thirty_percent_not_substantial (n : Nat) :
    substantialIncrease {} (10 * n) (13 * n) = false := by
  have h : ¬ (13 * n * 10000 > 10 * n * (10000 + 3000)) := by omega
  exact decide_eq_false h

/-- Art. 8a(2): a larger increase stays substantial. -/
theorem substantialIncrease_mono (th : Thresholds) (b a a' : Nat) (h : a ≤ a')
    (hs : substantialIncrease th b a = true) : substantialIncrease th b a' = true := by
  simp only [substantialIncrease, decide_eq_true_eq] at *
  exact Nat.lt_of_lt_of_le hs (Nat.mul_le_mul_right 10000 h)

/-- Art. 8b(1): the reference period is between 2 and 12 months. -/
def validReferencePeriod (months : Nat) : Bool := 2 ≤ months && months ≤ 12

/-- Art. 8e(1)(b): a simple majority of the `total` Member States bound by the Regulation. -/
def simpleMajority (notifying total : Nat) : Bool := 2 * notifying > total

/-- Art. 8e(4): what started the procedure. -/
inductive Trigger where
  /-- Art. 8b(1): a Member State notification on data over a reference period. -/
  | dataNotification
  /-- Art. 8b(2): another Member State notification. -/
  | otherNotification
  /-- Art. 8c(2): the Commission informs Parliament and Council of its analysis. -/
  | commissionAnalysis
  /-- Art. 8e(1)(b): notifications of a simple majority of Member States. -/
  | majority
  deriving DecidableEq, Repr

/-- Art. 8e(4): the draft implementing act goes to the committee within one month, or two
    months for an Art. 8b(2) notification. -/
def draftDeadline (tr : Trigger) (received : Date) : Date :=
  received.addMonths (if tr = .otherNotification then 2 else 1)

/-- Art. 8e(1) and (5): the implementing act suspends for 12 months from the date it fixes. -/
def implementingEnd (takesEffect : Date) : Date := takesEffect.addMonths 12

/-- Art. 8f(1): the delegated act is adopted at the latest two months before the expiry of the
    12-month period (see Assumptions). -/
def delegatedAdoptionDeadline (takesEffect : Date) : Date := takesEffect.addMonths 10

/-- Art. 10(8): the Art. 8f delegated act enters into force only if no objection is expressed
    within two months of notification. -/
def objectionEnd8f (notified : Date) : Date := notified.addMonths 2

/-- Art. 8f(1) and (3): the delegated act suspends for 24 months from the end of the
    implementing act. -/
def delegatedEnd (takesEffect : Date) : Date := takesEffect.addMonths 36

/-- Art. 8f(6): extension pending the transfer to Annex I, by at most 24 months. -/
def extendedEnd (takesEffect : Date) : Date := takesEffect.addMonths 60

/-- Arts. 8e(1), 8f(1), 8f(6): the maximum durations in months: 12 + 24 + 24, and for
    diplomatic passports on grounds (g) or (h) a further 24 (Art. 8f(6), third subparagraph). -/
def maxSuspensionMonths (diplomaticGorH : Bool) : Nat :=
  12 + 24 + 24 + (if diplomaticGorH then 24 else 0)

/-- Art. 8f(1): the delegated act is due before the implementing act expires, and the
    successive periods are in order. -/
theorem art8_order {e : Date} (he : e.Valid) :
    delegatedAdoptionDeadline e ≤ implementingEnd e ∧ implementingEnd e ≤ delegatedEnd e ∧
      delegatedEnd e ≤ extendedEnd e :=
  ⟨addMonths_le_of_le he (by decide), addMonths_le_of_le he (by decide),
   addMonths_le_of_le he (by decide)⟩

/-- Art. 8e(4): a draft on an Art. 8b(2) notification is never due earlier. -/
theorem draftDeadline_le {r : Date} (hr : r.Valid) (tr : Trigger) :
    draftDeadline tr r ≤ draftDeadline .otherNotification r := by
  unfold draftDeadline
  apply addMonths_le_of_le hr
  split <;> simp

/-- Art. 8d(1): yearly reporting is due for seven years from the entry into force of the act
    exempting the nationals concerned. -/
def yearlyReportingDue (exemptionInForce d : Date) : Bool :=
  decide (exemptionInForce ≤ d) && decide (d < exemptionInForce.addMonths 84)

/-- Art. 8a(2), second subparagraph: the Commission assesses the 30 % threshold by
    31 December 2028. -/
def thresholdAssessmentDue : Date := ⟨2028, 12, 31⟩

/-! ## Arts. 9 to 15: reports, delegation, committee, communication, entry into force -/

/-- Art. 9(1): report on the reciprocity mechanism by 10 January 2018 (spent). -/
def reciprocityReportDue : Date := ⟨2018, 1, 10⟩

/-- Art. 9(2): report on the suspension mechanism by 29 March 2021 (spent). -/
def suspensionReportDue : Date := ⟨2021, 3, 29⟩

/-- Art. 10(2): the Art. 7(f) delegation runs from 9 January 2014. -/
def delegation7fStart : Date := ⟨2014, 1, 9⟩

/-- Art. 10(3): the Art. 8f delegation runs from 28 March 2017. -/
def delegation8fStart : Date := ⟨2017, 3, 28⟩

/-- Art. 10(2) and (3): the end of the `k`-th five-year period (counting from 0), absent
    opposition (tacit extension). -/
def delegationPeriodEnd (start : Date) (k : Nat) : Date := start.addMonths (60 * (k + 1))

/-- Art. 10(2) and (3): the Commission's report is due nine months before the end of the
    period. -/
def delegationReportDue (start : Date) (k : Nat) : Date := start.addMonths (60 * (k + 1) - 9)

/-- Art. 10(2) and (3): Parliament or Council may oppose the extension until three months
    before the end of the period. -/
def oppositionDeadline (start : Date) (k : Nat) : Date := start.addMonths (60 * (k + 1) - 3)

/-- Art. 10(2) and (3): the report comes before the opposition deadline, which comes before the
    end of the period. -/
theorem delegation_order {s : Date} (hs : s.Valid) (k : Nat) :
    delegationReportDue s k ≤ oppositionDeadline s k ∧
      oppositionDeadline s k ≤ delegationPeriodEnd s k :=
  ⟨addMonths_le_of_le hs (by omega), addMonths_le_of_le hs (by omega)⟩

/-- Art. 11(2) and (3) with Art. 5 of Regulation (EU) No 182/2011: the committee opinion. -/
inductive Opinion where
  | positive | negative | noOpinion
  deriving DecidableEq, Repr

/-- Art. 11(3): with no opinion, the Commission does not adopt the draft implementing act; a
    negative opinion also prevents adoption (Art. 5(3) of Regulation 182/2011). -/
def implementingActAdoptable : Opinion → Bool
  | .positive => true
  | _ => false

/-- Art. 12(1): Art. 6 measures are communicated within five working days of their adoption
    (day number; `hol` are the holidays). -/
def communicationDeadline (hol : List Date) (adopted : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol adopted.toDays 5

/-- Art. 12(1): five working days take at least five calendar days. -/
theorem communicationDeadline_ge (hol : List Date) (adopted : Date) :
    adopted.toDays + 5 ≤ communicationDeadline hol adopted :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol adopted.toDays 5

/-- Art. 15: published in OJ L 303 of 28 November 2018. -/
def published : Date := ⟨2018, 11, 28⟩

/-- Art. 15: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 15: in force on 18 December 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 12, 18⟩ := by decide

/-! ## Non-vacuity -/

/-- Art. 4(1): a witness context (11 December 2026, all footnote agreements in force). -/
def witnessCtx : Context := { date := ⟨2026, 12, 11⟩, agreementInForce := fun _ => true }

/-- Art. 4(1): a Canadian tourist with no earlier stays is exempt. -/
theorem canadian_exempt :
    decision witnessCtx {} [] { nationality := some .canada } = ⟨.exempt, .art4_1⟩ := by
  have h1 : inAnnexI .canada = false := by decide
  have h2 : conditions .canada = [] := rfl
  simp [decision, applyOptions_none, base, nationalBase, h1, conditionsMet, h2,
    SchengenBorders.compliant, applySuspension, activeSuspension]

/-- Art. 3(1): a Russian national needs a visa. -/
theorem russian_requires :
    decision witnessCtx {} [] { nationality := some .russia } = ⟨.required, .art3_1⟩ := by
  have h1 : inAnnexI .russia = true := by decide
  exact annexI_requires witnessCtx [] _ .russia rfl rfl h1 rfl rfl

end EuLaw.Migration.VisaList
