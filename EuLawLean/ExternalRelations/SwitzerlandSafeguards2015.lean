import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Time.Reg1182_71Periods
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology

/-!
# Regulation (EU) 2015/1145: safeguard measures under the EEC-Swiss Agreement

Source: Regulation (EU) 2015/1145 of the European Parliament and of the Council of 8 July 2015
on the safeguard measures provided for in the Agreement between the European Economic Community
and the Swiss Confederation (codification), OJ L 191, 17.7.2015, p. 1, ELI
<http://data.europa.eu/eli/reg/2015/1145/oj>, version 32015R1145 (unamended), text retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/32015R1145>) on 23 December 2026.

## Legal status on 23 December 2026

* In force since 6 August 2015 (Art. 9: the twentieth day following publication on 17 July
  2015). The act was never amended and has no consolidated CELEX version.
* The Agreement between the European Economic Community and the Swiss Confederation was signed
  in Brussels on 22 July 1972 (recital 2; OJ L 300, 31.12.1972, p. 189). This Regulation lays
  down the detailed rules for implementing the safeguard clauses and precautionary measures in
  Arts. 22 to 27 of the Agreement (recital 3).
* The act codifies and repeals Regulation (EEC) No 2841/72 (OJ L 300, 31.12.1972, p. 284),
  which had been amended by Regulation (EEC) No 643/90 and by point 1 of the Annex to
  Regulation (EU) No 37/2014 (Annex I). References to the repealed Regulation are read with the
  correlation table in Annex II (Art. 8).

## Provisions modelled (Art. 1 to Art. 9)

* Art. 1: the Commission may refer a matter to the Joint Committee for the measures provided
  for in Agreement Arts. 22, 24, 24a and 26; Arts. 23, 25 and 27 are proved not to be among
  them. Where necessary, the measures are adopted by the examination procedure of Art. 6(2),
  and the Commission informs the Member States of a decision to refer.
* Art. 2: the two routes for a practice under Agreement Art. 23: paragraph 1, own initiative
  or a Member State request, a compatibility decision and, where necessary, safeguard measures
  by the examination procedure of Art. 6(2); paragraph 2, a practice allowing measures against
  the Union, a decision on compatibility with the principles of the Agreement and, where
  necessary, recommendations. The two routes are proved distinct.
* Art. 3: for a practice under Agreement Art. 25, the procedures of Council Regulation (EC)
  No 597/2009 and Council Regulation (EC) No 1225/2009 apply, recorded as data.
* Art. 4: where exceptional circumstances require immediate action in the situations under
  Agreement Arts. 24, 24a and 26, or for export aids with a direct and immediate effect on
  trade, the precautionary measures of point (e) of Agreement Art. 27(3) may be adopted by the
  examination procedure of Art. 6(2) or, in cases of urgency, by Art. 6(3). The two procedure
  branches are proved distinct. Paragraph 2 requires a decision on a Member State request
  within a maximum period of 5 working days of its receipt, computed with Regulation
  (EEC, Euratom) No 1182/71 working days.
* Art. 5: notification to the Joint Committee by the Union under Agreement Art. 27(2) is the
  responsibility of the Commission.
* Art. 6: the Commission is assisted by the Committee on Safeguards established by Art. 3(1)
  of Regulation (EU) 2015/478, a committee within the meaning of Regulation (EU) No 182/2011.
  Paragraph 2 refers to Art. 5 of that Regulation (examination procedure); paragraph 3 refers
  to Art. 8 in conjunction with Art. 5 (immediately applicable acts). The two referenced
  articles are proved distinct, and the examination no-opinion route for a non-sensitive
  subject is linked to the comitology model.
* Art. 7: the Commission includes information on the implementation of this Regulation in its
  annual report on the application and implementation of trade defence measures presented to
  the European Parliament and the Council pursuant to Art. 22a of Regulation (EC) No 1225/2009.
* Art. 8: Regulation (EEC) No 2841/72 is repealed; Annex I lists Regulation (EEC) No 643/90
  and point 1 of the Annex to Regulation (EU) No 37/2014. References to the repealed Regulation
  are construed as references to this Regulation and read with the correlation table of
  Annex II: old Arts. 1 to 4 map to new Arts. 1 to 4, old Art. 6 to new Art. 5, old Art. 7 to
  new Art. 6, old Art. 8 to new Art. 7, and new Arts. 8 and 9 have no predecessor. The table
  is modelled and its target articles are proved to be 1 to 9 in order.
* Art. 9: entry into force on the twentieth day following publication in the Official Journal
  of the European Union; publication on 17 July 2015 gives 6 August 2015, proved equal to the
  Official Journal default rule of Art. 297 TFEU.

## Assumptions and readings

* The articles of the Agreement are referenced as data.
* Entry into force is a fixed day, not a period moved under Art. 3(4) of Regulation 1182/71
  (the institutions' practice); 6 August 2015 is a Thursday, so no adjustment arises here.
* The 5 working days of Art. 4(2) are counted under Regulation 1182/71 Art. 3(3): the day of
  receipt is excluded and Saturdays, Sundays and public holidays are not counted. Public
  holidays are a parameter.
-/

namespace EuLaw.ExternalRelations.SwitzerlandSafeguards2015

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Joint Committee reference -/

/-- Art. 1: the Agreement articles for which the Commission may refer to the Joint
Committee. -/
def referenceArticles : List String := ["22", "24", "24a", "26"]

theorem referenceArticles_length : referenceArticles.length = 4 := rfl
theorem art22_referable : "22" ∈ referenceArticles := by decide
theorem art24_referable : "24" ∈ referenceArticles := by decide
theorem art24a_referable : "24a" ∈ referenceArticles := by decide
theorem art26_referable : "26" ∈ referenceArticles := by decide
theorem art23_not_referable : "23" ∉ referenceArticles := by decide
theorem art25_not_referable : "25" ∉ referenceArticles := by decide
theorem art27_not_referable : "27" ∉ referenceArticles := by decide

/-- Art. 1: measures adopted after a Joint Committee reference follow the examination
procedure of Art. 6(2). -/
def referralProcedure : String := "Art. 6(2) examination procedure"

/-- Art. 1: the Commission informs the Member States of a decision to refer. -/
def commissionInformsMemberStates : Bool := true

theorem referral_informs_member_states : commissionInformsMemberStates = true := rfl

/-! ## Art. 2: the two Art. 23 routes -/

/-- Art. 2(1): for a practice under Agreement Art. 23 justifying Union measures, the
Commission examines the case on its own initiative or at a Member State request and decides
compatibility; where necessary, safeguard measures follow the examination procedure. -/
def art23UnionRoute : String := "Art. 6(2) examination procedure"

/-- Art. 2(1): the two ways the Commission may start its examination. -/
def art23InitiationSources : List String := ["own initiative", "Member State request"]

/-- Art. 2(2): for a practice under Agreement Art. 23 that may cause measures against the
Union, the Commission decides compatibility with the Agreement's principles and, where
necessary, formulates recommendations. -/
def art23DefensiveRoute : String := "compatibility decision and recommendations"

theorem art23UnionRoute_distinct_defensive : art23UnionRoute ≠ art23DefensiveRoute := by decide
theorem art23InitiationSources_length : art23InitiationSources.length = 2 := rfl
theorem art23OwnInitiative : "own initiative" ∈ art23InitiationSources := by decide
theorem art23MemberStateRequest : "Member State request" ∈ art23InitiationSources := by decide
theorem art23_not_in_art1_reference : "23" ∉ referenceArticles := by decide

/-! ## Art. 3: the Art. 25 trade-defence route -/

/-- Art. 3: the trade-defence Regulations applied to a practice under Agreement Art. 25. -/
def tradeDefenceRegulations : List String := ["597/2009", "1225/2009"]

theorem tradeDefenceRegulations_length : tradeDefenceRegulations.length = 2 := rfl
theorem regulation597 : "597/2009" ∈ tradeDefenceRegulations := by decide
theorem regulation1225 : "1225/2009" ∈ tradeDefenceRegulations := by decide
theorem art25_not_in_art1_reference : "25" ∉ referenceArticles := by decide

/-! ## Art. 4: immediate action, procedure branches and the working-day deadline -/

/-- Art. 4(1): the Agreement situations in which exceptional circumstances may require
immediate action. -/
def immediateSituationArticles : List String := ["24", "24a", "26"]

theorem immediateSituationArticles_length : immediateSituationArticles.length = 3 := rfl
theorem art24_immediate : "24" ∈ immediateSituationArticles := by decide
theorem art24a_immediate : "24a" ∈ immediateSituationArticles := by decide
theorem art26_immediate : "26" ∈ immediateSituationArticles := by decide
theorem art22_not_immediate : "22" ∉ immediateSituationArticles := by decide
theorem art23_not_immediate : "23" ∉ immediateSituationArticles := by decide
theorem art25_not_immediate : "25" ∉ immediateSituationArticles := by decide

/-- Art. 4(1): the precautionary measures are those provided for in point (e) of Agreement
Art. 27(3). -/
def precautionaryMeasureBasis : String := "Agreement Art. 27(3)(e)"

/-- Art. 4(1): immediate action is available in the listed Agreement situations or in the
case of export aids with a direct and immediate effect on trade. -/
def immediateActionAllowed (agreementArticle : String)
    (exportAidsDirectImmediate : Bool) : Bool :=
  immediateSituationArticles.contains agreementArticle || exportAidsDirectImmediate

theorem immediate_art24_without_export : immediateActionAllowed "24" false = true := by decide
theorem immediate_art24a_without_export : immediateActionAllowed "24a" false = true := by decide
theorem immediate_art26_without_export : immediateActionAllowed "26" false = true := by decide
theorem art22_not_immediate_without_export :
    immediateActionAllowed "22" false = false := by decide
theorem art23_not_immediate_without_export :
    immediateActionAllowed "23" false = false := by decide
theorem art25_not_immediate_without_export :
    immediateActionAllowed "25" false = false := by decide
theorem export_aids_allow_other_article : immediateActionAllowed "23" true = true := by decide

/-- Art. 4(1): the ordinary immediate-action branch follows the examination procedure of
Art. 6(2), the urgency branch the procedure of Art. 6(3). -/
def procedure (urgency : Bool) : String :=
  if urgency then "Art. 6(3) with Art. 8 of Regulation 182/2011"
  else "Art. 6(2) with Art. 5 of Regulation 182/2011"

theorem ordinary_procedure :
    procedure false = "Art. 6(2) with Art. 5 of Regulation 182/2011" := rfl
theorem urgent_procedure :
    procedure true = "Art. 6(3) with Art. 8 of Regulation 182/2011" := rfl
theorem branches_distinct : procedure false ≠ procedure true := by decide

/-- Art. 6(2): the examination procedure references Art. 5 of Regulation (EU) No 182/2011. -/
def examinationArticle : Nat := 5

/-- Art. 6(3): the urgency procedure references Art. 8 of Regulation (EU) No 182/2011 in
conjunction with Art. 5 thereof. -/
def urgencyArticle : Nat := 8

theorem committee_articles_distinct : examinationArticle ≠ urgencyArticle := by decide
theorem urgency_includes_examination : urgencyArticle = 8 ∧ examinationArticle = 5 := by decide

/-- Art. 4(2): the last day of the maximum period of 5 working days from receipt of a
Member State request, counted under Regulation 1182/71 Art. 3(1) and (3). -/
def requestDecisionDeadline (hol : List Date) (receipt : Date) : Nat :=
  workingDaysPeriodEnd hol receipt 5

theorem requestDecision_isWorking (hol : List Date) (receipt : Date) :
    isWorkingDay hol (requestDecisionDeadline hol receipt) = true :=
  workingDaysPeriodEnd_isWorking hol receipt 5 (by decide)

theorem requestDecision_atLeast_five_days (hol : List Date) (receipt : Date) :
    receipt.toDays + 5 ≤ requestDecisionDeadline hol receipt :=
  le_nthWorkingDayAfter hol 5 receipt.toDays

theorem requestDecision_after_receipt (hol : List Date) (receipt : Date) :
    receipt.toDays < requestDecisionDeadline hol receipt := by
  have := requestDecision_atLeast_five_days hol receipt
  omega

/-! ## Art. 5: notification to the Joint Committee -/

/-- Art. 5: the Commission is responsible for notification under Agreement Art. 27(2). -/
def notifyingAuthority : String := "the Commission"

/-- Art. 5: the Agreement provision requiring notification. -/
def notificationArticle : String := "27(2)"

theorem notifying_authority_commission : notifyingAuthority = "the Commission" := rfl
theorem notification_article : notificationArticle = "27(2)" := rfl
theorem art27_not_in_art1_reference : "27" ∉ referenceArticles := by decide

/-! ## Art. 6: the committee and the comitology references -/

/-- Art. 6(1): the committee assisting the Commission. -/
def committeeName : String := "Committee on Safeguards"

/-- Art. 6(1): the Regulation establishing the Committee on Safeguards. -/
def committeeEstablishingRegulation : String := "2015/478"

/-- Art. 6(1): Article 3(1) of Regulation (EU) 2015/478 establishes the committee. -/
def committeeEstablishingArticle : Nat := 3
def committeeEstablishingParagraph : Nat := 1

/-- Art. 6(1): the framework Regulation for the committee. -/
def comitologyRegulation : String := "182/2011"

theorem committee_establishing_basis :
    committeeEstablishingArticle = 3 ∧ committeeEstablishingParagraph = 1 := by decide
theorem committee_regulation : committeeEstablishingRegulation = "2015/478" := rfl
theorem committee_framework : comitologyRegulation = "182/2011" := rfl
theorem committee_name : committeeName = "Committee on Safeguards" := rfl

/-- Art. 6(1): a bilateral safeguard measure under the Agreement is an ordinary subject,
not a definitive multilateral safeguard measure. -/
def safeguardSubject : EuLaw.Institutions.Comitology.Subject := .other

theorem safeguardSubject_not_multilateral :
    safeguardSubject ≠ .multilateralSafeguard := by decide
theorem safeguardSubject_not_sensitive : safeguardSubject.sensitive = false := by decide

/-- Art. 6(2) and Regulation 182/2011 Art. 5(4): for an ordinary safeguard subject, where
the committee delivers no opinion and no simple majority opposes the draft, the Commission
may adopt it. -/
theorem noOpinion_may_adopt (b : EuLaw.Institutions.Ballot)
    (h : EuLaw.Institutions.Comitology.examinationOpinion true b = .noOpinion)
    (hm : ¬ EuLaw.Institutions.Comitology.MajorityOpposes b) :
    EuLaw.Institutions.Comitology.examinationOutcome ⟨.other, false, true⟩ b = .mayAdopt := by
  apply EuLaw.Institutions.Comitology.noOpinion_mayAdopt
  · exact h
  · intro hb
    rcases hb with h1 | h2 | h3
    · simp [EuLaw.Institutions.Comitology.Subject.sensitive] at h1
    · simp at h2
    · exact hm h3

/-! ## Art. 7: the annual report -/

/-- Art. 7: the recipients of the annual report on trade defence measures. -/
def annualReportRecipients : List String := ["European Parliament", "Council"]

/-- Art. 7: the report obligation under Regulation (EC) No 1225/2009. -/
def annualReportBasis : String := "Art. 22a of Regulation (EC) No 1225/2009"

theorem annualReportRecipients_length : annualReportRecipients.length = 2 := rfl
theorem annualReportToParliament : "European Parliament" ∈ annualReportRecipients := by decide
theorem annualReportToCouncil : "Council" ∈ annualReportRecipients := by decide

/-! ## Art. 8: repeal and the correlation table -/

/-- Art. 8: the repealed Regulation (EEC) No 2841/72. -/
def repealedRegulation : String := "2841/72"

theorem repeal_string : repealedRegulation = "2841/72" := rfl

/-- Annex I: the amending acts to the repealed Regulation, with the extent of the amendment
listed for each. -/
def annexIAmendments : List (String × String) :=
  [("643/90", "whole Regulation"), ("37/2014", "point 1 of the Annex")]

theorem annexIAmendments_length : annexIAmendments.length = 2 := rfl
theorem annexI_643 : ("643/90", "whole Regulation") ∈ annexIAmendments := by decide
theorem annexI_37 : ("37/2014", "point 1 of the Annex") ∈ annexIAmendments := by decide

/-- Annex II: the correlation table, old article of Regulation (EEC) No 2841/72 to article
of this Regulation (`none` where the old column has a dash). -/
def correlationPairs : List (Option String × String) :=
  [(some "1", "1"), (some "2", "2"), (some "3", "3"), (some "4", "4"),
   (some "6", "5"), (some "7", "6"), (some "8", "7"),
   (none, "8"), (none, "9")]

theorem correlationPairs_length : correlationPairs.length = 9 := rfl
theorem oldArt1_maps_new1 : (some "1", "1") ∈ correlationPairs := by decide
theorem oldArt4_maps_new4 : (some "4", "4") ∈ correlationPairs := by decide
theorem oldArt6_maps_new5 : (some "6", "5") ∈ correlationPairs := by decide
theorem oldArt7_maps_new6 : (some "7", "6") ∈ correlationPairs := by decide
theorem oldArt8_maps_new7 : (some "8", "7") ∈ correlationPairs := by decide
theorem newArt8_no_predecessor : (none, "8") ∈ correlationPairs := by decide
theorem newArt9_no_predecessor : (none, "9") ∈ correlationPairs := by decide
theorem oldArt5_not_in_table :
    correlationPairs.filter (fun p => p.1 == some "5") = [] := by decide
theorem correlation_targets :
    correlationPairs.map (fun p => p.2) = ["1", "2", "3", "4", "5", "6", "7", "8", "9"] := rfl

/-! ## Art. 9: publication and entry into force -/

/-- Art. 9: publication in OJ L 191 of 17 July 2015. -/
def publication : Date := ⟨2015, 7, 17⟩

/-- Art. 9: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

theorem publication_valid : publication.Valid := by decide
theorem entryIntoForce_eq : entryOn publication = ⟨2015, 8, 6⟩ := by decide
theorem entry_after_publication : publication < entryOn publication := by decide
theorem entryIntoForce_eq_default :
    entryOn publication = EuLaw.Institutions.OfficialJournal.entryIntoForce publication none := by
  decide

/-- The Official Journal reference of this Regulation. -/
def ojRef : OJRef := .issue .L .main 191 publication 1

theorem ojRef_wellFormed : ojRef.wellFormed = true := by decide
theorem ojRef_cite : ojRef.cite = "OJ L 191, 17.7.2015, p. 1" := by decide
theorem eli_eq : eli .reg 2015 1145 = "http://data.europa.eu/eli/reg/2015/1145/oj" := by decide

/-- Art. 9 final sentence: binding in its entirety and directly applicable in all Member
States. -/
def directlyApplicableInAllMemberStates : Bool := true

theorem binding_and_directly_applicable :
    directlyApplicableInAllMemberStates = true := rfl

end EuLaw.ExternalRelations.SwitzerlandSafeguards2015
