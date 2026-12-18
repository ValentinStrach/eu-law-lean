import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.DelegationClause
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2015/936: common rules for textile imports

Regulation (EU) 2015/936 of the European Parliament and of the Council of 9 June 2015 on common
rules for imports of textile products from certain third countries not covered by bilateral
agreements, protocols or other arrangements, or by other specific Union import rules (recast),
OJ L 160, 25.6.2015, p. 1, ELI http://data.europa.eu/eli/reg/2015/936/oj.

Version used: consolidated text 02015R0936-20180226, checked on 18 December 2026. It incorporates
Regulation (EU) 2017/354 (M1, OJ L 57, 3.3.2017, p. 31) and Commission Delegated Regulation (EU)
2018/173 (M2, OJ L 32, 6.2.2018, p. 12). M1 repealed Chapter V (Arts. 25 to 29, outward
processing traffic), deleted the former paragraphs 2 to 4 of Art. 4 (leaving Art. 4(1) on
re-imports after processing), reduced Annexes II, III and IV to the Democratic People's Republic
of Korea, and added the four-month extension in Art. 31(6) for delegated acts under Art. 3(3)
and Art. 12(3). M2 updated the CN 2017 codes and the equivalence table in Annex I.

## Checked figures and rules

* Art. 1: scope: textile products in Section XI of Part Two of the Combined Nomenclature and
  other textile products listed in Annex I, originating in third countries not covered by
  bilateral agreements, protocols, other arrangements or other specific Union import rules;
  classification in Annex I categories, except the Section B CN codes; origin according to the
  relevant Union rules in force.
* Art. 2: imports of products referred to in Art. 1 and originating in third countries other
  than those listed in Annex II are free and not subject to any quantitative restriction,
  without prejudice to Chapter III measures and specific common import rules.
* Art. 3: Annex III products and countries are subject to the annual quantitative limits in
  Annex III (Art. 3(1)); release for free circulation requires an import authorisation or
  equivalent document and is charged against the quantitative limit for the calendar year
  (Art. 3(2)); an Annex IV product may be imported only if the Commission establishes an annual
  quantitative limit by delegated act under Art. 31, based on previous trade flows or duly
  justified estimations (Art. 3(3)); other products from Annex II countries are free, subject to
  Chapter III measures and specific common import rules (Art. 3(4)).
* Art. 4: re-imports after processing in third countries other than those listed in Annex II
  are not subject to quantitative limits, without prejudice to Chapter III measures or specific
  common import rules (Art. 4(1), the only paragraph remaining after M1).
* Art. 5: the Committee referred to in Art. 30 may consider any matter relating to the
  application of the Regulation raised by the Commission or at the request of a Member State
  (Art. 5(1)); the Commission may adopt delegated acts under Art. 31 to adapt Annexes III to VI
  where problems are detected as regards their effective functioning (Art. 5(2)).
* Art. 6: Member States notify the Commission within 30 days following the end of each month of
  the total quantities imported during that month by country of origin, CN code and units
  (Art. 6(1)); export statistics by 31 March each year and production and consumption data
  under the examination procedure of Art. 30(3) (Art. 6(2)); the Commission may alter the time
  limits under Art. 30(3) (Art. 6(3)); in urgent cases referred to in Art. 13, Member States
  send the necessary import statistics and economic data without delay (Art. 6(4)).
* Art. 7: investigation on sufficient evidence, with Member States informed (Art. 7(1));
  information gathering and checks with importers, traders, agents, producers, trade
  associations and organisations, with staff of the Member State concerned assisting if it so
  wishes (Art. 7(2)); Member States provide information on market developments (Art. 7(3)); a
  compulsory oral hearing where the interested party applied in writing within the period in
  the notice, showing that it is actually likely to be affected and special reasons for an oral
  hearing (Art. 7(4)); findings on the basis of facts available where information is not
  supplied within a reasonable period or the investigation is significantly impeded (Art. 7(5));
  a Member State requesting action is informed after consultations where evidence is
  insufficient (Art. 7(6)).
* Art. 8: report to the Art. 30 Committee at the end of the investigation (Art. 8(1)); closure
  by the examination procedure of Art. 30(3) with the main conclusions where no Union
  surveillance or safeguard measure is necessary (Art. 8(2)); measures under Chapter III where
  they are necessary (Art. 8(3)).
* Art. 9: information used only for the purpose for which it was requested (Art. 9(1)); no
  disclosure of confidential information without specific permission, reasons in each request
  for confidentiality, and disregard of an unjustified request where the supplier wishes
  neither publication nor disclosure in general terms or in the form of a summary (Art. 9(2));
  information is confidential if disclosure is likely to have a significantly adverse effect on
  the supplier or source (Art. 9(3)); reference to general information and to the reasons of
  decisions remains possible while taking account of the legitimate interest in business secrets
  (Art. 9(4)).
* Art. 10: examination factors: volume of imports, absolute or relative to Union production or
  consumption (Art. 10(1)(a)); prices and significant undercutting (Art. 10(1)(b)); the ten
  impact factors: production, capacity utilisation, stocks, sales, market share, prices,
  profits, return on capital employed, cash flow and employment (Art. 10(1)(c)); account taken
  of the particular economic system of Annex II countries (Art. 10(2)); for a threat of serious
  injury, whether development into actual injury is clearly foreseeable, with the rate of
  increase of exports and export capacity and the likelihood that exports will go to the Union
  (Art. 10(3)).
* Art. 11: retrospective or prior Union surveillance at the request of a Member State or on
  the Commission's own initiative, under the advisory procedure of Art. 30(2), for non-Annex II
  imports threatening injury to Union production (Art. 11(1)(a) and (b)), and for liberalised
  Annex II imports threatening injury or where Union economic interests so require
  (Art. 11(2)(a) and (b)); such measures are as a rule of limited validity (Art. 11(3)).
* Art. 12: safeguard measures altering import rules so that release for free circulation
  requires an import authorisation, for non-Annex II imports in increased quantities or under
  such conditions as cause serious injury or actual threat thereof (Art. 12(1)), and for
  liberalised Annex II imports threatening injury or where Union economic interests so require
  (Art. 12(2)); delegated acts under Art. 31 (Art. 12(3)); measures apply to every product put
  into free circulation after their entry into force, without preventing release of products
  already shipped whose destination cannot be changed and, where a surveillance document is
  required, accompanied by it (Art. 12(4)); measures may be confined to one or more regions
  under Art. 16 (Art. 12(4)).
* Art. 13: the urgency procedure of Art. 32 applies to delegated acts under Art. 12(3) where
  absence of measures would cause irreparable damage to the Union industry, the conditions of
  Art. 12(1) and (2) are met, an Annex I category not subject to any quantitative restriction
  should be subject to quantitative limits or prior or retrospective surveillance measures, and
  imperative grounds of urgency so require.
* Art. 14: products under prior Union surveillance or safeguard measures may be put into free
  circulation only on production of a surveillance document (Art. 14(1)); for prior Union
  surveillance the document is issued free of charge within a maximum of 5 working days of
  receipt of the application, for any quantity requested, with the application deemed received
  no later than 3 working days after submission unless proven otherwise, on the Annex VI form,
  with Art. 21 applying mutatis mutandis (Art. 14(1)); safeguard measures follow Chapter IV
  (Art. 14(1)); further information may be required (Art. 14(2)); validity throughout the
  territory in which the Treaty applies, regardless of the issuing Member State
  (Art. 14(3)); no use beyond the expiry fixed at the same time and by the same procedure
  (Art. 14(4)); certificate of origin where the decision requires it (Art. 14(5)); a regional
  safeguard import authorisation may replace the surveillance document (Art. 14(6)).
* Art. 15: under the advisory procedure of Art. 30(2), where the Art. 12(2) situation is likely
  to arise, the Commission may reduce the validity of surveillance documents, make their issue
  subject to conditions and exceptionally a revocation clause, or subject issue to the prior
  information and consultation procedure of Arts. 6 and 8.
* Art. 16: regional surveillance or safeguard measures may be authorised exceptionally after
  examining alternative solutions, where the conditions are met in one or more regions and
  regional measures are more appropriate than Union-wide measures; they must be temporary and,
  as far as possible, not disrupt the internal market, and follow the procedure of Arts. 10 to
  12.
* Art. 17: notification of quantities covered by requests for import authorisations
  (Art. 17(1)); confirmation of available quantities in chronological order, first come first
  served (Art. 17(2)); division into tranches, maximum amounts per allocation and a reserve for
  requests supported by evidence of past import performance under the examination procedure of
  Art. 30(3) (Art. 17(3)); electronic communication in the integrated network unless imperative
  technical reasons (Art. 17(4)); immediate notification of unused quantities, which are
  automatically transferred to the remaining total Union quantitative limit (Art. 17(5));
  implementing measures under Art. 30(3) (Art. 17(6)).
* Art. 18: any Union importer may apply to the competent authority of the Member State of its
  choice regardless of establishment (Art. 18(1)); documentary evidence of previous imports per
  category and third country where necessary for the Art. 17(3) reserve (Art. 18(2)).
* Art. 19: import authorisations issued within 5 working days of notification of the Commission
  decision or within the time limit set by the Commission, and the Commission informed within
  10 working days of issue (Art. 19).
* Art. 20: under the examination procedure of Art. 30(3), import authorisations may be made
  conditional upon lodging a security where necessary.
* Art. 21: authorisations valid throughout the Treaty territory regardless of the place of
  import (Art. 21(1)); temporary regional limits do not preclude importation of products
  shipped before their introduction (Art. 21(1)); validity of 9 months as amended by M1,
  modifiable where necessary under Art. 30(3) (Art. 21(2)); application forms and electronic
  submission with all documents and evidence available (Art. 21(3)); electronic authorisations
  and replacement by paper only after cancellation of the electronic one (Art. 21(4)); release
  of products held by competent authorities, in particular in bankruptcy or similar
  proceedings, where no valid authorisation is available, under Art. 30(3) (Art. 21(5)).
* Art. 22: import authorisations are not loaned or transferred, for consideration or free of
  charge, by the person named, without prejudice to specific provisions under Art. 30(3).
* Art. 23: validity of wholly or partly unused import authorisations may be extended, if enough
  quantities are available, in accordance with the examination procedure of Art. 30(3).
* Art. 24: competent authorities inform the Commission within 30 days following the end of
  each month of quantities of products subject to Union quantitative limits imported in the
  preceding month.
* Arts. 25 to 29 were deleted by M1 (Regulation (EU) 2017/354), so the Chapter V rules on
  outward processing traffic are not modelled. The active articles are Arts. 1 to 24 and
  Arts. 30 to 37.
* Art. 30: the Commission is assisted by the Textile Committee, a committee within the meaning
  of Regulation (EU) No 182/2011 (Art. 30(1)); Art. 4 of that Regulation applies for the
  advisory procedure (Art. 30(2)); Art. 5 applies for the examination procedure (Art. 30(3)).
* Art. 31: delegation for 5 years from 20 February 2014 for delegated acts under Art. 3(3),
  Art. 5(2), Art. 12(3), Art. 13 and Art. 35, with a report not later than 9 months before the
  end and tacit extension for identical periods unless Parliament or Council opposes not later
  than 3 months before the end of each period (Art. 31(2), as amended by M1); revocation at
  any time, effective the day following publication of the decision or a later specified date,
  without affecting delegated acts already in force (Art. 31(3)); simultaneous notification to
  Parliament and Council (Art. 31(4)); a 2-month objection period, extendable by 2 months, for
  acts under Art. 5(2), Art. 13 and Art. 35 (Art. 31(5)); a 2-month objection period,
  extendable by 4 months, for acts under Art. 3(3) or Art. 12(3) (Art. 31(6), as amended by
  M1).
* Art. 32: urgency procedure: delegated acts enter into force without delay and apply as long
  as no objection is expressed; the notification states the reasons for urgency; either
  Parliament or Council may object under Art. 31(5) or (6); the Commission then repeals the act
  without delay following notification of the objection.
* Art. 33: fulfilment of obligations under agreements with third countries is not precluded
  (Art. 33(1)); national prohibitions, quantitative restrictions or surveillance measures on
  the listed public morality, public policy, public security, health and life, national
  treasures, and industrial and commercial property grounds (Art. 33(2)(a)), special foreign
  exchange formalities (Art. 33(2)(b)) and formalities under international agreements
  (Art. 33(2)(c)); the Commission is informed, immediately on adoption in cases of extreme
  urgency.
* Art. 34: the Commission includes information on implementation of the Regulation in its
  annual report on trade defence measures under Art. 22a of Regulation (EC) No 1225/2009.
* Art. 35: delegated acts under Art. 31 may amend the relevant Annexes to take account of the
  conclusion, amendment or expiry of agreements or arrangements with third countries, or of
  amendments to Union rules on statistics, customs arrangements or common rules for imports.
* Art. 36: Regulation (EC) No 517/94 is repealed; references to it are construed as references
  to this Regulation and read with the Annex VIII correlation table.
* Art. 37: entry into force on the twentieth day following publication in the Official Journal
  on 25 June 2015, i.e. 15 July 2015; binding in its entirety and directly applicable in all
  Member States.
* Annexes: Annex II lists only the Democratic People's Republic of Korea after M1; the 48
  annual quantitative limits of Annex III are encoded in full. The classification tables of
  Annex I, the Annex IV category list, the Annex VI surveillance document particulars, the
  Annex VII repealed act and amendments, and the Annex VIII correlation table are not
  reproduced in full; only the conditions and references implementing them are modelled.

## Representation and assumptions

Time limits use Regulation 1182/71 with the holidays of the institution as a parameter.
Working-day deadlines use `addWorkingDays` of `EuLaw.Institutions.AccessToDocuments`. Durations
of validity (the 9 months of Art. 21(2)) are calendar anniversaries without the Art. 3(4)
extension. The 5-year delegation period and the report and opposition dates of Art. 31(2) are
calendar months from 20 February 2014. Qualitative findings (sufficient evidence, serious
injury, threat, particular economic system, union interest, necessity, effective functioning,
appropriateness, extreme urgency) are Boolean inputs. The Annex III quantities are in whole
units (tonnes, thousand pieces or thousand pairs). The strict "first come, first served" model
does not confirm a later request before the earlier one. Art. 31(5) and (6) objection periods
are computed both with `DelegationClause` and under Regulation 1182/71.
-/

namespace EuLaw.Trade.TextileImports

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions
open EuLaw.Institutions.AccessToDocuments
  (addWorkingDays addWorkingDays_add le_addWorkingDays addWorkingDays_mono)
open EuLaw.Institutions.DelegationClause

/-! ## Scope and free importation (Arts. 1 and 2) -/

/-- Art. 1(1): a textile product and the scope conditions. -/
structure Product where
  /-- The product falls within Section XI of Part Two of the Combined Nomenclature. -/
  sectionXI : Bool
  /-- The product is one of the other textile products listed in Annex I. -/
  annexIOther : Bool
  /-- The product is covered by a bilateral agreement, protocol, arrangement or specific rule. -/
  coveredByAgreementOrSpecificRule : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1): the Regulation applies to textile products of the Combined Nomenclature Section XI
    or other textile products listed in Annex I, originating in third countries, and not covered
    by bilateral agreements, protocols, other arrangements or other specific Union import rules. -/
def Product.inScope (p : Product) : Bool :=
  (p.sectionXI || p.annexIOther) && !p.coveredByAgreementOrSpecificRule

/-- Art. 1(2): classification into Annex I categories for Section XI products, excluding the CN
    codes listed in Section B of Annex I. -/
def classifiedInCategories (sectionXI annexISectionB annexIOther : Bool) : Bool :=
  (sectionXI && !annexISectionB) || annexIOther

/-- Art. 1(2): a Section B CN code is excluded from the Section XI category classification. -/
theorem sectionB_code_excluded (annexIOther : Bool) :
    classifiedInCategories true true annexIOther = annexIOther := by
  simp [classifiedInCategories]

/-- Art. 1(3): origin is controlled by the relevant Union rules in force. -/
structure OriginCheck where
  unionRulesInForce : Bool
  established : Bool
  deriving DecidableEq, Repr

/-- Art. 1(3): originating products require the Union origin rules in force and proof thereof. -/
def OriginCheck.originating (o : OriginCheck) : Bool :=
  o.unionRulesInForce && o.established

/-- Art. 1(3): without the Union origin rules in force an origin cannot be established. -/
theorem no_origin_without_rules (o : OriginCheck) (h : o.unionRulesInForce = false) :
    o.originating = false := by
  simp [OriginCheck.originating, h]

/-- Art. 1(1), Art. 2, Art. 3(1) and 3(4): the import situation. -/
structure ImportCase where
  /-- The product is within the scope of the Regulation (Art. 1(1)). -/
  inScope : Bool
  /-- The third country of origin is listed in Annex II. -/
  countryInAnnexII : Bool
  /-- The product and country are listed in Annex III. -/
  productInAnnexIII : Bool
  /-- The product and country are listed in Annex IV. -/
  productInAnnexIV : Bool
  /-- An annual quantitative limit under Art. 3(3) has been established. -/
  annualLimitEstablished : Bool
  /-- A measure under Chapter III applies to the product. -/
  chapterIIIMeasure : Bool
  /-- A specific common import rule applies. -/
  specificRule : Bool
  /-- An import authorisation or equivalent document is presented. -/
  authorisationPresent : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): annual quantitative limit established in Annex III. -/
def ImportCase.hasAnnexIIILimit (c : ImportCase) : Bool :=
  c.inScope && c.productInAnnexIII

/-- Art. 3(3): an Annex IV product is covered by the requirement of an established annual limit. -/
def ImportCase.annexIVPermitted (c : ImportCase) : Bool :=
  c.inScope && c.productInAnnexIV && c.annualLimitEstablished

/-- Art. 3(2): release for free circulation of Annex III products, or of Annex IV products with
    an established limit, requires an import authorisation or equivalent document. -/
def ImportCase.requiresImportAuthorisation (c : ImportCase) : Bool :=
  c.hasAnnexIIILimit || c.annexIVPermitted

/-- Art. 3(3): Annex IV products may be imported only if an annual quantitative limit is
    established by the Commission. -/
def ImportCase.annexIVConditionMet (c : ImportCase) : Bool :=
  !c.productInAnnexIV || c.productInAnnexIII || c.annualLimitEstablished

/-- Art. 2: imports from third countries other than Annex II countries are free, not subject to
    quantitative restrictions, without prejudice to Chapter III and specific common import
    rules. -/
def ImportCase.freeImport (c : ImportCase) : Bool :=
  c.inScope && !c.countryInAnnexII && !c.chapterIIIMeasure && !c.specificRule &&
    !c.hasAnnexIIILimit && !c.productInAnnexIV

/-- Art. 3(4): other products of Annex II countries are free, subject to Chapter III and specific
    common import rules. -/
def ImportCase.freeImportAnnexII (c : ImportCase) : Bool :=
  c.inScope && c.countryInAnnexII && !c.hasAnnexIIILimit && !c.productInAnnexIV &&
    !c.chapterIIIMeasure && !c.specificRule

/-- Art. 2 and Art. 3(2), (3): release for free circulation is permitted where the product is in
    scope, the Annex IV condition is met, and an authorisation is present whenever required. -/
def ImportCase.releasePermitted (c : ImportCase) : Bool :=
  c.inScope && c.annexIVConditionMet &&
    (!c.requiresImportAuthorisation || c.authorisationPresent)

/-- Art. 2: a free import is not subject to an Annex III quantitative limit. -/
theorem freeImport_not_annexIII (c : ImportCase) (h : c.freeImport = true) :
    c.hasAnnexIIILimit = false := by
  cases hq : c.hasAnnexIIILimit <;> simp_all [ImportCase.freeImport]

/-- Art. 2: a free import is not an Annex IV product subject to Art. 3(3). -/
theorem freeImport_not_annexIV (c : ImportCase) (h : c.freeImport = true) :
    c.productInAnnexIV = false := by
  cases hq : c.productInAnnexIV <;> simp_all [ImportCase.freeImport]

/-- Art. 3(1) and (2): an Annex III product requires an import authorisation. -/
theorem annexIII_requires_authorisation (c : ImportCase)
    (h : c.hasAnnexIIILimit = true) : c.requiresImportAuthorisation = true := by
  simp [ImportCase.requiresImportAuthorisation, h]

/-- Art. 3(1) and (2): an Annex III product is not a free import. -/
theorem annexIII_not_free (c : ImportCase) (h : c.hasAnnexIIILimit = true) :
    c.freeImport = false := by
  simp [ImportCase.freeImport, h]

/-- Art. 3(2): without an authorisation, an Annex III product cannot be released for free
    circulation. -/
theorem annexIII_no_authorisation_blocked (c : ImportCase) (h1 : c.hasAnnexIIILimit = true)
    (h2 : c.authorisationPresent = false) : c.releasePermitted = false := by
  have hs : c.inScope = true := (Bool.and_eq_true _ _ |>.mp h1).1
  simp [ImportCase.releasePermitted, ImportCase.requiresImportAuthorisation, h1, h2, hs,
    ImportCase.annexIVConditionMet]

/-- Art. 3(1) and (2): with an authorisation, an Annex III product in scope may be released. -/
theorem annexIII_with_authorisation_released (c : ImportCase) (h1 : c.inScope = true)
    (h2 : c.productInAnnexIII = true) (h3 : c.authorisationPresent = true) :
    c.releasePermitted = true := by
  simp [ImportCase.releasePermitted, ImportCase.requiresImportAuthorisation,
    ImportCase.annexIVConditionMet, ImportCase.hasAnnexIIILimit, h1, h2, h3]

/-- Art. 3(3): an Annex IV product cannot be released where no annual quantitative limit has been
    established. -/
theorem annexIV_without_limit_blocked (c : ImportCase) (h1 : c.inScope = true)
    (h2 : c.productInAnnexIV = true) (h3 : c.productInAnnexIII = false)
    (h4 : c.annualLimitEstablished = false) : c.releasePermitted = false := by
  simp [ImportCase.releasePermitted, ImportCase.annexIVConditionMet, h1, h2, h3, h4]

/-- Art. 3(3): once the annual limit is established, an authorised Annex IV product may be
    released. -/
theorem annexIV_with_limit_released (c : ImportCase) (h1 : c.inScope = true)
    (h2 : c.productInAnnexIV = true) (h3 : c.annualLimitEstablished = true)
    (h4 : c.authorisationPresent = true) : c.releasePermitted = true := by
  simp [ImportCase.releasePermitted, ImportCase.requiresImportAuthorisation,
    ImportCase.annexIVConditionMet, ImportCase.annexIVPermitted, h1, h2, h3, h4]

/-- Art. 1(1): a product outside the scope is not a free import. -/
theorem out_of_scope_not_free (c : ImportCase) (h : c.inScope = false) :
    c.freeImport = false := by
  simp [ImportCase.freeImport, h]

/-- Art. 2: the free-import status of a non-Annex II product is lost when a Chapter III measure
    applies. -/
theorem chapterIII_removes_free_import (c : ImportCase) (h : c.chapterIIIMeasure = true) :
    c.freeImport = false := by
  simp [ImportCase.freeImport, h]

/-- Art. 3(4): a product of an Annex II country that is neither in Annex III nor in Annex IV is
    free absent Chapter III and specific rules. -/
theorem annexII_other_product_free (c : ImportCase) (h1 : c.inScope = true)
    (h2 : c.countryInAnnexII = true) (h3 : c.productInAnnexIII = false)
    (h4 : c.productInAnnexIV = false) (h5 : c.chapterIIIMeasure = false)
    (h6 : c.specificRule = false) : c.freeImportAnnexII = true := by
  simp [ImportCase.freeImportAnnexII, ImportCase.hasAnnexIIILimit, h1, h2, h3, h4, h5, h6]

/-- Art. 3(2): authorised imports are charged against the annual quantitative limit of the
    calendar year. -/
structure AnnualQuota where
  limit : Nat
  charged : Nat
  deriving DecidableEq, Repr

/-- Remaining quantity of the annual limit. -/
def AnnualQuota.remaining (q : AnnualQuota) : Nat := q.limit - q.charged

/-- Art. 3(2): charge `quantity` against the annual limit if it fits. -/
def AnnualQuota.charge (q : AnnualQuota) (quantity : Nat) : Option AnnualQuota :=
  if q.charged + quantity ≤ q.limit then
    some { q with charged := q.charged + quantity }
  else none

/-- Art. 3(2): a charge within the annual limit updates the charged quantity. -/
theorem charge_within_limit (q : AnnualQuota) (n : Nat) (h : q.charged + n ≤ q.limit) :
    q.charge n = some { q with charged := q.charged + n } := by
  simp [AnnualQuota.charge, h]

/-- Art. 3(2): a charge above the annual limit is refused. -/
theorem charge_exceeding_limit (q : AnnualQuota) (n : Nat) (h : q.limit < q.charged + n) :
    q.charge n = none := by
  have h' : ¬ q.charged + n ≤ q.limit := Nat.not_le.mpr h
  simp [AnnualQuota.charge, h']

/-- Art. 3(2): charging within the limit reduces the remaining quantity by exactly the charge. -/
theorem charge_remaining (q : AnnualQuota) (n : Nat) (h : q.charged + n ≤ q.limit) :
    (q.charge n).map AnnualQuota.remaining = some (q.remaining - n) := by
  rw [charge_within_limit q n h]
  simp only [Option.map_some, AnnualQuota.remaining]
  congr 1
  omega

/-- Art. 3(2): a charge never allows the annual limit to be exceeded. -/
theorem charge_preserves_limit (q : AnnualQuota) (n : Nat) (q' : AnnualQuota)
    (h : q.charge n = some q') : q'.charged ≤ q'.limit := by
  unfold AnnualQuota.charge at h
  split at h
  · rename_i hle
    simp only [Option.some.injEq] at h
    subst h
    exact hle
  · contradiction

/-- Art. 4(1): re-imports after processing in third countries other than Annex II countries are
    not subject to quantitative limits, without prejudice to Chapter III or specific rules. -/
def reimportSubjectToQuantitativeLimits (countryInAnnexII chapterIIIMeasure specificRule : Bool) :
    Bool :=
  countryInAnnexII || chapterIIIMeasure || specificRule

/-- Art. 4(1): a re-import from a non-Annex II country is free of quantitative limits where no
    Chapter III measure or specific rule applies. -/
theorem reimport_free (countryInAnnexII chapterIIIMeasure specificRule : Bool)
    (h1 : countryInAnnexII = false) (h2 : chapterIIIMeasure = false)
    (h3 : specificRule = false) :
    reimportSubjectToQuantitativeLimits countryInAnnexII chapterIIIMeasure specificRule = false := by
  simp [reimportSubjectToQuantitativeLimits, h1, h2, h3]

/-- Art. 4(1): a Chapter III measure still applies to re-imports after processing. -/
theorem reimport_chapterIII (countryInAnnexII : Bool) :
    reimportSubjectToQuantitativeLimits countryInAnnexII true false = true := by
  simp [reimportSubjectToQuantitativeLimits]

/-! ## Committee review and adaptation (Art. 5) -/

/-- Art. 5(1): the Committee may consider any matter raised by the Commission or a Member State. -/
def committeeMayConsider (raisedByCommissionOrMemberState : Bool) : Bool :=
  raisedByCommissionOrMemberState

/-- Art. 5(2): delegated acts under Art. 31 may adapt Annexes III to VI where problems are
    detected in their effective functioning. -/
def annexAdaptationAllowed (problemsDetected : Bool) : Bool := problemsDetected

/-- Art. 5(2): the Annexes open to adaptation are III, IV, V and VI. -/
def adaptationAnnexes : List Nat := [3, 4, 5, 6]

/-- Art. 5(2): Annexes III to VI are within the adaptation power. -/
theorem adaptationAnnexes_complete (n : Nat) (h : 3 ≤ n ∧ n ≤ 6) : n ∈ adaptationAnnexes := by
  have hn : n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 := by omega
  rcases hn with rfl | rfl | rfl | rfl <;> simp [adaptationAnnexes]

/-! ## Monthly and annual reporting (Art. 6) -/

/-- Art. 6(1): deadline, 30 days following the end of the month. -/
def monthlyImportReportingDeadline (hol : List Date) (monthEnd : Date) : Nat :=
  periodEnd hol monthEnd (.days 30)

/-- Art. 6(1): the monthly reporting deadline is at least 30 days after the end of the month. -/
theorem monthlyImportReporting_deadline_ge (hol : List Date) (monthEnd : Date) :
    monthEnd.toDays + 30 ≤ monthlyImportReportingDeadline hol monthEnd :=
  days_le_periodEnd hol monthEnd 30

/-- Art. 6(2): annual export statistics are due by 31 March of the following year. -/
def annualExportReportingDeadline (year : Nat) : Date := ⟨year, 3, 31⟩

/-- Art. 6(2): the export statistics deadline is 31 March. -/
theorem annualExportReportingDeadline_eq (year : Nat) :
    annualExportReportingDeadline year = ⟨year, 3, 31⟩ := rfl

/-- Art. 6(2): production and consumption data follow the examination procedure of Art. 30(3). -/
def productionConsumptionDataProcedure (examinationProcedure : Bool) : Bool :=
  examinationProcedure

/-- Art. 6(3): the Commission may alter the reporting time limits under Art. 30(3). -/
def reportingTimeLimitAlterationAllowed (examinationProcedure : Bool) : Bool :=
  examinationProcedure

/-- Art. 6(4): in the urgent cases of Art. 13, statistics and economic data are sent without
    delay. -/
def urgentStatisticsObligation (urgentCase : Bool) : Bool := urgentCase

/-! ## Investigation (Arts. 7 and 8) -/

/-- Art. 7(1) and 7(6): how the Commission starts or declines an investigation. -/
inductive InvestigationStart where
  /-- Sufficient evidence: initiate the investigation. -/
  | initiate
  /-- Insufficient evidence on a Member State request: inform that Member State after
  consultations. -/
  | informMemberState
  /-- Insufficient evidence without a request: no action. -/
  | noAction
  deriving DecidableEq, Repr

/-- Art. 7(1) and 7(6): initiation on sufficient evidence, otherwise information of the
    requesting Member State. -/
def investigationStart (sufficientEvidence requestedByMemberState : Bool) : InvestigationStart :=
  if sufficientEvidence then .initiate
  else if requestedByMemberState then .informMemberState
  else .noAction

/-- Art. 7(1): sufficient evidence leads to initiation. -/
theorem sufficient_evidence_initiates (requested : Bool) :
    investigationStart true requested = .initiate := rfl

/-- Art. 7(1), 7(6): insufficient evidence never leads to initiation. -/
theorem insufficient_evidence_no_investigation (requested : Bool) :
    investigationStart false requested ≠ .initiate := by
  cases requested <;> decide

/-- Art. 7(1): Member States are informed once the Commission determines that an investigation
    is needed. -/
def mustInformMemberStatesOnInvestigation (determinedNeed : Bool) : Bool := determinedNeed

/-- Art. 7(2): checks with operators may rely on staff of the Member State concerned only if
    that Member State so wishes. -/
def memberStateStaffAssists (memberStateWishes : Bool) : Bool := memberStateWishes

/-- Art. 7(2): without the Member State's wish its staff does not assist. -/
theorem no_staff_assistance_without_wish : memberStateStaffAssists false = false := rfl

/-- Art. 7(4): an oral hearing is compulsory where the party applied in writing within the
    period in the notice, showed that it is likely to be affected and gave special reasons. -/
def oralHearingMandatory (appliedInWritingInTime likelyAffected specialReasons : Bool) : Bool :=
  appliedInWritingInTime && likelyAffected && specialReasons

/-- Art. 7(4): each of the three conditions is necessary for a compulsory oral hearing. -/
theorem oralHearing_conditions (a l s : Bool) (h : oralHearingMandatory a l s = true) :
    a = true ∧ l = true ∧ s = true := by
  simp [oralHearingMandatory] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 7(4): a written application outside the period in the notice does not compel a
    hearing. -/
theorem late_application_no_hearing (l s : Bool) : oralHearingMandatory false l s = false := rfl

/-- Art. 7(5): findings may be made on the basis of the facts available where information is
    not supplied within a reasonable period or the investigation is significantly impeded. -/
def factsAvailableAllowed (notSuppliedInReasonablePeriod investigationSignificantlyImpeded :
    Bool) : Bool :=
  notSuppliedInReasonablePeriod || investigationSignificantlyImpeded

/-- Art. 7(5): facts available are not available where information was supplied in time and
    the investigation was not impeded. -/
theorem factsAvailable_not_when_cooperating :
    factsAvailableAllowed false false = false := rfl

/-- Art. 7(5): facts available may be used where either condition is met. -/
theorem factsAvailable_of_impeded :
    factsAvailableAllowed false true = true ∧ factsAvailableAllowed true false = true := by
  decide

/-- Art. 7(6): an informing decision requires a Member State request, insufficient evidence
    and prior consultations. -/
def mustInformRequestingMemberState (requestedByMS insufficientEvidence consultations : Bool) :
    Bool :=
  requestedByMS && insufficientEvidence && consultations

/-- Art. 7(6): without consultations a requesting Member State is not informed under that
    paragraph. -/
theorem no_informing_without_consultations (r i : Bool) :
    mustInformRequestingMemberState r i false = false := by simp [mustInformRequestingMemberState]

/-- Art. 8: outcome of the investigation. -/
inductive InvestigationOutcome where
  /-- Art. 8(2): close the investigation, stating the main conclusions. -/
  | closeInvestigation
  /-- Art. 8(3): adopt Union surveillance or safeguard measures under Chapter III. -/
  | chapterIIIMeasures
  deriving DecidableEq, Repr

/-- Art. 8(2) and (3): close where no measures are necessary, otherwise adopt Chapter III
    measures. -/
def investigationOutcome (measuresNecessary : Bool) : InvestigationOutcome :=
  if measuresNecessary then .chapterIIIMeasures else .closeInvestigation

/-- Art. 8(2): the Commission closes the investigation where no measures are necessary. -/
theorem no_measures_closes_investigation :
    investigationOutcome false = .closeInvestigation := rfl

/-- Art. 8(3): where measures are necessary, Chapter III applies. -/
theorem measures_under_chapterIII :
    investigationOutcome true = .chapterIIIMeasures := rfl

/-- Art. 8(2): closure is decided by the examination procedure of Art. 30(3). -/
def investigationClosureProcedure (examinationProcedure : Bool) : Bool := examinationProcedure

/-! ## Confidentiality (Art. 9) -/

/-- Art. 9: an information item received under the Regulation. -/
structure ConfidentialInfo where
  /-- The information is confidential or was supplied on a confidential basis. -/
  isConfidential : Bool
  /-- Specific permission from the supplier to disclose. -/
  permissionToDisclose : Bool
  /-- The request for confidentiality states sufficient reasons. -/
  requestJustified : Bool
  /-- The supplier wishes the information to be made public. -/
  wantsPublic : Bool
  /-- The supplier authorises disclosure in general terms. -/
  authorisesGeneral : Bool
  /-- The supplier authorises a summary. -/
  authorisesSummary : Bool
  /-- Art. 9(1): the information is used for the purpose for which it was requested. -/
  usedForRequestedPurpose : Bool
  /-- Art. 9(4): reference to general information protects business secrets. -/
  protectsBusinessSecrets : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): use of information only for the purpose for which it was requested. -/
def ConfidentialInfo.usePermitted (i : ConfidentialInfo) : Bool :=
  i.usedForRequestedPurpose

/-- Art. 9(2): disclosure of confidential information requires specific permission, unless an
    unjustified confidentiality request may be disregarded because the supplier wishes neither
    publication nor disclosure in general terms or in summary form. -/
def ConfidentialInfo.mayDisclose (i : ConfidentialInfo) : Bool :=
  !i.isConfidential || i.permissionToDisclose ||
    (!i.requestJustified && !i.wantsPublic && !i.authorisesGeneral && !i.authorisesSummary)

/-- Art. 9(2): justified confidential information is not disclosed without specific
    permission. -/
theorem confidential_needs_permission (i : ConfidentialInfo) (h1 : i.isConfidential = true)
    (h2 : i.requestJustified = true) (h3 : i.permissionToDisclose = false) :
    i.mayDisclose = false := by
  simp [ConfidentialInfo.mayDisclose, h1, h2, h3]

/-- Art. 9(2): an unjustified confidentiality request may be disregarded where the supplier
    neither wishes publication nor authorises general disclosure or a summary. -/
theorem unjustified_request_disregarded (i : ConfidentialInfo) (h1 : i.isConfidential = true)
    (h2 : i.requestJustified = false) (h3 : i.permissionToDisclose = false)
    (h4 : i.wantsPublic = false) (h5 : i.authorisesGeneral = false)
    (h6 : i.authorisesSummary = false) : i.mayDisclose = true := by
  simp [ConfidentialInfo.mayDisclose, h1, h2, h3, h4, h5, h6]

/-- Art. 9(3): information whose disclosure is likely to have a significantly adverse effect is
    considered confidential. -/
def confidentialByEffect (significantlyAdverseEffect : Bool) : Bool :=
  significantlyAdverseEffect

/-- Art. 9(3): a likely significantly adverse effect makes the information confidential. -/
theorem adverse_effect_confidential :
    confidentialByEffect true = true := rfl

/-- Art. 9(4): reference to general information and to reasons of decisions is compatible with
    confidentiality, provided business secrets are protected. -/
def mayReferToGeneralInformation (protectsBusinessSecrets : Bool) : Bool :=
  protectsBusinessSecrets

/-- Art. 9(4): without protection of business secrets the general information reference is not
    authorised. -/
theorem no_general_reference_without_protection :
    mayReferToGeneralInformation false = false := rfl

/-! ## Injury examination (Art. 10) -/

/-- Art. 10(1)(c): the ten economic impact factors on Union producers. -/
inductive InjuryFactor where
  | production
  | capacityUtilisation
  | stocks
  | sales
  | marketShare
  | prices
  | profits
  | returnOnCapitalEmployed
  | cashFlow
  | employment
  deriving DecidableEq, Repr

/-- Art. 10(1)(c): all ten factors in the order of the provision. -/
def InjuryFactor.all : List InjuryFactor :=
  [.production, .capacityUtilisation, .stocks, .sales, .marketShare, .prices, .profits,
   .returnOnCapitalEmployed, .cashFlow, .employment]

/-- Art. 10(1)(c): the list of impact factors is complete. -/
theorem InjuryFactor.mem_all (f : InjuryFactor) : f ∈ InjuryFactor.all := by
  cases f <;> simp [InjuryFactor.all]

/-- Art. 10(1) and 10(3): the injury examination inputs. -/
structure InjuryAssessment where
  /-- Art. 10(1)(a): significant increase in import volume, absolute or relative. -/
  volumeIncrease : Bool
  /-- Art. 10(1)(b): significant price undercutting. -/
  priceUndercutting : Bool
  /-- Art. 10(1)(c): impact factors examined. -/
  impactFactors : List InjuryFactor
  /-- The country of origin is listed in Annex II. -/
  countryInAnnexII : Bool
  /-- Art. 10(2): the particular economic system of that country was taken into account. -/
  economicSystemTakenIntoAccount : Bool
  /-- Art. 10(3): a threat of serious injury is alleged. -/
  threatAlleged : Bool
  /-- Art. 10(3): development into actual injury is clearly foreseeable. -/
  threatClearlyForeseeable : Bool
  /-- Art. 10(3)(a): rate of increase of exports to the Union examined. -/
  exportRateIncreaseExamined : Bool
  /-- Art. 10(3)(b): export capacity examined. -/
  exportCapacityExamined : Bool
  /-- Art. 10(3)(b): likelihood that exports will go to the Union examined. -/
  likelihoodExportsToUnionExamined : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1)(c): all ten impact factors are covered. -/
def InjuryAssessment.allImpactFactorsCovered (a : InjuryAssessment) : Bool :=
  InjuryFactor.all.all (fun f => a.impactFactors.contains f)

/-- Art. 10(2): account must be taken of the particular economic system of Annex II countries. -/
def InjuryAssessment.economicSystemConditionMet (a : InjuryAssessment) : Bool :=
  !a.countryInAnnexII || a.economicSystemTakenIntoAccount

/-- Art. 10(3): a threat of serious injury requires that development into actual injury be
    clearly foreseeable and that the export capacity and likelihood factors be examined. -/
def InjuryAssessment.threatConditionMet (a : InjuryAssessment) : Bool :=
  !a.threatAlleged ||
    (a.threatClearlyForeseeable && a.exportRateIncreaseExamined && a.exportCapacityExamined &&
      a.likelihoodExportsToUnionExamined)

/-- Art. 10(2): for an Annex II country, the particular economic system must be taken into
    account. -/
theorem annexII_economic_system_required (a : InjuryAssessment)
    (h : a.countryInAnnexII = true) (h2 : a.economicSystemTakenIntoAccount = false) :
    a.economicSystemConditionMet = false := by
  simp [InjuryAssessment.economicSystemConditionMet, h, h2]

/-- Art. 10(3): an alleged threat that is not clearly foreseeable fails the threat condition. -/
theorem threat_must_be_foreseeable (a : InjuryAssessment) (h : a.threatAlleged = true)
    (h2 : a.threatClearlyForeseeable = false) : a.threatConditionMet = false := by
  simp [InjuryAssessment.threatConditionMet, h, h2]

/-- Art. 10(1)(c): an assessment missing an impact factor is incomplete. -/
theorem missing_impact_factor_incomplete (a : InjuryAssessment) {f : InjuryFactor}
    (h : f ∉ a.impactFactors) : a.allImpactFactorsCovered = false := by
  rw [InjuryAssessment.allImpactFactorsCovered, List.all_eq_false]
  refine ⟨f, InjuryFactor.mem_all f, ?_⟩
  simpa using h

/-! ## Surveillance measures (Arts. 11, 14, 15 and 16) -/

/-- Art. 11(1) and 11(2): kind of Union surveillance. -/
inductive SurveillanceKind where
  /-- Point (a): retrospective Union surveillance. -/
  | retrospective
  /-- Point (b): prior Union surveillance. -/
  | prior
  deriving DecidableEq, Repr

/-- Art. 11: the situation for a Union surveillance measure. -/
structure SurveillanceCase where
  /-- Acted on a request of a Member State or on its own initiative. -/
  requestedByMemberState : Bool
  ownInitiative : Bool
  /-- The country of origin is listed in Annex II. -/
  countryInAnnexII : Bool
  /-- Imports are liberalised at Union level (relevant for Annex II countries). -/
  liberalisedAtUnionLevel : Bool
  /-- Threat to cause injury to Union production of like or directly competitive products. -/
  threatToUnionProduction : Bool
  /-- Economic interests of the Union so require. -/
  unionEconomicInterests : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1) and 11(2): the Commission trigger. -/
def SurveillanceCase.trigger (s : SurveillanceCase) : Bool :=
  s.requestedByMemberState || s.ownInitiative

/-- Art. 11(1) and 11(2): substantive conditions for surveillance. -/
def SurveillanceCase.conditionsMet (s : SurveillanceCase) : Bool :=
  if s.countryInAnnexII then
    s.liberalisedAtUnionLevel && (s.threatToUnionProduction || s.unionEconomicInterests)
  else
    s.threatToUnionProduction

/-- Art. 11: the Commission may adopt surveillance at a Member State request or on its own
    initiative where the substantive conditions are met. -/
def SurveillanceCase.mayAdopt (s : SurveillanceCase) : Bool :=
  s.trigger && s.conditionsMet

/-- Art. 11(1) and (2): either kind of surveillance is subject to the same conditions. -/
def SurveillanceCase.mayAdoptKind (s : SurveillanceCase) (_kind : SurveillanceKind) : Bool :=
  s.mayAdopt

/-- Art. 11: no surveillance without a Member State request or own initiative. -/
theorem surveillance_needs_trigger (s : SurveillanceCase)
    (h1 : s.requestedByMemberState = false) (h2 : s.ownInitiative = false) :
    s.mayAdopt = false := by
  simp [SurveillanceCase.mayAdopt, SurveillanceCase.trigger, h1, h2]

/-- Art. 11(1): a non-Annex II country requires a threat to Union production. -/
theorem nonAnnexII_surveillance_needs_threat (s : SurveillanceCase)
    (h1 : s.countryInAnnexII = false) (h2 : s.threatToUnionProduction = false) :
    s.conditionsMet = false := by
  simp [SurveillanceCase.conditionsMet, h1, h2]

/-- Art. 11(2): for a liberalised Annex II country, Union economic interests also suffice. -/
theorem annexII_surveillance_union_interests (s : SurveillanceCase)
    (h1 : s.countryInAnnexII = true) (h2 : s.liberalisedAtUnionLevel = true)
    (h3 : s.unionEconomicInterests = true) (h4 : s.trigger = true) : s.mayAdopt = true := by
  simp [SurveillanceCase.mayAdopt, SurveillanceCase.conditionsMet, h1, h2, h3, h4]

/-- Art. 11: the advisory procedure of Art. 30(2) governs both surveillance kinds. -/
def surveillanceProcedureOk (advisoryProcedure : Bool) : Bool := advisoryProcedure

/-- Art. 11(3): as a rule surveillance measures have a limited period of validity. -/
def surveillanceNormallyLimited : Bool := true

/-- Art. 11(3): the default rule of limited validity holds. -/
theorem surveillance_limited_rule : surveillanceNormallyLimited = true := rfl

/-- Art. 14(1): deadline for issuing a prior surveillance document, 5 working days after receipt
    of the application. -/
def surveillanceDocumentIssueDeadline (hol : List Date) (receipt : Date) : Nat :=
  addWorkingDays hol receipt.toDays 5

/-- Art. 14(1): the application is deemed received no later than 3 working days after
    submission unless proven otherwise. -/
def deemedReceiptDeadline (hol : List Date) (submission : Date) : Nat :=
  addWorkingDays hol submission.toDays 3

/-- Art. 14(1): if receipt is deemed at the latest date, the document is issued at the latest 8
    working days after submission (3 plus 5 working days). -/
theorem issue_deadline_after_deemed_receipt (hol : List Date) (submission : Date) :
    addWorkingDays hol (deemedReceiptDeadline hol submission) 5 =
      addWorkingDays hol submission.toDays 8 := by
  show addWorkingDays hol (addWorkingDays hol submission.toDays 3) 5 =
    addWorkingDays hol submission.toDays 8
  rw [← addWorkingDays_add hol submission.toDays 3 5]

/-- Art. 14(1): deemed receipt takes no fewer than 3 calendar days after submission. -/
theorem deemed_receipt_at_least_three_days (hol : List Date) (submission : Date) :
    submission.toDays + 3 ≤ deemedReceiptDeadline hol submission :=
  le_addWorkingDays hol submission.toDays 3

/-- Art. 14(1): the surveillance document is issued free of charge. -/
def freeOfCharge (feeCharged : Bool) : Bool := !feeCharged

/-- Art. 14(1): a free document carries no fee. -/
theorem freeOfCharge_iff (charged : Bool) : freeOfCharge charged = !charged := rfl

/-- Art. 14(1): the application may be made by any Union importer for any quantity requested,
    regardless of place of business. -/
def applicationMayRequestAnyQuantity (_importer : MemberState) (_quantity : Nat) : Bool := true

/-- Art. 14(1): any Union importer may apply for any quantity requested. -/
theorem any_importer_any_quantity (m : MemberState) (q : Nat) :
    applicationMayRequestAnyQuantity m q = true := rfl

/-- Art. 14(1): the application form corresponds to the Annex VI specimen. -/
def annexVIFormUsed (usesAnnexVISpecimen : Bool) : Bool := usesAnnexVISpecimen

/-- Art. 14(1): Art. 21 applies mutatis mutandis to prior surveillance documents. -/
def art21AppliesMutatisMutandis : Bool := true

/-- Art. 14(3): the surveillance document is valid throughout the territory in which the Treaty
    applies, regardless of the issuing Member State. -/
def surveillanceValidThroughoutUnion (_issuingMemberState : MemberState) (_placeOfImport : Nat) :
    Bool := true

/-- Art. 14(3): validity does not depend on the issuing Member State or place of import. -/
theorem surveillance_valid_across_union (a b : MemberState) (p q : Nat) :
    surveillanceValidThroughoutUnion a p = true ∧ surveillanceValidThroughoutUnion b q = true := by
  simp [surveillanceValidThroughoutUnion]

/-- Art. 14(4): the surveillance document cannot be used beyond the expiry fixed with the
    surveillance or safeguard measure. -/
def surveillanceUseWithinValidity (expiry : Option Date) (use : Date) : Bool :=
  match expiry with
  | some e => decide (use ≤ e)
  | none => false

/-- Art. 14(4): no use after the fixed expiry date. -/
theorem no_surveillance_use_after_expiry (e use : Date) (h : e < use) :
    surveillanceUseWithinValidity (some e) use = false := by
  have h' : ¬ use ≤ e := Nat.not_le.mpr h
  simp [surveillanceUseWithinValidity, h']

/-- Art. 14(5): where the decision requires it, origin is proved by a certificate of origin. -/
def certificateOfOriginRequired (decisionRequires : Bool) : Bool := decisionRequires

/-- Art. 14(6): a regional safeguard import authorisation may replace the surveillance
    document. -/
def regionalAuthorisationReplacesDocument (regionalSafeguardMeasure : Bool) : Bool :=
  regionalSafeguardMeasure

/-- Art. 14(1) and (3): a prior surveillance document may be put into free circulation only on
    production of the document. -/
def priorSurveillanceDocumentRequired (priorUnionSurveillance : Bool) : Bool :=
  priorUnionSurveillance

/-- Art. 15: possible modifications of surveillance documents where the Art. 12(2) situation is
    likely to arise. -/
inductive SurveillanceModification where
  /-- Reduce the period of validity. -/
  | reduceValidity
  /-- Subject issue to certain conditions. -/
  | subjectToConditions
  /-- Exceptionally insert a revocation clause. -/
  | revocationClause
  /-- Subject issue to prior information and consultation under Arts. 6 and 8. -/
  | priorInformationAndConsultation
  deriving DecidableEq, Repr

/-- Art. 15: a modification is allowed under the advisory procedure of Art. 30(2) where the
    Art. 12(2) situation is likely to arise. -/
def surveillanceModificationAllowed (art12_2Likely advisoryProcedure : Bool)
    (_m : SurveillanceModification) : Bool :=
  art12_2Likely && advisoryProcedure

/-- Art. 15: without the Art. 12(2) situation being likely, no modification is allowed. -/
theorem no_modification_without_likely_situation (a : Bool) (m : SurveillanceModification) :
    surveillanceModificationAllowed false a m = false := by
  simp [surveillanceModificationAllowed]

/-- Art. 15: the advisory procedure of Art. 30(2) is required. -/
theorem modification_needs_advisory (s : Bool) (m : SurveillanceModification) :
    surveillanceModificationAllowed s false m = false := by
  simp [surveillanceModificationAllowed]

/-- Art. 16: regional surveillance or safeguard measures. -/
def regionalMeasureAllowed (conditionsMetInRegion alternativesExamined moreAppropriate : Bool) :
    Bool :=
  conditionsMetInRegion && alternativesExamined && moreAppropriate

/-- Art. 16: regional measures must be temporary and, as far as possible, not disrupt the
    internal market. -/
def regionalMeasureConstraintsOk (temporary noInternalMarketDisruption : Bool) : Bool :=
  temporary && noInternalMarketDisruption

/-- Art. 16: regional measures require both the regional conditions and examination of
    alternatives, and must be more appropriate than Union-wide measures. -/
theorem regional_measure_conditions (r a m : Bool)
    (h : regionalMeasureAllowed r a m = true) : r = true ∧ a = true ∧ m = true := by
  simp [regionalMeasureAllowed] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 16: a regional measure that is not temporary fails the constraints. -/
theorem regional_measure_must_be_temporary (d : Bool) :
    regionalMeasureConstraintsOk false d = false := by
  simp [regionalMeasureConstraintsOk]

/-! ## Safeguard measures (Art. 12), emergency (Art. 13) and regional measures -/

/-- Art. 12(1) and 12(2): the conditions for altering import rules and requiring an import
    authorisation. -/
structure SafeguardCase where
  requestedByMemberState : Bool
  ownInitiative : Bool
  countryInAnnexII : Bool
  liberalisedAtUnionLevel : Bool
  /-- Imports in increased quantities, absolute. -/
  increasedAbsolute : Bool
  /-- Imports in increased quantities, relative. -/
  increasedRelative : Bool
  /-- Imports under such conditions as meet the provision. -/
  conditions : Bool
  seriousInjury : Bool
  threatOfSeriousInjury : Bool
  unionEconomicInterests : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1) and 12(2): increased quantities or such conditions. -/
def SafeguardCase.tradeChange (s : SafeguardCase) : Bool :=
  s.increasedAbsolute || s.increasedRelative || s.conditions

/-- Art. 12(1) and 12(2): substantive conditions. -/
def SafeguardCase.conditionsMet (s : SafeguardCase) : Bool :=
  if s.countryInAnnexII then
    s.liberalisedAtUnionLevel &&
      ((s.tradeChange && s.threatOfSeriousInjury) || s.unionEconomicInterests)
  else
    s.tradeChange && (s.seriousInjury || s.threatOfSeriousInjury)

/-- Art. 12: the Commission may alter import rules on a Member State request or its own
    initiative where the conditions are met. -/
def SafeguardCase.mayAlterImportRules (s : SafeguardCase) : Bool :=
  (s.requestedByMemberState || s.ownInitiative) && s.conditionsMet

/-- Art. 12: alteration of the import rules requires an import authorisation for release for
    free circulation. -/
def SafeguardCase.authorisationRequired (s : SafeguardCase) : Bool :=
  s.mayAlterImportRules

/-- Art. 12: no safeguard measure without a Member State request or own initiative. -/
theorem safeguard_needs_trigger (s : SafeguardCase) (h1 : s.requestedByMemberState = false)
    (h2 : s.ownInitiative = false) : s.mayAlterImportRules = false := by
  simp [SafeguardCase.mayAlterImportRules, h1, h2]

/-- Art. 12(1): for a non-Annex II country, serious injury or threat thereof is required. -/
theorem nonAnnexII_safeguard_needs_injury (s : SafeguardCase)
    (h1 : s.countryInAnnexII = false) (h2 : s.seriousInjury = false)
    (h3 : s.threatOfSeriousInjury = false) : s.conditionsMet = false := by
  simp [SafeguardCase.conditionsMet, h1, h2, h3]

/-- Art. 12(2): for a liberalised Annex II country, Union economic interests suffice even
    without increased quantities or a threat. -/
theorem annexII_safeguard_union_interests (s : SafeguardCase)
    (h1 : s.countryInAnnexII = true) (h2 : s.liberalisedAtUnionLevel = true)
    (h3 : s.unionEconomicInterests = true) (h4 : s.requestedByMemberState = true) :
    s.mayAlterImportRules = true := by
  simp [SafeguardCase.mayAlterImportRules, SafeguardCase.conditionsMet, h1, h2, h3, h4]

/-- Art. 12(1) and (2): increased quantities or conditions are required for the injury route
    of an Annex II country absent Union economic interests. -/
theorem annexII_injury_route_needs_trade_change (s : SafeguardCase)
    (h1 : s.countryInAnnexII = true) (h2 : s.tradeChange = false)
    (h3 : s.unionEconomicInterests = false) : s.conditionsMet = false := by
  simp [SafeguardCase.conditionsMet, h1, h2, h3]

/-- Art. 12(3): measures under Art. 12(1) and (2) are adopted by delegated acts under Art. 31. -/
def safeguardDelegatedActRequired : Bool := true

/-- Art. 12(4): products already shipped to the Union whose destination cannot be changed are
    not prevented from release, and where a surveillance document is required they must be
    accompanied by it. -/
def preExistingShipmentAllowed (alreadyShipped destinationCannotChange
    surveillanceDocumentRequired documentAccompanied : Bool) : Bool :=
  alreadyShipped && destinationCannotChange &&
    (!surveillanceDocumentRequired || documentAccompanied)

/-- Art. 12(4): the exception requires that the products were already shipped and their
    destination cannot be changed. -/
theorem preExisting_needs_shipped_and_destination (d r a : Bool) :
    preExistingShipmentAllowed false d r a = false := by
  simp [preExistingShipmentAllowed]

/-- Art. 12(4): where a surveillance document is required, an unaccompanied product is not
    covered by the exception. -/
theorem preExisting_needs_document_if_required :
    preExistingShipmentAllowed true true true false = false := rfl

/-- Art. 12(4): an already shipped product with a fixed destination and no document
    requirement is allowed. -/
theorem preExisting_allowed :
    preExistingShipmentAllowed true true false false = true := rfl

/-- Art. 13: the emergency conditions for the urgency procedure of Art. 32. -/
structure EmergencyCase where
  irreparableDamageWithoutMeasures : Bool
  art12ConditionsMet : Bool
  annexICategoryNotUnderQuantitativeRestriction : Bool
  shouldBeSubjectToQuantitativeLimitsOrSurveillance : Bool
  imperativeGroundsOfUrgency : Bool
  deriving DecidableEq, Repr

/-- Art. 13: all five conditions must be present for the urgency procedure to apply to a
    delegated act under Art. 12(3). -/
def EmergencyCase.urgencyProcedureApplies (e : EmergencyCase) : Bool :=
  e.irreparableDamageWithoutMeasures && e.art12ConditionsMet &&
    e.annexICategoryNotUnderQuantitativeRestriction &&
    e.shouldBeSubjectToQuantitativeLimitsOrSurveillance && e.imperativeGroundsOfUrgency

/-- Art. 13: no urgency procedure without imperative grounds of urgency. -/
theorem emergency_needs_urgency (e : EmergencyCase) (h : e.imperativeGroundsOfUrgency = false) :
    e.urgencyProcedureApplies = false := by
  simp [EmergencyCase.urgencyProcedureApplies, h]

/-- Art. 13: an Annex I category already under a quantitative restriction is outside the
    emergency route. -/
theorem emergency_not_for_existing_restriction (e : EmergencyCase)
    (h : e.annexICategoryNotUnderQuantitativeRestriction = false) :
    e.urgencyProcedureApplies = false := by
  simp [EmergencyCase.urgencyProcedureApplies, h]

/-- Art. 13: a case meeting all five conditions uses the Art. 32 procedure. -/
theorem emergency_all_conditions :
    (EmergencyCase.mk true true true true true).urgencyProcedureApplies = true := by decide

/-! ## Management of Union import restrictions (Arts. 17 to 24) -/

/-- Art. 17: a Union quantitative limit pool. -/
structure QuotaPool where
  limit : Nat
  allocated : Nat
  deriving DecidableEq, Repr

/-- Remaining quantity in the pool. -/
def QuotaPool.remaining (q : QuotaPool) : Nat := q.limit - q.allocated

/-- Art. 17(2): confirm a requested quantity if it is available. -/
def QuotaPool.confirm (q : QuotaPool) (quantity : Nat) : Option QuotaPool :=
  if quantity ≤ q.limit - q.allocated then
    some { q with allocated := q.allocated + quantity }
  else none

/-- Art. 17(2): a requested quantity above the remaining quantity is not confirmed. -/
theorem confirm_exceeds_remaining (q : QuotaPool) (n : Nat)
    (h : q.limit - q.allocated < n) : q.confirm n = none := by
  have h' : ¬ n ≤ q.limit - q.allocated := Nat.not_le.mpr h
  simp [QuotaPool.confirm, h']

/-- Art. 17(2): a confirmation within the remaining quantity reduces the remaining quantity by
    exactly the confirmed quantity. -/
theorem confirm_remaining (q : QuotaPool) (n : Nat) (h : n ≤ q.limit - q.allocated) :
    (q.confirm n).map QuotaPool.remaining = some (q.remaining - n) := by
  have h1 : n ≤ q.limit - q.allocated := h
  simp only [QuotaPool.confirm, h1, ↓reduceIte, Option.map_some, QuotaPool.remaining]
  congr 1
  omega

/-- Art. 17(2): first come first served, processing the earlier request before the later one. -/
def confirmInOrder (q : QuotaPool) (first second : Nat) : Option QuotaPool :=
  match q.confirm first with
  | none => none
  | some q' => q'.confirm second

/-- Art. 17(2): an unavailable earlier request blocks confirmation of later requests. -/
theorem confirmInOrder_none_earlier (q : QuotaPool) (a b : Nat) (h : q.confirm a = none) :
    confirmInOrder q a b = none := by
  simp [confirmInOrder, h]

/-- Art. 17(2): if the later confirmation succeeds, the earlier request was confirmed first. -/
theorem confirmInOrder_earlier_confirmed (q : QuotaPool) (a b : Nat) (q'' : QuotaPool)
    (h : confirmInOrder q a b = some q'') : ∃ q', q.confirm a = some q' ∧ q'.confirm b = some q'' := by
  unfold confirmInOrder at h
  cases h1 : q.confirm a with
  | none => simp [h1] at h
  | some q' => exact ⟨q', rfl, by simpa [h1] using h⟩

/-- Art. 17(5): unused quantities automatically return to the remaining total Union limit. -/
def QuotaPool.returnUnused (q : QuotaPool) (unused : Nat) : QuotaPool :=
  if unused ≤ q.allocated then { q with allocated := q.allocated - unused } else q

/-- Art. 17(5): returning an unused quantity increases the remaining quantity exactly by that
    amount. -/
theorem returnUnused_remaining (q : QuotaPool) (u : Nat) (hu : u ≤ q.allocated)
    (hinv : q.allocated ≤ q.limit) :
    (q.returnUnused u).remaining = q.remaining + u := by
  simp only [QuotaPool.returnUnused, hu, ↓reduceIte, QuotaPool.remaining]
  omega

/-- Art. 17(3): a share of a limit reserved for evidence of past import performance, in basis
    points of the limit. -/
def pastPerformanceReserve (limit bp : Nat) : Nat := limit * bp / 10000

/-- Art. 17(3): a reserve of at most 100 % never exceeds the quantitative limit. -/
theorem pastPerformanceReserve_le (limit bp : Nat) (h : bp ≤ 10000) :
    pastPerformanceReserve limit bp ≤ limit := by
  unfold pastPerformanceReserve
  have h1 : limit * bp ≤ limit * 10000 := Nat.mul_le_mul_left limit h
  have h2 : limit * bp / 10000 ≤ limit * 10000 / 10000 :=
    Nat.div_le_div_right h1
  have h3 : limit * 10000 / 10000 = limit := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_right limit (by decide)
  omega

/-- Art. 17(3): division into tranches or maximum amounts per allocation is allowed where
    anticipated requests may exceed the limits and the examination procedure applies. -/
def mayDivideIntoTranches (anticipatedRequestsMayExceed examinationProcedure : Bool) : Bool :=
  anticipatedRequestsMayExceed && examinationProcedure

/-- Art. 17(3): reserving a proportion for past import performance requires the examination
    procedure. -/
def mayReserveForPastPerformance (examinationProcedure : Bool) : Bool := examinationProcedure

/-- Art. 17(4): notifications are communicated electronically in the integrated network unless
    imperative technical reasons require other means temporarily. -/
def electronicNotificationRequired (imperativeTechnicalReasons : Bool) : Bool :=
  !imperativeTechnicalReasons

/-- Art. 17(4): only imperative technical reasons permit another means of communication. -/
theorem other_means_only_technical_reasons :
    electronicNotificationRequired false = true ∧ electronicNotificationRequired true = false := by
  decide

/-- Art. 17(5): transfer of unused quantities to the remaining limit is automatic. -/
def returnUnusedAutomatic (_notifiedImmediately : Bool) : Bool := true

/-- Art. 17(6): measures to implement Art. 17 follow the examination procedure of Art. 30(3). -/
def implementationMeasureAllowed (examinationProcedure : Bool) : Bool := examinationProcedure

/-- Art. 18(1): any Union importer may apply to the competent authority of the Member State of
    its choice, regardless of where it is established. -/
def mayApplyToChosenMemberState (_establishedIn _chosen : MemberState) : Bool := true

/-- Art. 18(1): the choice of Member State is free for every importer. -/
theorem any_importer_any_member_state (a b : MemberState) :
    mayApplyToChosenMemberState a b = true := rfl

/-- Art. 18(2): documentary evidence of previous imports is required for a request supported by
    evidence of past import performance where necessary. -/
def pastPerformanceEvidenceRequired (reserveClaim whereNecessary : Bool) : Bool :=
  reserveClaim && whereNecessary

/-- Art. 18(2): no past-import evidence is required outside the Art. 17(3) reserve. -/
theorem no_evidence_outside_reserve (w : Bool) :
    pastPerformanceEvidenceRequired false w = false := by
  simp [pastPerformanceEvidenceRequired]

/-- Art. 19: issue deadline of import authorisations, 5 working days after notification of the
    Commission decision unless the Commission sets another time limit (in working days). -/
def authorisationIssueDeadline (hol : List Date) (notification : Date)
    (commissionTimeLimit : Option Nat) : Nat :=
  addWorkingDays hol notification.toDays (commissionTimeLimit.getD 5)

/-- Art. 19: without a Commission-set limit, issue is due within 5 working days. -/
theorem default_authorisation_issue_deadline (hol : List Date) (notification : Date) :
    authorisationIssueDeadline hol notification none = addWorkingDays hol notification.toDays 5 :=
  rfl

/-- Art. 19: the issue deadline is at least 5 calendar days after notification. -/
theorem authorisation_issue_at_least_five_days (hol : List Date) (notification : Date) :
    notification.toDays + 5 ≤
      authorisationIssueDeadline hol notification none :=
  le_addWorkingDays hol notification.toDays 5

/-- Art. 19: the Commission is informed of issued authorisations within 10 working days of
    issue. -/
def authorisationReportDeadline (hol : List Date) (issued : Date) : Nat :=
  addWorkingDays hol issued.toDays 10

/-- Art. 19: reporting takes at least 10 calendar days after issue. -/
theorem authorisation_report_at_least_ten_days (hol : List Date) (issued : Date) :
    issued.toDays + 10 ≤ authorisationReportDeadline hol issued :=
  le_addWorkingDays hol issued.toDays 10

/-- Art. 20: import authorisations may be conditional on lodging a security where necessary and
    under the examination procedure of Art. 30(3). -/
def securityMayBeRequired (necessary examinationProcedure : Bool) : Bool :=
  necessary && examinationProcedure

/-- Art. 20: a security is never imposed without necessity and the examination procedure. -/
theorem security_requires_both (h : Bool) : securityMayBeRequired false h = false := by
  simp [securityMayBeRequired]

/-- Art. 21(2): validity period of import authorisations, 9 months as amended by M1, unless
    modified under the examination procedure. -/
def authorisationValidityMonths (modifiedTo : Option Nat) : Nat :=
  modifiedTo.getD 9

/-- Art. 21(2): the default period of validity is 9 months. -/
theorem authorisation_validity_nine_months : authorisationValidityMonths none = 9 := rfl

/-- Art. 21(2): last day of validity of an authorisation issued on `issued`; a calendar
    anniversary without the Art. 3(4) extension. -/
def authorisationExpiry (issued : Date) (modifiedTo : Option Nat) : Date :=
  issued.addMonths (authorisationValidityMonths modifiedTo)

/-- Art. 21(2): by default an authorisation issued on `issued` expires 9 months later. -/
theorem authorisation_expiry_default (issued : Date) :
    authorisationExpiry issued none = issued.addMonths 9 := rfl

/-- Art. 21(2): modifying the 9-month validity requires necessity and the examination
    procedure of Art. 30(3). -/
def validityModificationAllowed (necessary examinationProcedure : Bool) : Bool :=
  necessary && examinationProcedure

/-- Art. 21(2): without the examination procedure the validity cannot be modified. -/
theorem validity_modification_needs_examination (n : Bool) :
    validityModificationAllowed n false = false := by
  simp [validityModificationAllowed]

/-- Art. 21(1): an import authorisation is valid throughout the territory in which the Treaty
    applies, regardless of the place of import mentioned in the application. -/
def authorisationValidAnywhere (_placeOfImport : Nat) : Bool := true

/-- Art. 21(1): the place of import does not restrict validity. -/
theorem authorisation_valid_anywhere (p : Nat) : authorisationValidAnywhere p = true := rfl

/-- Art. 21(1): temporary regional limits do not preclude importation of products shipped before
    their introduction into the region concerned. -/
def regionalLimitAllowsPreShipped (temporaryRegionalLimit shippedBeforeIntroduction : Bool) :
    Bool :=
  !temporaryRegionalLimit || shippedBeforeIntroduction

/-- Art. 21(1): a product shipped before the regional limit is introduced is not precluded. -/
theorem regional_limit_pre_shipped_allowed (t : Bool) :
    regionalLimitAllowsPreShipped t true = true := by
  simp [regionalLimitAllowsPreShipped]

/-- Art. 21(3): application documents may be submitted electronically under conditions fixed by
    the competent authorities, but all documents and evidence must remain available. -/
def electronicApplicationAllowed (conditionsFixed documentsAvailable : Bool) : Bool :=
  conditionsFixed && documentsAvailable

/-- Art. 21(3): electronic submission requires all documents and evidence to be available. -/
theorem electronic_application_needs_documents (c : Bool) :
    electronicApplicationAllowed c false = false := by
  simp [electronicApplicationAllowed]

/-- Art. 21(4): electronic authorisation replacement by paper requires a duly motivated
    request, compliance with Art. 21(3) and cancellation of the electronic authorisation. -/
def paperReplacementAllowed (dulyMotivated paragraph3Complied electronicCancelled : Bool) : Bool :=
  dulyMotivated && paragraph3Complied && electronicCancelled

/-- Art. 21(4): a paper authorisation is not issued before the electronic one is cancelled. -/
theorem paper_replacement_needs_cancellation (d p : Bool) :
    paperReplacementAllowed d p false = false := by
  simp [paperReplacementAllowed]

/-- Art. 21(4): an electronic authorisation may be issued at the request of the importer. -/
def electronicAuthorisationAllowed (importerRequests : Bool) : Bool := importerRequests

/-- Art. 21(5): release of products held by competent authorities in bankruptcy or similar
    proceedings where no valid authorisation is available, on Member State request and under
    the examination procedure. -/
def bankruptcyReleaseAllowed (memberStateRequest productsHeld noValidAuthorisation
    examinationProcedure : Bool) : Bool :=
  memberStateRequest && productsHeld && noValidAuthorisation && examinationProcedure

/-- Art. 21(5): the bankruptcy release requires the examination procedure. -/
theorem bankruptcy_release_needs_examination (r h n : Bool) :
    bankruptcyReleaseAllowed r h n false = false := by
  simp [bankruptcyReleaseAllowed]

/-- Art. 22: import authorisations may not be loaned or transferred by the person named,
    without prejudice to specific provisions under the examination procedure. -/
def transferAuthorisationAllowed (specificProvision examinationProcedure : Bool) : Bool :=
  specificProvision && examinationProcedure

/-- Art. 22: without a specific provision, neither a paid nor a free transfer is allowed. -/
theorem no_transfer_without_specific_provision (_paid : Bool) :
    transferAuthorisationAllowed false true = false := by
  simp [transferAuthorisationAllowed]

/-- Art. 23: an import authorisation is wholly or partly unused where the imported quantity is
    below the authorised quantity. -/
def hasUnusedQuantity (authorised imported : Nat) : Bool :=
  decide (imported < authorised)

/-- Art. 23: a wholly used authorisation has no unused quantity. -/
theorem wholly_used_not_unused (n : Nat) : hasUnusedQuantity n n = false := by
  simp [hasUnusedQuantity]

/-- Art. 23: extension of validity is allowed for a wholly or partly unused authorisation if
    enough quantities are available and the examination procedure applies. -/
def validityExtensionAllowed (authorised imported : Nat) (enoughAvailable
    examinationProcedure : Bool) : Bool :=
  hasUnusedQuantity authorised imported && enoughAvailable && examinationProcedure

/-- Art. 23: a wholly used authorisation cannot be extended. -/
theorem no_extension_when_used (n : Nat) (e x : Bool) :
    validityExtensionAllowed n n e x = false := by
  simp [validityExtensionAllowed, hasUnusedQuantity]

/-- Art. 23: enough quantities must be available for the extension. -/
theorem extension_needs_quantity (a i : Nat) (x : Bool) :
    validityExtensionAllowed a i false x = false := by
  simp [validityExtensionAllowed]

/-- Art. 23: the examination procedure of Art. 30(3) is required. -/
theorem extension_needs_examination (a i : Nat) (e : Bool) :
    validityExtensionAllowed a i e false = false := by
  simp [validityExtensionAllowed]

/-- Art. 24: deadline for Member State authorities to report imports of products subject to
    Union quantitative limits, 30 days following the end of each month. -/
def quantitativeImportReportingDeadline (hol : List Date) (monthEnd : Date) : Nat :=
  periodEnd hol monthEnd (.days 30)

/-- Art. 24: the quantitative-import reporting deadline equals the Art. 6(1) monthly deadline. -/
theorem quantitative_reporting_same_deadline (hol : List Date) (monthEnd : Date) :
    quantitativeImportReportingDeadline hol monthEnd =
      monthlyImportReportingDeadline hol monthEnd := rfl

/-- Art. 24: the reporting deadline is at least 30 days after the end of the month. -/
theorem quantitative_reporting_deadline_ge (hol : List Date) (monthEnd : Date) :
    monthEnd.toDays + 30 ≤ quantitativeImportReportingDeadline hol monthEnd :=
  days_le_periodEnd hol monthEnd 30

/-! ## Textile Committee (Art. 30) -/

/-- Art. 30(1): the Textile Committee is a committee within the meaning of Regulation (EU)
    No 182/2011. -/
def textileCommitteeWithin182 : Bool := true

/-- Art. 30(1): the Textile Committee satisfies the Regulation 182/2011 framework. -/
theorem textile_committee_182 : textileCommitteeWithin182 = true := rfl

/-- Art. 30(2) and (3): context for the examination procedure, with Art. 5 of Regulation
    182/2011. -/
def textileCommitteeContext : Comitology.Context := {}

/-- Art. 30(2): advisory procedure, Art. 4 of Regulation 182/2011. -/
def advisoryOutcome (b : Ballot) : Comitology.Outcome :=
  Comitology.advisoryOutcome b

/-- Art. 30(3): examination procedure, Art. 5 of Regulation 182/2011. -/
def examinationOutcome (b : Ballot) : Comitology.Outcome :=
  Comitology.examinationOutcome textileCommitteeContext b

/-- Art. 30(2): the advisory opinion never binds the Commission (Art. 4(2) of Regulation
    182/2011). -/
theorem advisory_never_binds (b : Ballot) : advisoryOutcome b = .mayAdopt :=
  Comitology.advisory_never_binds b

/-- Art. 30(3): a negative opinion in the examination procedure bars adoption. -/
theorem examination_negative_blocks (b : Ballot)
    (h : Comitology.examinationOpinion true b = .negative) :
    examinationOutcome b = .cannotAdopt := by
  simp [examinationOutcome, textileCommitteeContext, Comitology.examinationOutcome, h]

/-! ## Delegated acts (Arts. 31, 32 and 35) -/

/-- Art. 31(2): start of the delegation on 20 February 2014. -/
def delegationStart : Date := ⟨2014, 2, 20⟩

/-- Art. 31(5): terms for delegated acts under Art. 5(2), Art. 13 and Art. 35: 5 years from
    20 February 2014, report 9 months before the end, opposition 3 months before the end, and
    an objection period of 2 months extendable by 2 months. -/
def delegationTerms55 : Terms :=
  { start := delegationStart, periodYears := some 5, reportMonthsBefore := 9,
    oppositionMonthsBefore := 3, objectionMonths := 2, extensionMonths := 2 }

/-- Art. 31(6): terms for delegated acts under Art. 3(3) and Art. 12(3): 2-month objection period
    extendable by 4 months (as amended by M1). -/
def delegationTerms64 : Terms :=
  { delegationTerms55 with extensionMonths := 4 }

/-- Art. 31(2): end of the first five-year delegation period. -/
def delegationEnd : Option Date := delegationTerms55.firstEnd

/-- Art. 31(2): deadline for the Commission's report on the delegation. -/
def delegationReportDeadline : Option Date := delegationTerms55.reportBy

/-- Art. 31(2): last date for opposing the tacit extension of the first period. -/
def delegationExtensionOppositionDeadline : Option Date := delegationTerms55.oppositionBy

/-- Art. 31(2): the first period ends on 20 February 2019, the report is due by 20 May 2018
    and opposition to tacit extension by 20 November 2018. -/
theorem delegation_dates :
    delegationEnd = some ⟨2019, 2, 20⟩ ∧
    delegationReportDeadline = some ⟨2018, 5, 20⟩ ∧
    delegationExtensionOppositionDeadline = some ⟨2018, 11, 20⟩ := by
  decide

/-- Art. 31(2): tacit extension unless Parliament or Council opposed in time. -/
def tacitExtension (parliamentOpposed councilOpposed : Bool) : Bool :=
  extended parliamentOpposed councilOpposed

/-- Art. 31(2): one institution's opposition prevents the tacit extension. -/
theorem tacit_extension_requires_no_opposition (p c : Bool) :
    tacitExtension p c = true ↔ p = false ∧ c = false := by
  cases p <;> cases c <;> decide

/-- Art. 31(3): revocation takes effect the day following publication or a later specified
    date. -/
def revocationEffect (published : Date) (later : Option Date) : Date :=
  DelegationClause.revocationEffect published later

/-- Art. 31(3): revocation never takes effect on the day of publication. -/
theorem revocation_after_publication (p : Date) (l : Option Date) :
    p.addDays 1 ≤ revocationEffect p l :=
  DelegationClause.revocation_after_publication p l

/-- Art. 31(3): delegated acts already in force remain valid after revocation. -/
theorem delegated_acts_remain_valid_after_revocation (inForceBefore : Bool) :
    DelegationClause.stillValidAfterRevocation inForceBefore = inForceBefore := rfl

/-- Art. 31(4): notification of a delegated act is simultaneous to Parliament and Council. -/
def delegatedActNotificationOk (toParliament toCouncil : Date) : Bool :=
  DelegationClause.notificationSimultaneous toParliament toCouncil

/-- Art. 31(4): notification on the same day is simultaneous. -/
theorem notification_simultaneous_iff (p c : Date) :
    delegatedActNotificationOk p c = true ↔ p = c := by
  simp [delegatedActNotificationOk, DelegationClause.notificationSimultaneous]

/-- Art. 31(5): objection period in months for acts under Art. 5(2), Art. 13 and Art. 35. -/
def objectionMonths55 (extendedByInstitution : Bool) : Nat :=
  DelegationClause.objectionMonthsTotal delegationTerms55 extendedByInstitution

/-- Art. 31(6): objection period in months for acts under Art. 3(3) and Art. 12(3). -/
def objectionMonths64 (extendedByInstitution : Bool) : Nat :=
  DelegationClause.objectionMonthsTotal delegationTerms64 extendedByInstitution

/-- Art. 31(5) and (6): the objection periods are 2 or 4 months under para 5, and 2 or 6 months
    under para 6 (extension of 2 or 4 months respectively). -/
theorem objection_periods :
    objectionMonths55 false = 2 ∧ objectionMonths55 true = 4 ∧
    objectionMonths64 false = 2 ∧ objectionMonths64 true = 6 := by
  decide

/-- Art. 31(5): end of the objection period under Regulation 1182/71 for acts under Art. 5(2),
    Art. 13 and Art. 35. -/
def objectionDeadline55 (hol : List Date) (notified : Date) (extendedByInstitution : Bool) : Nat :=
  periodEnd hol notified (.months (objectionMonths55 extendedByInstitution))

/-- Art. 31(6): end of the objection period under Regulation 1182/71 for acts under Art. 3(3)
    and Art. 12(3). -/
def objectionDeadline64 (hol : List Date) (notified : Date) (extendedByInstitution : Bool) : Nat :=
  periodEnd hol notified (.months (objectionMonths64 extendedByInstitution))

/-- Art. 31(5): a 4-month extension lengthens the objection period to 4 months. -/
theorem objection55_extended_months : objectionMonths55 true = 4 := by decide

/-- Art. 31(6): the 4-month extension gives a longer objection period than the Art. 31(5)
    extension. -/
theorem objection64_longer_than_55 :
    objectionMonths55 true < objectionMonths64 true := by decide

/-- Art. 31(5): a delegated act under Art. 5(2), Art. 13 or Art. 35 enters into force only if
    no objection is expressed in the Art. 31(5) period or both institutions inform before expiry
    that they will not object. -/
def delegatedActEntersIntoForce55 (notified today : Date) (extendedByInstitution objection
    parliamentNoObjection councilNoObjection : Bool) : Bool :=
  DelegationClause.entersIntoForce delegationTerms55 notified today extendedByInstitution objection
    parliamentNoObjection councilNoObjection

/-- Art. 31(6): the rule for delegated acts under Art. 3(3) and Art. 12(3). -/
def delegatedActEntersIntoForce64 (notified today : Date) (extendedByInstitution objection
    parliamentNoObjection councilNoObjection : Bool) : Bool :=
  DelegationClause.entersIntoForce delegationTerms64 notified today extendedByInstitution objection
    parliamentNoObjection councilNoObjection

/-- Art. 31(5) and (6): an objection by either institution always blocks entry into force. -/
theorem delegated_act_objection_blocks (n d : Date) (e p c : Bool) :
    delegatedActEntersIntoForce55 n d e true p c = false ∧
      delegatedActEntersIntoForce64 n d e true p c = false := by
  constructor
  · exact DelegationClause.objection_blocks delegationTerms55 n d e p c
  · exact DelegationClause.objection_blocks delegationTerms64 n d e p c

/-- Art. 31(5): before the expiry of the period, both institutions must have said that they
    will not object. -/
theorem one_no_objection_not_enough (n d : Date) (e : Bool)
    (h : ¬ DelegationClause.objectionEnd delegationTerms55 n e < d) :
    delegatedActEntersIntoForce55 n d e false true false = false :=
  DelegationClause.one_early_statement_insufficient delegationTerms55 n d e h

/-- Art. 31(2): the delegation covers Art. 3(3), Art. 5(2), Art. 12(3), Art. 13 and Art. 35. -/
def delegatedActsScope : List String := ["3(3)", "5(2)", "12(3)", "13", "35"]

/-- Art. 31(2): the scope has five heads of delegation. -/
theorem delegatedActsScope_length : delegatedActsScope.length = 5 := rfl

/-- Art. 35: grounds for delegated amendment of the Annexes. -/
inductive AnnexAmendmentTrigger where
  /-- Conclusion of an agreement or arrangement with a third country. -/
  | agreementConcluded
  /-- Amendment of such an agreement or arrangement. -/
  | agreementAmended
  /-- Expiry of such an agreement or arrangement. -/
  | agreementExpired
  /-- Amendment of Union rules on statistics. -/
  | statisticsRulesAmended
  /-- Amendment of Union customs arrangements. -/
  | customsArrangementsAmended
  /-- Amendment of Union common rules for imports. -/
  | importRulesAmended
  deriving DecidableEq, Repr

/-- Art. 35: all six grounds. -/
def AnnexAmendmentTrigger.all : List AnnexAmendmentTrigger :=
  [.agreementConcluded, .agreementAmended, .agreementExpired, .statisticsRulesAmended,
   .customsArrangementsAmended, .importRulesAmended]

/-- Art. 35: the list of grounds is complete. -/
theorem AnnexAmendmentTrigger.mem_all (t : AnnexAmendmentTrigger) :
    t ∈ AnnexAmendmentTrigger.all := by
  cases t <;> simp [AnnexAmendmentTrigger.all]

/-- Art. 35: delegated annex amendment is allowed where one of the grounds is present. -/
def annexAmendmentAllowed (ground : Option AnnexAmendmentTrigger) : Bool :=
  ground.isSome

/-- Art. 35: no annex amendment without a listed ground. -/
theorem no_annex_amendment_without_ground : annexAmendmentAllowed none = false := rfl

/-- Art. 32: an urgency delegated act and a possible objection. -/
structure UrgencyAct where
  /-- Art. 32(1): the notification states the reasons for the use of urgency. -/
  reasonsStated : Bool
  /-- Art. 32(2): Parliament or Council objected under Art. 31(5) or (6). -/
  objectionByParliamentOrCouncil : Bool
  deriving DecidableEq, Repr

/-- Art. 32(1): the act applies as long as no objection is expressed. -/
def UrgencyAct.inForce (u : UrgencyAct) : Bool := !u.objectionByParliamentOrCouncil

/-- Art. 32(2): on objection the Commission repeals the act without delay. -/
def UrgencyAct.mustRepeal (u : UrgencyAct) : Bool := u.objectionByParliamentOrCouncil

/-- Art. 32(2): an objection by either institution requires immediate repeal and ends
    application. -/
theorem urgency_objection_repeals (u : UrgencyAct)
    (h : u.objectionByParliamentOrCouncil = true) :
    u.mustRepeal = true ∧ u.inForce = false := by
  simp [UrgencyAct.mustRepeal, UrgencyAct.inForce, h]

/-- Art. 32(1): in the absence of objection the urgency act applies. -/
theorem urgency_no_objection_applies (u : UrgencyAct)
    (h : u.objectionByParliamentOrCouncil = false) : u.inForce = true := by
  simp [UrgencyAct.inForce, h]

/-- Art. 32(1): the urgency notification must state the reasons for urgency. -/
def urgencyNotificationOk (reasonsStated : Bool) : Bool := reasonsStated

/-- Art. 32(1): a notification without reasons is not compliant. -/
theorem urgency_notification_needs_reasons : urgencyNotificationOk false = false := rfl

/-! ## National measures (Art. 33), report (Art. 34), repeal (Art. 36) and entry into force
(Art. 37) -/

/-- Art. 33(2)(a): national grounds permitting prohibitions, quantitative restrictions or
    surveillance measures. -/
inductive NationalGround where
  | publicMorality
  | publicPolicy
  | publicSecurity
  /-- Protection of health and life of humans, animals or plants. -/
  | healthAndLife
  /-- Protection of national treasures of artistic, historic or archaeological value. -/
  | nationalTreasures
  /-- Protection of industrial and commercial property. -/
  | industrialAndCommercialProperty
  deriving DecidableEq, Repr

/-- Art. 33(2)(a): all six grounds. -/
def NationalGround.all : List NationalGround :=
  [.publicMorality, .publicPolicy, .publicSecurity, .healthAndLife, .nationalTreasures,
   .industrialAndCommercialProperty]

/-- Art. 33(2)(a): the list of grounds is complete. -/
theorem NationalGround.mem_all (g : NationalGround) : g ∈ NationalGround.all := by
  cases g <;> simp [NationalGround.all]

/-- Art. 33(2): a basis for a national measure or formality. -/
inductive NationalBasis where
  /-- A ground of Art. 33(2)(a). -/
  | ground (g : NationalGround)
  /-- Art. 33(2)(b): a special foreign exchange formality. -/
  | foreignExchange
  /-- Art. 33(2)(c): a formality under an international agreement. -/
  | internationalAgreement
  deriving DecidableEq, Repr

/-- Art. 33(2): a national measure or formality is permitted only if it rests on a listed
    basis. -/
def nationalMeasurePermitted (basis : Option NationalBasis) : Bool := basis.isSome

/-- Art. 33(2): a national measure without a listed basis is not permitted. -/
theorem national_measure_needs_basis : nationalMeasurePermitted none = false := rfl

/-- Art. 33(2): every listed ground is a permitted basis. -/
theorem national_ground_permitted (g : NationalGround) :
    nationalMeasurePermitted (some (.ground g)) = true := rfl

/-- Art. 33(2) second and third subparagraphs: information to the Commission, or immediate
    communication upon adoption in extreme urgency. -/
def notificationTimingOk (extremeUrgency informedBefore communicatedImmediatelyOnAdoption : Bool) :
    Bool :=
  if extremeUrgency then communicatedImmediatelyOnAdoption else informedBefore

/-- Art. 33(2): in extreme urgency the measure is communicated immediately upon adoption. -/
theorem extreme_urgency_immediate :
    notificationTimingOk true false true = true ∧
      notificationTimingOk true true false = false := by
  decide

/-- Art. 33(2): outside extreme urgency the Commission is informed of measures to be introduced
    or amended. -/
theorem national_measure_informs_commission (e : Bool) :
    notificationTimingOk false e true = e := rfl

/-- Art. 33(1): obligations under agreements with third countries are not precluded. -/
def agreementObligationsPreserved (_specialRulesInAgreement : Bool) : Bool := true

/-- Art. 33(1): the Regulation never precludes fulfilment of such obligations. -/
theorem agreement_obligations_preserved (b : Bool) :
    agreementObligationsPreserved b = true := rfl

/-- Art. 34: information on implementation of the Regulation is included in the annual trade
    defence report under Art. 22a of Regulation (EC) No 1225/2009. -/
def annualReportIncludesImplementation (implementationInformation : Bool) : Bool :=
  implementationInformation

/-- Art. 34: the report content is exactly the implementation information supplied. -/
theorem annual_report_includes_implementation (b : Bool) :
    annualReportIncludesImplementation b = b := rfl

/-- Art. 36: Regulation (EC) No 517/94 is repealed. -/
def repealedRegulationCELEX : String := "31994R0517"

/-- Art. 36: the repealed act is Regulation (EC) No 517/94. -/
theorem repealed_regulation_is_517_94 : repealedRegulationCELEX = "31994R0517" := rfl

/-- Art. 36: references to the repealed Regulation are construed as references to this
    Regulation and read with the Annex VIII correlation table. -/
def referenceConstruedWithCorrelationTable (refersToRepealed annexVIIIApplied : Bool) : Bool :=
  !refersToRepealed || annexVIIIApplied

/-- Art. 36: a reference to the repealed Regulation requires the Annex VIII correlation table. -/
theorem old_reference_needs_correlation_table :
    referenceConstruedWithCorrelationTable true false = false := by
  simp [referenceConstruedWithCorrelationTable]

/-- Art. 37: publication in the Official Journal on 25 June 2015 (OJ L 160). -/
def published : Date := ⟨2015, 6, 25⟩

/-- Art. 37: entry into force on the twentieth day following publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 37: the Regulation entered into force on 15 July 2015. -/
theorem inForce_eq : inForce = ⟨2015, 7, 15⟩ := by decide

/-- Art. 37: the Regulation is binding in its entirety and directly applicable in all Member
    States. -/
def bindingAndDirectlyApplicable : Bool := true

/-- Art. 37: binding and directly applicable status holds. -/
theorem binding_directly_applicable : bindingAndDirectlyApplicable = true := rfl

/-! ## Annexes II and III -/

/-- Annex II (as amended by M1): the only listed country is the Democratic People's Republic of
    Korea. -/
def annexIICountries : List String := ["Democratic People's Republic of Korea"]

/-- Annex II: one country remains listed. -/
theorem annexII_only_dprk :
    annexIICountries = ["Democratic People's Republic of Korea"] := rfl

/-- Annex III: units of the annual quantitative limits. -/
inductive LimitUnit where
  | tonnes
  | thousandPieces
  | thousandPairs
  deriving DecidableEq, Repr

/-- Annex III: one annual quantitative limit entry. -/
structure QuotaEntry where
  category : String
  unit : LimitUnit
  quantity : Nat
  deriving DecidableEq, Repr

/-- Annex III: all 48 annual Union quantitative limits for the Democratic People's Republic of
    Korea. -/
def annexIIIQuotas : List QuotaEntry :=
  [ ⟨"1", .tonnes, 128⟩, ⟨"2", .tonnes, 153⟩, ⟨"3", .tonnes, 117⟩,
    ⟨"4", .thousandPieces, 289⟩, ⟨"5", .thousandPieces, 189⟩,
    ⟨"6", .thousandPieces, 218⟩, ⟨"7", .thousandPieces, 101⟩,
    ⟨"8", .thousandPieces, 302⟩, ⟨"9", .tonnes, 71⟩,
    ⟨"12", .thousandPairs, 1308⟩, ⟨"13", .thousandPieces, 1509⟩,
    ⟨"14", .thousandPieces, 154⟩, ⟨"15", .thousandPieces, 175⟩,
    ⟨"16", .thousandPieces, 88⟩, ⟨"17", .thousandPieces, 61⟩,
    ⟨"18", .tonnes, 61⟩, ⟨"19", .thousandPieces, 411⟩,
    ⟨"20", .tonnes, 142⟩, ⟨"21", .thousandPieces, 3416⟩,
    ⟨"24", .thousandPieces, 263⟩, ⟨"26", .thousandPieces, 176⟩,
    ⟨"27", .thousandPieces, 289⟩, ⟨"28", .thousandPieces, 286⟩,
    ⟨"29", .thousandPieces, 120⟩, ⟨"31", .thousandPieces, 293⟩,
    ⟨"36", .tonnes, 96⟩, ⟨"37", .tonnes, 394⟩, ⟨"39", .tonnes, 51⟩,
    ⟨"59", .tonnes, 466⟩, ⟨"61", .tonnes, 40⟩, ⟨"68", .tonnes, 120⟩,
    ⟨"69", .thousandPieces, 184⟩, ⟨"70", .thousandPieces, 270⟩,
    ⟨"73", .thousandPieces, 149⟩, ⟨"74", .thousandPieces, 133⟩,
    ⟨"75", .thousandPieces, 39⟩, ⟨"76", .tonnes, 120⟩, ⟨"77", .tonnes, 14⟩,
    ⟨"78", .tonnes, 184⟩, ⟨"83", .tonnes, 54⟩, ⟨"87", .tonnes, 8⟩,
    ⟨"109", .tonnes, 11⟩, ⟨"117", .tonnes, 52⟩, ⟨"118", .tonnes, 23⟩,
    ⟨"142", .tonnes, 10⟩, ⟨"151A", .tonnes, 10⟩, ⟨"151B", .tonnes, 10⟩,
    ⟨"161", .tonnes, 152⟩ ]

/-- Annex III: lookup by category. -/
def annexIIIQuotaFor (category : String) : Option QuotaEntry :=
  annexIIIQuotas.find? (fun e => e.category == category)

/-- Annex III: the table has 48 entries. -/
theorem annexIII_length : annexIIIQuotas.length = 48 := by decide

/-- Annex III: category 21 is 3 416 thousand pieces. -/
theorem annexIII_category_21 :
    (annexIIIQuotaFor "21").map (fun e => e.quantity) = some 3416 := by decide

/-- Annex III: category 12 is 1 308 thousand pairs. -/
theorem annexIII_category_12 :
    annexIIIQuotaFor "12" = some ⟨"12", .thousandPairs, 1308⟩ := by decide

/-- Annex IV: category 10 is not in the Annex III quota table. -/
theorem category_10_not_in_annexIII : annexIIIQuotaFor "10" = none := by decide

end EuLaw.Trade.TextileImports
