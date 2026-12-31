import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner IPPC-Anlagengesetz: Strafbestimmungen (§ 10)

Kärntner IPPC-Anlagengesetz (Ktn. IPPC-AnlG), Gesetzesnummer 20000115, RIS, Landesrecht Kärnten, Fassung vom
29. Dezember 2026. Quelle: RIS, CC BY 4.0.

Zitate (wörtlich aus der geltenden Fassung, § 10 `LKT40015718`, seit 1. August 2021):
* § 10 Abs 1: „Eine Verwaltungsübertretung begeht, wer“, danach die lit a bis g (u. a. Anlage ohne Bewilligung, Verstoß gegen
  § 6b Abs 3 bis 5, Nichtduldung von Überprüfungen, Verletzung der Duldungspflichten nach dem B-UHG).
* § 10 Abs 2: „Übertretungen nach Abs. 1 sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis 10.000,– Euro zu
  bestrafen.“
* § 10 Abs 2a: „Eine Verwaltungsübertretung begeht und mit einer Geldstrafe bis 35.000,– Euro ist zu bestrafen, wer“, danach
  die lit a bis d (Vermeidungs-, Vorkehrungs- und Sanierungspflichten nach dem B-UHG).
* § 10 Abs 2b: „Eine Verwaltungsübertretung begeht und mit einer Geldstrafe bis 3.000,– Euro ist zu bestrafen, wer als Betreiber
  einer Anlage, die einer Bewilligung oder Anzeige gemäß § 3 bedarf, gegen Bestimmungen der Verordnung (EG) Nr. 166/2006 …
  verstößt.“
* § 10 Abs 3: „Eine Ersatzfreiheitsstrafe ist für den Fall der Uneinbringlichkeit einer verhängten Geldstrafe nicht festzusetzen.“
* § 10 Abs 4: „Der Versuch ist strafbar.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Modell hat den Text der Fassung, die seit 1. August 2021 gilt (§ 10 `LKT40015718`). Alle Fassungen vor dem 1. August 2021 sind nicht gelesen. Für Taten vor dem 1. August 2021 antwortet `strafe`
mit `vorFassung`. Die Tatzeit ist eine Eingabe (Tag der Tat, Lesart).

## Gerichtsvorbehalt

§ 10 des Kärntner Gesetzes enthält keinen Vorbehalt zugunsten der Gerichte. Er folgt aus § 22 Abs 1 VStG (`NOR40147707`): „Soweit
die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den
Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“ Lesart: Das Landesgesetz bestimmt nichts
anderes; der Wortlaut steht im Modell als Eingabe `gerichtlich`.

## Rechtsprechung

Keine Entscheidung zu § 10 Ktn. IPPC-AnlG gefunden. Der LVwG-Treffer zu diesem Gesetz (KLVwG-2022-2023/5/2017, 26. Februar 2018)
betrifft § 1, nicht § 10.

## Befunde

* Die Höchstbeträge hängen von der Gruppe ab: 10 000 Euro (Abs 1 und Abs 2), 35 000 Euro (Abs 2a), 3 000 Euro (Abs 2b). Eine Ersatzfreiheitsstrafe
  gibt es nicht (Abs 3).
* Ein Ergebnis „Geldstrafe bis zu …“ setzt voraus, dass der Tatbestand der Gruppe feststeht und der Gerichtsvorbehalt ausscheidet
  (`krnt_geldstrafe_nur_wenn`); jede Geldstrafe, die das Modell nennt, höchstens 35 000 Euro (`krnt_geldstrafe_hoechstens`).

## Nicht modelliert

* Die Tatbestände der lit a bis g, Abs 2a lit a bis d und Abs 2b im Einzelnen (Bewilligungen, Pflichten nach §§ 6b, 6c, 7, 9b, 9c und
  dem B-UHG): die Frage, ob der Tatbestand erfüllt ist, ist eine Eingabe.
* Der Versuch (Abs 4): das Modell beantwortet nur vollendete Taten.
* Tilgung und Günstigkeitsvergleich (§ 1 Abs 2 VStG): nicht geprüft; Annahme wie bei Bgld. (Recht der Tatzeit).
* Die Verfolgungsverjährung und die Zuständigkeit der Bezirksverwaltungsbehörde.
* Die Vorfassungen des § 10 (vor dem 1. August 2021) und ihre Höchstbeträge.
* Die §§ 11 bis 14 (Datenverkehr, Verweisungen, Umsetzung, Übergang 2007): nur § 12 Abs 1 lit g für das B-UHG gelesen.
* Die Verweise auf das B-UHG gelten nach § 12 Abs 1 lit g in der Fassung BGBl. I Nr. 74/2018 (die Tatbestände sind Eingaben, nicht gegen das B-UHG geprüft).

Keine Rechtsauskunft. Siehe README.

Stellen ohne Modell:

@nicht-modelliert 20000115/p10/abs3: Keine Ersatzfreiheitsstrafe: im Ergebnis nicht ausgewiesen, weil es nur die Geldstrafe nennt.
@nicht-modelliert 20000115/p10/abs4: Strafbarkeit des Versuchs: das Modell beantwortet nur vollendete Taten.

-/
-- Modultabelle: § 10 Ktn. IPPC-Anlagengesetz (Strafrahmen 10 000, 35 000 und 3 000 Euro, Gerichtsvorbehalt nach § 22 VStG, Geltung ab 1. August 2021) | `KrntIPPC.Strafen.krnt_geldstrafe_nur_wenn`

namespace AustrianLawLean.KrntIPPC.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Tag, ab dem die Fassung mit § 10 gilt (RIS: `LKT40015718`, seit 1. August 2021). -/
def fassungSeit : Datum := ⟨2021, 8, 1⟩

/-- Gruppe der Verwaltungsübertretung nach § 10. -/
inductive Gruppe where
  /-- § 10 Abs 1 lit a bis g, Abs 2: Geldstrafe bis 10 000 Euro. -/
  | allgemein
  /-- § 10 Abs 2a lit a bis d: Geldstrafe bis 35 000 Euro. -/
  | vermeidung
  /-- § 10 Abs 2b (VO (EG) Nr. 166/2006): Geldstrafe bis 3 000 Euro. -/
  | register
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe der Gruppe in Euro. -/
def hoechstbetrag : Gruppe → Nat
  | .allgemein => 10000
  | .vermeidung => 35000
  | .register => 3000

/-- Ergebnis für eine Tat nach § 10 Ktn. IPPC-AnlG. -/
inductive Ergebnis where
  /-- Verwaltungsübertretung, Geldstrafe bis zu dem Betrag. -/
  | geldstrafeBis (euro : Nat)
  /-- Die Tat erfüllt den Tatbestand einer gerichtlich strafbaren Handlung: keine Verwaltungsübertretung (§ 22 Abs 1 VStG). -/
  | gerichtlichStrafbar
  /-- Die Tat erfüllt den Tatbestand der Gruppe nicht (feststehend). -/
  | keinTatbestand
  /-- Die Tat liegt vor dem 1. August 2021: die Vorfassung ist nicht gelesen. -/
  | vorFassung
  /-- Eine Eingabe ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Strafe für eine Tat nach § 10 Ktn. IPPC-AnlG. Feststehender Tatbestandsausschluss schlägt offene Eingaben; der
Gerichtsvorbehalt steht vor dem Strafrahmen. Lesart: `stichtag` ist der Tag der Tat.

    @key 20000115/p10/abs1, 20000115/p10/abs2, 20000115/p10/abs2a, 20000115/p10/abs2b -/
def strafe (stichtag : Datum) (g : Gruppe) (tatbestand gerichtlich : Wertung) : Ergebnis :=
  if Datum.lt stichtag fassungSeit then .vorFassung
  else match tatbestand, gerichtlich with
    | .nein, _ => .keinTatbestand
    | _, .ja => .gerichtlichStrafbar
    | .ja, .nein => .geldstrafeBis (hoechstbetrag g)
    | _, _ => .offen

theorem krnt_geldstrafe_nur_wenn (t : Datum) (g : Gruppe) (tb ga : Wertung) (e : Nat)
    (h : strafe t g tb ga = .geldstrafeBis e) : tb = .ja ∧ ga = .nein ∧ e = hoechstbetrag g := by
  unfold strafe at h
  split at h
  · simp at h
  · split at h <;> simp_all

theorem krnt_geldstrafe_hoechstens (t : Datum) (g : Gruppe) (tb ga : Wertung) (e : Nat)
    (h : strafe t g tb ga = .geldstrafeBis e) : e ≤ 35000 := by
  have := krnt_geldstrafe_nur_wenn t g tb ga e h
  rw [this.2.2]
  cases g <;> simp [hoechstbetrag]

theorem krnt_vor_fassung_keine_strafe (t : Datum) (h : Datum.lt t fassungSeit = true) (g : Gruppe) (tb ga : Wertung) :
    strafe t g tb ga = .vorFassung := by
  unfold strafe
  simp [h]

theorem krnt_gerichtlich_ja_keine_geldstrafe (t : Datum) (g : Gruppe) (tb : Wertung) (e : Nat) :
    strafe t g tb .ja ≠ .geldstrafeBis e := by
  unfold strafe
  split
  · simp
  · cases tb <;> simp

example : strafe ⟨2021, 7, 31⟩ .allgemein .ja .nein = .vorFassung := by decide
example : strafe ⟨2021, 8, 1⟩ .allgemein .ja .nein = .geldstrafeBis 10000 := by decide
example : strafe ⟨2026, 6, 1⟩ .vermeidung .ja .nein = .geldstrafeBis 35000 := by decide
example : strafe ⟨2026, 6, 1⟩ .register .ja .nein = .geldstrafeBis 3000 := by decide
example : strafe ⟨2026, 6, 1⟩ .allgemein .ja .ja = .gerichtlichStrafbar := by decide
example : strafe ⟨2026, 6, 1⟩ .register .nein .offen = .keinTatbestand := by decide
example : strafe ⟨2026, 6, 1⟩ .vermeidung .offen .nein = .offen := by decide

end AustrianLawLean.KrntIPPC.Strafen
