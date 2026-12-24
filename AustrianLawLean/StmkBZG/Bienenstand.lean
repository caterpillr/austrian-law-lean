import AustrianLawLean.Grundlagen.Mindestabstand

/-!
# Steiermärkisches Bienenzuchtgesetz (StmkBZG): Abstand der Hausbienenstände und Wanderbienenstände (§ 4, § 12, § 16)

Fassung: RIS, Landesrecht Steiermark, Fassung vom 24. Dezember 2026, CC BY 4.0. Steiermärkisches Bienenzuchtgesetz – BZG
(Gesetzesnummer `20000846`, LGBl. Nr. 18/1998, zuletzt geändert durch LGBl. Nr. 68/2025).
Dokumentnummern der zitierten Bestimmungen (Fassung vom 24. Dezember 2026): § 4 `LST40012011`, § 12 `LST40012019`,
§ 16 `LST40012023`.

Zitate (wörtlich, Fassung vom 24. Dezember 2026):
* **§ 4 Abs 1:** „Bei Neuaufstellung von Hausbienenständen, deren Flugöffnungen gegen ein fremdes Grundstück (Verkehrsweg) gerichtet sind, ist ein Mindestabstand von 7 m von der Grenze bis zum Hausbienenstand einzuhalten, falls nicht der Grundeigentümer eine geringere Entfernung gestattet.“
* **§ 4 Abs 2:** „Ein geringerer Abstand als 7 m ist zulässig“, wenn a) ein wenigstens 2 m hohes, zweckentsprechendes Scheidemittel … besteht … oder b) die Flugöffnungen gegenüber unbebauten Flächen mindestens 3 m höher als diese liegen.
* **§ 4 Abs 3:** „In Berücksichtigung besonderer Örtlichkeiten oder Geländeverhältnisse kann der Bürgermeister über Antrag oder von Amts wegen nach Anhören eines Sachverständigen (§ 10) und des betroffenen Anrainers Abweichungen von den Entfernungsbestimmungen (Abs.2) verfügen.“
* **§ 4 Abs 5:** „Sind die Flugöffnungen von den in Abs. 1 genannten Örtlichkeiten abgewendet, können Hausbienenstände auch in beliebig geringerer Entfernung und ohne ein Scheidemittel aufgestellt werden.“
* **§ 12 Abs 2:** „Bei Aufstellung von Wanderbienenständen ist bei einer Anzahl bis zu 50 Völkern ein Abstand von 500 m, bei einer Anzahl von über 50 Völkern ein solcher von 1000 m Luftlinie vom nächsten besiedelten Ortsbienenstand einzuhalten.“
* **§ 12 Abs 3:** „Geringere Abstände können mit Einverständnis der benachbarten Ortsimker vereinbart werden.“
* **§ 16 Abs 1:** „Die Aufstellung der Wandervölker hat ohne Rücksicht auf deren Zahl so zu erfolgen, daß sie wenigstens 100 m nach beiden Seitenrichtungen von anderen Wanderbienenständen und mindestens 200 m von der Flugfront bereits stehender Wanderbienenstände entfernt sind.“

* **§ 16 Abs 1 Satz 2:** „Geringere Entfernungen können im Einverständnis mit den unmittelbar benachbarten Wanderimkern vereinbart werden.“
* **§ 16 Abs 2:** „Von öffentlichen Verkehrswegen muß die Flugfront der Wanderbienenstände bei der Wanderung in die Waldtracht mindestens 10 m und bei der Wanderung in die Spättracht mindestens 50 m entfernt sein.“
* **§ 16 Abs 5:** „Die Bestimmungen des § 4 Abs. 3 und 4 gelten sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS mit den Suchworten ‚Bienenzucht‘ und ‚Bienenstand‘ (Vwgh, Lvwg, Justiz, Vfgh): Die gefundenen Entscheidungen zum Gesetz von 1998 nennen in den Normangaben § 22 (Bienenrassen) und § 24; zu §§ 4, 12 und 16 nichts. Zum Vorgängergesetz (LGBl Nr 61/1956): OGH RS0033302 (ECLI:AT:OGH0002:1967:RS0033302): »Ein über die Bestimmungen des stmk LG über die Bienenzucht LGBl Nr 61/1956 hinausgehender Schutz des Nachbarn auf Grund des § 364 ABGB ist nicht auszuschließen.«

## Befunde

* **Ein Abstand nach diesem Gesetz schließt einen Anspruch nach § 364 ABGB nicht aus** (**Analogie** vom Gesetz 1956, RS0033302).
* **Sieben Meter zur Grenze, außer der Grundeigentümer gestattet weniger, Scheidemittel oder Höhe (`stmk_heim_sieben`, `stmk_ausnahmen`).**
* **Ein Bescheid des Bürgermeisters macht das Ergebnis offen (`stmk_bescheid_offen`):** ‚Abweichungen‘ können nach beiden Seiten gehen; welche Zahl gilt, sagt der Bescheid.
* **Wanderstände 500 m bei bis zu 50 Völkern, 1000 m darüber, außer bei Einverständnis (`stmk_wander_500_1000`).**
* **Die Zahlen für Waldtracht und Spättracht betreffen nur die Flugfront zum Verkehrsweg (`stmk_verkehrsweg`).**

**Annahmen (Lesarten):** (1) Die Grenze gilt inklusive (‚mindestens‘). (2) Gestattung, Scheidemittel, Höhe, Einverständnis und Bescheid sind festgestellte Tatsachen. (3) § 12 zählt die Völker des neuen Wanderbienenstandes. (4) Der Bescheid nach § 4 Abs 3 (über § 16 Abs 5 auch bei § 16) wird nicht ausgewertet. Er steht vor allen Ausnahmen, weil er die Abstände auch vergrößern kann. (5) `front := false` meint seitlich; für einen Stand dahinter nennt § 16 Abs 1 nichts. `gestattet` und `einverstaendnis` meinen: für den geprüften Abstand.

## Geltungsbeginn

§ 4 (`LST40012011`), § 12 (`LST40012019`) und § 16 (`LST40012023`) rechnen seit 17. März 1998, dem Beginn der RIS-Fassung. Für frühere Tage ist das Ergebnis `nichtModelliert` (Gesetz LGBl Nr 61/1956).

## Nicht modelliert

§ 1 bis § 3 (die Ausnahme vom Begriff der Neuaufstellung in § 3 Abs 2 ist in die Eingabe `neuaufstellung` zu nehmen; § 2 lässt andere Abstandsvorschriften unberührt), § 4 Abs 4 (Abrücken nach Verlegung eines Verkehrsweges), § 5 bis § 11, § 13 bis § 15 (darunter § 13 Abs 2: Zustimmung der Nachbarn, wenn die Flugfront näher als 25 m liegt, nicht gerechnet), § 16 Abs 3 und 4 (Trachtschutz im Umkreis von 3 km), § 17 bis § 26. Nicht modelliert ist auch § 12 Abs 1 (‚genügend
weiter Abstand‘ von den besiedelten Ortsbienenständen): `wanderOrtRegel` prüft nur die Zahl des Abs 2.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4, 12, 16 Stmk. Bienenzuchtgesetz | `stmk_wander_mono`

namespace AustrianLawLean.StmkBZG.Bienenstand

open AustrianLawLean.Grundlagen.Mindestabstand

/-! ## Hausbienenstand (§ 4) -/

/-- Festgestellte Tatsachen zu § 4: `gestattet` durch den Grundeigentümer (Abs 1), Scheidemittel und Höhe (Abs 2), `bescheid` des
Bürgermeisters mit Abweichungen (Abs 3). -/
structure Lage where
  neuaufstellung : Bool
  flugGegenFremd : Bool
  gestattet : Bool
  scheidemittel : Bool
  hoeher : Bool
  bescheid : Bool

/-- § 4 Abs 1, 2, 3 und 5. -/
def heimRegel (l : Lage) : Abstandsregel :=
  if l.bescheid then .offen
  else if !l.neuaufstellung then .giltNicht
  else if !l.flugGegenFremd then .ohneMindestzahl
  else if l.gestattet || l.scheidemittel || l.hoeher then .ohneMindestzahl
  else .mindestens 7

/-- Musterfall: neuer Stand zum fremden Grundstück oder Verkehrsweg, ohne Ausnahme. -/
def musterLage : Lage := ⟨true, true, false, false, false, false⟩

/-- § 4 Abs 1: 6 m sind zu wenig, 7 m genügen. -/
theorem stmk_heim_sieben :
    genuegt (heimRegel musterLage) 6 = some false ∧ genuegt (heimRegel musterLage) 7 = some true := by
  decide

/-- § 4 Abs 1, 2 und 5: Gestattung, Scheidemittel, Höhe und abgewendete Flugöffnungen heben die Zahl auf; ohne Neuaufstellung gilt
die Regel nicht. -/
theorem stmk_ausnahmen :
    heimRegel { musterLage with gestattet := true } = .ohneMindestzahl ∧
    heimRegel { musterLage with scheidemittel := true } = .ohneMindestzahl ∧
    heimRegel { musterLage with hoeher := true } = .ohneMindestzahl ∧
    heimRegel { musterLage with flugGegenFremd := false } = .ohneMindestzahl ∧
    heimRegel { musterLage with neuaufstellung := false } = .giltNicht := by
  decide

/-- § 4 Abs 3: Ein Bescheid macht das Ergebnis in jedem Fall offen. -/
theorem stmk_bescheid_offen (l : Lage) (h : l.bescheid = true) : heimRegel l = .offen := by
  simp [heimRegel, h]

/-- Anwendung. -/
example : heimRegel { musterLage with bescheid := true, gestattet := true } = .offen :=
  stmk_bescheid_offen _ rfl

/-! ## Wanderbienenstände (§ 12, § 16) -/

/-- § 12 Abs 2 und 3: Abstand zum nächsten besiedelten Ortsbienenstand (Luftlinie). -/
def wanderOrtRegel (voelker : Nat) (einverstaendnis : Bool) : Abstandsregel :=
  if einverstaendnis then .ohneMindestzahl else .mindestens (if 50 < voelker then 1000 else 500)

/-- § 16 Abs 1 und 5: Abstand zu anderen Wanderbienenständen; `front`: zur Flugfront bereits stehender Stände, sonst seitlich. -/
def wanderWanderRegel (front einverstaendnis bescheid : Bool) : Abstandsregel :=
  if bescheid then .offen
  else if einverstaendnis then .ohneMindestzahl
  else .mindestens (if front then 200 else 100)

/-- Art der Wanderung nach § 16 Abs 2. -/
inductive Tracht where
  | waldtracht
  | spaettracht
  | andere
  deriving DecidableEq

/-- § 16 Abs 2 und 5: Abstand der Flugfront von Wanderbienenständen zu öffentlichen Verkehrswegen. -/
def verkehrswegRegel (t : Tracht) (bescheid : Bool) : Abstandsregel :=
  if bescheid then .offen
  else match t with
    | .waldtracht => .mindestens 10
    | .spaettracht => .mindestens 50
    | .andere => .giltNicht

/-- § 12 Abs 2 und 3: 50 Völker ergeben 500 m, 51 ergeben 1000 m, Einverständnis hebt die Zahl auf. -/
theorem stmk_wander_500_1000 :
    wanderOrtRegel 50 false = .mindestens 500 ∧ wanderOrtRegel 51 false = .mindestens 1000 ∧
    wanderOrtRegel 51 true = .ohneMindestzahl := by
  decide

/-- § 12 Abs 2: Was für den größeren Stand genügt, genügt auch für den kleineren. -/
theorem stmk_wander_mono (klein gross abstand : Nat) (e : Bool) (h : klein ≤ gross)
    (hg : genuegt (wanderOrtRegel gross e) abstand = some true) :
    genuegt (wanderOrtRegel klein e) abstand = some true := by
  cases e with
  | true => rfl
  | false =>
    by_cases h1 : 50 < klein
    · have h2 : 50 < gross := by omega
      simpa [wanderOrtRegel, genuegt, h1, h2] using hg
    · by_cases h2 : 50 < gross <;> simp [wanderOrtRegel, genuegt, h1, h2] at hg ⊢ <;> omega

/-- Anwendung: 1000 m für 60 Völker genügen auch für 40. -/
example : genuegt (wanderOrtRegel 40 false) 1000 = some true :=
  stmk_wander_mono 40 60 1000 false (by decide) (by decide)

/-- § 16 Abs 1 und 5: 100 m seitlich, 200 m zur Flugfront. -/
theorem stmk_wander_100_200 :
    wanderWanderRegel false false false = .mindestens 100 ∧ wanderWanderRegel true false false = .mindestens 200 ∧
    wanderWanderRegel true true false = .ohneMindestzahl ∧ wanderWanderRegel true true true = .offen := by
  decide

/-- § 16 Abs 2: Waldtracht 10 m, Spättracht 50 m. -/
theorem stmk_verkehrsweg :
    verkehrswegRegel .waldtracht false = .mindestens 10 ∧ verkehrswegRegel .spaettracht false = .mindestens 50 ∧
    verkehrswegRegel .andere false = .giltNicht ∧ verkehrswegRegel .spaettracht true = .offen := by
  decide

/-! ## Stichtag -/

/-- Beginn der gelesenen Fassung von § 4, § 12 und § 16. -/
def fassungAb : Grundlagen.Datum := ⟨1998, 3, 17⟩

/-- § 4 am Stichtag. -/
def heimRegelAm (stichtag : Grundlagen.Datum) (l : Lage) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungAb then .nichtModelliert else heimRegel l

/-- § 12 am Stichtag. -/
def wanderOrtRegelAm (stichtag : Grundlagen.Datum) (voelker : Nat) (einverstaendnis : Bool) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungAb then .nichtModelliert else wanderOrtRegel voelker einverstaendnis

/-- § 16 Abs 1 am Stichtag. -/
def wanderWanderRegelAm (stichtag : Grundlagen.Datum) (front einverstaendnis bescheid : Bool) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungAb then .nichtModelliert else wanderWanderRegel front einverstaendnis bescheid

/-- § 16 Abs 2 am Stichtag. -/
def verkehrswegRegelAm (stichtag : Grundlagen.Datum) (t : Tracht) (bescheid : Bool) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungAb then .nichtModelliert else verkehrswegRegel t bescheid

/-- Grenztage. -/
theorem stmk_stichtag_fassung :
    heimRegelAm ⟨1998, 3, 16⟩ musterLage = .nichtModelliert ∧ heimRegelAm ⟨1998, 3, 17⟩ musterLage = .mindestens 7 ∧
    wanderOrtRegelAm ⟨1998, 3, 16⟩ 60 false = .nichtModelliert ∧ wanderOrtRegelAm ⟨1998, 3, 17⟩ 60 false = .mindestens 1000 ∧
    wanderWanderRegelAm ⟨1998, 3, 16⟩ true false false = .nichtModelliert ∧
    wanderWanderRegelAm ⟨1998, 3, 17⟩ true false false = .mindestens 200 ∧
    verkehrswegRegelAm ⟨1998, 3, 16⟩ .waldtracht false = .nichtModelliert ∧
    verkehrswegRegelAm ⟨1998, 3, 17⟩ .waldtracht false = .mindestens 10 := by
  decide

end AustrianLawLean.StmkBZG.Bienenstand
