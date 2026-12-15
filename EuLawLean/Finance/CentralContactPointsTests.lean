import EuLawLean.Finance.CentralContactPoints

/-! Tests for Delegated Regulation (EU) 2018/1108 on central contact points. -/

namespace EuLaw.Finance.CentralContactPoints

open EuLaw.Time

-- Arts. 1 and 2: scope.
#guard inScope "France" "Germany" true
#guard !(inScope "France" "Germany" false)
#guard !(inScope "France" "France" true)

-- Art. 3(1): the appointment criteria.
#guard mayRequire 10 0 0 true
#guard !(mayRequire 9 0 0 true)
#guard mayRequire 9 (transactionThresholdCents + 1) 0 true
#guard !(mayRequire 9 transactionThresholdCents 0 true)
#guard mayRequire 9 0 (transactionThresholdCents + 1) true
#guard mayRequire 0 0 0 false
#guard mayRequire 15 (transactionThresholdCents + 1) (transactionThresholdCents + 1) false

-- Art. 3(3): the risk criteria.
#guard riskFactors.length == 4
#guard RiskFactor.geography ∈ riskFactors

-- Art. 3(4): the exceptional case.
#guard exceptionalCase true
#guard !(exceptionalCase false)

-- Arts. 4 to 6: the functions.
#guard complianceFunctions.length == 6
#guard supervisionFunctions.length == 4
#guard additionalFunctions.length == 3
#guard ComplianceFunction.oversight ∈ complianceFunctions
#guard SupervisionFunction.onSiteInspection ∈ supervisionFunctions
#guard AdditionalFunction.transactionScrutiny ∈ additionalFunctions
#guard !(additionalCommensurate false)

-- Art. 7: entry into force.
#guard entryDate publication == ⟨2018, 8, 30⟩
#guard (entryDate publication).toDays == publication.toDays + 20

end EuLaw.Finance.CentralContactPoints
