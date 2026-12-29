import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Theaterarbeitsgesetz: Arbeitszeit und Ruhezeit der Mitglieder (§ 17 Abs 2, 3, 7, § 44 Abs 1, 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Theaterarbeitsgesetz (Gesetzesnummer `20007012`), Stand 29. Dezember 2026, abgerufen am 28. Dezember 2026.
Dokumentnummern: § 17 `NOR40123168` (seit 1. 1. 2011), § 44 `NOR40123195` (seit 1. 1. 2011). Keine frühere Fassung dieser Paragraphen
ist im RIS-Verzeichnis (Stand 28. 12. 2026) eingetragen.

Zitate (Wortlaut der Fassung):
* **§ 17 Abs 2 Z 1:** das Mitglied darf „vom Beginn der Abendvorstellung bis zum Beginn der Abendvorstellung am
  nächsten Tag (Arbeitstag) nicht länger als acht Stunden beschäftigt werden darf;“
* **§ 17 Abs 3 (Auszug):** „Dem Mitglied ist in jeder Kalenderwoche eine ununterbrochene Ruhezeit von 36 Stunden zu gewähren, die
  einen ganzen Wochentag einzuschließen hat.“
* **§ 17 Abs 3 (Durchrechnung):** „Zur Berechnung dürfen nur mindestens 24stündige Ruhezeiten herangezogen werden.“
* **§ 44 Abs 4 Z 1 (Auszug):** „zur Abwendung einer unmittelbaren Gefahr für die Sicherheit des Lebens oder die Gesundheit von
  Menschen oder bei Notstand sofort vorzunehmen sind“

Die Mitglieder (§ 17) und die anderen Theaterarbeitnehmer/innen (§ 44) haben die Wochenruhe gleich geregelt, außer bei der
Beschäftigung in der Ruhezeit (§ 17 Abs 7 gegen § 44 Abs 4). Die Stunden und Minuten sind ganze Zahlen.

Die Durchrechnung über 14 Tage ist eine Lesart: „innerhalb von 14 Tagen eine durchschnittliche wöchentliche Ruhezeit von
36 Stunden“ wird als Summe von 72 Stunden in dem 14-Tage-Zeitraum gelesen (Eingabe: die Ruhezeiten, die in diesen Zeitraum fallen).

## Rechtsprechung

Abfrage im RIS (29. 12. 2026, Nachtabruf und Leser): OGH-Wortsuche „Theaterarbeitsgesetz“ 15 Treffer (ein Rechtssatz, RS0008979, 1990, und 14 Entscheidungen von 2008 bis 2025), VwGH und VfGH 0, BVwG 8 und LVwG 40 (nur gezählt).

Normsuche OGH für § 9, 15, 17, 25, 26, 27 und 44: je 0 Treffer. Von den zehn jüngsten wurden die Stellen zu den modellierten Paragraphen durchsucht; einschlägig sind 9 ObA 11/22s, 8 ObA 58/22w und 9 ObA 77/22x. Die übrigen sind nicht gelesen und können zu den Lesarten etwas sagen. Die Lesarten sind eigene Lesarten.

## Geltungsbeginn

Die Paragraphen gelten in der Fassung vom 1. 1. 2011 (§ 46 Abs 1) für Verträge, deren vertraglicher Beginn nach dem 31. 12. 2010 liegt.
Nach § 46 Abs 3 gilt das Gesetz auch für Arbeitsverhältnisse im Sinn des § 1 Abs 1 Schauspielergesetz mit einem Beginn vor 2011.
`wochenruheZu` gibt vor 2011 deshalb nur für diese ein Ergebnis (`schauspielerVertrag`), sonst `none`. Kollektivvertragliche
Ruhezeitregeln von vorher bleiben nach § 46 Abs 7 wirksam (nicht eingegeben).

## Nicht modelliert

* § 17 Abs 2 Z 2 (Änderung der Lage der Arbeitszeit bei Programmänderung): Ermessen des Theaterunternehmens, keine Zahl.
* § 17 Abs 4 und 5 (Durchrechnungszeitraum bis zu einem Jahr durch Kollektivvertrag oder bis zu 13 Wochen durch Betriebsvereinbarung):
  Die Ermächtigung hängt vom Kollektivvertrag ab, der nicht eingegeben ist. § 44 Abs 2 und 3 sind gleich.
* § 17 Abs 6 (zusammengefasste Ruhezeit bei befristeten Verträgen bis sechs Wochen): nur die Unzulässigkeit der Beschäftigung
  darin ist modelliert (`beschaeftigungInRuhezeit`, Schlussteil des Abs 7).
* § 17 Abs 8 und § 44 Abs 5 (Ersatzruhe für Beschäftigung in der Ruhezeit): Anrechnung auf die Wochenarbeitszeit.
* § 17 Abs 9 und § 44 Abs 6 (Geldstrafen von 72 bis 2 180 Euro, im Wiederholungsfall ab 145 Euro): Verwaltungsstrafe.
* § 17 Abs 2 Z 1 (acht Stunden von Abend zu Abend): nur die Obergrenze je Arbeitstag, nicht die Frage, welche Zeit zur Arbeit
  zählt (Proben, Pausen, Zeit am Ort).

## Befunde

* **Die 36 Stunden müssen einen ganzen Wochentag einschließen (`wochenruheEingehalten`):** Eine Ruhe von 36 Stunden von
  Montag 4 Uhr bis Dienstag 16 Uhr reicht nicht, weil kein ganzer Tag darin liegt. Beides ist eine Bedingung für die einzelne Woche;
  eine kürzere Ruhe in einer einzelnen Woche braucht einen Ausgleich, nach dem Gesetz selbst über 14 Tage (`durchrechnungEingehalten`);
  längere Durchrechnungszeiträume und die Zusammenfassung nach § 17 Abs 4 bis 6 sind nicht modelliert.
* **Kurze Ruhezeiten zählen beim Ausgleich nicht (`durchrechnungEingehalten`):** Eine Ruhe von 23 Stunden zählt gar nicht,
  auch nicht zu einer langen Ruhe hinzu. Nur Ruhezeiten von mindestens 24 Stunden gehen in die Summe ein.
* **Beschäftigung in der Ruhezeit: keine Ausnahme nach einer Zusammenfassung (`beschaeftigungInRuhezeit`):** Bei einer
  zusammengefassten Ruhezeit nach Abs 6 ist jede Beschäftigung unzulässig (Schlussteil zu Abs 7); sonst bleibt es bei den
  zwei Gründen, und die Tatsache allein ergibt keine Zulässigkeit.
-/

-- Modultabelle: § 17 Abs 2, 3, 7 und § 44 Abs 1, 4 TAG | `wochenruheEingehalten`, `durchrechnungEingehalten`, `beschaeftigungInRuhezeit`, `beschaeftigungAnderer`

namespace AustrianLawLean.TAG.Ruhezeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Wochenruhe in einer Kalenderwoche: 36 Stunden ununterbrochen und ein ganzer Wochentag darin (§ 17 Abs 3 Satz 1,
§ 44 Abs 1 Satz 1). `stunden` ist die längste ununterbrochene Ruhe der Woche. Ob eine Woche gekürzt werden darf, sagt die
Durchrechnung über 14 Tage (`durchrechnungEingehalten`), nicht diese Funktion. -/
def wochenruheEingehalten (stunden : Nat) (ganzerWochentag : Bool) : Bool :=
  decide (36 ≤ stunden) && ganzerWochentag

/-- Wochenruhe nach diesem Gesetz: für Verträge mit vertraglichem Beginn nach dem 31. 12. 2010 (§ 46 Abs 1; `stichtag` ist der
Beginn) und, bei früherem Beginn, für Arbeitsverhältnisse im Sinn des § 1 Abs 1 Schauspielergesetz (§ 46 Abs 3;
`schauspielerVertrag`). Sonst `none`. -/
def wochenruheZu (stichtag : Datum) (schauspielerVertrag : Bool) (stunden : Nat) (ganzerWochentag : Bool) : Option Bool :=
  if Datum.lt ⟨2010, 12, 31⟩ stichtag || schauspielerVertrag then some (wochenruheEingehalten stunden ganzerWochentag) else none

/-- Durchrechnung über 14 Tage (§ 17 Abs 3 Satz 2 und 4, § 44 Abs 1): Es zählen nur Ruhezeiten von mindestens 24 Stunden
(`perioden` in Stunden); ihre Summe muss mindestens 72 Stunden sein (Lesart: 36 Stunden im Durchschnitt je Woche). -/
def durchrechnungEingehalten (perioden : List Nat) : Bool :=
  decide (72 ≤ (perioden.filter (fun h => decide (24 ≤ h))).sum)

/-- Achtstundengrenze von Abend bis Abend (§ 17 Abs 2 Z 1): höchstens 480 Minuten Beschäftigung je Arbeitstag. -/
def achtStundenGrenzeEingehalten (minuten : Nat) : Bool :=
  decide (minuten ≤ 480)

/-- Beschäftigung eines Mitglieds in der vorgesehenen Wochenruhe (§ 17 Abs 7). `zusammengefasst`: die Ruhezeit ist nach
Abs 6 zusammengefasst (dann ist jede Beschäftigung unzulässig: Schlussteil). Sonst ist die Beschäftigung nur zulässig, wenn
ein Einspringen vereinbart ist oder eine Programmänderung unbedingt erforderlich ist. Die Gründe sind notwendige Bedingungen:
wer einen erfüllt, ist nicht schon zulässig. Deshalb `offen`, wenn einer der beiden Gründe vorliegt; „unbedingt“ ist eine Wertung. -/
def beschaeftigungInRuhezeit (zusammengefasst einspringen programmaenderung : Bool) : Wertung :=
  if zusammengefasst then .nein
  else if einspringen || programmaenderung then .offen
  else .nein

/-- Beschäftigung anderer Theaterarbeitnehmer/innen in der Wochenruhe (§ 44 Abs 4): nur zur Abwendung einer unmittelbaren
Gefahr für Leben oder Gesundheit oder bei Notstand, sofort vorzunehmen (Z 1), oder zur Behebung einer Betriebsstörung oder eines
unverhältnismäßigen wirtschaftlichen Schadens, wenn unvorhergesehene und nicht zu verhindernde Gründe vorliegen und andere zumutbare
Maßnahmen nicht möglich sind (Z 2). Die Wertungen „unmittelbar“, „unvorhergesehen“ und „zumutbar“ sind nicht geprüft. Keiner der beiden
Gründe: `nein`; einer: `offen` (die Wertung „unmittelbar“ und „unvorhergesehen“ ist nicht geprüft). -/
def beschaeftigungAnderer (gefahr betriebsstoerung : Bool) : Wertung :=
  if gefahr || betriebsstoerung then .offen else .nein

/-! ## Beispiele an den Grenzen -/

example : wochenruheEingehalten 36 true = true := by decide
example : wochenruheZu ⟨2011, 1, 1⟩ false 36 true = some true := by decide
example : wochenruheZu ⟨2010, 12, 31⟩ false 36 true = none := by decide
example : wochenruheZu ⟨2010, 12, 31⟩ true 36 true = some true := by decide
example : wochenruheEingehalten 35 true = false := by decide
/-- 36 Stunden ohne ganzen Wochentag reichen nicht. -/
example : wochenruheEingehalten 36 false = false := by decide

example : durchrechnungEingehalten [72] = true := by decide
example : durchrechnungEingehalten [71] = false := by decide
/-- Eine Ruhe von 23 Stunden zählt nicht, auch nicht zu einer Summe. -/
example : durchrechnungEingehalten [23, 49] = false := by decide
example : durchrechnungEingehalten [24, 48] = true := by decide

example : achtStundenGrenzeEingehalten 480 = true := by decide
example : achtStundenGrenzeEingehalten 481 = false := by decide

example : beschaeftigungInRuhezeit true true false = .nein := by decide
example : beschaeftigungInRuhezeit false true false = .offen := by decide
example : beschaeftigungInRuhezeit false false false = .nein := by decide
example : beschaeftigungAnderer false false = .nein := by decide
example : beschaeftigungAnderer true false = .offen := by decide

/-- Eine Beschäftigung in der Wochenruhe ist nie ein sicheres `ja`: ohne Grund `nein`, mit Grund `offen`. -/
theorem beschaeftigungInRuhezeit_nie_ja (z e p : Bool) : beschaeftigungInRuhezeit z e p ≠ .ja := by
  unfold beschaeftigungInRuhezeit
  cases z <;> cases e <;> cases p <;> simp

end AustrianLawLean.TAG.Ruhezeit
