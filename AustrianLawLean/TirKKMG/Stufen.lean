import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Krisen- und Katastrophenmanagementgesetz 2025: Stufen der Katastrophe und zuständige Behörde (§§ 2 und 3)

Fassung: RIS, Tiroler Landesrecht, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer 20001011), §§ 2 und 3 in der Fassung
seit 1. Mai 2025 (§ 2 `LTI40052115`, § 3 `LTI40052116`). Dokumentnummern in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 2 Abs 3** (`LTI40052115`): „Großschadensereignisse sind Katastrophen mit Schadenslagen, zu deren Bekämpfung während eines
  durchgehenden Zeitraums von zumindest acht Stunden insgesamt mehr als 100 Personen notwendig im Einsatz sind.“
* **§ 2 Abs 9** (`LTI40052115`): „Örtliche Katastrophen sind Katastrophen, a) deren unmittelbare Auswirkungen nicht über das Gebiet
  einer Gemeinde hinausgehen und b) zu deren Abwehr und Bekämpfung die Gemeinde mit den ihr zur Verfügung stehenden Mitteln und
  Hilfs- und Rettungskräften in der Lage ist.“
* **§ 2 Abs 10** (`LTI40052115`): „Gemeindeüberschreitende Katastrophen sind Katastrophen, a) deren unmittelbare Auswirkungen über das
  Gebiet einer Gemeinde, nicht jedoch über das Gebiet eines Bezirkes hinausgehen, oder b) zu deren Abwehr und Bekämpfung die Gemeinde
  mit den ihr zur Verfügung stehenden Mitteln sowie Hilfs- und Rettungskräften nicht allein in der Lage ist.“
* **§ 2 Abs 11** (`LTI40052115`): „Bezirksüberschreitende Katastrophen sind Katastrophen, deren unmittelbare Auswirkungen sich auf das
  Gebiet mehrerer politischer Bezirke erstrecken oder deren Abwehr und Bekämpfung von landesweiter Bedeutung ist.“
* **§ 3 Abs 1 bis 3** (`LTI40052116`): „Behörde für die Vorbereitung und die Durchführung der Abwehr und der Bekämpfung örtlicher
  Katastrophen ist der Bürgermeister.“ „[…] gemeindeüberschreitender Katastrophen ist die Bezirkshauptmannschaft.“ „[…]
  bezirksüberschreitender Katastrophen ist die Landesregierung.“
* **§ 3 Abs 4** (`LTI40052116`): „Sobald und soweit die Landesregierung kraft Weisung die Vorbereitung oder die Durchführung der Abwehr
  und der Bekämpfung gemeindeüberschreitender Katastrophen an sich zieht, hat die Bezirkshauptmannschaft von ihrer Zuständigkeit keinen
  Gebrauch zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche am 30. 12. 2026 in den Rechtssätzen des RIS (VwGH, VfGH, Justiz, Landesverwaltungsgerichte) nach den Worten ‚Krisen- und
Katastrophenmanagementgesetz‘ und ‚Tiroler Katastrophenmanagementgesetz‘ (Vorgängergesetz): Treffer nur bei Entscheidungstexten des LVwG
Tirol, deren angeführte Normen andere Gesetze sind; eine (LVwG-2024/35/1422-6) nennt daneben ‚TKKMG §2 Abs2‘ aus der Zeit vor diesem Gesetz
(Entscheidungstext nicht gelesen). Entscheidungstexte des VwGH nicht durchsucht. Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Gleichzeitig bezirksüberschreitend und ‚nicht allein in der Lage‘ (`stufe_mehrere_bezirke`, Lesart)**: Abs 10 lit b verlangt nur, dass
  die Gemeinde nicht allein in der Lage ist, ohne Grenze nach oben; er trifft auch auf Katastrophen zu, deren Auswirkungen sich auf mehrere
  Bezirke erstrecken. Das Modell führt Abs 11 als die speziellere Stufe (Behörde: Landesregierung).
* **Die Stufe ‚örtlich‘ braucht beides (`stufe_oertlich_braucht_beides`)**: Eine Katastrophe, die nur eine Gemeinde trifft, ist nicht
  örtlich, wenn die Gemeinde sie nicht allein bewältigen kann; dann ist sie gemeindeüberschreitend (Abs 10 lit b).

## Geltungsbeginn

§§ 2 und 3 gelten seit 1. Mai 2025 (§ 33 Abs 1: mit Ablauf des Tages der Kundmachung). Für Ereignisse davor ist das Gesetz nicht
anzuwenden; `Lage.stufeAm` antwortet dort `none`. Gelesen: §§ 2, 3, 33 im RIS-Volltext.

## Nicht modelliert

* § 2 Abs 1 (Begriff der Katastrophe: Gefahr in großem Umfang; sekundäre Katastrophe) und Abs 2 (Lawinenkatastrophe): als Eingabe
  `istKatastrophe` angenommen. Abs 4 bis 8 (Abwehr, Bekämpfung, Maßnahmen): Begriffe ohne eigene Rechtsfolge.
* § 2 Abs 12 (Krise) und Abs 13 bis 23 (Begriffe zu Notfallplan-Betrieben): Wertungen und Verweise auf Unionsrecht.
* § 3 Abs 5 (Krisenmanagement) und § 4 (Einsatzleitung).
* § 21 Abs 4: Bei Gefahr im Verzug können Bezirkshauptmannschaft bzw. Landesregierung bis zum Einschreiten der zuständigen Behörde
  selbst Maßnahmen verfügen; die Funktion `behoerde` gibt nur die ordentliche Zuständigkeit.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2 und 3 Tiroler Krisen- und Katastrophenmanagementgesetz 2025 | `gross_grenzen`, `stufe_oertlich_braucht_beides`

namespace AustrianLawLean.TirKKMG.Stufen

open AustrianLawLean.Grundlagen.Wertung

/-- § 2 Abs 3: Ob eine Katastrophe ein Großschadensereignis ist. `stunden` sind die durchgehenden Stunden des Zeitraums, `personen` die
    in diesem Zeitraum insgesamt notwendig im Einsatz befindlichen. Schwellen: mindestens acht Stunden, mehr als 100 Personen.
    `istKatastrophe` ist die Wertung nach Abs 1. -/
def grossschadensereignis (istKatastrophe : Wertung) (stunden personen : Nat) : Wertung :=
  istKatastrophe.und (Wertung.ofBool (decide (8 ≤ stunden) && decide (100 < personen)))

/-- § 2 Abs 3, Grenzen: 8 Stunden und 101 Personen reichen, 7 Stunden oder 100 Personen nicht. -/
theorem gross_grenzen :
    grossschadensereignis .ja 8 101 = .ja ∧ grossschadensereignis .ja 7 101 = .nein ∧ grossschadensereignis .ja 8 100 = .nein := by decide

/-- § 2 Abs 3: Ohne Katastrophe gibt es kein Großschadensereignis, bei jeder Dauer und Zahl. -/
theorem gross_ohne_katastrophe (s p : Nat) : grossschadensereignis .nein s p = .nein := by
  simp only [grossschadensereignis]
  cases h : Wertung.ofBool (decide (8 ≤ s) && decide (100 < p)) <;> rfl

/-- Die Lage: Wie weit reichen die unmittelbaren Auswirkungen, und was kann die Gemeinde? -/
structure Lage where
  /-- Anzahl der Gemeinden, auf deren Gebiet sich die unmittelbaren Auswirkungen erstrecken. -/
  gemeinden : Nat
  /-- Anzahl der politischen Bezirke, auf die sie sich erstrecken (Lesart: die Stadt Innsbruck zählt als Bezirk). -/
  bezirke : Nat
  /-- Ob die Gemeinde mit ihren Mitteln sowie Hilfs- und Rettungskräften allein in der Lage ist (§ 2 Abs 9 lit b, Abs 10 lit b). -/
  gemeindeAlleinFaehig : Wertung
  /-- Ob die Abwehr und Bekämpfung von landesweiter Bedeutung ist (§ 2 Abs 11). -/
  landesweiteBedeutung : Wertung

/-- Die Stufe der Katastrophe nach § 2 Abs 9 bis 11. -/
inductive Stufe where
  | oertlich
  | gemeindeueberschreitend
  | bezirksueberschreitend
  /-- Die Tatsachen oder Wertungen reichen für die Einordnung nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Lage ist möglich: mindestens eine Gemeinde und ein Bezirk, nicht mehr Bezirke als Gemeinden. -/
def Lage.moeglich (l : Lage) : Bool := decide (1 ≤ l.bezirke) && decide (l.bezirke ≤ l.gemeinden)

/-- § 2 Abs 9 bis 11. Mehrere Bezirke oder landesweite Bedeutung: bezirksüberschreitend (Abs 11, Lesart: speziellere Stufe). Sonst:
    mehrere Gemeinden oder eine Gemeinde, die nicht allein fähig ist: gemeindeüberschreitend (Abs 10); eine Gemeinde, die allein fähig ist:
    örtlich (Abs 9). Unmögliche Angaben geben `none`. -/
def Lage.stufe (l : Lage) : Option Stufe :=
  if !l.moeglich then none
  else if 2 ≤ l.bezirke then some .bezirksueberschreitend
  else some <| match l.landesweiteBedeutung with
    | .ja => .bezirksueberschreitend
    | .offen => .offen
    | .nein =>
      if 2 ≤ l.gemeinden then .gemeindeueberschreitend
      else match l.gemeindeAlleinFaehig with
        | .ja => .oertlich
        | .nein => .gemeindeueberschreitend
        | .offen => .offen

/-- Mehrere Bezirke: bezirksüberschreitend, gleich wie fähig die Gemeinde ist und wie die Bedeutung bewertet wird. -/
theorem stufe_mehrere_bezirke (g b : Nat) (f w : Wertung) (hb : 2 ≤ b) (hg : b ≤ g) :
    (Lage.mk g b f w).stufe = some .bezirksueberschreitend := by
  have h1 : (decide (1 ≤ b) && decide (b ≤ g)) = true := by
    simp only [Bool.and_eq_true, decide_eq_true_eq]; omega
  simp only [Lage.stufe, Lage.moeglich, h1, Bool.not_true, Bool.false_eq_true, ite_false, hb, ite_true]

/-- Anwendung: zwei Gemeinden in zwei Bezirken, obwohl eine Gemeinde allein fähig wäre. -/
example : (Lage.mk 2 2 .ja .nein).stufe = some .bezirksueberschreitend :=
  stufe_mehrere_bezirke 2 2 .ja .nein (by decide) (by decide)

/-- Örtlich nur, wenn die Auswirkungen auf eine Gemeinde begrenzt sind, diese allein fähig ist und keine landesweite Bedeutung besteht. -/
theorem stufe_oertlich_braucht_beides (l : Lage) (h : l.stufe = some .oertlich) :
    l.gemeinden = 1 ∧ l.gemeindeAlleinFaehig = .ja ∧ l.landesweiteBedeutung = .nein := by
  obtain ⟨g, b, f, w⟩ := l
  simp only [Lage.stufe, Lage.moeglich] at h
  split at h
  · cases h
  rename_i hm
  simp only [Bool.not_eq_true', Bool.not_eq_false, Bool.and_eq_true, decide_eq_true_eq] at hm
  split at h
  · cases h
  cases w <;> cases f <;> simp only [Option.some.injEq] at h <;> (try split at h) <;> simp_all
  omega

/-- Beide Seiten: eine Gemeinde allein fähig ist örtlich, dieselbe ohne die Fähigkeit nicht; bei offener Wertung offen; unmögliche Angaben `none`. -/
example : (Lage.mk 1 1 .ja .nein).stufe = some .oertlich ∧ (Lage.mk 1 1 .nein .nein).stufe = some .gemeindeueberschreitend ∧
    (Lage.mk 2 1 .ja .nein).stufe = some .gemeindeueberschreitend ∧ (Lage.mk 1 1 .offen .nein).stufe = some .offen ∧
    (Lage.mk 1 1 .ja .offen).stufe = some .offen ∧ (Lage.mk 1 1 .ja .ja).stufe = some .bezirksueberschreitend ∧
    (Lage.mk 0 1 .ja .nein).stufe = none ∧ (Lage.mk 1 2 .ja .nein).stufe = none := by decide

/-- Die Behörde nach § 3 Abs 1 bis 3. -/
inductive Behoerde where
  | buergermeister
  | bezirkshauptmannschaft
  | landesregierung
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 1 bis 4: die Behörde nach der Stufe; hat die Landesregierung eine gemeindeüberschreitende Katastrophe durch Weisung an sich
    gezogen (Abs 4), ist sie zuständig. `soweit` die Weisung reicht: die Angabe gilt für den gezogenen Teil. -/
def behoerde (s : Stufe) (vonLandesregierungGezogen : Bool) : Behoerde :=
  match s with
  | .oertlich => .buergermeister
  | .gemeindeueberschreitend => if vonLandesregierungGezogen then .landesregierung else .bezirkshauptmannschaft
  | .bezirksueberschreitend => .landesregierung
  | .offen => .offen

/-- § 3 Abs 4 wirkt nur bei gemeindeüberschreitenden Katastrophen: bei örtlichen bleibt der Bürgermeister zuständig. -/
theorem behoerde_weisung_nur_gemeindeueberschreitend :
    behoerde .oertlich true = .buergermeister ∧ behoerde .gemeindeueberschreitend true = .landesregierung ∧
    behoerde .gemeindeueberschreitend false = .bezirkshauptmannschaft ∧ behoerde .bezirksueberschreitend false = .landesregierung := by decide

/-! ## Geltungsbeginn -/

/-- Inkrafttreten (§ 33 Abs 1). -/
def stichtag : AustrianLawLean.Grundlagen.Datum := ⟨2025, 5, 1⟩

/-- Die Stufe eines Ereignisses am Tag `tag`: vor dem 1. Mai 2025 gibt es keine Antwort (`none`). -/
def Lage.stufeAm (l : Lage) (tag : AustrianLawLean.Grundlagen.Datum) : Option Stufe :=
  if AustrianLawLean.Grundlagen.Datum.lt tag stichtag then none else l.stufe

/-- § 33 Abs 1: beide Seiten des Geltungsbeginns. -/
example : (Lage.mk 2 2 .ja .nein).stufeAm ⟨2025, 4, 30⟩ = none ∧ (Lage.mk 2 2 .ja .nein).stufeAm ⟨2025, 5, 1⟩ = some .bezirksueberschreitend := by
  decide

end AustrianLawLean.TirKKMG.Stufen
