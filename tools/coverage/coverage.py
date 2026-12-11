"""Coverage of EU legislation in force by the Lean formalisation.

Lists every basic (not amending) regulation and directive in force, groups it by chapter of the
Directory of European Union legislation in force, and gives each act a status derived from the
repository:

  formalised  the act is modelled in EuLawLean/ and the modules cover its core provisions;
  partial     the act is modelled, but only a few articles or one part of it;
  todo        everything else.

Separately, and not counted as coverage, each act is flagged when it is a source act of a
cross-reference domain of tools/crossref/fetch.py (DOMAINS): its references to other acts have
been checked, but its rules are not formalised.

The modelled acts are the hand-reviewed table MODELLED below (with the rule used to tell
"formalised" from "partial"). As a check, the script also scans the headings of the module
docstrings under EuLawLean/ for act numbers and warns about any act in scope that is named in a
heading but missing from MODELLED.

Data source: the Publications Office CELLAR SPARQL endpoint
(https://publications.europa.eu/webapi/rdf/sparql), CDM properties:
  cdm:resource_legal_id_celex, cdm:resource_legal_in-force, cdm:resource_legal_id_sector,
  cdm:resource_legal_type (R, L), cdm:resource_legal_repertoire (REP: basic act listed in the
  Directory; LIE: linked, i.e. amending, act; CADUC: lapsed), cdm:work_has_resource-type
  (REG, REG_IMPL, REG_DEL, DIR, ...), cdm:work_created_by_agent (EP, CONSIL, COM, ECB),
  cdm:resource_legal_is_about_concept_directory-code (authority table dir-eu-legal-act),
  cdm:resource_legal_date_end-of-validity, cdm:expression_title (English), cdm:work_cites_work
  (incoming citations, counted per citing sector: 3 legislation, 6 case law).

Queries are sequential, split by decade of the CELEX number (the endpoint refuses to sort large
results), with a pause between requests; every response is cached (gzip) under
tools/coverage/data/sparql, so reruns are offline. Use --refresh to ignore the cache.

Article coverage: for modelled acts with a hand list in tools/coverage/articles/*.json and a
cached article list in tools/coverage/data/articles/, articles.py summary() gives the articles
covered out of the articles in force; an act with every article covered is shown as "complete".
extras.py adds the section "Beyond basic acts" (Commission acts, Treaty and Charter articles,
CJEU cases, cross-reference checker) at the end of COVERAGE.md.

Outputs: COVERAGE.md and coverage/<chapter>.md at the repository root, and
tools/coverage/data/acts.tsv (every act in scope, Commission acts included).

Run from the repository root:  python3 -I tools/coverage/coverage.py [--refresh]
Python 3 standard library only. Reads tools/crossref/fetch.py (DOMAINS, parsed, not imported) and
tools/crossref/overrides.json; writes nothing there.
"""

import ast
import gzip
import hashlib
import json
import os
import re
import sys
import time
import urllib.parse
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
DATA = os.path.join(HERE, "data")
sys.path.insert(0, HERE)  # python3 -I leaves the script directory out of sys.path
import articles  # noqa: E402
import extras  # noqa: E402
ENDPOINT = "https://publications.europa.eu/webapi/rdf/sparql"
REFRESH = "--refresh" in sys.argv
PAUSE = 1.0
DATE = "10 December 2026"
TODAY = "2026-12-10"

PREFIX = "PREFIX cdm: <http://publications.europa.eu/ontology/cdm#>\n"
STR = "<http://www.w3.org/2001/XMLSchema#string>"
TRUE = '"1"^^<http://www.w3.org/2001/XMLSchema#boolean>'
CB = "http://publications.europa.eu/resource/authority/corporate-body/"
DIR = "http://publications.europa.eu/resource/authority/dir-eu-legal-act/"
DECADES = ["3195", "3196", "3197", "3198", "3199", "3200", "3201", "3202"]

# ---------------------------------------------------------------- modelled acts (hand-reviewed)
#
# Rule. "formalised" (core provisions): the modules cover the mechanism that the act exists for
# (its central rights, obligations, thresholds or procedure), across its main operative
# chapters, so that a typical question under the act can be answered by the model.
# "partial" (a few articles): the modules cover one chapter, one procedure or a handful of
# articles of a larger act, and most of its operative provisions are not modelled.
# Acts only mentioned in a docstring (context, cross-references) are not counted. Amending acts
# whose changes are modelled (2026/2202, 2023/2842, 2024/1468, ...) are not basic acts and are
# covered through the act they amend.
MODELLED = {
    "32021R1058": ("formalised", "Regional/ERDF", "ERDF and Cohesion Fund as amended by 2024/795, 2024/3236 and 2025/1914: all specific objectives and their dates (Art. 3), dedicated priorities, exceptional pre-financing and co-financing derogations (Art. 3(1a) to (1c)), natural disaster rules, thematic concentration by GNI group or category of region with Art. 4(7) to (12) counting rules, scope Arts. 5 and 6 (large enterprises, InvestEU), exclusions and fossil fuel limits Art. 7, mid-term review Art. 7a (pre-financing, 10 % threshold, 2030 extension, border uplift, climate transfer), indicators Art. 8 and Annex II, 8 % urban Art. 11, EUI, I3, outermost regions Art. 14, delegation; CPR Cohesion Fund eligibility list and Art. 110 amounts; Annex I indicators only in part"),
    # celex: (status, modules, scope)
    "32013L0059": ("partial", "Nuclear/BSS", "Basic Safety Standards: scope and exclusions, principles, dose limits (occupational with the five-year and lens options, apprentices and students, pregnant workers, public), reference levels (existing and emergency situations, emergency workers, radon, building materials index, air crew), exposed workers, categories A and B, monitoring, medical surveillance, record retention, outside workers, graded approach and clearance, exemption values for a subset of nuclides with the mixture rule, high-activity sealed source values, medical exposures, emergency arrangements, dates; not modelled: discharge authorisations, expert recognition, orphan sources, existing-exposure strategies, the full exemption tables"),
    "32011L0070": ("formalised", "Nuclear/Waste", "spent fuel and radioactive waste: scope, ultimate responsibility, disposal abroad and export conditions with exceptions, national framework and programme contents, regulator independence, licensing, funding, transparency, reports every 3 years, self-assessment and peer review at least every 10 years, transposition"),
    "32006L0117": ("formalised", "Nuclear/Waste", "shipments of radioactive waste and spent fuel: scope and exclusions, shipment types, applicant and authority, acknowledgement and consent periods with tacit consent, refusal grounds, reshipment, validity, receipt acknowledgement, cost liability, prohibited exports, standard document, reports, transitional rules; exemption values are inputs"),
    "32006L0126": ("partial", "Transport/DrivingLicences", "Driving licence categories with their technical definitions and minimum ages, including the national age options, progressive access to A and the CPC age as a parameter (Art. 4); staging and equivalences, with transitivity of the entitlement relation (Art. 6); administrative validity of 10 (up to 15) and 5 years and the permitted shortenings (Art. 7(2), (3)); conditions of issue, residence or six months of study, one licence only (Art. 7(1), (5)); mutual recognition with the territorial limit of under-age licences and refusal after withdrawal (Arts. 2, 4(6), 11(4)); normal residence of 185 days (Art. 12); dates (Arts. 3(3), 13(2), 16, 17, 18) and repeal by Directive (EU) 2025/2205 from 26 November 2029 (Art. 6(4)(c) from 26 November 2027). Not modelled: model licence and microchip (Art. 1), Art. 4(5) exclusions, codes (Art. 5), committee (Arts. 8, 9), examiners (Art. 10), exchange procedures (Art. 11(1)-(3), (5), (6)), the network (Art. 15), tests and medical standards (Annexes); Directive 2025/2205 itself."),
    "32016R0052": ("formalised", "Nuclear/FoodWater", "maximum permitted levels of radioactive contamination after a nuclear accident: food, minor food and feed levels by group, nuclide grouping, dried products, implementing Regulations and their limits, placing on the market and transit; committee procedure and the minor food list not modelled"),
    "32016R0399": ("partial", "Migration/SchengenBorders", "Schengen Borders Code as amended by Regs 2017/2225 (EES, start 12 October 2025 under Decision 2025/1544) and 2024/1717: the 90/180-day rule as a sliding window with its equivalence to all 180-day windows (Art. 6(1), (1a), (2)), entry conditions and Art. 6(5) derogations, refusal with the Annex V standard-form grounds (Art. 14), EES registration and stamping across the progressive start of Reg 2025/1534 and the Art. 12a transitional period (Arts. 6a, 11, 12, 12a, 42a), checks and their relaxation (Arts. 8, 9), temporary reintroduction of internal border control with its duration caps, notification and opinion deadlines (Arts. 25 to 29, with C-368/20), entry into force (Art. 45); not modelled: definitions, crossing points, self-service systems and national facilitation programmes (Arts. 8a to 8d), staff and cooperation, specific rules (Arts. 15 to 24), Art. 23a transfers, ETIAS amendments, Annexes other than Annex V."),
    "31989R2219": ("formalised", "Nuclear/FoodWater", "export ban on food and feed above the maximum permitted levels, read with Reg 2016/52; definition of feedingstuffs; entry into force"),
    "31991L0676": ("partial", "Environment/Nitrates", "Nitrates Directive as amended by 2026/288: identification of waters under Art. 3(1) and Annex I A (groundwater and surface freshwater above 50 mg/l nitrates, measured or projected, after C-293/97; eutrophic waters), designation with the significant agricultural contribution test (Art. 3(2), C-293/97), notification within six months and review at least every four years (Art. 3(2), (4)), the whole-territory option (Art. 3(5)), code of good agricultural practice items (Art. 4(1)(a), Annex II), action programmes: two-year and one-year establishment, four-year implementation and review (Art. 5(1), (4), (7)), measuring points and the right of individuals (Art. 5(6), C-197/18), Annex III storage capacity and nitrogen balance, the 170 kg N/ha livestock manure cap with the 210 kg first-programme option, examined point (b) amounts and the 80 kg processed-manure allowance with its quality and Member State conditions (Annex III(2)(c)); monitoring every four or eight years and eutrophication review (Art. 6(1)); four-year reports due six months later (Art. 10); transposition (Art. 12(1)); deadlines under Reg 1182/71; proved: 170 kg cap absent derogation, 210 kg bound, 50 mg/l threshold, monotonicity, review gaps, eight-year bound; counterexamples: exactly 50 mg/l, processed manure above 170 kg, eight-year monitoring; not modelled: Art. 3(3) concertation, Art. 4(1)(b) and (2), Art. 5(2), (3), (5) beyond inputs, Annex III(1)(1) and (2)(c)(v) to (x) beyond inputs, Art. 6(2) and Annex IV, Arts. 7 to 9, 11, Annex V, Art. 12(2), (3), 13"),
    "32013L0051": ("formalised", "Nuclear/FoodWater", "radioactivity in drinking water: scope and exemptions, parametric values (radon, tritium, indicative dose), national radon level and remedial level, screening, derived concentrations and detection limits, sum formula, monitoring frequencies, remedial duties, points of compliance, transposition"),
    "31999L0003": ("formalised", "Nuclear/FoodWater", "Community list of foods treated with ionising radiation (dried herbs, spices and vegetable seasonings up to 10 kGy), free movement, dates"),
    "31999L0031": ("partial", "Environment/Landfill", "Landfill Directive as amended by 2018/850 and 2024/1785: definitions of landfill and isolated settlement (Art. 2), scope, exclusions and small island and settlement exemptions (Art. 3), classes of landfill (Art. 4), biodegradable municipal waste targets of 75, 50 and 35 % of 1995 with the four-year derogation (Art. 5(1) and (2)), waste not accepted: liquid, explosive, oxidising, flammable, corrosive, infectious clinical waste, tyres with their dates and exceptions, waste failing Annex II, separately collected waste (Art. 5(3)), the 2030 recovery endeavour (Art. 5(3a)), dilution ban (Art. 5(4)), 10 % municipal landfill cap by 2035 with postponement to 2040 and the 25 % floor (Art. 5(5) to (9), Annex IV), calculation rules (Art. 5a), early warning date (Art. 5b), waste accepted per class and treatment (Art. 6), permit conditions (Art. 8), costs with at least 30 years of after-care (Art. 10), acceptance procedures (Art. 11), closure and after-care (Art. 13), existing landfills (Art. 14), reporting deadline (Art. 15); proves the targets ordered and monotone, the 10 % cap from 2040 at the latest with a 25 % interim cap, banned waste never accepted, tyre and Art. 5(3a) counterexamples and non-vacuity witnesses; not modelled: underground storage exemption (Art. 3(5)), permit application and content (Arts. 7 and 9), operational monitoring (Art. 12), Commission powers and committee (Arts. 5c, 15a to 17) and the technical Annexes I to III"),
    "31999L0062": ("partial", "Transport/RoadCharging", "Eurovignette Directive 1999/62/EC as amended by 2022/362 and 2025/2459 (consolidated 24.12.2025), with the Art. 7ga(1) and 8(3) changes of 2026/2610 as a separate version: scope and vehicle categories (Arts. 1, 2), member state of registration and Annex I minimum vehicle taxes with the Art. 6 derogations (Arts. 5, 6), networks, no toll and user charge on the same section, non-discrimination, concession grandfathering, optional exemptions, end of heavy-duty user charges on the core TEN-T from 25 March 2030 and its derogations, 12-tonne option (Art. 7), user-charge ceilings for heavy-duty vehicles and cars and Annex II maxima (Art. 7a), combined systems (Art. 7aa), infrastructure charge within recoverable costs read with C-321/19 (Art. 7b), external-cost charge reference values of Annex IIIb and the unambiguous cells of Annex IIIc (Arts. 7c, 7ca, 7cb), congestion charge equivalence factors (Art. 7da, Annex V), mark-up tiers (Art. 7f), time and Euro variation (Art. 7g), CO2 emission classes and reduction bands with the zero-emission window to 30 June 2031 (Art. 7ga), notifications (Arts. 7e, 7h), discounts (Art. 7i), evidence period (Art. 7j), common systems (Art. 8), excluded charges and earmarking (Art. 9), delegation (Art. 9e), exchange rates, HICP indexation and reports (Arts. 10, 10a, 11), dates (Arts. 12, 13); links to ETS2 (Art. 7ga(11)) and the Energy Taxation Directive. Not modelled: national tax list and collection (Arts. 3, 4), Art. 7d, light-duty variation (Art. 7gb, Annex VII), compensation (Art. 7k), monitoring and penalties (Arts. 8a, 9a), common toll systems (Art. 8b), committee and delegated acts (Arts. 9b to 9d), Annexes 0, III, IIIa, IV and VI, class 1 values of Annex IIIc."),
    "32009L0071": ("formalised", "Nuclear/Safety", "Nuclear Safety Directive as amended by 2014/87: scope, accidents and incidents, national framework, regulator independence and tasks, non-delegable licence holder responsibility, emergency arrangements, transparency, safety objective, defence in depth, periodic safety reviews, self-assessments and peer reviews, reports, transposition and waiver"),
    "32021R0948": ("formalised", "Nuclear/Safety", "European Instrument for International Nuclear Safety Cooperation 2021-2027: envelope, objectives, programming, implementation thresholds, provisioning and review, eligibility, cooperation criteria, evaluation and dates"),
    "31962L0302": ("formalised", "Nuclear/Safety", "skilled employment in nuclear energy: definition, Annex list of jobs, authorisation without nationality conditions"),
    "32006R0765": ("formalised", "Sanctions/EuropeAsia, Sanctions/Belarus2", "Belarus: asset freeze criteria and derogations, circumvention, export, transit and import bans by list with exemptions, authorisation and refusal rules, information exchange on authorisations, legacy contracts, securities, loans, deposits and crypto, public financing, services, transactions ban, road transport, aviation ban and flight plans, no-claims with non-recognition of third-country and ISDS decisions, recovery of ISDS damages, partner-country exchanges, review and duration; annex lists not modelled"),
    "32023R0888": ("formalised", "Sanctions/EuropeAsia", "Moldova destabilisation: criteria, asset freeze and derogations with notice periods, humanitarian exemption and deemed authorisation, circumvention, liability, no-claims, cooperation, scope, review, duration; annex lists not modelled"),
    "32019R1890": ("formalised", "Sanctions/EuropeAsia", "Türkiye drilling in the Eastern Mediterranean: criteria, asset freeze and derogations, circumvention, liability, no-claims, cooperation, scope, review, duration, listing history (empty since 26 November 2025)"),
    "32025R0487": ("formalised", "Sanctions/EuropeAsia", "implementing 2019/1890: deletion of one entry, modelled as listing counts with the parent regime"),
    "32017R1509": ("formalised", "Sanctions/EuropeAsia", "DPRK: import and export bans by annex with derogations, catch-all, joint ventures, transfer thresholds with linked aggregation, banking prohibitions, mission accounts, asset freezes with UN Committee conditions, humanitarian exemption, ports, aircraft, vessel services, ship-to-ship transfers, no-claims, review; annex lists not modelled"),
    "32013R0401": ("formalised", "Sanctions/EuropeAsia", "Myanmar/Burma: repression equipment, military assistance, dual-use to military end-users, monitoring equipment, derogations, asset freeze criteria and derogations, humanitarian exemption and deemed authorisation, circumvention, no-claims, scope, review, duration; annex lists not modelled"),
    "32012R0267": ("formalised", "Sanctions/IranYemenLibya", "Iran nuclear regime after the 2025 snapback: export, import, investment, asset freeze, transfer, banking, insurance and shipping measures, all exemptions and derogations including the wind-down to 1 January 2026, Committee procedures, final provisions; annex lists not modelled"),
    "32023R1529": ("formalised", "Sanctions/IranYemenLibya", "Iran drones, missiles and freedom of navigation: export and transit ban, ports and locks, criteria, derogations with silence rule, reporting, no-claims, duration; annex lists not modelled"),
    "32014R1352": ("formalised", "Sanctions/IranYemenLibya", "Yemen UN regime: arms-related ban, asset freeze, humanitarian carve-out, Committee-conditioned derogations, crediting, no-claims, UN-only listing; annex lists not modelled"),
    "32016R0044": ("formalised", "Sanctions/IranYemenLibya", "Libya: repression and migrant-smuggling items, arms embargo and exemptions, asset freezes, derogations including Libyan Investment Authority rules, vessels, no-claims, review; annex lists not modelled"),
    "32012R0258": ("formalised", "Security/Firearms", "firearms export authorisation under the UN Firearms Protocol: scope and exclusions, kinds of authorisation, consultation and objection, import and transit checks with tacit non-objection, processing times, validity, simplified procedures, suspension, mandatory refusals, records, transition to the recast 2025/41 (applies from 12 February 2029); Annex I codes not modelled"),
    "32022L2557": ("formalised", "Security/CriticalEntities", "Critical Entities Resilience Directive: sectors and carve-outs, identification by 17 July 2026 and notification, resilience obligations and their timing, risk assessments, national strategies, incident notification within 24 hours and follow-up, entities of particular European significance and advisory missions, reporting and transposition dates; supervision powers and penalty amounts left to Member States"),
    "32025R1106": ("formalised", "Security/SAFE", "Security Action for Europe: product categories, common procurement and its derogation, EUR 150 billion loans, maturity, 15 % pre-financing, 60 % concentration cap, request and decision deadlines, payment requests and suspension, eligibility of entities and the 35 % non-EU component cost limit; implementing decisions as test data"),
    "32014R0833": ("formalised", "Sanctions/Russia833, Sanctions/Russia833B", "export bans by annex with transit bans, exemptions, derogations, legacy contracts, wind-downs and divestment; import bans (oil, LNG, steel quotas, gold, diamonds, Annex XXI quotas); oil price cap and storage; energy and mining investment; aviation, port and road transport bans; tankers and shadow fleet; LNG reloading, terminals and projects; Ukrainian cultural goods; securities and loans; transaction bans with exemptions, wind-downs, account-closing and divestment derogations; deposits, crypto and Central Bank measures; banknotes, ratings, procurement, programmes, trusts; services; critical infrastructure and gas storage; IP offices, donations, reinsurance, diplomats travel; media; no-Russia clause, best efforts, due diligence; no-claims, damages, anti-suit, forum, ISDS; Paks II; customs release; liability, circumvention, scope, duration; annex lists not modelled"),
    "32023R0180": ("formalised", "Sanctions/Russia833", "date from which the Art. 2f broadcasting ban applies to four outlets (1 February 2023); names not modelled"),
    "32023R0722": ("formalised", "Sanctions/Russia833", "date from which the Art. 2f broadcasting ban applies to two outlets (10 April 2023); names not modelled"),
    "32024R1776": ("formalised", "Sanctions/Russia833", "date from which the Art. 2f broadcasting ban applies to four outlets (25 June 2024); names not modelled"),
    "32025R0701": ("formalised", "Sanctions/Russia833", "date from which the Art. 2f broadcasting ban applies to eight outlets (9 April 2025); names not modelled"),
    "32024R1673": ("formalised", "Sanctions/Russia833", "CSD windfall contribution under Art. 5a of Reg 833/2014: report and audited statement deadlines, payment within 5 working days, reconciliation, retained amounts, record keeping"),
    "32017R2063": ("formalised", "Sanctions/Americas", "Venezuela: military services, repression and surveillance equipment and monitoring services with derogations, asset freeze with ownership and control, criteria, derogations and humanitarian exemption with silence rule, information duty, circumvention, liability, no-claims, review, duration, scope; annex lists not modelled"),
    "32018L1972": ("partial", "Digital/ElectronicCommunications", "European Electronic Communications Code: general authorisation and notification content (Art. 12), time limits for rights of use for radio spectrum and numbers (Arts. 48(6), 55(7), 94(3)-(4)), duration of wireless broadband spectrum rights with 20-year predictability (Art. 49), affordable universal service and Annex V (Art. 84), contract summary (Art. 102), 24-month maximum commitment, prolongation and terminal-equipment compensation (Art. 105), switching and number porting within one working day with national compensation (Art. 106), 112 emergency access (Art. 109), entry into force and application (Arts. 124, 126); not modelled: NRAs and BEREC, market analysis and access obligations, spectrum coordination, universal service financing, the other end-user rights, and the Digital Networks Act proposal of January 2026 (mentioned only)"),
    "32019R1716": ("formalised", "Sanctions/Americas", "Nicaragua: asset freeze with ownership and control, criteria, derogations, humanitarian exemption and silence rule, crediting, information duty, circumvention, liability, no-claims, duration, scope; annex list not modelled"),
    "32022R2309": ("formalised", "Sanctions/Americas", "Haiti: arms embargo and derogations, asset freeze for the UN and Council lists, criteria, humanitarian exemption, derogations with Sanctions Committee steps, reporting, no-claims, review, duration, scope; annex lists not modelled"),
    "32024R0287": ("formalised", "Sanctions/Americas", "Guatemala: asset freeze with ownership and control, criteria, derogations, humanitarian exemption and silence rule, crediting, information duty, reporting and circumvention, no-claims, review, duration, scope; annex list not modelled"),
    "32018R1542": ("formalised", "Sanctions/Thematic", "chemical weapons regime: listing criteria, asset freeze, derogations and exemptions including the humanitarian exemption and silence rule, prior decisions and contracts, crediting, no-claims, circumvention, liability, scope, duration; annex names not modelled"),
    "32019R0796": ("formalised", "Sanctions/Thematic", "cyber-attacks regime: field of application and significant-effect factors, asset freeze, derogations, humanitarian exemption, no-claims, circumvention, liability, scope, duration; annex names not modelled"),
    "32020R1998": ("formalised", "Sanctions/Thematic", "global human rights regime: violations and actors covered, asset freeze, derogations, humanitarian exemption with asterisk carve-out, no-claims, circumvention, liability, scope, duration; annex names not modelled"),
    "32020R2092": ("partial", "Budget/Conditionality", "Rule-of-law conditionality: definitions of the rule of law and government entity (Art. 2), indications of breaches (Art. 3), conditions for measures with the sufficiently direct link read in C-156/21 and C-157/21 with the EPPO participation of Art. 4(2)(g) reused from the EPPO module (Art. 4), the eleven measures by management mode, persistence of obligations towards final recipients, quarterly reports, proportionality and complaint proof (Art. 5), procedure time limits under Regulation 1182/71 and the Council's qualified majority (Art. 6), reassessment, outcomes and the n+2 re-entry rule (Art. 7), dates (Arts. 9 and 10); not modelled: Art. 5(4) website and 5(5) recovery efforts, Art. 6(2) structured dialogue and 6(3), (4), (8) sources of the assessment, Art. 7(1) and the procedure by analogy of Art. 7(2), Art. 8 information of the Parliament, Art. 1 (subject matter only)."),
    "32024L1226": ("formalised", "Sanctions/Thematic", "sanctions crimes directive: offences, EUR 10 000 threshold and aggregation, serious negligence, humanitarian carve-out, attempt, minimum maximum prison terms, legal-person fines, aggravating and mitigating circumstances, limitation, jurisdiction, dates; confiscation, cooperation and statistics not modelled"),
    "32003R0147": ("formalised", "Sanctions/AfricaA", "Somalia: financing and technical assistance ban, exemptions and authorisations with committee procedures, charcoal ban, IED components, pre-arrival declarations, scope"),
    "32004R0314": ("formalised", "Sanctions/AfricaA", "Zimbabwe arms embargo and repression equipment as amended by 2026/384 (asset freeze deleted): derogations without retroactivity, mining explosives, exemption, scope, duration; item list not modelled"),
    "32005R1183": ("formalised", "Sanctions/AfricaA", "DR Congo: arms embargo on non-governmental actors as rewritten by 2026/2374, UN and Council asset freezes with criteria, humanitarian exemption and authorisation, committee procedures, liens, liability, no-claims, circumvention, scope, end dates; annex names not modelled"),
    "32009R1284": ("formalised", "Sanctions/AfricaA", "Guinea asset freeze: criterion, derogations, humanitarian exemption and deemed authorisation, liens, liability, circumvention, review, duration; annex names not modelled"),
    "32010L0013": ("partial", "Digital/AudiovisualMedia", "Audiovisual Media Services Directive 2010/13/EU as amended by Directive 2018/1808 and Regulation 2024/1083 (Art. 30b deleted): AVMS and video-sharing platform definitions (Art. 1(1)(a), (aa)) with their exclusivity; jurisdiction under Art. 2(3) (head office, editorial decisions, workforce, first activity) with a uniqueness proof, satellite up-link and capacity fallbacks (Art. 2(4)), Art. 2(5), Art. 2(6) and the ERGA 15 working days (Art. 2(5c)); freedom of reception and derogations (Art. 3(2), (3), (5), (6)) with Reg 1182/71 periods; protection of minors (Art. 6a); European works on demand, 30 % share and low turnover or audience exemptions as parameters (Art. 13); television quotas (Arts. 16, 17, 18); interruptions (Art. 20(2)); advertising limits of 20 % per window and exclusions (Art. 23); Arts. 25 and 26; right of reply (Art. 28); video-sharing platform jurisdiction (Art. 28a) and measures (Art. 28b). Not modelled: commercial communications (Arts. 9 to 11, 19, 21, 22, 24), accessibility (Art. 7), prominence of general interest services (Art. 7a), events of major importance and short news reports (Arts. 14, 15), Art. 4 anti-circumvention, regulators (Arts. 30, 30a), final provisions."),
    "32010L0064": ("formalised", "CriminalProcedure/Interpretation", "Right to interpretation and translation in criminal proceedings: scope incl. EAW proceedings and the minor-offence carve-out (Art. 1), interpretation without delay, counsel communication, impediments, remedies, remote interpretation (Art. 2), translation of essential documents, reasoned requests, EAW translation, oral translation or summary, waiver (Art. 3), costs irrespective of outcome (Art. 4), quality, registers and confidentiality (Art. 5), training (Art. 6), record-keeping (Art. 7), non-regression (Art. 8), transposition, report, entry into force, addressees with Denmark out (Arts. 9 to 12); not modelled: Art. 9(2) and (3), national challenge procedures, case law."),
    "32010L0075": ("partial", "Environment/IndustrialEmissions", "Industrial Emissions Directive 2010/75/EU as amended by Directive 2024/1785 (IED 2.0), with the staged application of Art. 3 of 2024/1785 (per-installation switch to the amended Arts. 14 and 15 at the first triggering permit update or 1 September 2036, new Annex I activities of installations operating before 1 July 2026 by 1 July 2030, or by BAT conclusions and 1 September 2034, Annex Ia from 8 October 2030, 2031 or 2032 under Decision 2026/2260, legacy derogations reassessed by 1 July 2030): permit or registration (Art. 4), Annex I selection with capacity thresholds and substantial change (Arts. 10, 20(3)), minimum permit conditions by version (Art. 14(1)), ELVs not above the upper BAT-AEL (2010) or at the strictest achievable level (2024) under Art. 15(3)(a), point (b) with the annual emissions check, the cost derogation with the Annex II disproportionality test, the Annex ELV cap and four-yearly reassessment (Art. 15(5), formerly 15(4)), the crisis derogation (Art. 15(7)), reconsideration within four years of BAT conclusions and the Art. 21(5) triggers (Art. 21), inspections with 1- and 3-year maximum intervals, 6-month follow-up and report deadlines (Art. 23), large combustion plants scope and aggregation (Arts. 28, 29), Annex V Part 1 or Part 2 (Art. 30(2), (3), (7)) with the SO2, NOx and dust tables for solid and liquid fuels and the Art. 30(5), (6) derogations, Annex Ia livestock units for pigs and poultry against the 2010 Annex I point 6.6 places (Art. 70a), the 3 % turnover floor for maximum fines from 1 July 2026 (Art. 79(2)), compensation and limitation start (Art. 79a), dates (Arts. 80, 83). Theorems: ELV never above the BAT-AEL absent a derogation, derogated ELV within the Annex cap, amended rules stricter than 2010, reassessment and reconsideration within four years, inspection ceilings between 1 and 3 years, no Chapter VIa before October 2030, Part 2 never less strict than Part 1, penalty floor with counterexamples. Not modelled: Arts. 5 to 9, 11 to 13, 14a, 15a, 16 to 19, 22, 24 to 27e, the rest of Chapter III, Chapters IV to VI, Chapter VIa beyond Annex Ia, the other Annex I points, Annex V gaseous fuels and footnote values."),
    "32010R0356": ("formalised", "Sanctions/AfricaA", "Somalia UN asset freeze: criteria, humanitarian exemption, committee no-objection and approval, liens, military services ban, liability, scope; annex names not modelled"),
    "32014R0224": ("formalised", "Sanctions/AfricaA", "Central African Republic: arms embargo on armed groups, asset freeze criteria, humanitarian exemption, committee procedures, liens, prior contracts, liability, no-claims, circumvention, scope; annex names not modelled"),
    "32014R0747": ("formalised", "Sanctions/AfricaA", "Sudan (Darfur): arms-related services ban and derogations, UN asset freeze, humanitarian exemption, committee procedures, liens, liability, no-claims, review; annex names not modelled"),
    "32023R2147": ("formalised", "Sanctions/AfricaA", "Sudan political transition: gold import ban, mining goods export ban with cyanide wind-down, asset freeze criteria, derogations, humanitarian exemption and deemed authorisation, reporting by listed persons, circumvention, no-claims, review, duration; annex names not modelled"),
    "32012R0036": ("formalised", "Sanctions/Levant", "Syria after the 2025 lifting: remaining export, service and cultural-property restrictions, asset freeze and criteria, all derogations and exemptions with notice periods and deemed grants, no-claims, liability, reporting, review, scope, duration; annex lists not modelled"),
    "32024R1517": ("formalised", "Sanctions/Levant", "implementing 36/2012: Annex II changes, modelled in the listing timeline with the parent regime"),
    "32025R0408": ("formalised", "Sanctions/Levant", "implementing 36/2012: delistings and the Central Bank of Syria moved to Annex IIb, spent on 29 May 2025, modelled as a timeline with the parent regime"),
    "32006R1412": ("formalised", "Sanctions/Levant", "Lebanon arms-related services: prohibitions, derogations (notification, 14-day objection, UNIFIL routes, prior authorisation), scope"),
    "32006R1896": ("partial", "CivilJustice/OrderForPayment", "European order for payment procedure: scope and Denmark's non-participation (Art. 2), cross-border cases (Art. 3), due pecuniary claims (Art. 4), consumer defendants sued only at their domicile (Art. 6(2)), examination, rectification, partial proposal and rejection (Arts. 8 to 11), issue target and opposition deadline under Reg 1182/71 (Arts. 12 and 16), effect of opposition (Art. 17), enforceability and abolition of exequatur (Arts. 18 and 19), review (Art. 20), refusal and stay of enforcement (Arts. 22 and 23), no mandatory representation (Art. 24); not modelled: service (Arts. 13 to 15), enforcement documents (Art. 21), court fees (Art. 25), Member State information and final provisions (Arts. 26 to 32), standard forms"),
    "32021R1275": ("formalised", "Sanctions/Levant", "Lebanon: asset freeze and criteria, derogations and humanitarian exemption, reporting, circumvention, liability, no-claims, review, scope, duration; Annex I empty"),
    "32006R0305": ("formalised", "Sanctions/Levant", "Hariri assassination: asset freeze, humanitarian exemption, derogations subject to Sanctions Committee approval, crediting, reporting, liability, scope; Annex I empty"),
    "32014R0208": ("formalised", "Sanctions/RussiaRegimes", "misappropriated Ukrainian state funds: asset freeze, derogations, cooperation, circumvention, liability, no-claims, review, duration, scope; annex names not modelled"),
    "32014R0692": ("formalised", "Sanctions/RussiaRegimes", "Crimea and Sevastopol: import ban with the Ukrainian certificate, investment ban and grandfathered contracts, goods, services and software bans with exceptions and derogations, tourism and cruise port ban, authorisations, circumvention, no-claims, damages and forum, scope, duration; goods annexes not modelled"),
    "32022R0263": ("formalised", "Sanctions/RussiaRegimes", "non-government controlled areas of Donetsk, Kherson, Luhansk and Zaporizhzhia: territorial prohibitions with exceptions and derogations, humanitarian exemption, absolute tourism ban, grandfathered contracts, no-claims, damages, forum, scope, duration; goods annexes not modelled"),
    "32024R1485": ("formalised", "Sanctions/RussiaRegimes", "situation in Russia: repression-equipment ban and authorisation regime, asset freeze with derogations including divestment, humanitarian derogation and silence rule, reporting, liability, no-claims, review, scope, duration; annex names not modelled"),
    "32024R2642": ("formalised", "Sanctions/RussiaRegimes", "Russia's destabilising activities: tangible assets, Annex IV transactions and broadcasting bans, asset freeze with derogations, humanitarian exemption and silence rule, reporting, circumvention, liability, no-claims, review, scope, duration; annex names not modelled"),
    "32025R0968": ("formalised", "Sanctions/RussiaRegimes", "implementing 2024/2642: replacement of one listing entry, modelled with the parent regime"),
    "32025R1894": ("formalised", "Sanctions/RussiaRegimes", "implementing 269/2014: entries updated and deleted, entry into force and renewal, modelled with the Sanctions/AssetFreeze listings"),
    "32025R2600": ("formalised", "Sanctions/RussiaRegimes", "Art. 122 TFEU immobilisation of Central Bank of Russia assets: transfer prohibition, reporting, safeguards, review and cessation conditions"),
    "32015R0735": ("formalised", "Sanctions/AfricaB", "South Sudan: arms-related services ban and derogations, UN and autonomous asset freezes, humanitarian exemption, derogations with Sanctions Committee conditions, crediting, reporting, circumvention, liability, no-claims, review, scope; annex names not modelled"),
    "32015R1755": ("formalised", "Sanctions/AfricaB", "Burundi asset freeze: criteria, humanitarian exemption and authorisation, derogations, crediting, reporting, circumvention, liability, no-claims, review, duration, scope; list empty since 2025/1940"),
    "32017R1770": ("formalised", "Sanctions/AfricaB", "Mali asset freeze: criteria, humanitarian exemption and authorisation, derogations including diplomatic missions, information duty, crediting, reporting, circumvention, liability, no-claims, review, duration (14 December 2026 pending renewal), scope; annex names not modelled"),
    "32023R2406": ("formalised", "Sanctions/AfricaB", "Niger asset freeze: criteria, humanitarian exemption and authorisation, derogations including diplomatic missions, reporting by listed persons, circumvention, liability, no-claims, review, duration, scope; list empty"),
    "32012R0377": ("formalised", "Sanctions/AfricaB", "Guinea-Bissau asset freeze: criteria, humanitarian exemption, derogations (prior lien rule, no prior-contract derogation), crediting, reporting, circumvention, liability, review, scope; list empty since 2025/1933"),
    "32011R0101": ("formalised", "Sanctions/AfricaB", "Tunisia misappropriation freeze: criteria, deceased persons, humanitarian exemption and authorisation, derogations, crediting, reporting and information sharing with Tunisia, circumvention, liability, review, duration, scope; annex names not modelled"),
    "32001R2580": ("formalised", "Sanctions/Terrorism", "EU terrorist list as rewritten by Reg 2026/456: asset freeze with ownership and control, competent-authority listing criteria and associates, derogations, humanitarian exemption (until 22 February 2027) and deemed grant, circumvention, reporting, liability, no-claims, listing and six-monthly review, scope; annex names not modelled"),
    "32002L0014": ("partial", "Social/InformationConsultation", "Information and consultation framework Directive 2002/14/EC as amended by 2015/1794: definitions (Art. 2), scope thresholds 50 or 20 by Member State choice with the national counting method bounded by C-385/05, tendency undertakings and the deleted seafarer option (Art. 3), subjects (a) to (c), information and consultation modalities and consultation with a view to agreement (Art. 4), derogating agreements (Art. 5), confidentiality, serious-harm exemption and review (Art. 6), link with 98/59 and 2001/23 and non-regression (Art. 9), transitional thresholds 150/100 and 100/50 (Art. 10), dates (Arts. 11 to 14), C-176/12 on horizontal effect; not modelled: the qualitative content of Arts. 1, 7 and 8 beyond Boolean inputs."),
    "32016R1127": ("formalised", "Sanctions/Terrorism", "former list act of Reg 2580/2001 (in force 14 July 2016, repealed 29 January 2017), modelled with the parent regime; names not modelled"),
    "32023R2765": ("formalised", "Sanctions/Terrorism", "addition of two persons to the Reg 2580/2001 list, spent from 16 January 2024, modelled with the parent regime; names not modelled"),
    "32002R0881": ("formalised", "Sanctions/Terrorism", "UN ISIL/Al-Qaida list: asset freeze of Annexes I and Ia, making-available ban, humanitarian exemption, Sanctions Committee procedure and time limits, military assistance ban, circumvention, reporting, liability, listing with Kadi review and Ombudsperson background, scope; annex names not modelled"),
    "32016R1686": ("formalised", "Sanctions/Terrorism", "autonomous ISIL/Al-Qaeda measures: asset freeze, humanitarian exemption, criteria, listing and 12-month review, derogations, military services ban, circumvention, liability, no-claims, scope, duration; annex names not modelled"),
    "32024R0386": ("formalised", "Sanctions/Terrorism", "Hamas and Palestinian Islamic Jihad: asset freeze, criteria and Politburo presumption, derogations, humanitarian exemption with deemed grant, reporting, circumvention, liability, no-claims, listing and review, scope, duration; annex names not modelled"),
    "32011R0753": ("formalised", "Sanctions/Terrorism", "UN 1988 Taliban list: technical assistance ban, asset freeze and Afghanistan humanitarian exemption, criteria, Committee derogations, liability, reporting, listing and UN delisting, scope; annex names not modelled"),
    "31997R1103": ("formalised", "Economy/Euro", "euro conversion: six-significant-figure rates, no rounding of rates, no inverse rates, triangulation via the euro, rounding to the nearest cent, continuity of instruments; round-trip theorems and counterexamples"),
    "31998R0974": ("formalised", "Economy/Euro", "introduction of the euro as amended up to 2025/1408: participating Member States, adoption and changeover dates including Bulgaria, transitional and phasing-out periods, legal tender, dual circulation, 50-coin rule, free exchange, national-currency references; redenomination only in part"),
    "31998R2866": ("formalised", "Economy/Euro", "all 21 irrevocable conversion rates as amended up to 2025/1409, six significant figures"),
    "32004R2182": ("formalised", "Economy/Euro", "medals and tokens similar to euro coins: reference band, similar designs, exemptions, authorisation, spent transitional rules"),
    "32014R0729": ("formalised", "Economy/Euro", "euro coin denominations and technical specifications, commemorative face value, design change rules, approval timeline"),
    "32012R0651": ("formalised", "Economy/Euro", "issuance of euro coins: face-value issuance and the 5 % exception, commemorative coins and volume ceilings, collector coins"),
    "32011R1214": ("formalised", "Economy/Euro", "professional cross-border transport of euro cash by road: scope, licence, staff and training, transport options and staffing, arrangements, penalties, emergency measures, pay, review dates; annex technical specifications not modelled"),
    "32021R0840": ("formalised", "Economy/Euro", "Pericles IV: period, envelope EUR 6 193 284, co-financing, eligible entities, evaluation and delegation dates"),
    "32012R0236": ("formalised", "Finance/Markets", "Short Selling Regulation as amended: net short positions, notification and publication thresholds, sovereign thresholds, deadlines and records, cover and locate rules, sovereign CDS, buy-in, exemptions, emergency measures, circuit breaker, ESMA intervention"),
    "32014R0909": ("formalised", "Finance/Markets", "CSDR as amended by 2023/2845 and 2025/2075: book-entry dates, T+2 and T+1 from 11 October 2027, cash penalties, fail days and exclusions, mandatory buy-in (not activated), sanction minima"),
    "32010R1092": ("formalised", "Finance/Markets", "ESRB as amended by 2019/2176 and 2025/2088: General Board and Steering Committee composition, chair, incompatibilities, voting, majorities and quorums, warnings and recommendations, act-or-explain follow-up, review dates"),
    "32010R1093": ("partial", "Banking/EBA", "EBA Regulation as amended by 2019/2175, 2024/1620 and 2025/2088: scope (Art. 1(2), (3)), instruments and their effect (Art. 8(2)), RTS and ITS procedure with the Commission's three months (ITS extendable by one month), six-week resubmission, adoption without a draft and the RTS objection period of three plus three months (Arts. 10, 13 to 15), guidelines and recommendations with comply-or-explain in two months (Art. 16), breach of Union law with its two-month, ten-working-day and three-month limits and decisions to financial institutions (Art. 17), emergency decisions (Art. 18), binding mediation (Art. 19), Board of Supervisors majorities (Art. 44(1), (3b)), Board of Appeal majority, appeal and decision periods (Arts. 58(6), 60), reasoned advice (Art. 60a), court review (Art. 61, C-911/19); not modelled: governance and Management Board, peer reviews, information collection, colleges, systemic risk, budget, delegation and revocation (Arts. 11, 12)"),
    "32010R1094": ("partial", "Banking/EIOPA", "EIOPA Regulation, consolidated 02010R1094-20251110: scope (Art. 1(2), (3), Solvency II except Title IV, IDD, IORP II), instruments and their appealability (Arts. 8(2), 60(1), 60a), product intervention reviews (Art. 9(5)), RTS and ITS procedures with the Commission's three months (extendable by one for ITS only), six weeks for resubmission and the three plus three months objection period (Arts. 10, 13 to 15), comply-or-explain within two months (Art. 16), opinions on Solvency II acquisitions (Art. 16a(3)), breach of Union law deadlines (Art. 17), emergency decisions (Art. 18), mediation (Art. 19), Board of Supervisors majorities and the written procedure (Arts. 40(1), 44), Management Board (Arts. 45, 45a), Chairperson's term (Art. 48), Board of Appeal majority, terms and deadlines (Arts. 58, 60); reuses the structures of the EBA module and proves the shared deadlines equal. Not modelled: other tasks and powers (Arts. 2 to 7, 9a, 16b, 17a, 20 to 39), Arts. 11 and 12, governance apart from the articles listed, Art. 59, Art. 61, Chapter VI, final provisions, Directive (EU) 2025/1 amendments."),
    "32010R1095": ("partial", "Banking/ESMA", "ESMA Regulation as amended up to 2025/2088, mirroring the EBA module and reusing its procedures: scope (Art. 1(2), (3), (3a)) with the direct supervision powers conferred by the sectoral acts listed as scope only, instruments (Art. 8(2)), product intervention with the six-month review, annual renewal after two renewals and reconsideration by qualified majority (Art. 9(5), C-270/12), RTS and ITS procedure and objection period (Arts. 10, 13 to 15), comply-or-explain (Art. 16), breach of Union law (Art. 17), emergency situations (Art. 18), binding mediation (Art. 19), Board of Supervisors majorities without the SSM double majority and the written procedure for Arts. 17, 19 and 30 (Art. 44(1), (4)), Chairperson's term and evaluation window (Art. 48(3), (4)), Board of Appeal (Arts. 58(6), 60), reasoned advice and court review (Arts. 60a, 61); not modelled: governance and Management Board, peer reviews, information collection, colleges, systemic risk, budget, Art. 29a priorities, Art. 9a no-action letters, delegation and revocation (Arts. 11, 12)"),
    "32015R0081": ("formalised", "Finance/Markets", "Single Resolution Fund ex ante contributions: initial-period blend of methods (spent after 2023), deduction, irrevocable payment commitments, call and cancellation, small-institution lump sums, normal method"),
    "32013R0549": ("formalised", "Statistics/NationalAccounts", "ESA 2010 as amended by 2023/734: articles (versions, own-resources rule, derogations, delegation and review) and the Annex B transmission programme (all tables, periodicity, deadlines, first periods, metadata, regional exemptions, consistency); Annex A methodology only for FISIM and uncollectable taxes"),
    "32009R0479": ("formalised", "Statistics/NationalAccounts", "excessive deficit procedure reporting: debt definition, consolidation, nominal value, currency conversion, April and October notifications, budget years, revisions crossing the reference values, methodological visits, publication and reservations"),
    "32016R0792": ("formalised", "Statistics/NationalAccounts", "HICP and related indices: deadlines including the flash estimate and weights, significance and comparability thresholds, exempt sub-indices, 2015 and 2025 reference periods, Laspeyres bounds, ECOICOP 2 divisions"),
    "32007R1445": ("formalised", "Statistics/NationalAccounts", "purchasing power parities: frequencies, publication and cut-off, corrections and revisions, financing cap, assessments, basic headings, EKS transitivity"),
    "32021R0523": ("formalised", "Programmes/Investment", "InvestEU as amended by 2024/795 and 2025/2005: EU guarantee and its parts, Annex I with the 15 % departure, EIB portion and contribution, provisioning and review, Member State compartment, contract deadlines, SME and small mid-cap, eligibility, EIF capital, evaluations"),
    "32015R1017": ("formalised", "Programmes/Investment", "EFSI: guarantee and payment caps, EIF limits, guarantee fund target and report, replenishment, investment period and contract deadline, climate target, combination with InvestEU"),
    "32021R0240": ("formalised", "Programmes/Investment", "Technical Support Instrument: envelope, request deadline and circumstances, grant eligibility and rate, special measures, evaluations, transition from the SRSP"),
    "32021R1229": ("formalised", "Programmes/Investment", "Just Transition public sector loan facility: budget sources, technical assistance and advisory caps, grant-to-loan caps, national shares and competitive calls, eligibility, applicants, reduction rule, reporting dates"),
    "32024R1449": ("formalised", "Programmes/Investment", "Western Balkans Reform and Growth Facility: budget split, provisioning, WBIF floor, climate share, pre-financing, preconditions, release, reduction and decommitment, allocation key, time limits"),
    "32021R1696": ("formalised", "Programmes/Investment", "extension of Pericles IV to non-euro Member States: euro membership by date, retroactive application, eligible authorities"),
    "32023R1114": ("formalised", "Finance/MiCA", "MiCA: token categories, offers and white paper exemptions, asset-referenced token authorisation, own funds, reserve and the means-of-exchange cap, significance of ARTs and EMTs, e-money tokens, crypto-asset service providers (routes, capital, timelines, passport), market abuse, penalties, transitional rules; white paper annexes and RTS by reference"),
    "32023R2859": ("formalised", "Finance/MiCA", "European single access point as amended by 2024/1760 and 2024/3005: dates, phase of each sectoral act, no early submission, voluntary submission, formats and validations, retention, free access and fees, availability, review and postponement"),
    "32013R0472": ("formalised", "Economy/EuroSurveillance", "enhanced surveillance, monitoring periods, macroeconomic adjustment programmes, post-programme surveillance (75 % rule), reverse qualified majority, the 2026 specific assessment and suspension, voting; both versions around 2026/2669; not the economic dialogue"),
    "32013R0473": ("formalised", "Economy/EuroSurveillance", "common budgetary timeline, draft budgetary plans and Commission opinion deadlines, excessive deficit reporting, economic partnership programmes, independent bodies, link with 472/2013, delegation and review; both versions around 2026/2668"),
    "31993R3603": ("formalised", "Economy/EuroSurveillance", "monetary financing prohibition definitions: public sector and public undertakings, overdrafts and credit facilities, intraday credit, cheque float, coins, IMF obligations, the Art. 123(2) TFEU exception, secondary-market safeguards; spent transitional parts noted"),
    "31993R3604": ("formalised", "Economy/EuroSurveillance", "privileged access prohibition: measures establishing privileged access, exceptions, prudential considerations, public undertakings, financial institutions"),
    "31988L0361": ("formalised", "Economy/Capital", "capital movements Directive (superseded by Art. 63 TFEU, spent in part): Annex I nomenclature and explanatory notes, short-term operations and protective measures, transitional regimes, Arts. 64 to 66 TFEU"),
    "31996R2271": ("formalised", "Economy/Capital", "blocking statute as amended by 2018/1100: annexed acts, persons covered, 30-day information duty, non-recognition, prohibition and authorisation, Bank Melli, damages, delegation calendar"),
    "31997L0067": ("partial", "Postal/PostalServices", "Postal Services Directive as amended by 2008/6: definitions Art. 2, universal service frequency (five working days, one clearance and one delivery, exceptions and NRA delivery derogation) and weight limits (2 kg, 10 kg raised to at most 20 kg, incoming parcels up to 20 kg) Art. 3, designation of providers Art. 4, end of reserved areas Art. 7(1) with the 2010 and 2012 dates of Directive 2008/6 Arts. 2 and 3, net cost and compensation Art. 7(3) to (5) and Annex I, authorisations Art. 9, tariff principles Art. 12 with C-340/13 bpost, quality standards D+3 85 % and D+5 97 % per bilateral flow Arts. 16 to 18 and Annex II, complaints Art. 19, NRA independence Art. 22; not modelled: universal service requirements and information Arts. 5 and 6, network access Arts. 11 and 11a, terminal dues Art. 13, accounting Arts. 14 and 15, technical standards Art. 20, information duties Art. 22a, committee and reports Arts. 21, 23 and 23a"),
    "32002L0047": ("formalised", "Economy/Capital", "Financial Collateral Directive as amended, with 2025/1 from 30 January 2027: scope and options, provision, realisation and appropriation, right of use, title transfer, close-out netting, resolution carve-out, insolvency rules, governing law"),
    "32018R1672": ("formalised", "Economy/Capital", "cash controls: definition of cash, EUR 10 000 declaration, unaccompanied cash disclosure, ex officio declaration, temporary detention, transmission, retention, evaluation, application dates"),
    "32003R1210": ("formalised", "Economy/Capital", "Iraq restrictive measures: asset freeze and humanitarian exemption, derogations, release and transfer to the successor arrangements to the Development Fund for Iraq, cultural property, spent articles, circumvention, liability, scope"),
    "32003R1829": ("partial", "Food/GMFoodFeed", "Regulation (EC) No 1829/2003 on genetically modified food and feed (consolidated 02003R1829-20210327, incl. 298/2008 and 2019/1381): GMO definition reusing Directive 2001/18 and C-442/09 Bablok (Art. 2(5), (10)), scope of the food and feed authorisation Sections (Arts. 3, 15), substantive conditions and authorisation requirement (Arts. 4, 16), acknowledgement within 14 days, EFSA opinion within six months extended for supplementary information, national opinions within three months, 30-day public comments, Commission draft within three months (Arts. 5 to 7, 17 to 19), 10-year validity, renewal applied for one year before expiry and automatic extension (Arts. 7(5), 11, 19(5), 23), labelling with the 0.9 % per-ingredient threshold for adventitious or technically unavoidable presence and the wording (Arts. 12, 13, 24, 25), the Register (Art. 28), the expired 0.5 % transitional tolerance (Art. 47) and the dates of Art. 49; not modelled: existing products (Arts. 8, 20), supervision, modification and revocation (Arts. 9, 10, 21, 22), implementing measures, confidentiality, reference laboratory, committee, emergency measures and penalties (Arts. 14, 26, 29 to 46). NGT Regulation 2026/1388 (from 17 July 2028) only mentioned."),
    "32004L0025": ("partial", "Company/TakeoverBids", "Takeover Bids Directive 2004/25/EC (consolidated 2024-01-09, with Art. 88 of Directive 2025/1 from 30 January 2027): scope (Art. 1), multiple-vote securities (Art. 2), general principles as inputs (Art. 3), competent authority and applicable law (Art. 4(2), resolution exemption of Art. 4(5)), mandatory bid at the national control threshold, equitable price over a 6 to 12 month reference period with the offer-period increase and adjustment (C-206/16), cash alternative (Art. 5), offer document items (Art. 6(3)), acceptance period of 2 to 10 weeks (Art. 7), board neutrality (Art. 9(2) to (4)), control-structure information items (Art. 10(1)), breakthrough (Art. 11), optional arrangements and reciprocity (Art. 12), conduct rules (Art. 13), squeeze-out at 90 to 95 % within three months and fair price presumptions (Art. 15), sell-out (Art. 16), ESAP dates (Art. 16a), review, transposition and entry into force (Arts. 20 to 22); not modelled: authority organisation and cooperation (Art. 4(1), (3), (4), (6)), disclosure (Art. 8), board opinion (Art. 9(5)), employees (Art. 14), sanctions (Art. 17), committees (Arts. 18, 19)."),
    "32004L0035": ("formalised", "Environment/EnvironmentalLiability", "Environmental Liability Directive 2004/35/CE as amended by 2006/21, 2009/31, 2013/30 and Reg 2019/1010: environmental damage to protected species and habitats, water (including marine waters) and land with the Annex I significance rules (Art. 2), scope with strict liability for the 14 Annex III activities and fault-based liability for species and habitats damage otherwise (Art. 3), exceptions and Annexes IV and V (Art. 4), operator duties and authority action for prevention and remediation (Arts. 5, 6, 7(1)-(2)), primary, complementary and compensatory remediation and land remediation (Annex II), costs with the third-party, public-order, permit and state-of-the-art defences (Art. 8), national cost allocation (Art. 9), the 5-year limitation for cost recovery with Reg 1182/71 (Art. 10), decisions (Art. 11(4)), requests for action and review (Arts. 12, 13), temporal application with the 30 April 2007 and 30-year cut-offs (Art. 17), reporting and dates (Arts. 18 to 20); not modelled: Art. 4(3) LLMC/CLNI limitation, Art. 7(3)-(4), Annex II valuation methods, Arts. 14 to 16."),
    "32019R2088": ("formalised", "Finance/SustainableFinance", "SFDR: adviser exemption, sustainable investment definition, entity-level principal adverse impacts (500 employees), Art. 6, 8 and 9 product classification and disclosures, dates, ESG rating and ESAP provisions"),
    "32020R0852": ("formalised", "Finance/SustainableFinance", "Taxonomy Regulation: six objectives and dates, alignment (substantial contribution, DNSH, minimum safeguards, screening criteria), transitional and enabling activities, Art. 8 KPIs and scope after Omnibus I, product proportions and statements"),
    "32024R3005": ("formalised", "Finance/SustainableFinance", "ESG rating activities: scope, routes to operate, small provider regime, authorisation timeline and withdrawal, recognition, separation of activities, fines and periodic penalties, ESMA fees, transitional regime"),
    "32002R0332": ("formalised", "Economy/Assistance", "balance-of-payments facility as amended: ceiling history (EUR 12, 25, 50 billion), eligibility of non-euro Member States, initiative, consultation, grant conditions, instalments, refinancing limits, transfer dates, review"),
    "32010R0407": ("formalised", "Economy/Assistance", "EFSM as amended by 2015/1360: own resources margin (no legal EUR 60 billion ceiling), eligibility, loan or credit line, decision contents, compensation of non-euro Member States, reviews, transfer dates"),
    "32021R0241": ("formalised", "Economy/Assistance", "Recovery and Resilience Facility as amended by REPowerEU and STEP: amounts, phases and deadlines, eligibility dates, allocation caps and Annex IV tables, assessment ratings, contribution, climate and digital targets, pre-financing, loans and the 6.8 % GNI cap, suspension, payments; allocation key formulas not modelled"),
    "32025R0535": ("formalised", "Economy/Assistance", "Moldova Reform and Growth Facility: amounts and provisioning, earmarks, pre-financing, eligibility, release, withholding and reduction, deadlines, publication threshold, loan maturity"),
    "32024R1263": ("formalised", "Economy/FiscalRules", "preventive arm: reference trajectory and technical information, plan and adjustment periods (4 to 7 years), debt sustainability and deficit resilience safeguards, plan cycle and time limits, non-compliance, control account, general and national escape clauses including the 2025 defence activation, fiscal institution opinions, reviews; debt sustainability methodology not modelled"),
    "31997R1467": ("formalised", "Economy/FiscalRules", "excessive deficit procedure as amended by 2024/1264: exceptional and temporary excess, debt criterion, relevant factors, time limits, effective action, 0.5 % structural benchmark, corrective path, notice, sanctions, abeyance, abrogation, fines"),
    "31998L0005": ("formalised", "InternalMarket/LawyersEstablishment", "Establishment of lawyers: definitions and the list of 42 home-country titles with accession dates (Art. 1), right to practise under the home title (Art. 2), registration on a certificate of home registration not more than three months old, counted with Reg. 1182/71, and the full harmonisation of its conditions after Wilson C-506/04 and Monachos Eirinaios C-431/17 (Art. 3), use of the title (Art. 4), activities with the deeds and representation reservations (Art. 5), conduct rules and insurance (Art. 6), disciplinary prohibition following home withdrawal (Art. 7), salaried practice (Art. 8), reasons and remedies after Wilson (Art. 9), integration after three years in host law or by interview, with the compensation measures of Directive 2005/36 otherwise (Art. 10), joint practice and groupings (Arts. 11 and 12), dates (Arts. 14 to 17); not modelled: cooperation in disciplinary proceedings (Art. 7(3), (4)), confidentiality (Art. 10(5)), cooperation between authorities (Art. 13), addressees (Art. 18)."),
    "31998L0059": ("partial", "Social/CollectiveRedundancies", "Collective redundancies: the definition with options (i) and (ii) and the five-redundancy proviso (Art. 1(1)), the establishment as reference unit and the counting rules of C-449/93, C-80/14, C-392/13 and C-422/14, exclusions (Art. 1(2)), consultation and written particulars (Art. 2), notification incl. the flag-State rule (Art. 3), the 30-day waiting period with reduction, extension to 60 days or wider, and the judicial-termination option (Art. 4), timing of notice per C-188/03, more favourable provisions (Art. 5), repeal and entry into force (Arts. 8 and 9); not modelled: the qualitative content of consultation beyond Boolean inputs, Art. 4(2), Arts. 6, 7 and 10"),
    "32011R1176": ("formalised", "Economy/FiscalRules", "macroeconomic imbalance procedure: alert mechanism with the Commission's scoreboard thresholds, in-depth review as input, excessive imbalance procedure and corrective action plans, time limits, reverse qualified majority, review dates"),
    "32009R0663": ("formalised", "Economy/Misc", "European Energy Programme for Recovery as amended by 1233/2010 and 2018/1999: envelope and split, Annex I project amounts, eligibility, CCS conditions, aid ceilings, deadlines, financing facility caps and access conditions; award criteria not modelled"),
    "32009R0810": ("partial", "Migration/VisaCode", "Visa Code as amended up to Delegated Regulation 2024/1415, with a date switch for the digitalisation Regulation 2023/2667 (EU VAP start date as a parameter): competent Member State (Art. 5), lodging window (Art. 9(1)), visa fee with waivers and readmission levels (Arts. 16, 25a), admissibility (Art. 19), decision periods of 15 and at most 45 days (Art. 23), validity, period of grace and the multiple-entry cascade one, two, five years (Art. 24), refusal grounds reusing the 90/180-day computation of the Schengen Borders Code and appeal (Art. 32, C-84/12 Koushkaki, C-403/16 El Hassani), dates (Art. 58); not modelled: scope and definitions, consular organisation and representation, application form, biometrics, supporting documents and insurance, prior consultation, limited territorial validity and airport transit visas, extension, annulment and revocation, visas at the border, external service providers, local Schengen cooperation"),
    "32013R0055": ("formalised", "Economy/Misc", "extension of the euro-cash transport Regulation 1214/2011 between the euro-adoption decision and the changeover: entry into force, windows for Latvia (never applied), Lithuania, Croatia, Bulgaria"),
    "32009L0119": ("formalised", "Energy/OilAndMethane", "emergency oil stocks as amended by 2018/1581 and 2018/1999: crude oil equivalent methods, 90-day and 61-day obligation, reference year, countable stocks, specific stocks, central stockholding entities and delegation, reporting deadlines; the 2026 repeal proposal is described only"),
    "31994L0063": ("formalised", "Energy/OilAndMethane", "Stage I petrol VOC: phase-in timetable (spent 2004) with derogations, small terminal and station exclusions, target reference values, Annex limits and measurement, loading conditions"),
    "31994R2100": ("partial", "IP/PlantVariety", "Community plant variety rights: protectable varieties and novelty with the one, four and six year grace periods (Arts. 6, 10; Arts. 7 to 9 as findings), entitlement and applicants (Arts. 11, 12), acts requiring authorisation, harvested material and essentially derived varieties (Art. 13), farm saving with the species list and small farmers (Art. 14, C-305/00), limitations and exhaustion (Arts. 15, 16), infringement, provisional protection and prescription (Arts. 94(1)(a), 95, 96, C-176/18), term of 25 or 30 calendar years with the potato, asparagus, flower bulb and woody extensions (Art. 19, Regs 2470/96 and 2021/1873), surrender, nullity and cancellation (Arts. 19(3), 20, 21), priority (Art. 52), denomination impediments (Art. 63), appeals (Arts. 67, 69); not modelled: the Office and its procedure, property aspects, compulsory licences, use of denominations, jurisdiction, transitional Art. 116"),
    "32009L0126": ("formalised", "Energy/OilAndMethane", "Stage II petrol vapour recovery as amended by 2014/99: which stations are covered and when, size thresholds, 85 % capture efficiency, vapour/petrol ratio, tests and automatic monitoring"),
    "32024R1787": ("formalised", "Energy/OilAndMethane", "methane emissions in the energy sector: leak detection and repair, venting and flaring, inactive wells, coal mines, importer requirements with the pending 2026 postponement for comparison, penalties and inspections; transparency database and annex contents not modelled"),
    "32009L0125": ("formalised", "Energy/Products", "Ecodesign Directive as retained by Art. 79 ESPR: transitional regime by product group, purpose and date (legacy groups to 31 December 2026, technical amendments to 2030, market surveillance until measures are repealed), Art. 15(2) criteria, documentation"),
    "32017R1369": ("formalised", "Energy/Products", "energy labelling: A-G scale, rescaling triggers, empty top classes, review deadlines, statutory rescaling dates, label changeover, EPREL duties and retention"),
    "32024R1781": ("formalised", "Energy/Products", "ESPR: scope, SME sizes, destruction ban for unsold apparel and footwear with the 2026/296 derogations, disclosure, digital product passport essentials, application dates, working plan, self-regulation, green public procurement, transition; product-specific requirements are delegated acts"),
    "32020R0740": ("formalised", "Energy/Products", "tyre labelling: scope, fuel efficiency and wet grip classes for C1, C2 and C3, noise classes, snow and ice pictograms, EPREL registration and retention, label size"),
    "32017R1938": ("formalised", "Energy/Gas", "security of gas supply as amended up to 2025/1733, 2026/261 and 2026/146: protected customers, N-1 formula and exceptions, supply standard, storage targets with the 1 October to 1 December window, deviations, caps and the 2027 sunset, crisis levels and Union emergency, solidarity timetable and compensation, contract notification; not plan contents"),
    "32017R1939": ("partial", "Budget/EPPO", "European Public Prosecutor's Office (consolidated 2021-01-10, only amended by Delegated Reg 2020/2153): participating Member States under Art. 2(1) and Art. 120(2) with the Commission decisions for the Netherlands, Malta, Poland, Sweden and Hungary (25 on 11.12.2026, offences covered after the relevant date, Arts. 24 to 27 and 31 from the twentieth day after the appointment of the joining state's European Prosecutor), entry into force 20.11.2017 and start of operations 1.6.2021 (Art. 120, Implementing Decision 2021/856); College, Permanent Chambers, delegation below EUR 100 000 and never for lack of evidence, at least two European Delegated Prosecutors, terms of office (Arts. 9, 10, 13, 14, 16, 17, 21); material competence for PIF offences with VAT fraud only if cross-border and at least EUR 10 million, criminal organisations, linked offences, no direct taxes (Art. 22), territorial and personal competence (Art. 23), duty to report and report content (Art. 24), exercise of competence: below EUR 10 000 only in the listed cases, refraining for the sanction comparison and the other-victim rule, consent override (Art. 25), evocation within five days plus at most five, standstill, late evocation, guidelines below EUR 100 000 (Art. 27), four-year threshold for investigation measures (Art. 30), judicial authorisation and seven working days in cross-border investigations with C-281/22 (Arts. 31, 32), referral, three-day review, 30-day acceptance limit (Art. 34), 21-day decision on indictment with deemed acceptance (Art. 36), dismissal grounds incl. expiry of the national limitation period and reopening (Art. 39(1), (2)), simplified prosecution as Boolean conditions (Art. 40); not modelled: Arts. 1, 3 to 8, 11, 12, 15, 18 to 20 (tasks, principles, office holders, staff), Art. 25(1), (5), (6), Art. 27(3) to (6), (9), Art. 34(6) to (8), Arts. 26, 28, 29, 33, 35, 37, 38 (conduct of investigations), Arts. 41 to 48 (procedural safeguards, judicial review), Arts. 49 to 89 (data protection), Arts. 90 to 119 (finance, staff, relations with partners, general provisions)"),
    "32024R1789": ("formalised", "Energy/Gas", "gas and hydrogen networks: tariff discounts and compensation, storage and LNG discount, hydrogen contracts and tariffs, financial transfers, Russia and Belarus capacity limits, demand aggregation and Russian exclusion, ENNOH membership, exemptions, dates; not network codes"),
    "32024R2509": ("partial", "Budget/FinancialRegulation", "Financial Regulation (recast): deadlines under Reg 1182/71 (Art. 4), budgetary principles and financial year (Arts. 6, 9, 17), advance commitments (Art. 11(2)), carry-overs with their deadlines and the 2 % agricultural cap (Art. 12), provisional twelfths (Art. 16), debit note deadline, default interest at the ECB rate plus 8 or 3.5 points with zero floor, additional time (Arts. 98(2), 99, 104), five-year limitation with interruptions, legal actions and additional time (Art. 105), payment time limits of 90, 60 and 30 days, suspension, rejection, late-payment interest and the EUR 200 request rule (Art. 116), EDES exclusion situations, provisional exclusion deadline, reuse of declarations, financial penalties capped at 10 %, maximum durations of 5 and 3 years and limitation (Arts. 138 to 141), own-account procurement thresholds and standstill (Art. 178) with the value classes and time limits of Annex I, points 14 and 24, entry into force and application (Art. 280); not modelled: budget establishment and structure, transfers, implementation modes, financial actors, accounting, procurement procedures beyond those figures, grants, prizes, financial instruments, guarantees, trust funds, external action and buildings."),
    "32024L1788": ("formalised", "Energy/Gas", "gas and hydrogen market Directive: dates, 2049 limit on unabated fossil gas contracts, switching and fees, comparison tools, regulated prices and price crisis, unbundling models, hydrogen unbundling and negotiated access, derogations, 70 % low-carbon threshold; not certification, regulators or billing"),
    "32000L0084": ("formalised", "Energy/OldRegs", "summer time: last Sunday of March and October at 01:00 UTC for any year, proved Sundays, clock changes, simultaneity across Member States, overseas exclusion, five-year timetables; pending abolition proposal described only"),
    "31995R2964": ("formalised", "Energy/OldRegs", "crude oil registration: reportable imports and deliveries, characteristics, monthly reporting and forwarding deadline, weighted aggregation, three-undertaking confidentiality rule"),
    "31999R2587": ("formalised", "Energy/OldRegs", "Euratom Art. 41 investment notification: Annex thresholds, communication, declaration and voluntary cases, cost, time limit, application date"),
    "32000L0060": ("partial", "Environment/WaterFramework", "Water Framework Directive as amended by Directive 2026/805: surface water and groundwater status (Art. 2(17) to (20) and (23), Annex V 1.4.2 and 1.4.3, one-out-all-out over biological and physico-chemical elements), deterioration (Art. 2(42), C-461/13), environmental objectives and Mayotte time limits (Art. 4(1) and (2)), exemptions (Art. 4(3) to (8), including the two-update limit on extensions), river basin districts and plans (Arts. 3 and 13), drinking water thresholds (Art. 7(1)), cost recovery (Art. 9), combined approach (Art. 10), programmes of measures (Art. 11), consultation (Art. 14) and the timetable (Arts. 5, 6, 8(2), 24 and 25); not modelled: monitoring content (Art. 8), cooperation (Art. 12), access to justice (Art. 14a), reporting (Art. 15), pollution strategies (Arts. 16 and 17), Commission reports and powers (Arts. 18 to 21), repeals (Art. 22), penalties (Art. 23) and the technical annexes"),
    "31963R0007": ("formalised", "Energy/OldRegs", "Euratom Arbitration Committee: composition, candidates and ballots, acceptance and deprivation, board formats, time limits for naming and replacing arbitrators, language rule, procedure, appeal"),
    "32019L0944": ("formalised", "Energy/Electricity", "electricity market Directive as amended by 2024/1711: price-change notice, fixed-price and dynamic contracts, switching and fees, energy sharing, supplier of last resort, protection from disconnection, price interventions and the price crisis declaration, unbundling"),
    "32019R0943": ("formalised", "Energy/Electricity", "electricity market Regulation as amended by 2024/1747: balancing capacity, intraday gate closure, imbalance settlement, bidding zones, 70 % cross-zonal capacity and trajectory, two-way CfDs, capacity mechanisms and CO2 limits; not network codes, RCCs, ENTSO-E or tariffs"),
    "32019R0941": ("formalised", "Energy/Electricity", "risk-preparedness: crisis scenarios, seasonal adequacy, risk-preparedness plans and their cycle, early warning and crisis declaration, assistance and fair compensation, last-resort measures, ex post report, Cyprus"),
    "32023L1791": ("formalised", "Energy/Efficiency", "Energy Efficiency Directive recast as amended by 2024/1788: Union 2030 targets, national contribution formula and correction, public sector 1.9 %, 3 % public building renovation, energy savings obligation rates and cumulative savings, carry-over, energy poverty share, energy audits and management systems, data centres, dates; not heating and cooling or metering and billing"),
    "32024L1275": ("formalised", "Energy/Efficiency", "Energy Performance of Buildings Directive recast: zero-emission building and life-cycle GWP dates, minimum energy performance standards and the residential trajectory, exemptions, solar obligations, recharging points and bicycle spaces, fossil boiler incentives, EPC classes and validity, inspections, dates; methodology annexes and renovation plans described only"),
    "32008R1099": ("formalised", "Energy/Statistics", "energy statistics as amended up to 2024/264: data sources, frequencies, every annual, monthly and short-term deadline by version of the Annexes, 2024 items and thresholds, dissemination, quality reports, Cyprus exemptions, derogation decisions"),
    "32016R1952": ("formalised", "Energy/Statistics", "gas and electricity price statistics: household gas exemption, reference periods, three-month transmission, quality reports, dissemination, derogations, consumption bands, price components and taxation levels"),
    "32011R1227": ("formalised", "Energy/REMIT", "REMIT as amended by 2024/1106 and 2024/1789: wholesale energy products, inside information, insider trading and exemptions, disclosure and delay, market manipulation, reporting, registration and third-country representatives, IIP and RRM authorisation, suspicious transaction reports, ACER investigations and periodic penalties, fines; not monitoring or information sharing"),
    "32018R1999": ("formalised", "Energy/Governance", "Governance Regulation as amended up to RED III: national energy and climate plan cycle, recommendation deadlines, update ratchet, long-term strategies, progress reports and assessments, renewable reference points, Annex II formula, gap-filling, Commission recommendations"),
    "32022R0869": ("formalised", "Energy/Governance", "TEN-E: corridors and areas, infrastructure categories, PCI and PMI criteria and thresholds, Union list cycle, delays, permit granting (42 months and extensions), cross-border cost allocation, CEF eligibility, transitions"),
    "31993R1493": ("formalised", "Energy/Nuclear", "shipments of radioactive substances: scope with the 1994 waste cut-off, prior declaration for sealed sources, multi-shipment declarations and three-year validity, quarterly returns and their contents, dates"),
    "32021R0100": ("formalised", "Energy/Nuclear", "Kozloduy, Bohunice and JRC decommissioning 2021-2027: envelope and split, redistribution, co-financing caps, eligibility, JRC liability transfer, evaluations, transition"),
    "32021R0101": ("formalised", "Energy/Nuclear", "Ignalina decommissioning 2021-2027: envelope EUR 552 m, 86 % Union cap, priorities, exclusions, evaluations, transition"),
    "32025R1304": ("formalised", "Energy/Nuclear", "Euratom Research and Training Programme 2026-2027: envelope and split, administrative cap, association, IPR derogations, cumulative funding, evaluation, audits, repeal of 2021/765 and transition"),
    "31992L0083": ("formalised", "Tax/Excise", "alcohol excise structures as amended by 2020/1151: classification of every category, degree Plato rules and categories, all reduced rates for small and cooperating producers, low strength and regional cases, exemptions with foodstuff limits, denaturing procedure"),
    "31992L0084": ("formalised", "Tax/Excise", "alcohol minimum rates: EUR 550 per hl of pure alcohol with the EUR 1 000 standstill, beer, wine, intermediate products, duty computation, regional derogations, currency rule"),
    "31992R3577": ("formalised", "Transport/MaritimeCabotage", "Maritime cabotage Regulation (EEC) No 3577/92 (consolidated version 01992R3577-20130701, with the Croatian accession amendments): beneficiaries, Euros register and the 1996 suspension (Art. 1), types of cabotage with C-251/04 on towage, Community shipowners, public service contracts and obligations, serious disturbance (Art. 2), manning by cabotage type, tonnage (650 gt) and date (Art. 3), public service measures limited to regular island services, non-discrimination, the closed list of obligations, compensation, existing contracts, with C-205/99 Analir (Art. 4), safeguard measures: 30 working days, 12-month exclusion, 3-month emergency measures (Art. 5), all expired derogations including Croatia (Art. 6), reports and entry into force (Arts. 10, 11); partly: Treaty standstill, temporary pursuit under national conditions, consultation on implementing measures (Arts. 7 to 9); not modelled: the content of the Commission reports (Arts. 3(4), 10)."),
    "32003L0096": ("formalised", "Tax/Excise", "Energy Taxation Directive: Annex I minimum levels by date, level of taxation, commercial gas oil, exemptions and reductions, energy-intensive businesses, exclusions, mixed use, biofuel relief, Art. 19 authorisations; the recast proposal is described only"),
    "31995L0060": ("formalised", "Tax/Excise", "fiscal marking of gas oil and kerosene: marking obligation and exceptions, Euromarker levels under 2022/197, road-use offence, review date"),
    "32020L0262": ("formalised", "Tax/Excise", "general arrangements for excise: dates and transition, release for consumption, losses and destruction, irregularities, movements under suspension and the report of receipt, guarantees, duty-paid movements and distance selling, guide levels, exemptions, tax-free shops"),
    "32008L0009": ("formalised", "Tax/VATAdmin", "VAT refund Directive as amended by 2010/66: scope and forwarding filter, pro rata, expense codes and copy thresholds, periods and EUR 400/50 minimums, 30 September deadline (Elsacom), decision in 4, 6 or 8 months, payment in 10 working days, interest, adjustments"),
    "32010R0904": ("formalised", "Tax/VATAdmin", "VAT cooperation as amended up to 2025/517 and 2026/1743: reply time limits, refusal grounds, other time limits, CESOP collection, transmission and retention, Eurofisc, EPPO and OLAF access dates"),
    "32011R0282": ("partial", "Tax/VATAdmin", "VAT Implementing Regulation as amended up to 2025/518: place of establishment and fixed establishment, customer status and location, electronic-services presumptions, electronically supplied services, platforms, transport proof, OSS and IOSS procedure; not the particular service rules, exemptions or investment gold"),
    "31986L0560": ("formalised", "Tax/OldIndirect", "Thirteenth VAT Directive read with 2006/112 Arts. 170, 171, 171a, 368, 369x: non-establishment and permitted local supplies, qualifying uses, reciprocity and tax representative options, national time limit and minimum, exclusions, no conditions more favourable than 2008/9, special-scheme disapplication"),
    "31986L0653": ("partial", "Company/CommercialAgents", "Commercial Agents Directive 86/653/EEC: scope and exclusions (Arts. 1, 2), non-derogable duties (Arts. 3 to 5), remuneration and commission during and after the contract, due date, quarterly payment and statement deadlines, extinction and refund (Arts. 6 to 12), written terms and conversion of fixed terms (Arts. 13, 14), notice periods by year with the national options, principal-agent parity and end-of-month rule (Art. 15), immediate termination (Art. 16), indemnity cap, compensation, one-year claim period and Art. 18 exclusions (Arts. 17 to 19, with C-381/98 Ingmar), restraint of trade up to two years (Art. 20), transposition dates (Art. 22); not modelled: the content of the duties of good faith (Boolean inputs), Art. 17(6) report, Art. 23"),
    "32008L0007": ("formalised", "Tax/OldIndirect", "indirect taxes on the raising of capital: capital companies, contributions of capital, restructuring, prohibitions, permitted duties and non-discrimination, capital duty standstill and ratchet (1 % cap), taxing rights, basis of assessment, exclusions and exemptions, fees after Fantask, clearance services"),
    "32015L0849": ("formalised", "Finance/AMLD", "AMLD4 as amended by 2018/843, 2019/2177, 2023/1113 and 2024/1640 Art. 74 (repealed from 10 July 2027): obliged entities and thresholds, CDD triggers with linked operations, e-money derogation, beneficial ownership, PEPs, enhanced due diligence and high-risk third countries, reliance, register access after WM and Sovim, retention periods, sanction floors, AMLR comparison; not FIUs or cooperation"),
    "32015L1535": ("partial", "InternalMarket/TechnicalRegulations", "Single Market Transparency Directive (TRIS, codification of 98/34, never amended): definitions of product, Information Society service with its four conditions, technical specification, other requirement, rule on services with the specifically-aimed test, technical regulation incl. prohibitions and the three de facto kinds with their carve-outs (Art. 1(1)); exclusions Art. 1(2) to (6) with the Art. 5(3) exception for regulated markets; notification of drafts and definitive texts (Art. 5(1), (3)); standstill Art. 6: three months, four or six months on a detailed opinion, 12 months on an announced Union act (not for rules on services) or a pending proposal, 18 months on a Council position, lapse, urgency Art. 6(7), counted with Reg 1182/71; exemptions Art. 7(1) to (4); scope of the reference duty Art. 9 (incl. Art. 7 measures, not regulated markets); entry into force Art. 11; inapplicability of unnotified regulations (C-194/94) and of regulations adopted during the standstill (C-443/98). Proved: the 3, 4, 6, 12 and 18-month ends are strictly ordered, the standstill lasts 3 to 18 months, urgency removes the standstill but not notification, unnotified or early-adopted regulations are inapplicable, Art. 7(1) measures stay applicable, services never get six months, voluntary agreements at most four, with counterexamples and a non-vacuity witness. Not modelled: the Standing Committee (Arts. 2 and 3), standardisation requests (Art. 4), the content of notifications and comments (Art. 5(1) second to sixth subparagraphs, 5(2), 5(4), 5(5)), the reporting duties of Art. 6(2) and 6(7) second subparagraph, Commission reports (Art. 8)"),
    "32015L2302": ("partial", "Consumer/PackageTravel", "Package Travel Directive (EU) 2015/2302 as applicable on 11 December 2026 (Directive 2025/2647 applies from 20 September 2028 and the revision Directive 2026/1024 from 29 March 2029; both recorded, not modelled): scope exclusions (Art. 2(2)), travel services, packages with the click-through 24-hour rule and the 25 % tourist-service rule of recital 18, linked travel arrangements (Art. 3), pre-contractual information as inputs (Art. 5), price revision with the 20-day notice and the 8 % threshold (Art. 10), alteration of other terms (Art. 11), termination by the traveller and the organiser with the 20-day, 7-day and 48-hour notice periods and the 14-day refund under Reg. 1182/71 (Art. 12), remedy and accommodation caps (Art. 13), price reduction, compensation, the three-times-price cap and deduction of Reg. 261/2004 compensation (Art. 14), insolvency security (Art. 17), linked travel arrangement protection with the duties as inputs (Art. 19), application dates (Arts. 28 and 29); C-407/21 (refund in money, no crisis suspension) and C-396/21 (price reduction for COVID-19 restrictions). Not modelled: Art. 4 (full harmonisation, cited only through C-407/21), Arts. 6 to 9 (binding information, contract content, burden of proof, transfer), 15 and 16 (contact via the retailer, assistance), 18 (mutual recognition of insolvency protection), 19(4), 20 to 27 (retailer of non-EEA organisers, booking errors, redress, imperative nature, enforcement, penalties, review, amendments), the Annexes."),
    "32015L2366": ("partial", "Finance/PaymentServices", "Payment Services Directive (PSD2) as amended by Directive 2022/2556 and Regulation 2024/886: scope by currency and location of the providers (Art. 2), exclusions with the EUR 50 / EUR 300 electronic communications limits (Art. 3), initial capital EUR 20 000 / 50 000 / 125 000 and the account information exemption (Arts. 7, 33), authorisation decision within 3 months (Art. 12), non-consumer and low-value derogations (Arts. 61, 63, DenizBank C-287/19), 13-month notification (Art. 71), refund of unauthorised transactions by the next business day (Art. 73), payer's liability capped at EUR 50 and nil without required strong customer authentication or after notification (Art. 74), refunds of payee-initiated transactions and direct debits, 8 weeks and 10 business days (Arts. 76, 77), time of receipt, execution time and value date (Arts. 78, 82, 83, 87), strong customer authentication triggers (Art. 97), complaints within 15 or 35 business days (Art. 101), dates (Arts. 115, 116); not modelled: authorisation conditions, own funds and safeguarding (Arts. 5, 6, 8 to 11, 13 to 32, 34 to 37), Art. 35a, transparency (Title III), the other Title IV rules, the RTS exemptions from strong customer authentication; PSD3 and the PSR are mentioned only."),
    "32015R0751": ("formalised", "Finance/InterchangeFees", "Interchange Fee Regulation: scope and limited-use exclusions, Chapter II exclusions (commercial cards, cash withdrawals, three party schemes), three party schemes treated as four party (C-304/16) and the spent 3 % exemption, cross-border and domestic transactions and point of sale, 0.2 % debit and 0.3 % credit caps, domestic options (lower percentage with fixed maximum, EUR 0.05 flat fee with the scheme-wide proviso, spent weighted average), reference periods, anti-circumvention via net compensation, licensing, separation of scheme and processing, co-badging and brand choice, unblending, honour all cards, steering, information to payees, authorities, penalties and redress, universal cards, review and application dates"),
    "32015R0848": ("partial", "CivilJustice/Insolvency", "Insolvency Regulation (recast) 2015/848 as amended up to Reg 2025/2073 (Denmark not bound): scope and Annex A listing per Member State (Arts. 1, 2), COMI and its rebuttable presumptions with 3- and 6-month look-backs (Art. 3(1), C-341/04 Eurofood, C-253/19 MH and NI), territorial, secondary and independent territorial jurisdiction (Art. 3(2) to (4)), examination and review of jurisdiction (Arts. 4, 5), applicable law and its exceptions (Arts. 7 to 18), recognition (Arts. 19, 20), undertaking and the 30-day request for secondary proceedings (Arts. 36 to 38), minimum claims period (Art. 55(6)), group coordination objections, choice of court, opening and costs (Arts. 64 to 68, 72, 77), application in time (Arts. 84, 92). Not modelled: insolvency registers (Arts. 24 to 27), cooperation and communication (Arts. 41 to 44, 56 to 60), conduct of secondary proceedings (Arts. 39 to 52), information for creditors (Arts. 53, 54), Annex B, data protection and final provisions."),
    "32021R1230": ("formalised", "Finance/CrossBorderPayments", "Cross-border payments Regulation (codification of 924/2009) as amended by 2024/886: scope in euro and opted-in currencies with the 14-day extension, equal charges for cross-border and national payments, the instant credit transfer exception of Art. 3(5) from 9 January 2027, currency conversion mark-up over ECB reference rates in basis points, ATM and point-of-sale disclosures, monthly electronic messages with opt-out, online credit transfer estimates, IBAN and BIC and the charges for payments without IBAN, balance of payments reporting, redress and penalties, correlation table, dates"),
    "32016L1164": ("formalised", "Tax/ATAD", "ATAD as amended by 2017/952: interest limitation with all options and carry-forward regimes, exit taxation, GAAR, CFC rules (control, low tax, models A and B, exclusions, inclusion), hybrid and reverse hybrid mismatches, application dates"),
    "32017L1852": ("formalised", "Tax/ATAD", "tax dispute resolution: complaint and acceptance, mutual agreement procedure (2 + 1 years), Advisory Commission (routing, 50/120 days, court referral, composition), opinion and final decision, costs, scope"),
    "32011L0096": ("formalised", "Tax/DirectTax", "Parent-Subsidiary Directive: parent status, holding period (Denkavit), anti-abuse rule, no withholding, exemption or credit, hybrid loans, 5 % costs, liquidation"),
    "32003L0049": ("formalised", "Tax/DirectTax", "Interest and Royalties Directive: association, beneficial ownership (Danish cases), exclusions, arm's length, procedure deadlines, spent Art. 6 transition"),
    "32009L0133": ("formalised", "Tax/DirectTax", "Merger Directive: operations and 10 % cash limit, deferral and carry-over, losses, shareholders, permanent establishments, anti-abuse, SE seat transfer"),
    "32009L0138": ("partial", "Finance/SolvencyII", "Solvency II Directive as amended, with Directive 2025/2 switched on from 30 January 2027: exclusion due to size (Art. 4, EUR 5.4 and 26.6 million, then 15 and 50 million; three-year rules), small and non-complex undertakings (Arts. 29a to 29e from 2027), own-fund tiers and eligibility limits with Delegated Regulation 2015/35 Art. 82 (Arts. 93 to 100, 128), SCR at 99.5 % Value-at-Risk (Art. 101), MCR corridor of 25 to 45 % and absolute floors (Art. 129), recovery plan and finance scheme deadlines with Reg 1182/71 (Arts. 138 and 139), withdrawal of authorisation (Art. 144), revision of euro amounts (Art. 300); not modelled: authorisation, governance and ORSA, reporting, valuation and technical provisions, the standard formula and internal models, investments, group supervision, winding-up, third countries, transitional measures"),
    "32007L0074": ("formalised", "Tax/Exemptions", "travellers from third countries: EUR 300/430 thresholds, under-15 option, no splitting of items, tobacco and alcohol limits with aggregation and the air-traveller option, under-17 bar, fuel, de minimis, conversion"),
    "32006L0079": ("formalised", "Tax/Exemptions", "small non-commercial consignments: EUR 45 and qualification conditions, quantitative limits, national reductions, exclusion in entirety, conversion rounding"),
    "32009L0132": ("partial", "Tax/Exemptions", "transfer of residence, marriage, inheritance, transfer of activities, fuel and lubricants, printed matter limits, returning workers; Title IV EUR 10/22 deleted from 1 July 2021; not the charitable, scientific, trade-fair or international-relations titles in detail"),
    "32009L0055": ("formalised", "Tax/Exemptions", "personal property between Member States: scope, prior-use periods, 185-day normal residence, transfer and secondary residence windows, 12-month disposal ban, marriage, inheritance"),
    "32009L0065": ("partial", "Finance/UCITS", "UCITS Directive 2009/65/EC, consolidated 16 April 2026 (with Directives 2024/927 and 2024/2994): authorisation deadlines of UCITS and management companies (Arts. 5(4), 7(3)), management company capital with the EUR 10 million cap, the Reg 2019/2033 floor and the guarantee option, authorisation conditions and withdrawal for non-use (Art. 7), investment limits: eligible and other assets (Art. 50), the 5/10/40 rule, deposits, uncleared derivatives, 20 % combined and 35 % overall per body, public debt 35 %, covered bonds 25 %/80 %, group limit (Art. 52), index tracking (Art. 53), public debt funds (Art. 54), funds of funds (Arts. 50(1)(e), 55, 56(2)), start-up derogation (Art. 57), borrowing (Art. 83), liquidity management tool selection and notifications from 16 April 2026 (Arts. 18a, 84), marketing passport deadlines (Art. 93). Not modelled: depositaries, mergers, master-feeder, disclosure and KID, management company passport, supervision and penalties, Annex IIA tool characteristics."),
    "31983L0182": ("formalised", "Tax/Exemptions", "temporary importation of means of transport: scope, commercial vehicles, private and business use, 6 or 7 months in any 12, commuters and students, normal residence, Danish derogation, security refund"),
    "32025L0050": ("formalised", "Tax/Faster", "FASTER: scope and small-market option, eTRC, national registers of certified financial intermediaries, reporting, relief at source, quick refund and standard refund, exclusions, late interest, dates"),
    "32021R0847": ("formalised", "Tax/Faster", "Fiscalis 2021-2027: envelope, taxes covered, eligible actions and IT cost split, association, grants without call, co-financing up to 100 %, reporting dates, evaluations, delegation, transition"),
    "32012R0389": ("formalised", "Tax/ExciseCooperation", "excise administrative cooperation as amended by 517/2013, 2020/261, 2021/774 and 2023/246: liaison offices, request time limits, presence of officials, simultaneous controls, notification, mandatory and spontaneous exchange, registers and SEED, retention, refusal grounds, use limits, statistics"),
    "32012R0528": ("partial", "Chemicals/Biocides", "Biocidal Products Regulation: product-types and main groups of Annex V, scope (Art. 2), approval of active substances with the exclusion criteria and derogation (Arts. 4, 5, 9), candidates for substitution and approval and renewal period ceilings (Arts. 10, 12), evaluation and renewal time limits (Arts. 7, 8, 13, 14), authorisation periods, general public bar and comparative assessment (Arts. 17, 19(4) and (5), 23), simplified, national, mutual recognition and Union authorisation routes with their time limits and Union eligibility phasing (Arts. 25 to 46), parallel trade (Art. 53), treated articles (Art. 58), data protection, letters of access and data sharing (Arts. 59 to 63) and the review-programme data protection ends of Art. 95(5) as amended by 2026/1165; not modelled: the Art. 19(1) conditions (inputs), summary of product characteristics, cancellation and amendment of authorisations, technical equivalence, derogations, labelling, advertising and information, the Agency, fees, and most transitional measures"),
    "32012R0650": ("partial", "CivilJustice/Succession", "Succession Regulation 650/2012 (not applicable in Denmark and Ireland): scope (Art. 1), jurisdiction of the habitual residence (Art. 4), choice-of-court agreements and chosen-law courts (Arts. 5 to 7), subsidiary jurisdiction and forum necessitatis (Arts. 10 and 11), applicable law with the escape clause and choice of a nationality law (Arts. 20 to 22), law of dispositions and agreements as to succession (Arts. 24 and 25), formal validity (Art. 27), renvoi (Art. 34), public policy (Art. 35), recognition and appeal periods (Arts. 39 to 41, 50(5)), validity and suspension of certified copies of the European Certificate of Succession (Arts. 62, 69, 70, 73), transitional rules and dates (Arts. 83 and 84); cases C-218/16 Kubicka, C-558/16 Mahnkopf, C-80/19 E.E. Not modelled: Arts. 8, 9, 12 to 19, 23, 26, 28 to 33, 36 to 38, the enforcement procedure (Arts. 42 to 49, 51 to 58), authentic instruments and court settlements (Arts. 59 to 61), application, issue, rectification and redress of the Certificate (Arts. 63 to 68, 71, 72), Arts. 74 to 82."),
    "32017R1001": ("formalised", "IP/TradeMark", "EUTM Regulation as amended by 2023/2411: absolute and relative grounds, filing, priority and seniority, opposition, continuation and restitutio, duration and renewal with grace and surcharge, Annex I fees, genuine use and revocation, proof of use, invalidity, acquiescence, infringement and limits, appeals, jurisdiction, conversion; not collective and certification mark specifics or the Madrid procedure"),
    "32015L2436": ("formalised", "IP/TradeMark", "Trade Marks Directive: absolute and relative grounds with Member State options, acquiescence, use and the non-use defence, revocation, opposition and cooling-off, administrative revocation and invalidity procedure, duration and renewal, transposition dates"),
    "32012R0386": ("formalised", "IP/TradeMark", "Observatory Regulation: tasks and activities, exclusion of individual operations, meetings and representation, dates"),
    "32013L0034": ("partial", "Company/Accounting", "Accounting Directive as amended up to Omnibus I 2026/470: size categories with the 2023/2775 thresholds and the two-consecutive-years rule, groups, exemptions, consolidation exemptions, publication deadline, sustainability reporting scope and phase-in (CSRD, stop-the-clock, EUR 450 m and 1 000 employees from 2027), third-country reports, payments to governments, public country-by-country reporting; not the layouts, valuation rules or note contents"),
    "32017L1132": ("formalised", "Company/CompanyLaw", "company law Directive as amended by 2019/1151, 2019/1023, 2019/2121, 2021/23, 2025/1 and 2025/25: versions by date, online formation, branches, registers, capital (EUR 25 000 minimum, contributions in kind, distributions, serious loss, own shares, authorised capital, pre-emption, reductions, majorities), domestic mergers and divisions, cross-border conversions, mergers and divisions (timeline, approval band, exit rights, creditor protection, certificates, employee participation, validity)"),
    "32017L1371": ("partial", "Budget/PIFDirective", "PIF Directive 2017/1371, original text and as amended by Directive 2026/1021 (Arts. 7 and 12 behind a date switch at its transposition deadline of 1 June 2028, with proofs that the amended floors are at least as strict, except the new Art. 12(7) derogation): definitions and the VAT seriousness threshold of EUR 10 million (Art. 2), the four kinds of fraud (Art. 3), money laundering, bribery and misappropriation with public official (Art. 4), incitement, aiding and attempt (Art. 5), liability and penalties of legal persons (Arts. 6, 9), penalty floors with the EUR 100 000 presumption and the EUR 10 000 option (Art. 7), criminal organisation (Art. 8), jurisdiction (Art. 11), prosecution and enforcement limitation floors (Art. 12), dates (Arts. 16 to 19); offences reuse the EPPO type and the EPPO competence is linked to Art. 2(2). Not modelled: Arts. 1, 10, 13, 14, 15, 20, Art. 12(1), additional penalties by reference to Directive 2026/1021."),
    "32009L0102": ("formalised", "Company/CompanyLaw", "single-member private limited companies as amended by 2013/24 and 2025/25: Annex I types for all Member States, definition, disclosure under both regimes, decisions and contracts"),
    "32009L0103": ("partial", "Finance/MotorInsurance", "Motor Insurance Directive, consolidated 02009L0103-20231223 (Directive 2021/2118): vehicle definition with the 25 km/h, 25 kg and 14 km/h thresholds, trailers and wheelchair exclusion, use of a vehicle, territory where normally based (Art. 1), green card scope (Art. 2), compulsory insurance and motorsport exclusion (Art. 3), checks and data retention (Art. 4), derogations (Art. 5), minimum amounts EUR 6 450 000 / 1 300 000 / 1 300 000 and the five-yearly review, first period ending 22 December 2026 (Art. 9), compensation body with the EUR 500 excess (Art. 10), insolvency body and its three- and six-month deadlines (Art. 10a, Art. 30), passengers and exclusion clauses with the EUR 250 excess (Arts. 12, 13), 30-day dispatch window (Art. 15), claims-history statement within 15 days (Art. 16), direct right of action (Art. 18), reasoned offer within three months and interest (Art. 22); deadlines under Reg 1182/71. Not modelled: Arts. 6 to 8, 11, 14, 15a, 16a, 17, 19 to 21, 23 to 27 (visitors' claims, information centres, compensation bodies of Arts. 24 and 25a), 28a to 29, currency conversion."),
    "32006L0116": ("formalised", "Copyright/TermAndRights", "Term Directive as amended by 2011/77: life + 70 with joint, anonymous, collective works, instalments, songs and films, related rights with use-it-or-lose-it, supplementary remuneration and clean slate, calculation from 1 January, application in time incl. the 1962/1963 cut-off"),
    "32006L0115": ("formalised", "Copyright/TermAndRights", "Rental and Lending Directive: rental and lending, rightholders and exclusions, unwaivable equitable remuneration, public lending derogation and e-lending, related rights, single equitable remuneration, limitations, application in time"),
    "32001L0084": ("formalised", "Copyright/TermAndRights", "Resale Right Directive: scope and gallery exemption, original works, threshold, degressive rates, 5 % option and EUR 12 500 cap, beneficiaries and reciprocity, term and heirs derogation, information right"),
    "32009L0024": ("formalised", "Copyright/TermAndRights", "Computer Programs Directive: protected expression, authorship and employee programs, restricted acts and exhaustion, exceptions, decompilation, nullity of contrary contract terms"),
    "31985R2137": ("formalised", "Company/EEIG", "EEIG (never amended): purpose and prohibitions incl. 500 employees, cross-border membership and the 20-member option, contract and name (C-402/96), applicable law and official address, transfer, registration and publication, votes and unanimity, managers, profits and losses, unlimited joint and several liability with subsidiarity, five-year limitation, withdrawal, expulsion, winding up, dates"),
    "32012R1257": ("formalised", "IP/UnitaryPatent", "unitary effect conditions, territorial scope frozen at registration with the 18 UPCA states, effects and exhaustion, property law Art. 7, licences of right, request and its examination, renewal fee table, due dates, grace period with 50 % additional fee, lapse, 50 % split, reports, dates"),
    "32012R1260": ("formalised", "IP/UnitaryPatent", "no further translations, dispute translations and language choice, good faith, compensation scheme (EUR 500, co-owners, transfers, false declaration), transitional translation requirements, evaluations from 2029, lapse of the transitional period on 31 May 2035, dates"),
    "32001L0029": ("formalised", "Copyright/InfoSoc", "InfoSoc Directive as amended by 2017/1564 and 2019/790: rights, communication to the public with the CJEU criteria and hyperlinks, distribution and Union-only exhaustion, the closed list of exceptions with conditions, Infopaq conditions, private copying, quotation, parody and pastiche (Pelham II), three-step test, technological measures, rights management information, injunctions, application in time"),
    "32001L0042": ("partial", "Environment/StrategicAssessment", "Strategic Environmental Assessment Directive 2001/42/EC: definition of plans and programmes (Art. 2(a)); scope with the mandatory route for the listed sectors framing EIA Annex I/II projects (reusing EIA.AnnexRoute) or requiring a Habitats assessment (reusing Natura2000.assessmentRequired), small areas and minor modifications, other framework plans, screening determinations with the Annex II criteria, consultation of authorities and publication with reasons, exclusions of Art. 3(8) and (9) (Art. 3); timing (Art. 4(1)); environmental report content per Annex I and Art. 5(1), (2) and (4); consultations (Art. 6), transboundary consultations (Art. 7), decision-making (Art. 8), information on the decision (Art. 9) and monitoring (Art. 10) as procedural checks with qualitative inputs; relationship with the EIA Directive and joint procedures (Art. 11(1), (2)); Commission report dates (Art. 12(3)); transposition date and the transitional 24-month rule with case-by-case infeasibility decisions (Art. 13(1), (3)); entry into force (Art. 14). Theorems: mandatory plans always assessed, exclusions never assessed, lawful negative determinations are published with reasons and preceded by consultation, no lawful screening-out of plans with likely significant effects, consultation before adoption, transitional rule. Not modelled: hierarchy and tiering (Art. 4(2), (3), Art. 5(3)), detailed national arrangements (Arts. 6(5), 9(2)), co-financed plans (Art. 11(3)), quality and information exchange (Art. 12(1), (2), (4)), Art. 13(2) and (4), Art. 1 and Art. 15."),
    "32001L0055": ("partial", "Migration/TemporaryProtection", "Temporary Protection Directive 2001/55/EC (unamended; not repealed by Crisis Regulation 2024/1359, applicable from 1 July 2026, whose Art. 9(1) offset rule is modelled): duration with the literal three-year cap and the Council's repeated use of Art. 4(2) (Art. 4), Council decision and end (Arts. 5, 6), national extension and its early withdrawal after C-244/24 (Art. 7), residence permits after C-753/23, information, registration, take-back, employment, accommodation, education, unaccompanied minors (Arts. 8 to 14, 16), family reunification (Art. 15), asylum (Arts. 17 to 19, with C-195/25 and C-249/25), return (Arts. 20 to 23), capacity and transfers (Arts. 25, 26), exclusion and remedy (Arts. 28, 29), dates (Arts. 31 to 33); Ukraine timeline as data: Implementing Decision 2022/382 and extensions 2023/2409, 2024/1836, 2025/1460, 2026/1912 (to 4 March 2028, with the military-obligations condition). Not modelled: Arts. 1, 3, 24, 27, 30, 34, Annexes I and II."),
    "31993L0083": ("formalised", "Copyright/InfoSoc", "Satellite and Cable Directive as amended by 2019/789: satellite country of origin with encryption and third-country fallbacks, principal director, extended collective licence, transitional rules, cable retransmission definition, statutory licences, mandatory collective management and deemed mandate, mediation, negotiation bodies"),
    "32019L1023": ("formalised", "Company/Restructuring", "Restructuring and Insolvency Directive (never amended): scope, practitioner, stay of enforcement Arts. 6-7, classes and majorities Art. 9, best-interest test and confirmation Art. 10, cross-class cram-down with relative and absolute priority Art. 11, protected transactions, discharge and disqualification Arts. 20-24, data Art. 29, company-law derogations, transposition and review dates"),
    "32019L1937": ("partial", "Social/Whistleblowers", "Whistleblower Directive 2019/1937: material scope by Annex area, financial interests and internal market (Arts. 2, 3(2)); personal scope and Chapter VI protected persons (Art. 4); conditions for protection (Art. 6) via internal, external or Union-body channels (Arts. 7, 10); obligation to establish internal channels with the 50-worker threshold, the Annex exception, resource sharing, the national option for smaller entities and the municipality exemption (Art. 8); acknowledgment and feedback deadlines under Reg 1182/71 (Arts. 9(1)(b),(f), 11(2)(b),(d)); public disclosure conditions (Art. 15); listed forms of retaliation and reversal of the burden of proof (Arts. 19, 21(5)); transposition dates (Art. 26) and entry into force (Art. 28). Not modelled: the Annex act by act, design of channels and authorities' duties (Arts. 9(1)(a),(c)-(e),(g), 12-14), confidentiality and records (Arts. 16-18), support, other liability shields, persons concerned, penalties, no waiver (Arts. 20, 21(2)-(4),(6)-(8), 22-25), review (Art. 27)."),
    "32026R2537": ("partial", "Company/Restructuring", "Art. 29 data form: first reference year, 5 % sample minimum, 17 July 2022 cut-off; the form itself not modelled"),
    "32004L0048": ("formalised", "IP/Enforcement", "IPRED (never amended): scope, standing, presumption of authorship, evidence and its preservation with the 20 working days/31 calendar days rule, right of information (Constantin Film, Coty), provisional measures (asset freeze, intermediaries), corrective measures, damages (lump sum at least the royalty), costs, publication"),
    "32004L0109": ("partial", "Finance/Transparency", "Transparency Directive 2004/109/EC as amended by 2013/50, 2021/337, CSRD 2022/2464 and 2023/2864: home Member State choice and its three-year validity, default plurality after three months (Art. 2(1)(i)); annual and half-yearly report deadlines, ten-year availability, report content and sustainability assurance, ESEF (Arts. 4, 5); exemptions and Member State options (Art. 8); major holdings thresholds with the one-third and two-thirds options, passive crossings, exemptions for clearing, custodians, market makers, trading book and stabilisation (Art. 9); attribution of voting rights (Art. 10); notification within four trading days and issuer disclosure within three (Art. 12(2), (6)); financial instruments, delta adjustment, no netting (Art. 13) and aggregation (Art. 13a); own shares (Art. 14); monthly total voting rights (Art. 15); breaches and maximum fines, suspension of voting rights (Arts. 28a, 28b); transposition and entry into force (Arts. 31, 34). Not modelled: information to holders, dissemination and storage (Arts. 16 to 21a), third-country equivalence (Art. 23), competent authorities (Arts. 24 to 27b), Arts. 28c, 28d, 29, 30, lower national thresholds (Art. 3(1a))."),
    "32016L0943": ("formalised", "IP/Enforcement", "Trade Secrets Directive (never amended): three criteria, lawful and unlawful acquisition, use and disclosure, exceptions incl. whistleblowing, abuse, 6-year limitation cap, confidentiality in proceedings, provisional measures and revocation, injunctions and royalty cap, damages, publication, sanctions"),
    "32006L0043": ("formalised", "Company/Audit", "Statutory Audit Directive as amended up to 2026/470: PIE definition, audit firm approval and 75 % cap, training and experience, independence time limits, file closure, sustainability assurer prohibited services, reviewer cooling-off, sanctions, shareholder thresholds, audit committee, third-country transition, limited assurance deadline, delegated acts"),
    "32014R0537": ("formalised", "Company/Audit", "PIE Audit Regulation as amended by 2022/2464 and 2023/2869: contingent fees, 70 % non-audit services cap, 15 % fee dependence, prohibited non-audit services, Member State derogation, selection procedure and SME exemption, engagement duration with extensions to 20/24 years and the exceptional two years, cooling-off, key partner rotation, transparency, inspections, transitional rules, dates"),
    "32014R0596": ("partial", "Finance/MarketAbuse", "Market Abuse Regulation 596/2014 as amended by the Listing Act 2024/2809 (dates 4 December 2024 and 5 June 2026): scope (Art. 2), inside information and protracted processes (Art. 7, C-19/11 Geltl, C-628/13 Lafonta), insider dealing, legitimate behaviour, unlawful disclosure and prohibitions (Arts. 8 to 10, 14, 15), market soundings (Art. 11), manipulation elements (Art. 12), buy-back and stabilisation safe harbour with the 25 % volume limit of Delegated Regulation 2016/1052 (Art. 5), disclosure and delay (Art. 17), insider list retention (Art. 18), managers' transactions: EUR 5 000 then 20 000 threshold, national options, three business days, closed period of 30 days (Art. 19), administrative fine maxima (Art. 30), dates (Art. 39); not modelled: Arts. 3, 4, 6, 13, 16, 20 to 29, 31 to 38"),
    "32011L0007": ("formalised", "Company/LatePayment", "Late Payment Directive (never amended): scope, ECB reference rate per half-year, statutory interest (reference + 8 points) computed day by day, default triggers, B2B and public payment and acceptance periods with the 60-day cap, instalments, EUR 40 compensation and excess costs, grossly unfair terms, recovery period, transition; CJEU case law"),
    "32017L1564": ("formalised", "Copyright/Marrakesh", "Marrakesh Directive: works, beneficiary persons and authorised entities, permitted uses, integrity, three-step test, TPMs, no contractual override, compensation schemes, internal market circulation, obligations of authorised entities, the InfoSoc Art. 5(3)(b) option, dates"),
    "32017R1563": ("formalised", "Copyright/Marrakesh", "Marrakesh Regulation: export to and import from Treaty parties, circulation of imported copies, obligations of authorised entities, review and application dates"),
    "32022R2560": ("formalised", "Competition/ForeignSubsidies", "foreign subsidy Arts. 3 and 16(3), Art. 4(2), (3) presumptions over rolling three-year periods (EUR 4 m; EUR 200 000 per third country), Art. 5 categories, decisions, fines and periodic penalties, notifiable concentrations, call-in, standstill and time limits, procurement thresholds, notifications and declarations, time limits and award, limitation Art. 38, delegated-act ranges, review and transitional dates"),
    "31965R0019": ("formalised", "Competition/BlockExemptions", "empowerment for vertical agreements and licences (parties, levels), content, period, parallel networks, draft and consultation; BERs in force: Vertical 2022/720 (30 % with two years' grace, hardcore and excluded restrictions, non-compete 5 years), Motor vehicles 461/2010 to 2028, Technology transfer 2026/877 replacing 316/2014 (20/30 %, three years' grace, transition)"),
    "31968R0259": ("partial", "Institutions/StaffRegulations", "Staff Regulations of Officials (consolidated as 01962R0031, version 1 January 2026, salary table of the 2025 annual update with effect from 1 July 2025): function groups AD 5-16, AST 1-11 and AST/SC 1-6 and minimum qualifications (Art. 5), basic salary table (Art. 66) and minimum subsistence figure, nine-month probation with extensions, 15-month ceiling, report deadlines and dismissal compensation (Art. 34), step advancement after two years and at the latest four (Art. 44), promotion after two years in grade with a career lower bound (Art. 45, merits not modelled), retirement at 66 (65 for officials in service before 2014, Annex XIII), on request from 58 or pensionable age, extension to 67 or 70 (Art. 52), annual leave 24 to 30 days with Annex V part-year leave, carry-over, special leave and home leave (Art. 57), maternity leave 20 or 24 weeks (Art. 58), retirement pension with 1.80 % accrual (1.90 % and 2 % under Annex XIII), 70 % ceiling, 4 % floor, increase after pensionable age by cohort and early reduction (Art. 77), requests, complaints, implied rejection after four months and appeals within three months (Arts. 90 and 91, with Reg 1182/71); not modelled: rights and obligations, recruitment, administrative statuses, allowances and correction coefficients, social security other than the retirement pension, discipline, Art. 45a certification, the Annex XIII pensionable-age table and halved early reduction, working time (Art. 55), the annual update method of Annex XI and the Conditions of Employment of Other Servants"),
    "31968R0260": ("partial", "Institutions/StaffTax", "Tax for the benefit of the Communities on staff pay: persons liable and extensions to Members, EIB, EMI, EIF and ECB (Arts. 2, 11, 12 to 12c), taxable amount with the 10 % and dependent child abatements (Art. 3), the progressive scale from 8 % to 45 % with the coefficient of Reg 1239/2010 (Art. 4), corrective factor (Art. 5), special rates, termination payments and subsistence floor (Art. 6), partial, spread and corrective payments (Art. 7), deduction at source rounded down (Art. 8), exemption (Art. 13), entry into force (Art. 15); proofs of monotonicity, 45 % marginal and average bounds, net pay monotonicity and abatement effects. Not modelled: budget revenue and implementation (Arts. 9, 10), the repeal of Regulation No 32 (Art. 14), the national tax exemption of the Protocol (cross-reference only), coefficients fixed after 2010."),
    "31971R2821": ("formalised", "Competition/BlockExemptions", "empowerment for standardisation, R&D and specialisation, content, period, draft and consultation; R&D BER 2023/1066 (access, joint exploitation, 25 % and 7-year duration with grace, hardcore and excluded restrictions) and Specialisation BER 2023/1067 (20 % incl. captive downstream, grace, hardcore list)"),
    "31991R1534": ("formalised", "Competition/BlockExemptions", "insurance empowerment (categories, confidentiality of registers), content, period, draft and consultation; dormant since IBER 267/2010 expired on 31.3.2017: pools modelled for past periods"),
    "32009R0246": ("formalised", "Competition/BlockExemptions", "liner consortia empowerment (price fixing excluded), five-year period, draft and consultation; dormant since CBER 906/2009 expired on 25.4.2024: thresholds with tolerance, withdrawal notice periods, hardcore list for past periods"),
    "32019L0001": ("formalised", "Competition/ECNPlus", "ECN+: independence and dismissal grounds, inspection powers (C-258/23), remedies, interim measures and commitments, fines with the 10 % floor of the national maximum, parental and association liability, periodic penalties, leniency (immunity, reduction, markers, summary applications, individuals), mutual assistance and cross-border enforcement, limitation, use of information, dates"),
    "32002R2012": ("formalised", "Regional/SolidarityFund", "EU Solidarity Fund as amended by 661/2014 and 2020/461: thresholds for major natural disasters, public health emergencies, regional and neighbouring-country disasters (Art. 2), eligible operations and caps (Art. 3), deadlines, advances and recovery (Arts. 4, 4a, 8, 10), management mode (Art. 5), Commission 2.5 %/6 % aid method and pro-rata reduction, European Solidarity Reserve (MFF Art. 9 as amended by 2024/765)"),
    "32003L0004": ("partial", "Environment/EnvironmentalInformation", "Definitions of environmental information, public authority and information held by or for an authority (Art. 2); access on request without stating an interest, the one-month and two-month time limits under Reg 1182/71 with the extension conditions, clarification of general requests, form and format, practical arrangements (Art. 3); the Art. 4(1) and 4(2) grounds as Member State options with the public-interest weighing, the emissions override of Art. 4(2)(a), (d), (f), (g) and (h), partial access and the refusal notice (Art. 4); charges (Art. 5); review grievances and procedural requirements as inputs (Art. 6, partly); dissemination minimum list, pre-2003 electronic carve-out, four-year state of the environment reports, imminent threats (Art. 7); measurement-procedure replies (Art. 8, partly); review, transposition, repeal of Directive 90/313/EEC and entry into force dates (Arts. 9 to 13). Not modelled: the substance of each ground (adverse effect, consent) and the weights of the weighing (inputs), data protection rules under Art. 4(2), the correlation table."),
    "32003L0035": ("partial", "Environment/PublicParticipation", "Public participation in plans and programmes: objectives (Art. 1), the public (Art. 2(1)), scope over the Annex I provisions (a) to (g), the defence and civil emergency exemption and the SEA/WFD carve-out with a bridge to the SEA module (Art. 2(4), (5)), the procedure: information items, comments while all options are open as a dated timeline, due account, decision information, identification of the public and time-frames (Art. 2(2), (3)), report, transposition, entry into force and addressees (Arts. 5 to 8). Not modelled: Art. 4 and Annex II (amendments to Directive 96/61/EC, now Directive 2010/75/EU); the deleted Art. 3 is in the EIA module."),
    "32021R1059": ("formalised", "Regional/Interreg", "Interreg 2021-2027: strands, geographical coverage, budget and strand split with transfers, co-financing, thematic concentration, programme approval and amendment, partnership, small project funds, technical assistance, monitoring and reporting, flat rates, audit, pre-financing, recoveries, delegation; CPR Arts. 63(2), 105 and the 2025/1914 mid-term review rules"),
    "32013R1301": ("formalised", "Regional/Funds2014", "ERDF 2014-2020 (continues to apply to 2014-2020 programmes under Art. 15 of 2021/1058): scope and productive investment, exclusions with the CRII+ carve-out, Art. 4 thematic concentration (floors, national compensation, Cohesion Fund counting), 5 % urban, specific allocations, dates"),
    "32013R1300": ("formalised", "Regional/Funds2014", "Cohesion Fund 2014-2020 (continues to apply under Art. 15 of 2021/1058): scope, exclusions compared with the ERDF, EUR 10 bn CEF transfer, investment priorities, eligible Member States (Decision 2014/99/EU), dates"),
    "32013R1299": ("formalised", "Regional/Funds2014", "ETC 2014-2020 (continues to apply under Art. 64 of 2021/1059): components, cross-border eligibility and 150 km rule, resources split and the CPR Art. 92(9) total, transfers, thematic concentration, partnership, reports, technical assistance caps, location limits, time limits, co-financing ceilings"),
    "32015R1588": ("formalised", "Competition/AidEnabling", "State aid Enabling Regulation as amended by 2018/1911: block exemption categories, mandatory content, de minimis power, transparency, validity and adjustment, evaluation, adoption procedure and Advisory Committee; computable rules of the GBER, de minimis 2023/2831 and the ceilings of the other de minimis regulations adopted under it"),
    "32022R2586": ("formalised", "Competition/AidEnabling", "Art. 93 TFEU empowerment for rail, inland waterway and multimodal transport: categories and PSO exclusion, transparency, transitional period, adoption procedure, evaluation; land transport block exemption 2026/562 adopted under it (thresholds, intensities, guarantees, cumulation, publication, evaluation)"),
    "32013R1303": ("formalised", "Regional/CPR2014", "CPR 2014-2020 as amended up to 2024/795 (STEP), closure rules: eligibility period and start dates with CRII, CARE, FAST-CARE, REACT-EU and energy crisis derogations (Arts. 65, 25a, 25b, 92b), accounting years, final interim application, closure documents, acceptance and final balance (Arts. 84, 135, 138, 139, 141), n+3 and closure decommitment (Arts. 86, 87, 136), co-financing caps and special rates (Arts. 90, 120, 25a, 25b, 92b), interim payments at 90 % and 15 % closure flexibility, 2025 cap (Arts. 130, 135(6)), pre-financing (Art. 134), performance reserve (Arts. 20, 22), percentage limits and simplified costs (Arts. 30(5), 67 to 70, 93, 94, 98, 119), thresholds (Arts. 65(8), 122, 123, 131, 148), durability (Art. 71), document availability (Art. 140), corrections and repayment (Arts. 145, 147), financial framework (Arts. 91, 92, 92a, 92b); not financial instruments, major projects, programming content"),
    "32003R1059": ("formalised", "Regional/NUTS", "NUTS Regulation as amended by 2017/2391 (Annexes NUTS 2024 by 2023/674, NUTS 2027 by 2026/195 from 1 Jan 2027): Art. 3(2) population thresholds, class averages, small Member State rule and boundary overlaps, Art. 3(5) non-administrative units and deviations, Art. 2 codes, Extra-Regio and names, NUTS 2024/2027 sizes, Art. 4 LAU dates, Art. 5(2) 1 % test, Art. 5(3) standard deviation test, Art. 5(4) second half and three-year interval (calendar-year reading, reorganisation exception, revisions since 2013), application date and version on a date, Art. 5(5) time series with Implementing Reg 2024/1961, Art. 7a delegation, report and objection periods, Art. 4b typologies with Implementing Reg 2019/1130"),
    "32025R0925": ("formalised", "Regional/BridgeForEU", "BRIDGEforEU: scope Art. 2, obstacle definition Art. 3(1)(2), coordination points and Member State duties Arts. 1(2), 4(4), 6, 7(2), 13(2), file content Art. 8(1), assessment steps and the five ways of Art. 9, information time limits and extension Art. 10, Cross-Border Facilitation Tool routes and eight-month limit Art. 11, outcome and six-month redress Art. 12, review Art. 14, entry into force Art. 15, Annex register codes and field limits"),
    "32008R0452": ("formalised", "Statistics/Education", "education and lifelong learning statistics as amended by 2019/1700: domains before and after 2021 (Art. 3), actions and quality (Art. 4), micro-data (Art. 5), implementing measures, cost-benefit and derogations (Arts. 6, 7), Annex; UOE data sets, reference periods, deadlines, quality report and Annex I tables of Reg. 912/2013; derogations of Decision 2013/472; spent AES 2016 rules (Reg. 1175/2014, Decision 2014/773)"),
    "32007R0862": ("formalised", "Statistics/Migration", "all data sets of Arts. 3 to 7 as amended by 2020/851 (periodicity, deadlines, first reference periods, breakdowns), Art. 2(1)(b), (c) migration test, Art. 4(1) consistency, Art. 7(3), Art. 10 implementing act dates, Art. 11a derogations, Arts. 9a(7) and 12 reports, deletion of Art. 3 from 2028 by 2025/2458"),
    "32013R0912": ("formalised", "Statistics/Education", "UOE: reference periods and deadlines (Art. 3), quality report (Art. 4, Annex II), Annex I tables, ISCED ranges and breakdowns"),
    "32012L0028": ("formalised", "Copyright/OrphanWorks", "Orphan Works Directive: beneficiaries and works covered Art. 1 (incl. broadcasters before 2003, embedded images, Art. 1(3) option), orphan and partially orphan status Art. 2, diligent search Art. 3 and Annex sources, search Member State, mutual recognition Art. 4, end of status Art. 5, permitted uses, revenue cap, attribution and fair compensation Art. 6, application in time Art. 8"),
    "32012L0029": ("partial", "CriminalProcedure/VictimsRights", "Victims' Rights Directive in the 2012 wording that binds Member States on 11 December 2026 (Directive 2026/1472 is in force since 20 July 2026 but must be transposed by 2 July 2028): definitions of victim, family member and child (Art. 2), communication and accompaniment (Art. 3), information from the first contact (Art. 4), complaints (Art. 5), information about the case and release notification (Art. 6), free interpretation and translation (Art. 7), support services (Arts. 8, 9), right to be heard (Art. 10), review of a decision not to prosecute (Art. 11), restorative justice safeguards (Art. 12), legal aid, expenses, property, compensation and cross-border victims (Arts. 13 to 17), protection during investigations, individual assessment with the child presumption, special measures and child measures (Arts. 19, 20, 22 to 24), dates, addressees and replacement of Framework Decision 2001/220/JHA (Arts. 27 to 32), and the application dates of Directive 2026/1472; not modelled: Arts. 1, 18, 21, 25, 26 and every article inserted or replaced by Directive 2026/1472 (Arts. 3a, 5a, 9a, 10a, 10b, 18a, 25a, 26a to 26c, 28b and the new wording of amended articles)."),
    "32012R1215": ("formalised", "CivilJustice/", "Brussels Ia: scope, domicile, Art. 7(1), (2), (5), insurance, consumer and employment sections, Art. 24, choice of court, appearance, lis pendens Arts. 29 to 32, related actions, refusal grounds Art. 45 (not the enforcement procedure)"),
    "32007R0864": ("formalised", "CivilJustice/RomeII", "Rome II (never amended): scope and exclusions incl. privacy and defamation, Denmark (Art. 1), likely damage (Art. 2), universal application (Art. 3), general rule with common habitual residence and escape clause (Art. 4, C-350/14 Lazar on indirect consequences), product liability cascade with foreseeability (Art. 5), unfair competition and restriction of competition with the lex fori option (Art. 6), environmental damage and the victim's option (Art. 7), IP and unitary rights (Arts. 8, 13), industrial action (Art. 9), unjust enrichment, negotiorum gestio, culpa in contrahendo (Arts. 10 to 12), freedom of choice before and after the event, barred under Arts. 6(4) and 8(3), mandatory rules (Arts. 14, 16), issues governed by the applicable law, safety rules, direct action, subrogation, multiple liability, form and proof (Arts. 15, 17 to 22), habitual residence (Art. 23), no renvoi (Art. 24), public policy (Art. 26), dates (Arts. 29, 30, 32) and application in time (Art. 31, C-412/10 Homawoo); proved: choice never changes the law under Arts. 6 and 8, common residence overrides lex loci damni, escape counterexample, Art. 7 yields one of two laws; not modelled: Arts. 25, 27, 28"),
    "32008R0593": ("formalised", "CivilJustice/RomeI", "Rome I: decision procedure for the law applicable to a contract before a bound forum (Denmark not bound, Art. 1(4)): scope and exclusions (Art. 1), universal application (Art. 2), freedom of choice with the domestic and Union-internal overlays (Art. 3(1), (3), (4)), Art. 4 (the eight contract types, characteristic performance, escape clause, closest connection), carriage (Art. 5), consumer contracts with directed activity, protection floor and the Art. 6(4) exclusions (Art. 6), insurance (Art. 7(1) to (3)), employment (Art. 8, floor and escape clause), overriding mandatory provisions (Art. 9, C-135/15 Nikiforidis), consent and formal validity (Arts. 10, 11), Arts. 12 to 17, habitual residence (Art. 19), no renvoi (Art. 20), public policy (Art. 21), application in time (Art. 28, Nikiforidis) and dates (Art. 29); proved: floor never lost under a chosen law (Arts. 6(2), 8(1)), Art. 4(1) before 4(2), escape-clause counterexamples, Art. 28 cut-off; not modelled: Art. 3(2) and partial choice, Art. 7(3) second subparagraph, 7(4) and 7(5), Art. 18, Art. 22, Arts. 23 to 27"),
    "32008R0765": ("partial", "InternalMarket/Accreditation", "Accreditation and CE marking Regulation, consolidated 02008R0765-20210716 (after Regulation 2019/1020, which deleted Art. 1(2), (3), Art. 2 points 1, 2, 14, 15, 17 to 19, the market surveillance and border control Chapter III, Arts. 15 to 29, and Art. 32(1)(d), (e) from 16 July 2021): definitions of manufacturer, authorised representative and economic operators (Art. 2), the single national accreditation body and its general principles with an at-most-one theorem (Art. 4), certificate, restriction, suspension or withdrawal and appeal (Art. 5), cross-border operation and accreditation in the three cases of Art. 7(1) with information of the home body and subcontracting (Arts. 6(3), 7), the requirements of Art. 8 and corrective action (Art. 9(1)), peer evaluation with the interval as a parameter (Art. 10), presumption of conformity and acceptance of certificates (Art. 11), one recognised European body at a time and EA (Art. 14, Annex I), CE marking: who affixes, only where harmonisation legislation provides for it, responsibility, sole conformity marking, misleading markings, proportions and the 5 mm minimum unless specific legislation sets dimensions (Art. 30, Annex II), Union financing eligibility (Arts. 32, 33, 35(1)), transitional certificates (Art. 39), repeal and dates (Arts. 43, 44); Analisi G. Caracciolo (C-142/20) on third-State accreditation bodies. Not modelled: Arts. 3, 12, 13, 31, 34, 36 to 38, 40 to 42, Arts. 4(9), 4(11), 14(2) to (4), 30(6)."),
    "32008R1008": ("partial", "Aviation/AirServices", "air services Regulation as amended up to Delegated Regulation 2020/2115: licence requirement and exemptions (Art. 3); licence conditions with more than 50 % ownership and effective control by Member States or their nationals (Art. 4); financial conditions for new applicants: obligations for 24 months, three months of costs without income, three-year business plan, EUR 100 000 net capital for small aircraft and the EUR 3 million option (Art. 5); three-month repute documents (Art. 7(3)); review, resubmission, accounts, 10 % shareholding notice within 14 days (Art. 8); mandatory and discretionary suspension, temporary licence of 12 months, COVID-19 deferral (Art. 9); three-month decision (Art. 10(1)); mail insurance (Art. 11); third-country wet lease: safety, exceptional needs for seven months renewable once, seasonal and operational grounds, M2 agreements, reciprocity (Art. 13); intra-Community services (Art. 15); public service obligations: imposition, notices, exclusive access for four or five years, expiry after 12 months, seven-month emergency carrier, tender deadlines, compensation cap, document and decision deadlines (Arts. 16 to 18); traffic distribution within 90 minutes (Art. 19(2)); environmental measures of three years (Art. 20); emergency measures of 14 days with agreed prolongations and the COVID-19 window (Arts. 21, 21a); pricing freedom (Art. 22, C-487/12, C-290/16); final price, itemisation, every display and opt-in supplements (Art. 23, C-573/13); groundhandling derogations (Art. 24a); delegation end, repeal, entry into force (Arts. 25a, 27, 28); not modelled: AOC cooperation (Art. 6), registration (Art. 12), right to be heard (Art. 14), code shares (Art. 15(4) and (5)), qualitative PSO criteria (Art. 16(3)) and tender selection (Art. 17(7)), penalties, committee and cooperation (Arts. 24, 25, 25b, 26), Annex I"),
    "31971R1182": ("formalised", "Time/Reg1182_71", "Arts. 2 to 5: periods, extension, working days"),
    "32010R1177": ("formalised", "Transport/SeaPassengers", "sea and inland waterway passenger rights: scope and exclusions (Art. 2, Union carrier Art. 3(e)), non-discrimination and no waiver, disabled persons and persons with reduced mobility (refusal grounds, accompanying person, Annex I options, 5 working days for reasons, 48-hour notification, 60-minute presentation, quality standards threshold, mobility equipment), information within 30 minutes, refreshments and accommodation (EUR 80, 3 nights), re-routing or reimbursement beyond 90 minutes within 7 days, compensation of 25 or 50 % by journey band with return halving, EUR 6 cut-off and one-month payment, Art. 20 exemption matrix and cruise exclusions, complaint time limits, dates; not modelled: performing parties, accessibility and information duties, season-ticket arrangements, enforcement bodies"),
    "32004R0261": ("formalised", "AirPassenger/", "scope, cancellation, delay (Sturgeon), compensation, rerouting, care, downgrading, extraordinary circumstances; also as amended by 2026/2202"),
    "32011R0181": ("formalised", "Transport/BusPassengers", "bus and coach passengers: scope by service type, Member State points and the 250 km threshold, reduced sets for short regular and occasional services, Art. 2(4), 2(5), 16(2) and 18 exemptions with their time limits (Art. 2); tickets and non-discriminatory tariffs (Art. 4); performing parties and no waiver (Arts. 5, 6); EUR 220 000 and EUR 1 200 floors and full cost of mobility equipment (Arts. 7, 17); accident assistance and accommodation cap (Art. 8); right to transport, refusal grounds, remedies, companion, 5 working days (Arts. 9, 10); assistance with 36-hour notification and presentation times (Arts. 13, 14); re-routing or reimbursement above 120 minutes, 50 % compensation, payment times (Art. 19); 30-minute information (Art. 20(1)); assistance above 90 minutes on journeys over 3 hours, EUR 80 for 2 nights (Arts. 21, 23); complaint time limits (Art. 27); dates (Arts. 29, 31, 32, 34). Information, access conditions and enforcement bodies only in outline"),
    "32021R0782": ("partial", "Transport/RailPassengers", "rail passengers' rights recast: scope and exemptions with the Art. 2(8) limits and the 2028 and 2030 phase-outs, through-tickets and the 75 % vendor liability, advance payments, Art. 18 reimbursement and re-routing (60 minutes, self-re-routing after 100 minutes, 30 days), Art. 19 compensation (25 % and 50 %, price base, delay outside the Union, EUR 4 threshold, Art. 19(9) and (10) exclusions, one month), Art. 20 assistance with the three-night cap, persons with reduced mobility (notification 24 hours or 36 until 30 June 2026, presentation time, reasons within five working days, accompanying person, mobility equipment), complaint and enforcement body time limits, dates; not modelled: the Annex I (CIV) liability rules of Arts. 13 and 17, the qualitative information and quality duties, season-ticket arrangements"),
    "32007R1370": ("formalised", "Transport/PublicServiceContracts", "public passenger transport services by rail and road (PSO Regulation) as amended by 2016/2338: scope by mode and options (Art. 1), the definitions used (Art. 2), contract or general rule (Art. 3, maximum tariffs, Art. 3(3) exclusion), mandatory content, duration caps of 10 and 15 years with the 50 % mixed-contract rule, the 50 % extensions and the uncapped exceptional-investment route, subcontracting (Art. 4), award routes: procurement directives for bus and tram service contracts (C-266/17), in-house award with the territorial restriction and the two-year exception, competitive tendering, exceptional rail award of at most 5 years, single interested operator after 60 days, direct award below EUR 1 000 000 or 300 000 km (EUR 7 500 000 or 500 000 km with rail, EUR 2 000 000 or 600 000 km for SMEs with at most 23 vehicles), performance-based rail award with the 23 million train-km presumption, integrated infrastructure managers, emergency measures of at most 2 years, rail direct award ended on 25 December 2023 (Art. 5); net financial effect cap of the Annex for direct awards and general rules on maximum tariffs (Arts. 3(2), 6, Annex), annual report, prior information one year ahead and the 50 000 km waiver (Art. 7), transition dates, Art. 8(2a) and legacy contracts with the 30-year limit (Art. 8), repeal and entry into force (Arts. 10, 12); proved: duration caps (22.5 years at most outside exceptional investment, 15 for bus, 2 for emergencies, 10 for Art. 5(6) awards from 2019), threshold monotonicity and the SME doubling, the OR reading of the thresholds, cessation of Art. 5(6), the Annex cap for every direct award; partly: Arts. 2, 2a, 5a, 9, 11; not modelled: social and labour provisions of Art. 4(4a) to (6) and (8), Art. 5(6a), review procedures (Art. 5(7)), Art. 8(4), Art. 9(2), Annex points 3 to 5 and 7"),
    "32016R0679": ("formalised", "GDPR/", "lawful bases, rights, breaches, DPIA, fines, transfers, one-stop-shop"),
    "32018R1725": ("partial", "GDPR/EUDPR", "data protection by the Union institutions and bodies (EUDPR): scope with Chapter IX, Europol and EPPO exclusion until adaptation and the Eurojust date (Arts. 2, 99, 101); lawful bases without legitimate interests, consent withdrawal, children at 13, special categories and criminal data (Arts. 5, 7(3), 8, 10, 11); rights with the one-month time limit extendable by two months reused from the GDPR, no fee, free copies, erasure, portability, objection only to public-task processing, automated decisions (Arts. 14, 17(3), 19, 22 to 24); restrictions and research and archiving derogations (Art. 25); DPO mandatory, three-to-five-year term, dismissal with EDPS consent (Arts. 43, 44(8)); breach notification within 72 hours and communication (Arts. 34, 35); DPIA and prior consultation in eight plus six weeks (Arts. 39, 40); transfers with adequacy, Art. 48 safeguards and Art. 50 derogations (Arts. 46 to 50); EDPS term and corrective powers (Arts. 53, 58); deemed rejection after three months, Court review and compensation (Arts. 63 to 65); fines of EUR 25 000 or 50 000 per infringement and EUR 250 000 or 500 000 per year with cumulation and linked infringements (Art. 66); Chapter IX scope, lawfulness, special categories, three-month replies, logs, six-week consultation, 72-hour breaches and transfers (Arts. 70, 72, 76, 78, 88, 90, 92, 94). Theorems: no legitimate-interest basis (contrast GDPR Art. 6(1)(f)), annual caps never exceeded, breach deadline equal to the GDPR one, no fee and no compelling-interests derogation unlike the GDPR. Not modelled: the EDPS institution and tasks (Arts. 52 to 57), cooperation (Chapter VII), processors and records (Arts. 26 to 33), information duties (Arts. 15, 16), most of Chapter IX"),
    "32024R1689": ("formalised", "AIAct/", "prohibited and high-risk classification, timeline, GPAI models (Arts. 51 to 56)"),
    "32017R0745": ("formalised", "MDR/", "classification, conformity, transition, PMS, vigilance, UDI, PRRC, clinical investigations"),
    "32019L0771": ("formalised", "Consumer/Dir2019_771", "legal guarantee: conformity, liability period, burden of proof, remedies"),
    "32019L0790": ("partial", "Copyright/DigitalSingleMarket", "Definitions (Art. 2); text and data mining for research, mandatory and contract-proof (Art. 3), general TDM with reservation by machine-readable means (Art. 4); teaching (Art. 5); preservation (Art. 6); contractual override (Art. 7); out-of-commerce works: licence or fall-back exception, opt-out, third-country sets, six months on the EUIPO portal (Arts. 8 to 11); extended collective licensing (Art. 12); video-on-demand negotiation (Art. 13); visual art in the public domain (Art. 14); press publishers' right with its term, exclusions and authors' share (Art. 15); publishers' compensation share (Art. 16); online content-sharing service providers: liability, best efforts, takedown and stay-down, new-service tiers (under three years, below EUR 10 million, 5 million visitors), user exceptions, complaint and redress, with C-401/19 (Art. 17); remuneration, transparency, contract adjustment, ADR, revocation and common provisions (Arts. 18 to 23); application in time, transparency from 7 June 2022, transposition, review, entry into force (Arts. 26, 27, 29 to 31). Not modelled: Arts. 1, 24 (amendments, in the InfoSoc and Databases modules), 25, 28, 32; evaluative findings are Boolean inputs."),
    "32022L2523": ("formalised", "Tax/Pillar2/", "scope, ETR, top-up tax, IIR and UTPR, safe harbours, filing"),
    "32004R0883": ("formalised", "Social/SocialSecurity", "applicable legislation, posting, unemployment, telework, before and after 2026/2359"),
    "32022L2555": ("formalised", "Digital/NIS2", "scope, essential and important entities, incident reporting, fines"),
    "32022R1925": ("formalised", "Digital/DMA", "gatekeeper designation, presumptions, deadlines, fines"),
    "32024R2847": ("formalised", "Digital/CRA", "product classes, conformity assessment, reporting, support period, fines"),
    "32023R2854": ("formalised", "Digital/DataAct", "access, B2B compensation, unfair terms, exceptional need, switching"),
    "32004R0139": ("formalised", "Competition/Merger*, Turnover", "Community dimension, turnover, time limits, referrals"),
    "32014L0104": ("formalised", "Competition/Damages", "scope and cartel definition (Art. 2), full compensation with interest (Art. 3), disclosure black, grey and white lists and use of file evidence (Arts. 5 to 7, RegioJet, PACCAR), effect of decisions (Art. 9), limitation start, five years and suspension (Arts. 10, 18(1), Cogeco, Volvo, Heureka), joint and several liability with SME and immunity derogations and contribution (Art. 11), passing-on and indirect purchasers (Arts. 12 to 14), cartel harm presumption and estimation (Art. 17), consensual settlements (Arts. 18, 19), temporal application (Art. 22)"),
    "32014R0165": ("partial", "Social/Tachographs", "Tachographs in road transport, as amended by 2020/1054 and 2024/1230: scope and Member State exemptions with the light goods vehicle rule of 561/2006 from 1 July 2026 (Art. 3(1) to (3), (5)), retrofit deadlines for analogue, digital and version 1 smart tachographs computed from Implementing Regulation 2021/1228 (Art. 3(4), (4a)), position records every three hours of driving and version 2 border and load records over a 561/2006 log (Art. 8), seal replacement (Art. 22(5)), two-yearly inspections and report retention (Art. 23), driver card issue, validity, temporary cards and one valid card per driver (Arts. 26, 27), replacement and driving without a card (Art. 29(4), (5)), retention by undertakings (Art. 33(2)), signs, manual entries and border symbols (Art. 34), card failure printouts (Art. 35(2)), records to carry, 28 then 56 days from 31 December 2024 (Art. 36); not modelled: type-approval (Arts. 12 to 21), remote detection and ITS interface (Arts. 9, 10), data protection (Art. 7), workshops (Arts. 24, 25), renewal (Art. 28), malfunctioning equipment (Art. 37), enforcement and sanctions (Arts. 38 to 45)."),
    "32003R0001": ("formalised", "Competition/Antitrust, Fines", "Arts. 1 to 3 (legal exception, burden of proof, national law), decisions Arts. 7 to 10, cooperation Art. 11, fines and periodic penalties Arts. 23 and 24 with the 2006 Fining Guidelines, Leniency and Settlement Notices, limitation Art. 25"),
    "32003R0058": ("partial", "Institutions/ExecutiveAgencies", "Council Regulation (EC) No 58/2003, statute for executive agencies (unamended): set-up after a prior cost-benefit analysis, lifetime, extensions capped by the original lifetime, winding-up and two liquidators, committee procedure of Art. 24(2) read as the examination procedure with no opinion barring adoption, reusing Comitology (Arts. 3, 24, 25(4)); seat (Art. 5); entrustable tasks and the political-discretion exception (Art. 6); Steering Committee of five members, two-year term, holdover until replaced, meetings, proxies, simple majority with casting vote (Art. 8); director appointed for four years, removal after the Steering Committee's opinion (Art. 10); annual work programme, activity report, draft budget, provisional and final accounts and discharge dates with the transitional rules (Arts. 9, 13, 14, 26); balanced operating budget with subsidy (Art. 12); staff categories and post limits (Art. 18); legality review: referral within one month, Commission decision within two months under Reg 1182/71, implicit rejection, own-initiative review, annulment action (Art. 22); access-rules deadline (Art. 23(1)); three-yearly evaluation (Art. 25); entry into force (Art. 27). Not modelled: aim, definitions, legal status, structure, director's tasks, financial regulations, privileges, supervision, liability (Arts. 1, 2, 4, 7, 11, 15 to 17, 19 to 21), Art. 8(3), suspension and interim measures and compliance (Art. 22(3) first sentence, 22(4))."),
    "31962R0017": ("formalised", "Competition/Reg17Transition", "repealed by Art. 43(1) of Reg 1/2003 from 1 May 2004 except Art. 8(3), which applies to pre-2004 exemption decisions until their expiry (none known to run in 2026): surviving Art. 8(3) (grounds, retroactivity, window), Art. 8(1), (2) duration and renewal, notification system Arts. 4(2), 5(1), 7(2), 25 with amended deadlines, Art. 6 effective date, Art. 15(5), (6) immunity and Art. 15(2) ceiling compared with Art. 23(2) of Reg 1/2003; transition Arts. 34 and 43(3) of Reg 1/2003, agreement status after expiry (legal exception)"),
    "32004R0773": ("formalised", "Competition/AntitrustProcedure", "conduct of antitrust proceedings (consolidated 2015, after 622/2008 settlement and 2015/1348 leniency and settlement): scope (Art. 1), initiation no later than the earliest of preliminary assessment, statement of objections, settlement request or Art. 27(4) notice (Art. 2), interviews and oral questions during inspections (Arts. 3, 4), leniency programme with corporate statements, outcome as the Leniency Notice treatment (Art. 4a), complaint admissibility, participation, rejection with deemed withdrawal, complainant access, Art. 13 rejections (Arts. 5 to 9), statement of objections and reply form (Art. 10), settlement with the 10 % reduction (Art. 10a), right to be heard, oral hearing and its waiver by settling parties, other persons, Hearing Officer (Arts. 11 to 14), access to the file with premises-only access to leniency statements and settlement submissions, Knauf C-407/08 P and Solvay C-109/10 P tests for undisclosed documents (Art. 15), confidentiality (Art. 16), use limits (Art. 16a), minimum time limits with Reg 1182/71 and extension (Art. 17), repeal, transition, entry into force (Arts. 18 to 20); proved: reply to a statement of objections at least four weeks (one in interim measures proceedings, counterexample), complaint never withdrawn before the comment period ends, leniency statements never accessible to complainants nor copied, non-vacuity witnesses; not modelled: Art. 14(4), (5), (7) (representation, lawyers, questions) and the Form C contents"),
    "32004R0805": ("partial", "CivilJustice/EnforcementOrder", "European Enforcement Order Regulation, consolidated 02004R0805-20250501: scope and Denmark (Art. 2), uncontested claims (Art. 3(1)(a) to (d)), pecuniary claim (Art. 4(2)), certification of judgments (Art. 6(1), including the consumer debtor's domicile and C-300/14 on certification by a judge), costs and partial certificates (Arts. 7, 8), rectification and withdrawal (Art. 10), effect (Art. 11), minimum standards for claims uncontested under Art. 3(1)(b) and (c): service with and without proof of receipt, information, cure and review (Arts. 12 to 19), enforcement documents and no security (Art. 20(2), (3)), refusal for irreconcilable judgments (Art. 21), stay or limitation (Art. 23), court settlements and authentic instruments (Arts. 24, 25), transitional rule and dates (Arts. 26, 33), the Brussels Ia route (Art. 27), delegation dates (Art. 31a), replacement in maintenance matters by Reg 4/2009 Art. 68(2). Not modelled: Arts. 6(2), 6(3), 9, 12(2), 20(1), 22, 28 to 31, the Annexes."),
    "32004R0852": ("partial", "Food/FoodHygiene", "Regulation (EC) No 852/2004 on the hygiene of foodstuffs: scope and exclusions (Art. 1), processing and water definitions (Art. 2), Annex I or Annex II and the specific hygiene measures (Art. 4), the seven HACCP principles in order, their review and flexibility (Art. 5), registration of every establishment and approval under national law, Regulation 853/2004 or a Commission decision after an on-site visit (Art. 6), national guides (Arts. 7 to 9), imports and exports (Arts. 10, 11), national adaptations of Annex II and their time limits (Art. 13), entry into force and application (Art. 18), cold chain (Annex II Chapter IX point 5) and training (Annex II Chapter XII); not modelled: the detail of Annex I and of Annex II Chapters I to VIII, X, XI, Va and XIa, committee procedures, EFSA consultation, report and repeal (Arts. 12, 14 to 17)."),
    "32004R0853": ("partial", "Food/HygieneAnimalOrigin", "Scope and exclusions (Art. 1, including the retail rules of Art. 1(5)), surface decontamination (Art. 3(2)), registration and approval of establishments with conditional and full approval (Art. 4(1) to (4)), health and identification marking with the Annex II Section I form of the mark (Art. 5(1), (2)), import conditions (Art. 6(1), (3)), date of application (Art. 15); Annex III: raw milk criteria as rolling geometric averages with sampling frequency and chilling limits (Section IX), minced meat and meat preparation temperatures and mincing time limits (Section V Chapter III); placing on the market combined with Art. 14 of Regulation 178/2002. Not modelled: Art. 4(5) transition, Art. 5(3), Arts. 7, 8 (Swedish and Finnish guarantees), 10 to 14, Annex I, Annex II Sections II to IV and the rest of Annex III."),
    "31974R2988": ("formalised", "Competition/Reg2988_74", "limitation in proceedings: three or five years and start for continuing infringements (Art. 1), interruption on notification to one participant, for all, fresh start, absolute limit of twice the period (Art. 2), suspension before the Court (Art. 3), proved equal to Art. 25 of Reg 1/2003; enforcement: five years from the final decision (Art. 4), interruption with no absolute limit (Art. 5), suspension for time to pay and by the Court (Art. 6); infringements before entry into force (Art. 7), exclusion of Reg 1/2003 measures (Art. 7a), entry into force 1.1.1975 (Art. 8)"),
    "31977L0249": ("formalised", "InternalMarket/LawyersServices", "Lawyers' Services Directive, consolidated 01977L0249-20130701 (accession titles up to Croatia): scope and the two reservations, estates of deceased persons and interests in land, proved to be the only ones (Art. 1(1)); the designations of the 28 listed States with completeness proofs, the United Kingdom listed but no longer a Member State (Art. 1(2)); recognition independent of nationality, after C-294/89 (Art. 2); home title with the organisation or court (Art. 3); representation under host conditions without residence or registration, territorial exclusivity excluded after 427/85 and C-294/89 (Art. 4(1)); host conduct rules with home obligations, the United Kingdom and Irish solicitor and barrister split, home rules for other activities with host rules binding only if observable and objectively justified (Art. 4(2) to (4)); introduction and work in conjunction, in legal proceedings only, with the limits of 427/85 and C-294/89 as a second reading proved stricter than the text (Art. 5); exclusion of salaried lawyers representing their employer (Art. 6); proof of qualifications and disciplinary decisions notified to the home State (Art. 7); two-year transposition counted with Reg 1182/71 from a notification date given as a parameter, communications to the Commission (Art. 8); addressees (Art. 9); link to Art. 17(4) of the Services Directive. Not modelled: confidentiality of the exchanges (Art. 7(2), last sentence), the local lawyer's being answerable to the judicial authority (Art. 5), the language condition of Art. 3 beyond membership of the list, the Treaty limits on beneficiaries (Art. 56 TFEU), the actual notification date."),
    "31986R0812": ("formalised", "Competition/Reg17Transition", "spent (transitional measures of the 1985 Act of Accession, ended by 31.12.1995, fisheries integration by 1.1.1996): dumping and margin Art. 2, lesser duty Art. 10(2), 90-day retroactivity Art. 10(3), time limits Art. 5, five-year and transitional lapse Art. 12, expiry notice, refunds Art. 13, theorem that no measure can be in force in 2026"),
    "31986R4055": ("formalised", "Transport/MaritimeServices", "Freedom to provide maritime transport services: beneficiaries (Art. 1(1) to (3)) and the Art. 7 extension as a parameter, intra-Community and third-country trades with off-shore installations (Art. 1(4)), phase-out of unilateral restrictions by 1989, 1991 and 1993 (Art. 2), adjustment of existing cargo-sharing agreements before 1993 and of the former GDR agreements by 1995, notification and reports (Arts. 3 and 4), cargo sharing in future agreements only in exceptional liner circumstances, Council decision or national action after six months (Arts. 5 and 6), national treatment and non-discrimination on nationality or residence (Arts. 8 and 9), review and entry into force (Arts. 11 and 12). Not modelled: the content of consultations with the Commission (Art. 10, a Boolean), the Liner Code and Regulation 4058/86 themselves, case law."),
    "32006R0561": ("formalised", "Social/DrivingTime", "driving times, breaks, daily and weekly rest"),
    "32006R1907": ("formalised", "Chemicals/", "REACH: registration and tonnage bands, phase-in deadlines, no data no market, SVHC criteria, Arts. 7 and 33 (C-106/14), authorisation, Annex XVII entries 51, 52, 63, 78, 82"),
    "32006R1924": ("partial", "Food/NutritionHealthClaims", "Nutrition and health claims: general principles and conditions as inputs (Arts. 3, 5, 6), alcohol restriction (Art. 4(3), (4)), nutrition labelling (Art. 7), the Annex nutrition claims with their thresholds (Art. 8: energy, fat, saturated fat, sugars, sodium, fibre, protein, vitamins and minerals, omega-3, unsaturated fat, reduced, increased, light), comparative claims (Art. 9), health claims and their statements (Arts. 10, 12 to 14), authorisation time limits with Reg 1182/71 (Arts. 15 to 19), data protection (Art. 21), national measures (Art. 23), Art. 28(2) and dates (Art. 29); C-544/10 Deutsches Weintor. Not modelled: nutrient profiles (Art. 4(1), (2)), table-top sweeteners, 'contains' and 'naturally' claims, content of the Union lists, trade marks and descriptors (Art. 1(3), (4)), Register, safeguard, committee procedure, most transitional rules."),
    "32006R1925": ("partial", "Food/AddedNutrients", "Addition of vitamins, minerals and certain other substances to foods: scope and food supplements exclusion (Art. 1), Annex I and Annex II lists (Art. 3), unprocessed foods and beverages above 1,2 % vol. with the tonic wine derogation (Art. 4), purity (Art. 5, input), maximum amounts as a parameter and the significant-amount minimum of Annex XIII of Regulation 1169/2011 (Art. 6), labelling (Art. 7), Annex III Parts A, B (green tea EGCG, monacolins, trans fat) and C with the four-year decision window (Art. 8), Register (Art. 9), free movement (Art. 10), national notification (Arts. 11 and 12), safeguard (Art. 13), monitoring (Art. 15), transitional rules and dates (Arts. 17 and 18); not modelled: comitology and criteria for future measures (Arts. 3(3), 6(2) to (5), 8(1), (4), (6), 14), the 2013 report (Art. 16), Art. 17(2) and (3)."),
    "32008R1272": ("formalised", "Chemicals/CLP", "CLP: mixture classification (ATE additivity, skin/eye and aquatic summation with M-factors, CMR and 2023/707 concentration limits), pictogram precedence Art. 26, signal words Art. 20, label format Table 1.3 as amended by 2024/2865 and 2025/2439 (and Omnibus VI agreed text), fold-out and digital labels, Art. 30 relabelling"),
    "32004L0038": ("formalised", "Citizenship/", "family members (Arts. 2, 3, 7(4)), residence Arts. 6 and 7, retention of worker status Art. 7(3), documents Arts. 8 to 11, divorce Art. 13, permanent residence and continuity Arts. 16, 17, 20, 21, equal treatment Art. 24, expulsion Arts. 27 to 32"),
    "32003L0109": ("formalised", "Migration/LongTermResidents", "long-term resident third-country nationals, as amended by 2011/51 and Regulation 2024/1347 (no adopted recast of COM(2022) 650 found): scope and exclusions Art. 3; five years of legal and continuous residence Art. 4(1) with half of study periods, no credit for Art. 3(2)(e) and (f) periods, the whole period of a granted application for international protection from 12 June 2026 and the 2011 half-or-18-months rule before, Arts. 4(1a) and 4(3a); absences Art. 4(3) (under six consecutive months, ten months in total, Member State options for longer absences and secondments); resources, insurance, integration Art. 5; public policy Art. 6; decision within six months Art. 7; permit of at least five years and remark deadlines Art. 8; loss of status Art. 9 (12 months outside the Union, six years outside the granting State, options); equal treatment and allowed restrictions Art. 11; expulsion Art. 12 in part; Art. 13; second Member State Arts. 14 to 19, 21 to 23 (application within three months, decision within four plus three months, family members, public health, labour market restriction, withdrawal, removal, status there); dates Arts. 26 and 27. Proved: absences within the limits keep continuity, a long absence or an excessive total breaks it, monotonicity for shorter absences (and its failure under the Art. 4(3) second subparagraph option), study and international protection counterexamples, the new rule never credits less than the 2011 rule, loss monotone in time, deadline bounds. Not modelled: procedural guarantees Arts. 10 and 20, Art. 19a beyond its deadline, Art. 8(3) permit format, national facilitated reacquisition Art. 9(5)"),
    "31993L0109": ("formalised", "Citizenship/EPElections", "EP elections, as amended by 2013/1/EU (repealed by 2025/1788 from 30 Sept 2027): Art. 3 rights and nationality periods, Art. 4 single vote, Art. 5 residence equivalence, Arts. 6 and 7 deprivation and the five-working-day check, Art. 8, declarations Arts. 9 and 10, exchange Art. 13 (dual-national gap), Art. 14 derogation (20 % on 1 Jan 1993, 5 and 10 year caps); with Electoral Act Arts. 3, 7, 9 to 11"),
    "31993R0095": ("partial", "Aviation/Slots", "airport slots Regulation as amended up to Regulation 2022/2038, with the COVID-19 relief of 2020/459, 2020/1477, 2021/250, 2021/1889 and 2022/255 as dated data: new entrant (fewer than five slots at the airport or on an intra-Union or regional service, 5 % and 4 % exclusion) and its COVID-19 variant (seven and nine slots, 10 % group share), scheduling periods, cut-off dates and series of slots (Art. 2); designation of coordinated airports and the six-month capacity analysis (Art. 3); coordinator independence (Art. 4); historical precedence at 80 % use, requested in time (Art. 8(2), Art. 10(2)); slot mobility and the two-period lock for new entrants (Art. 8a); slots returned before the cut-off, justified non-use counted as use, the Ukraine 16-week rule, the COVID-19 justification window and the bar for sanctioned carriers (Art. 10(3) to (4c)); 50 % of the pool to new entrants, preference and loss of status after refusing an offer within one hour (Art. 10(6), (7)); deemed operated slots of 2020 and 2021, use rates of 50 %, 50 %, 64 % and 75 % and the 80 % fallback for withheld slots (Art. 10a); end of the delegation (Art. 12a(2)); withdrawal without a licence, withdrawal of exchanged slots not used as intended, loss of status for misuse after a single warning, withdrawal when 80 % is out of reach and mandatory pooling after 20 % of the validity unused (Art. 14); entry into force (Art. 15); not modelled: scope and Gibraltar (Art. 1), coordination committee (Art. 5), coordination parameters (Art. 6), information (Art. 7), preference, re-timing, local guidelines, reasons and short-notice slots (Art. 8(3) to (7)), compensation (Art. 8b), public service obligations (Art. 9), Art. 10(4d), (5), (8) and (9), delegated powers (Art. 10a(5), (5a), (6)), complaints (Art. 11), third countries (Art. 12), urgency procedure (Art. 12b), Art. 13, Art. 14(1) and (5), report (Art. 14a)"),
    "32025L1788": ("formalised", "Citizenship/EPElections", "recast of 93/109 (applies from 30 Sept 2027): same core as 93/109 plus new declaration elements, Art. 13(1) six-week exchange start, Art. 14 means of voting, Art. 16 derogation without the 1993 date, reports Arts. 16(3), 17, 18, objection period Art. 20(6)"),
    "32003L0086": ("formalised", "Migration/FamilyReunification", "family reunification of third-country nationals: scope Art. 3 (one-year permit with prospects of permanent residence; asylum applicants, temporary and subsidiary protection and Union citizens' families excluded), family members Art. 4 (spouse and minor unmarried children, custody, optional ascendants, adult children and partners, polygamy, minimum spouse age at most 21, over-12 integration and under-15 rules with their standstill), application from abroad and nine-month decision Art. 5 (Reg 1182/71), public policy Art. 6, accommodation, insurance and resources Art. 7 (reference amount, not an absolute floor, Chakroun C-578/08), waiting period Art. 8 (two years, or three under the reception-capacity derogation, C-540/03), refugees Arts. 9 to 12 (three-month window, no waiting period, other evidence, unaccompanied minors), first permit and employment Arts. 13 and 14, autonomous permit after at most five years Art. 15, refusal and withdrawal Arts. 6(2), 6(3) and 16, dates Arts. 19 to 21; proved: a spouse age above 21 or a waiting period above three years is never compliant, above two years only with the derogation, refugees' core family applying within three months is not subject to Art. 7, with counterexamples (under-15 rule, unbounded extension of Art. 5(4), breakdown limit of Art. 15, Art. 4(2) relatives of refugees); not modelled: Art. 18 (legal challenge), Art. 13(3), the other grounds of Art. 4(6)"),
    "32012L0013": ("formalised", "CriminalProcedure/RightToInformation", "right to information in criminal proceedings: scope incl. minor offences on appeal (Art. 2), the five rights (Art. 3), Letter of Rights on arrest with Art. 4(2) and (3) items, promptness, language and oral fallback (Art. 4), EAW Letter and Annex II (Art. 5), accusation info incl. detailed information at the latest on submission of the merits (Art. 6), access to materials with the Art. 7(4) refusal grounds, due time and free of charge (Art. 7), recording (Art. 8(1)), dates (Arts. 11 to 13); proved: documents essential to challenge detention are never refusable, a compliant letter contains the Art. 3 and 4(2) items, detailed information not after the merits, free access; right to challenge (Art. 8(2)) not modelled"),
    "32015L0637": ("formalised", "Citizenship/ConsularProtection", "unrepresented citizens Arts. 4 and 6 (honorary consuls, effectiveness, accessibility and dual nationals, recital 8), access and honorary consuls Arts. 2 and 7(1), redirection Arts. 3 and 7(3), family members Art. 5, identification Art. 8, assistance Art. 9, consultation Art. 10(2), Lead State Art. 13, undertaking and reimbursement Art. 14, crisis pro-rata and UCPM deduction Art. 15, dates Arts. 17, 18, 20; amending proposal COM(2023) 930 pending"),
    "32019L0997": ("partial", "Citizenship/ConsularProtection", "EU ETD: application date 9.12.2025 (Art. 19), consultation and issue time limits in working days (Art. 4), objection and extreme urgency (Art. 4(4), (6)), validity (Art. 6), data retention (Art. 15(4)); form, sticker and security features not modelled"),
    "32008L0094": ("formalised", "Social/Insolvency", "Insolvency Directive (codified, as amended by 2015/1794): scope and exclusions Arts. 1 and 2 (Tümer), state of insolvency and national extensions, guarantee of outstanding pay and severance Art. 3, limitations Art. 4 (three months, six-month and 18-month reference periods, most favourable eight weeks, ceilings), financing Art. 5, social security and pensions Arts. 6 to 8 (Robins, Hogan, Hampshire, C-168/18), competent institution and information Arts. 9 and 10 (Holmqvist), non-regression and abuse Arts. 11 and 12 (Walcher), final provisions Arts. 13 to 18"),
    "31994L0033": ("formalised", "Social/YoungWorkers", "Young Workers Directive as amended by 2007/30, 2014/27 and 2019/1243: children and adolescents, minimum age, Art. 2(2) exclusions, prohibition of work by children and the Art. 4(2) and Art. 5 exceptions, employer duties (Art. 6), prohibited work and the Art. 7(3) derogation, working time limits by regime with the age-15 uplifts and cumulation (Art. 8), night bans and their derogations (Art. 9), daily and weekly rest with Art. 10(3), (4) (Art. 10), annual rest, breaks, force majeure (Arts. 11 to 13), delegation and transposition dates; not modelled: Art. 9(3), Arts. 14, 16, 17a"),
    "32003L0088": ("formalised", "Social/WorkingTime", "daily and weekly rest, breaks, 48-hour average, annual leave, night work (Arts. 3 to 8)"),
    "32002L0015": ("formalised", "Social/RoadTransportWorkingTime, RoadTransportWorkingTimeTests", "road transport working time: scope with self-employed drivers from 23.3.2009 and false self-employment (Arts. 2, 3(e)), working time, availability and waiting (Art. 3(a), (b)), 60-hour weekly maximum and 48-hour average over four months, six months by derogation (Arts. 4, 8), several employers (Art. 4(b)), six consecutive hours and 30/45-minute breaks in 15-minute parts (Art. 5), rests through Reg 561/2006 (Art. 6), ten hours with night work (Art. 7), records kept two years (Art. 9), stricter national rules (Art. 10), dates (Arts. 14, 15); not modelled: Art. 4(a) third sentence, Arts. 11 to 13"),
    "32002L0046": ("partial", "Food/FoodSupplements", "Food Supplements Directive 2002/46/EC (consolidated 26.11.2025): scope and definition (Arts. 1, 2), Annex I vitamins and minerals and Annex II permitted forms in full, positive lists and the derogation until 31 December 2009 (Art. 4(1), (6)), maximum and minimum amounts as a parameter (Art. 5), name, disease-claim ban and the five particulars (Art. 6), the varied-diet mention (Art. 7), declarations per daily portion and as % of the nutrient reference values of Annex XIII to Reg 1169/2011 (Arts. 8, 9), optional notification (Art. 10), application dates (Arts. 15, 16); not modelled: purity criteria (Art. 4(2) to (4)), national bans (Art. 4(7)), free movement and safeguard (Arts. 11, 12), committee procedure (Arts. 13, 14)."),
    "32006R1082": ("formalised", "Regional/EGTC", "EGTC as amended by 1302/2013: eligible members and composition incl. third countries and OCTs with the neighbourhood test (Arts. 3, 3a), registered office (Art. 1(5)), approval procedure with grounds, reasons, six-month limit, interruption and ten-working-day reply, tacit approval and formal approval by the office State (Art. 4(3)), third-country and OCT approval (Arts. 4(3a), 4a), amendments and accession (Art. 4(6), (6a)), legal personality and OJ notice (Art. 5), applicable law, control and jurisdiction (Arts. 2, 6, 15), tasks (Art. 7), convention and statutes content (Arts. 8, 9), organs and budget (Arts. 10, 11), liability, limited liability (Art. 12), public interest (Art. 13), dissolution (Art. 14), fees and dates (Arts. 16 to 18); transitional rules of 1302/2013 Art. 2"),
    "32006R1367": ("partial", "Institutions/Aarhus", "Aarhus Regulation as amended by 2021/1767: definitions (Art. 2), access to environmental information through Reg 1049/2001 for everyone (Art. 3), deemed overriding interest for emissions read with C-673/13 P and the environmental protection ground (Art. 6), information not held (Art. 7), consultation time limits (Art. 9(4)), internal review request and reply time limits of 8, 16 and 22 weeks (Art. 10), NGO criteria and other members of the public (Art. 11), proceedings (Art. 12), dates (Arts. 13, 14), state of the environment report interval (Art. 4(4)); not modelled: dissemination and quality duties (Arts. 4(1) to (3), 5), cooperation (Art. 8), qualitative participation duties (Art. 9(1) to (3), (5)), publication of requests (Art. 11a)"),
    "31991R1911": ("formalised", "Regional/CanaryIslands", "Canary Islands, as amended by 284/92, 2674/1999 and 1105/2001 (largely spent, not repealed): status of every article on 10.12.2026, Art. 4 VAT and excise exclusion with customs/VAT import classification, Art. 5 APIM band, increase limit, 20 % yearly reduction, Annex suspension, exemptions and deemed approval, Art. 6 CCT phasing, CAP suspension, deflection levy, tarifa especial, Arts. 9 to 11 dates; successor AIEM Decisions 2002/546, 377/2014 and 2020/1792 (ceilings, Annex I, eligibility, EUR 150 million cap, continuity to 31.12.2027)"),
    "31992L0013": ("partial", "Procurement/UtilitiesRemedies", "Utilities Remedies Directive 92/13/EEC as amended by 2007/66 and 2014/23: scope with the excluding articles of 2014/25 and 2014/23 (Art. 1), standing, suspension on review with the entity (Art. 1(5)), the two power options, payment orders, damages and bid-cost proof (Art. 2), standstill of 10 / 15 / 10-from-receipt days (Art. 2a), derogations including dynamic purchasing systems but not framework call-offs (Art. 2b), review time limits (Art. 2c), ineffectiveness grounds, VEAT and the DPS exception (Art. 2d), alternative penalties (Art. 2e), 30-day and six-month limits (Art. 2f), VEAT notice content (Art. 3a), corrective mechanism (Art. 8), final provisions (Arts. 12a to 14); reuses the 89/665 machinery. Not modelled: coverage under 2014/25 (input), non-discrimination (Art. 1(2)), separate bodies and enforcement (Art. 2(2), 2(8)), committee procedure (Art. 3b)"),
    "32013R1370": ("formalised", "Agriculture/CMO/Intervention", "reference thresholds, intervention prices, quantitative limits"),
    "32011L0083": ("partial", "Consumer/Dir2011_83", "right of withdrawal only (Arts. 9 to 16)"),
    "32019L0770": ("partial", "Consumer/Dir2019_770", "liability of the trader and remedies (Arts. 8, 11, 12, 14)"),
    "31993L0013": ("formalised", "Consumer/UnfairTerms", "scope, unfairness test, core-term transparency, Annex, contra proferentem, Art. 6(1) consequences with CJEU case law, ex officio review, restitution, Art. 8b penalties"),
    "32005L0029": ("formalised", "Consumer/UnfairCommercialPractices", "Unfair Commercial Practices Directive as amended by 2019/2161 and 2024/825 (green transition, from 27.9.2026): consumer, trader and commercial practice, scope and the Art. 3 fields open to stricter national rules incl. the original Art. 3(5) derogation to 12.6.2013 (Arts. 2 to 4, VTB-VAB C-261/07), benchmark consumer incl. vulnerable groups (Art. 5(2), (3)), misleading actions incl. dual quality and environmental claims (Art. 6, CHS Tour Services C-435/11), misleading omissions, invitation to purchase, marketplaces, ranking, reviews and comparison tools (Art. 7, Ving Sverige C-122/10), aggressive practices (Art. 8), the 47-point Annex I blacklist by version with concrete checks of points 4c, 14, 20, 23b, the order of the Art. 5 test, code owners (Art. 10), redress (Art. 11a), substantiation (Art. 12), penalties with the 4 % / EUR 2 million floors and the Art. 13(3) restriction, dates (Arts. 19, 20); theorems: Annex I unfair whatever the effect, test order, no unfairness outside Annex I without a transactional decision, blacklist counts 31/35/47, fine floors, a counterexample (false information without a transactional decision is not unfair, the same facts listed are) and non-vacuity witnesses; Arts. 9 and 11 partly (Art. 9 factors recorded only, Art. 11(3) and publication orders not modelled); not Arts. 1, 14 to 18, 21, Annex II"),
    "32005L0036": ("partial", "Social/ProfessionalQualifications", "recognition of professional qualifications, consolidated 29.10.2025: services (Art. 5, one year of practice in the last ten when neither profession nor training is regulated; Art. 7, annual declaration, titles, the Art. 7(4) prior check with its one-month, difficulty and two-month deadlines and tacit permission), partial access (Art. 4f, C-575/11), European Professional Card time limits with deemed issuance and at most two extensions (Arts. 4b(3), 4c, 4d); general system (Arts. 10, 11, 13, 14: five levels, one year of practice, substantial differences and proportionality (C-340/89), adaptation period up to three years or aptitude test, the applicant's choice and every exception, both measures for level a against d, Art. 13(4) refusal, test within six months); professional experience (Arts. 16 to 19: lists I to III, ten-year recency, hairdressing); automatic recognition minimum training of doctors, nurses, dentists, veterinary surgeons, midwives, pharmacists and architects (Arts. 21, 24, 31, 34, 38, 40, 41, 43(1a), 44, 46), acquired rights (Art. 23(1), (3) to (5)), new pharmacies (Art. 21(4)); procedure (Art. 51); proved: training below the minimum duration or hours never meets it, list I implies II implies III, the applicant chooses outside the exceptions, deadline bounds and extension caps; not modelled: specialist and general medical and dental training (Arts. 25 to 30, 35, Annex V 5.1.3), Chapter IIIa, profession-specific acquired rights, activities (Arts. 42, 45, 48, 49), Titles IV to VI (language, IMI, alerts) and the annexes"),
    "32014L0026": ("formalised", "Copyright/CollectiveManagement", "CRM Directive: CMO and IME scope Art. 2 and 3, rightholders' rights and withdrawal Art. 5, general assembly Art. 8, deductions and management fees Arts. 12, 14, 15, distribution and non-distributable amounts Art. 13, transparency report Art. 22, Title III multi-territorial licensing Arts. 24 and 27 to 32, ADR Art. 34(2)"),
    "32014L0040": ("partial", "Health/TobaccoProducts", "Tobacco Products Directive 2014/40/EU (consolidated 02014L0040-20231023, incl. Delegated Directive 2022/2100 on heated tobacco products): definitions and product categories (Art. 2), maximum emission levels of cigarettes for tar, nicotine and carbon monoxide (Art. 3(1)), reporting of ingredients and emissions with deadlines (Art. 5(1) to (3)), prohibition of characterising flavours, listed additives and flavoured components with the Art. 7(12) exemption and the 20 May 2020 deferral for products with 3 % or more of sales (Art. 7), combined health warnings covering 65 % of front and back, top-edge transitional exemption and minimum warning dimensions on cigarette packets (Art. 10(1)), optional exemption of other smoking products (Art. 11(1)), unit packet shape and minimum contents (Art. 14(1)), unique identifier and security feature with their 2019 and 2024 dates (Arts. 15, 16), ban on tobacco for oral use (Art. 17), cross-border distance sales (Art. 18), notification of novel tobacco products and electronic cigarettes six months before placing (Arts. 19(1), 20(2)), e-liquid volume and nicotine limits (Art. 20(3)), application date (Art. 29); not modelled: Art. 3(2) to (4), measurement methods (Art. 4), priority list of additives (Art. 6), general labelling provisions, general warnings, smokeless products and product presentation (Arts. 8, 9, 12, 13), opening and lid (Art. 14(2)), herbal products for smoking (Arts. 21, 22), Arts. 23 to 28 and the Annexes."),
    "32014L0041": ("partial", "CriminalProcedure/InvestigationOrder", "European Investigation Order: issuing authority and validation (Art. 2(c)), scope excluding joint investigation teams (Art. 3), types of proceedings (Art. 4), issuing conditions (Art. 6), recognition or return (Art. 9), recourse to a different measure and the measures always available (Art. 10), grounds for non-recognition with the Annex D exception to double criminality, tax offences and prior consultation (Art. 11), time limits (Art. 12(2) specific date, 30 days for the decision (extendable by 30) and 90 days for execution under Reg 1182/71, Art. 12), allocation of costs (Art. 21(1)), postponement (Art. 15), temporary transfer of persons in custody (Arts. 22 and 23), videoconference (Art. 24), banking information (Arts. 26 and 27), interception and the 96-hour objection of the notified State (Arts. 30 and 31), Annex D, transposition and entry into force (Arts. 34, 36, 38); not modelled: forms and transmission (Arts. 5, 7, 8), transfer of evidence, remedies, information duties and confidentiality (Arts. 13, 14, 16 to 19), cost sharing (Art. 21(2) and (3)), hearing by telephone, real-time and covert measures (Arts. 25, 28, 29), provisional measures (Art. 32), Arts. 33, 35, 37, the amendments of Directive 2023/2843, which apply only two years after an implementing act under Reg 2023/2844"),
    "32014L0049": ("partial", "Banking/DepositGuarantee", "Deposit Guarantee Schemes Directive 2014/49/EU (original text, applicable on 11 December 2026), with a date switch to the amendments of Directive (EU) 2026/804 applicable from 11 May 2028 (Art. 5 exclusions, Art. 6(2) temporary high balances, Art. 8 periods): notion of deposit (Art. 2(1)(3)), eligibility and exclusions with national options (Art. 5), coverage level EUR 100 000 and temporary high balances (Art. 6(1), (2), (5)), aggregation, joint accounts, interest and optional set-off (Art. 7), determination within five working days (Art. 3(2)), repayment within seven working days with the spent 20/15/10-day transition (Art. 8), target level 0.8 %, extension, reduced 0.5 % level, payment commitments, extraordinary contributions (Art. 10), replenishment after alternative measures (Art. 11(5)), loans between DGSs (Art. 12), risk-based contributions (Art. 13, risk weight as input), host payout and transfer of contributions (Arts. 4(5), 14), depositor information and Annex I (Art. 16), legacy coverage (Art. 19(4)); not modelled: official recognition and supervision (Art. 4 beyond 4(5)), use of funds (Art. 11(1) to (4), (6)), claims and subrogation (Art. 9), third-country branches (Art. 15), delegated acts and final provisions (Arts. 17 to 23), currency of repayment (Art. 6(4)), the other changes of Directive 2026/804."),
    "32014L0060": ("formalised", "Culture/ReturnOfObjects", "return of cultural objects: scope Arts. 1, 2, 14, 15, Art. 5 six-month check and IMI, Art. 6 documents, Art. 8 time limits (3, 30, 75 years, bilateral), Art. 8(2), return order Art. 9, compensation and burden of proof Art. 10, costs Arts. 11 and 12, reports Art. 17"),
    "32014L0065": ("partial", "Finance/MiFID", "MiFID II (Directive 2014/65/EU, consolidated 2026-06-06, incl. Directives 2021/338, 2024/790 and 2024/2811): exemptions (Art. 2(1)(a) to (p), ancillary commodity activity, Art. 2(4) elements), optional exemptions (Art. 3), Annex I services, ancillary services and instruments, authorisation (Arts. 5, 6, 7(3) six months, 15 initial capital under IFD Art. 9 as a parameter), client categories (Art. 4(1)(10)-(11), Annex II per se and on request with two of three criteria, Art. 30 eligible counterparties), suitability, appropriateness and execution-only (Art. 25(2)-(4)), inducements (Art. 24(7)-(9)), position limits (Art. 57(1), (5): 300 000 lots), passporting (Arts. 34, 35); not modelled: organisational requirements (Arts. 16-23), best execution (Art. 27), trading venues (Title III), position reporting (Art. 58), supervision and sanctions (Title VI), research regime (Art. 24(3a)-(3e), (9a)); Retail Investment Strategy not in the version used"),
    "32016L0343": ("formalised", "CriminalProcedure/PresumptionOfInnocence", "presumption of innocence and right to be present: scope Arts. 1, 2, presumption Art. 3, public references to guilt Art. 4, restraint Art. 5, burden of proof Art. 6, silence and cooperation Art. 7, trial in absence Art. 8, new trial Art. 9, remedies Art. 10, dates Arts. 11, 12, 14, 15, addressees Art. 16 (Denmark, Ireland); proved: silence never evidence, doubt benefits the suspect, absence without Art. 8(2) conditions gives a new trial, cooperation benefit allowed, non-vacuity; left out: Art. 13 non-regression, national admissibility rules"),
    "32016L0680": ("partial", "GDPR/LawEnforcement", "Law Enforcement Directive: scope and regime choice against the GDPR and Reg 2018/1725 (Arts. 1(1), 2, 3(7), 9(1) and (2)), principles and further processing (Art. 4(1) and (2)), storage time limits (Art. 5), categories of data subjects (Art. 6), lawfulness without any consent ground (Art. 8), special categories with strict necessity, safeguards and a ground, read with C-205/21 (Art. 10), automated decisions (Art. 11), rights with fee or refusal, restrictions on the grounds of Arts. 13(3), 15(1) and 16(4), indirect exercise through the supervisory authority and national law for case files (Arts. 12 to 18), erasure or restriction (Art. 16(2) and (3)), logging (Art. 25) with the 2023 and 2026 deadlines (Art. 63), breach notification within the GDPR's 72 hours and communication with the Art. 31(5) restriction (Arts. 30 and 31), DPO with the court exemption (Art. 32(1)), transfers by adequacy, safeguards or derogation and direct transfers to non-competent recipients (Arts. 35 to 39), entry into force (Art. 64); not modelled: data quality (Art. 7), content of information and access replies, controller and processor duties (Arts. 19 to 24, 26 to 29, 33, 34), adequacy assessment, international cooperation, supervisory authorities, remedies and penalties (Arts. 36(2) to 62)"),
    "32006L0112": ("partial", "Tax/VAT/", "definitions, place of supply, OSS, rates, SME scheme"),
    "32011L0016": ("partial", "Tax/DAC/", "DAC6, DAC7 and DAC8 reporting only"),
    "32011L0061": ("partial", "Finance/AIFMD", "Alternative Investment Fund Managers Directive 2011/61/EU as amended by Directive (EU) 2024/927 (consolidated 16 April 2026): exclusions and sub-threshold registration regime (Arts. 2, 3), authorisation conditions and 3+3 month decision (Art. 8), initial capital, additional own funds capped at EUR 10 million, guarantee, professional liability (Art. 9), loan-originating AIFs (Art. 4(1)(as), (at)): 20 % single-borrower limit with ramp-up and suspension, 175 %/300 % leverage limits, prohibited borrowers, 5 % risk retention (Art. 15), closed-ended structure and liquidity management tools (Art. 16(2a), (2b)), grandfathering (Art. 61(6)), delegation (Art. 20), depositary eligibility, location, cross-border derogation and liability (Art. 21), leverage measures notice (Art. 25(4)), control of non-listed companies: scope, 10/20/30/50/75 % notifications within 10 working days, 24-month asset stripping rules (Arts. 26, 27, 30), marketing in home Member State and passport deadlines (Arts. 31(3), 32); not modelled: organisational and conduct rules (Arts. 10 to 14, 17 to 19), valuation, transparency and reporting (Arts. 19, 22 to 24), Arts. 28 and 29, third-country regime (Arts. 34 to 42), retail marketing, supervision and ESMA (Arts. 43 to 60), annexes."),
    "32021R2115": ("partial", "Agriculture/CAP/", "direct payments and conditionality"),
    "32021R2116": ("partial", "Agriculture/CAP/Conditionality", "conditionality controls and penalties (Arts. 83 to 86)"),
    "32013R1308": ("partial", "Agriculture/CMO/", "intervention, Art. 78 and Annex VII, contracts, exceptional measures"),
    "32021R0817": ("formalised", "Programmes/Erasmus", "Erasmus+ 2021-2027: programme period and transition (Arts. 1, 35 to 37), envelope and additional allocation, indicative distribution with minima and pro rata split (Art. 17), cumulative financing and Seal of Excellence (Art. 32), associated and non-associated countries (Arts. 19 to 21), key actions and Jean Monnet (Arts. 3 to 14), young people and capacity presumption, evaluation and management deadlines (Arts. 15, 24, 26, 28, 33)"),
    "32013R1380": ("partial", "Fisheries/", "landing obligation and fishing opportunities (Arts. 15 to 17)"),
    "32014L0017": ("partial", "Consumer/MortgageCredit", "Mortgage Credit Directive: scope and exclusions with the Member State options (Arts. 3, 4(23), 4(28), 43(1)); ESIS with a binding offer and the reflection or withdrawal period of at least seven days with the 10-day acceptance bar, dated with Reg. 1182/71 (Art. 14(3), (6), (11)); APRC equation of Annex I solved exactly on rational per-period factors by bisection with rounding to one decimal place, and the Annex I part II assumptions (Art. 17); creditworthiness assessment (Art. 18); foreign currency loans, conversion and the 20 % warning (Art. 23); variable rate indexes (Art. 24); early repayment with compensation capped by the creditor's loss (Art. 25); arrears, forbearance and foreclosure (Art. 28). Not modelled: advertising and general information (Arts. 10 to 13), conduct, knowledge and remuneration (Arts. 7 to 9), tying (Art. 12), adequate explanations and advice (Arts. 16, 22), property valuation (Art. 19), disclosure and verification (Art. 20), databases (Art. 21), information on changes (Arts. 27, 27a), assignment (Art. 28a), credit intermediaries (Arts. 29 to 37), penalties and complaints (Arts. 38, 39), Annex II ESIS content, intervals combining periods and days."),
    "32009R1224": ("partial", "Fisheries/Control, Quotas", "logbook tolerance, point system, quota deductions"),
    "32009R0987": ("partial", "Social/SocialSecurity", "posting and unemployment implementing rules"),
    "32009R1072": ("partial", "Transport/RoadHaulage", "Consolidated version 02009R1072-20220221 (with Reg 2020/1055). Scope and exemptions, including the 3.5 t / 2.5 t switch on 21 May 2022 and own-account carriage (Art. 1(1), (2), (4), (5)); international carriage and cabotage definitions (Art. 2(2), (6)); Community licence and driver attestation, periods of up to 10 and 5 years, the 20 % yearly checks, refusal and withdrawal (Arts. 3 to 7); cabotage: three operations within 7 days, one operation per other Member State within 3 days of unladen entry, the four-day cooling-off, evidence, cabotage by exempt and own-account carriage (Art. 8); host-State rules and weight limits (Art. 9); safeguard time limits and the combined transport derogation (Art. 10); concerted checks (Art. 10a(3)); 6-week communications (Arts. 12(3), 13(1)); register retention (Art. 14); delegation (Art. 14b); reporting dates (Art. 17); entry into force and application (Art. 19). Proved: at most three operations, 7-day bound, four-day cooling-off, monotonicity under Art. 10(7), counterexamples and a non-vacuity witness. Not modelled: Annexes I to III, Art. 1(3), mutual assistance (Art. 11), the content of penalties (Arts. 12, 13(2), 14a, 16), national enforcement strategies, repeals (Art. 18)."),
    "32009R1071": ("partial", "Transport/RoadOperators", "Admission to the occupation of road transport operator, as amended by Reg 2020/1055: scope and the light-vehicle phase-in of 21 May 2022 (Arts. 1, 23), the four requirements and authorisation (Arts. 3, 11(1)), internal and external transport managers with the four-undertaking and 50-vehicle ceiling (Art. 4), establishment (Art. 5, with the eight-week return rule of Art. 5(1)(b) annulled by the judgment of 4 October 2024 in Joined Cases C-541/20 to C-555/20, operative points 2, 5, 7, 9, 11, 12 and 14), good repute and the Annex IV most serious infringements (Art. 6), financial standing EUR 9 000 / 5 000 / 900 and EUR 1 800 / 900 for light hauliers (Art. 7), professional competence and the Art. 9 exemptions (Arts. 8, 9, Annex I subjects), time limits (Arts. 11(3), 11(5), 13(1), 16, 18(5) to (7), 19(4)), unfitness and rehabilitation (Art. 14), entry into force and application (Art. 30). Not modelled: outermost regions, national good repute conditions, Art. 6(2a) implementing acts, Art. 7(1a) and (3), examination rules (Annex I Part II), certificates (Annexes II, III), Arts. 10, 12, 15, 17, 20 to 22, 24a to 29."),
    "32009R1107": ("partial", "Chemicals/PlantProtectionProducts", "Plant protection products: approval of active substances with the Annex II cut-off criteria (mutagen, carcinogen and reprotoxic 1A/1B, endocrine disruptors, POP, PBT, vPvB) and the Art. 4(7) derogation, candidates for substitution (Art. 24), low-risk (Art. 22) and basic substances (Art. 23), approval periods (Arts. 5 and 14), procedure time limits (Arts. 9 to 13), Annex I zones, zonal and mutual recognition time limits (Arts. 37 and 40 to 42), low-risk products (Art. 47), comparative assessment (Art. 50), parallel trade (Art. 52), emergency authorisations (Art. 53), data protection (Art. 59), with C-616/17; not modelled: dossiers and confidentiality (Arts. 7, 8, 10, 16 and 63 as amended by 2019/1381), safeners, synergists and co-formulants, withdrawal, adjuvants, minor uses, data sharing, labelling, controls and penalties (Chapters VII to X)"),
    "32022R2065": ("partial", "Digital/DSA", "VLOP and VLOSE threshold, exemptions, fee, fines"),
    "32000L0031": ("formalised", "Digital/ECommerce", "e-Commerce Directive as amended by the DSA: scope and Art. 1(5) exclusions, definitions (information society service, established provider, consumer, commercial communication, coordinated field), Art. 3 home-State control, freedom to provide services and Annex fields, Art. 3(4) derogation conditions with prior request and notification, court-proceedings carve-out, Art. 3(5) urgency and Art. 3(6) examination (eDate, C-390/18, C-376/22), no prior authorisation, general information and prices, commercial communications, unsolicited e-mail, regulated professions, electronic contracts Arts. 9 to 11 with non-consumer and individual e-mail exceptions, deleted Arts. 12 to 15 as the regime before 17 February 2024 against DSA Arts. 4 to 8 with a date switch, implementation checklist Arts. 17 to 20, dates of Arts. 21 to 23; proved: Art. 3(4) necessary and sufficient, urgency never waives Art. 3(4)(a), Annex and non-field measures outside Art. 3(2), Art. 11 exceptions only for non-consumers or e-mail, DSA keeps every Directive exemption except Art. 6(3), counterexamples; left out: codes of conduct Art. 16 and the Art. 21(2) report content"),
    "32000L0043": ("partial", "Social/RaceEquality", "Race Equality Directive as amended by Directive 2024/1499: direct and indirect discrimination with objective justification, harassment and instruction (Art. 2), scope and the nationality exclusion (Art. 3), occupational requirements (Art. 4), burden of proof (Art. 8), entry into force and transposition (Arts. 16 and 18), with Feryn (C-54/07), CHEZ (C-83/14) and Jyske Finans (C-668/15); positive action (Art. 5), standing (Arts. 6(1) and 7), victimisation (Art. 9) and sanctions (Art. 15) as Boolean inputs; Art. 13 deleted from 19 June 2026, only the switch to Directive 2024/1499 is modelled; not modelled: Arts. 6(2), 7(3), 8(2), 10 to 12, 14, 17 and 19"),
    "32024R0900": ("formalised", "Digital/PoliticalAdvertising", "political advertising: definition and exclusions Arts. 1(2), 1(3), 3(2), political actors Art. 3(4), Art. 5 non-discrimination and three-month sponsor rule, declarations, record keeping and 7-year retention, labels and transparency notices Arts. 11 and 12, European repository Art. 13, Arts. 14 to 17 with deadlines, targeting Art. 18, legal representative, cross-border deadlines Art. 23, sanctions Art. 25, timeline"),
    "32002L0058": ("formalised", "Digital/EPrivacy", "ePrivacy Directive as amended by 2009/136: scope Arts. 1(3) and 3, security and personal data breach notification Art. 4 with the 24 hours and three-day second notification of Reg 611/2013, confidentiality Art. 5(1) and (2), terminal equipment Art. 5(3) with the Planet49 consent criteria, traffic data Art. 6 (erase or anonymise, billing challenge period, withdrawable marketing consent), non-itemised bills Art. 7(1), line identification Arts. 8 and 10, call forwarding Art. 11, location data Art. 9, directories Arts. 12 and 16, unsolicited communications Art. 13 (opt-in, soft opt-in, national choice, concealed sender, legal persons), restrictions Art. 15(1) with the La Quadrature du Net limits on retention, dates Arts. 15a(1), 17, 19, 20; proves every breach notified (unlike GDPR), no cookie without consent unless exempt, soft opt-in only for customers and email, retention beyond billing needs consent or Art. 15; left out: Arts. 7(2), 14, 14a, 15(1b) to (3), 15a(2) to (4), 18, 21, notification content"),
    "32022R2554": ("partial", "Digital/DORA", "major ICT incidents: classification and reporting"),
    "32025R2518": ("partial", "GDPR/OneStopShop", "procedural deadlines in cross-border cases"),
    "32011R0182": ("formalised", "Institutions/Comitology", "advisory, examination and appeal committee procedures, Arts. 7, 8, 11, time limits"),
    "32011L0092": ("partial", "Environment/EIA", "Environmental impact assessment: Annex I and II headings and Annex I thresholds, original and amended screening, assessment information, coordination, consultations, decision and review, exemption eligibility and reporting, monitoring, transitional dates, authority objectivity, confidentiality, penalties, final provisions and Annex VI correlations; omits detailed national implementation and some amended procedural duties"),
    "31992L0043": ("formalised", "Environment/Natura2000, Species", "Natura 2000 sites, Art. 6(3) and (4), Arts. 12, 14, 16 and 17, annex listings for eight species, wolf amendment 2025/1237"),
    "32009L0147": ("partial", "Environment/Birds", "SPA trigger (Art. 4), general protection and derogations (Arts. 5 and 9)"),
    "32009R0004": ("partial", "CivilJustice/Maintenance", "Scope and territorial position of Denmark, Ireland and the United Kingdom (Arts. 1, 15, 16); jurisdiction: general heads, choice of court excluded for children under 18, Lugano choice, appearance, subsidiary jurisdiction and forum necessitatis (Arts. 3 to 7); limit on proceedings (Art. 8); lis pendens and related actions (Arts. 9, 12, 13); applicable law through the 2007 Hague Protocol (Art. 15: Protocol Arts. 3 to 8, 11 and 14); recognition and enforcement without exequatur for Protocol States (Art. 17), refusal and suspension (Art. 21), the exequatur route with grounds of refusal, declaration and appeal periods of 30 or 45 days (Arts. 23, 24, 26, 30, 32(5), 34(2)); legal aid (Arts. 44(5), 46, 47); application in time (Arts. 75, 76). Not modelled: definitions, examination of jurisdiction and admissibility, provisional measures, review under Art. 19, documents and translations, court settlements and authentic instruments (Art. 48), Central Authorities (Chapter VII), public bodies, final provisions and annexes."),
    "32008L0098": ("partial", "Environment/Waste", "Waste Framework Directive as amended by 2018/851 and 2025/1892: scope and exclusions (Art. 2), waste definition (Art. 3(1), C-129/96, C-9/00), hazardous waste via Annex III with the HP 4, 7, 8, 10, 11 and 14 concentration rules and Art. 7 reclassification without dilution, waste hierarchy with life-cycle departures (Art. 4), by-products and end-of-waste with all four conditions and the criteria levels (Arts. 5 and 6, C-60/18), EPR minimum requirements and cost-share floors (Arts. 8 and 8a), textile EPR producers, dates and micro-enterprises (Arts. 3(4b), 22a, 22b, 22d, 41), prevention and food waste targets (Arts. 9, 9a, 29), municipal, household and construction targets with postponement and interim floors (Art. 11), calculation rules (Art. 11a), separate collection with Art. 10(3) derogations (Arts. 11, 20, 22), polluter pays (Art. 14), mixing ban (Arts. 18, 20(2)), permits, exemptions and registration (Arts. 23 to 26), records and reporting deadlines (Arts. 35, 37), final provisions; proves monotonicity of the required rate, cumulative conditions, Tallinna Vesi, mixing only by permit and a lawful departure from the hierarchy; omits waste oils (Art. 21), the textile PRO rules (Art. 22c), plans and programmes (Arts. 28 to 33), inspections and penalties"),
    "31995R2988": ("formalised", "Budget/FinancialInterests", "protection of the financial interests (never amended; corrigendum of 1998 to Art. 7): definition of an irregularity (Art. 1(2)), legal basis prior to the irregularity and less severe penalty (Art. 2(2), C-295/02, C-367/09), limitation in proceedings: four years or a sectoral period of at least three, start on the later of the conduct and the prejudice or when a continuous or repeated irregularity ceases, repeated irregularities less than four years apart, interruption by a notified and precise act of the competent authority, absolute limit of twice the period not interrupted, suspension under Art. 6(1) with both readings of the exception, multiannual programmes (Art. 3(1), C-279/05, C-278/07, C-52/14, C-59/14, C-584/15, C-436/15), three years to implement a penalty decision (Art. 3(2)), longer national periods and the 30-year bar (Art. 3(3), C-201/10, C-465/10), measures limited to the advantage plus interest, artificial conditions (Art. 4), penalties and fault (Art. 5), criminal proceedings (Art. 6), persons concerned (Art. 7), Commission checks (Art. 9), Reg 2185/96 (Art. 10), entry into force 26.12.1995 (Art. 11); not Art. 8"),
    "31996L0009": ("partial", "Copyright/Databases", "Database Directive 96/9/EC (consolidated 2019, Arts. 6(2)(b) and 9(b) as amended by Directive 2019/790): database definition and exclusion of computer programs (Art. 1), copyright by originality only (Art. 3), authorship (Art. 4), restricted acts and exhaustion (Art. 5), lawful-user and optional exceptions with the Art. 6(3) test (Art. 6), sui generis right with substantial investment, substantial parts and repeated systematic takings, read with BHB (C-203/02) and CV-Online (C-762/19) (Art. 7), lawful users (Art. 8), optional exceptions (Art. 9), 15-year term, restart on making available and on substantial new investment (Art. 10), beneficiaries (Art. 11), transition to 2013 (Art. 14), void clauses (Art. 15), and the Data Act Art. 43 exclusion for connected product data from 12 September 2025; not modelled: Art. 4(2) collective works, Art. 7(3) transfer, Arts. 12 and 13, reports (Art. 16(3)), and the text and data mining exceptions, which sit in Directive 2019/790"),
    "31996L0067": ("partial", "Aviation/GroundHandling", "Groundhandling Directive 96/67/EC (consolidated 20.05.2024): phased scope by traffic thresholds and dates with the freight-only and Gibraltar carve-outs (Art. 1), self-handling and group companies (Art. 2(f)), Airport Users' Committee deadline (Art. 5), third-party handling, the four restrictable categories, at least two suppliers and an independent one from 2001 against users above 25 % (Art. 6), self-handling reserved to at least two users (Art. 7), centralised infrastructures (Art. 8), Art. 9 exemptions with notification, Commission deadline and durations of three years or two plus two, selection by tender for at most seven years and the selector rule (Art. 11), island airports (Art. 12), approval (Art. 14), installation fees with C-363/01 and C-386/03 (Arts. 16, 18), reciprocity (Art. 20), appealable decisions (Art. 21), transposition and entry into force (Arts. 23, 24), Annex categories; not modelled: managing body (Art. 3), separation of accounts (Art. 4), Advisory Committee (Art. 10), consultations (Art. 13), rules of conduct (Art. 15), Arts. 17, 19, 22, 25."),
    "31996R2185": ("partial", "Budget/OnTheSpotChecks", "Council Regulation (Euratom, EC) No 2185/96 on on-the-spot checks and inspections by the Commission: scope as the additional provisions under Art. 10 of Regulation 2988/95, reusing its irregularity (Art. 1); the three grounds (Art. 2); no parallel sectoral check on the same facts and account taken of national inspections (Art. 3); notice in good time of object, purpose and legal basis, joint checks (Art. 4); suspected operators within Art. 7 of Regulation 2988/95 and other operators where strictly necessary, business areas open to access (Art. 5); written authorisation and subject-matter document, observers with the agreement of the Member State (Art. 6); access under the same conditions as national inspectors, the eight listed objects, precautionary measures (Art. 7); professional secrecy, need to know and purpose limitation, reporting of facts and results, admissibility of reports and countersignature of joint reports, data protection (Art. 8); national assistance against resistance (Art. 9); entry into force and application from 1 January 1997 (Art. 10). Theorems: no check without an Art. 2 ground, notice, authorisation or before 1997, no parallel sectoral check, access never broader than national inspectors', monotonicity, counterexamples and a non-vacuity witness. Not modelled: content of national procedural, secrecy and precautionary rules, Directive 95/46 (Boolean input)."),
    "32013R0216": ("formalised", "Institutions/OfficialJournal", "electronic OJ, all 5 articles as amended by 2018/2056 and 2024/741: authentic edition (Arts. 1, 3 old and new, Art. 3(3) transition), Art. 2(1) three wordings, Art. 2(2) to (4) removal with notice, Art. 4, Art. 5; act-by-act citations, Art. 297 TFEU entry into force, Racke, Skoma-Lux"),
    "32001R1049": ("formalised", "Institutions/AccessToDocuments", "beneficiaries, exceptions (Art. 4, with Aarhus Art. 6(1) and case law), partial access, 30 years, time limits and silence (Arts. 7, 8), sensitive documents"),
    "31958R0001": ("formalised", "Institutions/Languages", "all 8 articles: Art. 1 official languages by date (24 on 11 December 2026, monotone), Art. 2 choice of language and reply in the same language, Art. 3 language of the State, Arts. 4 and 5 all official languages with the Irish derogation of 920/2005, 1257/2010 and 2015/2264 (Annex timetable, ended 1 January 2022), Arts. 6 and 7 rules of procedure as parameters, Art. 8 national choice; accession dates taken from the Treaties, not from the text"),
    "31983R0354": ("formalised", "Institutions/HistoricalArchives", "historical archives as amended by 1700/2003 and 2015/496: institutions covered, 30-year rule, Art. 1(3) to (5), Art. 2 surviving exceptions (privacy with 2018/1725, commercial interests with prior information and public interest, sensitive documents), Art. 3 Euratom classification, Art. 5 reviews, Arts. 6 and 7, Art. 8 and Annex deposit at the EUI, Art. 8(10) contributions"),
    "32014R0806": ("formalised", "Banking/", "resolution conditions, FOLTF, tools, bail-in waterfall, NCWO, Fund 8 % / 5 %, MREL levels, SRF target; also as amended by 2026/808"),
    "32014L0059": ("partial", "Banking/Waterfall", "creditor hierarchy (Arts. 48, 108, also as amended by 2026/806)"),
    "32013R0575": ("partial", "Banking/Prudential", "own funds ratios Art. 92, output floor and phase-in Art. 465, leverage and G-SII leverage buffer, large exposures Arts. 392 and 395, LCR and NSFR thresholds, FRTB dates; risk weights not modelled"),
    "32013R0883": ("partial", "Budget/OLAF", "OLAF investigations as amended by Regs 2016/2030 and 2020/2223: mandate, financial interests, irregularity via Reg 2988/95 and members of an institution (Arts. 1, 2), on-the-spot checks on written authorisation, resistance, private devices (Arts. 3, 4, 7(2)), opening on sufficient suspicion by the Director-General with the two-month deemed refusal on requests and no parallel institution inquiry (Art. 5), reports to the Supervisory Committee 12 months after opening and every six months (Art. 7(8)), interview notice of 10 working days for a person concerned, 24 hours for a witness or on urgency, on-the-spot statements excluded, opportunity to comment before conclusions naming a person (Art. 9), Controller of procedural guarantees and complaints: one month to lodge, 10 and 15 working days, two-month recommendation plus 15 days, deemed dismissal (Arts. 9a, 9b), access to the report and secrecy (Art. 10), report contents, admissibility, closure notice within 10 working days (Art. 11), reporting to the EPPO, preliminary evaluation, non-duplication, support and complementary investigations with objections, default EPPO reply limits (Arts. 12c to 12g), Supervisory Committee and Director-General terms (Arts. 15, 17), entry into force 1.10.2013 (Arts. 20, 21); not modelled: Art. 6 (databases), Art. 8 (duty to inform), Art. 12 (exchange of information), Arts. 12a, 12b (coordination services and activities), Arts. 13, 14 (Eurojust, Europol, third countries), Arts. 16, 18, 19, and Art. 9(5) (languages)"),
    "32013L0036": ("partial", "Banking/Buffers", "combined buffer requirement Arts. 128 to 140, buffer procedures, MDA and L-MDA Arts. 141 to 141b, P2R composition Art. 104a(4)"),
    "32013L0048": ("partial", "CriminalProcedure/AccessToLawyer", "Access to a lawyer Directive 2013/48/EU: scope and the minor-offence carve-out (Art. 2), start of access as the earliest of the Art. 3(2) triggers and content of the right (Art. 3), confidentiality (Art. 4), third person informed with the rules for children (Art. 5), communication with third persons (Art. 6), consular authorities (Art. 7), temporary derogations under Arts. 3(5), 3(6) and 5(3) with the Art. 8 conditions, waiver and its revocation (Art. 9), EAW proceedings (Art. 10), remedies (Art. 12), vulnerable persons (Art. 13), dates (Arts. 15 to 17) and the Irish and Danish non-participation; not modelled: Art. 1, legal aid (Art. 11), non-regression (Art. 14), national procedures."),
    "31987R2658": ("partial", "Customs/Nomenclature, GIR, Duty, CN2027", "code structure (Art. 3), annual CN (Art. 12), GIR 1 to 6, duty rules of Annex I Part One, CN 2027 excerpt"),
    "32013R0952": ("partial", "Customs/UCC", "BTI validity (Arts. 33, 34), customs value (Arts. 70 to 74), customs debt on release (Arts. 77, 85)"),
    "32013R1024": ("partial", "Banking/SSM", "SSM Regulation (unamended): scope and participating Member States (Arts. 1, 2(1)), the nine tasks conferred exclusively on the ECB (Art. 4), macroprudential notices and objections (Art. 5), significance criteria with the EUR 30 billion, 20 % of GDP and EUR 5 billion thresholds, domestic relevance, cross-border, EFSF/ESM and three-most-significant rules and the particular-circumstances proviso, ECB take-over and task allocation to NCAs (Art. 6), close cooperation deadlines (Art. 7), authorisation with the ten working day objection period and withdrawal (Art. 14), qualifying holdings (Art. 15), triggers and powers (Art. 16, partly), penalty caps of twice the profits or 10 % of turnover (Art. 18), Administrative Board of Review (Art. 24), separation and Supervisory Board voting and non-objection (Arts. 25 and 26, partly), review and transitional dates (Arts. 32 to 34); not modelled: Arts. 3, 8 to 13, 17, 19 to 23 and 27 to 31, Art. 26(7) qualified majority, the ECB framework Regulation 468/2014"),
    "32009R1186": ("partial", "Customs/LowValue", "negligible-value relief (Arts. 23, 24), deleted by 2026/382 and replaced by the EUR 3 duty"),
    "32009R1223": ("partial", "Health/Cosmetics", "Cosmetic Products Regulation 1223/2009: definitions of cosmetic product, nanomaterial and serious undesirable effect (Art. 2), safety as input (Art. 3), responsible person (Art. 4), safety assessment (Art. 10), product information file kept ten years after the last batch (Art. 11), CPNP notification (Art. 13(1)), Annex II to VI restrictions with annex mechanics (product type, maximum concentration, nano form, formaldehyde warning) (Art. 14), CMR 1A/1B and category 2 rules reusing the CLP categories (Art. 15), nanomaterial notification six months before placing (Art. 16(3)), traces (Art. 17), animal testing marketing ban with C-592/14 (Art. 18), durability date or PAO, nominal content and ingredient list order (Art. 19), serious undesirable effects (Art. 23), application dates (Art. 40). Not modelled: the substance lists of Annexes II to VI and VIII, Annex I, Arts. 6 to 9, 12, 20 to 22, 24 to 39."),
    "32026R2108": ("partial", "Customs/LowValue, UCC", "Union handling fee (Art. 20) and application dates"),
    "32014R0269": ("formalised", "Sanctions/", "asset freeze Art. 2 with ownership and control (Art. 1(i), (j), aggregation and chains per Commission FAQ), listing criteria Art. 3, derogations and exemptions Arts. 2a, 4 to 7, reporting Arts. 8 and 9(2), circumvention Art. 9, liability Art. 10, review and duration to 22.9.2029, scope Art. 17"),
    "32014L0024": ("formalised", "Procurement/", "thresholds 2026-2027 (Art. 4, Del. Reg. 2025/2152), estimated value and lots (Art. 5), in-house and cooperation (Art. 12), time limits (Arts. 27 to 31, 47, 53), exclusion and self-cleaning (Art. 57), award and abnormally low tenders (Arts. 67, 69), modifications (Art. 72)"),
    "31989L0665": ("formalised", "Procurement/Remedies", "Remedies Directive as amended by 2007/66 and 2014/23: scope and standing (Art. 1), review powers and automatic suspension (Arts. 1(5), 2), standstill with the 10/15/10-from-receipt pattern and concerned tenderers (Art. 2a), derogations (Art. 2b), review time limits (Art. 2c, C-406/08 Uniplex), ineffectiveness grounds, overriding reasons, VEAT and call-off exceptions (Art. 2d), alternative penalties (Art. 2e), ineffectiveness time limits with the six-month long-stop (Art. 2f), corrective mechanism (Art. 3), VEAT notice and final provisions (Arts. 3a to 6). Proved: the standstill never ends before 10 days, conclusion inside it without a derogation makes the contract ineffective under Art. 2d(1)(b), the C-81/98 Alcatel review window, VEAT and long-stop properties; counterexamples: post ends later, a VEAT notice saves a direct award. Left out: Arts. 1(2), 1(4), 2(2), 2(4), 2(6), 2(8) and 4(1) (docstring only); legal assessments (prior publication required, substantive infringement, effect on chances, overriding reasons) are inputs; national periods longer than the minima; whether Art. 3(4) of 1182/71 extends the calendar-day periods is a transposition parameter"),
    "32014L0023": ("partial", "Procurement/Concessions", "concessions: definition and operating risk (Art. 5(1), WAZV Gotha C-206/08, Promoimpresa C-458/14), threshold 2026-2027 (Art. 8(1), Del. Reg. 2025/2151) and its revision (Art. 9), value, 20 % award overrun, lots and no splitting (Art. 8), exclusions (Arts. 10 to 14, 16, 17 with the in-house and cooperation tests), duration and recoupment (Art. 18), social services (Art. 19), reserved and R&D concessions (Arts. 24, 25), notices (Arts. 31, 32), time limits (Art. 39), award conditions and criteria (Arts. 37, 41), exclusion of operators (Art. 38, in part), subcontracting (Art. 42, in part), modification with a per-modification 50 % cap and a cumulative 10 % de minimis (Art. 43), termination (Art. 44), remedies by reference (Arts. 46, 47); proves floors, caps and counterexamples; not modelled: mixed contracts (Arts. 20 to 23), principles and communication (Arts. 26 to 30, 35), technical requirements (Art. 36), selection criteria (Art. 38(1) to (3)), notice contents (Annexes)"),
    "32014L0025": ("partial", "Procurement/Utilities, UtilitiesTests", "utilities: contracting entities and dominant influence presumption (Art. 4), relevant activities with the 20 % and 30 % supply carve-outs (Arts. 7 to 14), contracts only for the relevant activity (Arts. 1, 19; C-393/06 Aigner), mixed contracts and main activity (Arts. 5, 6), thresholds 2026-2027 (Art. 15, Del. Reg. 2025/2150) and value (Art. 16), exclusions (Arts. 18 to 24, 28, 32), affiliated undertakings with the 80 % three-year turnover test (Art. 29) and joint ventures (Art. 30), exposure to competition with the Annex IV working-day periods and tacit exemption (Arts. 34, 35), free choice of procedures and PIN (Arts. 44, 50, 67), time limits (Arts. 45 to 47, 73), modifications without the 50 % cap (Art. 89); proved: 80 % exclusion (at least 80 %, against more than 80 % in Art. 28), 10-day tender floor absent agreement with an agreed 7-day counterexample, 15-day open floor, Art. 35(3)(b) silence, contracting entity only for its relevant activity, utility thresholds never below 2014/24; not modelled: selection and qualification, award, techniques, social services, design contests, defence"),
    "32002R0178": ("partial", "Food/GeneralFoodLaw", "definition of food and food business (Arts. 2, 3), precautionary principle (Art. 7), food safety and batch presumption (Art. 14), traceability (Art. 18), withdrawal and recall (Art. 19), RASFF (Art. 50); EFSA (Chapter III) not modelled"),
    "32011R1169": ("formalised", "Food/FoodInformation", "mandatory particulars and omissions (Arts. 9, 16), x-height (Art. 13), allergens (Art. 21, Annex II), QUID (Art. 22, Annex VIII), net quantity (Art. 23, Annex IX), date marking (Art. 24, Annex X), nutrition declaration and exemptions (Arts. 30 to 32, Annexes V, XIII, XIV)"),
    "32001L0083": ("partial", "Health/", "MA validity and renewal (Art. 24), sunset clause, generics and data and market protection (Art. 10(1)); repealed from 24 December 2028 by Dir 2026/2649"),
    "32004R0726": ("partial", "Health/", "centralised scope (Art. 3, Annex), CHMP and Commission time limits (Arts. 6, 9, 10), validity and sunset (Art. 14), data protection (Art. 14(11))"),
    "32000R0141": ("partial", "Health/Orphan", "orphan market exclusivity (Art. 8)"),
    "32000R1760": ("partial", "Agriculture/BovineIdentification", "Beef labelling (Title II and Title III; Title I on identification and registration deleted by Reg 2016/429 from 21 April 2021): definitions and CN scope (Art. 12), compulsory labelling with reference number, slaughterhouse and cutting hall, birth, rearing and slaughter, 'Origin: X' only where born, raised and slaughtered in X (Art. 13), minced beef derogation (Art. 14), third-country beef 'Origin: non-EU' (Art. 15), voluntary information (Art. 15a), penalties and market measures (Art. 22), competent authorities (Art. 22a), delegation periods and objection (Art. 22b), committee procedure (Art. 23), reports (Art. 23a), entry into force and application (Art. 25); not modelled: group size and simplified presentation rules in Commission acts under Art. 13(6), delegated acts under Arts. 14 and 15a, Art. 24 (repeal of Reg 820/97)"),
    "32001L0018": ("partial", "Environment/GMO", "GMO definition and Annex I B exclusions with mutagenesis limited to conventional techniques (C-528/16, C-688/21) (Arts. 2 and 3); Part B response within 90 days with clock-stops and the 30-day consultation cap, summary to the Commission (Arts. 6 and 11); Part C assessment report, 60-day objections, 105-day agreement, outcomes and committee procedure (Arts. 13 to 15 and 18); first consent of at most ten years with the seeds and forest material rules, renewal (Arts. 15(4) and 17); monitoring deadlines (Art. 20); 0.9 % labelling threshold for direct processing (Art. 21(3)); free circulation and safeguard clause (Arts. 22 and 23); cultivation opt-out with the 45-day demand, single 15-day extension, grounds and 75-day standstill (Art. 26b); dates (Arts. 34, 36 and 37); category 1 NGT exclusion of Reg 2026/1388 dated 17 July 2028. Not modelled: notification contents, differentiated procedures (Arts. 7 and 16), information to the public beyond the 30-day comment period and confidentiality (Arts. 9 and 25), coexistence (Art. 26a), transitional opt-out (Art. 26c), committees and delegated acts, Annexes II to VIII."),
    "32006R1901": ("partial", "Health/Orphan, SPC", "paediatric rewards (Arts. 36, 37)"),
    "32009R0469": ("partial", "Health/SPC", "SPC duration (Art. 13) with C-125/10 and C-471/14"),
    "32026R2648": ("partial", "Health/", "new centralised scope (Art. 3, Annex I), time limits (Arts. 7, 13, 14), validity (Art. 18), vouchers (Arts. 41 to 44), orphan exclusivity (Arts. 73, 74), transitional rules (Arts. 186, 187)"),
    "32026L2649": ("partial", "Health/", "validity (Art. 49), data and market protection (Arts. 83 to 85), paediatric SPC extension (Art. 88), transition (Arts. 221, 222)"),
    "32003L0087": ("formalised", "Climate/Cap, Compliance, FreeAllocation, MSR, ETS2", "cap and linear reduction factor (Art. 9), surrender and excess emissions penalty (Arts. 12, 16, Billerud, Nordzucker), maritime phase-in (Arts. 3ga, 3gb), free allocation with CBAM factor and conditionality (Art. 10a), ETS2 postponement, cap and price measures (Arts. 30c, 30e, 30h, 30k, Reg 2026/667), with the MSR Decision 2015/1814 as amended by 2026/2402"),
    "32023R0956": ("formalised", "Climate/CBAM", "de minimis 50 t (Art. 2a, Reg 2025/2083), certificates after free allocation adjustment and foreign carbon price (Arts. 6, 9, 22, 31, Regs 2025/2620 and 2026/2498), quarterly holding, deadlines, penalties (Art. 26)"),
    # Commission acts (listed apart from the main list)
    "32023R2831": ("formalised", "Competition/StateAidDeMinimis", "de minimis ceiling, cumulation, register"),
    "32019L0633": ("formalised", "Competition/UnfairTradingPractices", "scope bands Art. 1(2) with Recommendation 2003/361 turnover aggregation, public-authority buyers, establishment, application in time Arts. 1(3), 1(4), 13 (with the textual gap), payment periods Art. 3(1)(a) with exemptions, short-notice cancellations Art. 3(1)(b), black and grey lists Art. 3(1), (2), estimates Art. 3(3), overriding mandatory Art. 3(4), complaints and standing Art. 5, powers and penalties Art. 6 with C-311/24, minimum harmonisation Art. 9, reporting and evaluation Arts. 10, 12"),
    "32026R0697": ("formalised", "Competition/UnfairTradingPractices", "cross-border and widespread practices Art. 3, information and notification deadlines Arts. 7, 11 under Reg. 1182/71, enforcement of fines Art. 9, costs Art. 10, refusal grounds Art. 13, voluntary cooperation Arts. 15 to 17, languages Arts. 14, 25, coordinated actions Arts. 18 to 24, third-country operators Arts. 26, 27, delegation and reporting dates Arts. 28, 31, application Art. 33"),
    "32015R1589": ("formalised", "Competition/StateAidProcedure", "notion of aid (Art. 107(1) criteria, MEO test), existing and new aid, notification and standstill, preliminary examination, Lorenz, formal investigation, decisions, recovery with interest, limitation"),
    "32004R0794": ("partial", "Competition/StateAidProcedure", "Art. 4(1) alterations, Art. 8 time limits, Arts. 9 and 11 recovery interest"),
    "32014R0651": ("partial", "Competition/StateAidProcedure", "Art. 3 exemption, a few Art. 4 notification thresholds, Art. 59 expiry"),
    "32023R2832": ("formalised", "Competition/StateAidDeMinimis", "SGEI de minimis ceiling"),
    "32024R1772": ("formalised", "Digital/DORA", "classification and materiality thresholds"),
    "32023R0914": ("partial", "Competition/MergerProcedure", "time periods and working days (Arts. 7, 8, 24)"),
    "32025R0301": ("partial", "Digital/DORA", "report time limits (Art. 5)"),
    "32024R2690": ("partial", "Digital/NIS2", "significant incidents (Arts. 3 to 14)"),
    "32022R1172": ("partial", "Agriculture/CAP/Conditionality", "conditionality penalties (Arts. 9 to 11)"),
    "32019R1715": ("partial", "Food/GeneralFoodLaw", "RASFF notification types and alert time limits (Arts. 2, 17 to 20)"),
    "32026R2152": ("formalised", "Customs/LowValue", "Union handling fee of EUR 2 per item from 1 November 2026"),
    "32000L0078": ("formalised", "Social/EqualTreatment", "scope, direct and indirect discrimination, harassment, Arts. 4(1), 4(2) (Egenberger), 5 (HK Danmark), 6(1) (Mangold, Age Concern), burden of proof, victimisation"),
    "32023L0970": ("partial", "Social/EqualTreatment", "pay gap indicators (Art. 9(1)), reporting schedule (Art. 9(2) to (5)), joint pay assessment (Art. 10), Arts. 5(2), 6(2), 7(4), 18(2), 21(1)"),
    "32006L0054": ("formalised", "Social/GenderEquality, GenderEqualityTests", "equal treatment of men and women in employment (recast): definitions of discrimination, harassment, pay and occupational schemes, pregnancy and maternity discrimination without comparator (Art. 2), positive action (Art. 3), equal pay tested element by element with job classification (Art. 4, Barber), occupational schemes: personal and material scope, Art. 8 exclusions and pension supplement, Art. 9 list with the actuarial and funding exceptions, self-employed revision and deferrals (Arts. 5 to 11), Barber temporal limitation with the 8 April 1976, 17 May 1990 and 1 January 1994 dates (Art. 12), flexible pensionable age (Art. 13), access, training, conditions and the occupational requirement limited to access (Art. 14), return from maternity, paternity and adoption leave (Arts. 15, 16), standing, compensation without prior cap save rejected applications, burden of proof with Danfoss (Arts. 17 to 19), Chapter III of Directive 2023/970 for Art. 4 claims from 7 June 2026 (burden shift, three-year limitation, protection of supporters), compliance, victimisation, penalties, non-regression, maternity protection, dates (Arts. 23 to 25, 27, 28, 31 to 35), Art. 20 deleted by Directive 2024/1500 from 19 June 2026; proved: an unjustified pay difference for equal work breaches Art. 4, service before 17 May 1990 is outside Art. 12 without earlier proceedings, counterexamples (higher total pay, proceedings floor, EEA cutoff, actuarial factors); not modelled: Arts. 21, 22, 26, 29, 30 (promotion and dialogue duties), Art. 31(2)"),
    "32011R0492": ("formalised", "Social/FreeMovementWorkers", "right to take up employment irrespective of residence and equal priority (Arts. 1, 2), national provisions and practices that do not apply with the examples of Art. 3(2) and the linguistic exception (Art. 3, Groener criteria), no quotas and Union workers counted as national workers (Art. 4), equal employment office help and recruitment criteria (Arts. 5, 6), equality of treatment in work, social and tax advantages and training with the direct and O'Flynn indirect discrimination test, void clauses (Art. 7), trade union rights (Art. 8), housing (Art. 9), children's education (Art. 10), entry into force (Art. 42); proved: nationality rules and quotas never comply, discriminatory clauses are void, justified residence rules comply; not modelled: Chapter II (replaced by Reg 2016/589), the Advisory Committee (Arts. 21 to 28, 35, 39), Arts. 36, 37, 41"),
    "32010L0041": ("formalised", "Social/SelfEmployedEquality", "scope incl. assisting spouses and life partners (Art. 2), direct and indirect discrimination, harassment, instruction (Arts. 3, 4), positive action (Art. 5), company between spouses (Art. 6), social protection (Art. 7), maternity allowance of at least 14 weeks and its sufficiency benchmarks and services (Art. 8), defence of rights and uncapped compensation (Arts. 9, 10), non-regression (Art. 14), dates and the 2014 extension (Arts. 15 to 18), equality bodies moved to Directive 2024/1500; not modelled: Arts. 12, 13"),
    "31979L0007": ("formalised", "Social/EqualTreatmentSocialSecurity", "Directive 79/7/EEC, never amended: personal scope (Art. 2), material scope with survivors' and family benefits out except increases of Art. 3(1)(a) benefits (Art. 3), direct and indirect discrimination with the disparity found or computed from figures under a counts or a proportions reading and objective justification (Art. 4(1), C-102/88), maternity protection (Art. 4(2)), abolition and judicial process with the C-102/88 remedy (Arts. 5, 6), the Art. 7(1)(a) to (e) exclusions read with C-9/91, the review and communication duties (Arts. 7(2), 8(2)), deadlines of 23 December 1984 and 1985 (Arts. 8, 9, Case 71/85). Proved: a sex-based rule in scope outside Art. 7 and Art. 4(2) is never compliant; Art. 7(1)(a) covers only pensionable age and differences necessarily linked to different pensionable ages kept; counterexamples: counts and proportions readings diverge, the wife exclusions do not reach husbands, a sex-based survivors' rule escapes the Directive. Not modelled: Art. 10"),
    "32014L0050": ("formalised", "Social/PensionPortability", "scope and exclusions (Art. 2), definitions (Art. 3), three-year cap on waiting plus vesting periods and vesting age of 21 (Art. 4(1)(a), (b)), refund of contributions or investment value (Art. 4(1)(c)), collective agreements (Arts. 4(2), 5(4)), dormant rights and their fair treatment (Art. 5(1), (2)), small benefits paid as a capital sum (Art. 5(3)), information on request (Art. 6), more favourable rules (Art. 7(1)), dates (Arts. 8 to 10); not modelled: non-regression (Art. 7(2)), Art. 6(5)"),
    "31992L0085": ("formalised", "Social/PregnantWorkers", "Pregnant Workers Directive as amended by 2007/30, 2014/27 and 2019/1243: protected workers who inform the employer (Art. 2), assessment and information with Annex I incl. the CLP hazard statements (Art. 4), adjustment, other job, leave (Art. 5), Annex II prohibitions (Art. 6), night work (Art. 7), 14 continuous weeks with 2 compulsory (Art. 8), ante-natal time off (Art. 9), dismissal ban with Paquay and Porras Guisado (Art. 10), allowance at the sick-pay level and 12-month qualifying cap (Art. 11), delegation dates (Arts. 13, 13a), transposition date; not Arts. 3, 12"),
    "32001L0023": ("formalised", "Social/TransferOfUndertakings", "Transfer of Undertakings Directive as amended by 2015/1794: scope (identity of the economic entity, public administrations, seagoing vessels), employees and Art. 2(2) exclusions, automatic transfer and optional joint liability, failure to notify, collective agreements with the one-year floor, supplementary pensions, dismissal and the ETO exception, termination for substantial change, insolvency and serious crisis (Art. 5(1) to (3)), representation, information and consultation with the Art. 7(3), (5) options and the Art. 7(6) fallback, dates; not Art. 5(4) misuse, Arts. 8, 9, 11"),
    "31999L0070": ("formalised", "Social/FixedTermWork", "Fixed-Term Work Directive and framework agreement: scope, the training and apprenticeship options, the fixed-term worker and the comparable permanent worker (Clauses 2 and 3), non-discrimination with pro rata temporis and period-of-service qualifications, pay and occupational pensions (Clause 4, Impact), prevention of abuse of successive contracts: the three measures, a national definition of successive contracts by gap, conversion, objective reasons and the 20 working-day rule (Clause 5, Adeneler), vacancies, training, representation thresholds, non-regression (Clauses 6 to 8), dates (Arts. 2 and 3); not Clause 8(2), (4) to (6)"),
    "31997L0081": ("formalised", "Social/PartTimeWork", "Part-Time Work Directive and framework agreement as extended by 98/23: scope and the option to exclude casual workers for objective reasons (Clause 2), the part-time worker with weekly or annual-average hours and the comparable full-time worker with the establishment, collective agreement, national law fallback (Clause 3), non-discrimination with pro rata temporis, objective grounds and access qualifications (Clause 4), refusal to transfer as no valid ground for termination and the duty of means to consider requests (Clause 5(2) and (3)), more favourable provisions and non-regression (Clause 6(1) and (2)), transposition dates incl. the United Kingdom date as history (Arts. 2 and 3); not Clause 1, 4(3), 5(1), 6(3) to (6), Art. 4"),
    "32008L0104": ("formalised", "Social/TemporaryAgencyWork", "Temporary Agency Work Directive: scope and the training-scheme option (Arts. 1, 3), restrictions justified on grounds of general interest (Art. 4), equal treatment in basic working and employment conditions and the user's protective rules (Art. 5(1)), derogations for permanent contracts, collective agreements and national arrangements with a qualifying period, successive assignments (Art. 5(2) to (5)), vacancies, void hiring clauses, no fees to workers, facilities (Art. 6(1) to (4)), representation thresholds (Art. 7), information of representatives (Art. 8), dates; not Art. 6(5), Art. 9(2), Art. 10"),
    "31996L0071": ("formalised", "Social/PostingOfWorkers", "Posting of Workers Directive as amended by 2018/957, with the driver rules of Directive 2020/1057: scope with the three measures of Art. 1(3), the onward posting by a user undertaking deemed made by the agency, the merchant navy exclusion and no more favourable treatment of non-member State undertakings (Art. 1), posted worker under host law (Art. 2), the core matters (a) to (i) with remuneration replacing minimum rates and the journey limit of point (i) (Art. 3(1)), long-term postings after 12 months or 18 on a motivated notification with the cumulation of replaced workers and the two excluded matters (Art. 3(1a)), host agency-worker terms (Art. 3(1b)), the eight-day assembly exception, the one-month options by law or agreement and the non-significant work option with the Art. 3(6) length (Art. 3(2) to (6)), posting allowances counted as remuneration except reimbursement and the undetermined-split rule (Art. 3(7), C-396/13), qualifying collective agreements (Art. 3(8)), host jurisdiction (Art. 6), dates (Arts. 7, 8; 2018/957 Arts. 3 and 4 incl. road transport from 2 February 2022), drivers not posted on bilateral, transit and combined road legs, cabotage posted, no cumulation for international carriage (2020/1057 Art. 1(3) to (8)). Proved: before the threshold only the core applies (and only points (a) to (g) under the original wording, Laval); after it every term except contract conclusion and termination and supplementary pensions; a notification never advances the threshold; more replaced days advance it, and a replacement reaches it while his own duration has not (counterexample); the pay comparison is monotone in pay and antitone in the host benchmark; the amended benchmark is at least the old minimum rate; versus Art. 12 of Reg 883/2004, home social security for 20 months while host labour law applies in full after 12, and a replacement excluded from Art. 12 but cumulating here. Not modelled: Art. 3(9), 3(10), the website rules of Art. 3(1), Arts. 4 and 5 (cooperation, enforcement), the control measures of 2020/1057"),
    "32019L1158": ("formalised", "Social/WorkLifeBalance", "paternity, parental and carers' leave, force majeure, pay with the Art. 20(2) and 20(7) rules, flexible working, Arts. 10 to 12 protections, dates (Arts. 2 to 12, 16, 18 to 21); not Arts. 13 to 15 and 17"),
    "32019L1152": ("formalised", "Social/WorkingConditions", "Transparent and Predictable Working Conditions Directive: scope with the three-hour option and its exceptions, public services, households, seafarers (Art. 1), definitions, written form (Arts. 2, 3), the Art. 4(2) points and their 7-day and one-month deadlines (Arts. 4, 5), changes (Art. 6), work abroad and posting (Art. 7), probation and its exceptions (Art. 8), parallel employment (Art. 9), minimum predictability and cancellation (Art. 10), on-demand contracts (Art. 11), transition requests and the 1- to 3-month reply (Art. 12), mandatory training (Art. 13), collective agreements (Art. 14), presumptions and complaints (Art. 15), dismissal and burden of proof (Art. 18), dates and existing relationships (Arts. 21 to 25); Arts. 16, 17 partly; not Arts. 19, 20, 26"),
    "31989L0391": ("formalised", "Social/OccupationalSafety", "OSH Framework Directive as amended by 2007/30 and 1137/2008 (not amended by 2019/1243): scope with the Art. 2(2) public service exclusion as an input and the residual duty (SIMAP), definitions (Art. 3), employer responsibility unaffected by external services or workers' obligations, Art. 5(4) force majeure option (C-127/05), the nine principles of prevention in order with a measure ladder (combat at source before collective before individual protection; Assumptions), evaluation of all risks (C-49/00), access to danger areas and no cost to workers (Art. 6), designated workers first and external services subsidiary but mandatory (Art. 7, C-441/01, C-49/00) with the Art. 7(7) competent employer, emergency designation, resumption and no disadvantage for leaving in serious, imminent and unavoidable danger or acting without negligence (Art. 8), documented assessment for every employer (C-5/00) and accidents over three working days (Art. 9), information and access (Art. 10), consultation topics and time off without loss of pay (Art. 11), training triggers, no cost and working hours (Art. 12), workers' duties (Art. 13), health surveillance (Art. 14), risk groups (Art. 15), Annex areas and the 20 individual directives (Art. 16), five-yearly reports and their 6-, 12- and 36-month deadlines (Art. 17a), transposition date (Art. 18); proved: responsibility invariance, leaving never disadvantaged, training never at the trainee's cost, ladder soundness, deadline order; not modelled: Arts. 1, 4, 17, 19, Art. 6(3)(b), (c) and 6(4), Art. 11(3), (4), (6)"),
    "32016R1036": ("formalised", "Trade/Dumping, Measures, Timeline", "normal value incl. Art. 2(6a) and 2(7), export price, fair comparison, W-W margin without zeroing (C-351/04), standing, negligible imports, de minimis, lesser duty and Art. 7(2a)-(2d), sampling Art. 9(6), time limits Arts. 5(9), 6(9), 7, 19a, expiry Art. 11(2), (5)"),
    "32021R0818": ("formalised", "Programmes/CreativeEurope", "Creative Europe 2021-2027: programme period and retroactive application (Arts. 1, 27), envelope EUR 1 842 m and EUR 600 m (2018 prices) with the indicative 33/58/9 floors and ceiling, instalment cap (Art. 8), association of third countries and AVMSD conditions with the 2026 participation table (Art. 9), eligible entities (Art. 17), public-revenue capacity presumption (Art. 13(5)), 2021 retroactive costs (Art. 16(3)), cumulative funding and Seal of Excellence (Art. 19), evaluation and delegation dates (Arts. 21, 22), transition (Art. 26); co-financing of the 2026 cooperation call and the ECoC Melina Mercouri Prize from the work programme"),
    "32019R0788": ("formalised", "Citizenship/CitizensInitiative", "right to support and minimum age (Art. 2), validity with all versions of Annex I incl. 2024/1082 (Art. 3), organisers (Art. 5), registration and partial registration (Art. 6), collection (Art. 8), reporting, verification, submission, hearing, meeting and communication (Arts. 9 to 15), funding disclosure (Art. 17), destruction of data (Art. 19); transitional Reg 211/2011 (Art. 27)"),
    "32021R0692": ("formalised", "Programmes/CERV", "CERV 2021-2027: strands, envelope EUR 641 705 000 and EUR 800 m (2018 prices) top-up with their splits (Art. 7(1) to (4)), minimum shares and ten-point tolerance (Art. 7(5) to (8)), retroactive cost eligibility, association of third countries (Art. 8), cumulative funding and Seal of Excellence (Art. 13), eligible entities and Equinet (Art. 14), evaluation and delegation dates (Arts. 17, 18), repeal and transition (Arts. 23 to 25); co-financing rate as a work programme parameter"),
    "32016R1037": ("partial", "Trade/AntiSubsidy", "benefit and per-unit amount (Arts. 6(b), 7), de minimis and negligible volumes (Art. 14), duty capped at the subsidy with Union-interest lesser duty (Arts. 12(1), 15(1))"),
    "31976R1506": ("formalised", "Regional/HistoricMeasures", "spent Friuli earthquake contribution: 30 % below 10 million units of account, 10 % to 30 % above (non-monotone at the threshold), four-point interest subsidy (Art. 2), application deadline 31.12.1976 and expedited procedure (Art. 4(2), (3)), entry into force; theorems that it is spent"),
    "31984R0215": ("formalised", "Regional/HistoricMeasures", "spent Greek islands specific measure: islands covered and exclusions (Art. 2), programme period 1.4.1984 to 31.3.1989 (Art. 3(6)), rates of Reg 2615/80 Art. 5 as amended by 214/84 and the Art. 5(2) transport, environment and desalination rates, degressive aids, no aggregation (Art. 5(3)), retroactive eligibility and advances (Art. 6); theorems that it is spent and outlived its legal basis"),
    "31984R0219": ("formalised", "Regional/HistoricMeasures", "spent textile-zones specific measure as amended by 3636/85: Member States of the zones (Art. 2(2)), programme periods incl. the German one to 25.2.1991, Art. 5(1) rates, degressive 70/55 and 60/50 aids, ECU 120 000 feasibility cap, 10 % investment supplement, no aggregation and 20 % own share (Art. 5(2), (3)), eligibility and advances (Art. 6); theorems that it is spent"),
    "32006L0123": ("partial", "InternalMarket/ServicesDirective", "Services Directive (never amended): scope with the twelve Art. 2(2) exclusions and their internal conditions, taxation, the concept of service incl. retail trade (C-360/15), precedence of sector acts Art. 3(1), criminal law Art. 1(5) (C-393/17), overriding reasons Art. 4(8); documents Art. 5(3), points of single contact and electronic procedures Arts. 6 to 8; authorisation schemes Art. 9, criteria and decisions Art. 10, duration Art. 11, scarce authorisations Art. 12 (C-458/14), procedures Art. 13 with the period under Reg 1182/71, single extension and tacit authorisation; prohibited requirements Art. 14 and requirements to be evaluated Art. 15 with Art. 15(4), (6), (7); freedom to provide services Art. 16 with its four reasons and both readings of Art. 16(2), derogations Art. 17, case-by-case derogations Arts. 18 and 35 with the fifteen working days, recipients Arts. 19 and 20; information duties Art. 22, insurance Art. 23, commercial communications Art. 24, multidisciplinary activities Art. 25, disputes Art. 27; supervision, alerts and good repute (Arts. 28 to 33, in part); dates Arts. 15(6), 16(4), 39, 41, 44, 45. Proved: an Art. 14 requirement is never compliant, an Art. 15 requirement is compliant iff its three conditions hold, a limited duration iff an Art. 11(1) ground, automatic renewal of scarce authorisations never compliant, Art. 17 matters escape Art. 16, Art. 16 reasons are overriding reasons but consumer protection only justifies Art. 15 (counterexample), the strict reading of Art. 16(2) is stricter, extensions never shorten the Art. 13 period, no tacit authorisation before the deadline, the Art. 35 wait is at least 16 days, with non-vacuity witnesses. Not modelled: most of administrative cooperation (Chapter VI, covered only in part), the convergence programme (Chapter VII: Arts. 37 to 43) and Arts. 21, 26 and 34"),
    "31991L0271": ("formalised", "Environment/UrbanWasteWater", "Urban Waste Water Treatment Directive (in force until its repeal on 1 August 2027 by the recast 2024/3019, whose new targets are not modelled): population equivalent (Arts. 2(6), 4(4)), primary, secondary and appropriate treatment (Art. 2(7) to (9)), deadlines for collecting systems (Art. 3), secondary treatment with the high-mountain variant (Art. 4), more stringent treatment in sensitive areas with the 75 % area-wide alternative (Art. 5), less sensitive areas (Art. 6), appropriate treatment (Art. 7), the Art. 8 longer period and Art. 8(5), all with the Mayotte derogations of 2013/64; Annex I B Tables 1 and 2, sampling (Annex I D.3), conformity with Table 3 and the deviation limits (Annex I D.4, D.5); Art. 12(3) scope; industrial waste water (Arts. 11, 13, Annex I C, Annex III); sludge (Art. 14); dates of Arts. 5, 6, 15(4), 17, 19; governing act and the recast Art. 32 continuations; proved: concentration or reduction suffices, more p.e. never relaxes the deadlines, the required treatment (outside Mayotte) or Tables 1 and 2, Table 3 monotone, governing switch; counterexamples: Mayotte non-monotonicity, Table 3 failure rate, less sensitive relaxation; not modelled: Arts. 9, 10, 16, 18, Art. 12(1), (2), (4), Art. 15(1) to (3), Annex II beyond inputs"),
    "32008L0115": ("formalised", "Migration/Return", "Return Directive (unamended; repealed from 17 October 2027 by Reg 2026/2280, whose operative rules are not modelled): scope with the optional border and criminal-law exclusions and the Art. 4(4) minimum guarantees (Art. 2), Art. 5 principles, the duty to issue a return decision and its exceptions (Art. 6), voluntary departure of 7 to 30 days with the application option, extension and Art. 7(4) refusal or shortening (Art. 7), removal and postponement (Arts. 8 and 9), unaccompanied minors (Art. 10), entry bans with the trafficking-victim and humanitarian exceptions, the five-year cap and the serious-threat exception (Art. 11), form, remedies and legal aid (Arts. 12 and 13), safeguards pending return (Art. 14), detention as a last resort with review, release and the 6 + 12 month limits counted in days with Kadzoev (Art. 15), conditions, minors and families, emergencies (Arts. 16 to 18), dates (Arts. 19 to 22), El Dridi; proved: at most 18 months under any compliant regime (also as a date), mandatory ban without a departure period absent the Art. 11(3) exceptions, a granted period of at least 7 days absent an Art. 7(4) ground, no removal or detention during the period, no removal against non-refoulement; counterexamples: trafficking victim without ban, bans over five years, extended periods over 30 days, asylum detention not counted, no detention cap for border cases, mixed prison accommodation in an emergency; not modelled: Art. 1, Art. 4(1) to (3), Art. 23"),
}

# Acts that CELLAR flags in force although most of their provisions are repealed: shown with a
# note in the top list (checked by hand against the repealing acts).
NOTES = {
    "31962R0017": "repealed by Reg 1/2003 (Art. 43) except Art. 8(3)",
    "31971R1408": "replaced by Reg 883/2004; still applies in a few residual cases",
    "32013R1306": "repealed by Reg 2021/2116 from 2023, some articles still apply",
}

STATUSES = ["formalised", "partial", "todo"]
LABEL = {"formalised": "formalised", "partial": "partial (a few articles)", "todo": "to do"}


def shown_status(a):
    """Status shown per act: complete (every article covered), core provisions (MODELLED
    "formalised"), partial, to do."""
    if a["status"] == "todo":
        return "to do"
    if a.get("art") and a["art"]["complete"]:
        return "complete"
    return "core provisions" if a["status"] == "formalised" else "partial"


def art_cell(a):
    s = a.get("art")
    if not s:
        return ""
    return f"{s['covered']}/{s['total']}" + (f", {s['partly']} partly" if s["partly"] else "")


def art_stats(xs):
    """Article figures of the modelled acts among xs."""
    mod = [a for a in xs if a["status"] != "todo"]
    lst = [a for a in mod if a.get("art")]
    return {"modelled": len(mod), "listed": len(lst),
            "complete": sum(1 for a in lst if a["art"]["complete"]),
            "covered": sum(a["art"]["covered"] for a in lst),
            "partly": sum(a["art"]["partly"] for a in lst),
            "total": sum(a["art"]["total"] for a in lst)}

stats = {"requests": 0}


def log(*a):
    print(*a, file=sys.stderr, flush=True)


# ---------------------------------------------------------------- SPARQL with cache

def http_get(url, headers, tries=4):
    for i in range(tries):
        try:
            req = urllib.request.Request(url, headers=headers)
            with urllib.request.urlopen(req, timeout=300) as r:
                return r.read()
        except Exception as e:
            if i == tries - 1:
                raise
            log(f"  retry after error: {e}")
            time.sleep(5 * (i + 1))


def sparql(name, query):
    key = hashlib.sha1(query.encode()).hexdigest()[:12]
    path = os.path.join(DATA, "sparql", f"{name}-{key}.json.gz")
    if os.path.exists(path) and not REFRESH:
        with gzip.open(path, "rb") as f:
            body = f.read()
    else:
        if stats["requests"]:
            time.sleep(PAUSE)
        stats["requests"] += 1
        log(f"  query {name}")
        url = ENDPOINT + "?" + urllib.parse.urlencode({"query": PREFIX + query})
        body = http_get(url, {"Accept": "application/sparql-results+json"})
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with gzip.open(path, "wb") as f:
            f.write(body)
    rows = json.loads(body)["results"]["bindings"]
    return [{k: v["value"] for k, v in r.items()} for r in rows]


SCOPE = f"""?w cdm:resource_legal_in-force {TRUE} ;
     cdm:resource_legal_id_sector "3"^^{STR} ;
     cdm:resource_legal_repertoire "REP"^^{STR} ;
     cdm:resource_legal_id_celex ?c ."""


def by_decade(name, select, body, group=""):
    rows = []
    for dec in DECADES:
        q = (f"SELECT DISTINCT {select} WHERE {{ {SCOPE}\n"
             f"  FILTER(REGEX(STR(?c), \"^{dec}[0-9][RL]\"))\n  {body} }} {group}")
        rows += sparql(f"{name}-{dec}", q)
    return rows


def load():
    acts = {}
    for r in by_decade("acts", "?c ?rt ?eov", """
  OPTIONAL { ?w cdm:work_has_resource-type ?rt }
  OPTIONAL { ?w cdm:resource_legal_date_end-of-validity ?eov }"""):
        a = acts.setdefault(r["c"], {"celex": r["c"], "rt": set(), "eov": set(), "agents": set(),
                                     "codes": set(), "title": "", "cit3": 0, "cit6": 0})
        if "rt" in r:
            a["rt"].add(r["rt"].rsplit("/", 1)[1])
        if "eov" in r:
            a["eov"].add(r["eov"][:10])
    total = int(sparql("count", f"SELECT (COUNT(DISTINCT ?c) AS ?n) WHERE {{ {SCOPE}\n"
                                f"  FILTER(REGEX(STR(?c), \"^3[0-9]{{4}}[RL]\")) }}")[0]["n"])
    if total != len(acts):
        raise RuntimeError(f"{len(acts)} acts by decade, {total} in all")
    for r in by_decade("agents", "?c ?ag", "?w cdm:work_created_by_agent ?ag ."):
        acts[r["c"]]["agents"].add(r["ag"].replace(CB, ""))
    for r in by_decade("codes", "?c ?code", "?w cdm:resource_legal_is_about_concept_directory-code ?code ."):
        acts[r["c"]]["codes"].add(r["code"].replace(DIR, ""))
    for r in by_decade("titles", "?c ?title", """
  ?e cdm:expression_belongs_to_work ?w ;
     cdm:expression_uses_language <http://publications.europa.eu/resource/authority/language/ENG> ;
     cdm:expression_title ?title ."""):
        a = acts[r["c"]]
        if not a["title"] or len(r["title"]) < len(a["title"]):
            a["title"] = r["title"]
    for r in by_decade("citations", "?c ?sec (COUNT(DISTINCT ?s) AS ?n)", """
  ?s cdm:work_cites_work ?w . ?s cdm:resource_legal_id_sector ?sec .
  FILTER(STR(?sec) IN ("3", "6"))""", "GROUP BY ?c ?sec"):
        acts[r["c"]]["cit" + r["sec"]] = int(r["n"])

    labels = {}
    for r in sparql("labels", f"""SELECT DISTINCT ?k ?l WHERE {{
  ?k <http://www.w3.org/2004/02/skos/core#inScheme> <{DIR[:-1]}> ;
     <http://www.w3.org/2004/02/skos/core#prefLabel> ?l . FILTER(LANG(?l) = "en") }}"""):
        labels[r["k"].replace(DIR, "")] = r["l"]

    repertoire = {}
    for r in sparql("repertoire", f"""SELECT ?r (COUNT(DISTINCT ?w) AS ?n) WHERE {{
  ?w cdm:resource_legal_in-force {TRUE} ; cdm:resource_legal_id_sector "3"^^{STR} ;
     cdm:resource_legal_type ?t . FILTER(STR(?t) IN ("R", "L"))
  OPTIONAL {{ ?w cdm:resource_legal_repertoire ?r }} }} GROUP BY ?r"""):
        repertoire[r.get("r", "(none)")] = int(r["n"])
    return acts, labels, repertoire


# ---------------------------------------------------------------- repository

def crossref_domains():
    """Source acts of the cross-reference domains: parsed from tools/crossref/fetch.py."""
    path = os.path.join(ROOT, "tools", "crossref", "fetch.py")
    tree = ast.parse(open(path).read())
    lists, domains = {}, {}
    for node in tree.body:
        if isinstance(node, ast.Assign) and len(node.targets) == 1 and isinstance(node.targets[0], ast.Name):
            name = node.targets[0].id
            if isinstance(node.value, ast.List):
                try:
                    lists[name] = ast.literal_eval(node.value)
                except ValueError:
                    pass
            if name == "DOMAINS" and isinstance(node.value, ast.Dict):
                for k, v in zip(node.value.keys, node.value.values):
                    seeds = v.elts[2]
                    if isinstance(seeds, ast.Name):
                        domains[k.value] = lists.get(seeds.id, [])
                    else:
                        domains[k.value] = ast.literal_eval(seeds)
    out = {}
    for d, seeds in domains.items():
        for c in seeds:
            out.setdefault(c, []).append(d)
    return out


def overrides():
    path = os.path.join(ROOT, "tools", "crossref", "overrides.json")
    with open(path) as f:
        return {o["celex"]: o for o in json.load(f)["acts"]}


def claims():
    """Chapters ("07") and acts (CELEX) claimed by contributors, from tools/coverage/claims.json."""
    path = os.path.join(ROOT, "tools", "coverage", "claims.json")
    with open(path) as f:
        return {c["target"]: c for c in json.load(f)["claims"]}


CLAIMS = claims()


def claim_note(key):
    c = CLAIMS.get(key)
    if not c:
        return ""
    return f"claimed by {c['by']}" + (f" ([issue]({c['issue']}))" if c.get("issue") else "")


ACT_RE = re.compile(r"\b(Regulation|Directive)s?\b[^/\n]{0,30}?(No\.? )?(\d{1,4})/(\d{2,4})\b")


def to_celex(kind, no, a, b):
    if kind == "Directive" or not no:
        year, num = a, b
        if kind == "Regulation" and len(a) != 4:  # "1182/71" without "No"
            year, num = b, a
    else:
        num, year = a, b
    if len(year) == 2:
        year = ("19" if int(year) > 30 else "20") + year
    if len(year) != 4:
        return None
    return f"3{year}{'L' if kind == 'Directive' else 'R'}{int(num):04d}"


def heading_acts():
    """Acts named in the headings ('# ' lines) of module docstrings under EuLawLean/."""
    found = {}
    for d, _, files in os.walk(os.path.join(ROOT, "EuLawLean")):
        if "CrossRef" in d:
            continue
        for fn in files:
            if not fn.endswith(".lean"):
                continue
            path = os.path.join(d, fn)
            for line in open(path, encoding="utf-8"):
                if line.startswith("# "):
                    for m in ACT_RE.finditer(line):
                        c = to_celex(m.group(1), m.group(2), m.group(3), m.group(4))
                        if c:
                            found.setdefault(c, set()).add(os.path.relpath(path, ROOT))
    return found


# ---------------------------------------------------------------- classification

def fill_agents(a):
    """Authors missing in CELLAR: read them from the title, when it says."""
    t = a["title"]
    if a["agents"] & {"EP", "CONSIL", "COM", "ECB"} or not t:
        return
    a["agents_from_title"] = True
    if "of the European Parliament and of the Council" in t:
        a["agents"] |= {"EP", "CONSIL"}
    elif re.match(r"^(Council|EEC Council)\b", t) or "of the Council of" in t:
        a["agents"].add("CONSIL")
    elif re.match(r"^Commission\b", t):
        a["agents"].add("COM")
    elif "of the European Parliament of" in t:
        a["agents"].add("EP")


def group_of(a):
    ag = a["agents"]
    if "CONSIL" in ag or "EP" in ag:
        return "main"
    if "COM" in ag:
        return "commission"
    if "ECB" in ag:
        return "ecb"
    return "other"


def adopter(a):
    ag = a["agents"]
    if "EP" in ag and "CONSIL" in ag:
        return "EP+C"
    if "CONSIL" in ag:
        return "C"
    if "EP" in ag:
        return "EP"
    if "COM" in ag:
        return {"REG_IMPL": "COM impl", "REG_DEL": "COM del", "DIR_IMPL": "COM impl",
                "DIR_DEL": "COM del"}.get(next(iter(sorted(a["rt"])), ""), "COM")
    return ",".join(sorted(ag)) or "?"


AMEND_RE = re.compile(r"^(amending|correcting|repealing)\b", re.I)


def subject(title):
    """The part of the title after 'of <date>', without the EEA mention."""
    t = re.sub(r"\s*\(?\s*Text with (EEA )?relevance[^)]*\)?\s*", " ", title).strip()
    t = re.sub(r"\s*\(\s*Codified version\s*\)", " (codified)", t, flags=re.I)
    m = re.search(r"\bof\s+\d{1,2}\s+\w+\s+\d{4},?\s+(.*)$", t)
    return (m.group(1) if m else t).strip()


def short_title(title):
    s = subject(title).replace("\u2014", "-").replace("\u2013", "-")
    m = re.search(r"\(([^()]*(Regulation|Directive|Act|Code)[^()]*)\)\s*$", s)
    if m and len(m.group(1)) < 70:
        return m.group(1)
    s = s.rstrip(" .")
    return s if len(s) <= 110 else s[:107].rsplit(" ", 1)[0] + "..."


def act_number(c):
    year, typ, num = c[1:5], c[5], c[6:].lstrip("0")
    m = re.match(r"(\d+)", num)
    n = m.group(1) if m else num
    kind = "Dir" if typ == "L" else "Reg"
    yy = year[2:] if int(year) < 1999 else year
    if typ == "R" and int(year) < 2015:
        return f"{kind} {n}/{yy}"
    return f"{kind} {yy}/{n}"


def primary_code(codes):
    return min(codes) if codes else ""


def chapter_of(a):
    p = primary_code(a["codes"])
    return p[:2] if p else "00"


def subchapter_of(a):
    p = primary_code(a["codes"])
    return p[:4] if len(p) >= 4 else ""


def eurlex(c):
    return f"https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:{c}"


# ---------------------------------------------------------------- output

def pct(n, d):
    return f"{100 * n / d:.1f} %" if d else "-"


def status_counts(xs):
    return {s: sum(1 for a in xs if a["status"] == s) for s in STATUSES}


def row_counts(name, xs, link=None, extra=()):
    c = status_counts(xs)
    n = len(xs)
    done = c["formalised"] + c["partial"]
    cells = [f"[{name}]({link})" if link else name, str(n)]
    cells += [str(c[s]) for s in STATUSES]
    cells.append(pct(done, n))
    cells += list(extra)
    return "| " + " | ".join(cells) + " |"


def act_row(a, cols=("celex", "act", "by", "title", "cit", "articles", "status")):
    cells = []
    for col in cols:
        if col == "celex":
            cells.append(f"[{a['celex']}]({eurlex(a['celex'])})")
        elif col == "act":
            cells.append(act_number(a["celex"]))
        elif col == "by":
            cells.append(a["by"])
        elif col == "title":
            cells.append(a["short"].replace("|", "/"))
        elif col == "cit":
            cells.append(f"{a['cit3']}/{a['cit6']}")
        elif col == "articles":
            cells.append(art_cell(a))
        elif col == "status":
            s = shown_status(a)
            if a["status"] in ("formalised", "partial"):
                s += f": {MODELLED[a['celex']][2]}"
            if a["xref"]:
                s += f"; cross-references checked ({', '.join(a['xref'])})"
            if a["status"] == "todo" and a["celex"] in CLAIMS:
                s += f"; {claim_note(a['celex'])}"
            cells.append(s)
        elif col == "sub":
            cells.append(a["subname"])
        elif col == "chapters":
            cells.append(", ".join(sorted({c[:2] for c in a["codes"]})))
    return "| " + " | ".join(cells) + " |"


def slug(ch, labels):
    name = labels.get(ch, "Unclassified").lower()
    name = re.sub(r"[^a-z0-9]+", "-", name).strip("-")
    return f"{ch}-{name}"


def write(acts, labels, repertoire, excluded, warnings):
    main = [a for a in acts if a["group"] == "main"]
    com = [a for a in acts if a["group"] == "commission"]
    ecb = [a for a in acts if a["group"] == "ecb"]
    other = [a for a in acts if a["group"] == "other"]
    chapters = sorted({a["chapter"] for a in acts})
    n = len(main)
    c = status_counts(main)
    out = []
    w = out.append
    w("# Coverage of EU legislation in force")
    w("")
    w(f"Generated by `python3 -I tools/coverage/coverage.py` on {DATE} from CELLAR metadata "
      "(Publications Office of the EU) and the modules under `EuLawLean/`. Do not edit by hand.")
    w("")
    w("## Summary")
    w("")
    w(f"**{n} basic regulations and directives of the Parliament and Council or of the Council are in force** "
      f"({sum(1 for a in main if a['celex'][5] == 'R')} regulations, {sum(1 for a in main if a['celex'][5] == 'L')} directives; "
      f"{sum(1 for a in main if a['by'] == 'EP+C')} adopted by the Parliament and the Council, "
      f"{sum(1 for a in main if a['by'] == 'C')} by the Council alone). "
      f"Besides these, {len(com)} basic Commission acts are in force "
      f"({sum(1 for a in com if a['by'] == 'COM impl')} implementing, {sum(1 for a in com if a['by'] == 'COM del')} delegated, "
      f"{sum(1 for a in com if a['by'] == 'COM')} other, mostly pre-Lisbon) and {len(ecb)} ECB regulations; "
      "they are counted separately below.")
    w("")
    st = art_stats(main)
    ncomplete = sum(1 for a in main if shown_status(a) == "complete")
    w("| Status | Acts | Share |")
    w("|---|---:|---:|")
    for s in STATUSES:
        w(f"| {LABEL[s]} | {c[s]} | {pct(c[s], n)} |")
        if s == "formalised":
            nf = sum(1 for a in main if shown_status(a) == "core provisions")
            w(f"| of which complete (every article covered) | {c[s] - nf} | {pct(c[s] - nf, n)} |")
            w(f"| of which core provisions | {nf} | {pct(nf, n)} |")
    w(f"| **total** | **{n}** | 100 % |")
    w("")
    w(f"**Articles: {st['covered']:,} of the {st['total']:,} articles in force of modelled acts are covered "
      f"({pct(st['covered'], st['total'])})**, and {st['partly']:,} more are partly covered. The "
      "denominator counts only the articles of modelled acts that have an article list "
      f"({st['listed']} of the {st['modelled']} modelled acts of the main list), not the articles of "
      f"all acts in force. {ncomplete} acts are complete (every article covered).")
    w("")
    xr = [a for a in main if a["xref"]]
    w(f"Only formalisation in Lean counts as coverage above. Separately, the cross-reference checker "
      f"(`tools/crossref/`) has checked the references made by {len(xr)} of these acts "
      f"({pct(len(xr), n)}), {sum(1 for a in xr if a['status'] == 'todo')} of which are not formalised; "
      "checking an act's references says nothing about its rules, so those acts stay \"to do\".")
    w("")
    cm = status_counts(com)
    w(f"Commission acts: {cm['formalised']} formalised, {cm['partial']} partial, "
      f"{cm['todo']} to do (of {len(com)}).")
    w("")
    w("### By chapter of the Directory of EU legislation in force")
    w("")
    w("Primary chapter of each act (see Methodology). Columns: all acts, then formalised, partial, "
      "to do, and the share formalised in Lean (formalised or partial). The last two columns give "
      "the acts whose cross-references were checked (not counted as coverage) and the Commission "
      "acts of the chapter.")
    w("")
    w("| Chapter | Acts | Formalised | Partial | To do | Formalised in Lean | Cross-refs checked | Commission acts |")
    w("|---|---:|---:|---:|---:|---:|---:|---:|")
    for ch in chapters:
        xs = [a for a in main if a["chapter"] == ch]
        ncom = sum(1 for a in com if a["chapter"] == ch)
        name = f"{ch} {labels.get(ch, 'Unclassified (no directory code)')}"
        if xs and all(a["status"] != "todo" for a in xs):
            name += " (complete)"
        elif ch in CLAIMS:
            name += f" ({claim_note(ch)})"
        w(row_counts(name, xs, f"coverage/{slug(ch, labels)}.md", [str(sum(1 for a in xs if a["xref"])), str(ncom)]))
    w(row_counts("**All chapters**", main, None, [str(sum(1 for a in main if a["xref"])), str(len(com))]))
    w("")
    full = complete_chapters(main, labels)
    if full:
        w("Chapters with every act formalised in Lean (formalised or partial): " + "; ".join(full) + ".")
        w("")
    w("Chapters and acts marked \"claimed\" are reserved by a contributor (`tools/coverage/claims.json`); "
      "see [CONTRIBUTING.md](CONTRIBUTING.md) to claim one.")
    w("")
    multi = sum(1 for a in main if len({x[:2] for x in a["codes"]}) > 1)
    w(f"{multi} of the {n} acts carry directory codes in more than one chapter; each is counted "
      "once, under its primary chapter, and its other chapters are listed in the chapter files.")
    w("")

    # articles by chapter
    w("### Articles of modelled acts, by chapter")
    w("")
    w("Main list only. Denominator: the articles in force of the modelled acts that have an "
      "article list (column \"With article list\"), not all articles of the chapter. Partly "
      "covered articles are not counted as covered.")
    w("")
    w("| Chapter | Modelled acts | With article list | Complete | Articles covered | Partly | Articles in listed acts | Share covered |")
    w("|---|---:|---:|---:|---:|---:|---:|---:|")
    def art_row(name, x):
        return (f"| {name} | {x['modelled']} | {x['listed']} | {x['complete']} | {x['covered']:,} | "
                f"{x['partly']:,} | {x['total']:,} | {pct(x['covered'], x['total'])} |")
    for ch in chapters:
        x = art_stats([a for a in main if a["chapter"] == ch])
        if x["modelled"]:
            w(art_row(f"{ch} {labels.get(ch, 'Unclassified (no directory code)')}", x))
    w(art_row("**All chapters**", st))
    w("")
    sc = art_stats(com)
    if sc["listed"]:
        w(f"Commission acts (not included above): {sc['covered']:,} of {sc['total']:,} articles covered "
          f"({pct(sc['covered'], sc['total'])}) in the {sc['listed']} of {sc['modelled']} modelled "
          f"Commission acts that have an article list; {sc['complete']} complete.")
        w("")

    # top 30
    todo = sorted([a for a in main if a["status"] == "todo"], key=lambda a: (-(a["cit3"] + a["cit6"]), a["celex"]))
    w("## Top 30 suggested next acts")
    w("")
    w("Acts still to do, ranked by incoming citations recorded in CELLAR (`cdm:work_cites_work`): "
      "distinct citing acts of legislation (sector 3, in force or not) plus distinct citing documents "
      "of case law (sector 6). Citations measure practical weight only roughly: framework acts "
      "that many implementing acts cite rank high, and old acts have had more time to be cited.")
    w("")
    w("| # | CELEX | Act | By | Short title | Chapter | Cited by acts | Cited in case law | Total |")
    w("|---:|---|---|---|---|---|---:|---:|---:|")
    for i, a in enumerate(todo[:30], 1):
        w(f"| {i} | [{a['celex']}]({eurlex(a['celex'])}) | {act_number(a['celex'])} | {a['by']} | "
          f"{a['short'].replace('|', '/')}{' (' + NOTES[a['celex']] + ')' if a['celex'] in NOTES else ''} | {a['chapter']} | {a['cit3']} | {a['cit6']} | {a['cit3'] + a['cit6']} |")
    w("")

    # modelled
    w("## Modelled acts")
    w("")
    w("| CELEX | Act | By | Short title | Status | Articles | Modules | Scope modelled |")
    w("|---|---|---|---|---|---|---|---|")
    for a in sorted([a for a in acts if a["status"] in ("formalised", "partial")],
                    key=lambda a: (a["group"] != "main", STATUSES.index(a["status"]), a["celex"])):
        st, mods, scope = MODELLED[a["celex"]]
        w(f"| [{a['celex']}]({eurlex(a['celex'])}) | {act_number(a['celex'])} | {a['by']} | "
          f"{a['short'].replace('|', '/')} | {shown_status(a)} | {art_cell(a)} | `{mods}` | {scope} |")
    missing = sorted(set(MODELLED) - {a["celex"] for a in acts})
    if missing:
        w("")
        w("Modelled acts outside the scope (not basic, not in force, or not in CELLAR's directory): "
          + ", ".join(f"{c} ({excluded.get(c, 'not returned by CELLAR')})" for c in missing) + ".")
    w("")
    w("Cross-references checked but rules not formalised, counted as to do (source acts of "
      "`tools/crossref/fetch.py` DOMAINS): "
      + ", ".join(f"{act_number(a['celex'])} ({a['short']})" for a in sorted(acts, key=lambda a: a["celex"])
                  if a["xref"] and a["status"] == "todo") + ".")
    w("")

    # methodology (the extras fragment goes before it, see the end of write)
    methodology_at = len(out)
    w("## Methodology")
    w("")
    w("* **Source.** CELLAR SPARQL endpoint of the Publications Office, queried on "
      f"{DATE} (cached under `tools/coverage/data/sparql`).")
    w("* **In force.** `cdm:resource_legal_in-force` = true, CELEX sector 3, type R (regulations) or "
      "L (directives). Acts whose end of validity (`cdm:resource_legal_date_end-of-validity`) is "
      f"before {TODAY} and acts that the reviewed overrides of `tools/crossref/overrides.json` take out "
      f"of force are excluded ({len(excluded)} acts, listed at the end).")
    rep = ", ".join(f"{k} {v}" for k, v in sorted(repertoire.items(), key=lambda kv: -kv[1]))
    w("* **Basic act.** `cdm:resource_legal_repertoire` = `REP`, the Publications Office's own "
      "classification of the Directory of EU legislation in force: REP marks basic acts, LIE acts "
      "linked to a basic act (amending acts), CADUC lapsed acts. Of all R and L acts flagged in "
      f"force: {rep}. As a second filter, REP acts whose title subject starts with \"amending\", "
      "\"correcting\" or \"repealing\" are treated as pure amending acts and excluded "
      f"({sum(1 for v in excluded.values() if v.startswith('title'))} acts). Acts that amend "
      "others and also lay down rules of their own (\"... and amending ...\") stay in.")
    w("* **Main list.** Acts created by the Council (`cdm:work_created_by_agent` CONSIL), alone or "
      "with the European Parliament: the legislative acts and the Council's own regulations and "
      "directives (including its few implementing regulations, e.g. VAT Implementing Regulation "
      "282/2011 and sanctions lists). Commission acts (implementing, delegated and the older "
      "Commission regulations and directives) are counted apart: they are mostly technical "
      "measures (product authorisations, register entries, tariff classifications, trade "
      "defence) that depend on a basic act, and the CELLAR metadata gives no clean way to pick the "
      "important ones. They appear in the per-chapter counts, in the TSV and, when modelled, in "
      "the table above. ECB regulations are also counted apart.")
    w(f"* **Authors.** `cdm:work_created_by_agent`; when CELLAR gives no EP, Council, Commission or "
      f"ECB author, the title decides (\"of the European Parliament and of the Council\", \"Council "
      f"Regulation\", ...): {sum(1 for a in acts if a.get('agents_from_title'))} acts. Acts by the "
      "Parliament alone (Ombudsman statute) are in the main list.")
    w("* **Domains.** `cdm:resource_legal_is_about_concept_directory-code` (authority table "
      "`dir-eu-legal-act`); chapter = first two digits, subchapter = first four. CELLAR does not "
      "keep the order of the codes, so the primary code is the smallest one; acts in several "
      "chapters are listed under the primary one, with their other chapters noted.")
    w("* **Status.** `formalised` and `partial` come from the hand-reviewed table `MODELLED` in "
      "`tools/coverage/coverage.py`. Rule: *formalised* when the modules cover "
      "the mechanism the act exists for, across its main operative chapters; *partial (a few "
      "articles)* when they cover one chapter, one procedure or a handful of articles of a larger "
      "act. Acts only mentioned in docstrings do not count, and amending acts are covered through "
      "the act they amend. Each act is shown with one of three statuses: *complete* when every "
      "article in force is covered (see Articles below), otherwise *core provisions* for a "
      "formalised act and *partial* for a partial one (and *to do* for the rest). The counts of "
      "formalised and partial acts do not depend on the article lists; complete acts are counted "
      "among the formalised ones. Acts that are source acts of a domain in `tools/crossref/fetch.py` "
      "(parsed, read-only) are flagged \"cross-references checked\" but this is not coverage: "
      "they count as to do unless modelled. The script also scans "
      "the headings of module docstrings and warns about acts named there but missing from "
      "`MODELLED`.")
    w("* **Articles.** For each modelled act, the denominator is the list of articles of the "
      "latest consolidated version in force on CELLAR (or of the original text when the act was "
      "never consolidated), annexes and deleted articles excluded, cached under "
      "`tools/coverage/data/articles/` by `tools/coverage/articles.py`. The numerator is the "
      "hand-reviewed list in `tools/coverage/articles/*.json` "
      "(conventions in `tools/coverage/articles/README.md`): an article is *covered* when its "
      "operative content (rules, conditions, thresholds, time limits, exceptions, and for final "
      "provisions their dates and effects) is modelled, and *partly* covered when only some "
      "paragraphs or points are; partly covered articles do not count as covered, and articles "
      "cited for context only count as neither. CI (`tools/coverage/check_articles.py`) checks "
      "that every covered or partly covered article is in the act's article list and is cited "
      "(\"Art. N\", \"Arts. N to M\", ...) in one of the act's Lean modules. Acts without an "
      "article list show a blank Articles column and are left out of the article figures.")
    w("* **Citations.** Distinct works whose `cdm:work_cites_work` points to the act, by sector of "
      "the citing work (3 legislation, 6 case law). Shown as acts/case law in the chapter files.")
    w("")
    w("### Caveats")
    w("")
    w("* CELLAR metadata has errors: in-force flags lag behind repeals with deferred effect (see "
      "`tools/crossref/overrides.json`), some acts lack directory codes or authors, and the REP/LIE "
      "flag is sometimes wrong (a few REP acts are pure amending acts, caught by the title filter "
      "only when the title says so). The counts are therefore approximate, to a few per cent.")
    w("* \"In force\" in CELLAR means not repealed and not expired. It includes acts that are in "
      "force but not yet applicable, acts whose effects are spent (e.g. one-off financial "
      "measures), and old acts never formally repealed.")
    w("* Directives are counted as EU acts, not national transpositions.")
    w("* Decisions (CELEX type D), Treaty provisions and soft law are out of scope, though the "
      "repository models some (Council voting under Art. 16(4) TEU, adequacy decisions, the de "
      "minimis Notice).")
    w(f"* Groups outside the main list: {len(other)} acts with no Council, Commission or ECB author in CELLAR.")
    w("* Reference figures: the EUR-Lex statistics pages (https://eur-lex.europa.eu/statistics/) "
      "count acts adopted, repealed and expired per year, split into basic and amending acts, but "
      "give no total in force. Consistency checks made instead: the counts by type and author "
      "match direct COUNT queries on CELLAR; repealed acts (Directive 95/46, 85/374, 2008/48, "
      "2007/64, Regulation 1371/2007) are out and their successors in; the main list gains "
      "26 to 90 acts per adoption year since 2018, in line with the 50 to 80 basic legislative "
      "acts the EU adopts in a typical year.")
    if warnings:
        w("")
        w("### Warnings from the docstring scan")
        w("")
        for x in warnings:
            w(f"* {x}")
    w("")
    w("### Excluded acts")
    w("")
    w(", ".join(f"{c} ({why})" for c, why in sorted(excluded.items())) + ".")
    w("")

    # chapter files
    d = os.path.join(ROOT, "coverage")
    os.makedirs(d, exist_ok=True)
    for old in os.listdir(d):
        if old.endswith(".md"):
            os.remove(os.path.join(d, old))
    for ch in chapters:
        xs = sorted([a for a in main if a["chapter"] == ch], key=lambda a: (a["subchapter"], a["celex"]))
        cs = [a for a in com if a["chapter"] == ch]
        title = labels.get(ch, "Unclassified (no directory code)")
        o = [f"# {ch} {title}", "", f"[Back to COVERAGE.md](../COVERAGE.md). Generated on {DATE}; do not edit by hand.", ""]
        k = status_counts(xs)
        x = art_stats(xs)
        o.append(f"{len(xs)} basic acts of the Parliament and Council or of the Council: "
                 + ", ".join(f"{k[s]} {LABEL[s]}" for s in STATUSES) + f" (formalised in Lean: {pct(k['formalised'] + k['partial'], len(xs))}). "
                 + (f"Articles: {x['covered']:,} of {x['total']:,} covered ({pct(x['covered'], x['total'])}), "
                    f"{x['partly']:,} partly, in the {x['listed']} of {x['modelled']} modelled acts that have an "
                    f"article list; {x['complete']} complete. " if x["listed"] else "")
                 + f"Cross-references checked, not counted as coverage: {sum(1 for a in xs if a['xref'])}. "
                 + f"Commission acts in this chapter: {len(cs)}.")
        o.append("")
        o.append("Citations: acts/case law. Other chapters: all chapters of the act's directory codes. "
                 "Articles: articles covered/articles in force (see Methodology in COVERAGE.md); "
                 "blank when the act has no article list.")
        o.append("")
        cur = None
        for a in xs:
            if a["subchapter"] != cur:
                cur = a["subchapter"]
                sub = [b for b in xs if b["subchapter"] == cur]
                o += ["", f"## {cur[:2]}.{cur[2:]} {labels.get(cur, '')}".rstrip() if cur else "## (no subchapter)", "",
                      f"{len(sub)} acts, {sum(1 for b in sub if b['status'] == 'todo')} to do.", "",
                      "| CELEX | Act | By | Short title | Chapters | Citations | Articles | Status |",
                      "|---|---|---|---|---|---:|---|---|"]
            o.append(act_row(a, ("celex", "act", "by", "title", "chapters", "cit", "articles", "status")))
        if cs:
            top = sorted(cs, key=lambda a: -(a["cit3"] + a["cit6"]))[:15]
            o += ["", "## Most cited Commission acts of this chapter", "",
                  f"The 15 most cited of {len(cs)}; the full list is in `tools/coverage/data/acts.tsv`.", "",
                  "| CELEX | Act | By | Short title | Chapters | Citations | Articles | Status |",
                  "|---|---|---|---|---|---:|---|---|"]
            o += [act_row(a, ("celex", "act", "by", "title", "chapters", "cit", "articles", "status")) for a in top]
        o.append("")
        with open(os.path.join(d, f"{slug(ch, labels)}.md"), "w") as f:
            f.write("\n".join(o))

    with open(os.path.join(DATA, "acts.tsv"), "w") as f:
        f.write("celex\tact\tgroup\tby\tresource_type\tstatus\tprimary_code\tchapter\tcodes\tcited_by_acts\tcited_in_case_law\ttitle\n")
        for a in sorted(acts, key=lambda a: a["celex"]):
            f.write("\t".join([a["celex"], act_number(a["celex"]), a["group"], a["by"], ",".join(sorted(a["rt"])),
                               a["status"], primary_code(a["codes"]), a["chapter"], ",".join(sorted(a["codes"])),
                               str(a["cit3"]), str(a["cit6"]), a["title"].replace("\t", " ")]) + "\n")

    # extras.py reads acts.tsv, so it runs after it is written
    out[methodology_at:methodology_at] = extras.run(modelled=MODELLED, date=DATE).rstrip("\n").split("\n") + [""]
    with open(os.path.join(ROOT, "COVERAGE.md"), "w") as f:
        f.write("\n".join(out))


def bar(n, d, width=40):
    k = round(width * n / d) if d else 0
    if n and not k:
        k = 1
    return "[" + "#" * k + "." * (width - k) + "]"


def complete_chapters(main, labels=None):
    """Chapters none of whose acts is still to do."""
    chs = sorted({a["chapter"] for a in main})
    out = []
    for ch in chs:
        xs = [a for a in main if a["chapter"] == ch]
        if xs and all(a["status"] != "todo" for a in xs):
            out.append(f"{ch} {labels.get(ch, '')}".strip() if labels else ch)
    return out


def progress_svg(main, dark=False):
    """A progress card for the README (light or dark variant)."""
    n = len(main)
    c = status_counts(main)
    f, pa = c["formalised"], c["partial"]
    done = f + pa
    st = art_stats(main)
    comp = st["complete"]
    core = f - comp
    xr = sum(1 for a in main if a["xref"])
    step = 50 if done < 200 else 100
    goal = (done // step + 1) * step
    bg, border = ("#0d1117", "#30363d") if dark else ("#ffffff", "#d0d7de")
    ink, muted, track = ("#e6edf3", "#8b949e", "#21262d") if dark else ("#1f2328", "#6e7781", "#eef1f4")
    dgreen, green, amber, blue = (("#2ea043", "#7ee787", "#d29922", "#4493f8") if dark
                                  else ("#1a5e2a", "#7cc68a", "#c98a12", "#2457c5"))
    W, x0, bw = 640, 32, 576
    sans = "-apple-system, BlinkMacSystemFont, 'Segoe UI', Helvetica, Arial, sans-serif"
    serif = "Georgia, 'Times New Roman', serif"
    def num(v):
        return f"{v:,}"
    def seg(x, w, col):
        return f'<rect x="{x:.2f}" y="176" width="{w:.2f}" height="18" fill="{col}"/>' if w > 0 else ""
    ws = [max(bw * k / n, 3 if k else 0) for k in (comp, core, pa)]
    xs = [x0, x0 + ws[0], x0 + ws[0] + ws[1]]
    full = complete_chapters(main)
    notes = [f"Basic regulations and directives in force on {DATE}.",
             "Articles: covered articles of the started acts, from their consolidated texts."]
    if full:
        notes.append(f'Chapters with every act started: {", ".join(full)} (of 20).')
    ex = json.load(open(os.path.join(DATA, "extras.json")))
    tr, cx = ex["treaties"], ex["crossref"]["all"]
    rows = [("Commission acts modelled", ex["commission"]["modelled"], ex["commission"]["total"]),
            ("TFEU articles cited", tr["TFEU"]["cited"], tr["TFEU"]["total"]),
            ("TEU articles cited", tr["TEU"]["cited"], tr["TEU"]["total"]),
            ("Charter articles cited", tr["Charter"]["cited"], tr["Charter"]["total"]),
            ("Euratom Treaty articles cited", tr["Euratom"]["cited"], tr["Euratom"]["total"]),
            ("Acts with cross-references checked", xr, n),
            ("Dangling-reference candidates reviewed", cx["reviewed"], cx["operative_candidates"])]
    H = 350 + 20 * len(notes) + 60 + 26 * len(rows) + 24
    legend = [(dgreen, f"{num(comp)} complete", 0), (green, f"{num(core)} core provisions", 130),
              (amber, f"{num(pa)} partial", 310), (track, f"{num(n - done)} to do", 430)]
    out = [
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}" role="img" '
        f'aria-label="{done} of {n} EU acts started in Lean ({pct(done, n)}), {comp} complete; {alt_articles(main)}">',
        f'<rect x="1" y="1" width="{W - 2}" height="{H - 2}" rx="18" fill="{bg}" stroke="{border}" stroke-width="1.5"/>',
        f'<text x="{x0}" y="56" font-family="{serif}" font-size="26" fill="{ink}">EU law in Lean: {num(n)} acts in force</text>',
        f'<text x="{x0}" y="118" font-family="{serif}" font-size="44" fill="{ink}">{100 * done / n:.1f}%</text>',
        f'<text x="{x0}" y="146" font-family="{sans}" font-size="15" fill="{muted}">acts started ({num(done)} of {num(n)})</text>',
        f'<text x="{x0 + 300}" y="118" font-family="{serif}" font-size="44" fill="{ink}">{100 * st["covered"] / st["total"]:.1f}%</text>',
        f'<text x="{x0 + 300}" y="146" font-family="{sans}" font-size="15" fill="{muted}">of their articles covered ({num(st["covered"])} of {num(st["total"])})</text>',
        '<defs><clipPath id="bar"><rect x="32" y="176" width="576" height="18" rx="9"/></clipPath></defs>',
        f'<rect x="{x0}" y="176" width="{bw}" height="18" rx="9" fill="{track}"/>',
        f'<g clip-path="url(#bar)">{seg(xs[0], ws[0], dgreen)}{seg(xs[1], ws[1], green)}{seg(xs[2], ws[2], amber)}</g>',
    ]
    for col, label, dx in legend:
        stroke = f' stroke="{border}"' if col == track else ""
        out.append(f'<rect x="{x0 + dx}" y="214" width="13" height="13" rx="3" fill="{col}"{stroke}/>')
        out.append(f'<text x="{x0 + dx + 20}" y="226" font-family="{sans}" font-size="15" fill="{ink}">{label}</text>')
    out += [f'<text x="{x0}" y="{262 + 20 * i}" font-family="{sans}" font-size="14" fill="{muted}">{t}</text>'
            for i, t in enumerate(notes)]
    y = 262 + 20 * len(notes) + 30
    out.append(f'<line x1="{x0}" y1="{y - 8}" x2="{x0 + bw}" y2="{y - 8}" stroke="{border}"/>')
    out.append(f'<text x="{x0}" y="{y + 18}" font-family="{serif}" font-size="19" fill="{ink}">Beyond basic acts</text>')
    y += 46
    for label, k, d in rows:
        w = max(150 * k / d, 2 if k else 0)
        out += [f'<text x="{x0}" y="{y}" font-family="{sans}" font-size="14" fill="{ink}">{label}</text>',
                f'<rect x="{x0 + 300}" y="{y - 10}" width="150" height="10" rx="5" fill="{track}"/>',
                f'<rect x="{x0 + 300}" y="{y - 10}" width="{w:.2f}" height="10" rx="5" fill="{blue}"/>',
                f'<text x="{x0 + 462}" y="{y}" font-family="{sans}" font-size="14" fill="{muted}">{num(k)} of {num(d)}</text>']
        y += 26
    cl = ex["case_law"]["distinct"]
    out.append(f'<text x="{x0}" y="{y}" font-family="{sans}" font-size="14" fill="{muted}">Also: {num(cl)} CJEU judgments cited; '
               f'{cx["hand_verified"]} stale references confirmed by hand.</text>')
    y += 44
    out += [
        f'<text x="{x0}" y="{y}" font-family="{sans}" font-size="16" fill="{ink}">Next milestone: '
        f'<tspan font-weight="700">{num(goal)}</tspan> acts started, {num(goal - done)} to go</text>',
        f'<rect x="{x0}" y="{y + 16}" width="200" height="8" rx="4" fill="{track}"/>',
        f'<rect x="{x0}" y="{y + 16}" width="{200 * done / goal:.2f}" height="8" rx="4" fill="{blue}"/>',
        "</svg>",
    ]
    return "\n".join(out) + "\n"


def alt_articles(main):
    st = art_stats(main)
    return (f"articles: {st['covered']} of {st['total']} in modelled acts covered "
            f"({pct(st['covered'], st['total'])}), {st['complete']} acts complete")


def write_readme_progress(main):
    """Rewrite the progress block of README.md between its two markers."""
    n = len(main)
    c = status_counts(main)
    done = c["formalised"] + c["partial"]
    share = 100 * done / n if n else 0
    badge = (f"https://img.shields.io/badge/EU%20law%20formalised%20in%20Lean-"
             f"{done}%20of%20{n}%20acts%20%28{share:.1f}%25%29-blue")
    d = os.path.join(ROOT, "docs")
    os.makedirs(d, exist_ok=True)
    for name, dark in (("progress.svg", False), ("progress-dark.svg", True)):
        with open(os.path.join(d, name), "w") as fh:
            fh.write(progress_svg(main, dark))
    block = [
        "<!-- progress:start (generated by tools/coverage/coverage.py, do not edit) -->",
        "<a href=\"COVERAGE.md\"><picture>",
        "  <source media=\"(prefers-color-scheme: dark)\" srcset=\"docs/progress-dark.svg\">",
        f"  <img alt=\"Progress: {done} of {n} EU acts started in Lean ({pct(done, n)}); {alt_articles(main)}\" src=\"docs/progress.svg\" width=\"640\">",
        "</picture></a>",
        "",
        f"Out of the {n} basic regulations and directives of the Parliament and Council or of the "
        f"Council in force on {DATE}. Only formalisation in Lean counts: acts whose cross-references "
        "were checked but whose rules are not formalised count as to do. The article figure counts "
        "only the articles of modelled acts that have an article list. Details and the list of "
        "acts in [COVERAGE.md](COVERAGE.md).",
        "<!-- progress:end -->",
    ]
    path = os.path.join(ROOT, "README.md")
    text = open(path).read()
    start = text.find("<!-- progress:start")
    end = text.find("<!-- progress:end -->")
    if start < 0 or end < 0:
        log("WARNING: README.md has no progress markers; progress bar not written")
        return
    end += len("<!-- progress:end -->")
    with open(path, "w") as f:
        f.write(text[:start] + "\n".join(block) + text[end:])


def write_modules():
    """Write MODULES.md: every modelled act grouped by area, from the MODELLED table."""
    by_area = {}
    for c, (status, mods, scope) in MODELLED.items():
        area = mods.split("/")[0].split(",")[0].strip()
        name = act_number(c)
        by_area.setdefault(area, []).append((name, c, status, mods, scope))
    out = [
        "# Modules",
        "",
        "<!-- generated by tools/coverage/coverage.py from the MODELLED table, do not edit -->",
        "",
        f"Every act modelled in Lean, grouped by folder of `EuLawLean/` ({len(MODELLED)} acts). "
        "The description of each act is its entry in the `MODELLED` table of "
        "`tools/coverage/coverage.py`; modelling assumptions are stated in the docstring of each "
        "module, and article coverage is in [COVERAGE.md](COVERAGE.md).",
        "",
        " · ".join(f"[{k}](#{k.lower()})" for k in sorted(by_area)),
        "",
    ]
    for area in sorted(by_area):
        out += [f"## {area}", "", "| Act | Status | Modules | What is modelled |", "|---|---|---|---|"]
        for name, c, status, mods, scope in sorted(by_area[area], key=lambda r: r[3]):
            link = f"[{name.replace('|', '/')}](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:{c})"
            out.append(f"| {link} | {status} | `{mods}` | {scope.replace('|', '/')} |")
        out.append("")
    with open(os.path.join(ROOT, "MODULES.md"), "w") as f:
        f.write("\n".join(out))


def main():
    t0 = time.time()
    raw, labels, repertoire = load()
    ovr = overrides()
    xref = crossref_domains()
    excluded, acts = {}, []
    for c, a in raw.items():
        # CELLAR often keeps several end-of-validity dates (one per amendment); the latest counts
        eov = max(a["eov"]) if a["eov"] else "9999-12-31"
        if eov < TODAY:
            excluded[c] = f"end of validity {eov}"
            continue
        if c in ovr and not ovr[c].get("inForce", True) and ovr[c].get("effective", "") <= TODAY:
            excluded[c] = "override: not in force"
            continue
        if not re.match(r"^3\d{4}[RL]\d{4}$", c):
            excluded[c] = "CELEX with suffix"
            continue
        if AMEND_RE.match(subject(a["title"])):
            excluded[c] = "title: amending act"
            continue
        fill_agents(a)
        a["group"] = group_of(a)
        a["by"] = adopter(a)
        a["short"] = short_title(a["title"]) if a["title"] else "(no English title)"
        a["chapter"] = chapter_of(a)
        a["subchapter"] = subchapter_of(a)
        a["subname"] = labels.get(a["subchapter"], "")
        a["xref"] = xref.get(c, [])
        if c in MODELLED:
            a["status"] = MODELLED[c][0]
            a["art"] = articles.summary(c)
            if a["status"] == "partial" and a["art"] and a["art"]["complete"]:
                log(f"WARNING: {c} is partial in MODELLED but every article is covered")
        else:
            a["status"] = "todo"
            a["art"] = None
        acts.append(a)
    in_scope = {a["celex"] for a in acts}
    warnings = []
    for c, files in sorted(heading_acts().items()):
        if c in in_scope and c not in MODELLED:
            warnings.append(f"{c} is named in a module heading ({', '.join(sorted(files))}) but is not in MODELLED")
    for x in warnings:
        log("WARNING:", x)
    runtime = (f"Run: {stats['requests']} uncached SPARQL requests, "
               f"{time.time() - t0:.0f} s (cached reruns take a few seconds).")
    write(acts, labels, repertoire, excluded, warnings)
    write_readme_progress([a for a in acts if a["group"] == "main"])
    write_modules()
    main_acts = [a for a in acts if a["group"] == "main"]
    log(f"{len(raw)} REP acts from CELLAR, {len(excluded)} excluded, {len(acts)} in scope, "
        f"{len(main_acts)} in the main list; {status_counts(main_acts)}")
    log(runtime)


if __name__ == "__main__":
    main()
