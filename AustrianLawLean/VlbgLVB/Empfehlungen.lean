import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberg, Landesvolksanwalt: Frist für die Umsetzung von Empfehlungen (§ 3 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (Gesetz über den Landesvolksanwalt, Gesetzesnummer `20000029`).
§ 3 (`LVB40041555`, seit 1. Oktober 2021; Fassung LGBl. Nr. 90/2012, 22/2021). Die Vorfassung (2012 bis 2021) ist nicht
verglichen; die Funktionen antworten für einen Zugang vor dem 1. Oktober 2021 mit `offen`.

Zitat (§ 3 Abs 2 Satz 2): „Dieses Organ hat den Empfehlungen des Landesvolksanwaltes möglichst rasch, längstens aber binnen zwei Monaten,
zu entsprechen und dies dem Landesvolksanwalt mitzuteilen oder schriftlich zu begründen, warum ihnen nicht oder nicht fristgerecht
entsprochen wird.“

**Was gerechnet wird.** Die Frist „längstens aber binnen zwei Monaten“ für das Entsprechen. Gerechnet wird, ob das Organ den Empfehlungen
fristgerecht entsprochen hat (`entsprechung`). Die Mitteilung an den Landesvolksanwalt hat im Text keine eigene Frist; sie ist nicht
gerechnet.

**Zählweise und Beginn (Lesart).** Der Text nennt keinen Beginn der zwei Monate. Gerechnet wird ab dem Tag, an dem die Empfehlung dem
obersten weisungsberechtigten Organ zugegangen ist (Eingabe `zugang`). Die Monatsfrist endet am gleichen Tag des übernächsten Monats
(`Datum.plusMonate`, mit Klemmregel für Monatsenden).

**Verschiebung (Lesart).** § 3 Abs 6 nennt §§ 32 und 33 AVG nicht. Ein Ende auf einen Samstag, Sonntag oder Feiertag verschiebt die
Frist hier über Art 5 EuFrÜb (`Fristende.rechtzeitigAvgOderArt5`). Gegenlesart ohne jede Verschiebung: ein Entsprechen am Montag nach
dem Samstag wäre dann zu spät. Das Modell folgt Art 5 EuFrÜb. Am 24. Dezember und am Karfreitag, wo die Regeln auseinandergehen, ist die
Antwort `offen`.

**Rechtsfolge.** Der Text nennt für das nicht fristgerechte Entsprechen genau eine Folge: das Organ muss schriftlich begründen, warum
nicht fristgerecht entsprochen wird. `nein` heißt deshalb: nicht fristgerecht entsprochen, also Begründungspflicht. Eine weitere Folge
nennt der Text nicht. Ein Nichtentsprechen überhaupt ist keine Eingabe dieser Funktion.

**Was nicht modelliert ist.** Die Empfehlungen an Gemeinden und andere Selbstverwaltungskörper (§ 3 Abs 2 Satz 3: Kenntnis der
Landesregierung). Nach dem Wortlaut bindet die Zwei-Monats-Frist nur das oberste Organ des geprüften Zweiges der Landesverwaltung.
Ob eine Empfehlung inhaltlich genügt („möglichst rasch … zu entsprechen“), ist eine Wertung und nicht gerechnet.

## Rechtsprechung

Suche nach dem Titel „Gesetz über den Landesvolksanwalt“ im RIS (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz. Keine Auslegung aus der
Rechtsprechung ist eingeflossen; die Zählweise und die Verschiebung sind Lesarten.

## Geltungsbeginn

Die Funktionen rechnen mit der Fassung seit 1. Oktober 2021 (`fassungStichtag`, maßgeblich der Zugang). Vor diesem Tag und wenn das
Entsprechen vor dem Zugang liegt (unmögliche Eingabe), antworten sie `offen`.

## Befunde

* **Die Frist bindet an eine Begründung, nicht an eine Sanktion:** `nein` verlangt eine schriftliche Begründung (`empfehlungsfrist`).
* **Kein § 33 AVG in § 3 Abs 6:** Das Wochenende verschiebt die Frist nach Art 5 EuFrÜb, nicht nach § 33 AVG; das Ergebnis am Samstag
  ist in beiden Lesarten gleich, am 24. Dezember und am Karfreitag nicht (`offen`).

## Nicht modelliert

* § 1: Unabhängigkeit des Landesvolksanwaltes.
* § 2: Aufgaben und Zuständigkeit (Missstand, Prüfung, Anregungen).
* § 3 Abs 2 Satz 1 und 3: Empfehlungen an Gemeinden und Selbstverwaltungskörper (Kenntnis der Landesregierung).
* § 3 Abs 3 bis 5: Berichtsrechte gegenüber Beschwerdeführenden, Weiterleitung, Anregungen.
* § 3 Abs 6: Verweis auf AVG-Bestimmungen (Verfahren, Parteien); nur als Rahmen genannt, §§ 32, 33 AVG nicht.
* § 4: Mitwirkungspflicht der Organe (Auskunft, Einsicht): keine Frist.
* § 5: Sprechtage. § 6: Abgaben- und Gebührenfreiheit.
* § 7: Jahresbericht, Berichte an den Volksanwaltsausschuss im Vier-Monats-Abstand (Taktung, keine Frist mit Folge).
* § 8: Ausschreibung und Anhörung vor der Wahl. § 9: Büro und Personal. § 10: Haushalt (1. Juni, 1. Juli): Ordnungsfristen ohne Folge.
* § 11: Bezug des Landesvolksanwaltes (Betrag, Anpassung nicht geprüft).
* §§ 12 bis 14: Übergangs- und Inkrafttretensbestimmungen (Novellen 2012, 2021, 2022); für die geltende Fassung ohne Wirkung auf die Rechnung.
-/

-- Modultabelle: § 3 Abs 2 Landesvolksanwalt (Zwei-Monats-Frist für das Entsprechen von Empfehlungen) | `beispiel_lvb_frist_samstag`, `beispiel_lvb_frist_klemme`

namespace AustrianLawLean.VlbgLVB.Empfehlungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die geltende Fassung von § 3 gilt seit dem 1. Oktober 2021 (`LVB40041555`). Davor `offen`. -/
def fassungStichtag : Datum := ⟨2021, 10, 1⟩

/-- § 3 Abs 2 Satz 2: Das oberste weisungsberechtigte Organ hat den Empfehlungen „längstens aber binnen zwei Monaten“ zu entsprechen.
Eingaben: `zugang` (Tag des Zugangs der Empfehlung, Lesart für den Beginn), `entsprechung` (Tag, an dem den Empfehlungen entsprochen
wurde). `ja`: fristgerecht; `nein`: nicht fristgerecht, dann ist nach dem Text schriftlich zu begründen; eine weitere Folge nennt der
Text nicht. Ein Entsprechen vor dem Zugang ist eine unmögliche Eingabe (`offen`). Stelle: § 3 Abs 2 Satz 2. -/
def empfehlungsfrist (zugang entsprechung : Datum) : Wertung :=
  if Datum.lt zugang fassungStichtag || Datum.lt entsprechung zugang then .offen
  else Fristende.rechtzeitigAvgOderArt5 (zugang.plusMonate 2) entsprechung

/-- **Beispiel (Samstag):** Zugang am Montag, 2. März 2026. Die Frist endet am Samstag, 2. Mai 2026, und verschiebt sich nach Art 5
EuFrÜb auf Montag, 4. Mai 2026. Ein Entsprechen am 4. Mai ist fristgerecht, am 5. Mai nicht. -/
theorem beispiel_lvb_frist_samstag :
    empfehlungsfrist ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = .ja ∧
      empfehlungsfrist ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = .nein := by
  decide +kernel

/-- **Beispiel (Monatsende):** Zugang am 31. Dezember 2025. Zwei Monate später fehlt der 31. Februar; die Frist endet mit dem letzten Tag
des Februars 2026 (Samstag), also Montag, 2. März 2026. -/
theorem beispiel_lvb_frist_klemme :
    empfehlungsfrist ⟨2025, 12, 31⟩ ⟨2026, 3, 2⟩ = .ja ∧
      empfehlungsfrist ⟨2025, 12, 31⟩ ⟨2026, 3, 3⟩ = .nein := by
  decide +kernel

/-- **Beispiel (Stichtag):** Ein Zugang im Jahr 2020 wird nicht nach der Fassung von 2021 beurteilt; die Antwort ist `offen`. -/
theorem beispiel_lvb_frist_vor_stichtag :
    empfehlungsfrist ⟨2020, 6, 1⟩ ⟨2020, 7, 1⟩ = .offen := by
  decide +kernel

end AustrianLawLean.VlbgLVB.Empfehlungen
