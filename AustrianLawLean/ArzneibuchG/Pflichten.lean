import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneibuchgesetz 2012: Qualitäts- und Identitätsprüfungen, Aufzeichnungen, Strafe (§§ 5, 7 Arzneibuchgesetz 2012)

Fassung: Arzneibuchgesetz 2012, Gesetzesnummer 20007828, geltende Fassung am 31. Dezember 2026 (RIS): § 5 (`NOR40256715`), § 7 (`NOR40256717`).

Zitate (Wortlaut der Fassung):
* **§ 5 Abs 2:** „Die Verpflichtung gemäß Abs. 1 besteht nicht, wenn bereits entsprechende Prüfzertifikate über die Durchführung der im Arzneibuch vorgesehenen
  Qualitätsprüfungen vorliegen.“
* **§ 5 Abs 3:** „Wer Arzneimittel oder Tierarzneimittel an Letztverbraucher/innen abgibt, hat die im Arzneibuch vorgesehenen Identitätsprüfungen durchzuführen.“
  „Bei der Abgabe von Arzneispezialitäten und Veterinärarzneispezialitäten sind solche Identitätsprüfungen nicht erforderlich.“
* **§ 5 Abs 4 (Schlussteil):** „Die Aufzeichnungen sind mindestens fünf Jahre gerechnet von der letzten datierten Unterschrift aufzubewahren.“
* **§ 7 Abs 1:** „…ist mit einer Geldstrafe bis zu 3 600 Euro, im Wiederholungsfall mit einer Geldstrafe bis zu 7 200 Euro zu bestrafen.“ **§ 7 Abs 2:** „Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Annahmen (Lesart)

* **Verpflichtung nach § 5 Abs 1:** Wer Arzneimittel oder die Behältnisse herstellt oder prüft, ist verpflichtet (Eingabe `herstellt`). Die Wahlmöglichkeit des
  Abs 1 (selbst prüfen oder Betriebe mit Bewilligung, EWR-Behörde oder Apotheke beauftragen) schränkt die Pflicht nicht ein und ist nicht modelliert.
* **Aufbewahrung:** „fünf Jahre gerechnet von der letzten datierten Unterschrift“ wird als Jahrestag gezählt (`Datum.plusJahre`, der 29. Februar wird zum 28. Februar).
  Es ist keine Handlungsfrist, deshalb keine Verschiebung an freien Tagen (Lesart).
* **Strafrahmen:** Die Höchstbeträge nennt das Modell für Ersttat und Wiederholung; die Eingabe `wiederholung` ist eine Wertung. Ob die Tat gerichtlich strafbar ist,
  ist nicht gerechnet: Die Verwaltungsübertretung entfällt dann (wie in § 7 Abs 1 Eingangssatz).

## Rechtsprechung

Keine Entscheidung zum Arzneibuchgesetz 2012 gefunden: die Suche nach dem Titel ergab keinen Rechtssatz.

## Befunde

* **Ein Prüfzertifikat befreit von der Prüfpflicht, wer nicht herstellt oder prüft, hat ohnehin keine Pflicht (`zertifikat_befreit`, `kein_herstellen_keine_pflicht`):** Liegt ein Zertifikat vor, ist
  die Pflicht ausgeschlossen (`nein`), auch wenn der Betrieb herstellt. Herstellt und prüft der Betrieb nicht (`herstellt` heißt: herstellt oder prüft), besteht keine Pflicht, ob es ein Zertifikat gibt oder nicht.
* **Identitätsprüfung nur bei Arzneimitteln, die keine Spezialitäten sind (`identitaetspruefungFaellig`, `identitaet_spezialitaet`):** Die Abgabe einer Arzneispezialität
  an Letztverbraucher löst die Pflicht nicht aus. Die Pflicht besteht dagegen auch dann, wenn das Arzneibuch keine Angaben zur Identität enthält (§ 5 Abs 3 Satz 2).
* **Die Aufbewahrung richtet sich nach der letzten Unterschrift (`aufbewahrungBis`, Beispiel):** Das Modell kennt nur die letzte datierte Unterschrift; eine frühere bleibt unberücksichtigt.

## Nicht modelliert

* § 1 (Begriff Arzneibuch), § 2 (Verbindlicherklärung durch Verordnung: Europäisches Arzneibuch, Amtliche Österreichische Ausgabe; Österreichisches Arzneibuch), § 3 (AGES),
  § 4 (Herstellung und Prüfung nach dem Arzneibuch und dem Stand der Wissenschaft), § 6 (Arzneibuchkommission) und § 8 Abs 1 und 3 (Verweise, Inkrafttreten).
  Ob eine Monographie des Arzneibuchs eine Regel verlangt, ist nicht geprüft.
* Die Aufzeichnungsinhalte des § 5 Abs 4 Z 1 bis 8 und die Frage, ob sie elektronisch genügen.
* Die Strafe der einzelnen Tatbestände (§ 7 Abs 1 Z 1 bis 4 je nach Verstoß); das Modell kennt die Tatbestände nicht.
* Der Versuch (§ 7 Abs 2).
* Die frühere Fassung (vor 1. Jänner 2024).

## Geltungsbeginn

Die Regeln gelten in der Fassung des RIS. Nach § 8 Abs 3 gilt die Fassung von BGBl. I Nr. 186/2023 ab 1. Jänner 2024 für § 1 Abs 1, § 2, § 4 Abs 1 und 3, § 5 Abs 1, 3 und Abs 4 Z 2,
§ 6, § 7 Abs 1 Z 1 und 3 sowie § 9. Nicht genannt sind § 5 Abs 2, § 5 Abs 4 (Schlussteil: Aufbewahrung), § 7 Abs 1 Eingangssatz und Z 2 und 4: Ob sie seit 2012 unverändert
sind, ist nicht verglichen. `inGeltung` zeigt den Tag; die Ergebnisfunktionen rufen es nicht auf, Sachverhalte vor 2024 sind nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 7 Arzneibuchgesetz 2012 (Prüfpflicht mit Zertifikat, Identitätsprüfung ohne Spezialitäten, Aufbewahrung fünf Jahre, Strafe 3 600 und 7 200 Euro) | `zertifikat_befreit`, `identitaet_spezialitaet`, `aufbewahrung_beispiele`, `hoechstbetrag_beispiele`

namespace AustrianLawLean.ArzneibuchG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Der Tag, ab dem die Regeln dieses Moduls in der geprüften Fassung gelten (1. Jänner 2024). -/
def geltungsbeginn : Datum := ⟨2024, 1, 1⟩

/-- `ja` ab dem Geltungsbeginn. Davor kennt das Modell die frühere Fassung nicht und gibt `offen`, nie ein Ergebnis aus der neuen Fassung. -/
def inGeltung (tag : Datum) : Wertung :=
  if Datum.le geltungsbeginn tag then ja else offen

/-- Die Pflicht zu den Qualitätsprüfungen nach § 5 Abs 1 und 2: Sie besteht, wenn der Betrieb herstellt oder prüft (`herstellt`) und kein Prüfzertifikat vorliegt
    (`zertifikat`). Beides ist notwendig, daher `und`. -/
def qualitaetspruefungPflicht (herstellt zertifikat : Wertung) : Wertung :=
  und (nicht zertifikat) herstellt

/-- Die Identitätsprüfung nach § 5 Abs 3: Sie ist fällig bei der Abgabe an Letztverbraucher, außer bei Arzneispezialitäten. Alle drei Angaben sind Tatsachen. -/
def identitaetspruefungFaellig (abgabeAnVerbraucher spezialitaet : Bool) : Bool :=
  abgabeAnVerbraucher && !spezialitaet

/-- Die Aufbewahrung nach § 5 Abs 4 (Schlussteil): fünf Jahre von der letzten datierten Unterschrift an, als Jahrestag gezählt (Lesart). Das Datum ist das früheste Ende der Pflicht (‚mindestens‘). -/
def aufbewahrungBis (letzteUnterschrift : Datum) : Datum :=
  Datum.plusJahre letzteUnterschrift 5

/-- Der Höchstbetrag der Geldstrafe in Cent (§ 7 Abs 1): 3 600 Euro, im Wiederholungsfall 7 200 Euro. `none`, wenn die Wiederholung offen ist. -/
def hoechstbetragCent : Wertung → Option Nat
  | .ja => some 720000
  | .nein => some 360000
  | .offen => none

/-- Ausgewiesen: Liegt ein Prüfzertifikat vor, besteht die Pflicht nicht. -/
theorem zertifikat_befreit (h : Wertung) : qualitaetspruefungPflicht h .ja = .nein := by
  cases h <;> decide

/-- Ausgewiesen: Wer nicht herstellt oder prüft, hat die Pflicht nicht. -/
theorem kein_herstellen_keine_pflicht (z : Wertung) : qualitaetspruefungPflicht .nein z = .nein := by
  cases z <;> decide

/-- Beispiele zur Prüfpflicht: ohne Zertifikat und mit Herstellung ja; mit einem unbekannten Zertifikat bleibt es offen, außer die Herstellung ist ausgeschlossen. -/
example : qualitaetspruefungPflicht .ja .nein = .ja ∧ qualitaetspruefungPflicht .ja .offen = .offen ∧
    qualitaetspruefungPflicht .nein .offen = .nein := by
  decide

/-- Beispiele zur Identitätsprüfung: bei einer Arzneispezialität nie, bei einer anderen Arzneiware bei Abgabe an Letztverbraucher. -/
example : identitaetspruefungFaellig true true = false ∧ identitaetspruefungFaellig true false = true ∧
    identitaetspruefungFaellig false false = false := by
  decide

/-- Ausgewiesen: Bei Arzneispezialitäten ist die Identitätsprüfung nicht erforderlich (§ 5 Abs 3 Satz 3). -/
theorem identitaet_spezialitaet (abgabe : Bool) : identitaetspruefungFaellig abgabe true = false := by
  cases abgabe <;> decide

/-- Beispiele zur Aufbewahrung: die übergebene letzte Unterschrift (30. Juni 2027) bestimmt das Ende (30. Juni 2032), Ein Schaltjahrtag wird zum 28. Februar. -/
example : aufbewahrungBis ⟨2027, 6, 30⟩ = ⟨2032, 6, 30⟩ ∧ aufbewahrungBis ⟨2028, 2, 29⟩ = ⟨2033, 2, 28⟩ := by
  decide

/-- Ausgewiesen: Die Verwaltungsstrafe ist beim Wiederholungsfall höher. -/
theorem pflichten_wiederholung_hoeher : (hoechstbetragCent .ja).getD 0 > (hoechstbetragCent .nein).getD 0 := by
  decide

/-- Beispiele zum Höchstbetrag: 3 600 Euro beim ersten Mal, 7 200 Euro bei Wiederholung, nichts bei offener Wiederholung. -/
example : hoechstbetragCent .nein = some 360000 ∧ hoechstbetragCent .ja = some 720000 ∧ hoechstbetragCent .offen = none := by
  decide

example : inGeltung ⟨2023, 12, 31⟩ = .offen ∧ inGeltung ⟨2024, 1, 1⟩ = .ja := by
  decide

end AustrianLawLean.ArzneibuchG.Pflichten
