import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Statistics.EuropeanStatistics

/-!
# Regulation (EU) 2019/2152 on European business statistics

Regulation (EU) 2019/2152 of the European Parliament and of the Council of 27 November 2019 on
European business statistics, repealing 10 legal acts in the field of business statistics
(OJ L 327, 17.12.2019, p. 1), ELI <http://data.europa.eu/eli/reg/2019/2152/oj>.

Version used: consolidated text 02019R2152-20260510 (10 May 2026), retrieved from CELLAR.
The consolidated text records two amending acts, documented here in prose. M1, Commission
Delegated Regulation (EU) 2021/1704 of 14 July 2021 (OJ L 339, 33, 24.9.2021), amended the
variable tables of Annex IV (among others the identity number of the multinational or national
enterprise group, the NACE 4-digit principal activity code of the enterprise, and the optional
full-time-equivalent employment). M2, Commission Delegated Regulation (EU) 2026/47 of
10 December 2025 (OJ L 47, 1, 20.4.2026), replaced Annex V, the information to be provided by the
tax authorities under Art. 5(2), now eight items (a) to (h). No further amendment is recorded,
so this is the version in force on 10 December 2026.

## Checked figures and rules

* Art. 1: the common legal framework has two components, the development, production and
  dissemination of European business statistics (point (a)) and the European framework for
  statistical business registers (point (b)).
* Art. 2(1): European business statistics cover the structure, economic activities and performance
  of the statistical units, their R&D and innovation activities, their ICT usage and e-commerce
  and global value chains, plus R&D statistics in the higher education, government and private
  non-profit sectors (point (a)); and the production of manufactured goods and services and the
  international trade in goods and services (point (b)).
* Art. 2(3), (4): the national statistical business registers comprise all GDP-contributing
  enterprises and their local units, their legal units, the KAU and size or the secondary NACE
  activities and size for significantly influential enterprises, and their enterprise groups; the
  EuroGroups Register comprises the multinational enterprises, their legal units and the
  multinational enterprise groups.
* Art. 2(5): households producing for their own consumption or letting out own property are out
  of scope. Art. 2(6): branches that are quasi-corporations are deemed enterprises. Art. 2(7):
  enterprise groups are identified through control links. Art. 2(8), (9): the register scope
  requires an economic activity, defined as market offer, non-market GDP services, or holdings of
  active legal units. Art. 2(10): statistical units per Regulation (EEC) No 696/93.
* Art. 3(1): eighteen definitions, points (a) to (r). Art. 3(2): Member State of export, Member
  State of import, and goods as movable property including electrical energy and natural gas.
* Art. 4: four data sources, points (a) to (d); the other sources must be scientifically based and
  well documented and yield comparable, compliant data; survey information timely, accurate and
  complete.
* Art. 5(1): access to administrative records is prompt and free of charge, within the own public
  administrative system. Art. 5(2): Annex V as replaced by M2, eight items. Art. 5(3): Annex VI,
  five items. Art. 5(4): exchange of customs microdata for quasi-transit estimation and for
  multi-Member-State trade flows.
* Art. 6(1): four domains. Art. 6(2): thirteen topics. Art. 6(3): periodicity, reference period
  and statistical unit per Annex II. Art. 6(5)(b): at most 1, 3, 2 and 2 detailed topics replaced
  per domain, and at most 1 added in total for all domains, over five consecutive years.
  Art. 6(5)(c): delegated acts at least 18 months before the end of the reference period, 6 months
  for innovation and 15 for ICT usage and e-commerce. Art. 6(6): exemptions from the replacement
  cap.
* Art. 7(3): variable caps 22, 93, 31 and 26 per domain. Art. 7(4): 20 (global value chains), 73
  (ICT usage and e-commerce), 57 (innovation). Art. 7(5): at most 5, 20, 5 and 5 variables changed
  per domain in any five consecutive calendar years, not for the three exempt topics. Art. 7(6):
  at most 10 variables added in total for the four domains.
* Art. 8: Eurostat sets up the EuroGroups Register, Member States the national registers; both are
  authoritative sources under Art. 8(4). Art. 9: units characterised by register detailed topics
  and a unique identifier and by time reference and periodicity (Annex III); annual copies kept at
  least 30 years; no significant additional cost or burden (Art. 9(3)).
* Art. 10: exchange of confidential data for the registers between NSAs, Eurostat and, with the
  providing NSA's explicit authorisation, national central banks and the ECB, exclusively for
  statistical purposes; further transmission needs the collecting authority's authorisation
  (Art. 10(7)); penalties effective, proportionate and dissuasive (Art. 10(8)).
* Art. 11: exchange on intra-Union exports of goods between the NSAs of the Member State of export
  and of import, with metadata, and import microdata at request. Art. 12(2): the collected
  information covers at least 95 % of the value of total intra-Union exports. Art. 13(1): nine
  mandatory statistical data elements. Art. 14: flagged records with the true value and all
  elements, confidentiality respected in dissemination. Art. 15: researcher access with the
  approval of the NSA of the Member State of export.
* Art. 16: enabling clause for the exchange of confidential data between NSAs, national central
  banks, the ECB and Eurostat where necessary to safeguard quality and comparability, statistical
  purposes only.
* Art. 17: the eight quality criteria of Art. 12(1) of Regulation (EC) No 223/2009 apply; annual
  quality and metadata reports; changes notified not later than six months after entry into force.
  Art. 18(1): confidential data transmitted with the true value and a flag. Art. 19: dissemination
  of trade-in-goods results only on request, unamended or amended against identification.
* Art. 20: voluntary pilot studies in four named areas; Commission reports by 7 January 2022 and
  every two years thereafter. Art. 21: five funding purposes; the Union contribution does not
  exceed 95 % of the eligible costs.
* Art. 22: delegation of power from 6 January 2020 for five years, report not later than nine
  months before the end, opposition not later than three months before the end, tacit extension;
  two-month objection period extendable by two months; revocation effective the day after
  publication. Art. 23: the ESSC assists the Commission; examination procedure.
* Art. 24: derogations of at most three years, requested within three months of the entry into
  force of the act concerned; a further derogation of at most one year for pilot-study areas,
  requested not later than six months before the end of the validity period.
* Art. 25: ten acts repealed from 1 January 2021 (seven acts), 1 January 2022 (two acts) and
  1 January 2024 (one act); transmission obligations for reference periods before those dates
  survive; references construed as references to this Regulation.
* Art. 26: entry into force on 6 January 2020, the twentieth day after publication on
  17 December 2019; application from 1 January 2021; Art. 5(2), (3) and (4) and Arts. 11 to 15
  apply from 1 January 2022.

## Assumptions

* Art. 12(2) (95 % coverage) and Art. 21(3) (95 % funding cap) are modelled in basis points,
  9500 of 10000.
* Art. 24(1): "within three months of the date of the entry into force of the act concerned" is a
  Regulation 1182/71 period of three months running from the entry into force.
* Art. 24(2): "not later than six months before the end of the period of validity" is modelled as
  the date six months before the last day of validity, with end-of-month clamping
  (`monthsBefore`).
* Art. 17(7): "not later than six months after any such change enters into force" is a calendar
  six months after the change's entry into force.
* Art. 22(6): the objection period is a Regulation 1182/71 period in months from notification.

## Not modelled

The detailed topic and variable tables of Annexes I to IV and the item lists of Annexes V and VI
beyond their counts and legal role (annexes: partial); the content of delegated and implementing
acts; the statistical content of the data elements of Art. 13(1).
-/

namespace EuLaw.Statistics.BusinessStatistics

open EuLaw.Time

/-! ## Subject-matter (Art. 1) -/

/-- Art. 1: the two components of the common legal framework. -/
inductive FrameworkComponent where
  /-- Art. 1(a): the development, production and dissemination of European business statistics
      as referred to in Art. 2(1). -/
  | europeanBusinessStatistics
  /-- Art. 1(b): the European framework for statistical business registers. -/
  | statisticalBusinessRegisters
  deriving DecidableEq, Repr

/-- Art. 1: both components in the order of the text. -/
def FrameworkComponent.all : List FrameworkComponent :=
  [.europeanBusinessStatistics, .statisticalBusinessRegisters]

/-- Art. 1: the list of components is complete. -/
theorem FrameworkComponent.mem_all (c : FrameworkComponent) :
    c ∈ FrameworkComponent.all := by
  cases c <;> decide

/-- Art. 1: there are two components. -/
theorem FrameworkComponent.all_length : FrameworkComponent.all.length = 2 := rfl

/-! ## Scope (Art. 2) -/

/-- Art. 2(1): the two paragraphs of the scope of European business statistics. -/
inductive ScopeParagraph where
  /-- Art. 2(1)(a): the structure, economic activities and performance of the statistical units,
      their R&D and innovation activities, their ICT usage and e-commerce and global value
      chains; also R&D statistics in the higher education, government and private non-profit
      sectors. -/
  | unitActivities
  /-- Art. 2(1)(b): the production of manufactured goods and services and the international trade
      in goods and services. -/
  | productionAndTrade
  deriving DecidableEq, Repr

/-- Art. 2(3): what the national statistical business registers comprise. -/
inductive NationalRegisterContent where
  /-- Art. 2(3)(a): all enterprises carrying out economic activities contributing to the GDP, and
      their local units. -/
  | enterprisesAndLocalUnits
  /-- Art. 2(3)(b): the legal units of which those enterprises consist. -/
  | legalUnits
  /-- Art. 2(3)(c): for significantly influential enterprises, either the KAU and size of each
      KAU (point (i)) or the NACE code of the secondary activities and the size of each (point
      (ii)). -/
  | kauOrSecondaryActivities
  /-- Art. 2(3)(d): the enterprise groups to which those enterprises belong. -/
  | enterpriseGroups
  deriving DecidableEq, Repr

/-- Art. 2(4): what the EuroGroups Register comprises. -/
inductive EuroGroupsRegisterContent where
  /-- Art. 2(4)(a): all GDP-contributing enterprises forming part of a multinational enterprise
      group. -/
  | multinationalEnterprises
  /-- Art. 2(4)(b): the legal units of which those enterprises consist. -/
  | legalUnits
  /-- Art. 2(4)(c): the multinational enterprise groups to which those enterprises belong. -/
  | multinationalEnterpriseGroups
  deriving DecidableEq, Repr

/-- Art. 2(5): households fall outside the scope of the European framework for statistical
    business registers insofar as the goods and services they produce are destined to their own
    consumption, or involve letting out of own property. -/
def householdInRegisterScope (ownConsumption lettingOwnProperty : Bool) : Bool :=
  !(ownConsumption || lettingOwnProperty)

/-- Art. 2(6): local units of foreign enterprises not constituting separate legal entities
    (branches), classified as quasi-corporations under Regulation (EU) No 549/2013, are deemed to
    be enterprises for the registers. -/
def branchDeemedEnterprise (isBranch quasiCorporation : Bool) : Bool :=
  isBranch && quasiCorporation

/-- Art. 2(9): what counts as an economic activity for the registers. -/
inductive EconomicActivity where
  /-- Art. 2(9)(a): any activity comprising the offer of goods and services on a given market. -/
  | offerOnMarket
  /-- Art. 2(9)(b): non-market services contributing to the GDP. -/
  | nonMarketServicesGDP
  /-- Art. 2(9)(c): direct and indirect holdings of active legal units. -/
  | holdingsOfActiveLegalUnits
  deriving DecidableEq, Repr

/-- Art. 2(9) last sentence: holding assets and/or liabilities may also be considered an economic
    activity. -/
def holdingAssetsMayBeActivity : Bool := true

/-- Art. 2(8): the Regulation applies to a register unit only if it wholly or partially exercises
    an economic activity, or it is an economically inactive legal unit that is part of an
    enterprise in combination with economically active legal units. -/
def unitInRegisterScope (exercisesActivity inactiveLegalUnitWithActive : Bool) : Bool :=
  exercisesActivity || inactiveLegalUnitWithActive

/-- Art. 2(5): a household producing for its own consumption is out of scope. -/
theorem household_ownConsumption_out : householdInRegisterScope true false = false := by
  decide

/-- Art. 2(5): a household producing only for the market is in scope. -/
theorem household_market_in : householdInRegisterScope false false = true := by decide

/-- Art. 2(6): a quasi-corporation branch is deemed an enterprise. -/
theorem branch_deemed : branchDeemedEnterprise true true = true := by decide

/-- Art. 2(6): counterexample: a branch that is not a quasi-corporation is not deemed an
    enterprise. -/
theorem branch_not_quasi_not_deemed : branchDeemedEnterprise true false = false := by decide

/-- Art. 2(8): an economically inactive legal unit alone is not in scope. -/
theorem inactive_alone_out : unitInRegisterScope false false = false := by decide

/-! ## Definitions (Art. 3) -/

/-- Art. 3(1): the definitions of the Regulation, points (a) to (r). -/
inductive Definition where
  /-- Art. 3(1)(a): statistical unit (Regulation (EEC) No 696/93). -/
  | statisticalUnit
  /-- Art. 3(1)(b): reporting unit, the unit that supplies the data. -/
  | reportingUnit
  /-- Art. 3(1)(c): domain, one or several data sets covering particular topics. -/
  | domain
  /-- Art. 3(1)(d): topic, the content of the information to be compiled. -/
  | topic
  /-- Art. 3(1)(e): detailed topic, related to a topic, covering one or more variables. -/
  | detailedTopic
  /-- Art. 3(1)(f): variable, a characteristic of a unit with more than one possible value. -/
  | variable
  /-- Art. 3(1)(g): market activity (Regulation (EU) No 549/2013, point 1.37). -/
  | marketActivity
  /-- Art. 3(1)(h): non-market activity (point 1.34). -/
  | nonMarketActivity
  /-- Art. 3(1)(i): market producers (point 3.24). -/
  | marketProducers
  /-- Art. 3(1)(j): non-market producers (point 3.26). -/
  | nonMarketProducers
  /-- Art. 3(1)(k): national statistical authorities (NSAs). -/
  | nationalStatisticalAuthorities
  /-- Art. 3(1)(l): authoritative source, sole provider of register data records meeting the
      Art. 17 quality standards. -/
  | authoritativeSource
  /-- Art. 3(1)(m): microdata, individual observations of identifiable units. -/
  | microdata
  /-- Art. 3(1)(n): use for statistical purposes (Regulation (EC) No 223/2009, Art. 3(8)). -/
  | useForStatisticalPurposes
  /-- Art. 3(1)(o): confidential data (Regulation (EC) No 223/2009, Art. 3(7)). -/
  | confidentialData
  /-- Art. 3(1)(p): tax authorities (Council Directive 2006/112/EC). -/
  | taxAuthorities
  /-- Art. 3(1)(q): customs authorities (Regulation (EU) No 952/2013, Art. 5(1)). -/
  | customsAuthorities
  /-- Art. 3(1)(r): multinational enterprise group, with at least two enterprises or legal units
      in different countries. -/
  | multinationalEnterpriseGroup
  deriving DecidableEq, Repr

/-- Art. 3(1): the eighteen definitions in the order of the text. -/
def Definition.all : List Definition :=
  [.statisticalUnit, .reportingUnit, .domain, .topic, .detailedTopic, .variable, .marketActivity,
   .nonMarketActivity, .marketProducers, .nonMarketProducers, .nationalStatisticalAuthorities,
   .authoritativeSource, .microdata, .useForStatisticalPurposes, .confidentialData, .taxAuthorities,
   .customsAuthorities, .multinationalEnterpriseGroup]

/-- Art. 3(1): there are eighteen definitions, points (a) to (r). -/
theorem Definition.all_length : Definition.all.length = 18 := rfl

/-- Art. 3(1): the list of definitions is complete. -/
theorem Definition.mem_all (d : Definition) : d ∈ Definition.all := by
  cases d <;> decide

/-- Art. 3(1): the point of the text defining each term. -/
def Definition.point : Definition → Char
  | .statisticalUnit => 'a'
  | .reportingUnit => 'b'
  | .domain => 'c'
  | .topic => 'd'
  | .detailedTopic => 'e'
  | .variable => 'f'
  | .marketActivity => 'g'
  | .nonMarketActivity => 'h'
  | .marketProducers => 'i'
  | .nonMarketProducers => 'j'
  | .nationalStatisticalAuthorities => 'k'
  | .authoritativeSource => 'l'
  | .microdata => 'm'
  | .useForStatisticalPurposes => 'n'
  | .confidentialData => 'o'
  | .taxAuthorities => 'p'
  | .customsAuthorities => 'q'
  | .multinationalEnterpriseGroup => 'r'

/-- Art. 3(1)(m): microdata are defined at point (m). -/
theorem Definition.point_microdata : Definition.point .microdata = 'm' := rfl

/-- Art. 3(2): the definitions applicable for Arts. 11 to 15. -/
inductive TradeDefinition where
  /-- Art. 3(2)(a): Member State of export. -/
  | memberStateOfExport
  /-- Art. 3(2)(b): Member State of import. -/
  | memberStateOfImport
  /-- Art. 3(2)(c): goods, movable property including electrical energy and natural gas. -/
  | goods
  deriving DecidableEq, Repr

/-- Art. 3(2)(c): examples of goods (movable property). -/
inductive TradeGood where
  | movableProperty
  | electricalEnergy
  | naturalGas
  deriving DecidableEq, Repr

/-- Art. 3(2)(c): movable property, electrical energy and natural gas are all goods. -/
def TradeGood.isGood : TradeGood → Bool
  | .movableProperty | .electricalEnergy | .naturalGas => true

/-- Art. 3(2)(c): electrical energy and natural gas count as goods. -/
theorem energy_and_gas_are_goods :
    TradeGood.isGood .electricalEnergy = true ∧ TradeGood.isGood .naturalGas = true := by
  decide

/-! ## Data sources (Art. 4) -/

/-- Art. 4 second paragraph: the data sources the NSAs may use, points (a) to (d). -/
inductive DataSource where
  /-- Art. 4 point (a): surveys. -/
  | surveys
  /-- Art. 4 point (b): administrative records, including information from tax and customs
      authorities such as annual financial statements. -/
  | administrativeRecords
  /-- Art. 4 point (c): exchanged microdata. -/
  | exchangedMicrodata
  /-- Art. 4 point (d): any other relevant sources, methods or innovative approaches. -/
  | otherSources
  deriving DecidableEq, Repr

/-- Art. 4: the conditions attached to the production of statistics and registers. -/
structure DataProduction where
  /-- Art. 4 first paragraph: the results comply with the quality criteria of Art. 17. -/
  qualityCompliant : Bool
  /-- Art. 4 third paragraph: reporting units called upon in surveys provide timely, accurate and
      complete information. -/
  surveyInfoTimelyAccurateComplete : Bool := false
  /-- Art. 4 point (d) and fourth paragraph: the other methods are scientifically based. -/
  scientificallyBased : Bool := false
  /-- Art. 4 fourth paragraph: the other methods are well documented. -/
  wellDocumented : Bool := false
  /-- Art. 4 point (d): the other sources allow data that are comparable and compliant with the
      applicable specific quality requirements. -/
  comparable : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4: whether a data source may be used given the conditions. -/
def DataProduction.sourcePermitted (p : DataProduction) : DataSource → Bool
  | .surveys => p.qualityCompliant && p.surveyInfoTimelyAccurateComplete
  | .administrativeRecords | .exchangedMicrodata => p.qualityCompliant
  | .otherSources =>
      p.qualityCompliant && p.comparable && p.scientificallyBased && p.wellDocumented

/-- Art. 4 point (d): without a scientific basis and documentation, other sources are not
    permitted. -/
theorem otherSources_need_science (p : DataProduction) (h1 : p.scientificallyBased = false)
    (h2 : p.wellDocumented = false) : p.sourcePermitted .otherSources = false := by
  simp [DataProduction.sourcePermitted, h1, h2]

/-- Art. 4 third paragraph: a survey without timely, accurate and complete information is not
    permitted. -/
theorem survey_needs_complete_info (p : DataProduction) (h : p.surveyInfoTimelyAccurateComplete = false)
    (hq : p.qualityCompliant = true) : p.sourcePermitted .surveys = false := by
  simp [DataProduction.sourcePermitted, h, hq]

/-! ## Access to administrative records and registers data (Art. 5) -/

/-- Art. 5(1): the right of the NSAs and of the Commission (Eurostat) to access and use all
    administrative records. -/
structure AdminAccessRight where
  /-- Art. 5(1): access and use promptly, and integration with other data sources. -/
  prompt : Bool
  /-- Art. 5(1): free of charge. -/
  freeOfCharge : Bool
  /-- Art. 5(1): access limited to administrative records within the own respective public
      administrative system. -/
  ownSystemOnly : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): the right exercised within its limits. -/
def AdminAccessRight.compliant (a : AdminAccessRight) : Bool :=
  a.prompt && a.freeOfCharge && a.ownSystemOnly

/-- Art. 5(1): access to administrative records is free of charge (fee in cents). -/
def adminAccessFeeCents : Nat := 0

/-- Annex V as replaced by M2 (Delegated Regulation (EU) 2026/47): the eight items (a) to (h) of
    information to be provided by the tax authorities under Art. 5(2). -/
def annexVItemCount : Nat := 8

/-- Annex VI: the five items (a) to (e) of information to be provided by the customs authorities
    under Art. 5(3). -/
def annexVIItemCount : Nat := 5

/-- Art. 5(4): exchange of microdata received from customs authorities related to exports and
    imports of goods. -/
structure CustomsMicrodataExchange where
  /-- Art. 5(4) first sentence: for the estimation of quasi-transit exports and imports of the
      Member State. -/
  quasiTransit : Bool
  /-- Art. 5(4) second sentence: for other trade flows involving the customs authorities of more
      than one Member State, to improve the quality of the statistics. -/
  multiMemberStateFlow : Bool
  /-- Art. 5(4): for statistical purposes. -/
  statisticalPurposes : Bool
  deriving DecidableEq, Repr

/-- Art. 5(4): the exchange takes place for quasi-transit estimation or for multi-Member-State
    trade flows, for statistical purposes. -/
def CustomsMicrodataExchange.required (e : CustomsMicrodataExchange) : Bool :=
  e.statisticalPurposes && (e.quasiTransit || e.multiMemberStateFlow)

/-- Art. 5(4): a purely statistical exchange for quasi-transit is required. -/
theorem quasiTransit_exchange :
    (CustomsMicrodataExchange.required
      { quasiTransit := true, multiMemberStateFlow := false, statisticalPurposes := true }) = true :=
  by decide

/-! ## Domains and topics (Art. 6) -/

/-- Art. 6(1): the four domains of European business statistics, points (a) to (d). -/
inductive Domain where
  /-- Art. 6(1)(a): short-term business statistics. -/
  | shortTerm
  /-- Art. 6(1)(b): country-level business statistics. -/
  | countryLevel
  /-- Art. 6(1)(c): regional business statistics. -/
  | regional
  /-- Art. 6(1)(d): statistics on international activities. -/
  | internationalActivities
  deriving DecidableEq, Repr

/-- Art. 6(1): the domains in the order of the text. -/
def Domain.all : List Domain :=
  [.shortTerm, .countryLevel, .regional, .internationalActivities]

/-- Art. 6(1): four domains. -/
theorem Domain.all_length : Domain.all.length = 4 := rfl

/-- Art. 6(1): the list of domains is complete. -/
theorem Domain.mem_all (d : Domain) : d ∈ Domain.all := by cases d <;> decide

/-- Art. 6(2): the thirteen topics of the domains, points (a) to (m). -/
inductive Topic where
  /-- Art. 6(2)(a): business population. -/
  | businessPopulation
  /-- Art. 6(2)(b): global value chains. -/
  | globalValueChains
  /-- Art. 6(2)(c): ICT usage and e-commerce. -/
  | ictUsageEcommerce
  /-- Art. 6(2)(d): innovation. -/
  | innovation
  /-- Art. 6(2)(e): international trade in goods. -/
  | intlTradeGoods
  /-- Art. 6(2)(f): international trade in services. -/
  | intlTradeServices
  /-- Art. 6(2)(g): investments. -/
  | investments
  /-- Art. 6(2)(h): labour inputs. -/
  | labourInputs
  /-- Art. 6(2)(i): outputs and performance. -/
  | outputsPerformance
  /-- Art. 6(2)(j): prices. -/
  | prices
  /-- Art. 6(2)(k): purchases. -/
  | purchases
  /-- Art. 6(2)(l): real estate. -/
  | realEstate
  /-- Art. 6(2)(m): R&D inputs. -/
  | rdInputs
  deriving DecidableEq, Repr

/-- Art. 6(2): the thirteen topics in the order of the text. -/
def Topic.all : List Topic :=
  [.businessPopulation, .globalValueChains, .ictUsageEcommerce, .innovation, .intlTradeGoods,
   .intlTradeServices, .investments, .labourInputs, .outputsPerformance, .prices, .purchases,
   .realEstate, .rdInputs]

/-- Art. 6(2): thirteen topics, points (a) to (m). -/
theorem Topic.all_length : Topic.all.length = 13 := rfl

/-- Art. 6(2): the list of topics is complete. -/
theorem Topic.mem_all (t : Topic) : t ∈ Topic.all := by cases t <;> decide

/-- Art. 6(3) and Annex II: the three specifications fixed per topic in Annex II. -/
inductive AnnexIISpec where
  /-- Art. 6(3): periodicity. -/
  | periodicity
  /-- Art. 6(3): reference period. -/
  | referencePeriod
  /-- Art. 6(3): statistical unit. -/
  | statisticalUnit
  deriving DecidableEq, Repr

/-- Art. 6(5)(b): maximum number of detailed topics replaced by another detailed topic in the
    domain, over a period of five consecutive years. -/
def replacedTopicCap : Domain → Nat
  | .shortTerm => 1
  | .countryLevel => 3
  | .regional => 2
  | .internationalActivities => 2

/-- Art. 6(5)(b): maximum number of detailed topics added in total for all domains over a period
    of five consecutive years. -/
def addedTopicCapTotal : Nat := 1

/-- Art. 6(5)(c): minimum number of months between the adoption of a delegated act under Art. 6(4)
    and the end of the reference period of the data. -/
def delegatedActLeadMonths : Topic → Nat
  | .innovation => 6
  | .ictUsageEcommerce => 15
  | _ => 18

/-- Art. 6(6)(a): the replacement cap of Art. 6(5)(b) does not apply to detailed topics within
    these topics. -/
def capExemptTopic : Topic → Bool
  | .innovation | .ictUsageEcommerce | .globalValueChains => true
  | _ => false

/-- Art. 6(5)(c): innovation (6 months) and ICT usage and e-commerce (15 months) have shorter
    lead times than the general 18 months. -/
theorem leadMonths_ordered :
    delegatedActLeadMonths .innovation < delegatedActLeadMonths .ictUsageEcommerce ∧
    delegatedActLeadMonths .ictUsageEcommerce < delegatedActLeadMonths .businessPopulation := by
  decide

/-- Art. 6(5)(b): the short-term domain has the smallest replacement cap. -/
theorem replacedTopicCap_shortTerm_le (d : Domain) :
    replacedTopicCap .shortTerm ≤ replacedTopicCap d := by
  cases d <;> decide

/-- Art. 6(5)(b): at most 1 + 3 + 2 + 2 = 8 detailed topics replaced and 1 added over five years. -/
theorem replacedTopics_total :
    (Domain.all.map replacedTopicCap).sum + addedTopicCapTotal = 9 := by
  decide

/-! ## Variable caps (Art. 7) -/

/-- Art. 7(3): maximum number of variables per domain when adopting implementing acts under
    Art. 7(1)(a). -/
def variableCapDomain : Domain → Nat
  | .shortTerm => 22
  | .countryLevel => 93
  | .regional => 31
  | .internationalActivities => 26

/-- Art. 7(4): maximum number of variables for the topics of Art. 6(2)(b), (c) and (d); `none` for
    the other topics. -/
def variableCapTopic : Topic → Option Nat
  | .globalValueChains => some 20
  | .ictUsageEcommerce => some 73
  | .innovation => some 57
  | _ => none

/-- Art. 7(5): maximum number of variables the Commission may change in any period of five
    consecutive calendar years. -/
def variableChangeCap : Domain → Nat
  | .shortTerm => 5
  | .countryLevel => 20
  | .regional => 5
  | .internationalActivities => 5

/-- Art. 7(5) last sentence: the change maxima do not apply to global value chains, innovation or
    ICT usage and e-commerce. -/
def changeCapExempt : Topic → Bool
  | .globalValueChains | .innovation | .ictUsageEcommerce => true
  | _ => false

/-- Art. 7(6): the overall number of variables for the four domains of Art. 7(3) may not be
    increased by more than 10 variables. -/
def variableIncreaseCapTotal : Nat := 10

/-- Art. 7(3): the caps of the four domains sum to 172. -/
theorem variableCapDomain_sum : (Domain.all.map variableCapDomain).sum = 172 := by decide

/-- Art. 7(3) and (5): the number of variables changed in five years never exceeds the cap of the
    domain. -/
theorem variableChangeCap_le (d : Domain) : variableChangeCap d ≤ variableCapDomain d := by
  cases d <;> decide

/-- Art. 7(6): the total increase cap is below every domain cap. -/
theorem variableIncreaseCapTotal_le (d : Domain) :
    variableIncreaseCapTotal ≤ variableCapDomain d := by
  cases d <;> decide

/-- Art. 7(4): the topic caps are exactly 20, 73 and 57. -/
theorem variableCapTopic_values :
    variableCapTopic .globalValueChains = some 20 ∧
    variableCapTopic .ictUsageEcommerce = some 73 ∧
    variableCapTopic .innovation = some 57 ∧
    variableCapTopic .prices = none := by
  decide

/-! ## Business registers (Arts. 8 and 9) -/

/-- Art. 8(1), (2): the two registers of the European framework. -/
inductive Register where
  /-- Art. 8(1): the EuroGroups Register of multinational enterprise groups, set up by the
      Commission (Eurostat) at Union level. -/
  | euroGroupsRegister
  /-- Art. 8(2): the national statistical business registers, set up by the Member States, with a
      harmonised common core. -/
  | nationalRegisters
  deriving DecidableEq, Repr

/-- Art. 8(4): the authoritative source for a register population. -/
inductive AuthoritativeSource where
  /-- Art. 8(4) second sentence: the national statistical business registers are the
      authoritative source for national statistical business register populations. -/
  | nationalRegister
  /-- Art. 8(4) third sentence: the EuroGroups Register is the authoritative source for the ESS
      as a register population for cross-border multinational enterprise group information. -/
  | euroGroups
  deriving DecidableEq, Repr

/-- Art. 8(4): each register has its own authoritative source. -/
def authoritativeSource : Register → AuthoritativeSource
  | .euroGroupsRegister => .euroGroups
  | .nationalRegisters => .nationalRegister

/-- Art. 8(4): the two registers have distinct authoritative sources. -/
theorem authoritativeSource_injective (r s : Register)
    (h : authoritativeSource r = authoritativeSource s) : r = s := by
  cases r <;> cases s <;> simp [authoritativeSource] at h ⊢ <;> exact h

/-- Art. 9(1): the two elements characterising the units of the registers, further specified in
    Annex III. -/
inductive RegisterElement where
  /-- Art. 9(1)(a): the register detailed topics and the unique identifier. -/
  | detailedTopicsAndIdentifier
  /-- Art. 9(1)(b): the time reference and periodicity. -/
  | timeReferenceAndPeriodicity
  deriving DecidableEq, Repr

/-- Annex III Part B point 5: the annual copy of a register reflecting its state at the end of the
    year is kept for at least 30 years. -/
def registerCopyRetentionYears : Nat := 30

/-- Art. 9(3): implementing acts specifying register variables must not impose a significant
    additional cost or burden on Member States or respondents. -/
def registerActBurdenOk (significantAdditionalBurden : Bool) : Bool := !significantAdditionalBurden

/-! ## Exchange of confidential data for the registers (Art. 10) -/

/-- Art. 10: the parties to the exchange of confidential data for the European framework for
    statistical business registers. -/
inductive ExchangeParty where
  /-- National statistical authorities of Member States. -/
  | nsa
  /-- The Commission (Eurostat). -/
  | eurostat
  /-- National central banks. -/
  | nationalCentralBank
  /-- The ECB. -/
  | ecb
  deriving DecidableEq, Repr

/-- Art. 10(1) to (4): the purposes of the exchange of confidential data for the registers. -/
inductive RegisterExchangePurpose where
  /-- Art. 10(1), (2), (4): ensure the quality of the multinational enterprise group information
      in the Union. -/
  | ensureMneQuality
  /-- Art. 10(1) second subparagraph: reduce response burden. -/
  | reduceResponseBurden
  /-- Art. 10(3): unique identification of legal units in the Union. -/
  | uniqueIdentification
  deriving DecidableEq, Repr

/-- Art. 10(1) to (7): an exchange of confidential data for the registers (Annex IV variables). -/
structure RegisterExchange where
  /-- The party providing the data. -/
  sender : ExchangeParty
  /-- The party receiving the data. -/
  recipient : ExchangeParty
  /-- The purpose of the exchange. -/
  purpose : RegisterExchangePurpose
  /-- Art. 10(1) to (4): exclusively for statistical purposes. -/
  statisticalOnly : Bool
  /-- Art. 10(1) third subparagraph and (4): explicit authorisation of the competent NSA which
      provides the data, needed for central banks to be party. -/
  nsaAuthorisation : Bool := false
  /-- Art. 10(7): a transmission beyond the first one. -/
  furtherTransmission : Bool := false
  /-- Art. 10(7): explicit authorisation of the national authority that collected the data. -/
  collectorAuthorisation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(1) to (7): the exchange is permitted. -/
def RegisterExchange.permitted (e : RegisterExchange) : Bool :=
  e.statisticalOnly &&
  (match e.sender, e.recipient with
   | .nsa, .nsa => true
   | .nsa, .eurostat => true
   | .eurostat, .nsa => true
   | .eurostat, .nationalCentralBank => e.nsaAuthorisation
   | .eurostat, .ecb => e.nsaAuthorisation
   | .nsa, .nationalCentralBank => e.nsaAuthorisation
   | _, _ => false) &&
  (!e.furtherTransmission || e.collectorAuthorisation)

/-- Art. 10(1) third subparagraph and (4): a central bank may not be party to the exchange without
    the explicit authorisation of the providing NSA. -/
theorem centralBank_needs_authorisation (e : RegisterExchange)
    (h : e.nsaAuthorisation = false)
    (hc : (e.sender = .eurostat ∧ (e.recipient = .nationalCentralBank ∨ e.recipient = .ecb)) ∨
           (e.sender = .nsa ∧ e.recipient = .nationalCentralBank)) :
    e.permitted = false := by
  rcases hc with ⟨hs, hr⟩ | ⟨hs, hr⟩
  · rcases hr with hr | hr
    · simp [RegisterExchange.permitted, hs, hr, h]
    · simp [RegisterExchange.permitted, hs, hr, h]
  · simp [RegisterExchange.permitted, hs, hr, h]

/-- Art. 10(7): a further transmission without the collecting authority's authorisation is not
    permitted. -/
theorem furtherTransmission_needs_authorisation (e : RegisterExchange)
    (hf : e.furtherTransmission = true) (ha : e.collectorAuthorisation = false) :
    e.permitted = false := by
  simp [RegisterExchange.permitted, hf, ha]

/-- Art. 10(1): an NSA-to-NSA exchange for quality of multinational enterprise group information,
    exclusively for statistical purposes, is permitted without further authorisation. -/
theorem nsaToNsa_permitted :
    (RegisterExchange.permitted
      { sender := .nsa, recipient := .nsa, purpose := .ensureMneQuality,
        statisticalOnly := true }) = true := by
  decide

/-- Art. 10(8) and Art. 14(4): penalties for violations of statistical confidentiality must be
    effective, proportionate and dissuasive. -/
structure Penalty where
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  deriving DecidableEq, Repr

/-- Art. 10(8): a penalty is adequate only if all three qualities hold. -/
def Penalty.adequate (p : Penalty) : Bool := p.effective && p.proportionate && p.dissuasive

/-! ## Intra-Union trade in goods (Arts. 11 to 15) -/

/-- Art. 11(2), (5), (6): the exchange between the NSAs of the Member State of export and of the
    Member State of import. -/
structure TradeExchange where
  /-- Art. 11(1): exclusively for statistical purposes. -/
  statisticalOnly : Bool
  /-- Art. 11(2), (3): the statistical information of Art. 12 and relevant metadata are provided. -/
  infoAndMetadataProvided : Bool
  /-- Art. 11(5): the providing Member State authorises use of the data for other statistics,
      exclusively for statistical purposes. -/
  authorisedOtherStatistics : Bool := false
  /-- Art. 11(6): the Member State of import provides import microdata at the request of the
      Member State of export. -/
  importMicrodataAtRequest : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1) to (3): the exchange is in order. -/
def TradeExchange.inOrder (e : TradeExchange) : Bool :=
  e.statisticalOnly && e.infoAndMetadataProvided

/-- Art. 12(1): the three kinds of statistical information to be exchanged, points (a) to (c). -/
inductive ExchangedInfo where
  /-- Art. 12(1)(a): microdata collected for intra-Union trade in goods statistics. -/
  | microdata
  /-- Art. 12(1)(b): data compiled on specific goods or movements. -/
  | specificGoodsOrMovements
  /-- Art. 12(1)(c): data compiled by using the particulars of customs declarations. -/
  | customsDeclarations
  deriving DecidableEq, Repr

/-- Art. 12(2): the statutory coverage rate of intra-Union exports of goods, in basis points:
    at least 95 %. -/
def exportCoverageRateBp : Nat := 9500

/-- Art. 12(2): the actually collected information (basis points of the value of total intra-Union
    exports) covers at least the applicable rate; a delegated act may reduce the rate. -/
def exportCoverageOk (collectedBp applicableRateBp : Nat) : Bool := collectedBp ≥ applicableRateBp

/-- Art. 12(2): exactly 95 % meets the statutory rate; 94.99 % does not. -/
theorem exportCoverage_exact :
    exportCoverageOk 9500 exportCoverageRateBp = true ∧
    exportCoverageOk 9499 exportCoverageRateBp = false := by
  decide

/-- Art. 13(1)(a) to (i): the nine mandatory statistical data elements of the microdata. -/
inductive DataElement where
  /-- Art. 13(1)(a): individual identification number of the partner operator in the Member State
      of import (Art. 214 of Directive 2006/112/EC). -/
  | partnerOperatorId
  /-- Art. 13(1)(b): reference period. -/
  | referencePeriod
  /-- Art. 13(1)(c): trade flow. -/
  | tradeFlow
  /-- Art. 13(1)(d): commodity. -/
  | commodity
  /-- Art. 13(1)(e): partner Member State. -/
  | partnerMemberState
  /-- Art. 13(1)(f): country of origin. -/
  | countryOfOrigin
  /-- Art. 13(1)(g): value of the goods. -/
  | value
  /-- Art. 13(1)(h): quantity of the goods. -/
  | quantity
  /-- Art. 13(1)(i): nature of the transaction. -/
  | natureOfTransaction
  deriving DecidableEq, Repr

/-- Art. 13(1): the nine mandatory data elements in the order of the text. -/
def DataElement.mandatoryAll : List DataElement :=
  [.partnerOperatorId, .referencePeriod, .tradeFlow, .commodity, .partnerMemberState,
   .countryOfOrigin, .value, .quantity, .natureOfTransaction]

/-- Art. 13(1): nine mandatory data elements, points (a) to (i). -/
theorem DataElement.mandatoryAll_length : DataElement.mandatoryAll.length = 9 := rfl

/-- Art. 13(1) second subparagraph: the mode of transport and the delivery terms may be contained
    in the microdata only if the Member State of export collects them. -/
def optionalElementAllowed (collectedByExportState : Bool) : Bool := collectedByExportState

/-- Art. 14(1), (2): a microdata record on an exporter whose confidentiality request under Art. 19
    was accepted. -/
structure ProtectedRecord where
  /-- Art. 14(1): provided with the true value. -/
  trueValue : Bool
  /-- Art. 14(1): with all statistical data elements of Art. 13(1). -/
  allElements : Bool
  /-- Art. 14(1): with a flag indicating the record is subject to confidentiality. -/
  flagged : Bool
  /-- Art. 14(2): the dissemination of import results respects the granted confidentiality. -/
  importDisseminationRespects : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1), (2): the protection of the exchanged record. -/
def ProtectedRecord.protected (r : ProtectedRecord) : Bool :=
  r.trueValue && r.allElements && r.flagged && r.importDisseminationRespects

/-- Art. 15: access to the exchanged confidential data for scientific purposes (Art. 23 of
    Regulation (EC) No 223/2009) requires the approval of the competent NSA of the Member State of
    export which provided the data. -/
def researcherAccessOk (approvalOfExportNSA : Bool) : Bool := approvalOfExportNSA

/-! ## Enabling clause (Art. 16) -/

/-- Art. 16(1), (2): an exchange of confidential data collected or compiled pursuant to this
    Regulation. -/
structure EnablingExchange where
  /-- Art. 16(1): one of the NSAs of the Member States concerned, their national central banks, the
      ECB or the Commission (Eurostat). -/
  party : ExchangeParty
  /-- Art. 16(1), (2): for statistical purposes only. -/
  statisticalOnly : Bool
  /-- Art. 16(1): necessary to safeguard the quality and comparability of European business
      statistics or national accounts (concepts and methodology of Regulation (EU) No 549/2013). -/
  necessaryForQualityOrComparability : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1): the enabling exchange is allowed. -/
def EnablingExchange.permitted (e : EnablingExchange) : Bool :=
  e.statisticalOnly && e.necessaryForQualityOrComparability

/-- Art. 16(1): counterexample: without the necessity for quality or comparability the exchange is
    not allowed, even for statistical purposes. -/
theorem enablingExchange_needs_necessity (e : EnablingExchange)
    (h : e.necessaryForQualityOrComparability = false) : e.permitted = false := by
  simp [EnablingExchange.permitted, h]

/-! ## Quality, transmission and dissemination (Arts. 17 to 19) -/

/-- Art. 17(2): the quality criteria of Art. 12(1) of Regulation (EC) No 223/2009 apply to the
    European business statistics; there are eight criteria. -/
theorem qualityCriteriaCount :
    EuLaw.Statistics.EuropeanStatistics.QualityCriterion.all.length = 8 := rfl

/-- Art. 17(4): the periodicity in months of the quality and metadata reports: annually (12
    months) for annual statistics, the same as the statistics for multiannual ones. -/
def reportPeriodMonths (multiannual : Bool) (statisticsMonths : Nat) : Nat :=
  if multiannual then statisticsMonths else 12

/-- Art. 17(4)(a): annual statistics get annual reports. -/
theorem reportPeriod_annual : reportPeriodMonths false 12 = 12 := by decide

/-- Art. 17(4) last sentence: a biennial statistic gets biennial reports. -/
theorem reportPeriod_biennial : reportPeriodMonths true 24 = 24 := by decide

/-- Art. 17(7): the latest day (day number) for informing the Commission (Eurostat) of a change
    influencing the quality, six months after the change enters into force. -/
def changeNotificationDeadline (changeInForce : Date) : Nat :=
  (changeInForce.addMonths 6).toDays

/-- Art. 17(7): a change entering into force on 15 March 2026 must be notified by 15 September
    2026. -/
theorem changeNotificationDeadline_ex :
    changeNotificationDeadline ⟨2026, 3, 15⟩ = (⟨2026, 9, 15⟩ : Date).toDays := by
  decide

/-- Art. 17(6): the implementing acts on the reports must not impose a significant additional cost
    or burden, and the content is limited to the most important and essential aspects. -/
def reportBurdenOk (significantAdditionalBurden essentialOnly : Bool) : Bool :=
  !significantAdditionalBurden && essentialOnly

/-- Art. 18(1): a confidential data transmission to the Commission (Eurostat). -/
structure ConfidentialTransmission where
  /-- Art. 18(1): the true value is sent. -/
  trueValue : Bool
  /-- Art. 18(1): with a flag indicating the data are subject to confidentiality and cannot be
      disseminated. -/
  flagged : Bool
  deriving DecidableEq, Repr

/-- Art. 18(1): the transmission of confidential data is compliant. -/
def ConfidentialTransmission.compliant (t : ConfidentialTransmission) : Bool :=
  t.trueValue && t.flagged

/-- Art. 18(2), (3): a duly reasoned Commission request for analyses or information must not impose
    a significant additional administrative or financial burden. -/
def reasonedRequestOk (dulyReasoned noSignificantBurden : Bool) : Bool :=
  dulyReasoned && noSignificantBurden

/-- Art. 19: the NSA's decision on dissemination of trade-in-goods results, taken only upon request
    of the importer or exporter. -/
inductive DisseminationDecision where
  /-- Art. 19 first alternative: disseminate without any amendment. -/
  | withoutAmendment
  /-- Art. 19 second alternative, following a reasoned request: amend the results so as to make
      identification impossible (Art. 20(3)(a) of Regulation (EC) No 223/2009). -/
  | amendedToPreventIdentification
  deriving DecidableEq, Repr

/-- Art. 19: the decision: none without a request; on a reasoned request the results are amended;
    otherwise disseminated without amendment. -/
def disseminationDecision (requested reasoned : Bool) : Option DisseminationDecision :=
  if !requested then none
  else if reasoned then some .amendedToPreventIdentification
  else some .withoutAmendment

/-- Art. 19: no request, no decision. -/
theorem no_request_no_decision : disseminationDecision false true = none := by decide

/-- Art. 19: a reasoned request leads to amendment preventing identification. -/
theorem reasoned_request_amends : disseminationDecision true true =
    some .amendedToPreventIdentification := by decide

/-! ## Pilot studies and financing (Arts. 20 and 21) -/

/-- Art. 20(1): pilot studies are carried out by the Member States on a voluntary basis. -/
def pilotStudiesVoluntary : Bool := true

/-- Art. 20(1): the pilot areas named in the Article. -/
inductive PilotArea where
  /-- International trade in services. -/
  | intlTradeServices
  /-- Real estate. -/
  | realEstate
  /-- Financial indicators. -/
  | financialIndicators
  /-- Environment and climate. -/
  | environmentClimate
  deriving DecidableEq, Repr

/-- Art. 20(1): the four named pilot areas. -/
def PilotArea.all : List PilotArea :=
  [.intlTradeServices, .realEstate, .financialIndicators, .environmentClimate]

/-- Art. 20(1): four named pilot areas. -/
theorem PilotArea.all_length : PilotArea.all.length = 4 := rfl

/-- Art. 20(2), (3): the evaluation weighs benefits against additional costs and burden, with
    Member States and the main stakeholders, and the report is made public. -/
def pilotEvaluationOk (evaluatedWithStakeholders benefitsWeighed publicReport : Bool) : Bool :=
  evaluatedWithStakeholders && benefitsWeighed && publicReport

/-- Art. 20(4): the `k`th report on the pilot studies, by 7 January 2022 and every two years
    thereafter. -/
def pilotReportDue (k : Nat) : Date := ⟨2022 + 2 * k, 1, 7⟩

/-- Art. 20(4): the first report was due on 7 January 2022. -/
theorem pilotReportDue_first : pilotReportDue 0 = ⟨2022, 1, 7⟩ := rfl

/-- Art. 20(4): the reports fall in even years, two years apart. -/
theorem pilotReportDue_even (k : Nat) : (pilotReportDue k).year % 2 = 0 := by
  simp only [pilotReportDue]
  omega

/-- Art. 21(1)(a) to (e): the five purposes of the Union financial support. -/
inductive FundingPurpose where
  /-- Art. 21(1)(a): development or implementation of data requirements and data processing. -/
  | dataRequirements
  /-- Art. 21(1)(b): methodologies increasing quality or reducing costs and burden. -/
  | qualityMethodologies
  /-- Art. 21(1)(c): methodologies reducing the burden on reporting units, in particular SMEs. -/
  | burdenReductionSME
  /-- Art. 21(1)(d): participation in the pilot studies of Art. 20. -/
  | pilotParticipation
  /-- Art. 21(1)(e): processes, IT systems and support functions. -/
  | processesITSystems
  deriving DecidableEq, Repr

/-- Art. 21(1): five funding purposes. -/
def FundingPurpose.all : List FundingPurpose :=
  [.dataRequirements, .qualityMethodologies, .burdenReductionSME, .pilotParticipation,
   .processesITSystems]

/-- Art. 21(1): five funding purposes, points (a) to (e). -/
theorem FundingPurpose.all_length : FundingPurpose.all.length = 5 := rfl

/-- Art. 21(3): the Union financial contribution does not exceed 95 % of the eligible costs
    (basis points). -/
def unionContributionCapBp : Nat := 9500

/-- Art. 21(3): a contribution (basis points of eligible costs) within the cap. -/
def contributionWithinCap (contributionBp : Nat) : Bool := contributionBp ≤ unionContributionCapBp

/-- Art. 21(3): exactly 95 % is within the cap; 95.01 % is not. -/
theorem contribution_cap_exact :
    contributionWithinCap 9500 = true ∧ contributionWithinCap 9501 = false := by
  decide

/-! ## Delegation and committee (Arts. 22 and 23) -/

/-- Art. 22(2): the delegation of power starts on 6 January 2020, the entry into force of this
    Regulation under Art. 26(1). -/
def delegationStart : Date := ⟨2020, 1, 6⟩

/-- Art. 22(2): the delegation is conferred for five years from 6 January 2020. -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- Art. 22(2): the five-year period ends on 6 January 2025. -/
theorem delegationEnd_eq : delegationEnd = ⟨2025, 1, 6⟩ := by decide

/-- Art. 22(2): the Commission's report on the delegation, not later than nine months before the
    end of the five-year period: 6 April 2024. -/
def delegationReportDeadline : Date := ⟨2024, 4, 6⟩

/-- Art. 22(2): nine months before the end of the period. -/
theorem delegationReportDeadline_nineMonths :
    delegationReportDeadline.addMonths 9 = delegationEnd := by
  decide

/-- Art. 22(2): opposition to the tacit extension not later than three months before the end of each
    period: 6 October 2024 for the first period. -/
def oppositionDeadline : Date := ⟨2024, 10, 6⟩

/-- Art. 22(2): three months before the end of the period. -/
theorem oppositionDeadline_threeMonths : oppositionDeadline.addMonths 3 = delegationEnd := by
  decide

/-- Art. 22(2): the tacit extension is for a period of identical duration, five years. -/
def extensionPeriodMonths : Nat := 60

/-- Art. 22(6): the objection period in months after notification of a delegated act: two months,
    extended by two months at the initiative of the European Parliament or the Council. -/
def objectionPeriodMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 22(6): the extension never shortens the objection period. -/
theorem objectionPeriodMonths_mono (e : Bool) :
    objectionPeriodMonths false ≤ objectionPeriodMonths e := by
  cases e <;> decide

/-- One more month never gives an earlier key (chronological order). -/
theorem addMonths_succ_key_le {d : Date} (hd : d.Valid) (k : Nat) :
    (d.addMonths k).key ≤ (d.addMonths (k + 1)).key := by
  obtain ⟨hy, hm1, hm2, hd1, hd5⟩ := hd
  have h31 := daysInMonth_le d.year d.month
  have hp1 := daysInMonth_pos ((d.year * 12 + (d.month - 1) + k) / 12)
    (((d.year * 12 + (d.month - 1) + k) % 12) + 1) (by omega) (by omega)
  have hp2 := daysInMonth_pos ((d.year * 12 + (d.month - 1) + k + 1) / 12)
    (((d.year * 12 + (d.month - 1) + k + 1) % 12) + 1) (by omega) (by omega)
  simp only [Date.addMonths, Date.key]
  omega

/-- Adding more months never gives an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    d.addMonths n ≤ d.addMonths m := by
  induction m with
  | zero => rw [Nat.le_zero.mp h]; exact Nat.le_refl _
  | succ m ih =>
    rcases Nat.lt_or_eq_of_le h with h | h
    · have h1 : (d.addMonths n).toDays ≤ (d.addMonths m).toDays := ih (by omega)
      have h2 : (d.addMonths m).toDays ≤ (d.addMonths (m + 1)).toDays :=
        Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd (m + 1))
          (addMonths_succ_key_le hd m)
      show (d.addMonths n).toDays ≤ (d.addMonths (m + 1)).toDays
      omega
    · rw [h]; exact Nat.le_refl _

/-- A longer period in months ends no earlier. -/
theorem months_le_months {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    (Reg1182_71.Period.months n).lastDay d ≤ (Reg1182_71.Period.months m).lastDay d := by
  simp only [Reg1182_71.Period.lastDay]
  exact addMonths_le_addMonths hd h

/-- A period of `n` months ends no later than a period of `m` months when `n ≤ m`. -/
theorem periodEnd_months_le_months (hol : List Date) (event : Date) (he : event.Valid)
    {n m : Nat} (hn : 0 < n) (hm : 0 < m) (h : n ≤ m) :
    Reg1182_71.periodEnd hol event (.months n) ≤ Reg1182_71.periodEnd hol event (.months m) := by
  have hlast := months_le_months he h
  have h1 := Reg1182_71.nextWorkingDay_mono hol hlast
  have ht1 : (Reg1182_71.Period.months n).twoDaysOrMore = true := by
    simp [Reg1182_71.Period.twoDaysOrMore]; omega
  have ht2 : (Reg1182_71.Period.months m).twoDaysOrMore = true := by
    simp [Reg1182_71.Period.twoDaysOrMore]; omega
  simp only [Reg1182_71.periodEnd, ht1, ht2, ↓reduceIte]
  omega

/-- Art. 22(6): the objection period as a Regulation 1182/71 period from notification; the two-month
    extension never ends earlier. -/
theorem objectionPeriod_extends (hol : List Date) (notified : Date) (hn : notified.Valid) :
    Reg1182_71.periodEnd hol notified (.months 2) ≤
      Reg1182_71.periodEnd hol notified (.months 4) :=
  periodEnd_months_le_months hol notified hn (n := 2) (m := 4) (by omega) (by omega) (by omega)

/-- Art. 22(3): revocation takes effect the day following the publication of the decision in the
    Official Journal, or at a later date specified therein. -/
def revocationEffective (decisionPublished : Date) : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce decisionPublished (some .dayFollowing)

/-- Art. 22(3): revocation is never effective on the publication day itself. -/
theorem revocation_after_publication (d : Date) :
    d.toDays < (revocationEffective d).toDays := by
  simp [revocationEffective, EuLaw.Institutions.OfficialJournal.entryIntoForce,
    Date.toDays_addDays]

/-- Art. 22(3): revocation does not affect the validity of delegated acts already in force. -/
def revocationKeepsExistingActs : Bool := true

/-- Art. 23(1): the Commission is assisted by the ESSC established by Regulation (EC) No 223/2009, a
    committee within the meaning of Regulation (EU) No 182/2011. -/
def assistedByESSC : Bool := true

/-- Art. 23(2): where reference is made to Art. 23(2), the examination procedure of Art. 5 of
    Regulation (EU) No 182/2011 applies. -/
def examinationProcedureApplies : Bool := true

/-! ## Derogations (Art. 24) -/

/-- Art. 24(1): maximum duration of a derogation, in years. -/
def derogationMaxYears : Nat := 3

/-- Art. 24(1): the duly reasoned request is submitted within three months of the entry into force
    of the act concerned (Regulation 1182/71 period). -/
def derogationRequestDeadline (hol : List Date) (actInForce : Date) : Nat :=
  Reg1182_71.periodEnd hol actInForce (.months 3)

/-- Art. 24(1): last day of a derogation granted from `grantedFrom`, at most three years later. -/
def derogationLastDay (hol : List Date) (grantedFrom : Date) : Nat :=
  Reg1182_71.periodEnd hol grantedFrom (.years derogationMaxYears)

/-- Art. 24(2): a further derogation for pilot-study areas lasts at most one year. -/
def extensionMaxYears : Nat := 1

/-- The date `n` months before `d` (same day of month, clamped to the month length). -/
def monthsBefore (d : Date) (n : Nat) : Date :=
  ⟨(d.year * 12 + (d.month - 1) - n) / 12, (d.year * 12 + (d.month - 1) - n) % 12 + 1,
   min d.day (daysInMonth ((d.year * 12 + (d.month - 1) - n) / 12)
     ((d.year * 12 + (d.month - 1) - n) % 12 + 1))⟩

theorem monthsBefore_valid {d : Date} (hd : d.Valid) {n : Nat}
    (h : 12 + n ≤ d.year * 12 + (d.month - 1)) : (monthsBefore d n).Valid := by
  obtain ⟨hy, hm1, hm2, hd1, hd5⟩ := hd
  have hy' : 1 ≤ (d.year * 12 + (d.month - 1) - n) / 12 := by omega
  have hm' : 1 ≤ (d.year * 12 + (d.month - 1) - n) % 12 + 1 := by omega
  have hm12 : (d.year * 12 + (d.month - 1) - n) % 12 + 1 ≤ 12 := by omega
  have hday : 1 ≤ daysInMonth ((d.year * 12 + (d.month - 1) - n) / 12)
      ((d.year * 12 + (d.month - 1) - n) % 12 + 1) :=
    daysInMonth_pos _ _ hm' hm12
  have hmin : 1 ≤ min d.day (daysInMonth ((d.year * 12 + (d.month - 1) - n) / 12)
      ((d.year * 12 + (d.month - 1) - n) % 12 + 1)) := by omega
  exact ⟨hy', hm', hm12, hmin, Nat.min_le_right _ _⟩

theorem monthsBefore_lt {d : Date} (hd : d.Valid) {n : Nat} (hn : 0 < n)
    (h : 12 + n ≤ d.year * 12 + (d.month - 1)) : monthsBefore d n < d := by
  apply Date.toDays_lt_of_key_lt (monthsBefore_valid hd h) hd
  simp only [monthsBefore, Date.key]
  obtain ⟨hy, hm1, hm2, hd1, hd5⟩ := hd
  have h31 := daysInMonth_le d.year d.month
  omega

/-- Art. 24(2): the request for a further derogation is submitted not later than six months before
    the end of the period of validity of the first derogation. -/
def extensionRequestDeadline (validityEnd : Date) : Date := monthsBefore validityEnd 6

/-- Art. 24(2): for a validity period ending on 6 January 2025, the extension request was due on
    6 July 2024. -/
theorem extensionRequestDeadline_ex :
    extensionRequestDeadline ⟨2025, 1, 6⟩ = ⟨2024, 7, 6⟩ := by
  decide

/-- Art. 24(2): the extension request deadline is strictly before the end of the validity period. -/
theorem extensionRequest_before_validityEnd {d : Date} (hd : d.Valid)
    (h : 18 ≤ d.year * 12 + (d.month - 1)) : extensionRequestDeadline d < d :=
  monthsBefore_lt hd (by omega) h

/-- Art. 24(1): the three-month request window ends before the three-year derogation ends, when
    the derogation is granted no earlier than the act's entry into force. -/
theorem requestDeadline_before_derogationEnd (hol : List Date) (actInForce grantedFrom : Date)
    (ha : actInForce.Valid) (hg : grantedFrom.Valid) (h : actInForce ≤ grantedFrom) :
    derogationRequestDeadline hol actInForce ≤ derogationLastDay hol grantedFrom := by
  unfold derogationRequestDeadline derogationLastDay derogationMaxYears
  have hmono := Reg1182_71.periodEnd_mono ha hg h hol (.months 3)
  have hle : Reg1182_71.periodEnd hol grantedFrom (.months 3) ≤
      Reg1182_71.periodEnd hol grantedFrom (.years 3) := by
    have h2 := periodEnd_months_le_months hol grantedFrom hg (n := 3) (m := 36)
      (by omega) (by omega) (by omega)
    have heq : Reg1182_71.periodEnd hol grantedFrom (.months 36) =
        Reg1182_71.periodEnd hol grantedFrom (.years 3) := by
      simp [Reg1182_71.periodEnd, Reg1182_71.Period.lastDay, Reg1182_71.Period.twoDaysOrMore]
    rw [heq] at h2
    exact h2
  omega

/-- Art. 24(1), (2): a derogation plus its extension last at most four years. -/
theorem derogation_total_years : derogationMaxYears + extensionMaxYears = 4 := by decide

/-! ## Repeal (Art. 25) -/

/-- Art. 25(1) to (3): the ten legal acts repealed in the field of business statistics. -/
inductive RepealedAct where
  /-- Regulation (EC) No 48/2004, Art. 25(1). -/
  | reg48_2004
  /-- Regulation (EC) No 808/2004, Art. 25(1). -/
  | reg808_2004
  /-- Regulation (EC) No 716/2007, Art. 25(1). -/
  | reg716_2007
  /-- Regulation (EC) No 177/2008, Art. 25(1). -/
  | reg177_2008
  /-- Regulation (EC) No 295/2008, Art. 25(1). -/
  | reg295_2008
  /-- Decision No 1608/2003/EC, Art. 25(1). -/
  | dec1608_2003
  /-- Regulation (EEC) No 3924/91, Art. 25(1). -/
  | reg3924_91
  /-- Regulation (EC) No 638/2004, Art. 25(2). -/
  | reg638_2004
  /-- Regulation (EC) No 471/2009, Art. 25(2). -/
  | reg471_2009
  /-- Regulation (EC) No 1165/98, Art. 25(3). -/
  | reg1165_98
  deriving DecidableEq, Repr

/-- Art. 25(1) to (3): the ten repealed acts. -/
def RepealedAct.all : List RepealedAct :=
  [.reg48_2004, .reg808_2004, .reg716_2007, .reg177_2008, .reg295_2008, .dec1608_2003, .reg3924_91,
   .reg638_2004, .reg471_2009, .reg1165_98]

/-- Art. 25(1) to (3): ten acts are repealed. -/
theorem RepealedAct.all_length : RepealedAct.all.length = 10 := rfl

/-- Art. 25(1) to (3): the list of repealed acts is complete. -/
theorem RepealedAct.mem_all (a : RepealedAct) : a ∈ RepealedAct.all := by
  cases a <;> decide

/-- Art. 25(1) to (3): the date from which each act is repealed. -/
def RepealedAct.repealDate : RepealedAct → Date
  | .reg48_2004 | .reg808_2004 | .reg716_2007 | .reg177_2008 | .reg295_2008 | .dec1608_2003
    | .reg3924_91 => ⟨2021, 1, 1⟩
  | .reg638_2004 | .reg471_2009 => ⟨2022, 1, 1⟩
  | .reg1165_98 => ⟨2024, 1, 1⟩

/-- Art. 25(1) to (3): the repeal dates are ordered 2021, 2022, 2024. -/
theorem repealDates_ordered :
    (⟨2021, 1, 1⟩ : Date) < ⟨2022, 1, 1⟩ ∧ (⟨2022, 1, 1⟩ : Date) < ⟨2024, 1, 1⟩ := by
  decide

/-- Art. 25(4): the transmission obligations (data, metadata, quality reports) survive for a
    reference period falling in whole or in part before the repeal date. -/
def transmissionObligationSurvives (referencePeriodStart repeal : Date) : Bool :=
  referencePeriodStart < repeal

/-- Art. 25(4): a reference period starting before the repeal date keeps its transmission
    obligations. -/
theorem survival_before_repeal : transmissionObligationSurvives ⟨2020, 6, 1⟩ ⟨2021, 1, 1⟩ = true := by
  decide

/-- Art. 25(4): counterexample: a reference period starting on or after the repeal date is not
    covered by the savings clause. -/
theorem no_survival_after_repeal : transmissionObligationSurvives ⟨2021, 1, 1⟩ ⟨2021, 1, 1⟩ = false := by
  decide

/-- Art. 25(5): references to a repealed act are construed as references to this Regulation. -/
def RepealedAct.referenceConstrued (_ : RepealedAct) : Bool := true

/-! ## Entry into force and application (Art. 26) -/

/-- Art. 26(1): publication in the Official Journal (OJ L 327, 17.12.2019, p. 1). -/
def published : Date := ⟨2019, 12, 17⟩

/-- Art. 26(1): entry into force on the twentieth day following publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 26(1): the Regulation entered into force on 6 January 2020. -/
theorem inForce_eq : inForce = ⟨2020, 1, 6⟩ := by decide

/-- Art. 26(2): the Regulation applies from 1 January 2021. -/
def appliesFrom : Date := ⟨2021, 1, 1⟩

/-- Art. 26(3): Art. 5(2), (3) and (4), and Arts. 11 to 15, apply from 1 January 2022. -/
def tradeExchangeAppliesFrom : Date := ⟨2022, 1, 1⟩

/-- Art. 26: the phased dates are ordered: entry into force, general application, then the
    trade-in-goods exchange provisions. -/
theorem application_ordered : inForce < appliesFrom ∧ appliesFrom < tradeExchangeAppliesFrom := by
  decide

/-- Art. 22(2): the delegation of power runs from the entry into force of the Regulation. -/
theorem delegationStart_eq_inForce : delegationStart = inForce := by decide

/-- Art. 25(1) and Art. 26(2): the first wave of repeals coincides with the general application
    date, 1 January 2021. -/
theorem firstRepeal_eq_appliesFrom : RepealedAct.repealDate .reg48_2004 = appliesFrom := rfl

/-- Art. 26(3) and Art. 25(2): the second wave of repeals coincides with the application date of
    Arts. 11 to 15, 1 January 2022. -/
theorem secondRepeal_eq_tradeExchange : RepealedAct.repealDate .reg638_2004 = tradeExchangeAppliesFrom :=
  rfl

end EuLaw.Statistics.BusinessStatistics
