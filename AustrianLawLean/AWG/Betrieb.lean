import AustrianLawLean.Grundlagen.Datum

/-!
# Abfallwirtschaftsgesetz 2002: Abfallwirtschaftskonzept und Abfallbeauftragter im Betrieb (§§ 10 und 11 AWG 2002)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Abfallwirtschaftsgesetz 2002 (AWG 2002, Gesetzesnummer 20002086) § 10 (`NOR40126483`) und § 11 (`NOR40239307`). Beide Bestimmungen lauten in der Fassung vom
1. Jänner 2031 (Abfrage mit `--datum 2031-01-01`) gleich; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 10 Abs 1 Satz 1 AWG:** „Für Anlagen, bei deren Betrieb Abfälle anfallen und in denen mehr als 20 Arbeitnehmer beschäftigt sind, ist ein Abfallwirtschaftskonzept zu erstellen.“
* **§ 10 Abs 2 AWG:** „Das Abfallwirtschaftskonzept hat innerhalb von zwölf Monaten nach Aufnahme des Betriebs oder nach Aufnahme des 21sten Arbeitnehmers vorzuliegen.“
* **§ 10 Abs 5 Satz 1 AWG:** „Das Abfallwirtschaftskonzept ist bei einer wesentlichen abfallrelevanten Änderung der Anlage, jedoch mindestens alle sieben Jahre fortzuschreiben.“
* **§ 11 Abs 1 Satz 1 AWG:** „In Betrieben mit mehr als 100 Arbeitnehmern ist ein fachlich qualifizierter Abfallbeauftragter zu bestellen.“
* **§ 11 Abs 4 Satz 1 AWG:** „Durch die Bestellung eines Abfallbeauftragten wird die Verantwortlichkeit des Betriebsinhabers für die Einhaltung der abfallrechtlichen Vorschriften und darauf beruhender Bescheide nicht berührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "AWG 2002 §10" --gericht Vwgh --text`: keine Entscheidung, die die Schwellen (20 und 100 Arbeitnehmer) oder die Fristen betrifft (Zählweise der Arbeitnehmer, etwa Teilzeit oder Leiharbeit, wurde nicht gefunden). Keine Rechtsprechung zu § 11 gelesen.

## Befunde

* **Die Schwellen liegen bei „mehr als 20“ und „mehr als 100“ (`schwelle_awk`, `schwelle_beauftragter`).** Mit genau 20 Arbeitnehmern gibt es kein Abfallwirtschaftskonzept, mit 21 schon; mit genau 100 keinen Abfallbeauftragten, mit 101 schon. Der Beauftragte ersetzt nicht die Verantwortung des Betriebsinhabers (Abs 4).
* **Das Konzept muss zwölf Monate nach Betriebsaufnahme oder nach Aufnahme des 21. Arbeitnehmers vorliegen (`konzept_spaetestens`)**; die Fortschreibung spätestens sieben Jahre nach der letzten Fassung (`fortschreibung_spaetestens`, Lesart: Beginn mit Vorliegen der letzten Fassung).
* **Wer mehr als 100 Arbeitnehmer hat, hat auch mehr als 20 (`beauftragter_impliziert_awk_schwelle`)**; die Anlage muss aber Abfälle verursachen (Eingabe), die Pflicht zum Abfallbeauftragten hängt dagegen nur an der Zahl.

**Annahmen (Lesart):** (1) „Arbeitnehmer“ wird als Kopfzahl der beschäftigten Arbeitnehmer eingegeben; das Gesetz sagt nichts zu Teilzeit, Leiharbeit oder Stichtag. (2) Die Frist des Abs 2 rechnet das Modell nach Monaten ab dem Tag der Betriebsaufnahme oder der Aufnahme des 21. Arbeitnehmers
(`Grundlagen.Datum.plusMonate`, ohne Verschiebung auf einen Werktag; das Gesetz ordnet keine Fristenregel an). Welcher der beiden Zeitpunkte maßgeblich ist, wenn der Betrieb gleich mit mehr als 20 Arbeitnehmern beginnt, ist der Betriebsbeginn; wächst er später, der Tag der Aufnahme des 21. Arbeitnehmers (Lesart des „oder“).
(3) Die „mindestens alle sieben Jahre“ beginnen mit dem Vorliegen der letzten Fassung; der Wortlaut nennt keinen Beginn. (4) Ob die Anlage Abfälle verursacht, ist Eingabe.

## Nicht modelliert

* Der Inhalt des Konzepts (Abs 3), die Verbesserung auf Verlangen der Behörde (Abs 4), EMAS-Umwelterklärung als Konzept (Abs 1 Satz 3, Abs 5 Satz 2), Konzepte im Rahmen einer Genehmigung (Abs 6), gemeinsames Konzept mehrerer Rechtspersonen (Abs 1 Satz 2);
  die Aufgaben des Abfallbeauftragten (§ 11 Abs 3), die Meldung der Bestellung (Abs 2) und die fachliche Qualifikation. Die Strafe für ein fehlendes Konzept und einen fehlenden Beauftragten steht in `AWG.Strafen` (Tatbestände `awkFehlt`, `beauftragterFehlt`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AWG.Betrieb

open AustrianLawLean.Grundlagen

/-- § 10 Abs 1 Satz 1 AWG: Ein Abfallwirtschaftskonzept ist zu erstellen, wenn bei dem Betrieb der Anlage Abfälle anfallen und mehr als 20 Arbeitnehmer beschäftigt sind. -/
def awkPflicht (arbeitnehmer : Nat) (abfaelleFallenAn : Bool) : Bool :=
  abfaelleFallenAn && decide (20 < arbeitnehmer)

/-- § 11 Abs 1 Satz 1 AWG: Ein Abfallbeauftragter ist zu bestellen, wenn der Betrieb mehr als 100 Arbeitnehmer hat. -/
def beauftragterPflicht (arbeitnehmer : Nat) : Bool := decide (100 < arbeitnehmer)

/-- § 10 Abs 2 AWG: Das Konzept muss zwölf Monate nach Aufnahme des Betriebs oder nach Aufnahme des 21. Arbeitnehmers vorliegen (Lesart: der spätere der beiden Zeitpunkte, an dem die Pflicht entsteht, ist der Auslöser;
    der Aufrufer gibt den Auslösetag an). -/
def konzeptSpaetestens (ausloeser : Datum) : Datum := Datum.plusMonate ausloeser 12

/-- § 10 Abs 5 Satz 1 AWG: Mindestens alle sieben Jahre ist das Konzept fortzuschreiben (Lesart: sieben Jahre nach dem Vorliegen der letzten Fassung). Bei einer wesentlichen abfallrelevanten Änderung früher. -/
def fortschreibungSpaetestens (letzteFassung : Datum) : Datum := Datum.plusJahre letzteFassung 7

/-- Genau 20 Arbeitnehmer: kein Konzept; 21: Konzept (bei Abfällen). Genau 100: kein Beauftragter; 101: Beauftragter. -/
theorem schwelle_awk :
    awkPflicht 20 true = false ∧ awkPflicht 21 true = true ∧ awkPflicht 21 false = false := by
  decide

/-- Die Schwelle des Abfallbeauftragten. -/
theorem schwelle_beauftragter : beauftragterPflicht 100 = false ∧ beauftragterPflicht 101 = true := by
  decide

/-- Wer mehr als 100 Arbeitnehmer hat, überschreitet auch die Schwelle von 20; ob ein Konzept zu erstellen ist, hängt außerdem davon ab, dass bei dem Betrieb Abfälle anfallen. -/
theorem beauftragter_impliziert_awk_schwelle (n : Nat) (h : beauftragterPflicht n = true) (abf : Bool) (ha : abf = true) :
    awkPflicht n abf = true := by
  have h1 : 100 < n := of_decide_eq_true h
  simp [awkPflicht, ha]
  omega

/-- Die Pflicht zum Konzept wächst mit der Zahl der Arbeitnehmer: Wer bei weniger Arbeitnehmern ein Konzept braucht, braucht es auch bei mehr. -/
theorem awk_monoton (a b : Nat) (h : a ≤ b) (abf : Bool) (hp : awkPflicht a abf = true) : awkPflicht b abf = true := by
  simp only [awkPflicht, Bool.and_eq_true, decide_eq_true_eq] at hp ⊢
  obtain ⟨h1, h2⟩ := hp
  exact ⟨h1, by omega⟩

/-- Beispiele: Betriebsaufnahme am 15. Jänner 2027: Konzept spätestens am 15. Jänner 2028; der 21. Arbeitnehmer am 31. Jänner 2027 (Klemmen des Tages, 31. Jänner 2028 existiert): 31. Jänner 2028; Aufnahme am 29. Februar 2028:
    28. Februar 2029. Fortschreibung: letzte Fassung 1. März 2027, spätestens am 1. März 2034. -/
theorem konzept_spaetestens :
    konzeptSpaetestens ⟨2027, 1, 15⟩ = ⟨2028, 1, 15⟩ ∧ konzeptSpaetestens ⟨2027, 1, 31⟩ = ⟨2028, 1, 31⟩ ∧
    konzeptSpaetestens ⟨2028, 2, 29⟩ = ⟨2029, 2, 28⟩ := by
  decide +kernel

/-- Die Fortschreibung nach sieben Jahren. -/
theorem fortschreibung_spaetestens : fortschreibungSpaetestens ⟨2027, 3, 1⟩ = ⟨2034, 3, 1⟩ := by
  decide +kernel

end AustrianLawLean.AWG.Betrieb
