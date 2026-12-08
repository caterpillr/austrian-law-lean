import AustrianLawLean.BAO.Verwaltungskostenbeitrag

/-!
# Praxisfall 15: Verwaltungskostenbeitrag von 20 000 Euro trotz mangelhaften Auskunftsbescheids

Der VwGH ändert ein Erkenntnis des Bundesfinanzgerichts ab, das den Verwaltungskostenbeitrag für einen Auskunftsbescheid wegen Mängeln des Bescheids von 20 000 Euro auf 500 Euro herabgesetzt hatte: Der Beitrag hängt nicht vom Inhalt oder von der Richtigkeit des Auskunftsbescheids ab, Abs 11 nennt die Ausnahmen abschließend. Das Modell rechnet auf den Cent: Bei 83,197 Millionen Euro Umsatz sind es 20 000 Euro, mit und ohne Mängel des Bescheids; 500 Euro nur in den drei Fällen des Abs 11.

**Vorbehalt:** Die Entscheidung ist vom 2. September 2026 und die einzige zu § 118 Abs 10 und 11 BAO (AGENTS.md 4.12: nur gefestigte Rechtsprechung; der Fall ist deshalb ein Test mit diesem Vorbehalt). Sie folgt dem Wortlaut. Der Antrag stammt aus 2014; das Modell rechnet nach dem heutigen Wortlaut. Weil der Umsatz über jeder in Frage kommenden Schwelle liegt (50 Millionen Euro im aktuellen Wert, 40 Millionen Euro im Grundbetrag), spielt die Fassung keine Rolle.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VwGH Ro 2024/15/0020, 2. 9. 2026 (Erkenntnis; der Amtsrevision wird Folge gegeben, die Beschwerde wird als unbegründet abgewiesen)
* **ECLI:** ECLI:AT:VWGH:2026:RO2024150020.J00
* **RIS-Dokumentnummer:** JWT_2024150020_20260902J00
* **Angewandter Rechtssatz:** Ro 2024/15/0020, RS (`ECLI:AT:VWGH:2026:RO2024150020.J05`). Wortlaut: „Auf die Erlassung und den Inhalt des jeweiligen Auskunftsbescheides kommt es für die Entstehung und die Höhe des Abgabenanspruches nicht an.“
* **Tragende Stelle (RIS-Volltext, Randzahl 16):** „Damit determiniert § 118 Abs. 11 BAO aber auch abschließend, unter welchen Umständen ein von § 118 Abs. 10 abweichender Verwaltungskostenbeitrag zu leisten ist.“

## Sachverhalt

Eine GmbH beantragte am 17. August 2014 einen Auskunftsbescheid zu Verrechnungspreisen mit einer Schwestergesellschaft in Liechtenstein; der Umsatz der letzten zwölf Monate vor dem letzten Abschlussstichtag betrug laut Antrag 83,197 Millionen Euro (Randzahlen 1 und 2). Das Finanzamt erließ den Auskunftsbescheid am 4. Mai 2015 mit einer von der Rechtsansicht der Antragstellerin abweichenden Beurteilung und setzte am selben Tag einen Verwaltungskostenbeitrag von 20 000 Euro fest. Das Bundesfinanzgericht setzte ihn wegen nicht unerheblicher Mängel des Auskunftsbescheids in sinngemäßer Anwendung des Abs 11 auf 500 Euro herab (Randzahl 5). Das Finanzamt erhob Amtsrevision.

## Wertungen des Gerichts

* Der Abgabenanspruch entsteht mit Einlangen des Antrags; auf Erlassung und Inhalt des Auskunftsbescheids kommt es für Entstehung und Höhe nicht an (Randzahl 15). Im Modell: `Erledigung.sachlich` mit dem Merkmal `mitMaengeln`, das den Betrag nicht ändert.
* Abs 11 unterscheidet nur meritorische und nicht-meritorische Bearbeitungen und regelt die Abweichungen abschließend; eine planwidrige Lücke liegt nicht vor (Randzahlen 16 bis 19). Im Modell: die drei Erledigungen des Abs 11 mit 500 Euro, alles andere regulär.
* Inhaltliche Mängel des Auskunftsbescheids sind im Beschwerdeweg gegen diesen geltend zu machen (Randzahl 15 und 20).

## Ergebnis

Spruch: Die Beschwerde wird als unbegründet abgewiesen; der Beitrag bleibt bei 20 000 Euro. Modell: Bei 83,197 Millionen Euro Umsatz (8.319.700.000 Cent) beträgt der Beitrag 20 000 Euro (2.000.000 Cent), mit und ohne Mängel des Bescheids und nach beiden Schwellenpaaren (`beitrag_wie_entschieden`). Übereinstimmung. Gegenstück: Das Bundesfinanzgericht wandte 500 Euro an, den Betrag nach Abs 11, der für einen nicht zurückgewiesenen, sachlich erledigten Antrag nicht vorgesehen ist (`gegenstueck_bfg`).

## Verwendete Module

* `AustrianLawLean.BAO.Verwaltungskostenbeitrag`: `Schwellen`, `SCHWELLEN_GRUND`, `SCHWELLEN_AKTUELL`, `Antragsteller`, `Erledigung`, `verwaltungskostenbeitrag`

## Nicht nachgerechnet

* Die Fassung des § 118 BAO im Jahr 2014 (Beträge und Stufen) und die Schwellenwerte des § 221 UGB im Jahr 2014; die Entscheidung zitiert Abs 10 lit e mit 20 000 Euro.
* Der Verweis auf § 85 Abs 2 BAO in Abs 11 lit b in der damaligen Fassung, die Verrechnungspreisfrage des Auskunftsbescheids und die Festsetzung nach § 198 Abs 1 BAO.
* Ob die Antragstellerin Teil eines Konzerns war (die Entscheidung sagt es nicht; für das Ergebnis unerheblich).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.VerwaltungskostenbeitragMaengel

open AustrianLawLean.BAO.Verwaltungskostenbeitrag

/-- Der Umsatz in Cent: 83,197 Millionen Euro. -/
def umsatzCent : Nat := 8319700000

/-- Die Antragstellerin (Konzernzugehörigkeit nicht festgestellt: Annahme keine). -/
def antragstellerin : List Antragsteller := [⟨umsatzCent, false⟩]

/-- **Frage:** Beträgt der Verwaltungskostenbeitrag bei 83,197 Millionen Euro Umsatz auch dann 20 000 Euro, wenn der Auskunftsbescheid nicht unerhebliche Mängel hat? **Antwort:** Ja, 20 000 Euro (2.000.000 Cent) mit und ohne Mängel und nach beiden Schwellenpaaren (so der VwGH in Ro 2024/15/0020, Randzahlen 15 bis 19; das Modell kommt auf dieselbe Zahl). -/
theorem beitrag_wie_entschieden :
    verwaltungskostenbeitrag SCHWELLEN_AKTUELL (.sachlich true) antragstellerin = 2000000 ∧
    verwaltungskostenbeitrag SCHWELLEN_AKTUELL (.sachlich false) antragstellerin = 2000000 ∧
    verwaltungskostenbeitrag SCHWELLEN_GRUND (.sachlich true) antragstellerin = 2000000 := by
  decide

/-- **Frage:** Wären es 500 Euro, wie das Bundesfinanzgericht in sinngemäßer Anwendung des Abs 11 meinte? **Antwort:** Nein, das ist nicht die entschiedene Rechnung: 500 Euro (50.000 Cent) sieht das Modell nur für Zurückweisung, Zurücknahmeerklärung und Zurücknahme vor Bearbeitung vor; die Entscheidung verwirft die sinngemäße Anwendung. -/
theorem gegenstueck_bfg :
    verwaltungskostenbeitrag SCHWELLEN_AKTUELL .zurueckgewiesen antragstellerin = 50000 ∧
    verwaltungskostenbeitrag SCHWELLEN_AKTUELL (.sachlich true) antragstellerin ≠ 50000 := by
  decide

end AustrianLawLean.Praxisfaelle.VerwaltungskostenbeitragMaengel
