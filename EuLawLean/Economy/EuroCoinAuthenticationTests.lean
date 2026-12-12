import EuLawLean.Economy.EuroCoinAuthentication

/-!
# Authentication of euro coins (Regulation (EU) No 1210/2010): tests

Worked cases for `EuroCoinAuthentication.lean`, checked against the original text 32010R1210.
Amounts in euro cents, rates in basis points, weights in tenths of a gram. Issue volumes and
submissions below are hypothetical figures.
-/

namespace EuLaw.Economy.EuroCoinAuthenticationTests

open EuLaw.Time EuLaw.Economy.EuroCoinAuthentication
open EuLaw.Economy.Euro (Denomination)

/-! ## Art. 14: dates -/

#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == ⟨2011, 1, 11⟩
-- Chapter III applied in mid-2011, Chapter II only from 2012.
#guard applies .III ⟨2011, 6, 1⟩ && !applies .II ⟨2011, 6, 1⟩
#guard applies .II ⟨2012, 1, 1⟩
#guard !applies .III ⟨2011, 1, 10⟩

/-! ## Arts. 2 and 3: outcomes and the duty -/

#guard classify true false false == .fit
#guard classify true true false == .unfit
#guard classify true false true == .unfit
#guard classify false true false == .suspectedCounterfeit
#guard mustSubmit .unfit && mustSubmit .suspectedCounterfeit && !mustSubmit .fit

-- A listed, tested and adjusted machine bought in 2018.
def listed : Machine := ⟨true, true, true, false, false, false⟩
-- An old machine in use on 11 January 2011, never listed, covered by a national derogation.
def legacy : Machine := ⟨false, false, true, true, true, true⟩
-- The same legacy machine, no longer adjusted.
def legacyUnadjusted : Machine := { legacy with regularlyAdjusted := false }

#guard machineOk ⟨2020, 3, 1⟩ listed
#guard machineOk ⟨2013, 3, 1⟩ legacy
#guard machineOk ⟨2014, 12, 31⟩ legacy
#guard !machineOk ⟨2015, 1, 1⟩ legacy
#guard !machineOk ⟨2013, 3, 1⟩ legacyUnadjusted

-- A bank recirculating coins in 2016 with the legacy machine breaches Art. 3(1).
#guard !art3Compliant .creditInstitution true ⟨2016, 5, 2⟩ (.machine legacy)
#guard art3Compliant .creditInstitution true ⟨2016, 5, 2⟩ (.machine listed)
#guard art3Compliant .otherCashProcessor true ⟨2016, 5, 2⟩ (.personnel true)
#guard !art3Compliant .paymentServiceProvider true ⟨2016, 5, 2⟩ (.personnel false)
-- Before 1 January 2012 the duty did not apply yet.
#guard art3Compliant .creditInstitution true ⟨2011, 12, 31⟩ .none
-- Coins sent to the central bank rather than recirculated: no duty.
#guard art3Compliant .creditInstitution false ⟨2016, 5, 2⟩ .none

/-! ## Art. 6: controls -/

-- Cumulated net issue of EUR 2, EUR 1 and EUR 0,50 coins: 4 billion coins.
#guard minCheckedVolume 4000000000 2500 == 1000000000
#guard minCheckedVolume 4000000000 1000 == 400000000
#guard minCheckedVolume 7 2500 == 2

def year2013 : ControlYear := ⟨2013, true, 4000000000, 450000000, 40, 900⟩
def year2015 : ControlYear := { year2013 with year := 2015 }
def year2016 : ControlYear := ⟨2016, false, 4000000000, 1000000000, 120, 900⟩
-- A small Member State with only 12 machines, all checked, processing 1 % of the issue.
def smallState : ControlYear := ⟨2016, false, 4000000000, 40000000, 12, 12⟩

#guard year2013.sufficient
#guard !year2015.sufficient
#guard year2016.sufficient
#guard smallState.sufficient
#guard !({ year2013 with notified := false } : ControlYear).sufficient

def goodCapacity : Capacity := ⟨true, true, true, true, true⟩
#guard goodCapacity.adequate
#guard !({ goodCapacity with maintenancePlan := false } : Capacity).adequate

/-! ## Art. 8: reimbursement -/

#guard mustReimburse .accident false
#guard mustReimburse .rejectedOther false
#guard mayRefuse .deliberatelyAltered false
#guard !mayRefuse .alteredByProcess true
#guard mustReimburse .alteredByProcess true

/-! ## Art. 9: fees -/

-- 117 coins of EUR 2 weigh 994,5 g: within the 1 kg allowance, no fee.
def lot117 : Lot := ⟨.e2, 117, 0⟩
def sub117 : Submission := ⟨lot117, false, false, false, false⟩
#guard lot117.weight == 9945
#guard maxFee sub117 == 0
#guard minPayout sub117 == 23400

-- 118 coins weigh 1 003 g: the whole lot may be charged 5 %.
def sub118 : Submission := { sub117 with lot := ⟨.e2, 118, 0⟩ }
#guard maxFee sub118 == 1180
#guard minPayout sub118 == 22420
-- So one more coin yields EUR 9,80 less (Art. 9(4), second sentence).
#guard minPayout sub118 < minPayout sub117

-- 2 000 one-cent coins (4,6 kg): 5 %, 20 % after an entire check, 40 % if also hazardous.
def cents : Submission := ⟨⟨.c1, 2000, 0⟩, false, false, false, false⟩
#guard maxFee cents == 100
#guard maxFee { cents with anomaly := true } == 400
#guard maxFee { cents with art10Deviation := true, hazardous := true } == 800
#guard maxFee { cents with nationalExemption := true } == 0
-- Art. 9(5): the hazard fee stays due under a national exemption (assumption).
#guard maxFee { cents with nationalExemption := true, hazardous := true } == 400

-- 50 coins of EUR 1 after 950 g already submitted this year: 1 325 g in total, charged.
def late : Submission := ⟨⟨.e1, 50, 9500⟩, false, false, false, false⟩
#guard !late.lot.withinAllowance
#guard maxFee late == 250

-- Art. 3(3): no fee on counterfeits.
#guard feeFor .suspectedCounterfeit sub118 == 0
#guard feeFor .unfit sub118 == 1180

/-! ## Arts. 10 and 11: packaging and checks -/

#guard standardBag .e2 == 500 && standardBag .c20 == 1000 && standardBag .c2 == 2000
#guard packagingOk false .e2 [500, 500, 100]
#guard !packagingOk false .e2 [500, 50]
#guard packagingOk false .c1 [2000, 2000]
#guard packagingOk false .c10 [40]
#guard packagingOk true .e2 [500, 50]

def label : Labelling := ⟨true, true, true, true, true, true, false⟩
#guard label.ok false
#guard !label.ok true
#guard ({ label with hazardDeclaration := true } : Labelling).ok true

#guard sampleOk 50 500
#guard !sampleOk 49 500
#guard entireCheck false true
#guard mayRefuseAcceptance true false

/-! ## Art. 12 -/

#guard commissionReportDeadline == ⟨2014, 6, 30⟩

end EuLaw.Economy.EuroCoinAuthenticationTests
