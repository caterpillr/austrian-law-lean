import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Hitze, Sonne und Vibrationen (§ 66 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 66 (`NOR12108963`).

Dazu aus der Hitzeschutzverordnung (BGBl. II Nr. 325/2025): § 1 (`NOR40274780`), § 4 (`NOR40274783`), § 5 (`NOR40274784`), § 6 (`NOR40274785`), § 9 (`NOR40274788`). Aus der Verordnung Lärm und Vibrationen (BGBl. II Nr. 22/2006): § 3 (`NOR40075155`), § 4 (`NOR40110592`).

* **Hitzewarnung ab Stufe 2 (gelb):** Bei Arbeiten im Freien muss der Betrieb dann seine festgelegten Maßnahmen umsetzen, etwa früher beginnen, Schatten schaffen oder Pausen einteilen. Die Warnung kommt von der GeoSphere Austria.
* **Trinken und Kleidung:** Bei Arbeiten im Freien gibt es vom Betrieb bei Hitze etwas zu trinken und gegen die Sonne Kleidung mit UV-Schutz, mindestens T-Shirt und Hose bis zum Knie. Er muss auch dafür sorgen, dass sie getragen wird. Eine Hitzewarnung braucht es dafür nicht. Sonnencreme allein genügt nicht.
* **Krankabinen im Freien:** Sie müssen kühlbar sein. Für alte Kabinen gilt das ab 1. Juni 2027.
* **Keine Temperatur, ab der Schluss ist:** Weder § 66 noch die Verordnung nennt eine Gradzahl. Am Bau gibt es eigene Regeln für Schlechtwetter, zu dem auch Hitze zählt (`BSchEG/Anspruch`).
* **Drinnen:** Dort gilt die Hitzeschutzverordnung nicht. Der Betrieb muss Hitze, Kälte, Zugluft und Ähnliches trotzdem so gering wie möglich halten (§ 66 Abs 2).
* **Seit wann:** § 66 gilt in dieser Fassung seit 1. Jänner 1995, die Hitzeschutzverordnung seit 1. Jänner 2026.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §66`, kein Treffer.

## Zweifel

* **Arbeiten von kurzer Dauer:** Sie sind von der Hitzeschutzverordnung ausgenommen. Wie lange kurz ist, sagt sie nicht.
* **Unter Stufe 2:** Die Verordnung verlangt dann noch nicht, die festgelegten Maßnahmen umzusetzen. Getränke und UV-Kleidung hängen nicht an der Warnstufe. Die allgemeine Pflicht nach § 66 besteht auch an solchen Tagen.
* **Land- und Forstwirtschaft:** Dafür gilt eine eigene Verordnung. Sie ist hier nicht geprüft.

## Nicht modelliert

* @nicht-modelliert 10008910/p66/abs1: Erschütterungen und andere Einwirkungen möglichst gering halten, siehe aber die Grenzwerte unten.
* @nicht-modelliert 10008910/p66/abs2: Blendung, Zugluft, Geruch, Hitze, Kälte und Nässe möglichst gering halten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 66 ASchG: Schutz vor Hitze und Sonne bei Arbeit im Freien, Krankabinen, Vibrationen, Erholzeiten | `hitzeplan_ab_warnstufe_2`, `uv_kleidung_ohne_warnung`, `alte_krankabine_ab_juni_2027`, `vibration_grenzwerte`

namespace AustrianLawLean.ASchG.HitzeUndVibration

open Grundlagen Grundlagen.Wertung

/-- Hitzewarnung der GeoSphere Austria. -/
inductive Warnung where
  /-- Keine Warnung oder grün (Stufe 1). -/
  | keine
  /-- Stufe 2: Vorsicht. -/
  | gelb
  /-- Stufe 3. -/
  | orange
  /-- Stufe 4. -/
  | rot
  deriving DecidableEq, Repr

/-- § 1 und § 9 Abs 2 der Hitzeschutzverordnung: Gilt sie für diese Arbeit? Sie erfasst Arbeiten im Freien, bei denen Hitze oder UV-Strahlung der Sonne einwirken kann, außer Arbeiten von kurzer Dauer. -/
def verordnungGilt (tag : Datum) (imFreien : Bool) (hitzeMoeglich kurzeDauer : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (imFreien && (⟨2026, 1, 1⟩ : Datum).le tag)) (Wertung.und hitzeMoeglich kurzeDauer.nicht)

/-- § 4 Abs 4 der Hitzeschutzverordnung: Muss der Betrieb seine Maßnahmen gegen Hitze und UV-Strahlung jetzt umsetzen? `gilt`: Ergebnis von `verordnungGilt`. -/
def umsetzen (gilt : Wertung) (w : Warnung) : Wertung := Wertung.und gilt (Wertung.ofBool (w ≠ .keine))

/-- § 5 Abs 1 der Hitzeschutzverordnung: Muss der Betrieb Trinkwasser oder ein anderes alkoholfreies Getränk bereitstellen? `hitze`: Es ist heiß. Eine Warnstufe nennt der Absatz nicht. -/
def getraenkeNoetig (gilt hitze : Wertung) : Wertung := Wertung.und gilt hitze

/-- § 5 Abs 2 der Hitzeschutzverordnung: Muss der Betrieb Kleidung mit UV-Schutz bereitstellen und dafür sorgen, dass sie getragen wird? `sonne`: Die Leute sind bei der Arbeit der UV-Strahlung der Sonne ausgesetzt. Eine Warnstufe nennt der Absatz nicht. -/
def uvKleidungNoetig (gilt sonne : Wertung) : Wertung := Wertung.und gilt sonne

/-- Arten von Kabinen. -/
inductive Kabine where
  /-- `alt`: Sie konnte am 1. Jänner 2026 nicht gekühlt werden. -/
  | kran (alt : Bool)
  /-- Selbstfahrendes Arbeitsmittel in Tagbauen, auf Baustellen und an ähnlichen Orten. `alt`: Es hatte am 1. Jänner 2026 keine Klimaanlage und war schon im Einsatz. -/
  | fahrzeug (alt : Bool)
  deriving DecidableEq, Repr

/-- §§ 6 und 9 der Hitzeschutzverordnung: Muss diese Kabine an diesem Tag gekühlt werden können? `gilt`: Ergebnis von `verordnungGilt`, für einen Kran in der Halle also `nein`. Bei alten Fahrzeugen muss erst das nächste, das der Betrieb anschafft, eine Klimaanlage haben. Bis dahin sind andere Maßnahmen festzulegen. -/
def kuehlungPflicht (gilt : Wertung) (k : Kabine) (tag : Datum) : Wertung :=
  Wertung.und gilt (Wertung.ofBool (match k with
    | .kran alt => !alt || (⟨2027, 6, 1⟩ : Datum).le tag
    | .fahrzeug alt => !alt))

/-- § 66 Abs 3: Muss der Betrieb zum Ausgleich die Arbeit kürzen, unterbrechen oder Erholzeiten geben? `belastung`: gesundheitsgefährdende Erschütterungen oder andere besondere Belastung, etwa im Kühlraum. `andersVertretbar`: Andere Maßnahmen vermeiden sie oder verringern sie auf ein vertretbares Maß.
    * @key 10008910/p66/abs3 -/
def ausgleich (belastung andersVertretbar : Wertung) : Wertung := Wertung.und belastung andersVertretbar.nicht

/-- Vibrationen, im Tagesschnitt über acht Stunden in Hundertstel m/s². -/
inductive Vibration where
  /-- Hand und Arm, etwa beim Bohrhammer. -/
  | handArm (wert : Nat)
  /-- Ganzer Körper, etwa auf dem Bagger. -/
  | ganzkoerper (wert : Nat)
  deriving DecidableEq, Repr

/-- Folge der Belastung durch Vibrationen. -/
inductive Folge where
  | keine
  /-- Über dem Auslösewert: informieren, unterweisen, Programm mit Maßnahmen. -/
  | massnahmen
  /-- Über dem Grenzwert: unzulässig, sofort senken. -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- §§ 3 und 4 der Verordnung Lärm und Vibrationen: Was folgt aus dem gemessenen Wert? Für Jugendliche ist schon der Auslösewert die Grenze. -/
def folge (v : Vibration) (jugendlich : Bool) : Folge :=
  let (wert, ausloese, grenze) := match v with
    | .handArm w => (w, 250, 500)
    | .ganzkoerper w => (w, 50, 115)
  if wert > (if jugendlich then ausloese else grenze) then .unzulaessig else if wert > ausloese then .massnahmen else .keine

/-- **Hitzewarnung:** Ab Stufe gelb muss der Betrieb bei Arbeiten im Freien handeln. Ohne Warnung verlangt die Verordnung das noch nicht. -/
theorem hitzeplan_ab_warnstufe_2 :
    let bau := verordnungGilt ⟨2027, 7, 15⟩ true .ja .nein
    umsetzen bau .gelb = .ja ∧ umsetzen bau .orange = .ja ∧ umsetzen bau .rot = .ja ∧ umsetzen bau .keine = .nein := by decide +kernel

/-- **Wo die Verordnung gilt:** im Freien und seit 1. Jänner 2026, nicht im Büro und nicht bei Arbeiten von kurzer Dauer. -/
theorem nur_im_freien :
    verordnungGilt ⟨2026, 1, 1⟩ true .ja .nein = .ja ∧ verordnungGilt ⟨2025, 12, 31⟩ true .ja .nein = .nein ∧ verordnungGilt ⟨2027, 7, 15⟩ false .ja .nein = .nein ∧
    verordnungGilt ⟨2027, 7, 15⟩ true .ja .ja = .nein ∧ verordnungGilt ⟨2027, 7, 15⟩ true .nein .nein = .nein ∧ verordnungGilt ⟨2027, 7, 15⟩ true .ja .offen = .offen := by decide +kernel

/-- **Alte Krankabine:** Sie muss erst ab 1. Juni 2027 kühlbar sein, eine neue sofort. Ein alter Bagger ohne Klimaanlage darf weiterfahren. -/
theorem alte_krankabine_ab_juni_2027 :
    let pflicht := fun (k : Kabine) (tag : Datum) => kuehlungPflicht (verordnungGilt tag true .ja .nein) k tag
    pflicht (.kran true) ⟨2027, 5, 31⟩ = .nein ∧ pflicht (.kran true) ⟨2027, 6, 1⟩ = .ja ∧ pflicht (.kran false) ⟨2026, 1, 1⟩ = .ja ∧ pflicht (.kran false) ⟨2025, 12, 31⟩ = .nein ∧
    pflicht (.fahrzeug true) ⟨2030, 7, 1⟩ = .nein ∧ pflicht (.fahrzeug false) ⟨2026, 1, 1⟩ = .ja ∧ pflicht (.fahrzeug false) ⟨2025, 12, 31⟩ = .nein := by decide +kernel

/-- **Kran in der Halle:** Dort gilt die Hitzeschutzverordnung nicht, auch nicht für die Kabine. -/
theorem hallenkran_nicht_erfasst : kuehlungPflicht (verordnungGilt ⟨2027, 7, 15⟩ false .ja .nein) (.kran false) ⟨2027, 7, 15⟩ = .nein := by decide +kernel

/-- **Sonne ohne Hitzewarnung:** Getränke bei Hitze und Kleidung mit UV-Schutz sind auch ohne Warnung Pflicht, nicht aber die Maßnahmen aus dem Hitzeplan. -/
theorem uv_kleidung_ohne_warnung :
    let bau := verordnungGilt ⟨2027, 7, 15⟩ true .ja .nein
    umsetzen bau .keine = .nein ∧ uvKleidungNoetig bau .ja = .ja ∧ uvKleidungNoetig bau .nein = .nein ∧ getraenkeNoetig bau .ja = .ja ∧ getraenkeNoetig bau .nein = .nein ∧
    uvKleidungNoetig (verordnungGilt ⟨2027, 7, 15⟩ false .ja .nein) .ja = .nein ∧ getraenkeNoetig (verordnungGilt ⟨2027, 7, 15⟩ false .ja .nein) .ja = .nein := by decide +kernel

/-- **Kühlraum:** Lässt sich die Kälte nicht anders ausgleichen, braucht es kürzere Einsätze oder Erholzeiten. -/
theorem erholzeit_bei_besonderer_belastung : ausgleich .ja .nein = .ja ∧ ausgleich .ja .ja = .nein ∧ ausgleich .nein .nein = .nein ∧ ausgleich .ja .offen = .offen := by decide

/-- **Vibrationen:** Über 2,5 m/s² an Hand und Arm muss der Betrieb handeln, über 5 m/s² ist die Belastung unzulässig. Für den ganzen Körper sind es 0,5 und 1,15 m/s². Für Jugendliche gelten die niedrigeren Werte als Grenze. -/
theorem vibration_grenzwerte :
    folge (.handArm 250) false = .keine ∧ folge (.handArm 251) false = .massnahmen ∧ folge (.handArm 500) false = .massnahmen ∧ folge (.handArm 501) false = .unzulaessig ∧
    folge (.ganzkoerper 50) false = .keine ∧ folge (.ganzkoerper 51) false = .massnahmen ∧ folge (.ganzkoerper 115) false = .massnahmen ∧ folge (.ganzkoerper 116) false = .unzulaessig ∧
    folge (.handArm 250) true = .keine ∧ folge (.handArm 251) true = .unzulaessig ∧ folge (.ganzkoerper 51) true = .unzulaessig := by decide

end AustrianLawLean.ASchG.HitzeUndVibration
