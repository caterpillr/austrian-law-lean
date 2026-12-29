import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener IPPC-Anlagengesetz 2013: Strafbestimmungen (§ 17)

Wiener IPPC-Anlagengesetz 2013 (Wr. IPPC-AnlG 2013), Gesetzesnummer 20000202, RIS, Landesrecht Wien, Fassung vom
29. Dezember 2026. Quelle: RIS, CC BY 4.0.

Zitate (wörtlich aus der geltenden Fassung, § 17 `LWI40015304`, seit 19. Mai 2022):
* § 17 Abs 1: „Wer“, danach die Z 1 bis 8 (u. a. Anlage ohne Genehmigung, Abweichung von Genehmigungen, Nichtbefolgung von
  Bescheiden, Verstöße gegen Anzeige- und Berichtspflichten), „begeht, sofern die Tat nicht den Tatbestand einer in die
  Zuständigkeit der ordentlichen Gerichte fallenden strafbaren Handlung bildet, eine Verwaltungsübertretung und ist mit einer
  Geldstrafe bis zu 21 000 Euro, für den Fall ihrer Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu vier Wochen, im
  Wiederholungsfall mit einer Geldstrafe bis zu 35 000 Euro, für den Fall ihrer Uneinbringlichkeit mit Ersatzfreiheitsstrafe
  bis zu sechs Wochen, zu bestrafen.“
* § 17 Abs 2: „Wer“, danach die Z 1 bis 5 (u. a. Änderungsanzeige nach § 3 Abs 2, Anzeigen nach § 10, Auflassung nach § 12,
  Emissionsüberwachung nach § 15 Abs 3), „begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der ordentlichen
  Gerichte fallenden strafbaren Handlung bildet, eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 7 000 Euro, für
  den Fall ihrer Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen, im Wiederholungsfall mit einer Geldstrafe bis zu
  10 000 Euro, für den Fall ihrer Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu vier Wochen, zu bestrafen.“
* § 17 Abs 3: „Der Versuch ist strafbar.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Modell hat den Text der Fassung, die seit 19. Mai 2022 gilt (§ 17 `LWI40015304`). Die Vorfassung vom 2. August 2013 bis
18. Mai 2022 ist nicht gelesen. Für Taten vor dem 19. Mai 2022 antwortet `strafe` mit `vorFassung`. Die Stammfassung
gilt laut RIS seit 2. August 2013; das Kundmachungsdatum steht im Auszug nicht.

## Rechtsprechung

Keine Entscheidung zu § 17 Wr. IPPC-AnlG 2013 gefunden (Suche nach dem Titel in Vwgh, Lvwg und Vfgh ohne Treffer).

## Befunde

* Der Höchstbetrag hängt von zwei Tatsachen ab: der Gruppe (Abs 1 oder Abs 2) und dem Wiederholungsfall. Die Höchstbeträge sind 21 000 Euro und
  35 000 Euro (Abs 1) sowie 7 000 Euro und 10 000 Euro (Abs 2). Jede Geldstrafe, die das Modell nennt, ist höchstens 35 000 Euro.
* Der Gerichtsvorbehalt gilt in beiden Absätzen gleich: Steht fest, dass die Tat eine gerichtlich strafbare Handlung ist, ist sie keine
  Verwaltungsübertretung nach diesem Gesetz (`gerichtlichStrafbar`).
* Ein Ergebnis „Geldstrafe bis zu …“ setzt voraus, dass der Tatbestand feststeht und der Gerichtsvorbehalt ausscheidet (`wr_geldstrafe_nur_wenn`).

## Nicht modelliert

* Die Tatbestände der Ziffern im Einzelnen (Z 1 bis 8 in Abs 1, Z 1 bis 5 in Abs 2): die Frage, ob eine Ziffer erfüllt ist, ist eine Eingabe.
* „Wiederholungsfall“ ist im Gesetz nicht bestimmt. Das Modell nimmt die Tatsache als Eingabe (`wiederholung`) und legt keine Frist und keinen
  Zeitraum fest.
* Der Versuch (Abs 3, strafbar): das Modell beantwortet nur vollendete Taten.
* Die Verfolgungsverjährung, die Zuständigkeit und § 22 VStG.
* Tilgung von Vorstrafen: der Wiederholungsfall ist eine Eingabe; ob getilgte Strafen zählen, ist nicht geprüft (§ 55 VStG nicht gelesen).
* Die Vorfassungen des § 17 (vor dem 19. Mai 2022).

Keine Rechtsauskunft. Siehe README.

Stellen ohne Modell:

@nicht-modelliert 20000202/p17/abs3: Strafbarkeit des Versuchs: das Modell beantwortet nur vollendete Taten.

-/
-- Modultabelle: § 17 Wiener IPPC-Anlagengesetz 2013 (Strafrahmen 21 000, 35 000, 7 000 und 10 000 Euro, Gerichtsvorbehalt, Geltung ab 19. Mai 2022) | `WrIPPC.Strafen.wr_geldstrafe_nur_wenn`

namespace AustrianLawLean.WrIPPC.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Tag, ab dem die Fassung mit § 17 gilt (RIS: `LWI40015304`, seit 19. Mai 2022). -/
def fassungSeit : Datum := ⟨2022, 5, 19⟩

/-- Gruppe der Verwaltungsübertretung nach § 17. -/
inductive Gruppe where
  /-- § 17 Abs 1 (Z 1 bis 8). -/
  | abs1
  /-- § 17 Abs 2 (Z 1 bis 5). -/
  | abs2
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Euro: Gruppe und Wiederholungsfall (Tatsache, Eingabe). -/
def hoechstbetrag : Gruppe → Bool → Nat
  | .abs1, false => 21000
  | .abs1, true => 35000
  | .abs2, false => 7000
  | .abs2, true => 10000

/-- Ergebnis für eine Tat nach § 17 Wr. IPPC-AnlG 2013. -/
inductive Ergebnis where
  /-- Verwaltungsübertretung, Geldstrafe bis zu dem Betrag. -/
  | geldstrafeBis (euro : Nat)
  /-- Die Tat erfüllt den Tatbestand einer gerichtlich strafbaren Handlung: keine Verwaltungsübertretung nach diesem Gesetz. -/
  | gerichtlichStrafbar
  /-- Die Tat erfüllt den Tatbestand der Gruppe nicht (feststehend). -/
  | keinTatbestand
  /-- Die Tat liegt vor dem 19. Mai 2022: die Vorfassung ist nicht gelesen. -/
  | vorFassung
  /-- Eine Eingabe ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Strafe für eine Tat nach § 17 Wr. IPPC-AnlG 2013. Feststehender Tatbestandsausschluss schlägt offene Eingaben; der
Gerichtsvorbehalt steht vor dem Strafrahmen. Lesart: `stichtag` ist der Tag der Tat.

    @key 20000202/p17/abs1, 20000202/p17/abs2 -/
def strafe (stichtag : Datum) (g : Gruppe) (wiederholung : Bool) (tatbestand gerichtlich : Wertung) : Ergebnis :=
  if Datum.lt stichtag fassungSeit then .vorFassung
  else match tatbestand, gerichtlich with
    | .nein, _ => .keinTatbestand
    | _, .ja => .gerichtlichStrafbar
    | .ja, .nein => .geldstrafeBis (hoechstbetrag g wiederholung)
    | _, _ => .offen

theorem wr_geldstrafe_nur_wenn (t : Datum) (g : Gruppe) (w : Bool) (tb ga : Wertung) (e : Nat)
    (h : strafe t g w tb ga = .geldstrafeBis e) : tb = .ja ∧ ga = .nein ∧ e = hoechstbetrag g w := by
  unfold strafe at h
  split at h
  · simp at h
  · split at h <;> simp_all

theorem wiederholung_erhoeht (g : Gruppe) : hoechstbetrag g false < hoechstbetrag g true := by
  cases g <;> decide

theorem abs2_niedriger (w : Bool) : hoechstbetrag .abs2 w < hoechstbetrag .abs1 w := by
  cases w <;> decide

theorem wr_geldstrafe_hoechstens (t : Datum) (g : Gruppe) (w : Bool) (tb ga : Wertung) (e : Nat)
    (h : strafe t g w tb ga = .geldstrafeBis e) : e ≤ 35000 := by
  have := wr_geldstrafe_nur_wenn t g w tb ga e h
  rw [this.2.2]
  cases g <;> cases w <;> simp [hoechstbetrag]

theorem wr_vor_fassung_keine_strafe (t : Datum) (h : Datum.lt t fassungSeit = true) (g : Gruppe) (w : Bool) (tb ga : Wertung) :
    strafe t g w tb ga = .vorFassung := by
  unfold strafe
  simp [h]

theorem wr_gerichtlich_ja_keine_geldstrafe (t : Datum) (g : Gruppe) (w : Bool) (tb : Wertung) (e : Nat) :
    strafe t g w tb .ja ≠ .geldstrafeBis e := by
  unfold strafe
  split
  · simp
  · cases tb <;> simp

example : strafe ⟨2022, 5, 18⟩ .abs1 false .ja .nein = .vorFassung := by decide
example : strafe ⟨2022, 5, 19⟩ .abs1 false .ja .nein = .geldstrafeBis 21000 := by decide
example : strafe ⟨2026, 6, 1⟩ .abs1 true .ja .nein = .geldstrafeBis 35000 := by decide
example : strafe ⟨2026, 6, 1⟩ .abs2 false .ja .nein = .geldstrafeBis 7000 := by decide
example : strafe ⟨2026, 6, 1⟩ .abs2 true .ja .nein = .geldstrafeBis 10000 := by decide
example : strafe ⟨2026, 6, 1⟩ .abs1 false .ja .ja = .gerichtlichStrafbar := by decide
example : strafe ⟨2026, 6, 1⟩ .abs2 false .nein .offen = .keinTatbestand := by decide
example : strafe ⟨2026, 6, 1⟩ .abs1 true .ja .offen = .offen := by decide

end AustrianLawLean.WrIPPC.Strafen
