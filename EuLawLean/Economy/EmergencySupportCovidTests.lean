import EuLawLean.Economy.EmergencySupportCovid

/-!
# Tests: Regulation (EU) 2020/521 on the emergency support for COVID-19

Concrete cases for the activation period (Art. 1), eligibility (Art. 2), the principles and
forms (Arts. 3 and 4) and entry into force (Art. 5).
-/

namespace EuLaw.Economy.EmergencySupportCovid

open EuLaw.Time

#guard eligible ⟨2020, 2, 1⟩ ⟨2020, 2, 1⟩ == true
#guard eligible ⟨2020, 2, 1⟩ ⟨2020, 1, 31⟩ == false
#guard mayAwardCompleted false true == false
#guard humanitarianPrinciples.length == 4
#guard allPrinciples true true true false == false
#guard supportForms.length == 3
#guard activationStart.toDays < published.toDays

end EuLaw.Economy.EmergencySupportCovid
