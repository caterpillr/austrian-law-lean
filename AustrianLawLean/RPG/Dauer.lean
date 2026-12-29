import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Rechtspraktikantinnen und Rechtspraktikanten: Zulassung, Unterbrechung und Ende (§§ 3, 14, 15 RPG)

Fassung: RIS, Rechtspraktikantengesetz (RPG, Gesetzesnummer 10002800), geltende Fassung am 29. Dezember 2026, CC BY 4.0.
Dokumentnummern: § 3 (`NOR12034228`, seit 1. Jänner 1988), § 14 (`NOR12039977`, seit 1. Juni 1997), § 15 (`NOR40152221`,
seit 1. September 2013). Für § 15 gilt die Fassung ab 1. September 2013; die Fassung von 1988 (`NOR12034240`) ist nicht
gelesen und nicht modelliert.

Wortlaut:
* **§ 3 Abs 1 RPG:** „Wird die Gerichtspraxis nicht an diesem Tag angetreten oder wird die Leistung der Angelobung verweigert,
  so tritt der Zulassungsbescheid rückwirkend außer Kraft.“ Weiter: „Diese Rechtsfolge tritt nicht ein, wenn der Nichtantritt
  innerhalb einer Woche gerechtfertigt (§ 10) und die Gerichtspraxis am Tag nach Wegfall des Hinderungsgrundes, spätestens aber
  am zwölften Arbeitstag nach dem im Zulassungsbescheid festgesetzten Tag angetreten wird.“
* **§ 14 Abs 3 RPG:** „Ist eine Gerichtspraxis 27 Monate unterbrochen, so gilt sie als beendet.“
* **§ 14 Abs 1 RPG:** „Die schriftliche Erklärung ist spätestens zehn Arbeitstage vor der beabsichtigten Unterbrechung oder
  Beendigung beim Vorsteher des Gerichtes, dem der Rechtspraktikant zur Ausbildung zugewiesen ist, einzubringen.“
* **§ 15 RPG:** „Ist eine Rechtspraktikantin oder ein Rechtspraktikant aus anderen Gründen als wegen Freistellung insgesamt
  länger als zwölf Arbeitstage von der Gerichtspraxis abwesend, so gilt ihre oder seine Gerichtspraxis als unterbrochen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 3 Abs 1 steht seit 1. Jänner 1988 in der Fassung `NOR12034228`; die RIS-Übersicht führt dazu keine frühere Fassung. § 14 Abs 3 gilt
seit 1. Juni 1997; die Fassung davor (1988) ist nicht gelesen. § 15 gilt seit 1. September 2013; für Abwesenheiten davor antwortet
`unterbrochenAm` mit `none`. Die Funktionen mit Datum (`beendetAm`, `unterbrochenAm`) geben vor dem Geltungsbeginn `none`.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 über das RIS (`judikatur "RPG § 3"`, `"RPG § 14"`, `"RPG § 15"`, bei Vwgh und Justiz). Die Treffer
betreffen überwiegend Landes-Raumplanungsgesetze, die auch „RPG“ heißen. Zu § 3 und § 14 gab es keinen Treffer, zu § 15 keine
Rechtssätze zum Bundesgesetz. Die Modelle folgen dem Wortlaut.

## Befunde

* **Außer Kraft nur ohne Ausnahme (`ausserKraft`):** Tritt die Rechtsfolge des § 3 Abs 1 ein? Nur beim Nichtantritt ohne
  verweigerte Angelobung kann die Ausnahme greifen; sie verlangt alle drei Bedingungen zugleich (Rechtfertigung, Antritt am Tag nach
  Wegfall, höchstens zwölf Arbeitstage). Fehlt eine davon, tritt der Bescheid außer Kraft (`ja`), ist alles erfüllt, unterbleibt
  es (`nein`), sonst bleibt es offen (`offen`) (`ausnahme_braucht_alles`).
* **Die Angelobung hat keine Ausnahme (`angelobung_verweigert`, ausgewiesen):** Der Wortlaut nennt nur den Nichtantritt. Wird die Angelobung
  verweigert, tritt der Bescheid außer Kraft, auch wenn der Nichtantritt gerechtfertigt wäre.
* **Die Zwölf-Tage-Grenze gilt insgesamt (`unterbrochen_grenze`):** Dreizehn Tage Abwesenheit unterbrechen, zwölf nicht. Das
  Wort „insgesamt“ zählt die Tage zusammen; dass die Freistellung nicht mitzählt, steckt in der Eingabe.
* **27 Monate beenden (`beendet_grenze`):** Vor Ablauf von 27 Monaten ist die Gerichtspraxis noch nicht beendet, danach gilt sie als beendet. Die Monate
  rechnet das Modell mit der Kalenderfunktion `Datum.plusMonate` (Klemmregel, Annahme 3).

**Annahmen (Lesarten):**
(1) „Am Tag nach Wegfall des Hinderungsgrundes“ und „am zwölften Arbeitstag“ sind Eingaben: Die Arbeitstage werden hier nicht
    aus dem Kalender berechnet (die Frage nach Feiertagen gehört zu den Arbeitstagen des Gesetzes, nicht zu diesem Modul).
(2) „Innerhalb einer Woche gerechtfertigt (§ 10)“ ist eine Wertung: Ob ein Grund wichtig ist, entscheidet der Aufrufer
    (`rechtfertigung`), das Modell prüft nur die Verknüpfung.
(3) Die 27 Monate in § 14 Abs 3 zählt das Modell als vollendete Monate seit dem Beginn der Unterbrechung; fehlt der Tag im
    Zielmonat, gilt der letzte Tag des Monats (`Datum.plusMonate`, Klemmregel nach § 902 Abs 2 ABGB). Der Text sagt das nicht; es
    ist eine Lesart. Gegenlesart: Zählt der Tag des Beginns als Ereignistag nach § 902 Abs 2 ABGB, ist die Gerichtspraxis
    erst nach Ablauf dieses 27. Monatstages beendet (im Beispiel nach dem 1. April 2022); auch beim geklemmten Fall (Beginn
    31. Jänner 2020) meldet das Modell schon am 30. April 2022 „beendet“. `beginn` ist der Tag, an dem die fortlaufende Unterbrechung beginnt. Eine Fortsetzung nach § 14 Abs 2 und
    das Zusammenzählen mehrerer Unterbrechungen sind nicht modelliert: der Aufrufer gibt die Dauer der letzten fortlaufenden
    Unterbrechung ein.
(4) „Angetreten“ meint, dass die Gerichtspraxis am festgesetzten Monatsersten (bei § 3 Abs 2: am ersten Arbeitstag des Monats)
    begonnen hat; die Eingabe ist ein Tatbestandsmerkmal, das der Aufrufer feststellt.
(5) Was gilt, wenn der Tag nach Wegfall des Hinderungsgrundes kein Arbeitstag ist, sagt der Text nicht; der Aufrufer stellt
    `tagNachWegfall` fest.
(6) Worauf sich „insgesamt“ in § 15 bezieht (ganze Gerichtspraxis oder neu nach einer Fortsetzung) und ab welchem Tag die
    Unterbrechung gilt (Beginn der 27 Monate), sagt der Text nicht; der Aufrufer gibt die Summe und den Beginn ein.

## Nicht modelliert

* § 3 Abs 2 (erster Arbeitstag des Monats gilt als Monatserster; nur als Eingabe berücksichtigt, nicht berechnet).
* § 5 Abs 2 (fünf Monate beim Bezirks- und Landesgericht), § 6 Abs 3 (Verwendung bei anderen Stellen) und § 5 Abs 1 (Ausbildungsplan).
* § 13 (Freistellung von 25 Arbeitstagen je Ausbildungsjahr, Beschränkung in den ersten drei Monaten und Ersatzleistung);
  die Beschränkung ist eine Frage der Zählweise, die der Text nicht festlegt.
* § 14 Abs 2 (Fortsetzung einer unterbrochenen Gerichtspraxis), die Weiterleitung nach Abs 1 Satz 3 und die
  Zulassungsausschlüsse nach § 2 Abs 2 und § 12 Abs 3 und 3a (Ausschluss für eine Frist oder dauerhaft).
* § 28a und Art XXXIV (Übergangsrecht zu älteren Zulassungen), § 29 Abs 2e (§ 18 Abs 4 nur für Anträge nach dem Inkrafttreten)
  sowie das übrige Inkrafttreten nach § 29.
* Das Zusammenzählen mehrerer Unterbrechungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 14, 15 RPG: Außer-Kraft-Treten, Unterbrechung, Ende | `ausnahme_braucht_alles`, `unterbrochen_grenze`

namespace AustrianLawLean.RPG.Dauer

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- § 3 Abs 1 RPG: `ja` = der Zulassungsbescheid tritt rückwirkend außer Kraft, `nein` = die Ausnahme greift, `offen` = nicht
    entschieden. `angetreten`: am Monatsersten angetreten (Tatsache); `angelobungVerweigert`: die Angelobung wurde verweigert
    (Tatsache; verweigert = ja, ohne Ausnahme); `rechtfertigung`: der Nichtantritt innerhalb einer Woche ist nach § 10 gerechtfertigt
    (Wertung, Annahme 2); `tagNachWegfall`: Antritt am Tag nach Wegfall des Hinderungsgrundes; `arbeitstage`: Arbeitstage bis zum
    Antritt, gezählt ab dem Tag nach dem festgesetzten Tag (Eingabe). -/
def ausserKraft (angetreten angelobungVerweigert : Bool) (rechtfertigung : Wertung) (tagNachWegfall : Bool) (arbeitstage : Nat) :
    Wertung :=
  if angelobungVerweigert then ja
  else if angetreten then nein
  else nicht (und rechtfertigung (ofBool (tagNachWegfall && decide (arbeitstage ≤ 12))))

/-- **Satz (Grenze der Frist):** Am zwölften Arbeitstag ist die Ausnahme noch erfüllt (der Bescheid bleibt), am dreizehnten nicht. -/
theorem frist_grenze_12 :
    ausserKraft false false ja true 12 = nein ∧ ausserKraft false false ja true 13 = ja := by
  decide

/-- Beispiel für die Offenheit: Ist die Rechtfertigung offen, bleibt die Rechtsfolge offen, solange die anderen Bedingungen
    erfüllt sind. -/
example : ausserKraft false false offen true 5 = offen := by
  decide

/-- **Satz (Angelobung, ausgewiesen):** Wird die Angelobung verweigert, tritt der Bescheid außer Kraft, egal wie gerechtfertigt der
    Nichtantritt wäre und ob der Antritt stattfand (der Wortlaut nennt nur den Nichtantritt als Ausnahmefall). -/
theorem angelobung_verweigert (angetreten : Bool) (g : Wertung) (t : Bool) (a : Nat) :
    ausserKraft angetreten true g t a = ja := by
  simp [ausserKraft]

/-- **Satz (angetreten, Angelobung nicht verweigert; ausgewiesen):** Wer am Monatsersten angetreten ist, verliert den Bescheid nicht. -/
theorem angetreten_bleibt (g : Wertung) (t : Bool) (a : Nat) :
    ausserKraft true false g t a = nein := by
  simp [ausserKraft]

/-- **Satz (Ausnahme nur mit allen drei Bedingungen):** Bei Nichtantritt bleibt der Bescheid genau dann, wenn die Rechtfertigung
    feststeht, der Antritt am Tag nach Wegfall erfolgt und die Frist von zwölf Arbeitstagen eingehalten ist. -/
theorem ausnahme_braucht_alles (g : Wertung) (t : Bool) (a : Nat) :
    ausserKraft false false g t a = nein ↔ (g = ja ∧ t = true ∧ a ≤ 12) := by
  cases g <;> cases t <;> by_cases h : a ≤ 12 <;> simp [ausserKraft, und, ofBool, nicht, h]

/-- § 14 Abs 1 RPG: Ist die Erklärung, die Gerichtspraxis zu unterbrechen oder früher zu beenden, schriftlich und spätestens zehn
    Arbeitstage vorher eingebracht? Die Zahl der Arbeitstage zwischen Einbringung und Unterbrechung oder Beendigung ist Eingabe. -/
def unterbrechungserklaerungEingehalten (schriftlich : Bool) (arbeitstageVorher : Nat) : Bool :=
  schriftlich && decide (10 ≤ arbeitstageVorher)

/-- Am zehnten Arbeitstag vorher genügt es, am neunten nicht; mündlich nie. -/
example : unterbrechungserklaerungEingehalten true 10 = true ∧ unterbrechungserklaerungEingehalten true 9 = false ∧
    unterbrechungserklaerungEingehalten false 30 = false := by decide

/-- § 14 Abs 3 RPG: Ist eine Gerichtspraxis 27 Monate unterbrochen, gilt sie als beendet. `beginn` ist der Tag des Beginns der
    Unterbrechung, `pruefung` der Tag, an dem beurteilt wird (Eingaben; Annahme 3). -/
def beendetDurchUnterbrechung (beginn pruefung : Datum) : Bool :=
  Datum.le (Datum.plusMonate beginn 27) pruefung

/-- **Satz (Grenze der 27 Monate):** Am 31. März 2022 ist eine ab 1. Jänner 2020 unterbrochene Gerichtspraxis noch nicht beendet,
    am 1. April 2022 schon. -/
theorem beendet_grenze :
    beendetDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2022, 3, 31⟩ = false ∧
      beendetDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2022, 4, 1⟩ = true := by
  decide

/-- Beispiel: Wer am 31. Jänner 2020 unterbrochen hat, ist am 30. April 2022 beendet (Klemmregel: der April hat 30 Tage),
    am 29. April 2022 noch nicht. -/
example :
    beendetDurchUnterbrechung ⟨2020, 1, 31⟩ ⟨2022, 4, 30⟩ = true ∧
      beendetDurchUnterbrechung ⟨2020, 1, 31⟩ ⟨2022, 4, 29⟩ = false := by
  decide

/-- § 14 Abs 3 RPG mit Geltungsbeginn 1. Juni 1997: `stichtag` ist der Tag des Beginns der Unterbrechung. Davor `none`. -/
def beendetAm (stichtag pruefung : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨1997, 6, 1⟩ then none else some (beendetDurchUnterbrechung stichtag pruefung)

/-- Beispiel: Unterbrechung am 1. Juni 1997 mit Prüfung 27 Monate später: beendet, einen Tag davor noch nicht; bei Beginn am
    31. Mai 1997 gibt es keine Antwort. -/
example : beendetAm ⟨1997, 6, 1⟩ ⟨1999, 9, 1⟩ = some true ∧ beendetAm ⟨1997, 6, 1⟩ ⟨1999, 8, 31⟩ = some false
    ∧ beendetAm ⟨1997, 5, 31⟩ ⟨1999, 9, 1⟩ = none := by
  decide

/-- § 15 RPG: Unterbrochen gilt die Gerichtspraxis, wenn die Abwesenheit aus anderen Gründen als wegen Freistellung insgesamt
    mehr als zwölf Arbeitstage beträgt. `tage` ist die Summe dieser Arbeitstage (Eingabe; die Freistellung ist nicht enthalten). -/
def unterbrochenDurchAbwesenheit (tage : Nat) : Bool := decide (12 < tage)

/-- § 15 RPG mit Geltungsbeginn 1. September 2013: `stichtag` ist der Tag des Beginns der Abwesenheit. Davor `none`. -/
def unterbrochenAm (stichtag : Datum) (tage : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2013, 9, 1⟩ then none else some (unterbrochenDurchAbwesenheit tage)

/-- **Satz (Grenze der zwölf Tage):** Zwölf Arbeitstage unterbrechen nicht, dreizehn schon. -/
theorem unterbrochen_grenze : unterbrochenDurchAbwesenheit 12 = false ∧ unterbrochenDurchAbwesenheit 13 = true := by
  decide

/-- **Satz (monoton in der Tagezahl):** Wer mehr als zwölf Tage abwesend war, bleibt es bei mehr Tagen. Dass eine spätere
    Fortsetzung die Unterbrechung beendet, sagt dieser Satz nicht. -/
theorem unterbrochen_monoton {a b : Nat} (h : a ≤ b) (ha : unterbrochenDurchAbwesenheit a = true) :
    unterbrochenDurchAbwesenheit b = true := by
  simp only [unterbrochenDurchAbwesenheit, decide_eq_true_eq] at *
  omega

/-- **Satz (Geltungsbeginn):** Eine Abwesenheit im August 2013 beurteilt das Modell nicht, im September 2013 nach § 15. -/
theorem unterbrochenAm_grenze (tage : Nat) :
    unterbrochenAm ⟨2013, 8, 31⟩ tage = none ∧
      unterbrochenAm ⟨2013, 9, 1⟩ tage = some (unterbrochenDurchAbwesenheit tage) := by
  simp [unterbrochenAm, Datum.lt]

end AustrianLawLean.RPG.Dauer
