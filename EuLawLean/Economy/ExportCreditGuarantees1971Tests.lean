import EuLawLean.Economy.ExportCreditGuarantees1971

namespace EuLaw.Economy.ExportCreditGuarantees1971Tests

open EuLaw.Economy.ExportCreditGuarantees1971

/-! Concrete cases for Council Directive 71/86/EEC. -/

/-! ### Art. 3: scope -/

#guard creditRiskInScope 23 == true
#guard creditRiskInScope 24 == false
#guard manufacturingRiskInScope 11 == true
#guard manufacturingRiskInScope 12 == false
#guard buyerCovered .publicBuyer == true
#guard buyerCovered .privateBuyer == true
#guard riskCovered .political == true
#guard riskCovered .commercial == false

/-! ### Annex: qualifying period and events -/

#guard qualifyingAdmissible 5 == false
#guard qualifyingAdmissible 6 == true
#guard qualifyingAdmissible 7 == true
#guard basicEvents == ["C", "D", "E", "F", "G", "H"]
#guard publicBuyerEvents.length == 7

end EuLaw.Economy.ExportCreditGuarantees1971Tests
