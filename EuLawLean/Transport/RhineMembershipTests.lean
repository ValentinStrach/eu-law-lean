import EuLawLean.Transport.RhineMembership

/-! # Rhine navigation membership certificates: application, change and withdrawal -/

namespace EuLaw.Transport.RhineMembership.Tests

open EuLaw.Time

private abbrev p := participation2026
private def nl := State.member .netherlands
private def de := State.member .germany
private def fr := State.member .france
private def ie := State.member .ireland
private def ca := State.other "Canada"
private def today : Date := ⟨2026, 12, 12⟩
private def inland : Links := ⟨[de], [nl]⟩
private def canadianResident : Links := ⟨[ca], [nl]⟩
private def nonresident : Links := ⟨[de], [ca]⟩
private def privateOwner : Subject := ⟨.person inland, []⟩
private def outOfScope : Subject := ⟨.person nonresident, []⟩
private def firm : Firm :=
  { formed := nl, seat := nl, principalBusiness := nl, operatingBase := nl
    directors := [inland, ⟨[ie], [.norway]⟩, canadianResident]
    holdings := [⟨inland, 75, 60, 55⟩, ⟨canadianResident, 25, 40, 45⟩] }
private def company (f : Firm) : Subject := ⟨.company f, []⟩
private def grant : ExceptionGrant := ⟨nl, true, true, true, true, true⟩
private def barge : Vessel :=
  { registration := some de, ownership := .sole "Rotterdam Shipping" (company firm)
    distinctOperator := some ("Basel Charter", ⟨.publicBody .switzerland .switzerland, []⟩) }

/- Registration in Germany is exclusive even where the private owner is Dutch and a
   public-law Swiss charterer operates the ship. The operator may apply. -/
#guard barge.eligibleForIssue p de today "Basel Charter" true
#guard barge.eligibleForIssue p de today "Rotterdam Shipping" true
#guard !barge.eligibleForIssue p de today "Crew agency" true
#guard !barge.eligibleForIssue p de today "Rotterdam Shipping" false
#guard !barge.eligibleForIssue p nl today "Rotterdam Shipping" true
#guard barge.operatorAuthority p .switzerland && !barge.operatorAuthority p de
#guard !barge.eligibleForIssue p .switzerland today "Basel Charter" true
#guard barge.verification p nl == .outsideCompetence
#guard barge.verification p de == .mayVerify

/- Art. 2 fallback applies both to a vessel without a public entry and to a Canadian entry. -/
#guard ({ barge with registration := none } : Vessel).authority p nl
#guard ({ barge with registration := some ca } : Vessel).authority p nl
#guard !({ barge with registration := some ca } : Vessel).authority p ca
#guard ({ barge with registration := some .norway } : Vessel).authority p .norway
#guard !({ barge with registration := some .norway } : Vessel).authority p nl

/- Art. 3: a public body needs a seat in the actual State of its constituent law. -/
#guard inland.qualified p && !canadianResident.qualified p && !nonresident.qualified p
#guard (Entity.publicBody ie ie).qualifies p && !(Entity.publicBody ie nl).qualifies p
#guard (Entity.publicBody .liechtenstein .liechtenstein).qualifies p
#guard !(Entity.publicBody ca ca).qualifies p
#guard firm.qualifies p
#guard !({ firm with principalBusiness := de, grant := some grant } : Firm).qualifies p
#guard !({ firm with directors := [inland, canadianResident] } : Firm).qualifies p
#guard !({ firm with directors := [inland, inland, nonresident], grant := some grant } :
  Firm).qualifies p

/- Each financial channel independently matters, including multiple voting rights attached
   to a minority shareholding. Holding at most half is insufficient to trigger the veto. -/
private def atHalf : Firm :=
  { firm with holdings := [⟨inland, 50, 50, 50⟩, ⟨canadianResident, 50, 50, 50⟩] }
private def adverseVotes : Firm :=
  { atHalf with holdings := [⟨inland, 75, 75, 49⟩, ⟨canadianResident, 25, 25, 51⟩] }
#guard atHalf.qualifies p
#guard !adverseVotes.qualifies p
#guard !({ firm with holdings := [⟨inland, 49, 99, 99⟩, ⟨canadianResident, 51, 1, 1⟩] } :
  Firm).qualifies p
#guard !({ firm with holdings := [⟨inland, 99, 49, 99⟩, ⟨canadianResident, 1, 51, 1⟩] } :
  Firm).qualifies p
#guard ({ adverseVotes with grant := some { grant with managementMajority := false } } :
  Firm).qualifies p
#guard !({ adverseVotes with grant := some { grant with financialMajority := false } } :
  Firm).qualifies p
#guard !({ adverseVotes with grant := some { grant with previousConsultation := false } } :
  Firm).qualifies p
#guard !({ adverseVotes with grant := some { grant with generalConditionsMet := false } } :
  Firm).qualifies p
#guard !({ adverseVotes with grant := some { grant with objectivePreserved := false } } :
  Firm).qualifies p
#guard !({ adverseVotes with grant := some { grant with grantingState := ca } } : Firm).qualifies p

/- The trustee meets the ordinary test but the actual person behind the vessel fails it.
   A later change of operator has the same practical effect on the existing certificate. -/
private def trust : Subject := { privateOwner with beneficiaries := [.person nonresident] }
#guard !({ barge with ownership := .sole "Trustee" trust } : Vessel).eligibleForIssue p de
  today "Trustee" true
private def changed : Vessel := { barge with distinctOperator := some ("New charter", outOfScope) }
#guard !changed.eligibleForIssue p de today "Rotterdam Shipping" true
#guard changed.verification p de == .mustWithdraw

/- Art. 4: a managing block with 51 out of 100 shares qualifies; a minority may make the
   first application. Its Irish residence supplies the fallback authority. -/
private def partners (active passive : Nat) (manager : Subject := privateOwner) : List CoOwner :=
  [⟨"Managing partner", manager, active, true⟩,
   ⟨"Dublin investor", ⟨.publicBody ie ie, []⟩, passive, false⟩]
private def jointlyOwned : Vessel :=
  { registration := none, ownership := .joint (partners 51 49)
    firstApplyingCoOwner := some "Dublin investor" }
#guard jointlyOwned.eligibleForIssue p ie today "Dublin investor" true
#guard !jointlyOwned.authority p nl
#guard !({ jointlyOwned with firstApplyingCoOwner := some "Stranger" } : Vessel).authority p ie
#guard !({ jointlyOwned with firstApplyingCoOwner := none } : Vessel).authority p ie
#guard !(Ownership.joint (partners 50 50)).qualifies p
#guard !(Ownership.joint (partners 49 51)).qualifies p
#guard !(Ownership.joint [⟨"A", privateOwner, 51, true⟩,
  ⟨"A", privateOwner, 49, false⟩]).qualifies p
private def citizenFirm : Firm := { firm with directors := [inland], holdings := [⟨inland, 1, 1, 1⟩] }
#guard (Ownership.joint (partners 51 49 (company citizenFirm))).qualifies p
private def onePercent : Firm :=
  { citizenFirm with holdings := [⟨inland, 99, 99, 99⟩, ⟨canadianResident, 1, 1, 1⟩]
                     grant := some grant }
#guard (Ownership.sole "Ordinary firm" (company onePercent)).qualifies p
#guard !(Ownership.joint (partners 51 49 (company onePercent))).qualifies p
#guard !(Ownership.joint (partners 51 49 (company firm))).qualifies p

/- A special document and a membership endorsement can carry the same identification.
   An operator's name must appear when appropriate; a crew agent's details cannot replace it. -/
private def particulars : Particulars := ⟨true, true, true, true, true, true, true⟩
#guard documentConforms barge .specialDocument particulars
#guard documentConforms barge .membershipEndorsementOnExistingVesselDocument particulars
#guard !documentConforms barge .other particulars
#guard !documentConforms barge .specialDocument { particulars with vesselCategory := false }
#guard !documentConforms barge .specialDocument { particulars with operatorIdentified := false }
#guard documentConforms { barge with distinctOperator := none } .specialDocument
  { particulars with operatorIdentified := false }
#guard changeNotice true true true true && !changeNotice true false true true
#guard !changeNotice true true false true && !changeNotice true true true false
#guard changeNotice false false false false

/- An incumbent treaty party is covered under the treaty before Community publication.
   The duty on board starts two years after the Protocol, not after Community publication. -/
#guard !schemeApplies p de ⟨1985, 1, 31⟩ && schemeApplies p de treatyStart
#guard !unionApplies p de ⟨1985, 10, 21⟩ && unionApplies p de unionStart
#guard schemeApplies p .switzerland today && !unionApplies p .switzerland today
#guard carriageCompliant ⟨1987, 1, 31⟩ false true false
#guard !carriageCompliant carriageStart false false false
#guard carriageCompliant carriageStart true false false
#guard !carriageCompliant carriageStart true true false
#guard carriageCompliant carriageStart true true true

/- Separate consultation dossier and implementation notices, including the EEA adaptation. -/
#guard communicationCompliant (p de) .consultationDossier true true false
#guard !communicationCompliant (p de) .consultationDossier true false false
#guard !communicationCompliant (p de) .designatedAuthorities true true false
#guard communicationCompliant (p .switzerland) .designatedAuthorities true false false
#guard !communicationCompliant (p .norway) .designatedAuthorities true false false
#guard implementingMeasures (p ie) true true true true true true
#guard !implementingMeasures (p ie) true true false true true true
#guard cooperation true true true false false && !cooperation true true true false true
#guard !cooperation true true true true false && cooperation true true true true true
#guard representsUnion (p de) && !representsUnion (p ie) && !representsUnion (p .switzerland)
#guard generalConditionsProcedure true ⟨true, true⟩ true true ⟨true, true⟩
#guard !generalConditionsProcedure true ⟨true, false⟩ true true ⟨true, true⟩
#guard !generalConditionsProcedure true ⟨true, true⟩ false true ⟨true, true⟩
#guard !generalConditionsProcedure true ⟨true, true⟩ true true ⟨false, true⟩
#guard generalConditionsProcedure false ⟨false, false⟩ false false ⟨false, false⟩
#guard revisionPermitted true && !revisionPermitted false

end EuLaw.Transport.RhineMembership.Tests
