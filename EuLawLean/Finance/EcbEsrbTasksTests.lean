import EuLawLean.Finance.EcbEsrbTasks

/-!
# Tests for Council Regulation (EU) No 1096/2010: ECB specific tasks concerning the ESRB

Concrete cases: the Secretariat organisation of Arts. 2 to 4, the confidentiality rule of
Art. 6, the deadlines of Arts. 7 and 8, and the dates of Art. 9.
-/

namespace EuLaw.Finance.EcbEsrbTasks

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 1 and 2: membership and support.
#guard ecbMembersOnBoard.length == 2
#guard supportKinds.length == 4
#guard missionPoints.length == 5

-- Art. 3: resources and appointment.
#guard resourcesSufficient true true == true
#guard resourcesSufficient true false == false
#guard resourcesSufficient false true == false
#guard headAppointed true true == true
#guard headAppointed true false == false
#guard headAppointed false true == false

-- Art. 6: confidentiality.
#guard mayDivulge false == true
#guard mayDivulge true == false

-- Arts. 7 and 8: deadlines.
#guard adoptedBy ⟨2011, 6, 17⟩ == true
#guard adoptedBy ⟨2011, 6, 18⟩ == false
#guard reviewDeadline == ⟨2013, 12, 17⟩

-- Art. 9: entry into force and application coincide on 16 December 2010.
#guard entryDate == ⟨2010, 12, 16⟩
#guard entryDate == appliesFrom

end EuLaw.Finance.EcbEsrbTasks
