import EuLawLean.Chemicals.BoardProcedure

/-!
# Tests: Regulation (EC) No 771/2008 on the Board of Appeal procedure

Concrete cases for the panel (Art. 1), the amicable agreement (Art. 1a), evidence and pleas
(Art. 12), hearings and interventions (Arts. 8 and 13), languages (Art. 14), voting
(Art. 20), decisions and time limits (Arts. 21 and 23) and entry into force (Art. 28).
-/

namespace EuLaw.Chemicals.BoardProcedure

open EuLaw.Time

/-! ## Art. 1: the panel -/

#guard panelValid 3 true true == true
#guard panelValid 2 true true == false
#guard panelValid 3 false true == false

/-! ## Arts. 1a and 3: amicable agreement and replacement -/

#guard backToBoard 1 == false
#guard backToBoard 2 == true
#guard newHearingRequired true false == true
#guard newHearingRequired true true == false

/-! ## Arts. 6 and 8: intervention -/

#guard interventionOpen 0 21 == true
#guard interventionOpen 0 22 == false
#guard mayIntervene false true == true
#guard noticeItems.length == 7

/-! ## Arts. 11a and 12: adversarial nature and evidence -/

#guard mayRely true false == false
#guard evidenceAdmitted true false == false
#guard evidenceAdmitted true true == true
#guard pleaAdmitted true false == false

/-! ## Arts. 13 and 14: hearings and languages -/

#guard hearingRequestOpen 0 14 == true
#guard hearingRequestOpen 0 15 == false
#guard hearingPublic true == false
#guard languageValid true .en .fr .en == true
#guard languageValid true .en .fr .de == false
#guard languageValid false .en .fr .de == true

/-! ## Arts. 16, 20, 21 and 23: objections, voting, decision, time limits -/

#guard objectionOpen 0 14 == true
#guard objectionOpen 0 15 == false
#guard decided 2 1 == true
#guard decided 1 2 == false
#guard decided 1 1 == false
#guard signed true false == false
#guard dayCounted 5 5 == false
#guard dayCounted 5 6 == true
#guard extendedEnd 5 true == 6

/-! ## Arts. 24 to 28: extension, stay, rules and entry into force -/

#guard extensionGranted false == false
#guard mayStay true false == false
#guard rulesAdopted 2 == true
#guard rulesAdopted 1 == false
#guard inForce.toDays == (⟨2008, 8, 5⟩ : Date).toDays
#guard inForce.toDays == published.toDays + 3

end EuLaw.Chemicals.BoardProcedure
