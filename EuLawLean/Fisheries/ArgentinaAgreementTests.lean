import EuLawLean.Fisheries.ArgentinaAgreement

/-!
# Regulation (EEC) No 3447/93: tests

Worked cases for `ArgentinaAgreement.lean`.
-/

namespace EuLaw.Fisheries.ArgentinaAgreementTests

open EuLaw.Fisheries.ArgentinaAgreement

#guard regulation.effective == ⟨1993, 12, 23⟩
#guard regulation.approves Instrument.argentinaAgreement ⟨1993, 12, 23⟩
#guard !regulation.approves Instrument.argentinaAgreement ⟨1993, 12, 22⟩
#guard regulation.presidentialMandate Instrument.argentinaAgreement ⟨1994, 1, 1⟩ Action.sign == some .authorised
#guard envelopeEur == 162500000
#guard envelopeEur == 1625 * 100000
#guard envelopeEur - 162000000 == 500000
#guard 4 * 40625000 == envelopeEur

end EuLaw.Fisheries.ArgentinaAgreementTests
