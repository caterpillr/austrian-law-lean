import AustrianLawLean.TKBG.Besuchsausnahmen

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Verwaltungsstrafen (§ 48)

Wortlaut aus dem RIS (Landesrecht Tirol, Gesetzesnummer 20000439), abgerufen am 26. Dezember 2026, CC BY 4.0.

**Fassung:** § 48 (`LTI40053195`, ab 1. Dezember 2025; davor `LTI40051535`, ab 16. November 2024).

§ 48 Abs 1: „Eine Verwaltungsübertretung begeht, wer a) als Erhalter einer privaten Kinderbetreuungseinrichtung keine dem § 7
entsprechende Bezeichnung führt, b) als Erhalter 1. ohne Anzeige nach § 10 Abs. 5, vor dem Ablauf der im § 10 Abs. 5
vorgesehenen Frist oder trotz Untersagung die zulässige Kinderhöchstzahl nach § 10 Abs. 1 überschreitet“ (die weiteren Tatbestände
lit b bis t stehen in `Tat`).

§ 48 Abs 2: „a) Verwaltungsübertretungen nach Abs. 1 lit. a bis q mit einer Geldstrafe bis zu 700,- Euro, b)
Verwaltungsübertretungen nach Abs. 1 lit. r mit einer Geldstrafe bis zu 440,- Euro und c) Verwaltungsübertretungen nach
Abs. 1 lit. s und t mit einer Geldstrafe bis zu 200,- Euro.“ Vor dem 1. Dezember 2025 standen dort ‚lit. a bis p‘, ‚lit. q‘
und ‚lit. r und s‘: Die Buchstaben verschoben sich, weil lit h (stillgelegte Gruppen) eingefügt wurde; die Höchstbeträge
blieben gleich.

## Geltungsbeginn

Ab dem 16. November 2024 (`LTI40051535`), ab 1. Dezember 2025 die heutige Fassung. Für frühere Tattage (`stichtag`) gibt das Modell `none`.
Ob für eine ältere Tat das günstigere Recht gilt (§ 1 Abs 2 VStG), ist nicht modelliert.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (RIS, Suchworte ‚Kinderbildungs- und Kinderbetreuungsgesetz‘, Entscheidungstexte von LVwG,
VwGH und VfGH). LVwG Tirol, 9. Dezember 2024, LVwG-2024/32/2621-3 (ECLI:AT:LVWGTI:2024:LVwG.2024.32.2621.3): Verwaltungsübertretungen
des Erhalters treffen bei einem Verein das zur Tatzeit nach außen vertretungsbefugte Organ (§ 9 Abs 1 VStG); das Straferkenntnis
gegen eine andere Person wurde behoben. Zu den Tatbeständen des § 48 selbst sagt die Entscheidung nichts Modelliertes.

## Befunde

* Die Höchststrafe hängt nur an der Art der Übertretung: 700 Euro für die Pflichten der Erhalter, der Tagesbetreuung und der
  Datenübermittlung, 440 Euro für die Besuchspflicht (§ 28 Abs 4 letzter Satz), 200 Euro für das Fernbleiben und die
  Verschwiegenheit (`hoechststrafe_stufen`).
* Die Pflicht zur Meldung einer Gruppenstilllegung oder Wiederaufnahme ist erst seit dem 1. Dezember 2025 strafbar
  (`gruppenstilllegung_neu`).

## Annahmen

Wer bei juristischen Personen verantwortlich ist (§ 9 VStG), wird nicht geprüft. Ob der Tatbestand erfüllt ist (Sachverhalt, Verschulden), ist vorausgesetzt. § 48 Abs 1 lit r betrifft die
Besuchspflicht; `TKBG.Besuchsausnahmen.hoechststrafe` prüft dazu Pflicht und Rechtfertigung.

## Nicht modelliert

* Verfolgungsverjährung und Strafbarkeitsverjährung (§ 31 VStG), Strafbemessung (§ 19 VStG), Verschulden (§ 5 VStG).
* Die Fassungen vor dem 16. November 2024.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 48 TKBG (Tirol): Verwaltungsübertretungen der Erhalter, Eltern und Betreuungspersonen, Höchststrafen | `hoechststrafe`, `gruppenstilllegung_neu`

namespace AustrianLawLean.TKBG.Strafen

open AustrianLawLean.Grundlagen

/-- Ab diesem Tag ist § 48 gelesen. -/
def beginn : Datum := ⟨2024, 11, 16⟩

/-- Ab diesem Tag gilt die heutige Fassung mit lit h (Gruppenstilllegung). -/
def beginnNeu : Datum := ⟨2025, 12, 1⟩

/-- Die Tatbestände des § 48 Abs 1, nach der Sache benannt (in Klammern die Buchstaben der Fassung ab 1. Dezember 2025). -/
inductive Tat where
  /-- lit a: Bezeichnung einer privaten Einrichtung (§ 7). -/
  | bezeichnung
  /-- lit b: Kinderhöchst- oder -mindestzahl (§ 10). -/
  | gruppengroesse
  /-- lit c: Wochenmindestöffnungszeit (§ 11 Abs 2). -/
  | oeffnungszeit
  /-- lit d: Nutzungsänderung ohne Anzeige (§ 12 Abs 6, 7). -/
  | nutzungsaenderung
  /-- lit e: Betrieb ohne Errichtungsanzeige (§ 13 Abs 3, 4). -/
  | errichtung
  /-- lit f: Betrieb nach Stilllegung oder Entzug. -/
  | weiterbetrieb
  /-- lit g: Mitteilung der Stilllegung der Einrichtung. -/
  | stilllegungsmitteilung
  /-- lit h: Stilllegung oder Wiederaufnahme einzelner Gruppen (§ 14 Abs 4). -/
  | gruppenstilllegung
  /-- lit i: Kinderbetreuungsversuch ohne Genehmigung. -/
  | versuch
  /-- lit j: Gruppe mit erhöhtem Unterstützungsbedarf ohne Anzeige (§ 18). -/
  | unterstuetzungsbedarf
  /-- lit k: alterserweiterte Gruppe ohne Anzeige (§ 21). -/
  | alterserweitert
  /-- lit l: Verpflichtung nach § 22e Abs 10 (vor dem 1. Dezember 2025: § 22 Abs 7). -/
  | vermittlung
  /-- lit m: Aufsicht behindern. -/
  | aufsicht
  /-- lit n: Mängelbehebungsauftrag oder Untersagung missachten. -/
  | maengel
  /-- lit o: Tagesbetreuung ohne Genehmigung (§ 43 Abs 1). -/
  | tagesbetreuung
  /-- lit p: Aufsicht über die Tagesbetreuung behindern. -/
  | tagesbetreuungAufsicht
  /-- lit q: Datenübermittlung (§ 46 Abs 10). -/
  | datenuebermittlung
  /-- lit r: Eltern, § 28 Abs 4 letzter Satz. -/
  | besuchspflicht
  /-- lit s: Eltern, § 28 Abs 6. -/
  | fernbleiben
  /-- lit t: Verschwiegenheit (§ 36 Abs 3). -/
  | verschwiegenheit
  deriving DecidableEq, Repr

/-- § 48 Abs 2: Höchststrafe in Cent. `none`: Tattag vor dem 16. November 2024, oder die Gruppenstilllegung vor dem 1. Dezember
2025 (damals kein Tatbestand in § 48 Abs 1). -/
def hoechststrafe (stichtag : Datum) (t : Tat) : Option Nat :=
  if Datum.lt stichtag beginn then none
  else if t == .gruppenstilllegung && Datum.lt stichtag beginnNeu then none
  else some <| match t with
    | .besuchspflicht => 44000
    | .fernbleiben | .verschwiegenheit => 20000
    | _ => 70000

/-! ## Sätze -/

/-- **Die drei Stufen** (§ 48 Abs 2 lit a bis c). -/
theorem hoechststrafe_stufen (d : Datum) (h : Datum.lt d beginn = false) (h' : Datum.lt d beginnNeu = false) (t : Tat) :
    hoechststrafe d t = some (if t = .besuchspflicht then 44000 else if t = .fernbleiben ∨ t = .verschwiegenheit then 20000
      else 70000) := by
  cases t <;> simp [hoechststrafe, h, h']

/-- **Gruppenstilllegung** ist erst seit dem 1. Dezember 2025 ein Tatbestand; die anderen Erhaltertatbestände schon seit 2024. -/
theorem gruppenstilllegung_neu :
    hoechststrafe ⟨2025, 11, 30⟩ .gruppenstilllegung = none ∧ hoechststrafe ⟨2025, 12, 1⟩ .gruppenstilllegung = some 70000 ∧
      hoechststrafe ⟨2025, 11, 30⟩ .stilllegungsmitteilung = some 70000 ∧
      hoechststrafe ⟨2024, 11, 15⟩ .bezeichnung = none ∧ hoechststrafe ⟨2024, 11, 16⟩ .bezeichnung = some 70000 := by
  decide

/-- **Kein zweiter Betrag:** Für die Besuchspflicht nennt `TKBG.Besuchsausnahmen.hoechststrafe` (Pflicht, unerfüllt, nicht
gerechtfertigt) denselben Höchstbetrag. -/
theorem besuchspflicht_wie_besuchsausnahmen :
    Besuchsausnahmen.hoechststrafe ⟨2026, 1, 15⟩ true false .nein = .bis 44000 ∧
      hoechststrafe ⟨2026, 1, 15⟩ .besuchspflicht = some 44000 := by
  decide

end AustrianLawLean.TKBG.Strafen
