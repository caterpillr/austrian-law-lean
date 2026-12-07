import AustrianLawLean.GebG.Mietvertrag

/-!
# Praxisfall 12: Gebühr für einen Mietvertrag mit 25 Jahren Kündigungsverzicht, bemessen vom 21-fachen Jahreswert

Der VwGH bemisst die Bestandvertragsgebühr bei 25 Jahren bestimmter und danach unbestimmter Vertragsdauer vom 18-fachen plus dem 3-fachen Jahreswert; das Modell rechnet auf den Cent die selbst berechnete Gebühr von 441.408,92 Euro aus. Die Rechtsfrage war zuvor nicht ausdrücklich entschieden (Randzahl 13) und im Schrifttum nicht einheitlich (Randzahl 14); die Linie ist neu und stützt sich auf zwei gleichlautende Erkenntnisse vom 15. 12. 2025 und den Beschluss Ra 2022/16/0042 vom 29. 8. 2024.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VwGH Ro 2025/16/0004, 15. 12. 2025 (Erkenntnis; der Revision des Finanzamts wird Folge gegeben)
* **ECLI:** ECLI:AT:VWGH:2025:RO2025160004.J00
* **RIS-Dokumentnummer:** JWT_2025160004_20251215J00
* **Angewandte Rechtssätze:** Ro 2025/16/0004, RS 5 (`ECLI:AT:VWGH:2025:RO2025160004.J05`), gleichlautend Ro 2025/16/0003, 15. 12. 2025 (`…J01`), mit Verweis auf VwGH 29. 8. 2024, Ra 2022/16/0042; und RS 9 (`ECLI:AT:VWGH:2025:RO2025160004.J09`). Wortlaut RS 5: „Damit besteht im Fall einer Kombination der bestimmten Vertragsdauer von mehr als 18 Jahren mit einer daran anschließenden unbestimmten Vertragsdauer im 18-fachen des Jahreswertes insgesamt keine Höchstbemessungsgrundlage der von beiden Komponenten zu berechnenden Bestandvertragsgebühr.“ Wortlaut RS 9: „Auf unbestimmte Zeit abgeschlossene Bestandverträge, bei denen aber zunächst für eine bestimmte Zeit ein beiderseitiger Kündigungsverzicht vereinbart wurde, sind für die Zeit des Kündigungsverzichtes als Verträge mit bestimmter Dauer und für anschließende unbestimmte Zeit als solche von unbestimmter Vertragsdauer zu vergebühren“.
* **Gefestigtheit:** Der Rechtssatz RS 5 steht in zwei Erkenntnissen desselben Tages (Ro 2025/16/0003 und 0004); der VwGH nennt als weitere Stütze nur den Beschluss Ra 2022/16/0042 („vgl. auch“). Eine abweichende Entscheidung ist im RIS nicht zu finden, aber die Linie ist erst wenige Monate alt (AGENTS.md 4.12: nur gefestigte Rechtsprechung); der Fall ist deshalb ein Test mit diesem Vorbehalt. RS 9 (Kündigungsverzicht als bestimmte Dauer) geht dagegen auf das Erkenntnis des verstärkten Senats VwSlg 3.190/F (1964) zurück (Randzahl 33).
* **Tragende Stelle (RIS-Volltext, Randzahl 40):** „Die Bestandvertragsgebühr für den Mietvertrag vom 29. Februar 2016 war daher anhand der Jahresentgelte, die während der bestimmten Dauer des Vertragsverhältnisses zu entrichten sind, höchstens jedoch mit dem 18-fachen Jahreswert, vermehrt um das dreifache Jahresentgelt für die unbestimmte Dauer, somit im Revisionsfall vom 21-fachen Jahreswert, zu bemessen.“

## Sachverhalt

Am 29. Februar 2016 schloss die vermietende GmbH (Mitbeteiligte) mit der Stadt Wien als Mieterin einen Mietvertrag über eine Ganztagsvolksschule. Der Vertrag wurde auf unbestimmte Zeit abgeschlossen; beide Teile können unter Einhaltung einer zwölfmonatigen Kündigungsfrist kündigen, die Vermieterin nur aus wichtigem Grund. Die Mieterin verzichtet für die Vertragsdauer von 25 Jahren ab Beginn des Bestandverhältnisses auf ihr Kündigungsrecht. Das monatliche Entgelt einschließlich Nebenkosten beträgt 175.162,27 Euro (unstrittig), das Jahresentgelt also 2.101.947,24 Euro. Die Vermieterin berechnete die Gebühr am 14. Dezember 2020 selbst mit 441.408,92 Euro (21-facher Jahreswert); das Finanzamt hielt das für richtig, das Bundesfinanzgericht hob den Bescheid auf, weil es nur den 18-fachen Jahreswert für zulässig hielt.

## Wertungen des Gerichts

* Die Vertragsdauer ist für 25 Jahre (300 Monate) als bestimmt und danach als unbestimmt zu vergebühren (Randzahl 11, unstrittig; RS 9). Im Modell: `Dauer.bestimmtDannUnbestimmt 300`.
* Es handelt sich um einen Bestandvertrag nach § 33 TP 5 Abs 1 GebG von der Art „sonstig“ mit dem Satz von 1 vH, keine Wohnräume (Randzahl 10, unstrittig). Im Modell: `Vertragsart.sonstig`.

## Ergebnis

Spruch: Der Revision wird Folge gegeben; die Beschwerde gegen die Abweisung der bescheidmäßigen Festsetzung wird als unbegründet abgewiesen, weil sich die Selbstberechnung (441.408,92 Euro) als richtig erweist (Randzahl 43). Modell: Die Bemessungsgrundlage ist 252 Monatsentgelte, also 44.140.892,04 Euro, die Gebühr 441.408,92 Euro: genau die Zahlen der Entscheidung (Randzahlen 1 und 12). Übereinstimmung. Gegenstück: Mit dem 18-fachen Jahreswert als Gesamtdeckel (die vom Bundesfinanzgericht vertretene Rechnung, Wert 37.835.050,32 Euro) käme das Modell auf 378.350,50 Euro; so rechnet es bei rein bestimmter Dauer, nicht bei der Kombination.

## Verwendete Module

* `AustrianLawLean.GebG.Mietvertrag`: `Vertragsart`, `Dauer`, `wert`, `gebuehr`, `Ergebnis`

## Nicht nachgerechnet

* Die Selbstberechnung und Festsetzung nach § 201 BAO (Randzahlen 41 bis 43), die Fälligkeit und die Frage, wie das Entgelt aus Miete und Nebenkosten besteht.
* Die Einordnung des Vertrags als solcher mit Kündigungsverzicht und die Bewertung nach dem Bewertungsgesetz, die das Gericht für unanwendbar hält (Randzahlen 36 bis 38).
* Die vorangehende Verwaltungspraxis und die Rechtsansicht des Bundesfinanzgerichts, die der VwGH verwirft (Randzahlen 12 und 13).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.BestandvertragGebuehr

open AustrianLawLean.GebG.Mietvertrag

/-- Das monatliche Entgelt einschließlich Nebenkosten in Cent: 175.162,27 Euro. -/
def monatsentgeltCent : Nat := 17516227

/-- Die Dauer: 25 Jahre Kündigungsverzicht (300 Monate), danach unbestimmte Zeit. -/
def dauer : Dauer := Dauer.bestimmtDannUnbestimmt 300

/-- **Frage:** Ein Mietvertrag auf unbestimmte Zeit mit 25 Jahren Kündigungsverzicht des Mieters, Monatsentgelt 175.162,27 Euro. Beträgt die Gebühr nach § 33 TP 5 GebG 441.408,92 Euro, bemessen vom 21-fachen Jahreswert von 44.140.892,04 Euro? **Antwort:** Ja, 441.408,92 Euro (44.140.892 Cent) vom 21-fachen Jahreswert, das sind 44.140.892,04 Euro (so die Bemessung des VwGH in Ro 2025/16/0004, Randzahl 40; das Modell kommt auf dieselben Zahlen). -/
theorem gebuehr_wie_entschieden :
    wert dauer monatsentgeltCent 0 = 4414089204 ∧
    gebuehr Vertragsart.sonstig dauer monatsentgeltCent 0 = Ergebnis.gebuehr 44140892 := by
  decide

/-- **Frage:** Was käme heraus, wenn man die Kombination wie einen Vertrag mit bestimmter Dauer von 300 Monaten behandelte (18-facher Jahreswert als Gesamtdeckel)? **Antwort:** Nein, das wäre nicht die entschiedene Rechnung: Das Modell ergäbe 37.835.050,32 Euro Wert und 378.350,50 Euro Gebühr, also weniger; die Entscheidung verwirft diese Rechnung für die Kombination (Gegenstück). -/
theorem gebuehr_gegenstueck :
    wert (Dauer.bestimmt 300) monatsentgeltCent 0 = 3783505032 ∧
    gebuehr Vertragsart.sonstig (Dauer.bestimmt 300) monatsentgeltCent 0 = Ergebnis.gebuehr 37835050 := by
  decide

end AustrianLawLean.Praxisfaelle.BestandvertragGebuehr
