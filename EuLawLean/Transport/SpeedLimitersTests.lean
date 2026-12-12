import EuLawLean.Transport.SpeedLimiters

/-!
# Directive 92/6/EEC: concrete cases

Vehicles, operators and dates are invented illustrations. Speeds in km/h, masses in kg.
-/

namespace EuLaw.Transport.SpeedLimitersTests

open EuLaw.Time
open EuLaw.Transport.SpeedLimiters
open EuLaw.InternalMarket.VehicleTypeApproval (Category Vehicle categorise)

/-! ## Fixtures -/

/-- Art. 1: an 18 tonne touring coach (M3). -/
def coach : Vehicle := { seatsExDriver := 50, maxMassKg := 18000 }
/-- Art. 4(2): a 7,5 tonne midibus (M3 of 5 to 10 tonnes). -/
def midibus : Vehicle := { seatsExDriver := 30, maxMassKg := 7500 }
/-- Art. 1: a 4,5 tonne minibus (M2). -/
def minibus : Vehicle := { seatsExDriver := 16, maxMassKg := 4500 }
/-- Art. 1: a 40 tonne tractor unit (N3). -/
def tractor : Vehicle := { forGoods := true, maxMassKg := 40000 }
/-- Art. 4(3): a 7,2 tonne delivery truck (N2). -/
def lightTruck : Vehicle := { forGoods := true, maxMassKg := 7200 }
/-- Art. 1: a 3,5 tonne van (N1, outside the Directive). -/
def van : Vehicle := { forGoods := true, maxMassKg := 3500 }
/-- Art. 1: a family car (M1, outside the Directive). -/
def car : Vehicle := {}
/-- Art. 6: an N3 municipal works vehicle whose maximum design speed is 40 km/h. -/
def slowTruck : Vehicle := { forGoods := true, maxMassKg := 20000, designSpeedKmh := 40 }

/-- Art. 2: a compliant device on a bus (reaches 100 km/h). -/
def busDevice : Device := { reachableKmh := 100, setKmh := 98 }
/-- Art. 3(1): a compliant device on a truck (reaches 90 km/h). -/
def truckDevice : Device := { reachableKmh := 90, setKmh := 89 }
/-- Art. 3(2): a device for a tanker limited to 80 km/h. -/
def tankerDevice : Device := { reachableKmh := 80, setKmh := 79 }

/-- Today in these cases. -/
def today : Date := ⟨2026, 6, 1⟩

/-! ## Art. 1: scope -/

-- Art. 1: coaches, minibuses, N2 and N3 are within the Directive; vans and cars are not.
#guard inScope coach && inScope midibus && inScope minibus && inScope tractor && inScope lightTruck
#guard !inScope van && !inScope car
-- Art. 1: a vehicle not intended for use on the road is outside.
#guard !inScope { tractor with publicRoads := false }
-- Art. 1: the categories, taken from the type-approval framework.
#guard categorise midibus == some .M3 && categorise minibus == some .M2
#guard categorise lightTruck == some .N2 && categorise tractor == some .N3

/-! ## Arts. 2 and 3: speeds -/

#guard speedLimit .M2 == some 100 && speedLimit .M3 == some 100
#guard speedLimit .N2 == some 90 && speedLimit .N3 == some 90
#guard speedLimit .N1 == none && speedLimit .M1 == none
-- Art. 3(2): a national 80 km/h setting for dangerous goods tankers registered here.
#guard applicableLimit .N3 true true (some 80) == some 80
-- Art. 3(2): not for a foreign-registered tanker, nor for a mixed-use truck.
#guard applicableLimit .N3 false true (some 80) == some 90
#guard applicableLimit .N3 true false (some 80) == some 90
-- Art. 3(2): a national setting of 95 km/h is not "less than 90" and is ignored.
#guard applicableLimit .N3 true true (some 95) == some 90
-- Art. 3(2): no lower setting for buses.
#guard applicableLimit .M3 true true (some 80) == some 100

/-! ## Art. 4: application dates -/

-- Art. 4(1)(a): a coach registered in 2010 from 1 January 1994.
#guard applicationDate .M3 18000 ⟨2010, 5, 3⟩ .nationalAndInternational true == some ⟨1994, 1, 1⟩
-- Art. 4(1)(b): a truck registered in 1990: 1995 in international use, 1996 in national use.
#guard applicationDate .N3 40000 ⟨1990, 3, 1⟩ .nationalAndInternational true == some ⟨1995, 1, 1⟩
#guard applicationDate .N3 40000 ⟨1990, 3, 1⟩ .nationalOnly true == some ⟨1996, 1, 1⟩
-- Art. 4(1): boundaries: 1 January 1994 falls under (a); 31 December 1987 is not caught.
#guard applicationDate .N3 40000 ⟨1994, 1, 1⟩ .nationalOnly true == some ⟨1994, 1, 1⟩
#guard applicationDate .N3 40000 ⟨1993, 12, 31⟩ .nationalOnly true == some ⟨1996, 1, 1⟩
#guard applicationDate .N3 40000 ⟨1987, 12, 31⟩ .nationalAndInternational true == none
-- Art. 4(2)(a): a minibus registered in 2006, from 1 January 2005.
#guard applicationDate .M2 4500 ⟨2006, 2, 1⟩ .nationalOnly false == some ⟨2005, 1, 1⟩
-- Art. 4(2)(b): an N2 truck registered in 2003 meeting Directive 88/77: 2006 or 2007.
#guard applicationDate .N2 7200 ⟨2003, 6, 1⟩ .nationalAndInternational true == some ⟨2006, 1, 1⟩
#guard applicationDate .N2 7200 ⟨2003, 6, 1⟩ .nationalOnly true == some ⟨2007, 1, 1⟩
-- Art. 4(2)(b): the same truck not meeting Directive 88/77 is not caught.
#guard applicationDate .N2 7200 ⟨2003, 6, 1⟩ .nationalOnly false == none
-- Art. 4(2)(b): 30 September 2001 is too early; 1 October 2001 is caught.
#guard applicationDate .M3 7500 ⟨2001, 9, 30⟩ .nationalOnly true == none
#guard applicationDate .M3 7500 ⟨2001, 10, 1⟩ .nationalOnly true == some ⟨2007, 1, 1⟩
-- Art. 4(1) and (2): a 10 tonne M3 is in the light group, a 10,5 tonne M3 in the heavy group.
#guard applicationDate .M3 10000 ⟨2003, 6, 1⟩ .nationalOnly true == some ⟨2007, 1, 1⟩
#guard applicationDate .M3 10500 ⟨2003, 6, 1⟩ .nationalOnly true == some ⟨1994, 1, 1⟩
-- Art. 4: the light truck of 2003 in national use was not yet bound on 31 December 2006.
#guard !applies .N2 7200 ⟨2003, 6, 1⟩ .nationalOnly true ⟨2006, 12, 31⟩
#guard applies .N2 7200 ⟨2003, 6, 1⟩ .nationalOnly true ⟨2007, 1, 1⟩

/-! ## Art. 4(3): temporary exemption -/

-- Art. 4(3): the exemption ran from 1 January 2005 to 31 December 2007.
#guard exemptionEnd == ⟨2008, 1, 1⟩
#guard exemptionAvailable .N2 7200 true false ⟨2007, 12, 31⟩
#guard !exemptionAvailable .N2 7200 true false ⟨2008, 1, 1⟩
-- Art. 4(3): an N2 truck of 9 tonnes cannot be exempted; an M2 minibus can.
#guard !exemptionAvailable .N2 9000 true false ⟨2006, 1, 1⟩
#guard exemptionAvailable .M2 4500 true false ⟨2006, 1, 1⟩
-- Art. 4(3): not for vehicles travelling abroad.
#guard !exemptionAvailable .M2 4500 true true ⟨2006, 1, 1⟩

/-- Art. 4(3): a 2006 minibus used only nationally, in a Member State using the exemption. -/
def localMinibus : Case :=
  { vehicle := minibus, registered := ⟨2006, 2, 1⟩, operations := .nationalOnly,
    travelsAbroad := false }

/-- Art. 4(3): the Member State has opted for the temporary exemption. -/
def optingState : MemberStateOptions := { usesTemporaryExemption := true }

#guard !mustBeFitted optingState localMinibus ⟨2007, 6, 1⟩
#guard mustBeFitted {} localMinibus ⟨2007, 6, 1⟩
-- Art. 4(3): from 2008 the exemption is over.
#guard mustBeFitted optingState localMinibus ⟨2008, 1, 1⟩

/-! ## Arts. 2, 3 and 5: devices -/

/-- Art. 2: a 2015 coach with a compliant device. -/
def fittedCoach : Case := { vehicle := coach, registered := ⟨2015, 4, 1⟩, device := some busDevice }
#guard mustBeFitted {} fittedCoach today && mayBeUsed {} fittedCoach today

/-- Art. 3(1): a 2018 tractor with a bus device (reaches 100 km/h): not lawful. -/
def wrongTractor : Case :=
  { vehicle := tractor, registered := ⟨2018, 9, 1⟩, device := some busDevice }
#guard !mayBeUsed {} wrongTractor today
#guard mayBeUsed {} { wrongTractor with device := some truckDevice } today

/-- Art. 3(2): a dangerous goods tanker registered here, in a Member State requiring 80 km/h. -/
def tanker : Case :=
  { vehicle := tractor, registered := ⟨2018, 9, 1⟩, exclusivelyDangerousGoods := true,
    device := some truckDevice }
#guard !mayBeUsed { dangerousGoodsKmh := some 80 } tanker today
#guard mayBeUsed { dangerousGoodsKmh := some 80 } { tanker with device := some tankerDevice } today
-- Art. 3(2): the same tanker registered in another Member State keeps 90 km/h.
#guard mayBeUsed { dangerousGoodsKmh := some 80 } { tanker with registeredHere := false } today

/-- Art. 2, second paragraph: a device set at 100 km/h that lets the vehicle reach 103 km/h. -/
def oldDevice : Device := { reachableKmh := 103, setKmh := 100 }
-- Art. 2, second paragraph: lawful on a 2002 coach above 10 tonnes; not on a 2002 midibus.
#guard mayBeUsed {} { vehicle := coach, registered := ⟨2002, 1, 1⟩, device := some oldDevice } today
#guard !mayBeUsed {} { vehicle := midibus, registered := ⟨2002, 1, 1⟩, device := some oldDevice } today

/-- Art. 5(1): a device meeting only national technical requirements. -/
def nationalDevice : Device := { truckDevice with meetsDir92_24 := false, meetsNational := true }
-- Art. 5(1): national technical requirements suffice for a 2003 vehicle, not a 2005 one.
#guard mayBeUsed {} { vehicle := tractor, registered := ⟨2003, 1, 1⟩, device := some nationalDevice } today
#guard !mayBeUsed {} { vehicle := tractor, registered := ⟨2005, 1, 1⟩, device := some nationalDevice } today
/-- Art. 5(2): a device installed by an unapproved garage. -/
def garageDevice : Device := { truckDevice with approvedInstaller := false }
-- Art. 5(2): it is not lawful.
#guard !mayBeUsed {} { vehicle := tractor, registered := ⟨2018, 1, 1⟩, device := some garageDevice } today

/-! ## Art. 6: exemptions -/

-- Art. 6, first paragraph: a fire engine (N3) and a police bus (M3) need no device.
#guard !mustBeFitted {} { vehicle := tractor, registered := ⟨2018, 1, 1⟩, user := .fireService } today
#guard !mustBeFitted {} { vehicle := coach, registered := ⟨2018, 1, 1⟩, user := .publicOrder } today
-- Art. 6, second paragraph: a vehicle that by construction cannot exceed 90 km/h.
#guard !mustBeFitted {} { vehicle := slowTruck, registered := ⟨2018, 1, 1⟩ } today
-- Art. 6, second paragraph: a city bus used only for urban public services.
#guard !mustBeFitted {} { vehicle := coach, registered := ⟨2018, 1, 1⟩, urbanPublicServiceOnly := true } today
-- Art. 6, second paragraph: a truck used for scientific tests on roads.
#guard !mustBeFitted {} { vehicle := tractor, registered := ⟨2018, 1, 1⟩, scientificTests := true } today

/-! ## Arts. 6a and 7 -/

#guard reviewClass .N2 7500 && !reviewClass .N2 7600 && reviewClass .M2 4000
#guard transposedInTime ⟨1993, 9, 30⟩ && !transposedInTime ⟨1993, 10, 1⟩

end EuLaw.Transport.SpeedLimitersTests
