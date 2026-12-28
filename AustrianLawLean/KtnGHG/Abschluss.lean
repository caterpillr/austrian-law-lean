import AustrianLawLean.KtnGHG.Voranschlag

/-!
# Kärntner Gemeindehaushaltsgesetz: Rechnungsabschluss, Aufbewahrung, Inventar

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Gemeindehaushaltsgesetz (K-GHG), Gesetzesnummer 20000355, Fassung vom 27. Dezember 2026, CC BY 4.0:

* **§ 54 Abs 1 bis 3 und 5** (`LKT40013292`): „Der Gemeinderat hat bis spätestens 30. April jeden Finanzjahres den
  Rechnungsabschluss des Vorjahres zu beschließen.“ „Der Stichtag für die Erstellung des Rechnungsabschlusses ist spätestens der
  1. März eines jeden Finanzjahres.“ Entwurf „für eine Woche“ aufzulegen, nach dem Beschluss „durch vier Wochen“.
* **§ 51 Abs 1 und 2** (`LKT40013289`): „Alle Belege, Buchungsjournale und Kontoauszüge sind für den Zeitraum von mindestens zehn
  Jahren gesichert aufzubewahren. Der Lauf dieser Frist beginnt mit dem Beschluss über den Rechnungsabschluss durch den
  Gemeinderat für das abgelaufene Finanzjahr. Für Belege und Buchungsjournale über Investitionen beginnt die Aufbewahrungsfrist
  mit Ablauf des Finanzjahres, in dem die Verrechnung abgeschlossen wurde.“ Darüber hinaus, solange sie sich „im Vermögen der
  Gemeinde finden“ oder für ein anhängiges Verfahren oder Rechtsgeschäft von Bedeutung sind. Dauernd: Rechnungsabschlüsse und
  Belege über den Erwerb unbeweglicher Sachen und Rechte daran.
* **§ 53 Abs 1, 2 und 7** (`LKT40013291`): Anlagegüter über „Euro 400.-“ sind in das Inventarverzeichnis aufzunehmen, andere
  können; „zumindest einmal innerhalb von fünf Finanzjahren“ eine Inventur.
* **Anlage 1, Art. V Abs 2 und 5** (`LKT40018411`): §§ 23 bis 55 ab dem 1. Jänner 2020; der Abschluss 2019 noch nach der alten
  Gemeindehaushaltsordnung.

## Geltungsbeginn

Die Funktionen über den Abschluss nehmen das Finanzjahr, in dem beschlossen wird, und geben für 2020 und früher `none` (erst der
Abschluss 2020, beschlossen 2021, folgt dem K-GHG). Für Klagenfurt und Villach `none` (§ 1 Abs 3). `ausscheidbar`,
`auflageNachBeschlussEnde`, `inventarPflicht` und `inventurAbstandGewahrt` prüfen Beginn und Träger nicht.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in den Rechtssätzen: Norm `GHG Krnt 2019` § 54 (VwGH, VfGH, LVwG) und § 51 (VwGH, LVwG) ohne Treffer. Die Volltextsuche nach ‚Kärntner Gemeindehaushaltsgesetz‘ in den
Entscheidungstexten des VwGH, VfGH und OGH blieb ohne Treffer, beim LVwG ergab sie eine Entscheidung zu Kanalgebühren ohne
Aussage zu den hier umgesetzten Bestimmungen. Übrige Paragraphen: nicht abgefragt.

## Lesarten

* **Eine Woche Auflage (§ 54 Abs 3):** Sieben Kalendertage ab dem ersten Auflagetag, ohne Verschiebung auf einen Werktag (bloßer
  Zeitablauf); am siebenten Tag selbst ist es `offen`. Gegenlesart: Endet die Woche an einem freien Tag, läuft sie bis zum
  nächsten Werktag.
* **30. April:** Ob § 33 AVG oder ein anderer Satz die Frist bei einem freien Tag verschiebt, sagt § 54 nicht; zwischen dem
  30. April und dem nächsten Werktag ist es `offen`.
* **Zehn Jahre:** Der Jahrestag des Beschlusses selbst ist `offen`.
* **Belege über Investitionen:** Die Frist beginnt mit dem 1. Jänner nach dem Jahr, in dem die Verrechnung abgeschlossen wurde.

## Befunde

* **Ein Grundstücksbeleg wird nie ausgeschieden (im Modell, ausgewiesen in `grundstueck_dauernd`).** Rechnungsabschlüsse und Belege über unbewegliche Sachen
  sind ohne Ende aufzubewahren.

## Nicht modelliert

§ 51 Abs 3, § 54 Abs 4, 6 und 7 (Mitteilung, elektronische Übermittlung, Bereitstellung), § 55 (Bestandteile, Kataloge), § 53 Abs 3 bis 6
und 8 (Inventarkontoblatt), § 57 (automationsunterstützte Haushaltsführung).
-/

-- Modultabelle: §§ 51, 53, 54 K-GHG samt Art. V Abs 2 der Anlage | `noch_relevant_nie`, `beschluss_ende_april_2028`, `inventar_grenze`

namespace AustrianLawLean.KtnGHG.Abschluss

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KtnGHG.Voranschlag (Traeger)

/-- Antwort nur, wenn das K-GHG gilt und das Beschlussjahr mindestens 2021 ist. -/
def abschlussAb {α : Type} (t : Traeger) (jahr : Nat) (x : α) : Option α :=
  if t = .klagenfurtOderVillach ∨ jahr < 2021 then none else some x

/-- § 54 Abs 1: Wurde der Abschluss des Vorjahres bis zum 30. April des Jahres `jahr` beschlossen? -/
def beschlussRechtzeitig (t : Traeger) (jahr : Nat) (tag : Datum) : Option Wertung :=
  abschlussAb t jahr (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 30⟩ tag)

/-- Der 30. April 2028 ist ein Sonntag, der 1. Mai ein Feiertag: bis zum 30. ja, am 1. und 2. Mai `offen`, danach `nein`. -/
theorem beschluss_ende_april_2028 :
    beschlussRechtzeitig .gemeinde 2028 ⟨2028, 4, 30⟩ = some .ja ∧
    beschlussRechtzeitig .gemeinde 2028 ⟨2028, 5, 2⟩ = some .offen ∧
    beschlussRechtzeitig .gemeinde 2028 ⟨2028, 5, 3⟩ = some .nein := by decide +kernel

example : beschlussRechtzeitig .gemeinde 2027 ⟨2027, 4, 30⟩ = some .ja ∧
    beschlussRechtzeitig .gemeinde 2027 ⟨2027, 5, 1⟩ = some .nein ∧
    beschlussRechtzeitig .klagenfurtOderVillach 2027 ⟨2027, 4, 1⟩ = none ∧
    beschlussRechtzeitig .gemeinde 2020 ⟨2020, 4, 1⟩ = none := by decide +kernel

/-- § 54 Abs 2: Liegt der Stichtag der Erstellung spätestens am 1. März? -/
def stichtagZulaessig (t : Traeger) (jahr : Nat) (stichtag : Datum) : Option Bool :=
  abschlussAb t jahr (Datum.le stichtag ⟨jahr, 3, 1⟩)

example : stichtagZulaessig .gemeinde 2027 ⟨2027, 3, 1⟩ = some true ∧ stichtagZulaessig .gemeinde 2027 ⟨2027, 3, 2⟩ = some false ∧
    stichtagZulaessig .gemeinde 2027 ⟨2026, 12, 31⟩ = some true := by decide +kernel

/-- § 54 Abs 3: Lag die Auflage des Entwurfs von einer Woche vor dem Beschluss? Am siebenten Auflagetag `offen`. -/
def auflageVorBeschluss (t : Traeger) (jahr : Nat) (auflageAb beschluss : Datum) : Option Wertung :=
  abschlussAb t jahr
    (if (auflageAb.plusTage 7).toTag ≤ beschluss.toTag then .ja
     else if beschluss.toTag = (auflageAb.plusTage 6).toTag then .offen else .nein)

example : auflageVorBeschluss .gemeinde 2027 ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ = some .ja ∧
    auflageVorBeschluss .gemeinde 2027 ⟨2027, 4, 1⟩ ⟨2027, 4, 7⟩ = some .offen ∧
    auflageVorBeschluss .gemeinde 2027 ⟨2027, 4, 1⟩ ⟨2027, 4, 6⟩ = some .nein := by decide +kernel

/-- § 54 Abs 5: Letzter Tag der Auflage nach dem Beschluss, wenn sie am Tag `ab` beginnt (vier Wochen, also 28 Tage). -/
def auflageNachBeschlussEnde (ab : Datum) : Datum := ab.plusTage 27

example : auflageNachBeschlussEnde ⟨2027, 4, 30⟩ = ⟨2027, 5, 27⟩ := by decide +kernel

/-! ## § 51: Aufbewahrung -/

/-- Was aufbewahrt wird. -/
inductive Unterlage where
  /-- Belege, Buchungsjournale und Kontoauszüge (Frist ab dem Beschluss über den Rechnungsabschluss). -/
  | beleg (beschlussRechnungsabschluss : Datum)
  /-- Belege und Buchungsjournale über Investitionen (Frist ab Ablauf des Finanzjahres des Abschlusses der Verrechnung). -/
  | investitionsbeleg (finanzjahrAbschluss : Nat)
  | rechnungsabschluss
  /-- Belege über den Erwerb unbeweglicher Sachen oder Rechte an ihnen. -/
  | liegenschaftsbeleg

/-- § 51 Abs 1 und 2: Dürfen die Unterlagen am Tag `heute` ausgeschieden werden? `nochRelevant`: die Sache findet sich im
Vermögen der Gemeinde oder ist für ein anhängiges Verfahren oder ein Rechtsgeschäft von Bedeutung. -/
def ausscheidbar (u : Unterlage) (nochRelevant : Wertung) (heute : Datum) : Wertung :=
  match u with
  | .rechnungsabschluss | .liegenschaftsbeleg => .nein
  | .beleg beschluss =>
    nochRelevant.nicht.und (if Datum.lt heute (beschluss.plusJahre 10) then .nein
      else if heute = beschluss.plusJahre 10 then .offen else .ja)
  | .investitionsbeleg j =>
    nochRelevant.nicht.und (Wertung.ofBool (Datum.lt ⟨j + 10, 12, 31⟩ heute))

/-- Rechnungsabschlüsse und Belege über unbewegliche Sachen sind nie auszuscheiden (ausgewiesen: folgt aus der Definition). -/
theorem grundstueck_dauernd (w : Wertung) (heute : Datum) :
    ausscheidbar .liegenschaftsbeleg w heute = .nein ∧ ausscheidbar .rechnungsabschluss w heute = .nein := ⟨rfl, rfl⟩

/-- Solange die Sache von Bedeutung ist, wird nichts ausgeschieden. -/
theorem noch_relevant_nie (b : Datum) (j : Nat) (heute : Datum) :
    ausscheidbar (.beleg b) .ja heute = .nein ∧ ausscheidbar (.investitionsbeleg j) .ja heute = .nein := by
  simp [ausscheidbar, Wertung.nicht, Wertung.und]

example : ausscheidbar (.beleg ⟨2027, 4, 20⟩) .nein ⟨2037, 4, 19⟩ = .nein ∧
    ausscheidbar (.beleg ⟨2027, 4, 20⟩) .nein ⟨2037, 4, 20⟩ = .offen ∧
    ausscheidbar (.beleg ⟨2027, 4, 20⟩) .nein ⟨2037, 4, 21⟩ = .ja ∧
    ausscheidbar (.beleg ⟨2027, 4, 20⟩) .offen ⟨2037, 4, 21⟩ = .offen ∧
    ausscheidbar (.investitionsbeleg 2027) .nein ⟨2037, 12, 31⟩ = .nein ∧
    ausscheidbar (.investitionsbeleg 2027) .nein ⟨2038, 1, 1⟩ = .ja := by decide +kernel

/-! ## § 53: Inventar -/

/-- § 53 Abs 1: Muss das Anlagegut (Anschaffungskosten in Cent) in das Inventarverzeichnis? Über 400 Euro ja; sonst kann es (Abs 2). -/
def inventarPflicht (kosten : Nat) : Bool := decide (40000 < kosten)

/-- Genau 400 Euro sind noch keine Pflicht, ein Cent mehr ist eine. -/
theorem inventar_grenze : inventarPflicht 40000 = false ∧ inventarPflicht 40001 = true := by decide

/-- § 53 Abs 7 Satz 1: Liegt die nächste Inventur „zumindest einmal innerhalb von fünf Finanzjahren“? Lesart: spätestens im
fünften Finanzjahr nach dem der letzten. -/
def inventurAbstandGewahrt (letzte naechste : Nat) : Bool := decide (naechste ≤ letzte + 5)

example : inventurAbstandGewahrt 2022 2027 = true ∧ inventurAbstandGewahrt 2022 2028 = false := by decide

end AustrianLawLean.KtnGHG.Abschluss
