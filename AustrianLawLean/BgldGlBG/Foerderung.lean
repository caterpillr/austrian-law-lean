import AustrianLawLean.BgldGlBG.Entschaedigung

/-!
# Burgenländisches Gleichbehandlungs- und Antidiskriminierungsgesetz: Vorrang von Frauen, Ausbildung, Förderungsprogramm, Menschen mit Behinderungen (§§ 18 bis 21)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Fassung vom 29. Dezember 2026 (Gesetzesnummer 20001598). Quellen (RIS, Landesnormen, CC BY 4.0): § 18 (`LBG40029668`),
§ 19 (`LBG40029669`), § 20 (`LBG40029670`), § 21 (`LBG40029671`), § 68 (`LBG40029718`).

## Geltungsbeginn

Das Gesetz tritt nach § 68 Abs 1 mit dem 1. 10. 2026 in Kraft (Kopf von `BgldGlBG.Entschaedigung`). Funktionen mit dem Datum der
Entscheidung sagen davor nichts. Die Vorgängergesetze (Bgld. L-GBG, Bgld. ADG) sind nicht modelliert. § 67 Abs 11 nimmt
Aufnahmen mit früher erfolgter Ausschreibung nur von den §§ 7 bis 9 aus, nicht von § 18.

## Anwendungsbereich (Annahme)

Nach § 2 Abs 2 gilt für Bedienstete mit bundesrechtlich geregeltem Dienstrecht (Landeslehrpersonen) nur das 4. Hauptstück: Die
Funktionen dieses Moduls sind auf sie nicht anzuwenden.

## Lesarten

* **Männer.** § 18 Abs 5 und 6 und § 20 nennen nur Frauen und Bewerberinnen. Für andere Personen sagt das Modell
  `fuerAndereNichtGeregelt`, nicht `nein`.
* **Ausgewogenheit** nennt § 18 ohne Zahl; sie ist eine Eingabe. Die 50 % stehen in § 19 Abs 2 als Ziel des
  Frauenförderungsprogramms, nicht als Grenze des § 18.

## Befunde

* **Vorrang ohne Prozentsatz.** Anders als Kärnten (§ 41 K-LGlBG 2022: „weniger als 50 vH“) sagt § 18 nicht, ab welchem
  Verhältnis Frauen unterrepräsentiert sind.
* **Die Ausbildung kennt keine Gegengründe.** § 20 lässt Frauen bevorzugt zu, ohne die Ausnahme der überwiegenden Gründe in der
  Person eines Mitbewerbers, die § 18 Abs 5 und 6 kennen.

## Rechtsprechung

Zu §§ 18 bis 21 ist keine Entscheidung gefunden. Abfragen am 31. 12. 2026 (Rechtssätze und Texte): VwGH, Suchworte
‚Frauenförderungsgebot Burgenland‘, und Justiz, Suchworte ‚Frauenförderungsgebot Gemeinde Burgenland Kärnten bevorzugt‘, je
keine Treffer. Die Suche nur nach ‚Frauenförderungsgebot‘ trifft Entscheidungen zu anderen Gesetzen (Bund, andere Länder); sie
sind hier nicht ausgewertet. Die Funktionen sagen, was die Dienstgeberseite zu beachten hat, nicht, dass eine Person Anspruch
auf die Stelle hat.

## Nicht modelliert

* § 18 Abs 1 (Hinwirkungspflicht) und Abs 4 (die Liste der Funktionen im Frauenförderbereich Land).
* § 18 Abs 3 und Abs 5 Satz 2 und 3: welche Verwendungen und Entlohnungsgruppen beim Vergleich der Anteile zählen.
* § 19 Abs 2 (Inhalt des Programms) und § 21 Abs 1 und 2 (Gebot, Abstandnahme bei fehlender Eignung oder Verfügbarkeit).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 21 Burgenländisches Gleichbehandlungs- und Antidiskriminierungsgesetz (Vorrang von Frauen, Ausbildung, Programm, Behinderung) | `vorrangBgld_nie_bei_ausgewogen`, `ausbildungBgld_ohne_gegengruende`

set_option autoImplicit false

namespace AustrianLawLean.BgldGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Ergebnis der Vorrangregeln. -/
inductive VorrangBgld where
  /-- Die Person ist vorrangig aufzunehmen, zu bestellen oder zuzulassen. -/
  | vorrangig
  /-- Eine Voraussetzung fehlt. -/
  | keinVorrang
  /-- Eine Wertung ist offen. -/
  | offen
  /-- Die Person ist keine Frau: dazu sagt die Bestimmung nichts. -/
  | fuerAndereNichtGeregelt
  /-- Entscheidung vor dem 1. 10. 2026. -/
  | vorGeltungsbeginn
  deriving DecidableEq, Repr

/-- Die Wertungen und Tatsachen einer Auswahl nach § 18 Abs 5 (Planstelle) oder Abs 6 (Funktion). -/
structure AuswahlBgld where
  /-- Ist die Person eine Frau? -/
  frau : Bool
  /-- Ist in der Vergleichsgruppe (Abs 5: Verwendungs- oder Entlohnungsgruppe; Abs 6: Funktionen) die Ausgewogenheit erreicht? -/
  ausgewogen : Wertung
  /-- Ist sie gleich geeignet wie der bestgeeignete Mitbewerber? -/
  gleichGeeignet : Wertung
  /-- Überwiegen in der Person eines Mitbewerbers liegende Gründe? -/
  gruendeUeberwiegen : Wertung
  /-- Haben diese Gründe gegenüber Bewerberinnen eine unmittelbare oder mittelbare diskriminierende Wirkung (Abs 7)? -/
  gruendeDiskriminierend : Wertung

/-- Aus einer Wertung das Ergebnis des Vorrangs. -/
def vorrangAusBgld : Wertung → VorrangBgld
  | .ja => .vorrangig
  | .nein => .keinVorrang
  | .offen => .offen

/-- § 18 Abs 5 bis 7: Ist eine Bewerberin vorrangig aufzunehmen oder zu bestellen? Gründe mit diskriminierender Wirkung zählen
nicht (Abs 7).
@key 20001598/p18/abs5/satz1
@key 20001598/p18/abs6
@key 20001598/p18/abs7 -/
def vorrangBgld (entscheidung : Datum) (a : AuswahlBgld) : VorrangBgld :=
  if Datum.lt entscheidung geltungsbeginn then .vorGeltungsbeginn
  else if !a.frau then .fuerAndereNichtGeregelt
  else vorrangAusBgld
    (a.ausgewogen.nicht.und (a.gleichGeeignet.und (a.gruendeUeberwiegen.und a.gruendeDiskriminierend.nicht).nicht))

/-- Muster: Bewerberin, keine Ausgewogenheit, gleich geeignet, keine Gegengründe. -/
def musterAuswahlBgld : AuswahlBgld := ⟨true, .nein, .ja, .nein, .nein⟩

example : vorrangBgld ⟨2026, 10, 1⟩ musterAuswahlBgld = .vorrangig := by decide +kernel
example : vorrangBgld ⟨2026, 9, 30⟩ musterAuswahlBgld = .vorGeltungsbeginn := by decide +kernel
example : vorrangBgld ⟨2027, 3, 1⟩ { musterAuswahlBgld with frau := false } = .fuerAndereNichtGeregelt := by decide +kernel
example : vorrangBgld ⟨2027, 3, 1⟩ { musterAuswahlBgld with gleichGeeignet := .nein } = .keinVorrang := by decide +kernel
example : vorrangBgld ⟨2027, 3, 1⟩ { musterAuswahlBgld with gruendeUeberwiegen := .ja } = .keinVorrang := by decide +kernel
example : vorrangBgld ⟨2027, 3, 1⟩ { musterAuswahlBgld with gruendeUeberwiegen := .ja, gruendeDiskriminierend := .ja } = .vorrangig := by
  decide +kernel
example : vorrangBgld ⟨2027, 3, 1⟩ { musterAuswahlBgld with gruendeUeberwiegen := .offen } = .offen := by decide +kernel

/-- **Satz:** Ist die Ausgewogenheit erreicht, gibt es für keine Bewerberin an keinem Tag einen Vorrang. -/
theorem vorrangBgld_nie_bei_ausgewogen (t : Datum) (a : AuswahlBgld) (h : a.ausgewogen = .ja) : vorrangBgld t a ≠ .vorrangig := by
  cases a with
  | mk f g e r d =>
    subst h
    unfold vorrangBgld
    split
    · simp
    · cases f <;> simp [vorrangAusBgld, Wertung.und, Wertung.nicht]

example : vorrangBgld ⟨2027, 3, 1⟩ ⟨true, .ja, .ja, .nein, .nein⟩ ≠ .vorrangig := vorrangBgld_nie_bei_ausgewogen _ _ rfl

/-- § 20: Frauen sind bei bestehender Unterrepräsentation zu qualifizierenden Aus- und Weiterbildungsmaßnahmen bevorzugt
zuzulassen, bis das Verhältnis ausgewogen ist. `qualifiziert`: Die Maßnahme qualifiziert zur Übernahme höherwertiger
Verwendungen oder Funktionen.
@key 20001598/p20/t1 -/
def ausbildungBgld (entscheidung : Datum) (frau : Bool) (unterrepraesentiert qualifiziert : Wertung) : VorrangBgld :=
  if Datum.lt entscheidung geltungsbeginn then .vorGeltungsbeginn
  else if !frau then .fuerAndereNichtGeregelt
  else vorrangAusBgld (unterrepraesentiert.und qualifiziert)

example : ausbildungBgld ⟨2027, 1, 1⟩ true .ja .ja = .vorrangig := by decide +kernel
example : ausbildungBgld ⟨2027, 1, 1⟩ true .nein .ja = .keinVorrang := by decide +kernel
example : ausbildungBgld ⟨2027, 1, 1⟩ true .ja .nein = .keinVorrang := by decide +kernel
example : ausbildungBgld ⟨2027, 1, 1⟩ true .offen .ja = .offen := by decide +kernel
example : ausbildungBgld ⟨2027, 1, 1⟩ false .ja .ja = .fuerAndereNichtGeregelt := by decide +kernel
example : ausbildungBgld ⟨2026, 9, 30⟩ true .ja .ja = .vorGeltungsbeginn := by decide +kernel

/-- **Satz:** Die Zulassung zur Ausbildung hat keine Ausnahme: Sind Unterrepräsentation und Qualifikation gegeben, ist eine Frau ab
dem 1. 10. 2026 bevorzugt, auch wenn bei der Auswahl für eine Stelle Gründe in der Person eines Mitbewerbers überwögen. -/
theorem ausbildungBgld_ohne_gegengruende (t : Datum) (h : Datum.lt t geltungsbeginn = false) :
    ausbildungBgld t true .ja .ja = .vorrangig ∧ vorrangBgld t { musterAuswahlBgld with gruendeUeberwiegen := .ja } = .keinVorrang := by
  constructor
  · unfold ausbildungBgld
    rw [h]
    rfl
  · unfold vorrangBgld
    rw [h]
    rfl

example : ausbildungBgld ⟨2027, 1, 1⟩ true .ja .ja = .vorrangig := (ausbildungBgld_ohne_gegengruende _ (by decide +kernel)).1

/-- § 19 Abs 1: Dauer des Frauenförderungsprogramms in Jahren. -/
def programmJahreBgld : Nat := 6

/-- § 19 Abs 1: Anpassung nach je so vielen Jahren. -/
def anpassungJahreBgld : Nat := 2

/-- § 19 Abs 1: In welchen Jahren ist zum 1. Jänner der Frauenanteil zu ermitteln, wenn `erstesJahr` ein solches Jahr war? Vor
`erstesJahr` und für Reihen, die vor 2027 beginnen (vor dem Inkrafttreten), sagt die Funktion nichts.
@key 20001598/p19/abs1 -/
def ermittlungsjahrBgld (erstesJahr jahr : Nat) : Option Bool :=
  if erstesJahr < 2027 || jahr < erstesJahr then none else some ((jahr - erstesJahr) % anpassungJahreBgld == 0)

example : ermittlungsjahrBgld 2027 2027 = some true ∧ ermittlungsjahrBgld 2027 2028 = some false ∧
    ermittlungsjahrBgld 2027 2029 = some true ∧ ermittlungsjahrBgld 2027 2026 = none ∧ ermittlungsjahrBgld 2026 2028 = none := by
  decide

/-- § 19 Abs 3: Gemeinden und Gemeindeverbände haben ein Programm zu erlassen, soweit es geboten ist. `ja`: Es fehlt.
@key 20001598/p19/abs3 -/
def gemeindeprogrammFehltBgld (stichtag : Datum) (geboten : Wertung) (erlassen : Bool) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none else some (geboten.und (Wertung.ofBool (!erlassen)))

example : gemeindeprogrammFehltBgld ⟨2027, 1, 1⟩ .ja false = some .ja ∧ gemeindeprogrammFehltBgld ⟨2027, 1, 1⟩ .ja true = some .nein ∧
    gemeindeprogrammFehltBgld ⟨2027, 1, 1⟩ .nein false = some .nein ∧ gemeindeprogrammFehltBgld ⟨2027, 1, 1⟩ .offen false = some .offen ∧
    gemeindeprogrammFehltBgld ⟨2026, 9, 30⟩ .ja false = none := by decide +kernel

/-- § 21 Abs 3: Müssen Maßnahmen für Menschen mit Behinderungen gesetzt werden? Nicht, falls sie den Rechtsträger
unverhältnismäßig belasten würden; „jedenfalls“ nicht unverhältnismäßig ist eine Belastung, die durch staatliche oder andere
Maßnahmen hinreichend ausgeglichen wird. Vorausgesetzt ist, dass die Person fachlich geeignet und verfügbar ist (Abs 2) und
die Maßnahme unter Abs 1 fällt.
@key 20001598/p21/abs3 -/
def massnahmenNoetigBgld (belastetUnverhaeltnismaessig hinreichendAusgeglichen : Wertung) : Wertung :=
  (belastetUnverhaeltnismaessig.und hinreichendAusgeglichen.nicht).nicht

example : massnahmenNoetigBgld .ja .nein = .nein := by decide
example : massnahmenNoetigBgld .ja .ja = .ja := by decide
example : massnahmenNoetigBgld .nein .nein = .ja := by decide
example : massnahmenNoetigBgld .ja .offen = .offen := by decide

/-- **Satz:** Ein hinreichender Ausgleich schließt die Berufung auf die Unverhältnismäßigkeit aus, wie auch immer die Belastung
sonst beurteilt wird. -/
theorem ausgleich_laesst_massnahmenBgld (b : Wertung) : massnahmenNoetigBgld b .ja = .ja := by
  cases b <;> rfl

example : massnahmenNoetigBgld .offen .ja = .ja := ausgleich_laesst_massnahmenBgld .offen

/-!
@nicht-modelliert 20001598/p18/abs1: Hinwirkungspflicht ohne Rechtsfolge im Einzelfall.
@nicht-modelliert 20001598/p18/abs2: Ausgewogenheit ohne Zahl, als Eingabe `ausgewogen` geführt.
@nicht-modelliert 20001598/p18/abs3: welche Verwendungen ausgenommen sind, hängt an der Tätigkeit.
@nicht-modelliert 20001598/p18/abs5/satz2-3: im Modulkopf als nicht modelliert genannt.
@nicht-modelliert 20001598/p18/abs4: Liste der Funktionen.
@nicht-modelliert 20001598/p19/abs2: Inhalt des Programms.
@nicht-modelliert 20001598/p21/abs1: Gebot ohne Rechenregel.
@nicht-modelliert 20001598/p21/abs2: lässt die Abstandnahme bei fehlender Eignung oder Verfügbarkeit unberührt.
-/

end AustrianLawLean.BgldGlBG
