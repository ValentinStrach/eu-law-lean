import EuLawLean.Social.MigrantChildrenEducation
import EuLawLean.Institutions.Languages

/-! # Directive 77/486/EEC. Scope, reception, promotion and notification examples -/

namespace EuLaw.Social.MigrantChildrenEducation.Tests

open EuLaw.Institutions.Languages (Lang)
open EuLaw.Social.FreeMovementWorkers (mustBeAdmitted)

/-- Art. 1. A Polish parent employed in Belgium. -/
private def parent : WorkerLink :=
  ⟨⟨.memberState .poland, .belgium⟩, true, true, false⟩

/-- Art. 1. A resident dependant subject to compulsory attendance in Belgium. -/
private def child : Child := ⟨true, true, [parent]⟩

#guard child.inScope .belgium
#guard !({ child with residentInHost := false } : Child).inScope .belgium
#guard !({ child with links := [] } : Child).inScope .belgium

-- Art. 1. A current job in Belgium can end. A job only in France does not qualify.
#guard (Child.mk true true [{ parent with employedNow := false, employedPreviously := true }]).inScope
  .belgium
#guard !(Child.mk true true [{ parent with worker := ⟨.memberState .poland, .france⟩ }]).inScope
  .belgium
-- Exclusively self-employed, a national of the host, or a third-country national.
#guard !(Child.mk true true [{ parent with employedNow := false }]).inScope .belgium
#guard !(Child.mk true true [{ parent with worker := ⟨.memberState .belgium, .belgium⟩ }]).inScope
  .belgium
#guard !(Child.mk true true [{ parent with worker := ⟨.thirdCountry, .belgium⟩ }]).inScope .belgium

-- Art. 1. The admission test under Art. 10 of Regulation 492/2011 can pass even
-- though the child is past compulsory attendance or is no longer a dependant.
#guard mustBeAdmitted parent.worker true true .general
#guard !({ child with attendanceCompulsory := false } : Child).inScope .belgium
#guard !(Child.mk true true [{ parent with childIsDependant := false }]).inScope .belgium

-- Art. 1. One worker supports the child, another has the job. A third link can qualify.
#guard !(Child.mk true true [{ parent with employedNow := false },
  { parent with childIsDependant := false }]).inScope .belgium
#guard (Child.mk true true [{ parent with childIsDependant := false }, parent]).inScope .belgium

/-- Art. 2, first paragraph. One adapted Dutch class among the classes on offer. -/
private def free : Offer Lang := ⟨.belgium, 0, [⟨.fr, false⟩, ⟨.nl, true⟩]⟩

/-- Art. 3. Measures promoting Polish and the culture of the country of origin. -/
private def promotion : Promotion Lang := ⟨true, true, true, [.pl], true⟩

/-- Arts. 2 and 3. The reception offer and the promotion measures concern different languages. -/
private def pupil : Pupil Lang := ⟨child, .pl, true, [free], promotion⟩

/-- Arts. 2 and 3. Assess just this pupil with training measures for the reception teacher. -/
private def school (p : Pupil Lang) : Programme Lang :=
  ⟨.belgium, [.nl, .fr, .de], [p], [⟨true, true, true⟩, ⟨false, false, false⟩]⟩

#guard (school pupil).meetsDuties
#guard !(school { pupil with receptionMeasuresAppropriate := false }).meetsDuties
#guard !(school { pupil with offers := [] }).meetsDuties
#guard !(school { pupil with offers := [{ free with location := .netherlands }] }).meetsDuties
-- Art. 2. A free class in a non-official language and an unadapted official-language
-- class cannot be combined. Charging one cent for a separate suitable course still fails.
#guard !(school { pupil with offers := [
  { free with classes := [⟨.pl, true⟩, ⟨.nl, false⟩] }, { free with feeCents := 1 }] }).meetsDuties
#guard (school { pupil with offers := [{ free with feeCents := 1 }, free] }).meetsDuties

-- Art. 2, second paragraph. Each assigned teacher needs both types of training measures.
#guard !({ school pupil with teachers := [⟨true, true, false⟩, ⟨true, false, true⟩] } :
  Programme Lang).meetsDuties
#guard !({ school pupil with teachers := [⟨true, true, true⟩, ⟨true, false, true⟩] } :
  Programme Lang).meetsDuties
#guard !({ school pupil with teachers := [⟨true, true, false⟩] } : Programme Lang).meetsDuties

-- Art. 3. Neither language alone, culture alone nor uncoordinated action suffices.
#guard !(school { pupil with promotion := { promotion with cultureOfOriginPromoted := false } }).meetsDuties
#guard !(school { pupil with promotion := { promotion with languagesPromoted := [.nl] } }).meetsDuties
#guard !(school { pupil with promotion :=
  { promotion with cooperationWithStatesOfOrigin := false } }).meetsDuties
#guard !(school { pupil with promotion :=
  { promotion with coordinatedWithNormalEducation := false } }).meetsDuties
#guard !(school { pupil with promotion :=
  { promotion with appropriateInNationalContext := false } }).meetsDuties

/-- Arts. 2 and 3. A French-speaking child of a Belgian worker in France. -/
private def francophone : Pupil Lang :=
  { child := ⟨true, true, [⟨⟨.memberState .belgium, .france⟩, true, false, true⟩]⟩
    motherTongue := .fr
    receptionMeasuresAppropriate := true
    offers := [⟨.france, 0, [⟨.fr, true⟩]⟩]
    promotion := { promotion with languagesPromoted := [.fr] } }

#guard (Programme.mk .france [.fr] [francophone] [⟨true, true, true⟩]).meetsDuties
#guard !(Programme.mk .france [.fr] [{ francophone with promotion :=
  { francophone.promotion with cultureOfOriginPromoted := false } }] [⟨true, true, true⟩]).meetsDuties

/-- Arts. 1 to 3. This pupil is outside scope. Neither child-specific measure is in place. -/
private def older : Pupil Lang :=
  { pupil with
    child := { child with attendanceCompulsory := false }
    offers := []
    promotion := { promotion with languagesPromoted := [] } }

#guard (school older).meetsDuties
#guard !({ school older with teachers := [⟨true, true, false⟩] } : Programme Lang).meetsDuties
#guard !({ school pupil with pupils := [pupil, { older with child := child }] } :
  Programme Lang).meetsDuties

/-- Arts. 4 to 6. Both first submissions are complete exactly at the modelled limits. -/
private def record : Implementation :=
  ⟨.belgium, some ⟨1981, 8, 2⟩, true, true, some ⟨1982, 8, 2⟩, [⟨false, false⟩, ⟨true, true⟩]⟩

#guard record.transpositionOK && record.informationOK
#guard !({ record with measuresCompleted := some ⟨1981, 8, 3⟩ } : Implementation).transpositionOK
#guard !({ record with commissionInformedForthwith := false } : Implementation).transpositionOK
#guard !({ record with allProvisionsCommunicated := false } : Implementation).transpositionOK
#guard !({ record with firstInformationSent := none, subsequentIntervals := [] } :
  Implementation).informationOK
#guard !({ record with firstInformationSent := some ⟨1982, 8, 3⟩ } : Implementation).informationOK
#guard !({ record with subsequentIntervals := [⟨true, true⟩, ⟨true, false⟩] } :
  Implementation).informationOK

end EuLaw.Social.MigrantChildrenEducation.Tests
