# Gegenprüfung: Jagd- und Fischereiabgaben, Kartenbeträge (Issue #967, Teil Jagd und Fischerei)

Geprüft: die Änderungen an `AustrianLawLean/LandesAbg/JagdFischerei.lean` (Docstring von `Wert.nichtGeregelt`) und
`AustrianLawLean/LandesAbg/JagdFischereiAllaussagen.lean` (Abgleich-Abschnitt, neue Sätze und Beispiele).
Maßstab: gespeicherte RIS-Seiten und Kundmachungen (ohne neue Abfragen), für die steirische Fischerkarte der RIS-Zwischenspeicher.

## Ergebnis

Ein Fund der Klasse 2. Keine Funde der Klassen 1, 3 und 4.

## Klasse 2: Widerspruch zwischen Docstring und Modell

**`stmk_andere_jahre`, letzter Satz des Docstrings.** Behauptet wird: Die Drittstaatenkarte werde für 2028 mit
`geltenderWertNichtGelesen` beantwortet, „für 2027 dagegen mit `nichtGeregelt`“. Das gilt nur für den Grundbetrag.
Für den geltenden Wert greift in `jagdkartenabgabe` vorher der Zweig `.geltend, 2027, _`:

* `jagdkartenabgabe .steiermark 2027 .geltend .jahreskarteDrittstaat = .geltenderWertNichtGelesen` (ausgewertet)
* `jagdkartenabgabe .steiermark 2027 .grundbetrag .jahreskarteDrittstaat = .nichtGeregelt` (ausgewertet)

Der Satz selbst ist richtig (er nimmt 2027 aus). Vorschlag: „für 2027 beim Grundbetrag dagegen mit `nichtGeregelt`“.
Dabei prüfen, ob „eine weitere Grenze des Modells“ so stehen soll: Beim Grundbetrag 2027 entspricht die Antwort dem
Wortlaut, der keine eigene Karte nach Staatsangehörigkeit mehr nennt.

## Geprüft und in Ordnung

* Beträge: Burgenland (Gesetz, Verordnungen 2026 und 2027, Jagd und Fischerei), Niederösterreich (13,08; 35,40 ab 2022;
  37,90 ab 2024; 40,40 ab 2027; 15 Euro Fischerkarte), Steiermark (27,50; 209; 13; 16,50; 41; 38,40; 18,20; 23,10; 57,30;
  Fischerkarte 29 und 40,50; Gastkarte 24 und 33,60).
* Dokumentnummern und Kundmachungen im Abgleich-Abschnitt; Art 2 Z 31 und 33 der LGBl. Nr. 62/2026.
* Geltung: steirische Jagdkarte neu erstmals Jagdjahr ab 1. April 2027 (§ 5 Abs 7), Fischerkarte neu erstmals Kalenderjahr
  2027 (§ 30 Abs 9), Burgenland je Kalenderjahr, § 43 NÖ Jagdverordnung neu ab 1. Jänner 2027; alte steirische Beträge
  laut Anmerkung im RIS seit 1. Jänner 2013.
* Sätze gegen Docstrings: `jagdkarte_nichtGefunden_gdw`, `fischkarte_nichtGefunden_gdw`, `noe_geltend_nach_jahr`,
  `noe_nur_jahreskarte`, `stmk_jagdkarte_2027_hoeher` und die Beispiele. Grenzjahre stimmen.
* Voraussetzungen erfüllbar (etwa Jahr 2025; `k = jahreskarte`).
* Die Datei mit den neuen Sätzen wird von Lean ohne Fehler angenommen; die erzeugte Modultabelle ist aktuell.

## Erledigung

Klasse 2: Docstring von `stmk_andere_jahre` geändert; er unterscheidet für 2027 jetzt Grundbetrag (`nichtGeregelt`) und geltenden Wert
(`geltenderWertNichtGelesen`) und nennt als Grenze des Modells nur noch die Antwort für 2028.

Keine Rechtsauskunft
