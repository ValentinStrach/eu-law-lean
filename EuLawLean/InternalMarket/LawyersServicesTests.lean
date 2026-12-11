import EuLawLean.InternalMarket.LawyersServices

/-!
# Directive 77/249/EEC (lawyers' services): tests

Realistic cases run through `EuLaw.InternalMarket.LawyersServices`: recognition under the titles
of Art. 1(2), the reservations of Art. 1(1), the facts of 427/85 Commission v Germany and C-294/89
Commission v France, the professional conduct rules of Art. 4 and the transposition period of
Art. 8.
-/

namespace EuLaw.InternalMarket.LawyersServicesTests

open EuLaw.Time EuLaw.InternalMarket.LawyersServices

/-! ## Recognition (Arts. 1(2) and 2) -/

def belgianAvocat : Lawyer := ⟨.belgium, "Avocat", false⟩
def belgianAdvocaat : Lawyer := ⟨.belgium, "Advocaat", false⟩
def germanRA : Lawyer := ⟨.germany, "Rechtsanwalt", false⟩
def polishRadca : Lawyer := ⟨.poland, "Radca prawny", false⟩
def slovakCommercial : Lawyer := ⟨.slovakia, "Komerčný právnik", false⟩
def finnishAdvokat : Lawyer := ⟨.finland, "Advokat", false⟩
def cypriotLawyer : Lawyer := ⟨.cyprus, "Δικηγόρος", false⟩
def croatianLawyer : Lawyer := ⟨.croatia, "Odvjetnica", false⟩
def irishBarrister : Lawyer := ⟨.ireland, "Barrister", false⟩
def irishSolicitor : Lawyer := ⟨.ireland, "Solicitor", false⟩
def ukBarrister : Lawyer := ⟨.unitedKingdom, "Barrister", false⟩
def frenchNotaire : Lawyer := ⟨.france, "Notaire", false⟩

-- Art. 2: a Belgian avocat is recognised in France, a Belgian advocaat in the Netherlands.
#guard recognised .france belgianAvocat
#guard recognised .netherlands belgianAdvocaat
-- C-294/89, para. 11: a French national practising as an avocat in Belgium is covered in France;
-- nationality is not an input of the model.
#guard recognised .france belgianAvocat
-- Art. 2: services are provided in another Member State; a German Rechtsanwalt is established, not
-- providing services, in Germany.
#guard !recognised .germany germanRA
#guard recognised .austria germanRA
-- Art. 1(2): the second Polish, Slovak and Finnish designations, the Cypriot and Croatian ones.
#guard recognised .germany polishRadca
#guard recognised .czechia slovakCommercial
#guard recognised .sweden finnishAdvokat
#guard recognised .greece cypriotLawyer
#guard recognised .slovenia croatianLawyer
-- Art. 1(2): a title used in another State does not count; a notaire is not listed.
#guard !recognised .italy ⟨.germany, "Avocat", false⟩
#guard !recognised .belgium frenchNotaire
-- The United Kingdom is still listed but no longer a Member State (assumption).
#guard !recognised .ireland ukBarrister
#guard !recognised .unitedKingdom irishBarrister
#guard addressedTo .croatia
#guard !addressedTo .unitedKingdom

/-! ## Reservations and employed lawyers (Arts. 1(1) and 6) -/

def conveyancingReserved : HostLaw :=
  { reserves := fun a => a == .landDocuments || a == .estateDocuments }

-- Art. 1(1): Germany may reserve conveyancing and probate documents; an Irish solicitor may then
-- not draft a deed transferring land in Germany, but may still advise and represent.
#guard !mayPursue .germany conveyancingReserved irishSolicitor .landDocuments false
#guard !mayPursue .germany conveyancingReserved irishSolicitor .estateDocuments false
#guard mayPursue .germany conveyancingReserved irishSolicitor .advice false
#guard mayPursue .germany conveyancingReserved irishSolicitor .legalProceedings false
-- Art. 1(1): a "reservation" of advice has no effect.
#guard mayPursue .germany { reserves := fun _ => true } irishSolicitor .advice false
-- Without a reservation, conveyancing is open to the visiting lawyer.
#guard mayPursue .germany {} irishSolicitor .landDocuments false

def inHouseRA : Lawyer := { germanRA with employed := true }
def excludesInHouse : HostLaw := { excludesEmployed := true, establishedEmployedMayRepresent := false }

-- Art. 6: an in-house Rechtsanwalt may be excluded from representing his employer in court in a
-- host where established in-house lawyers may not do so.
#guard !mayPursue .france excludesInHouse inHouseRA .legalProceedings true
-- Art. 6: not when representing someone else, nor before public authorities.
#guard mayPursue .france excludesInHouse inHouseRA .legalProceedings false
#guard mayPursue .france excludesInHouse inHouseRA .publicAuthorities true
-- Art. 6: the exclusion is ineffective where established in-house lawyers may represent.
#guard mayPursue .france { excludesEmployed := true } inHouseRA .legalProceedings true

/-! ## Title (Art. 3) -/

-- Art. 3: a Rechtsanwalt in France uses his German title and names his Bar.
#guard TitleUse.compliant germanRA ⟨"Rechtsanwalt", some "Rechtsanwaltskammer München"⟩
-- Art. 3: not the French title, and not without the indication.
#guard !TitleUse.compliant germanRA ⟨"Avocat", some "Rechtsanwaltskammer München"⟩
#guard !TitleUse.compliant germanRA ⟨"Rechtsanwalt", none⟩
-- Art. 3: a Belgian lawyer may use either language of Belgium.
#guard TitleUse.compliant belgianAvocat ⟨"Advocaat", some "Orde van Advocaten te Brussel"⟩

/-! ## Conditions and requirements (Arts. 4(1), 5 and 7(1)) -/

-- Art. 4(1): of German conditions for established lawyers (residence, Bar registration, wearing
-- a robe), only the robe binds a visiting lawyer.
#guard applicableConditions .caseLaw [.residence, .registration, .other 1] == [.other 1]
-- 427/85, last indent: territorial exclusivity under para. 52(2) BRAO falls under the case law,
-- not under the text alone.
#guard applicableConditions .caseLaw [.territorialExclusivity] == []
#guard applicableConditions .text [.territorialExclusivity] == [.territorialExclusivity]
-- Art. 4(4): host conditions for established lawyers do not govern advice.
#guard !requirementAllowed .caseLaw .advice (.condition (.other 1))
#guard requirementAllowed .caseLaw .publicAuthorities (.condition (.other 1))

-- 427/85, operative part point 1: each German requirement in turn.
def noCompulsoryRepresentation : Conjunction := { representationCompulsory := false }
def localAsRepresentative : Conjunction := { localMustBeRepresentative := true }
def accompaniedHearing : Conjunction := { accompaniedAtHearing := true }
def strictProof : Conjunction := { unjustifiedProof := true }
def custodyWithoutException : Conjunction := { absoluteCustodyRule := true }
#guard !requirementAllowed .caseLaw .legalProceedings (.conjunction noCompulsoryRepresentation)
#guard !requirementAllowed .caseLaw .legalProceedings (.conjunction localAsRepresentative)
#guard !requirementAllowed .caseLaw .legalProceedings (.conjunction accompaniedHearing)
#guard !requirementAllowed .caseLaw .legalProceedings (.conjunction strictProof)
#guard !requirementAllowed .caseLaw .legalProceedings (.conjunction custodyWithoutException)
-- The text of Art. 5 alone allows them all.
#guard requirementAllowed .text .legalProceedings (.conjunction noCompulsoryRepresentation)
#guard requirementAllowed .text .legalProceedings (.conjunction custodyWithoutException)

-- C-294/89, operative part point 1, second indent: no conjunction before an administrative body.
#guard !requirementAllowed .caseLaw .publicAuthorities (.conjunction {})
#guard !requirementAllowed .text .publicAuthorities (.conjunction {})
-- C-294/89, third indent: a Tribunal de grande instance case with compulsory representation; the
-- visiting lawyer may be required to work with a local avocat, not to let him plead.
#guard requirementAllowed .caseLaw .legalProceedings (.conjunction {})
#guard !requirementAllowed .caseLaw .legalProceedings (.conjunction { localMustPleadOrAct := true })
-- Art. 5, second indent: the partner must practise before the court in question.
#guard !requirementAllowed .text .legalProceedings (.conjunction { localPractisesBefore := false })
-- Art. 5, first indent: introduction to the presiding judge, in court only.
#guard requirementAllowed .caseLaw .legalProceedings .introduction
#guard !requirementAllowed .caseLaw .advice .introduction
-- Arts. 3 and 7(1): proof of qualifications may be asked, the host title may not be imposed.
#guard requirementAllowed .caseLaw .advice .proofOfQualifications
#guard !requirementAllowed .caseLaw .legalProceedings .hostTitle

/-! ## Professional conduct (Art. 4(2) to (4)) -/

-- Art. 4(2): a Rechtsanwalt pleading in Paris follows the French rules and keeps his German ones.
#guard regime .france germanRA .legalProceedings false false == ⟨some .host, true⟩
-- Art. 4(4): when advising, the host rules of conduct do not apply in full; he follows his
-- German rules and only the host rules that pass Art. 4(4) (below).
#guard regime .france germanRA .advice false false == ⟨none, true⟩
-- Art. 4(3), second subparagraph: in Ireland, oral presentation in court follows the barristers'
-- rules, the rest the solicitors' rules, whatever the visiting lawyer's title.
#guard representationCode .ireland germanRA false true == .barristers
#guard representationCode .ireland germanRA false false == .solicitors
#guard representationCode .ireland ukBarrister false false == .barristers
-- Art. 4(3), first subparagraph: in the United Kingdom, an Irish barrister always follows the
-- barristers' rules, an Irish solicitor the solicitors' rules unless the activity is reserved.
#guard representationCode .unitedKingdom irishBarrister false false == .barristers
#guard representationCode .unitedKingdom irishSolicitor false false == .solicitors
#guard representationCode .unitedKingdom irishSolicitor true false == .barristers

-- Art. 4(4): a host ban on advertising binds an adviser only if it can be observed and is
-- objectively justified.
def adBan : HostRule := ⟨.publicity, true, true⟩
def residenceBasedRule : HostRule := ⟨.incompatibility, false, true⟩
#guard hostRuleBinds .advice adBan
#guard !hostRuleBinds .advice residenceBasedRule
#guard !hostRuleBinds .advice { adBan with justified := false }
-- Art. 4(2): in representation the host rules bind in full.
#guard hostRuleBinds .legalProceedings residenceBasedRule

/-! ## Disciplinary matters (Art. 7(2)) -/

#guard Disciplinary.compliant ⟨true, true, true⟩
#guard !Disciplinary.compliant ⟨true, true, false⟩
#guard Disciplinary.compliant ⟨true, false, false⟩
#guard Disciplinary.mayObtainInformation ⟨true, false, false⟩
#guard Disciplinary.competent .france .germany == .france

/-! ## Transposition (Art. 8) -/

-- Art. 8(1), with a hypothetical notification on Friday 25 March 1977: the two years end on
-- Sunday 25 March 1979 and are carried to Monday 26 March 1979 (Reg 1182/71, Art. 3(4)).
#guard transpositionDeadline [] ⟨1977, 3, 25⟩ == (⟨1979, 3, 26⟩ : Date).toDays
#guard Transposition.compliant [] ⟨1977, 3, 25⟩ ⟨(⟨1979, 3, 22⟩ : Date).toDays, true, true⟩
#guard !Transposition.compliant [] ⟨1977, 3, 25⟩ ⟨(⟨1979, 3, 27⟩ : Date).toDays, true, true⟩
#guard !Transposition.compliant [] ⟨1977, 3, 25⟩ ⟨(⟨1979, 3, 22⟩ : Date).toDays, true, false⟩

end EuLaw.InternalMarket.LawyersServicesTests
