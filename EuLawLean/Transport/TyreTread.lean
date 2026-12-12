import EuLawLean.InternalMarket.VehicleTypeApproval
import EuLawLean.Time.Calendar

/-!
# Council Directive 89/459/EEC on the tread depth of tyres

Council Directive of 18 July 1989, OJ L 226, 3.8.1989, p. 4, CELEX 31989L0459,
ELI <https://eur-lex.europa.eu/eli/dir/1989/459/oj>. Original English text on CELLAR,
checked against the French text. No consolidation or later amendment found on CELLAR
on 12 December 2026. Notification and entry into force were on 24 July 1989.

* Art. 1 uses the categories in Annex I to Directive 70/156/EEC as amended by
  Directive 87/403/EEC. Only the category labels are reused from VehicleTypeApproval.
  The caller supplies the classification. No contemporary mass or seating rule is applied.
* The central region covers about three quarters of tread width. Its identification and
  the assessment of whether a groove is broad are factual inputs. There is no exact
  75 percent cut-off. Depths are in micrometres, without rounding or a tolerance.
  A profile describes one tyre. A finite set of checks cannot establish continuous compliance.
* Art. 2 permits two national choices after consultation. The historic declaration,
  original equipment, equipment still fitted, exceptional use and frequency of public
  road use are separate findings. No minimum vehicle age is supplied by this act.
* Art. 3 uses two exclusive dates. Compliance by the State is a separate event from
  adopting and publishing its measures. Prior consultation includes consultation earlier
  on the same day. The duty to send the implementing texts has no stated deadline.
-/

namespace EuLaw.Transport.TyreTread

open EuLaw.Time
open EuLaw.InternalMarket.VehicleTypeApproval (Category)

/-- Art. 1, first paragraph. The four named categories, including both light trailer classes.
    `none` denotes a vehicle outside the M, N and O classifications. -/
def inScope : Option Category → Bool
  | some .M1 | some .N1 | some .O1 | some .O2 => true
  | _ => false

/-- Art. 1, first paragraph, and Art. 2. 1.6 mm expressed in micrometres. -/
def minimumDepth : Nat := 1600

/-- Art. 1, second paragraph. Facts about a groove at one instant of road service. -/
structure Groove where
  broad : Bool
  central : Bool
  depth : Nat
  deriving Repr

/-- Art. 1, second paragraph. Both characteristics must be present. -/
def Groove.main (g : Groove) : Bool := g.broad && g.central

/-- Art. 1, first paragraph. A shallow main groove cannot be offset by a deeper one. -/
def Groove.shortfall (g : Groove) : Bool := g.main && decide (g.depth < minimumDepth)

/-- Art. 1. An empty set of relevant observations gives no evidence of conformity. -/
inductive Result where
  | meetsMinimum | belowMinimum | noMainReading
  deriving DecidableEq, Repr

/-- Art. 1. Evaluate all grooves of the tyre, without averaging. A profile used to
    establish the minimum must include measurements for all its main grooves. -/
def evaluate (profile : List Groove) : Result :=
  if profile.any Groove.shortfall then .belowMinimum
  else if profile.any Groove.main then .meetsMinimum
  else .noMainReading

/-- Art. 1, first paragraph. For a tyre subject to the ordinary rule, index the profiles
    by all instants in its service life on the road. -/
def throughout {Instant : Type} (profiles : Instant → List Groove) : Prop :=
  ∀ t, evaluate (profiles t) = .meetsMinimum

/-- Art. 1. One deficient main groove defeats the minimum at that time, wherever it
    occurs in the profile. -/
theorem one_shortfall {profile : List Groove} {g : Groove} (mem : g ∈ profile)
    (main : g.main = true) (low : g.depth < minimumDepth) :
    evaluate profile = .belowMinimum := by
  have found : profile.any Groove.shortfall = true :=
    List.any_eq_true.mpr ⟨g, mem, by simp [Groove.shortfall, main, low]⟩
  simp [evaluate, found]

/-- Art. 1. A failure during road service defeats lifetime compliance even if a later
    profile meets the minimum. -/
theorem shortfall_during_service {Instant : Type} {profiles : Instant → List Groove}
    {t : Instant} {g : Groove} (mem : g ∈ profiles t) (main : g.main = true)
    (low : g.depth < minimumDepth) : ¬ throughout profiles := by
  intro valid
  have h := valid t
  rw [one_shortfall mem main low] at h
  contradiction

/-- Art. 2. The two permitted frequencies of public road use are distinct from
    more frequent use. No numerical frequency is specified. -/
inductive PublicRoadUse where
  | never | hardlyEver | moreOften
  deriving DecidableEq, Repr

/-- Art. 2. The depth when new concerns the tyres fitted originally, pneumatic or
    otherwise. The vehicle must still be equipped with tyres of that kind. -/
structure History where
  declaredHistoric : Bool
  originalDepthWhenNew : Nat
  fittedWithSuchTyres : Bool
  exceptionalConditions : Bool
  publicRoadUse : PublicRoadUse
  deriving Repr

/-- Art. 2. The strict comparison applies to the original equipment when new. -/
def History.eligible (h : History) : Bool :=
  h.declaredHistoric && decide (h.originalDepthWhenNew < minimumDepth) &&
  h.fittedWithSuchTyres && h.exceptionalConditions && h.publicRoadUse != .moreOften

/-- Art. 2. The Member State may also leave the general requirement in place. -/
inductive Choice where
  | ordinary | exclude | specialProvisions
  deriving DecidableEq, Repr

/-- Arts. 1 and 2. Distinguish an unavailable derogation from both a lawful exclusion
    and a case that requires the content of national special provisions. -/
inductive Assessment where
  | outsideScope | unavailableDerogation | excluded | nationalRules
  | ordinary (result : Result)
  deriving DecidableEq, Repr

/-- Arts. 1 and 2. Test the national choice for this vehicle and apply the ordinary
    minimum when retained. Consultation must precede the exercise of the option. -/
def assess (category : Option Category) (h : History) (consulted : Bool)
    (choice : Choice) (profile : List Groove) : Assessment :=
  if !inScope category then .outsideScope
  else match choice with
    | .ordinary => .ordinary (evaluate profile)
    | .exclude => if consulted && h.eligible then .excluded else .unavailableDerogation
    | .specialProvisions =>
        if consulted && h.eligible then .nationalRules else .unavailableDerogation

/-- Art. 2. Even a declared historic vehicle with worn tyres cannot use either option
    if the tyres fitted originally met the ordinary threshold when new. -/
theorem wear_alone_insufficient {c : Option Category} (scope : inScope c = true)
    {h : History} (original : minimumDepth ≤ h.originalDepthWhenNew)
    (consulted : Bool) (profile : List Groove) (choice : Choice)
    (exceptional : choice ≠ .ordinary) :
    assess c h consulted choice profile = .unavailableDerogation := by
  cases choice <;> simp [assess, scope, History.eligible, Nat.not_lt.mpr original] at *

/-- Art. 2. Neither form of derogation is available before consultation, even if all
    vehicle conditions are met. -/
theorem consultation_required {c : Option Category} (scope : inScope c = true)
    (h : History) (profile : List Groove) :
    assess c h false .exclude profile = .unavailableDerogation ∧
    assess c h false .specialProvisions profile = .unavailableDerogation := by
  simp [assess, scope]

/-- Arts. 3 and 4. The implementing duties fall on the Member States. The Commission
    is consulted and receives the texts. -/
inductive Actor where
  | memberState | commission | vehicleOwner
  deriving DecidableEq, Repr

/-- Art. 4. The Directive is addressed to all Member States. -/
def addressee (actor : Actor) : Bool := actor == .memberState

/-- Arts. 1, 2 and 4. A Member State must take all necessary steps to secure the
    ordinary minimum in scope unless it has exercised a permitted Art. 2 option.
    An attempted derogation without the prerequisites leaves this duty in place.
    Whether national measures are adequate is separate from the state of one tyre. -/
def mustEnsureMinimum (actor : Actor) (c : Option Category) (h : History)
    (consulted : Bool) (choice : Choice) : Bool :=
  addressee actor && inScope c && !(choice != .ordinary && consulted && h.eligible)

/-- Arts. 1, 2 and 4. A declaration of historic interest alone cannot displace
    the Member State's duty where public road use is more than exceptional. -/
theorem frequent_use_retains_duty {c : Option Category} (scope : inScope c = true)
    {h : History} (use : h.publicRoadUse = .moreOften) (consulted : Bool) (choice : Choice) :
    mustEnsureMinimum .memberState c h consulted choice = true := by
  simp [mustEnsureMinimum, addressee, scope, History.eligible, use]

/-- Art. 3, first sentence. Both adoption and publication precede this date. -/
def adoptionLimit : Date := ⟨1991, 6, 1⟩

/-- Art. 3, first sentence. Compliance must be achieved before this date. -/
def complianceLimit : Date := ⟨1992, 1, 1⟩

/-- Art. 3. Completed steps of one Member State, including its separate communication
    of the adopted texts to the Commission. -/
structure Implementation where
  consultedBeforeAdoptionAndPublication : Bool
  adopted : Date
  published : Date
  compliantFrom : Date
  textsSentToCommission : Bool
  deriving Repr

/-- Art. 3. Check both fixed deadlines and both Commission-facing duties.
    Dates must be valid and publication of the adopted texts can be on the same day. -/
def implemented (m : Implementation) : Bool :=
  m.consultedBeforeAdoptionAndPublication && m.textsSentToCommission &&
  decide (m.adopted.Valid ∧ m.published.Valid ∧ m.compliantFrom.Valid ∧
    m.adopted ≤ m.published ∧ m.adopted < adoptionLimit ∧ m.published < adoptionLimit ∧
    m.compliantFrom < complianceLimit)

/-- Art. 3. Even compliance before 1992 cannot cure publication on or after 1 June 1991. -/
theorem late_publication {m : Implementation} (late : adoptionLimit ≤ m.published) :
    implemented m = false := by
  have h : ¬ m.published < adoptionLimit := Nat.not_lt.mpr late
  simp [implemented, h]

end EuLaw.Transport.TyreTread
