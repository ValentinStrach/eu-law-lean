import EuLawLean.Social.OccupationalExposureLimits

/-!
# Tests for the indicative occupational exposure limit values

Concrete cases for Commission Directive 2000/39/EC, checked with `#guard`.
-/

namespace EuLaw.Social.OccupationalExposureLimits

open EuLaw.Time

-- Art. 5: entry into force on 6 July 2000, twenty days after the OJ of 16 June 2000.
#guard entryDate == ⟨2000, 7, 6⟩

-- Art. 3(1): the transposition deadline is 31 December 2001.
#guard transpositionDeadline == ⟨2001, 12, 31⟩

-- Art. 1: phosgene 0,08 mg/m3 and short-term 0,4, in hundredths.
#guard (limit .phosgene).eightHourMgCenti == 8
#guard (limit .phosgene).shortTermMgCenti == some 40

-- Art. 1: two of the six transcribed agents carry the skin notation.
#guard skinAgents.length == 2
#guard (limit .chloroform).skin == true

-- Art. 2: the full list covers every Annex agent.
#guard coversAll agents == true

-- Art. 4: Directive 96/94/EC applies until 31 December 2001.
#guard oldDirectiveInForce ⟨2001, 12, 30⟩ == true
#guard oldDirectiveInForce ⟨2001, 12, 31⟩ == false

end EuLaw.Social.OccupationalExposureLimits
