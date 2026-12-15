import EuLawLean.Customs.GreenLineGoods

/-! Tests for Regulation (EC) No 1480/2004 on Cyprus Green Line goods. -/

namespace EuLaw.Customs.GreenLineGoods

open EuLaw.Time

-- Art. 2: the document particulars and verification.
#guard documentParticulars.length == 6
#guard premissVerified 1
#guard !(premissVerified 0)
#guard retentionOk 3
#guard !(retentionOk 2)
#guard signatureRecipients.length == 3

-- Art. 3: the phytosanitary inspection.
#guard inspectionStages.length == 3
#guard phytosanitaryConditions.length == 4
#guard potatoSeedOk true false
#guard potatoSeedOk false true
#guard !(potatoSeedOk false false)
#guard reportSignatureMin == 1
#guard !(reportIssuable true)
#guard reportIssuable false

-- Arts. 4 and 5: the prohibitions.
#guard prohibitedFeeds.length == 4
#guard !(tradeDefenceOk true)
#guard tradeDefenceOk false

-- Art. 8: the communication obligations.
#guard quarterlyReportOk true false
#guard quarterlyReportOk false true
#guard !(quarterlyReportOk false false)
#guard reportPeriodsMonths == [1, 3]

-- Art. 7: the emergency kinds.
#guard emergencyKinds.length == 2

-- Art. 9: entry into force.
#guard entryIntoForce == ⟨2004, 8, 23⟩
#guard published == ⟨2004, 8, 20⟩

end EuLaw.Customs.GreenLineGoods
