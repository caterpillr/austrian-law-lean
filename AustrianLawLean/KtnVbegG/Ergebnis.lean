import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KtnVbegG.Volksbegehren

/-!
# Kärntner Volksbegehren: Ergebnis, Vorlage an den Landtag und Kosten (§§ 15, 19, 22 K-VbegG 2023)

Fassung: RIS, Landesrecht in der geltenden Fassung am 25. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Gesetzesnummer `20000574`. Dokumentnummern: § 14 `LKT40017754`, § 15 `LKT40017755`, § 17 `LKT40017757`, § 19 `LKT40017759`,
§ 22 `LKT40018248`.

Zitate:
* **§ 15 Abs 2 K-VbegG 2023:** „Hierauf rechnet die Landeswahlbehörde die Summen gemäß Abs. 1 Z 2 und 3 zusammen und stellt fest, ob ein
  Volksbegehren im Sinne des Art. 31 Abs. 2 K-LVG vorliegt oder nicht.“
* **§ 19 Abs 3 K-VbegG 2023 (Satz 1):** „Der Kostenersatz nach Abs. 2 hat binnen acht Wochen nach Durchführung eines Volksbegehrens in
  Bauschbeträgen zu erfolgen.“
* **§ 22 Abs 4 K-VbegG 2023 (Satz 2):** „Abweichend von §§ 7 und 15 dieses Gesetzes sind diese zusätzlich zu den in der für das Volksbegehren
  gebildeten Datenverarbeitung vermerkten Unterstützungserklärungen zu berücksichtigen.“

Die Mindestzahl 7 500 steht in Art 31 Abs 2 K-LVG (`Landesverfassung.Volksrechte`, `mindestWahlberechtigte`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Juli 2025 (§ 22 Abs 1). Die Alterklärungen nach § 22 Abs 4 zählen nur, wenn sie vor diesem Tag gesammelt und nach
dem alten Gesetz gültig waren (Eingabe).

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS beim Verfassungsgerichtshof, beim Verwaltungsgerichtshof und bei den Landesverwaltungsgerichten
(Rechtssätze) mit ‚Volksbegehren‘ UND ‚Unterstützungserklärung‘: keine Entscheidung zu diesem Gesetz.

## Befunde

* **Unterstützungen und Eintragungen zählen zusammen (`jede_person_einmal`):** Wer unterstützt hat, gilt als eingetragen (§ 6 Abs 5);
  `personenzahl` zählt jede Person einmal (an Beispielen gezeigt).
* **7 500 Personen, Unterstützer und Eingetragene zusammen, reichen, 7 499 nicht (`ergebnis_grenze`).**

**Annahmen (Lesarten):**
(1) „vorliegt … im Sinne des Art. 31 Abs. 2 K-LVG“: mindestens 7 500 gültige Eintragungen einschließlich der Unterstützungserklärungen.
(2) Alterklärungen nach § 22 Abs 4 kommen zu den vermerkten Unterstützungen hinzu; ob auch eine Person doppelt zählt, wenn sie alt und neu
erklärt hat, sagt der Text nicht und ist nicht gerechnet: `gesamtzahl` nimmt die Alterklärungen nur als Zahl der Personen ohne neue Erklärung
und ohne Eintragung.

## Nicht modelliert

* Die Veröffentlichung um 20:15 Uhr (§ 14 Abs 1) und die Weiterleitung, die Vertrauensperson (§ 16), die Behandlung im Landtag (§ 17), die
  Kundmachung (§ 15 Abs 3), die Abgabenfreiheit (§ 18) und die Höhe der Bauschbeträge (§ 19 Abs 3, Verordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 19, 22 K-VbegG 2023 (Ergebnis, Kosten) | `jede_person_einmal`, `ergebnis_grenze`, `ersatz_grenze_ktn`

namespace AustrianLawLean.KtnVbegG.Ergebnis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KtnVbegG.Volksbegehren

/-- § 15 Abs 2: Zahl der Personen, deren Eintragung gilt: die Unterstützer (§ 6 Abs 5) und die weiteren Eingetragenen, jede Person einmal. -/
def personenzahl (unterstuetzer eingetragene : List Nat) : Nat :=
  (unterstuetzer ++ eingetragene).eraseDups.length

/-- § 22 Abs 4: mit den Alterklärungen (Personen ohne neue Erklärung und ohne Eintragung). -/
def gesamtzahl (unterstuetzer eingetragene : List Nat) (alterklaerungen : Nat) : Nat :=
  personenzahl unterstuetzer eingetragene + alterklaerungen

/-- § 15 Abs 2 mit Art 31 Abs 2 K-LVG: liegt ein Volksbegehren vor? `none` vor dem 1. Juli 2025 (Tag des Einleitungsantrags). -/
def liegtVor (einleitungsantrag : Datum) (personen : Nat) : Option Bool :=
  if Datum.le geltungsbeginn einleitungsantrag then some (decide (mindestWahlberechtigte ≤ personen)) else none

/-- Eine Person, die unterstützt hat und (unzulässig) auch eingetragen ist, zählt einmal. -/
theorem jede_person_einmal :
    personenzahl [1, 2, 3] [3, 4] = 4 ∧ personenzahl [1, 2] [2, 1] = 2 ∧ gesamtzahl [1, 2] [3] 5 = 8 := by
  decide

/-- 7 500 sind ein Volksbegehren, 7 499 nicht. -/
theorem ergebnis_grenze :
    liegtVor ⟨2027, 3, 1⟩ 7500 = some true ∧ liegtVor ⟨2027, 3, 1⟩ 7499 = some false ∧
    liegtVor ⟨2025, 6, 30⟩ 9000 = none := by
  decide +kernel

/-! ## Kosten (§ 19) -/

/-- Wer die Kosten trägt: Land (§ 19 Abs 1) oder Gemeinde mit Ersatz eines Drittels durch das Land (Abs 2). -/
inductive Kostenart where
  /-- Papier, Drucksorten und die Anwendung nach §§ 6 Abs 1 Z 1 und 12 Abs 1 Z 1. -/
  | papierUndAnwendung
  | sonstige
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und 2: Anteil des Landes in Dritteln (3 = ganz). Die übrigen Kosten der Gemeinden ersetzt das Land „zu einem Drittel“; der Betrag
    wird nach Bauschbeträgen der Verordnung festgesetzt (Abs 3) und ist hier nicht gerechnet. -/
def landesanteilDrittel : Kostenart → Nat
  | .papierUndAnwendung => 3
  | .sonstige => 1

/-- Papier und Anwendung trägt das Land ganz, den Rest zu einem Drittel. -/
example : landesanteilDrittel .papierUndAnwendung = 3 ∧ landesanteilDrittel .sonstige = 1 := by decide

/-- § 19 Abs 3 Satz 1: Ersatz binnen acht Wochen nach Durchführung. Rechnerisch der 56. Tag; fällt er auf einen freien Tag, bleibt es bis zum
    nächsten Werktag offen (Lesart, ob § 33 Abs 2 AVG gilt). Für Einleitungsanträge vor dem 1. Juli 2025 (altes Gesetz, § 22 Abs 3) `offen`. -/
def ersatzRechtzeitig (einleitungsantrag durchfuehrung zahlung : Datum) : Wertung :=
  if Datum.le geltungsbeginn einleitungsantrag then Fristende.rechtzeitigMitOderOhneVerschiebung (durchfuehrung.plusTage 56) zahlung
  else .offen

/-- Durchführung am 1. März 2027: letzter Tag 26. April (Montag); eine Zahlung danach ist verspätet. Ende am Samstag (Durchführung 6. März,
    Ende 1. Mai 2027): bis Montag offen. Ende am Feiertag (Durchführung 11. März, Ende 6. Mai 2027, Christi Himmelfahrt): am 7. Mai offen. -/
theorem ersatz_grenze_ktn :
    ersatzRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧ ersatzRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein ∧
    ersatzRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 6⟩ ⟨2027, 5, 3⟩ = .offen ∧ ersatzRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 6⟩ ⟨2027, 5, 4⟩ = .nein ∧
    ersatzRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 11⟩ ⟨2027, 5, 7⟩ = .offen ∧ ersatzRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 11⟩ ⟨2027, 5, 8⟩ = .nein ∧ ersatzRechtzeitig ⟨2025, 6, 30⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .offen := by
  decide +kernel

end AustrianLawLean.KtnVbegG.Ergebnis
