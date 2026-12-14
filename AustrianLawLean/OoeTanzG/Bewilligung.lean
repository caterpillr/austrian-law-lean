/-!
# Oö. Tanzschulgesetz 2010: Vertrauenswürdigkeit, fachliche Eignung, Untersagung, Nachfolge (§§ 3, 4, 7, 10)

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 20000606, Fassung vom 14. Dezember 2026
(LGBl. Nr. 30/2010 in der Fassung LGBl. Nr. 59/2024). Die zitierten Bestimmungen stammen aus dieser
Fassung; § 2 mit Anmerkung LGBl. Nr. 59/2024, § 4 mit Anmerkung LGBl. Nr. 59/2024.

Zitate (Dokumentnummern `LOO…`):
* **§ 4 Abs 1** (`LOO40025129`, Auszug): „Personen, die wegen einer Tat vorbestraft sind, die sie aus
  Gewinnsucht begangen haben oder mit der sie die Sittlichkeit verletzt haben, sind von der Erteilung
  von Tanzunterricht jedenfalls ausgeschlossen, solang wie diese Verurteilungen in der beschränkten
  Auskunft gemäß § 6 Tilgungsgesetz 1972 ersichtlich sind.“
* **§ 3 Abs 1** (`LOO40017968`, Auszug): „Der Nachweis der fachlichen Eignung ist durch die Vorlage von
  Zeugnissen über eine mindestens dreijährige berufsmäßige Verwendung an einer erwerbsmäßig betriebenen
  Tanzschule … zu erbringen.“
* **§ 7 Abs 1** (`LOO40013397`): „Bei Vorliegen einer gemäß § 2 vollständigen Anzeige ist die oder der
  Anzeigende berechtigt, Tanzunterricht in der angezeigten Form zu erteilen.“
* **§ 7 Abs 2** (`LOO40013397`, Auszug): „Bei Zweifeln über die Erfüllung der in den §§ 3 bis 6 genannten
  Voraussetzungen hat die Landesregierung Überprüfungen durchzuführen und im Fall der Nichterfüllung die
  Erteilung von Tanzunterricht mit Bescheid zu untersagen.“
* **§ 10 Abs 1** (`LOO40010425`, Auszug): „… durch die erbberechtigten minderjährigen Nachkommen bis zur
  erreichten Großjährigkeit auf Grund einer innerhalb von zwei Monaten bei der Landesregierung zu
  erstattenden Anzeige weiter ausgeübt werden, wenn gleichzeitig eine Stellvertreterin bzw. ein
  Stellvertreter gemäß § 9 Abs. 2 bestellt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur --suchworte "Tanzschule" --gericht Vwgh` (9 Treffer, davon 4 gezeigt; die
gezeigten betreffen andere Gesetze; die übrigen 5 wurden nicht geprüft). Keine Entscheidung zu § 3, § 4
oder § 7 des Oö. Tanzschulgesetzes 2010 in den gezeigten Treffern. Keine Abfrage des LVwG Oberösterreich. Die Modelle sind aus dem Wortlaut gebildet.

## Befunde

* **Berechtigung mit Vorbehalt (`berechtigt`):** Eine vollständige Anzeige berechtigt zum Unterricht.
  Die Landesregierung untersagt nach § 7 Abs 2 nur, wenn sie nach Überprüfung die Nichterfüllung
  feststellt; bloße Zweifel genügen nicht. Das Gesetz setzt für die Untersagung keine Frist, anders als
  das Wiener Tanzschulgesetz (§ 2 Abs 1, ein Monat). Das Modell hat keine Zeitachse: dass keine Frist
  gilt, ist der Wortlaut, und `untersagung_wirkt_spaet` zeigt nur den Einzelfall.
* **Vertrauenswürdigkeit nur über die beschränkte Auskunft (`ausgeschlossen`):** Gewinnsucht- oder
  Sittlichkeitsdelikte schließen aus, solange die Verurteilung in der beschränkten Auskunft steht.
  Dieselbe Tat ohne Gewinnsucht und ohne Sittlichkeitsbezug schließt nach § 4 Abs 1 Satz 1 nicht aus
  (`andere_tat_kein_ausschluss`). Steht die Verurteilung nicht mehr in der beschränkten Auskunft, schließt
  auch die Gewinnsuchtstat nicht aus (`nicht_in_auskunft_kein_ausschluss`); Tilgung und Auskunft sind
  nicht dasselbe (§ 6 Tilgungsgesetz 1972 ist nicht modelliert).
* **Zwei Monate für die Anzeige nach dem Tod (`nachfolge_zweimonatsfrist`):** Die Grenze liegt beidseitig:
  zwei Monate genügen, drei Monate nicht mehr.
* **Dreijährige Verwendung (`verwendung_drei_jahre`):** Mit drei Jahren ist der Nachweis nach § 3 Abs 1
  erbracht, mit zwei nicht. Die Nachsicht nach § 3 Abs 2 ist nicht modelliert.

**Annahmen und Lesarten:**
* *Lesart (Monate):* „innerhalb von zwei Monaten“ ist als Kalendermonate ohne Tagesgenauigkeit
  gelesen; die Fristberechnung nach dem AVG ist nicht modelliert.
* *Tatsachen als Eingabe:* Gewinnsucht, Sittlichkeitsbezug und Eintrag in der beschränkten Auskunft
  sind Eingaben. Die Prüfung der Auskunft nach § 4 Abs 2 (Datenverarbeitung) ist nicht modelliert.

## Nicht modelliert

* § 1 Abs 3 (Formen des Unterrichts), § 2 Z 1 bis 3 (Dokumente bei der Anzeige, Bescheinigungen aus dem
  Ausland), § 3 Abs 2 (Nachsicht), § 4 Abs 1 Satz 2 (Missbrauch des Betriebs zum verbotenen Spiel usw.),
  § 5 (Anerkennung nach dem Oö. BAG), § 6 (Räumlichkeiten, Verordnung), § 7 Abs 3 (Anhörung der
  Gemeinde), § 8 (juristische Personen, Vereine), § 9 (Leitung, Stellvertretung), § 10 Abs 2 (Mehrere
  Berechtigte), § 11 (Vorschriften, Verordnung), § 12 (Überwachung), § 13 (Strafen, Höhe in Euro: 220
  Euro nach Abs 2), § 14 (Übergangsbestimmungen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OoeTanzG.Bewilligung

/-- Berechtigung nach § 7 Abs 1 und 2: Eine vollständige Anzeige berechtigt, bis die Landesregierung
    die Erteilung mit Bescheid untersagt. Die Untersagung kennt keine Frist. `untersagt` ist eine
    Tatsache (ein Bescheid liegt vor), keine Voreinstellung. -/
def berechtigt (vollstaendig untersagt : Bool) : Bool := vollstaendig && !untersagt

/-- Tatsachen einer Vorstrafe für § 4 Abs 1. -/
structure Tat where
  /-- Die Tat wurde aus Gewinnsucht begangen. -/
  gewinnsucht : Bool
  /-- Die Tat verletzt die Sittlichkeit. -/
  sittlichkeit : Bool
  deriving Repr

/-- § 4 Abs 1 Satz 1: Ausgeschlossen ist, wer wegen einer Tat aus Gewinnsucht oder mit Verletzung der
    Sittlichkeit vorbestraft ist, solange die Verurteilung in der beschränkten Auskunft steht. -/
def ausgeschlossen (t : Tat) (inBeschraenkterAuskunft : Bool) : Bool :=
  (t.gewinnsucht || t.sittlichkeit) && inBeschraenkterAuskunft

/-- § 10 Abs 1: Anzeige nach dem Tod innerhalb von zwei Monaten (Lesart: Kalendermonate). -/
def nachfolgeAnzeigeRechtzeitig (monate : Nat) : Bool := decide (monate ≤ 2)

/-- § 3 Abs 1: mindestens drei Jahre berufsmäßige Verwendung an einer Tanzschule. -/
def verwendungAusreichend (jahre : Nat) : Bool := decide (3 ≤ jahre)

/-! ## Beispiele und Sätze -/

/-- Befund: Eine vollständige Anzeige berechtigt, solange keine Untersagung ergangen ist. -/
theorem vollstaendig_ohne_untersagung : berechtigt true false = true := by decide

/-- Befund: Ist untersagt, ist nicht berechtigt (Einzelfall; das Modell hat keine Zeitachse). -/
theorem untersagung_wirkt_spaet : berechtigt true true = false := by decide

/-- Befund (allgemein): Ohne vollständige Anzeige ist niemand berechtigt, unabhängig von einer Untersagung. -/
theorem unvollstaendig_nie_berechtigt (u : Bool) : berechtigt false u = false := by
  cases u <;> rfl

/-- Befund: Gewinnsuchtdelikt, solange es in der beschränkten Auskunft steht, schließt aus. -/
theorem gewinnsucht_ausschluss :
    ausgeschlossen { gewinnsucht := true, sittlichkeit := false } true = true := by decide

/-- Befund: Sittlichkeitsdelikt, solange es in der beschränkten Auskunft steht, schließt aus. -/
theorem sittlichkeit_ausschluss :
    ausgeschlossen { gewinnsucht := false, sittlichkeit := true } true = true := by decide

/-- Befund: Eine andere Tat (weder Gewinnsucht noch Sittlichkeit) schließt nicht aus, auch wenn sie
    in der Auskunft steht. -/
theorem andere_tat_kein_ausschluss :
    ausgeschlossen { gewinnsucht := false, sittlichkeit := false } true = false := by decide

/-- Befund: Steht die Verurteilung nicht mehr in der beschränkten Auskunft, schließt auch die
    Gewinnsuchtstat nicht aus. -/
theorem nicht_in_auskunft_kein_ausschluss :
    ausgeschlossen { gewinnsucht := true, sittlichkeit := true } false = false := by decide

/-- Befund: Zwei Monate genügen für die Anzeige nach dem Tod, drei Monate nicht mehr. -/
theorem nachfolge_zweimonatsfrist : nachfolgeAnzeigeRechtzeitig 2 = true := by decide

theorem nachfolge_drei_monate_zu_spaet : nachfolgeAnzeigeRechtzeitig 3 = false := by decide

/-- Befund: Drei Jahre Verwendung genügen, zwei nicht. -/
theorem verwendung_drei_jahre : verwendungAusreichend 3 = true := by decide

theorem verwendung_zwei_jahre : verwendungAusreichend 2 = false := by decide

end AustrianLawLean.OoeTanzG.Bewilligung
