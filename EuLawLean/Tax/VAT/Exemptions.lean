import EuLawLean.Tax.VAT.Scope

/-!
# VAT Directive 2006/112/EC, Title IX: exemptions

Arts. 131 to 166 of Directive 2006/112/EC (consolidated version 02006L0112-20250414): activities in
the public interest, financial and property transactions, intra-Community supplies, importation,
exportation, international transport, transactions treated as exports, intermediaries, warehousing.

Each function returns whether the transaction is exempt. National options are parameters. Notions
left to national law ("recognised body", "medical profession") are Boolean inputs.
-/

namespace EuLaw.Tax.VAT.Exemptions

open EuLaw.Time EuLaw.Tax.VAT

/-- Art. 131: exemptions apply under national conditions that must serve correct and straightforward
    application, or the prevention of evasion, avoidance or abuse. -/
def nationalConditionLawful (servesCorrectApplication preventsAbuse : Bool) : Bool :=
  servesCorrectApplication || preventsAbuse

/-! ## Activities in the public interest (Arts. 132 to 134) -/

/-- Who supplies. -/
inductive Body where
  | publicLaw
  /-- Recognised by the Member State for the activity (including comparable social conditions for
      hospitals). -/
  | recognised
  | nonProfit
  | commercial
  deriving DecidableEq, Repr

/-- Art. 132(1)(a) to (q). -/
inductive PublicInterest where
  /-- (a) passenger transport and telecommunications excluded. -/
  | postal (publicPostalService transportOrTelecom : Bool)
  /-- (b) -/
  | hospitalCare
  /-- (c) medical and paramedical professions. -/
  | medicalProfession (recognisedProfession : Bool)
  /-- (d) human organs, blood and milk. -/
  | organsBloodMilk
  /-- (e) -/
  | dentalTechnician
  /-- (f) independent groups of persons. -/
  | costSharingGroup (membersExemptOrNonTaxable directlyNecessary exactReimbursement distortion : Bool)
  /-- (g) -/
  | welfare
  /-- (h) -/
  | childProtection
  /-- (i) -/
  | education
  /-- (j) -/
  | privateTuition (byTeacher schoolOrUniversity : Bool)
  /-- (k) staff supplied by religious or philosophical institutions for (b), (g), (h), (i). -/
  | religiousStaff (forListedActivities spiritualWelfare : Bool)
  /-- (l) services to members against a subscription. -/
  | membership (subscriptionByRules distortion : Bool)
  /-- (m) -/
  | sport (toParticipants : Bool)
  /-- (n) -/
  | culture
  /-- (o) fund-raising events of bodies exempt under (b), (g), (h), (i), (l), (m), (n). -/
  | fundRaising (byExemptBody ownBenefitOnly distortion : Bool)
  /-- (p) -/
  | patientTransport (speciallyDesigned authorised : Bool)
  /-- (q) public radio and television. -/
  | publicBroadcasting (commercialNature : Bool)
  deriving DecidableEq, Repr

/-- Art. 132(1): the condition on the supplier and on the supply. -/
def PublicInterest.basic (b : Body) : PublicInterest → Bool
  | .postal p t => p && !t
  | .hospitalCare | .welfare | .childProtection | .education | .culture =>
      b == .publicLaw || b == .recognised
  | .medicalProfession r => r
  | .organsBloodMilk | .dentalTechnician => true
  | .costSharingGroup m n r d => m && n && r && !d
  | .privateTuition t s => t && s
  | .religiousStaff l s => l && s
  | .membership s d => b == .nonProfit && s && !d
  | .sport p => b == .nonProfit && p
  | .fundRaising e o d => e && o && !d
  | .patientTransport s a => s && a
  | .publicBroadcasting c => !c

/-- Arts. 133 and 134 concern points (b), (g), (h), (i), (l), (m) and (n) only. -/
def PublicInterest.subjectTo133 : PublicInterest → Bool
  | .hospitalCare | .welfare | .childProtection | .education | .membership _ _ | .sport _
  | .culture => true
  | _ => false

/-- Art. 133, first paragraph: the four optional conditions, as facts about the body. -/
structure Conditions133 where
  /-- (a) no systematic aim of profit, surpluses reinvested. -/
  noProfitAim : Bool
  /-- (b) essentially voluntary management without interest in the results. -/
  voluntaryManagement : Bool
  /-- (c) approved prices, or below those of commercial enterprises. -/
  controlledPrices : Bool
  /-- (d) no likely distortion of competition. -/
  noDistortion : Bool
  deriving DecidableEq, Repr

/-- Art. 133: `imposed` are the conditions chosen by the State, `facts` those the body meets. -/
def Conditions133.met (imposed facts : Conditions133) : Bool :=
  (!imposed.noProfitAim || facts.noProfitAim)
    && (!imposed.voluntaryManagement || facts.voluntaryManagement)
    && (!imposed.controlledPrices || facts.controlledPrices)
    && (!imposed.noDistortion || facts.noDistortion)

/-- Art. 133: conditions may be imposed on bodies not governed by public law; on public bodies only
    condition (d), for sport and culture, by a State that taxed them on 1 January 1989. -/
def conditionsApply (b : Body) (p : PublicInterest) (taxedIn1989 : Bool) (c : Conditions133) :
    Conditions133 :=
  if !p.subjectTo133 then ⟨false, false, false, false⟩
  else if b != .publicLaw then c
  else match p with
    | .sport _ | .culture => ⟨false, false, false, taxedIn1989 && c.noDistortion⟩
    | _ => ⟨false, false, false, false⟩

/-- Art. 134: supplies excluded: not essential, or meant for extra income in direct competition. -/
def excluded134 (p : PublicInterest) (essential extraIncomeInCompetition : Bool) : Bool :=
  p.subjectTo133 && (!essential || extraIncomeInCompetition)

/-- Arts. 132 to 134 together. -/
def publicInterestExempt (b : Body) (p : PublicInterest) (taxedIn1989 : Bool)
    (imposed facts : Conditions133) (essential extraIncome : Bool) : Bool :=
  p.basic b && (conditionsApply b p taxedIn1989 imposed).met facts
    && !excluded134 p essential extraIncome

/-- Art. 133: a public hospital cannot be refused the exemption for lack of these conditions. -/
theorem public_hospital (t : Bool) (i f : Conditions133) :
    publicInterestExempt .publicLaw .hospitalCare t i f true false = true := rfl

/-- Art. 134(b): a supply competing for extra income is taxed even for a public body. -/
theorem extra_income_taxed (b : Body) (t e : Bool) (i f : Conditions133) :
    publicInterestExempt b .education t i f e true = false := by
  simp [publicInterestExempt, excluded134, PublicInterest.subjectTo133]

/-- Art. 132(2): restrictions on fund-raising events: number of events or amount of receipts. -/
def fundRaisingWithin (events receipts : Nat) (maxEvents maxReceipts : Option Nat) : Bool :=
  (maxEvents.all (events ≤ ·)) && (maxReceipts.all (receipts ≤ ·))

/-! ## Other activities (Arts. 135 to 137) -/

/-- Art. 135(1)(a) to (l), with the exclusions of each point. -/
inductive OtherActivity where
  | insurance
  /-- (b) grant, negotiation; management only by the grantor. -/
  | credit (managementByThirdParty : Bool)
  /-- (c) credit guarantees, same rule. -/
  | guarantee (managementByThirdParty : Bool)
  /-- (d) accounts, payments, transfers, debts, cheques. -/
  | payments (debtCollection : Bool)
  /-- (e) currency. -/
  | currency (collectorsItem : Bool)
  /-- (f) shares and securities. -/
  | securities (managementOrSafekeeping titleToGoods propertyRights : Bool)
  /-- (g) special investment funds as defined by the State. -/
  | fundManagement (specialFund : Bool)
  /-- (h) postage and fiscal stamps at face value. -/
  | stamps (atFaceValue validInTerritory : Bool)
  /-- (i) betting and gambling, within the national conditions. -/
  | gambling (withinNationalConditions : Bool)
  /-- (j) buildings other than new ones. -/
  | building (beforeFirstOccupation : Bool)
  /-- (k) unbuilt land other than building land. -/
  | land (buildingLand : Bool)
  /-- (l) letting of immovable property. -/
  | letting (kind : Fin 5)
  deriving DecidableEq, Repr

/-- Art. 135(2)(a) to (d): lettings excluded: hotels and camping, parking, permanently installed
    machinery, safes; index 4 is any other letting. -/
def lettingExcluded (kind : Fin 5) : Bool := decide (kind.val < 4)

/-- Art. 135. `furtherExclusion` is a national exclusion of a letting (Art. 135(2), last
    subparagraph). -/
def OtherActivity.exempt (furtherExclusion : Bool) : OtherActivity → Bool
  | .insurance => true
  | .credit m | .guarantee m => !m
  | .payments d => !d
  | .currency c => !c
  | .securities m t p => !m && !t && !p
  | .fundManagement s => s
  | .stamps f v => f && v
  | .gambling n => n
  | .building n => !n
  | .land b => !b
  | .letting k => !lettingExcluded k && !furtherExclusion

/-- Art. 135(1)(d): debt collection is always taxed. -/
theorem debt_collection_taxed (b : Bool) : (OtherActivity.payments true).exempt b = false := rfl

/-- Art. 137: transactions for which a State may give an option for taxation: points (b) to (g),
    buildings, land and letting. Insurance, stamps and gambling are out. -/
def OtherActivity.optionPossible : OtherActivity → Bool
  | .insurance | .stamps _ _ | .gambling _ => false
  | _ => true

/-- Arts. 135 and 137: exempt unless the option is available and exercised. -/
def OtherActivity.finallyExempt (a : OtherActivity) (stateGrantsOption exercised : Bool) : Bool :=
  a.exempt false && !(a.optionPossible && stateGrantsOption && exercised)

/-- Art. 136: resale of goods used solely for an exempt activity without deduction, or whose VAT was
    excluded from deduction under Art. 176. -/
def resaleExempt (solelyExemptUse gaveDeduction excluded176 : Bool) : Bool :=
  (solelyExemptUse && !gaveDeduction) || excluded176

/-- Art. 136a: supply to a platform deemed supplier under Art. 14a(2). -/
def supplyToPlatformExempt (deemed14a2 : Bool) : Bool := deemed14a2

/-! ## Intra-Community transactions (Arts. 138 to 142) -/

/-- Arts. 138 and 139: an intra-Community supply. -/
structure IntraSupply where
  origin : MemberState
  destination : MemberState
  /-- Art. 138(1)(a): taxable person or non-taxable legal person acting as such. -/
  customerQualifies : Bool
  /-- Art. 138(1)(b): State that issued the VAT number given to the supplier, if any. -/
  customerNumber : Option MemberState
  /-- Art. 138(1a): correct recapitulative statement, or shortcoming duly justified. -/
  statementInOrder : Bool
  /-- Art. 139(1): the supplier uses the small enterprise exemption of Art. 284. -/
  supplierSmall : Bool := false
  /-- Art. 139(1): the customer's acquisitions are not taxed (Art. 3(1)). -/
  customerUntaxed : Bool := false
  /-- Art. 139(3): margin scheme, auction scheme or transitional arrangements for transport. -/
  marginScheme : Bool := false
  deriving Repr

/-- Art. 138(1), (1a) and Art. 139(1), (3): exemption of an ordinary supply. -/
def IntraSupply.exempt (s : IntraSupply) : Bool :=
  s.origin != s.destination && s.customerQualifies
    && (s.customerNumber.any (· != s.origin)) && s.statementInOrder
    && !s.supplierSmall && !s.customerUntaxed && !s.marginScheme

/-- Art. 138(1)(b): no VAT number communicated, no exemption. -/
theorem no_number_no_exemption (s : IntraSupply) (h : s.customerNumber = none) :
    s.exempt = false := by simp [IntraSupply.exempt, h]

/-- Art. 138(1a): no recapitulative statement, no exemption. -/
theorem no_statement_no_exemption (s : IntraSupply) (h : s.statementInOrder = false) :
    s.exempt = false := by simp [IntraSupply.exempt, h]

/-- Art. 138(2): other exempt supplies. -/
inductive OtherIntraSupply where
  /-- (a) new means of transport, to customers outside paragraph 1, private persons included. -/
  | newTransport (customerOutsideParagraph1 : Bool)
  /-- (b) excise goods moved under the excise procedure, to customers with untaxed acquisitions. -/
  | excise (customerUntaxed exciseProcedure supplierSmall marginScheme : Bool)
  /-- (c) transfer that would have been exempt between two persons. -/
  | transfer (wouldBeExempt marginScheme : Bool)
  deriving DecidableEq, Repr

/-- Arts. 138(2) and 139(2), (3): a small enterprise may still sell a new car with exemption, since
    Art. 139 does not mention point (a). -/
def OtherIntraSupply.exempt : OtherIntraSupply → Bool
  | .newTransport c => c
  | .excise c p s m => c && p && !s && !m
  | .transfer w m => w && !m

/-- Art. 140: exempt acquisitions: (a) the domestic supply is always exempt; (b) the importation is
    always exempt under the listed points of Art. 143(1); (c) full refund under Arts. 170, 171. -/
def acquisitionExempt (supplyAlwaysExempt importAlwaysExempt fullRefund : Bool) : Bool :=
  supplyAlwaysExempt || importAlwaysExempt || fullRefund

/-- Art. 140(b): points of Art. 143(1) that count: not (ca) nor (d). -/
def importPointFor140 (point : String) : Bool :=
  ["a", "b", "c", "e", "f", "fa", "fb", "g", "ga", "h", "i", "j", "k", "l"].contains point

/-- Art. 141: triangular transaction: supplier in `departure`, intermediary identified in
    `numberState`, final customer in `arrival`. -/
structure Triangle where
  departure : MemberState
  numberState : MemberState
  arrival : MemberState
  /-- (a) -/
  intermediaryEstablishedAtArrival : Bool
  /-- (b) -/
  acquiredForResaleThere : Bool
  /-- (c) goods sent directly to the final customer. -/
  directTransport : Bool
  /-- (d) -/
  customerIdentifiedAtArrival : Bool
  /-- (e) final customer designated as liable under Art. 197. -/
  customerLiable : Bool
  deriving Repr

/-- Art. 141(a) to (e): no VAT on the intermediary's acquisition at arrival. -/
def Triangle.simplified (t : Triangle) : Bool :=
  !t.intermediaryEstablishedAtArrival && t.numberState != t.arrival && t.acquiredForResaleThere
    && t.directTransport && t.departure != t.numberState && t.customerIdentifiedAtArrival
    && t.customerLiable

/-- Art. 141(c): goods must not start from the State whose number the intermediary uses. -/
theorem triangle_distinct (t : Triangle) (h : t.simplified = true) :
    t.numberState ≠ t.arrival ∧ t.departure ≠ t.numberState := by
  simp only [Triangle.simplified, Bool.and_eq_true, bne_iff_ne] at h
  exact ⟨h.1.1.1.1.1.2, h.1.1.2⟩

/-- Art. 142: transport of goods to, from or between the islands of the Azores and Madeira. -/
def islandTransportExempt (goods fromIslands toIslands : Bool) : Bool :=
  goods && (fromIslands || toIslands)

/-! ## Importation (Arts. 143 to 145) -/

/-- Art. 143(1): grounds of exemption on importation. -/
inductive ImportGround where
  /-- (a) -/
  | domesticSupplyAlwaysExempt
  /-- (b), (c): travellers, final importations, small consignments, also from third territories. -/
  | reliefDirectives
  /-- (ca) one-stop scheme for imports: number provided at the latest with the declaration. -/
  | iossDeclared (numberProvided : Bool)
  /-- (d) onward exempt supply to another Member State, with the data of paragraph 2. -/
  | onwardSupply (importerNumber customerNumber : Bool) (evidence evidenceOnRequest : Bool)
  /-- (e) reimportation by the exporter in the same state, free of duty. -/
  | returned (byExporter sameState dutyFree : Bool)
  /-- (f), (fa), (g): diplomatic, Union and international bodies. -/
  | privileged (withinLimits : Bool)
  /-- (fb) COVID-19 purchases of the Commission or an agency, not resold. -/
  | covidResponse (onwardSupplies : Bool)
  /-- (ga), (h), (i): armed forces. -/
  | armedForces (ownUseOrMesses : Bool)
  /-- (j) catches of sea fishing undertakings before any supply. -/
  | catches (preservedForMarketing alreadySupplied : Bool)
  /-- (k) gold by central banks. -/
  | centralBankGold
  /-- (l) gas, electricity, heat or cooling through networks. -/
  | networkEnergy
  deriving DecidableEq, Repr

/-- Art. 143(1) and (2). For point (d) the importer gives its own number, the customer's number and
    evidence of transport, the last only on request where the State so provides. -/
def ImportGround.exempt : ImportGround → Bool
  | .domesticSupplyAlwaysExempt | .reliefDirectives | .centralBankGold | .networkEnergy => true
  | .iossDeclared n => n
  | .onwardSupply i c e r => i && c && (e || r)
  | .returned b s d => b && s && d
  | .privileged w => w
  | .covidResponse o => !o
  | .armedForces u => u
  | .catches _ s => !s

/-- Art. 143(2): without the customer's VAT number the onward supply exemption fails. -/
theorem onward_needs_number (i e r : Bool) : (ImportGround.onwardSupply i false e r).exempt = false := by
  cases i <;> rfl

/-- Art. 144: services relating to an importation, their value being in the taxable amount. -/
def importServiceExempt (inTaxableAmount86 : Bool) : Bool := inTaxableAmount86

/-- Arts. 145, 150 and 166: the Commission proposes detailed rules; meanwhile States keep their
    provisions (Art. 145(2)), which must be notified (Art. 145(3)), and may limit the scope of
    points (a) and (b) of Art. 148 (Art. 150(2)). -/
def nationalLimitAllowed (commonRulesInForce : Bool) (article : Nat) (point : String) : Bool :=
  !commonRulesInForce &&
    (article == 143 || article == 144 || (article == 148 && (point == "a" || point == "b")))

/-! ## Exportation (Arts. 146 and 147) -/

/-- Art. 146(1). -/
inductive Export where
  /-- (a) transport by or for the vendor. -/
  | byVendor
  /-- (b) transport by or for a customer not established in the territory. -/
  | byCustomer (established equipsPrivateTransport : Bool)
  /-- (c) approved humanitarian, charitable or teaching bodies. -/
  | approvedBody (approved : Bool)
  /-- (d) work on goods acquired or imported for that purpose, then sent out. -/
  | workOnGoods (acquiredForWork leaves : Bool)
  /-- (e) services directly connected with exports or with goods under Arts. 61 and 157(1)(a). -/
  | connectedService (directlyConnected exemptUnder132or135 : Bool)
  deriving DecidableEq, Repr

/-- Art. 146(1): exemption with deduction. -/
def Export.exempt : Export → Bool
  | .byVendor => true
  | .byCustomer e p => !e && !p
  | .approvedBody a => a
  | .workOnGoods a l => a && l
  | .connectedService c x => c && !x

/-- Art. 146(2): only the exemption of point (c) may take the form of a refund. -/
def Export.refundAllowed : Export → Bool
  | .approvedBody _ => true
  | _ => false

/-- Art. 147: goods in the personal luggage of a traveller. -/
structure TravellerSale where
  establishedInCommunity : Bool
  supplied : Date
  leftCommunity : Date
  /-- Total value including VAT, in cents. -/
  value : Nat
  endorsedByCustoms : Bool
  deriving Repr

/-- Art. 147(1)(b): last day: the end of the third month following that of the supply. -/
def travellerDeadline (supplied : Date) : Date :=
  let m := (Date.mk supplied.year supplied.month 1).addMonths 3
  ⟨m.year, m.month, daysInMonth m.year m.month⟩

/-- Art. 147(1)(c): EUR 175, which must be exceeded; a State may set a lower amount. -/
def travellerThreshold : Nat := 17500

/-- Art. 147: exemption; `lower` is the lower national threshold, if any. -/
def TravellerSale.exempt (t : TravellerSale) (lower : Option Nat) : Bool :=
  !t.establishedInCommunity && t.leftCommunity ≤ travellerDeadline t.supplied
    && t.value > min travellerThreshold (lower.getD travellerThreshold) && t.endorsedByCustoms

/-! ## International transport (Arts. 148 to 150) -/

/-- Art. 148(a): qualifying vessels. -/
inductive Vessel where
  /-- High seas, passengers for reward or commercial, industrial or fishing activities. -/
  | highSeasCommercial
  | rescue
  | inshoreFishing
  /-- (b) CN 8906 10 00. -/
  | fighting (boundAbroad : Bool)
  | pleasure
  deriving DecidableEq, Repr

/-- Art. 148: what is supplied for the vessel or aircraft. -/
inductive TransportSupply where
  | fuel
  | provisions
  /-- (c), (f): supply, repair, charter, hire, equipment. -/
  | vesselItself
  /-- (d), (g): other services for its direct needs or those of its cargo. -/
  | directNeeds
  deriving DecidableEq, Repr

/-- Art. 148(a) to (d): vessels. -/
def vesselExempt (v : Vessel) (s : TransportSupply) : Bool :=
  match v, s with
  | .highSeasCommercial, _ | .rescue, _ => true
  | .inshoreFishing, .provisions => false
  | .inshoreFishing, _ => true
  | .fighting b, .fuel | .fighting b, .provisions => b
  | .fighting _, _ => false
  | .pleasure, _ => false

/-- Art. 148(e) to (g): aircraft: the airline must operate for reward, chiefly on international
    routes; the test bears on the airline, not on the individual flight. -/
def aircraftExempt (forReward chieflyInternational : Bool) (_ : TransportSupply) : Bool :=
  forReward && chieflyInternational

/-- Art. 149: Portugal may treat transport between the Azores, Madeira and the mainland as
    international. -/
def portugueseTransportInternational (optionUsed concernsAutonomousRegions : Bool) : Bool :=
  optionUsed && concernsAutonomousRegions

/-! ## Transactions treated as exports (Arts. 151 to 153) -/

/-- Art. 151(1): beneficiaries. -/
inductive Beneficiary where
  /-- (a) -/
  | diplomatic
  /-- (aa) Union institutions, ECB, EIB and bodies under the Protocol. -/
  | unionBody
  /-- (ab) Commission or agency, COVID-19 response. -/
  | covidPurchaser
  /-- (b) -/
  | internationalBody
  /-- (ba), (bb), (c), (d): forces of `flag` for a supply to `host`. -/
  | armedForces (flag host : String)
  /-- (e) United Kingdom forces in Cyprus. -/
  | ukForcesCyprus
  deriving DecidableEq, Repr

/-- Art. 151(1): (ba) to (d): the forces must be those of a State other than the host. -/
def Beneficiary.eligible (withinLimits onwardSupplies : Bool) : Beneficiary → Bool
  | .covidPurchaser => !onwardSupplies
  | .armedForces f h => f != h && withinLimits
  | _ => withinLimits

/-- Art. 151(1), second subparagraph: host State limitations may apply to all but point (ab). -/
def Beneficiary.hostLimitsApply : Beneficiary → Bool
  | .covidPurchaser => false
  | _ => true

/-- Art. 151(2): refund instead of direct exemption, for goods staying in the State and services. -/
def refundInstead (goodsLeaveState service : Bool) : Bool := service || !goodsLeaveState

/-- Arts. 151a(1), (2) and (6): forms of exemption certificate. -/
inductive Certificate where
  | electronic
  /-- Annex II to Implementing Regulation 282/2011. -/
  | paperAnnexII
  /-- Any other national system, when the VAT is due in the host State. -/
  | otherNational
  | none
  deriving DecidableEq, Repr

/-- Art. 151a: admissible certificate on a date: electronic from 1 July 2032, other forms by option
    until 30 June 2032; none needed for a refund by the host State. -/
def Certificate.accepted (c : Certificate) (on : Date) (dueInHost refundByHost : Bool) : Bool :=
  let transitional := decide (on ≤ (⟨2032, 6, 30⟩ : Date))
  match c with
  | .electronic => true
  | .paperAnnexII => transitional
  | .otherNational => transitional && dueInHost
  | .none => refundByHost && dueInHost

/-- Art. 151a(3): minimum data set of the electronic certificate. -/
inductive CertificateField where
  | beneficiary | certifyingAuthority | declarationOfUse | descriptionQuantityValue
  | hostCertification | supplier
  deriving DecidableEq, Repr

/-- Art. 151a(3): a certificate is complete when each field is present. -/
def certificateComplete (fields : List CertificateField) : Bool :=
  [CertificateField.beneficiary, .certifyingAuthority, .declarationOfUse,
    .descriptionQuantityValue, .hostCertification, .supplier].all fields.contains

/-- Art. 151a(1) and (5): who signs: the beneficiary, and the host State unless it dispenses with its
    signature for official use, a dispensation withdrawn in case of abuse. -/
def hostSignatureNeeded (officialUse dispensed abuse : Bool) : Bool :=
  !(officialUse && dispensed && !abuse)

/-- Arts. 151(3) and 151b: VAT the beneficiary must pay when the conditions are not met or the use
    changes. -/
def beneficiaryOwes (vat : Nat) (conditionsMet usedAsIntended : Bool) : Nat :=
  if conditionsMet && usedAsIntended then 0 else vat

/-- Art. 152: gold supplied to central banks. -/
def goldToCentralBankExempt (centralBank : Bool) : Bool := centralBank

/-- Art. 153: intermediaries in the name and on behalf of another, in transactions of Chapters 6 to
    8 or outside the Community; not travel agents for services in other Member States. -/
def intermediaryExempt (inNameOfOther chapters6to8 outsideCommunity travelAgentOtherState : Bool) :
    Bool := inNameOfOther && (chapters6to8 || outsideCommunity) && !travelAgentOtherState

/-! ## Warehousing and international trade (Arts. 154 to 166) -/

/-- Arts. 156 to 158: where the goods are intended to be placed. -/
inductive Placement where
  /-- Art. 156(1)(a) to (c). -/
  | temporaryStorage | freeZone | customsWarehouse | inwardProcessing
  /-- Art. 156(1)(d) and (e). -/
  | drillingPlatform
  /-- Arts. 154 and 157: warehouse other than customs. -/
  | otherWarehouse (exciseGoods retail : Bool) (derogation158 : Option (Fin 3))
  deriving DecidableEq, Repr

/-- Art. 154: definition of such a warehouse: the excise tax warehouse for excise goods, the place
    defined by the State for the others. -/
def warehouseDefinedBy (exciseGoods : Bool) : String :=
  if exciseGoods then "excise tax warehouse" else "national definition"

/-- Arts. 157(2) and 158: goods not subject to excise and meant for retail sale cannot use a non-
    customs warehouse, except for tax-free shops, travellers on board to third countries, and
    supplies exempt under Art. 151. -/
def Placement.lawful : Placement → Bool
  | .otherWarehouse excise retail d => excise || !retail || d.isSome
  | _ => true

/-- Art. 158(3): a tax-free shop lies in an airport or port and is approved. -/
def taxFreeShop (inAirportOrPort approved : Bool) : Bool := inAirportOrPort && approved

/-- Art. 158(1)(a) and (b): journeys that count: to third territories or third countries. -/
def taxFreeJourney (destination : Scope.Territory) : Bool :=
  destination.classify != .community

/-- Art. 155: general conditions of all the options of the Section. -/
def section1Lawful (committeeConsulted finalUse : Bool) (vatOnExit vatIfTaxed : Nat) : Bool :=
  committeeConsulted && !finalUse && vatOnExit == vatIfTaxed

/-- Arts. 156 to 162: transactions a State may exempt while goods are in such a place. -/
inductive WarehouseTransaction where
  /-- Arts. 156, 157(1)(b): supply of goods to be placed there. -/
  | supplyForPlacement
  /-- Art. 157(1)(a): importation for a non-customs warehouse. -/
  | importationForPlacement
  /-- Art. 159: related services. -/
  | relatedService
  /-- Art. 160: supply of goods or services inside. -/
  | supplyInside
  /-- Art. 161: supply under temporary importation or transit. -/
  | supplyUnderTransit
  /-- Art. 162: intra-Community acquisition for placement: same treatment as a supply. -/
  | acquisitionForPlacement
  deriving DecidableEq, Repr

/-- Art. 162: the options taken for supplies extend to acquisitions. -/
def warehouseExempt (options : WarehouseTransaction → Bool) : WarehouseTransaction → Bool
  | .acquisitionForPlacement => options .supplyForPlacement
  | t => options t

/-- Art. 160(2): a State exempting supplies inside customs warehouses must offer non-customs
    warehouses for Annex V goods. -/
def mustOfferOtherWarehouse (exemptsInCustomsWarehouse annexVGoods : Bool) : Bool :=
  exemptsInCustomsWarehouse && annexVGoods

/-- Art. 163: when leaving the warehouse gives rise to importation, only one tax is charged. -/
def leavingWarehouse (importVat supplyVat : Nat) (givesRiseToImportation : Bool) : Nat :=
  if givesRiseToImportation then importVat else supplyVat

/-- Arts. 164 and 165: purchases free of VAT by an exporter: up to the exports of the preceding 12
    months, plus, by Art. 164(2), the exempt intra-Community supplies of the same period; a State may
    set a common maximum. -/
def exporterAllowance (exports intraSupplies : Nat) (maximum : Option Nat) : Nat :=
  match maximum with
  | some m => min m (exports + intraSupplies)
  | none => exports + intraSupplies

/-- Arts. 164 and 165: the part of new purchases that is exempt. -/
def exemptPurchases (allowance used purchase : Nat) : Nat := min purchase (allowance - used)

/-- Art. 164: the exempt purchases never exceed the allowance. -/
theorem allowance_respected (a u p : Nat) (h : u ≤ a) : u + exemptPurchases a u p ≤ a := by
  unfold exemptPurchases; omega

/-! ## Worked examples -/

example : publicInterestExempt .recognised .education false ⟨true, false, false, false⟩
    ⟨false, true, true, true⟩ true false = false := by decide
example : (OtherActivity.letting 1).exempt false = false := by decide
example : (OtherActivity.letting 4).finallyExempt true true = false := by decide
example : ({ origin := .FR, destination := .DE, customerQualifies := true, customerNumber := some .IT,
             statementInOrder := true } : IntraSupply).exempt = true := by decide
example : (⟨.FR, .IT, .DE, false, true, true, true, true⟩ : Triangle).simplified = true := by decide
example : travellerDeadline ⟨2026, 10, 5⟩ = ⟨2027, 1, 31⟩ := by decide +kernel
example : (⟨false, ⟨2026, 10, 5⟩, ⟨2027, 1, 31⟩, 17501, true⟩ : TravellerSale).exempt none = true := by
  decide +kernel
example : (⟨false, ⟨2026, 10, 5⟩, ⟨2027, 1, 31⟩, 17500, true⟩ : TravellerSale).exempt none = false := by
  decide +kernel
example : vesselExempt .inshoreFishing .provisions = false := rfl
example : Certificate.paperAnnexII.accepted ⟨2032, 7, 1⟩ true false = false := by decide
example : (Placement.otherWarehouse false true none).lawful = false := rfl
example : exemptPurchases (exporterAllowance 500000 200000 (some 600000)) 550000 80000 = 50000 := by
  decide

end EuLaw.Tax.VAT.Exemptions
