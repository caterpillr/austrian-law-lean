import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Straßentunnel-Sicherheitsgesetz: Strafbestimmungen (§ 14 Abs 1)

Fassung: RIS, Gesamtfassung des Straßentunnel-Sicherheitsgesetzes (Gesetzesnummer 20004722), geltende Fassung
am 29. Dezember 2026, CC BY 4.0. § 14 `NOR40125583` (seit 31. Dezember 2010; die Fassung 2006 bis 2010 ist
`NOR40077265`, nicht modelliert).

Zitate:
* **§ 14 Abs 1 (Einleitung):** „Wer […] begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der
  Gerichte fallenden strafbaren Handlung bildet, eine Verwaltungsübertretung und ist […]“
* **§ 14 Abs 1 lit a bis c:** „a) in den Fällen der Z 1 bis 4 mit einer Geldstrafe bis zu Euro 3 000, b) in den Fällen
  der Z 5 bis 7 mit einer Geldstrafe bis zu Euro 1 500 und c) im Fall der Z 8 mit einer Geldstrafe bis zu Euro 1 000
  […] zu bestrafen.“
* **§ 14 Abs 1 (Uneinbringlichkeit):** „Im Fall der Uneinbringlichkeit ist mit einer Ersatzfreiheitsstrafe zu bestrafen,
  die bei Geldstrafen gemäß lit. a bis zu sechs und bei Geldstrafen gemäß lit. b bis zu drei Wochen betragen kann.“
* Die Tatbestände der Z 1 bis 8 sind im Modell als Fälle geführt: Z 1 bis 4 (Tunnel-Manager: Aufgabe nach § 4, Bau,
  Änderung und Inbetriebnahme ohne Genehmigung), Z 5 (Tunnel-Sicherheitsbeauftragter, § 5), Z 6 (Verordnung), Z 7
  (Bescheid), Z 8 (sonstige Pflicht nach dem Gesetz).

Lesarten:
* **„sechs“ (Ersatzfreiheitsstrafe):** Der Satz nennt „sechs“ ohne Einheit und „drei Wochen“ für lit b. Das Modell liest
  „sechs“ als sechs Wochen, weil der Satz sonst keine Einheit hätte.
* **Ersatzfreiheitsstrafe für lit c:** § 14 nennt dafür keine Höchstdauer. Dann gilt § 16 Abs 2 VStG (`NOR12063098`): „wenn
  keine Freiheitsstrafe angedroht und nicht anderes bestimmt ist, zwei Wochen nicht übersteigen“.
* **Gerichtliche Tat:** Ist die Tat eine gerichtliche strafbare Handlung, greift § 14 nicht (`gerichtlich`). Ob
  sie das ist, ist eine Rechtsfrage (Wertung); ist sie `offen`, ist es das Ergebnis auch.

## Geltungsbeginn

Das Modell folgt der Fassung seit 31. Dezember 2010. Die Fassung 2006 bis 2010 (`NOR40077265`, RIS, Abruf am
29. Dezember 2026) hatte sieben Tatbestände statt acht: Den Tatbestand ‚Änderung ohne Genehmigung nach § 7a‘ (heute
Z 3) gab es nicht, die Nummern verschieben sich. Die Höchstbeträge 3 000, 1 500 und 1 000 Euro und die Ersatz-
freiheitsstrafen (sechs und drei Wochen) sind gleich. Für Stichtage vor dem 31. Dezember 2010 liefern die
Funktionen `nichtModelliert`, weil die Tatbestandsliste der Fassung 2006 bis 2010 hier nicht modelliert ist.

## Rechtsprechung

Wortabfrage „Straßentunnel-Sicherheitsgesetz“ (RIS-Abfrage am 30. Dezember 2026): VwGH 6 Treffer (darunter Ra
2016/06/0150, 29. Juni 2017), LVwG Burgenland 1 (E 245/10/2018.001/009, 27. September 2018), VfGH keine Trefferliste;
die Treffer erwähnen das Gesetz nur am Rand (Genehmigung des Tunnel-Vorentwurfs nach § 7 Abs 1 in einem größeren
Vorhaben) und sagen nichts zu den modellierten Paragraphen. Justiz: Abfrage vom 29. Dezember 2026 ohne Treffer. Die
frühere Angabe an dieser Stelle, auch VwGH und LVwG hätten keine Treffer, traf nicht zu.
Dieses Modul zitiert keinen Rechtssatz.

## Befunde

* `geldstrafe`: Die Höchstbeträge sind 3 000 Euro (Z 1 bis 4), 1 500 Euro (Z 5 bis 7) und 1 000 Euro (Z 8); „bis zu“
  ist eine Obergrenze, keine feste Summe (`z1_geld`, `z5_geld`, `z8_geld`).
* Eine gerichtlich strafbare Tat fällt aus § 14 heraus; dann gibt es keinen Verwaltungsstrafbetrag (`gericht_allgemein`, Beispiel `gericht_geld`).
* Für Z 8 nennt § 14 keine Ersatzfreiheitsstrafe; nach § 16 Abs 2 VStG sind es höchstens zwei Wochen (`ersatz_z8`).
* Vor dem 31. Dezember 2010 gibt das Modell keine Zahl aus (`vor_2010`).

## Nicht modelliert

* § 14 Abs 2 (Verteilung der Strafgelder: 30 vH an die Gebietskörperschaft, 70 vH an den Verkehrssicherheitsfonds).
* Allgemeines Verwaltungsstrafrecht: Strafbemessung (§ 19 VStG), Milderung (§ 20), Zusammentreffen (§ 22) und
  Verfolgungsverjährung (§ 31): gelten, sind hier nicht modelliert.
* Ermittlung, wer Tunnel-Manager ist (§ 2 Z 4) und welche Pflichten im Einzelnen gelten (§§ 4 bis 8): siehe Geltung.
* § 17: Die Ausnahmen der früheren Abs 1 und 2 für einzelne Tunnel (`NOR40077268`) sind mit Ablauf des
  31. Dezember 2006 außer Kraft getreten (Abs 3).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 14 Abs 1 StraßentunnelSG (Strafbestimmungen, Ersatzfreiheitsstrafe) | `z1_geld`, `ersatz_z8`

namespace AustrianLawLean.StrassentunnelSG.Strafen

open AustrianLawLean.Grundlagen

/-- Die Tatbestände des § 14 Abs 1 Z 1 bis 8. -/
inductive Fall where
  /-- Z 1: Tunnel-Manager nimmt eine Aufgabe nach § 4 nicht wahr. -/
  | z1
  /-- Z 2: Tunnel-Manager baut ohne Genehmigung nach § 7. -/
  | z2
  /-- Z 3: Tunnel-Manager führt Änderungen ohne Genehmigung nach § 7a durch. -/
  | z3
  /-- Z 4: Tunnel-Manager nimmt ohne Genehmigung nach § 8 in Betrieb. -/
  | z4
  /-- Z 5: Tunnel-Sicherheitsbeauftragter nimmt eine Aufgabe nach § 5 nicht wahr. -/
  | z5
  /-- Z 6: Zuwiderhandlung gegen eine Verordnung. -/
  | z6
  /-- Z 7: Zuwiderhandlung gegen einen Bescheid. -/
  | z7
  /-- Z 8: sonst nach dem Gesetz Verpflichteter nimmt seine Aufgabe nicht wahr. -/
  | z8

/-- Die Buchstaben a bis c des § 14 Abs 1. -/
inductive Lit where
  | a
  | b
  | c

/-- Zuordnung der Tatbestände zu den Buchstaben (§ 14 Abs 1 lit a: Z 1 bis 4; lit b: Z 5 bis 7; lit c: Z 8). -/
def Fall.lit : Fall → Lit
  | .z1 | .z2 | .z3 | .z4 => .a
  | .z5 | .z6 | .z7 => .b
  | .z8 => .c

/-- Höchstbetrag der Geldstrafe in Euro (§ 14 Abs 1 lit a bis c). -/
def hoechstbetragEuro : Lit → Nat
  | .a => 3000
  | .b => 1500
  | .c => 1000

/-- Höchstdauer der Ersatzfreiheitsstrafe in Wochen; lit c nach § 16 Abs 2 VStG. -/
def ersatzHoechstWochen : Lit → Nat
  | .a => 6
  | .b => 3
  | .c => 2

/-- Ein Ergebnis der Geldstrafe: Höchstbetrag, gerichtliche Tat (nicht § 14) oder Fassung nicht modelliert. -/
inductive Geldstrafe where
  | hoechstens (euro : Nat)
  | gerichtlich
  | offen
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Ergebnis der Ersatzfreiheitsstrafe: Höchstdauer in Wochen oder wie oben. -/
inductive Ersatz where
  | hoechstens (wochen : Nat)
  | gerichtlich
  | offen
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Die Fassung gilt für Stichtage ab dem 31. Dezember 2010 (siehe Geltungsbeginn). -/
def fassungModelliert (stichtag : Datum) : Bool :=
  Datum.le { jahr := 2010, monat := 12, tag := 31 } stichtag

/-- § 14 Abs 1: Höchstbetrag der Geldstrafe. -/
def geldstrafe (stichtag : Datum) (f : Fall) (gerichtlichStrafbar : Wertung.Wertung) : Geldstrafe :=
  if !fassungModelliert stichtag then .nichtModelliert
  else match gerichtlichStrafbar with
    | .ja => .gerichtlich
    | .offen => .offen
    | .nein => .hoechstens (hoechstbetragEuro f.lit)

/-- § 14 Abs 1 (Uneinbringlichkeit) mit § 16 Abs 2 VStG: Höchstdauer der Ersatzfreiheitsstrafe. -/
def ersatz (stichtag : Datum) (f : Fall) (gerichtlichStrafbar : Wertung.Wertung) : Ersatz :=
  if !fassungModelliert stichtag then .nichtModelliert
  else match gerichtlichStrafbar with
    | .ja => .gerichtlich
    | .offen => .offen
    | .nein => .hoechstens (ersatzHoechstWochen f.lit)

/-! ## Sätze und Beispiele -/

private def d : Datum := { jahr := 2026, monat := 12, tag := 29 }

/-- § 14 Abs 1 lit a: Z 1 bis 4 höchstens 3 000 Euro. -/
theorem z1_geld : geldstrafe d .z1 .nein = .hoechstens 3000 := by decide

/-- § 14 Abs 1 lit b: Z 5 bis 7 höchstens 1 500 Euro (Beispiel Z 5). -/
theorem z5_geld : geldstrafe d .z5 .nein = .hoechstens 1500 := by decide

/-- § 14 Abs 1 lit c: Z 8 höchstens 1 000 Euro. -/
theorem z8_geld : geldstrafe d .z8 .nein = .hoechstens 1000 := by decide

/-- Gerichtliche Tat: § 14 greift nicht. -/
theorem gericht_geld : geldstrafe d .z2 .ja = .gerichtlich := by decide

/-- Gerichtlich strafbar (mit Ja entschieden): für jeden Tatbestand weder Verwaltungsstrafe noch Ersatzfreiheitsstrafe. -/
theorem gericht_allgemein (f : Fall) : geldstrafe d f .ja = .gerichtlich ∧ ersatz d f .ja = .gerichtlich := by
  cases f <;> decide

/-- Ersatzfreiheitsstrafe bei lit a: sechs Wochen (Lesart oben). -/
theorem z1_ersatz : ersatz d .z1 .nein = .hoechstens 6 := by decide

/-- Ersatzfreiheitsstrafe bei lit b: drei Wochen. -/
theorem z5_ersatz : ersatz d .z5 .nein = .hoechstens 3 := by decide

/-- Ersatzfreiheitsstrafe bei lit c: zwei Wochen (§ 16 Abs 2 VStG). -/
theorem ersatz_z8 : ersatz d .z8 .nein = .hoechstens 2 := by decide

/-- Jeder Tatbestand, der nicht gerichtlich strafbar ist, hat den Höchstbetrag seines Buchstabens. -/
theorem alle_fall_verwaltung (f : Fall) : geldstrafe d f .nein = .hoechstens (hoechstbetragEuro f.lit) := by
  cases f <;> decide

example : geldstrafe d .z1 .nein = .hoechstens 3000 ∧ geldstrafe d .z2 .nein = .hoechstens 3000 ∧
    geldstrafe d .z3 .nein = .hoechstens 3000 ∧ geldstrafe d .z4 .nein = .hoechstens 3000 ∧
    geldstrafe d .z6 .nein = .hoechstens 1500 ∧ geldstrafe d .z7 .nein = .hoechstens 1500 ∧
    geldstrafe d .z2 .offen = .offen ∧ ersatz d .z2 .offen = .offen ∧ ersatz d .z2 .ja = .gerichtlich := by decide

/-- Geltungsbeginn: am 30. Dezember 2010 gibt es keine Zahl, am 31. Dezember 2010 die der Fassung. -/
theorem vor_2010 : geldstrafe { jahr := 2010, monat := 12, tag := 30 } .z1 .nein = .nichtModelliert := by
  decide

theorem ab_2010 : geldstrafe { jahr := 2010, monat := 12, tag := 31 } .z1 .nein = .hoechstens 3000 := by
  decide

end AustrianLawLean.StrassentunnelSG.Strafen
