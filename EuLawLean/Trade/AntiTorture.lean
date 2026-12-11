import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EU) 2019/125 on trade in goods which could be used for capital punishment, torture or other cruel, inhuman or degrading treatment or punishment

ELI: http://data.europa.eu/eli/reg/2019/125/oj (OJ L 30, 31.1.2019, p. 1). A codification of
Regulation (EC) No 1236/2005, which it repeals (Art. 35).

Version used: consolidated text 02019R0125-20250820, which includes the three amending acts
recorded by CELLAR, all Commission Delegated Regulations adopted under Art. 24:
* 2020/621 (OJ L 144, 7.5.2020, marker M1): amends Annex I (competent authorities) and Annex V
  (an entry between Ecuador and Gabon is deleted; The Gambia, Madagascar and North Macedonia are
  inserted);
* 2021/139 (OJ L 43, 8.2.2021, marker M2): amends Annex I and inserts the United Kingdom in
  Annex V, without prejudice to the application of the Regulation in respect of Northern Ireland;
* 2025/928 (OJ L, 31.7.2025, marker M3): replaces Annexes II and III (the lists used here).
No amending act is dated after the consolidated version. The amending acts themselves were not
read; their effect is taken from the markers of the consolidated text.

## Checked figures and rules

* Art. 1: Union rules on trade with third countries in such goods and on brokering, technical
  assistance, training and advertising related to them.
* Art. 2(k)-(m), (p)-(s): brokering services (between third countries; the sole provision of
  ancillary services is excluded); broker and supplier of technical assistance (resident or
  established in a Member State, Member State national or legal person incorporated under its law,
  supplying from within the Union); individual and global authorisations; distributors; transit
  (non-Union goods passing through with a destination outside the customs territory).
* Art. 3(1)-(2): export of Annex II goods, and the supply of related technical assistance to a
  third country, are prohibited; derogation by authorisation only for the exclusive purpose of
  public display in a museum in view of their historic significance.
* Art. 4(1)-(2): import of Annex II goods and acceptance of related technical assistance from a
  third country prohibited; same museum derogation.
* Art. 5(1)-(2): transit of Annex II goods prohibited; same museum derogation.
* Art. 6: brokering services for Annex II goods prohibited, without derogation.
* Art. 7: training on the use of Annex II goods prohibited, without derogation.
* Art. 8: display or offer for sale of Annex II goods at an exhibition or fair in the Union
  prohibited unless it is demonstrated that it is neither instrumental in nor promotes their sale
  or supply to a third country.
* Art. 9: sale or purchase of advertising space or time with third-country persons in relation to
  Annex II goods prohibited, without derogation.
* Art. 10: Member States may restrict ancillary services (transport, financial services,
  insurance, general advertising) for Annex II goods and must notify before entry into force.
* Art. 11(1): export of Annex III goods requires an authorisation, except goods only passing
  through (external transit, free-zone storage of non-Union goods). Art. 11(2): no authorisation
  for exports to the Annex VI territories when used by law enforcement in both the territory and
  the metropolitan Member State. Art. 11(3): none for use by Member State military or civil
  personnel in an EU or UN peace-keeping or crisis management operation or a defence agreement
  operation.
* Art. 12(1)-(4): criteria; mandatory refusal on reasonable grounds to believe that the goods might
  be used for torture or ill-treatment (12(2)); for points 3.2 and 3.3 of Annex III (PAVA, OC)
  to an end-user, without an end-use statement and without sufficient information, the authority
  is deemed to have such grounds (12(3) third subparagraph); manufacturer-distributor
  arrangements are assessed (12(3) second subparagraph); compliance means for global
  authorisations (12(4)); an essentially identical application dismissed by another Member State
  in the preceding three years is a consideration (12(1)).
* Art. 13: transit of Annex III goods prohibited if the person knows any part of the shipment is
  intended for torture or ill-treatment in a third country.
* Art. 14(1): national prohibitions of export and import of leg irons, gang chains and portable
  electric shock devices allowed. Art. 14(2): national authorisation requirement for handcuffs
  whose overall dimension exceeds 240 mm when locked. Art. 14(3): notification before entry into
  force.
* Art. 15(1)-(4): technical assistance and brokering for Annex III goods require an
  authorisation; Art. 12 applies (15(2)); exceptions for technical assistance to Member State law
  enforcement or personnel under Art. 11(3), public-domain information and the minimum necessary
  for authorised goods (15(3)); national prohibition of brokering for leg irons, gang chains and
  portable electric shock devices may be maintained (15(4)).
* Art. 16(1)-(2): export of Annex IV goods requires an authorisation, except goods only passing
  through; there is no counterpart of Art. 11(2) or 11(3).
* Art. 17(1)-(4): mandatory refusal on reasonable grounds to believe the goods might be used for
  capital punishment; deemed grounds for Section 1 of Annex IV to an end-user (17(3)).
* Art. 18: transit of Annex IV goods prohibited on knowledge of intended use for capital
  punishment.
* Art. 19(1)-(3): technical assistance and brokering for Annex IV goods require authorisation;
  only the public-domain and minimum-necessary exceptions (no law-enforcement exception).
* Art. 20(1): Union General Export Authorisation (Annex V); the competent authority may prohibit
  an exporter from using it. Art. 20(2)-(7): competent Member State and type of authorisation
  (Annex II: individual only; Annexes III, IV: individual or global). Art. 20(11): time limits for
  processing requests are left to national law or practice (no Union time limit).
* Art. 21(1): forms (Annex VII export, import, transit; VIII brokering; IX technical assistance);
  validity three to twelve months, extension up to twelve months; global authorisations one to
  three years, extension up to two years. Art. 21(2): an export authorisation under Art. 12 or 17
  implies technical assistance necessary for installation, operation, maintenance or repair.
  Art. 21(5): refusal, annulment, suspension, modification, revocation.
* Art. 22(2): goods declared without authorisation are detained; disposed of if no application
  is made within six months of the detention or if the application is dismissed.
* Art. 23(1): notification of a dismissal or annulment not later than 30 days following the
  decision. Art. 23(2)-(3): consultation before granting an essentially identical transaction
  dismissed in the preceding three years; information of the grant. Art. 23(4): refusals based on
  a national prohibition under Art. 14(1) or 15(4) are not dismissals.
* Art. 24: delegated acts amending Annexes I to IX; urgency procedure for Annexes II, III, IV, V.
* Art. 25(2)-(3): the Commission may ask for supplementary information within three months of the
  receipt of a Member State request; it commences the procedure or gives reasons within 20 weeks
  of the receipt of the request or of the supplementary information.
* Art. 26(6): a refusal based on a national prohibition under Art. 14(1) (only) is not a refusal
  for the exchange of information and the annual reports.
* Art. 29(2): delegation for five years from 16 December 2016, report nine months before the end,
  tacit extension unless opposed three months before the end. Art. 29(6): two months for
  objections, extended by two months.
* Art. 30: delegated acts under the urgency procedure enter into force without delay and apply as
  long as no objection is expressed; on objection the Commission repeals them immediately.
* Art. 32(1): review by 31 July 2020 and every five years thereafter.
* Art. 34(2): Ceuta, Helgoland and Melilla are treated as part of the customs territory.
* Art. 35: Regulation (EC) No 1236/2005 is repealed.
* Art. 36: entry into force on the twentieth day following publication (31.1.2019), so
  20 February 2019.
* Annex II: 25 items in five headings (execution goods 1.1-1.4, restraints 2.1-2.11, portable
  devices 3.1-3.5, whips 4.1-4.3, chemical dispensers 5.1-5.2). Annex III: 17 items (restraints
  1.1-1.4, weapons 2.1-2.6, chemicals 3.1-3.7). Annex IV: Section 1, item 1.1, short and
  intermediate acting barbiturate anaesthetic agents (eight named, "including, but not limited
  to") and products containing them. Annex V: 22 territories and 54 countries. Annex VI: seven
  territories.
* Annex III 1.1 note 3: ordinary handcuffs measure 150 to 280 mm overall, at most 165 mm inside
  circumference at the last notch, at least 200 mm at the first notch, and are not modified.
  Annex III 1.2: individual cuffs over 165 mm at the last notch. Annex III 3.4: mixtures with at
  least 0.3 % by weight of PAVA or OC and a solvent. Annex III 3.6: calibre above 56 mm. Annex II
  3.3: lathis over 1 m long.
* Annex V Part 3(1)(a)-(h): conditions of the general authorisation; Part 3(2): notification of
  first use no later than 30 days after the first export; Part 3(3): registration acknowledged
  within ten working days of receipt.

## Corrections to the brief

* There are no Articles 4a or 4b in this codified Regulation: according to the correlation table
  (Annex XI), Arts. 4a and 4b of Regulation 1236/2005 became Arts. 5 (transit) and 6 (brokering). Brokering is Art. 6, training Art. 7, trade fairs Art. 8, advertising
  Art. 9, transit Arts. 5, 13 and 18.
* The general export authorisation is in Art. 20(1) and Annex V, not Art. 18 (which prohibits the
  transit of Annex IV goods with knowledge of the intended use).
* Validity is in Art. 21(1), not Art. 20: "one to three years" applies only to global
  authorisations (extension up to two years); other authorisations run three to twelve months
  (extension up to twelve months).
* The Regulation sets no Union time limit for decisions on applications (Art. 20(11) leaves it to
  national law or practice). The Union deadlines are those of Arts. 22(2), 23(1), 25, 29 and
  Annex V Part 3.
* The urgency procedure (Art. 30) concerns delegated acts amending Annexes II to V (Art. 24), not
  individual authorisations.

No judgment of the Court of Justice is linked to the act by CELLAR; none is cited.

Pending proposals were not checked against their text; none is modelled.

## Assumptions

* Qualitative assessments are Boolean inputs: the museum purpose (Arts. 3(2), 4(2), 5(2)), the
  trade-fair demonstration (Art. 8), "reasonable grounds" (Arts. 12(2), 17(2)), the adequacy of
  manufacturer-distributor arrangements and of compliance means, knowledge (Arts. 13, 18).
* Inadequate manufacturer-distributor arrangements (Arts. 12(3), 17(3) second subparagraph) and
  inadequate compliance means for a global authorisation (Arts. 12(4), 17(4)) lead to refusal;
  the text only says they are assessed or taken into consideration.
* A global authorisation to distributors is available only to a manufacturer of the goods of
  points 3.2 or 3.3 of Annex III or Section 1 of Annex IV (Art. 2(q)(2), (4)); an individual
  authorisation may name a distributor as consignee.
* Where an essentially identical transaction was dismissed by another Member State in the
  preceding three years and the authority would grant, it must consult first (Art. 23(2)). "In
  the preceding three years" is counted back from the receipt of the application with
  `addMonths` (36 months).
* Handcuffs that are not "ordinary handcuffs" fall within Annex III 1.1 (shackles).
* Periods of validity (Art. 21(1)) run in calendar months from the day of issue, without the
  Reg 1182/71 Art. 3(4) extension; the global range of one to three years is 12 to 36 months.
* Time limits for action (Arts. 22(2), 23(1), 25, 29(6), Annex V Part 3(2)) are computed with
  Reg 1182/71 (`periodEnd`), given the holidays of the authority concerned; the extended
  objection period of Art. 29(6) is four months from notification.
* Annex V Part 3(1)(g) and (h) are merged into one input: an agreement requiring prior
  authorisation for onward transfers (with the distributor or end-user for medicinal products,
  with the end-user for other goods).
* Art. 30: the act applies from its entry into force (an input) until the day before the
  notification of an objection.
* Training for a third-country person on Annex III or IV goods is treated as technical assistance
  (Art. 2(f) lists training among its forms), so it requires an authorisation under Arts. 15(1)(a)
  and 19(1)(a) with the same exceptions; Art. 7 (absolute prohibition) concerns Annex II only.
* Annex V Part 3(1)(e) and (f) are applied literally, whoever the consignee is: a manufacturer
  needs the distributor agreement and a non-manufacturer the signed end-user declaration.
* Arts. 12 and 17 have the same structure, so the decision does not depend on the regime; whether
  the goods are sensitive (points 3.2, 3.3 of Annex III or Section 1 of Annex IV) is an input of
  the application, which `Goods.sensitive` can supply.
-/

namespace EuLaw.Trade.AntiTorture

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Annex II: prohibited goods -/

/-- Annex II (as replaced by Delegated Regulation 2025/928): goods which have no practical use
    other than for capital punishment or torture or other cruel, inhuman or degrading treatment
    or punishment (Art. 3(1) second subparagraph). -/
inductive AnnexII where
  /-- Annex II 1.1: gallows, guillotines and blades for guillotines. -/
  | gallowsOrGuillotine
  /-- Annex II 1.2: electric chairs for executions. -/
  | electricChair
  /-- Annex II 1.3: airtight vaults for execution by lethal gas or substance. -/
  | lethalGasVault
  /-- Annex II 1.4: automatic drug injection systems for execution. -/
  | executionInjectionSystem
  /-- Annex II 2.1: electric shock devices worn on the body by a restrained individual. -/
  | wornShockDevice
  /-- Annex II 2.2: thumb-cuffs, finger-cuffs, thumbscrews and finger-screws. -/
  | thumbCuffs
  /-- Annex II 2.3: bar fetters and weighted leg restraints. -/
  | barFetters
  /-- Annex II 2.4: gang chains. -/
  | gangChains
  /-- Annex II 2.5: leg irons (non-adjustable). -/
  | legIrons
  /-- Annex II 2.6: cuffs designed to be anchored to a wall, floor or ceiling. -/
  | anchoredCuffs
  /-- Annex II 2.7: restraint chairs fitted with shackles or other devices. -/
  | restraintChair
  /-- Annex II 2.8: shackle boards and shackle beds. -/
  | shackleBoard
  /-- Annex II 2.9: cage beds. -/
  | cageBed
  /-- Annex II 2.10: net beds. -/
  | netBed
  /-- Annex II 2.11: hoods and blindfolds solely designed for law enforcement. -/
  | hoodOrBlindfold
  /-- Annex II 3.1: batons or truncheons with metal spikes. -/
  | spikedBaton
  /-- Annex II 3.2: weighted batons and weighted gloves. -/
  | weightedBaton
  /-- Annex II 3.3: lathis. -/
  | lathi
  /-- Annex II 3.4: shields with metal spikes. -/
  | spikedShield
  /-- Annex II 3.5: body armour with spikes or serrations. -/
  | spikedBodyArmour
  /-- Annex II 4.1: whips with multiple lashes or thongs. -/
  | multiLashWhip
  /-- Annex II 4.2: whips with barbs, hooks, spikes or wire. -/
  | barbedWhip
  /-- Annex II 4.3: sjamboks. -/
  | sjambok
  /-- Annex II 5.1: fixed indoor remote-controlled dissemination of incapacitating chemicals. -/
  | fixedChemicalDispenser
  /-- Annex II 5.2: equipment and projectiles dispensing injurious quantities of riot control
      agents from aerial platforms. -/
  | aerialRiotAgentDispenser
  deriving DecidableEq, Repr

/-- Annex II: the item number of each entry. -/
def AnnexII.item : AnnexII → String
  | .gallowsOrGuillotine => "1.1" | .electricChair => "1.2" | .lethalGasVault => "1.3"
  | .executionInjectionSystem => "1.4" | .wornShockDevice => "2.1" | .thumbCuffs => "2.2"
  | .barFetters => "2.3" | .gangChains => "2.4" | .legIrons => "2.5" | .anchoredCuffs => "2.6"
  | .restraintChair => "2.7" | .shackleBoard => "2.8" | .cageBed => "2.9" | .netBed => "2.10"
  | .hoodOrBlindfold => "2.11" | .spikedBaton => "3.1" | .weightedBaton => "3.2"
  | .lathi => "3.3" | .spikedShield => "3.4" | .spikedBodyArmour => "3.5"
  | .multiLashWhip => "4.1" | .barbedWhip => "4.2" | .sjambok => "4.3"
  | .fixedChemicalDispenser => "5.1" | .aerialRiotAgentDispenser => "5.2"

/-- Annex II: the heading (1 execution, 2 restraints, 3 portable devices, 4 whips, 5 chemical
    and projectile equipment). -/
def AnnexII.heading : AnnexII → Nat
  | .gallowsOrGuillotine | .electricChair | .lethalGasVault | .executionInjectionSystem => 1
  | .wornShockDevice | .thumbCuffs | .barFetters | .gangChains | .legIrons | .anchoredCuffs
  | .restraintChair | .shackleBoard | .cageBed | .netBed | .hoodOrBlindfold => 2
  | .spikedBaton | .weightedBaton | .lathi | .spikedShield | .spikedBodyArmour => 3
  | .multiLashWhip | .barbedWhip | .sjambok => 4
  | .fixedChemicalDispenser | .aerialRiotAgentDispenser => 5

/-- Annex II: all entries, in the order of the Annex. -/
def AnnexII.all : List AnnexII :=
  [.gallowsOrGuillotine, .electricChair, .lethalGasVault, .executionInjectionSystem,
   .wornShockDevice, .thumbCuffs, .barFetters, .gangChains, .legIrons, .anchoredCuffs,
   .restraintChair, .shackleBoard, .cageBed, .netBed, .hoodOrBlindfold, .spikedBaton,
   .weightedBaton, .lathi, .spikedShield, .spikedBodyArmour, .multiLashWhip, .barbedWhip,
   .sjambok, .fixedChemicalDispenser, .aerialRiotAgentDispenser]

/-- Annex II: 25 entries. -/
theorem AnnexII.all_length : AnnexII.all.length = 25 := rfl

/-- Annex II: the list is complete. -/
theorem AnnexII.mem_all (g : AnnexII) : g ∈ AnnexII.all := by cases g <;> decide

/-- Annex II note 1: items 1.3 and 1.4 do not cover medical-technical goods. -/
def AnnexII.coversMedicalTechnical : AnnexII → Bool
  | .lethalGasVault | .executionInjectionSystem => false
  | _ => true

/-! ## Annex III: goods requiring authorisation (torture) -/

/-- Annex III (as replaced by Delegated Regulation 2025/928): goods that could be used for
    torture or other cruel, inhuman or degrading treatment or punishment (Art. 11(1)). -/
inductive AnnexIII where
  /-- Annex III 1.1: shackles (not ordinary handcuffs). -/
  | shackles
  /-- Annex III 1.2: individual cuffs or rings over 165 mm at the last notch. -/
  | individualCuffs
  /-- Annex III 1.3: leg cuffs (adjustable). -/
  | legCuffs
  /-- Annex III 1.4: spit hoods. -/
  | spitHoods
  /-- Annex III 2.1: portable electric discharge weapons targeting one individual. -/
  | portableShockWeapon
  /-- Annex III 2.2: kits for assembling such weapons. -/
  | shockWeaponKit
  /-- Annex III 2.3: fixed or mountable wide-area electric discharge weapons. -/
  | wideAreaShockWeapon
  /-- Annex III 2.4: single shot kinetic impact projectile launchers and projectiles. -/
  | kipLauncher
  /-- Annex III 2.5: launchers and dissemination devices including multiple barrel launchers. -/
  | multiLauncher
  /-- Annex III 2.6: ammunition containing multiple kinetic impact projectiles. -/
  | multiKipAmmunition
  /-- Annex III 3.1: portable chemical incapacitating weapons. -/
  | portableChemicalWeapon
  /-- Annex III 3.2: pelargonic acid vanillylamide (PAVA), CAS RN 2444-46-4. -/
  | pava
  /-- Annex III 3.3: oleoresin capsicum (OC), CAS RN 8023-77-6. -/
  | oc
  /-- Annex III 3.4: mixtures with at least 0.3 % by weight of PAVA or OC and a solvent. -/
  | pavaOcMixture
  /-- Annex III 3.5: fixed or mountable wide-area chemical dissemination (including water
      cannons). -/
  | wideAreaChemicalEquipment
  /-- Annex III 3.6: large calibre projectiles containing riot control agents. -/
  | largeCalibreRiotProjectile
  /-- Annex III 3.7: malodorant chemical mixtures for riot control. -/
  | malodorant
  deriving DecidableEq, Repr

/-- Annex III: the item number of each entry. -/
def AnnexIII.item : AnnexIII → String
  | .shackles => "1.1" | .individualCuffs => "1.2" | .legCuffs => "1.3" | .spitHoods => "1.4"
  | .portableShockWeapon => "2.1" | .shockWeaponKit => "2.2" | .wideAreaShockWeapon => "2.3"
  | .kipLauncher => "2.4" | .multiLauncher => "2.5" | .multiKipAmmunition => "2.6"
  | .portableChemicalWeapon => "3.1" | .pava => "3.2" | .oc => "3.3" | .pavaOcMixture => "3.4"
  | .wideAreaChemicalEquipment => "3.5" | .largeCalibreRiotProjectile => "3.6"
  | .malodorant => "3.7"

/-- Annex III: all entries, in the order of the Annex. -/
def AnnexIII.all : List AnnexIII :=
  [.shackles, .individualCuffs, .legCuffs, .spitHoods, .portableShockWeapon, .shockWeaponKit,
   .wideAreaShockWeapon, .kipLauncher, .multiLauncher, .multiKipAmmunition,
   .portableChemicalWeapon, .pava, .oc, .pavaOcMixture, .wideAreaChemicalEquipment,
   .largeCalibreRiotProjectile, .malodorant]

/-- Annex III: 17 entries. -/
theorem AnnexIII.all_length : AnnexIII.all.length = 17 := rfl

/-- Annex III: the list is complete. -/
theorem AnnexIII.mem_all (g : AnnexIII) : g ∈ AnnexIII.all := by cases g <;> decide

/-- Art. 2(q)(2), 2(r), 12(3), 20(9): points 3.2 and 3.3 of Annex III (PAVA and OC), the goods
    for which distributors and manufacturer arrangements matter. -/
def AnnexIII.isPavaOrOc : AnnexIII → Bool
  | .pava | .oc => true
  | _ => false

/-! ## Annex IV: goods requiring authorisation (capital punishment) -/

/-- Annex IV 1.1: short and intermediate acting barbiturate anaesthetic agents. -/
inductive Barbiturate where
  /-- (a) amobarbital. -/
  | amobarbital
  /-- (b) amobarbital sodium salt. -/
  | amobarbitalSodium
  /-- (c) pentobarbital. -/
  | pentobarbital
  /-- (d) pentobarbital sodium salt. -/
  | pentobarbitalSodium
  /-- (e) secobarbital. -/
  | secobarbital
  /-- (f) secobarbital sodium salt. -/
  | secobarbitalSodium
  /-- (g) thiopental. -/
  | thiopental
  /-- (h) thiopental sodium salt (thiopentone sodium). -/
  | thiopentalSodium
  /-- Another short or intermediate acting barbiturate anaesthetic agent ("including, but not
      limited to"). -/
  | otherShortOrIntermediate
  deriving DecidableEq, Repr

/-- Annex IV 1.1: CAS registry numbers of the named agents. -/
def Barbiturate.casRN : Barbiturate → Option String
  | .amobarbital => some "57-43-2" | .amobarbitalSodium => some "64-43-7"
  | .pentobarbital => some "76-74-4" | .pentobarbitalSodium => some "57-33-0"
  | .secobarbital => some "76-73-3" | .secobarbitalSodium => some "309-43-3"
  | .thiopental => some "76-75-5" | .thiopentalSodium => some "71-73-8"
  | .otherShortOrIntermediate => none

/-- Annex IV, Section 1 (the only section): products which could be used for execution by lethal
    injection (Art. 16(1)). -/
inductive AnnexIV where
  /-- Annex IV 1.1: the agent itself. -/
  | agent (b : Barbiturate)
  /-- Annex IV 1.1 note: a product containing one of the agents. -/
  | productContaining (b : Barbiturate)
  deriving DecidableEq, Repr

/-- Annex IV: every entry belongs to Section 1 (Art. 2(q)(2), 17(3), 20(9)). -/
def AnnexIV.inSection1 : AnnexIV → Bool := fun _ => true

/-! ## Goods -/

/-- Arts. 3, 11 and 16: the list on which goods appear, if any. -/
inductive Goods where
  /-- Annex II. -/
  | annexII (g : AnnexII)
  /-- Annex III. -/
  | annexIII (g : AnnexIII)
  /-- Annex IV. -/
  | annexIV (g : AnnexIV)
  /-- Not listed: outside this Regulation. -/
  | notListed
  deriving DecidableEq, Repr

/-- Arts. 2(q), 12(3), 17(3), 20(9): points 3.2 or 3.3 of Annex III or Section 1 of Annex IV. -/
def Goods.sensitive : Goods → Bool
  | .annexIII g => g.isPavaOrOc
  | .annexIV g => g.inSection1
  | _ => false

/-- Art. 16 and Annex V Part 1: goods listed in Annex IV. -/
def Goods.isAnnexIV : Goods → Bool
  | .annexIV _ => true
  | _ => false

/-! ## Classification rules of the Annexes -/

/-- Annex III 1.1 note 3 and Art. 14(2): measurements of a pair of handcuffs, in millimetres. -/
structure Handcuffs where
  /-- Overall dimension including chain, outer edge to outer edge, both cuffs locked. -/
  overallMm : Nat
  /-- Largest inside circumference of a cuff with the ratchet at the last notch. -/
  maxInsideLastNotchMm : Nat
  /-- Smallest inside circumference of a cuff with the ratchet at the first notch. -/
  minInsideFirstNotchMm : Nat
  /-- Modified to cause physical pain or suffering. -/
  modified : Bool
  deriving DecidableEq, Repr

/-- Annex III 1.1 note 3: ordinary handcuffs (150 to 280 mm overall, at most 165 mm at the last
    notch, at least 200 mm at the first notch, not modified). -/
def Handcuffs.ordinary (h : Handcuffs) : Bool :=
  decide (150 ≤ h.overallMm) && decide (h.overallMm ≤ 280) &&
    decide (h.maxInsideLastNotchMm ≤ 165) && decide (200 ≤ h.minInsideFirstNotchMm) && !h.modified

/-- Annex III 1.1: ordinary handcuffs are not controlled; other handcuffs are shackles. -/
def Handcuffs.classify (h : Handcuffs) : Goods :=
  if h.ordinary then .notListed else .annexIII .shackles

/-- Art. 14(2): a Member State may impose an authorisation requirement on handcuffs whose overall
    dimension exceeds 240 mm when locked. -/
def Handcuffs.nationalAuthorisationPossible (h : Handcuffs) : Bool := decide (240 < h.overallMm)

/-- Annex III 1.1 note 3: handcuffs longer than 280 mm overall are never ordinary. -/
theorem Handcuffs.long_not_ordinary (h : Handcuffs) (hl : 280 < h.overallMm) :
    h.classify = .annexIII .shackles := by
  have : h.ordinary = false := by
    simp only [Handcuffs.ordinary, Bool.and_eq_false_iff, decide_eq_false_iff_not]
    left; left; left; right; omega
  simp [Handcuffs.classify, this]

/-- Art. 14(2) and Annex III 1.1: the national option reaches ordinary handcuffs that the Union
    list does not control (overall 241 to 280 mm). -/
theorem Handcuffs.art14_2_beyond_annexIII :
    ∃ h : Handcuffs, h.classify = .notListed ∧ h.nationalAuthorisationPossible = true :=
  ⟨⟨260, 160, 210, false⟩, by decide⟩

/-- Annex III 1.2: an individual cuff or ring with a locking mechanism is controlled if its
    inside circumference exceeds 165 mm at the last notch. -/
def individualCuff (insideLastNotchMm : Nat) : Goods :=
  if 165 < insideLastNotchMm then .annexIII .individualCuffs else .notListed

/-- Annex II 2.3, 2.5 and Annex III 1.3: kinds of leg restraint. -/
inductive LegRestraint where
  /-- Annex II 2.3: shackles or ankle rings linked by a rigid bar. -/
  | barFetter
  /-- Annex II 2.3: weighted leg restraints. -/
  | weighted
  /-- Annex II 2.5: non-adjustable metal rings fixed around the ankles. -/
  | nonAdjustableRings
  /-- Annex III 1.3: adjustable leg cuffs linked by a chain. -/
  | adjustableCuffs
  deriving DecidableEq, Repr

/-- Annex II 2.3, 2.5 and Annex III 1.3 note 2: the classification of leg restraints. -/
def LegRestraint.classify : LegRestraint → Goods
  | .barFetter | .weighted => .annexII .barFetters
  | .nonAdjustableRings => .annexII .legIrons
  | .adjustableCuffs => .annexIII .legCuffs

/-- Annex II 2.7, 2.8 notes: how a chair, board or bed is fitted. -/
inductive Fitting where
  /-- Fitted with shackles or other restraining devices. -/
  | shackles
  /-- Fitted only with straps or belts. -/
  | strapsOrBeltsOnly
  deriving DecidableEq, Repr

/-- Annex II 2.7 and 2.8: restraint chairs and shackle boards or beds are prohibited, but not
    those only fitted with straps or belts. -/
def restraintFurniture (isChair : Bool) : Fitting → Goods
  | .shackles => if isChair then .annexII .restraintChair else .annexII .shackleBoard
  | .strapsOrBeltsOnly => .notListed

/-- Annex II 2.1 and Annex III 2.1 to 2.3: kinds of electric shock device. -/
inductive ShockDevice where
  /-- Annex II 2.1: worn on the body by a restrained individual. -/
  | wornByRestrained
  /-- Annex III 2.1: portable, targets one individual; Note 2: not controlled when accompanying
      its user for personal protection. -/
  | portable (personalProtection : Bool)
  /-- Annex III 2.2: kit with all essential components. -/
  | kit
  /-- Annex III 2.3: fixed or mountable, wide area, multiple individuals. -/
  | wideArea
  deriving DecidableEq, Repr

/-- Annex II 2.1 and Annex III 2.1 to 2.3: the classification of electric shock devices. -/
def ShockDevice.classify : ShockDevice → Goods
  | .wornByRestrained => .annexII .wornShockDevice
  | .portable true => .notListed
  | .portable false => .annexIII .portableShockWeapon
  | .kit => .annexIII .shockWeaponKit
  | .wideArea => .annexIII .wideAreaShockWeapon

/-- Annex III 3.4: a mixture containing PAVA or OC. -/
structure CapsaicinoidMixture where
  /-- Content of PAVA or OC by weight, in basis points. -/
  pavaOrOcBp : Nat
  /-- Contains a solvent (such as ethanol, 1-propanol or hexane). -/
  withSolvent : Bool
  /-- A sauce, soup, condiment or seasoning (Annex III 3.4 note 1). -/
  foodPreparation : Bool
  /-- PAVA or OC is the only constituent flavour. -/
  onlyFlavour : Bool
  /-- A medicinal product with a Union marketing authorisation (Annex III 3.4 note 2). -/
  authorisedMedicinal : Bool
  deriving DecidableEq, Repr

/-- Annex III 3.4: controlled if at least 0.3 % (30 basis points) by weight of PAVA or OC with a
    solvent, unless excluded by note 1 (food where PAVA or OC is not the only flavour) or note 2
    (authorised medicinal products). -/
def CapsaicinoidMixture.controlled (m : CapsaicinoidMixture) : Bool :=
  decide (30 ≤ m.pavaOrOcBp) && m.withSolvent && !(m.foodPreparation && !m.onlyFlavour) &&
    !m.authorisedMedicinal

/-- Annex III 3.4: a stronger mixture of a controlled kind is also controlled. -/
theorem CapsaicinoidMixture.controlled_mono (m : CapsaicinoidMixture) (n : Nat)
    (hn : m.pavaOrOcBp ≤ n) (h : m.controlled = true) :
    ({ m with pavaOrOcBp := n } : CapsaicinoidMixture).controlled = true := by
  simp only [CapsaicinoidMixture.controlled, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨⟨⟨by omega, h.1.1.2⟩, h.1.2⟩, h.2⟩

/-- Annex III 3.6 note: projectiles containing riot control agents with a calibre above 56 mm. -/
def largeCalibre (calibreMm : Nat) : Bool := decide (56 < calibreMm)

/-- Annex II 3.3: lathis are long flexible batons over 1 m long. -/
def isLathi (flexible : Bool) (lengthMm : Nat) : Bool := flexible && decide (1000 < lengthMm)

/-! ## Definitions (Art. 2) -/

/-- Art. 2(k): a service concerning relevant goods. -/
structure Service where
  /-- The goods are in, or the transaction is from, a third country. -/
  fromThirdCountry : Bool
  /-- The transfer or supply is to another third country. -/
  toThirdCountry : Bool
  /-- Negotiation or arrangement of the transaction, or selling or buying the goods. -/
  negotiationOrSale : Bool
  /-- Only ancillary services (transport, financial services, insurance, general advertising). -/
  onlyAncillary : Bool
  deriving DecidableEq, Repr

/-- Art. 2(k): brokering services; the sole provision of ancillary services is excluded. -/
def Service.isBrokering (s : Service) : Bool :=
  s.fromThirdCountry && s.toThirdCountry && s.negotiationOrSale && !s.onlyAncillary

/-- Art. 2(l), (m): the connecting factors of a broker or a supplier of technical assistance. -/
structure Operator where
  /-- Resident or established in a Member State. -/
  residentInMemberState : Bool
  /-- A natural person with the nationality of a Member State. -/
  nationalOfMemberState : Bool
  /-- A legal person incorporated or constituted under the law of a Member State. -/
  incorporatedInMemberState : Bool
  /-- Supplies the services from within the Union. -/
  fromWithinUnion : Bool
  deriving DecidableEq, Repr

/-- Art. 2(l), (m): a broker or supplier of technical assistance under this Regulation. -/
def Operator.covered (o : Operator) : Bool :=
  o.fromWithinUnion &&
    (o.residentInMemberState || o.nationalOfMemberState || o.incorporatedInMemberState)

/-- Art. 2(l), (m): services supplied from outside the Union are not covered. -/
theorem Operator.outside_not_covered (o : Operator) (h : o.fromWithinUnion = false) :
    o.covered = false := by simp [Operator.covered, h]

/-- Art. 2(s): transit is transport of non-Union goods through the customs territory with a
    destination outside it. -/
def isTransit (nonUnionGoods destinationOutside : Bool) : Bool := nonUnionGoods && destinationOutside

/-! ## The prohibitions and authorisation requirements (Arts. 3 to 19) -/

/-- Arts. 3 to 9, 11, 13, 15, 16, 18, 19: the regulated activities. -/
inductive Activity where
  /-- Art. 2(d): export. -/
  | exporting
  /-- Art. 2(e): import. -/
  | importing
  /-- Art. 2(s): transit. -/
  | transiting
  /-- Arts. 3(1), 15(1)(a), 19(1)(a): supply of technical assistance to a third country. -/
  | supplyTechnicalAssistance
  /-- Art. 4(1): acceptance in the Union of technical assistance from a third country. -/
  | acceptTechnicalAssistance
  /-- Arts. 6, 15(1)(b), 19(1)(b): brokering services. -/
  | brokering
  /-- Art. 7: training on the use of the goods. -/
  | training
  /-- Art. 8: display or offer for sale at an exhibition or fair in the Union. -/
  | tradeFair
  /-- Art. 9: advertising with third-country persons. -/
  | advertising
  deriving DecidableEq, Repr

/-- Arts. 3 to 19: the result for an activity. -/
inductive Outcome where
  /-- Not controlled by this Regulation. -/
  | notControlled
  /-- Prohibited. -/
  | prohibited
  /-- Arts. 3(2), 4(2), 5(2): prohibited unless an individual authorisation is granted for
      museum display. -/
  | museumAuthorisationRequired
  /-- Arts. 11, 15, 16, 19: an authorisation is required. -/
  | authorisationRequired
  deriving DecidableEq, Repr

/-- Art. 11(2) and Annex VI: territories of Member States outside the customs territory. -/
inductive AnnexVI where
  /-- Denmark: Greenland. -/
  | greenland
  /-- France: New Caledonia and Dependencies. -/
  | newCaledonia
  /-- France: French Polynesia. -/
  | frenchPolynesia
  /-- France: French Southern and Antarctic Territories. -/
  | frenchSouthernAntarctic
  /-- France: Wallis and Futuna Islands. -/
  | wallisFutuna
  /-- France: St Pierre and Miquelon. -/
  | saintPierreMiquelon
  /-- Germany: Büsingen. -/
  | busingen
  deriving DecidableEq, Repr

/-- Annex VI: all seven territories. -/
def AnnexVI.all : List AnnexVI :=
  [.greenland, .newCaledonia, .frenchPolynesia, .frenchSouthernAntarctic, .wallisFutuna,
   .saintPierreMiquelon, .busingen]

/-- Annex VI: seven territories. -/
theorem AnnexVI.all_length : AnnexVI.all.length = 7 := rfl

/-- Arts. 3 to 19: the facts on which the outcome depends (qualitative ones are inputs). -/
structure Facts where
  /-- Arts. 3(2), 4(2), 5(2): demonstrated exclusive public display in a museum in view of
      historic significance. -/
  museumDisplay : Bool
  /-- Art. 8: demonstrated that the display is neither instrumental in nor promotes sale or supply
      to a third country. -/
  fairNotInstrumental : Bool
  /-- Arts. 11(1), 16(1): the goods only pass through the customs territory (external transit,
      free-zone storage of non-Union goods). -/
  onlyPassingThrough : Bool
  /-- Art. 11(2): the destination, if it is an Annex VI territory. -/
  annexVIDestination : Option AnnexVI
  /-- Art. 11(2): used by law enforcement in both the territory and the metropolitan part. -/
  lawEnforcementBoth : Bool
  /-- Art. 11(3): used by Member State personnel in an EU or UN peace-keeping or crisis
      management operation or a defence agreement operation. -/
  memberStateOperation : Bool
  /-- Arts. 13, 18: the person knows that part of the shipment is intended for torture or
      ill-treatment (Annex III) or capital punishment (Annex IV) in a third country. -/
  knowsIntendedUse : Bool
  /-- Art. 15(3)(a): technical assistance to Member State law enforcement or personnel under
      Art. 11(3). -/
  toMemberStateLawEnforcement : Bool
  /-- Arts. 15(3)(b), 19(3)(a): information in the public domain. -/
  publicDomain : Bool
  /-- Arts. 15(3)(c), 19(3)(b): the minimum necessary for installation, operation, maintenance or
      repair of goods whose export was authorised. -/
  minimumForAuthorisedGoods : Bool
  deriving DecidableEq, Repr

/-- Arts. 3 to 19: facts with no exception and no derogation. -/
def Facts.base : Facts :=
  { museumDisplay := false, fairNotInstrumental := false, onlyPassingThrough := false,
    annexVIDestination := none, lawEnforcementBoth := false, memberStateOperation := false,
    knowsIntendedUse := false, toMemberStateLawEnforcement := false, publicDomain := false,
    minimumForAuthorisedGoods := false }

/-- Arts. 3 to 9: the rules for Annex II goods. -/
def annexIIRule (a : Activity) (f : Facts) : Outcome :=
  match a with
  | .exporting | .importing | .transiting | .supplyTechnicalAssistance
  | .acceptTechnicalAssistance =>
      if f.museumDisplay then .museumAuthorisationRequired else .prohibited
  | .brokering | .training | .advertising => .prohibited
  | .tradeFair => if f.fairNotInstrumental then .notControlled else .prohibited

/-- Art. 11(2): the exception for Annex VI territories. -/
def Facts.annexVIException (f : Facts) : Bool := f.annexVIDestination.isSome && f.lawEnforcementBoth

/-- Arts. 11, 13 and 15: the rules for Annex III goods (training as technical assistance,
    Art. 2(f)). -/
def annexIIIRule (a : Activity) (f : Facts) : Outcome :=
  match a with
  | .exporting =>
      if f.onlyPassingThrough || f.annexVIException || f.memberStateOperation then .notControlled
      else .authorisationRequired
  | .transiting => if f.knowsIntendedUse then .prohibited else .notControlled
  | .supplyTechnicalAssistance | .training =>
      if f.toMemberStateLawEnforcement || f.publicDomain || f.minimumForAuthorisedGoods then
        .notControlled
      else .authorisationRequired
  | .brokering => .authorisationRequired
  | _ => .notControlled

/-- Arts. 16, 18 and 19: the rules for Annex IV goods (training as technical assistance,
    Art. 2(f)). -/
def annexIVRule (a : Activity) (f : Facts) : Outcome :=
  match a with
  | .exporting => if f.onlyPassingThrough then .notControlled else .authorisationRequired
  | .transiting => if f.knowsIntendedUse then .prohibited else .notControlled
  | .supplyTechnicalAssistance | .training =>
      if f.publicDomain || f.minimumForAuthorisedGoods then .notControlled
      else .authorisationRequired
  | .brokering => .authorisationRequired
  | _ => .notControlled

/-- Arts. 3 to 19: the outcome for goods, activity and facts. -/
def outcome : Goods → Activity → Facts → Outcome
  | .annexII _, a, f => annexIIRule a f
  | .annexIII _, a, f => annexIIIRule a f
  | .annexIV _, a, f => annexIVRule a f
  | .notListed, _, _ => .notControlled

/-- Arts. 6, 7, 9: brokering, training and advertising for Annex II goods are prohibited
    whatever the facts (no museum derogation). -/
theorem annexII_absolute (g : AnnexII) (f : Facts) :
    outcome (.annexII g) .brokering f = .prohibited ∧
      outcome (.annexII g) .training f = .prohibited ∧
      outcome (.annexII g) .advertising f = .prohibited := ⟨rfl, rfl, rfl⟩

/-- Arts. 3 to 7 and 9: apart from trade fairs (Art. 8), an Annex II activity escapes the
    prohibition only through the museum derogation. -/
theorem annexII_needs_museum (g : AnnexII) (a : Activity) (f : Facts)
    (ha : a ≠ .tradeFair) (h : outcome (.annexII g) a f ≠ .prohibited) :
    f.museumDisplay = true := by
  cases a <;> cases hm : f.museumDisplay <;> simp_all [outcome, annexIIRule]

/-- Arts. 3(1), 4(1), 5(1): without the museum purpose, export, import and transit of Annex II
    goods are prohibited. -/
theorem annexII_trade_prohibited (g : AnnexII) (f : Facts) (h : f.museumDisplay = false) :
    outcome (.annexII g) .exporting f = .prohibited ∧
      outcome (.annexII g) .importing f = .prohibited ∧
      outcome (.annexII g) .transiting f = .prohibited := by
  simp [outcome, annexIIRule, h]

/-- Art. 1: goods on no list are not controlled by this Regulation. -/
theorem notListed_free (a : Activity) (f : Facts) : outcome .notListed a f = .notControlled := rfl

/-- Arts. 11 and 16: export of Annex III or IV goods is never prohibited outright; at most an
    authorisation is required. -/
theorem export_not_prohibited (g : Goods) (f : Facts) (hg : g.isAnnexIV = true ∨
    ∃ x, g = .annexIII x) : outcome g .exporting f ≠ .prohibited := by
  rcases hg with hg | ⟨x, rfl⟩
  · cases g with
    | annexIV _ =>
      simp only [outcome, annexIVRule]; split <;> simp
    | _ => simp [Goods.isAnnexIV] at hg
  · simp only [outcome, annexIIIRule]; split <;> simp

/-- Arts. 11(3) and 16: the peace-keeping exception exists for Annex III but not for Annex IV
    goods (counterexample to uniform treatment). -/
theorem peacekeeping_only_annexIII :
    outcome (.annexIII .portableShockWeapon) .exporting
        { Facts.base with memberStateOperation := true } = .notControlled ∧
      outcome (.annexIV (.agent .pentobarbital)) .exporting
        { Facts.base with memberStateOperation := true } = .authorisationRequired := ⟨rfl, rfl⟩

/-- Arts. 15(3)(a) and 19(3): technical assistance to Member State law enforcement is exempt
    for Annex III goods but still requires an authorisation for Annex IV goods. -/
theorem lawEnforcement_TA_only_annexIII :
    outcome (.annexIII .pava) .supplyTechnicalAssistance
        { Facts.base with toMemberStateLawEnforcement := true } = .notControlled ∧
      outcome (.annexIV (.agent .thiopental)) .supplyTechnicalAssistance
        { Facts.base with toMemberStateLawEnforcement := true } = .authorisationRequired :=
  ⟨rfl, rfl⟩

/-- Arts. 13 and 18: transit of Annex III or IV goods is prohibited exactly when the person
    knows of the intended use. -/
theorem transit_iff_knowledge (f : Facts) :
    (∀ g, outcome (.annexIII g) .transiting f = .prohibited ↔ f.knowsIntendedUse = true) ∧
      (∀ g, outcome (.annexIV g) .transiting f = .prohibited ↔ f.knowsIntendedUse = true) := by
  constructor <;> intro g <;> cases h : f.knowsIntendedUse <;>
    simp [outcome, annexIIIRule, annexIVRule, h]

/-- Arts. 11 and 16: this Regulation sets no import control for Annex III or IV goods (national
    prohibitions under Art. 14(1) aside). -/
theorem import_annexIII_IV_free (f : Facts) (g3 : AnnexIII) (g4 : AnnexIV) :
    outcome (.annexIII g3) .importing f = .notControlled ∧
      outcome (.annexIV g4) .importing f = .notControlled := ⟨rfl, rfl⟩

/-! ## National measures (Arts. 10, 14, 15(4)) -/

/-- Arts. 14(1) and 15(4): leg irons, gang chains and portable electric shock devices, for which
    national prohibitions are allowed. -/
def nationalProhibitionAllowed : Goods → Bool
  | .annexII .legIrons | .annexII .gangChains | .annexIII .portableShockWeapon => true
  | _ => false

/-- Arts. 10(2), 14(3): a national measure is notified before it enters into force. -/
def notifiedInTime (notified entryIntoForce : Date) : Bool := decide (notified < entryIntoForce)

/-! ## Decisions on applications (Arts. 12, 15(2), 17, 19(2), 23(2)) -/

/-- Arts. 12 and 17: the regime under which the application is decided (Chapters III and IV). -/
inductive Regime where
  /-- Annex III: Art. 12. -/
  | torture
  /-- Annex IV: Art. 17. -/
  | capitalPunishment
  deriving DecidableEq, Repr

/-- Art. 2(p), (q), Art. 20(2): individual or global authorisation. -/
inductive AuthKind where
  /-- Art. 2(p): individual authorisation. -/
  | individual
  /-- Art. 2(q): global authorisation. -/
  | global
  deriving DecidableEq, Repr

/-- Art. 2(q): whether an authorisation is global. -/
def AuthKind.isGlobal : AuthKind → Bool
  | .global => true
  | .individual => false

/-- Arts. 2(q), 12(3), 17(3): to whom the goods are exported. -/
inductive Recipient where
  /-- An end-user. -/
  | endUser
  /-- A distributor (Art. 2(r)). -/
  | distributor
  deriving DecidableEq, Repr

/-- Art. 2(r): whether the recipient is a distributor. -/
def Recipient.isDistributor : Recipient → Bool
  | .distributor => true
  | .endUser => false

/-- Arts. 12, 15(2), 17, 19(2): an application for an export or brokering authorisation. -/
structure Application where
  /-- Art. 12 (Annex III) or Art. 17 (Annex IV); recorded only, as both articles have the same
      structure. -/
  regime : Regime
  /-- Individual or global. -/
  kind : AuthKind
  /-- End-user or distributor. -/
  recipient : Recipient
  /-- Points 3.2 or 3.3 of Annex III or Section 1 of Annex IV. -/
  sensitiveGoods : Bool
  /-- The applicant is the manufacturer of the goods. -/
  manufacturer : Bool
  /-- Arts. 12(2), 17(2): reasonable grounds to believe that the goods might be used for torture
      or ill-treatment, or for capital punishment, in a third country. -/
  reasonableGrounds : Bool
  /-- Arts. 12(3), 17(3) third subparagraph: an end-use statement signed by the end-user. -/
  endUseStatement : Bool
  /-- Arts. 12(3), 17(3) third subparagraph: the exporter demonstrated the end-user and the use. -/
  sufficientEndUseInfo : Bool
  /-- Arts. 12(3), 17(3) second subparagraph: adequate manufacturer-distributor arrangements. -/
  arrangementsAdequate : Bool
  /-- Arts. 12(4), 17(4): proportionate and adequate compliance means (global authorisations). -/
  complianceMeansAdequate : Bool
  /-- Arts. 12(1), 17(1), 23(2): an essentially identical application dismissed by another
      Member State in the preceding three years. -/
  priorIdenticalDismissal : Bool
  /-- Art. 23(2): the authority that dismissed it has been consulted. -/
  consulted : Bool
  deriving DecidableEq, Repr

/-- Arts. 12, 17, 2(q): reasons for refusal, in the order they are checked. -/
inductive Refusal where
  /-- Arts. 12(2), 17(2). -/
  | reasonableGrounds
  /-- Arts. 12(3), 17(3) third subparagraph: deemed reasonable grounds. -/
  | deemedGrounds
  /-- Art. 2(q)(2), (4): global authorisation to distributors only for manufacturers of the
      sensitive goods. -/
  | globalDistributorNotEligible
  /-- Arts. 12(3), 17(3) second subparagraph (assumption): inadequate arrangements. -/
  | inadequateArrangements
  /-- Arts. 12(4), 17(4) (assumption): inadequate compliance means for a global authorisation. -/
  | inadequateComplianceMeans
  deriving DecidableEq, Repr

/-- Arts. 12, 17, 23(2): the decision. -/
inductive Decision where
  /-- Refusal, with the first reason. -/
  | refuse (r : Refusal)
  /-- Art. 23(2): the authority must consult before granting. -/
  | consultFirst
  /-- Grant. -/
  | grant
  deriving DecidableEq, Repr

/-- Arts. 12(3), 17(3) third subparagraph: the authority is deemed to have reasonable grounds
    when sensitive goods go to an end-user without an end-use statement and the exporter fails to
    provide sufficient information. -/
def deemedGrounds (a : Application) : Bool :=
  a.sensitiveGoods && !a.recipient.isDistributor && !a.endUseStatement && !a.sufficientEndUseInfo

/-- Arts. 12, 17, 2(q): the checks, each with its reason for refusal. -/
def checks (a : Application) : List (Bool × Refusal) :=
  [ (!a.reasonableGrounds, .reasonableGrounds),
    (!deemedGrounds a, .deemedGrounds),
    (!(a.kind.isGlobal && a.recipient.isDistributor) || (a.manufacturer && a.sensitiveGoods),
      .globalDistributorNotEligible),
    (!(a.recipient.isDistributor && a.manufacturer && a.sensitiveGoods) || a.arrangementsAdequate,
      .inadequateArrangements),
    (!a.kind.isGlobal || a.complianceMeansAdequate, .inadequateComplianceMeans) ]

/-- Helper for Arts. 12 and 17: the first failed check. -/
def firstFailure (l : List (Bool × Refusal)) : Option Refusal :=
  (l.find? (fun c => !c.1)).map (·.2)

/-- Arts. 12, 17 and 23(2): the decision on an application. -/
def decision (a : Application) : Decision :=
  match firstFailure (checks a) with
  | some r => .refuse r
  | none => if a.priorIdenticalDismissal && !a.consulted then .consultFirst else .grant

/-- Arts. 12(2), 17(2): reasonable grounds always lead to refusal. -/
theorem reasonableGrounds_refused (a : Application) (h : a.reasonableGrounds = true) :
    decision a = .refuse .reasonableGrounds := by
  simp [decision, checks, firstFailure, h]

/-- Arts. 12(3), 17(3): deemed grounds lead to refusal. -/
theorem deemedGrounds_refused (a : Application) (h1 : a.reasonableGrounds = false)
    (h2 : deemedGrounds a = true) : decision a = .refuse .deemedGrounds := by
  simp [decision, checks, firstFailure, h1, h2]

/-- Arts. 12 and 17: a granted authorisation implies neither actual nor deemed grounds. -/
theorem grant_no_grounds (a : Application) (h : decision a = .grant) :
    a.reasonableGrounds = false ∧ deemedGrounds a = false := by
  cases hr : a.reasonableGrounds
  · cases hd : deemedGrounds a
    · exact ⟨rfl, rfl⟩
    · rw [deemedGrounds_refused a hr hd] at h; simp at h
  · rw [reasonableGrounds_refused a hr] at h; simp at h

/-- Arts. 12(3), 17(3): an end-use statement removes the deemed grounds. -/
theorem statement_removes_deemed (a : Application) (h : a.endUseStatement = true) :
    deemedGrounds a = false := by simp [deemedGrounds, h]

/-- Art. 23(2): when all checks pass but an essentially identical application was dismissed and
    no consultation took place, the authority must consult first. -/
theorem consult_needed (a : Application) (hf : firstFailure (checks a) = none)
    (hp : a.priorIdenticalDismissal = true) (hc : a.consulted = false) :
    decision a = .consultFirst := by
  simp [decision, hf, hp, hc]

/-- Art. 23(2): consultation never turns a refusal into a grant. -/
theorem consult_no_override (a : Application) (r : Refusal) (h : decision a = .refuse r) :
    decision { a with consulted := true } = .refuse r := by
  have hc : checks { a with consulted := true } = checks a := rfl
  cases hf : firstFailure (checks a) with
  | none =>
    simp only [decision, hf] at h
    split at h <;> simp at h
  | some r' =>
    simp only [decision, hf] at h
    simp only [decision, hc, hf]
    exact h

/-! ## Types of authorisation, competent authority and forms (Arts. 20, 21) -/

/-- Art. 20(2)-(4): the kinds of authorisation available: Annex II only individual, Annexes III
    and IV individual or global. -/
def allowedKinds : Goods → List AuthKind
  | .annexII _ => [.individual]
  | .annexIII _ | .annexIV _ => [.individual, .global]
  | .notListed => []

/-- Art. 20(2): no global authorisation for Annex II goods. -/
theorem no_global_annexII (g : AnnexII) : AuthKind.global ∉ allowedKinds (.annexII g) := by
  simp [allowedKinds]

/-- Art. 20(3): transit authority: the Member State of residence of the transporter, otherwise
    the Member State of entry. Art. 20(6), (7): technical assistance and brokering authority: the
    Member State of residence, otherwise of nationality or incorporation. -/
def competentMemberState {M : Type} (residence : Option M) (fallback : M) : M :=
  residence.getD fallback

/-- Art. 20(3), (6), (7): residence prevails over the fallback. -/
theorem residence_prevails {M : Type} (r fb : M) : competentMemberState (some r) fb = r := rfl

/-- Art. 21(1): the forms of authorisation. -/
inductive Form where
  /-- Annex VII: export, import, transit. -/
  | annexVII
  /-- Annex VIII: brokering services. -/
  | annexVIII
  /-- Annex IX: technical assistance. -/
  | annexIX
  deriving DecidableEq, Repr

/-- Art. 21(1): the form for an authorisation for an activity, if any. -/
def Activity.form : Activity → Option Form
  | .exporting | .importing | .transiting => some .annexVII
  | .brokering => some .annexVIII
  | .supplyTechnicalAssistance | .acceptTechnicalAssistance => some .annexIX
  | _ => none

/-- Art. 21(1): the range of the period of validity, in months. -/
def validityRange : AuthKind → Nat × Nat
  | .individual => (3, 12)
  | .global => (12, 36)

/-- Art. 21(1): the maximum extension, in months. -/
def maxExtension : AuthKind → Nat
  | .individual => 12
  | .global => 24

/-- Art. 21(1): whether a period of validity and an extension are allowed. -/
def validityOk : AuthKind → Nat → Nat → Bool
  | .individual, months, extension => decide (3 ≤ months ∧ months ≤ 12 ∧ extension ≤ 12)
  | .global, months, extension => decide (12 ≤ months ∧ months ≤ 36 ∧ extension ≤ 24)

/-- Art. 21(1): `validityOk` agrees with the range and the maximum extension. -/
theorem validityOk_iff (k : AuthKind) (m e : Nat) :
    validityOk k m e = true ↔
      (validityRange k).1 ≤ m ∧ m ≤ (validityRange k).2 ∧ e ≤ maxExtension k := by
  cases k <;> simp [validityOk, validityRange, maxExtension]

/-- Art. 21(1): the last day of validity, counted in calendar months from the day of issue. -/
def validUntil (issue : Date) (months extension : Nat) : Date := issue.addMonths (months + extension)

/-- Art. 21(1): an authorisation other than a global one runs at most 24 months with its
    extension; a global one at most 60 months. -/
theorem validity_total_bound (k : AuthKind) (m e : Nat) (h : validityOk k m e = true) :
    m + e ≤ (match k with | .individual => 24 | .global => 60) := by
  cases k
  · have h' : 3 ≤ m ∧ m ≤ 12 ∧ e ≤ 12 := of_decide_eq_true h
    show m + e ≤ 24
    omega
  · have h' : 12 ≤ m ∧ m ≤ 36 ∧ e ≤ 24 := of_decide_eq_true h
    show m + e ≤ 60
    omega

/-- Art. 21(1): a validity of two years is allowed only for a global authorisation. -/
theorem two_years_only_global :
    validityOk .global 24 0 = true ∧ validityOk .individual 24 0 = false := ⟨rfl, rfl⟩

/-- Art. 21(1): the last day of validity is not before the day of issue. -/
theorem issue_le_validUntil {issue : Date} (hv : issue.Valid) (m e : Nat) :
    issue ≤ validUntil issue m e :=
  Date.toDays_le_addMonths hv (m + e)

/-- Art. 21(2): an export authorisation under Art. 12 or 17 implies technical assistance to the
    end-user necessary for installation, operation, maintenance or repair of the goods. -/
def impliedTechnicalAssistance (exportAuthorised necessary : Bool) : Bool :=
  exportAuthorised && necessary

/-! ## Union General Export Authorisation (Art. 20(1), Annex V) -/

/-- Annex V Part 2: territories of Member States outside the customs territory. -/
inductive AnnexVTerritory where
  | faroeIslands | greenland
  | frenchPolynesia | frenchSouthernAntarctic | newCaledonia | saintBarthelemy
  | saintPierreMiquelon | wallisFutuna
  | aruba | bonaire | curacao | saba | sintEustatius | sintMaarten
  | anguilla | bermuda | falklandIslands | gibraltar | montserrat | saintHelena
  | southGeorgia | turksCaicos
  deriving DecidableEq, Repr

/-- Annex V Part 2 (as amended by 2020/621 and 2021/139): third countries. -/
inductive AnnexVCountry where
  | albania | andorra | argentina | australia | benin | bolivia | bosniaHerzegovina | canada
  | capeVerde | colombia | costaRica | djibouti | dominicanRepublic | ecuador | gabon | gambia
  | georgia | guineaBissau | honduras | iceland | kyrgyzstan | liberia | liechtenstein
  | madagascar | mexico | moldova | mongolia | montenegro | mozambique | namibia | nepal
  | newZealand | nicaragua | northMacedonia | norway | panama | paraguay | philippines | rwanda
  | sanMarino | saoTomePrincipe | serbia | seychelles | southAfrica | switzerland | timorLeste
  | togo | turkey | turkmenistan | ukraine | unitedKingdom | uruguay | uzbekistan | venezuela
  deriving DecidableEq, Repr

/-- Annex V Part 2: all territories. -/
def AnnexVTerritory.all : List AnnexVTerritory :=
  [.faroeIslands, .greenland, .frenchPolynesia, .frenchSouthernAntarctic, .newCaledonia,
   .saintBarthelemy, .saintPierreMiquelon, .wallisFutuna, .aruba, .bonaire, .curacao, .saba,
   .sintEustatius, .sintMaarten, .anguilla, .bermuda, .falklandIslands, .gibraltar, .montserrat,
   .saintHelena, .southGeorgia, .turksCaicos]

/-- Annex V Part 2: all third countries. -/
def AnnexVCountry.all : List AnnexVCountry :=
  [.albania, .andorra, .argentina, .australia, .benin, .bolivia, .bosniaHerzegovina, .canada,
   .capeVerde, .colombia, .costaRica, .djibouti, .dominicanRepublic, .ecuador, .gabon, .gambia,
   .georgia, .guineaBissau, .honduras, .iceland, .kyrgyzstan, .liberia, .liechtenstein,
   .madagascar, .mexico, .moldova, .mongolia, .montenegro, .mozambique, .namibia, .nepal,
   .newZealand, .nicaragua, .northMacedonia, .norway, .panama, .paraguay, .philippines, .rwanda,
   .sanMarino, .saoTomePrincipe, .serbia, .seychelles, .southAfrica, .switzerland, .timorLeste,
   .togo, .turkey, .turkmenistan, .ukraine, .unitedKingdom, .uruguay, .uzbekistan, .venezuela]

/-- Annex V Part 2: 22 territories and 54 countries. -/
theorem annexV_size : AnnexVTerritory.all.length = 22 ∧ AnnexVCountry.all.length = 54 :=
  ⟨rfl, rfl⟩

/-- Annex V Part 2: the list of countries is complete. -/
theorem AnnexVCountry.mem_all (c : AnnexVCountry) : c ∈ AnnexVCountry.all := by
  cases c <;> decide

/-- Annex V Part 2: the destination of an export. -/
inductive Destination where
  /-- A territory listed in Annex V. -/
  | territory (t : AnnexVTerritory)
  /-- A country listed in Annex V. -/
  | country (c : AnnexVCountry)
  /-- Any other third country or territory. -/
  | other
  deriving DecidableEq, Repr

/-- Annex V Part 2: the destination is covered by the general export authorisation. -/
def Destination.inAnnexV : Destination → Bool
  | .territory _ | .country _ => true
  | .other => false

/-- Annex V Part 3(1): an intended use of the general export authorisation. -/
structure UgeaUse where
  /-- Annex V Part 1: the goods. -/
  goods : Goods
  /-- Annex V Part 2: the destination. -/
  destination : Destination
  /-- Part 3(1)(a), Art. 20(1): the exporter was prohibited from using it. -/
  prohibitedFromUse : Bool
  /-- Part 3(1)(b): the authorities informed the exporter of possible re-export or use for
      capital punishment. -/
  informedByAuthority : Bool
  /-- Part 3(1)(c): the exporter knows or has reasonable grounds to believe so. -/
  knowsOrSuspects : Bool
  /-- Part 3(1)(d): export to a customs free zone or free warehouse in the destination. -/
  toFreeZone : Bool
  /-- Part 3(1)(e)-(h): the goods are medicinal products. -/
  medicinal : Bool
  /-- Part 3(1)(e), (f): the exporter is the manufacturer. -/
  manufacturer : Bool
  /-- Part 3(1)(e): legally binding agreement with the distributor passing on the obligations. -/
  distributorAgreement : Bool
  /-- Part 3(1)(f): signed end-user declaration. -/
  endUserDeclaration : Bool
  /-- Part 3(1)(g), (h): agreement requiring prior authorisation of onward transfers. -/
  priorAuthorisationAgreement : Bool
  deriving DecidableEq, Repr

/-- Annex V Part 3(1)(a)-(h): the grounds barring use; `true` bars. -/
def UgeaUse.bars (u : UgeaUse) : List Bool :=
  [ u.prohibitedFromUse,
    u.informedByAuthority,
    u.knowsOrSuspects,
    u.toFreeZone,
    u.medicinal && u.manufacturer && !u.distributorAgreement,
    u.medicinal && !u.manufacturer && !u.endUserDeclaration,
    u.medicinal && !u.priorAuthorisationAgreement,
    !u.medicinal && !u.priorAuthorisationAgreement ]

/-- Art. 20(1) and Annex V: the general export authorisation can be used. -/
def UgeaUse.available (u : UgeaUse) : Bool :=
  u.goods.isAnnexIV && u.destination.inAnnexV && !u.bars.any id

/-- Annex V Part 2: no general authorisation for a destination outside Annex V. -/
theorem ugea_needs_annexV (u : UgeaUse) (h : u.destination = .other) : u.available = false := by
  simp [UgeaUse.available, h, Destination.inAnnexV]

/-- Annex V Part 1: the general authorisation covers only Annex IV goods. -/
theorem ugea_only_annexIV (u : UgeaUse) (h : u.available = true) : u.goods.isAnnexIV = true := by
  simp only [UgeaUse.available, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 20(1) and Annex V Part 3(1)(a): an exporter prohibited from using it cannot use it. -/
theorem ugea_prohibited_exporter (u : UgeaUse) (h : u.prohibitedFromUse = true) :
    u.available = false := by
  simp [UgeaUse.available, UgeaUse.bars, h]

/-- Annex V Part 3(2): notification of first use no later than 30 days after the first export. -/
def firstUseNotificationDeadline (hol : List Date) (firstExport : Date) : Nat :=
  periodEnd hol firstExport (.days 30)

/-- Annex V Part 3(3): registration acknowledged within ten working days of receipt. -/
def registrationDeadline (hol : List Date) (receipt : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol receipt.toDays 10

/-- Annex V Part 3(2): the notification deadline is at least 30 days after the first export. -/
theorem firstUse_after (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ firstUseNotificationDeadline hol d :=
  lastDay_le_periodEnd hol d (.days 30)

/-- Annex V Part 3(3): ten working days take at least ten calendar days. -/
theorem registration_after (hol : List Date) (d : Date) :
    d.toDays + 10 ≤ registrationDeadline hol d :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol _ 10

/-! ## Customs and notification time limits (Arts. 22, 23) -/

/-- Art. 22(2): last day to apply for an authorisation, six months from the detention. -/
def applicationDeadline (hol : List Date) (detention : Date) : Nat :=
  periodEnd hol detention (.months 6)

/-- Art. 22(2): the customs authorities may dispose of detained goods on day `today` if no
    application was made within six months and that period has ended, or if the application was
    dismissed. -/
def mayDispose (hol : List Date) (detention : Date) (application : Option Date) (dismissed : Bool)
    (today : Nat) : Bool :=
  match application with
  | none => decide (applicationDeadline hol detention < today)
  | some a =>
      if a.toDays ≤ applicationDeadline hol detention then dismissed
      else decide (applicationDeadline hol detention < today)

/-- Art. 22(2): once disposal is allowed without an application, it stays allowed. -/
theorem mayDispose_mono (hol : List Date) (d : Date) {t₁ t₂ : Nat} (h : t₁ ≤ t₂)
    (hd : mayDispose hol d none false t₁ = true) : mayDispose hol d none false t₂ = true := by
  simp only [mayDispose, decide_eq_true_eq] at *
  omega

/-- Art. 22(2): no disposal before the end of the six-month period without a dismissal. -/
theorem no_early_disposal (hol : List Date) (d : Date) (a : Option Date) (t : Nat)
    (ht : t ≤ applicationDeadline hol d) : mayDispose hol d a false t = false := by
  cases a with
  | none => simp [mayDispose]; omega
  | some x =>
    simp only [mayDispose]
    split
    · rfl
    · simp; omega

/-- Art. 23(1): notification of a dismissal or annulment not later than 30 days following the
    decision. -/
def notificationDeadline (hol : List Date) (decisionDate : Date) : Nat :=
  periodEnd hol decisionDate (.days 30)

/-- Art. 23(1), (4) and Art. 26(6): the basis of a refusal. -/
inductive RefusalBasis where
  /-- A dismissal under this Regulation. -/
  | regulation
  /-- A national prohibition under Art. 14(1). -/
  | national14
  /-- A national prohibition of brokering under Art. 15(4). -/
  | national15
  deriving DecidableEq, Repr

/-- Art. 23(1), (4): only a dismissal under this Regulation must be notified. -/
def mustNotify : RefusalBasis → Bool
  | .regulation => true
  | _ => false

/-- Art. 26(6): only a refusal based on Art. 14(1) is excluded from the information exchange and
    the annual reports. -/
def countsForArt26 : RefusalBasis → Bool
  | .national14 => false
  | _ => true

/-- Arts. 23(4) and 26(6): a refusal under Art. 15(4) is not notified under Art. 23(1) but still
    counts for Art. 26 (the two exclusions differ). -/
theorem art15_4_differs : mustNotify .national15 = false ∧ countsForArt26 .national15 = true :=
  ⟨rfl, rfl⟩

/-- Art. 23(2): the earlier dismissal falls in the three years preceding the receipt of the
    application. -/
def withinPrecedingThreeYears (dismissal receipt : Date) : Bool :=
  decide (dismissal ≤ receipt) && decide (receipt ≤ dismissal.addMonths 36)

/-! ## Delegated acts (Arts. 24, 25, 29, 30) -/

/-- Art. 24: the Annexes of the Regulation. -/
inductive Annex where
  | i | ii | iii | iv | v | vi | vii | viii | ix | x | xi
  deriving DecidableEq, Repr

/-- Art. 24 first paragraph: Annexes I to IX may be amended by delegated acts. -/
def Annex.delegable : Annex → Bool
  | .x | .xi => false
  | _ => true

/-- Art. 24 second paragraph: the urgency procedure of Art. 30 for Annexes II, III, IV and V. -/
def Annex.urgencyAvailable : Annex → Bool
  | .ii | .iii | .iv | .v => true
  | _ => false

/-- Art. 24: the urgency procedure is available only for delegable Annexes. -/
theorem urgency_delegable (a : Annex) (h : a.urgencyAvailable = true) : a.delegable = true := by
  cases a <;> simp_all [Annex.urgencyAvailable, Annex.delegable]

/-- Art. 24: no urgency procedure for the competent authorities (Annex I). -/
theorem no_urgency_annexI : Annex.urgencyAvailable .i = false := rfl

/-- Art. 25(2): last day for the Commission to ask for supplementary information. -/
def supplementaryInfoDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 3)

/-- Art. 25(3): last day to commence the procedure or give reasons, 20 weeks from the receipt of
    the request or of the supplementary information. -/
def commenceDeadline (hol : List Date) (receipt : Date) (supplementary : Option Date) : Nat :=
  periodEnd hol (supplementary.getD receipt) (.weeks 20)

/-- Art. 25(3): a request for supplementary information can only postpone the deadline. -/
theorem commence_postponed (hol : List Date) {r s : Date} (hr : r.Valid) (hs : s.Valid)
    (h : r ≤ s) : commenceDeadline hol r none ≤ commenceDeadline hol r (some s) :=
  periodEnd_mono hr hs h hol (.weeks 20)

/-- Art. 29(2): the delegation runs from 16 December 2016. -/
def delegationStart : Date := ⟨2016, 12, 16⟩

/-- Art. 29(2): end of the `k`-th five-year period (k = 0 for the first). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 29(2): report not later than nine months before the end of the period. -/
def delegationReportDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 29(2): opposition not later than three months before the end of the period. -/
def delegationOppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 29(2): the first period ends on 16 December 2021; report by 16 March 2021, opposition by
    16 September 2021. -/
theorem first_delegation_period :
    delegationPeriodEnd 0 = ⟨2021, 12, 16⟩ ∧ delegationReportDeadline 0 = ⟨2021, 3, 16⟩ ∧
      delegationOppositionDeadline 0 = ⟨2021, 9, 16⟩ := by decide

/-- Art. 29(6): end of the objection period, two months from notification, four if extended. -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 29(6): a delegated act under the normal procedure may enter into force on day `today`
    if there is no objection and the period has ended or both institutions declared they would
    not object. -/
def mayEnterIntoForce (hol : List Date) (notified : Date) (extended objected bothDeclared : Bool)
    (today : Nat) : Bool :=
  !objected && (bothDeclared || decide (objectionPeriodEnd hol notified extended < today))

/-- Art. 29(6): an objection always prevents entry into force. -/
theorem objection_blocks (hol : List Date) (n : Date) (e b : Bool) (t : Nat) :
    mayEnterIntoForce hol n e true b t = false := by simp [mayEnterIntoForce]

/-- Art. 30(1)-(2): a delegated act under the urgency procedure applies from its entry into force
    until an objection is notified. -/
def urgencyActApplies (inForce : Date) (objection : Option Date) (d : Date) : Bool :=
  decide (inForce ≤ d) &&
    (match objection with
     | none => true
     | some o => decide (d < o))

/-- Art. 30(1): without objection, the urgency act applies from its entry into force, without
    waiting for the objection period. -/
theorem urgency_immediate (d : Date) : urgencyActApplies d none d = true := by
  unfold urgencyActApplies
  simp only [Bool.and_true]
  exact decide_eq_true (Nat.le_refl _)

/-! ## Review, territory, repeal and entry into force (Arts. 32, 34, 35, 36) -/

/-- Art. 32(1): the `k`-th review report is due by 31 July of 2020 + 5k. -/
def reviewDeadline (k : Nat) : Date := ⟨2020 + 5 * k, 7, 31⟩

/-- Art. 34(2) and Annex V Part 2: places considered for exports. -/
inductive Place where
  /-- The customs territory of the Union (Art. 2(j)). -/
  | customsTerritory
  /-- Ceuta. -/
  | ceuta
  /-- Melilla. -/
  | melilla
  /-- Helgoland. -/
  | helgoland
  /-- Outside. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 34(2): Ceuta, Helgoland and Melilla are treated as part of the customs territory. -/
def Place.treatedAsCustomsTerritory : Place → Bool
  | .outside => false
  | _ => true

/-- Art. 2(d), 34(2) and Annex V Part 2: a supply to Ceuta, Melilla or Helgoland is not an
    export. -/
theorem ceuta_not_export : Place.treatedAsCustomsTerritory .ceuta = true := rfl

/-- Art. 36: publication in the Official Journal (OJ L 30, 31.1.2019). -/
def published : Date := ⟨2019, 1, 31⟩

/-- Art. 36: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 36: the Regulation entered into force on 20 February 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 2, 20⟩ := by decide

/-- Art. 35: Regulation (EC) No 1236/2005 applies only before the entry into force of this
    Regulation, which repeals it. -/
def reg1236Applies (d : Date) : Bool := decide (d < entryIntoForce)

/-- Art. 35: Regulation 1236/2005 no longer applies on 20 February 2019. -/
theorem reg1236_repealed : reg1236Applies ⟨2019, 2, 20⟩ = false := by decide

end EuLaw.Trade.AntiTorture
