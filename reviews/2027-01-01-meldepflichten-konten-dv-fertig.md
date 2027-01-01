# Review: Kontenregister-Durchführungsverordnung (Meldungen, Fristen, Auskünfte), 1. 1. 2027

Geprüfte Dateien: `AustrianLawLean/KontRegDV/Datenuebermittlung.lean`, `AustrianLawLean/KontRegDV/Auskunft.lean`,
`AustrianLawLean/Fragen/Kontenregisterverordnung.lean`, Prüfblatt. Maßstab ist der Text der Verordnung (20009517).
Fragen und Termine wurden vor dem Lesen des Codes selbst beantwortet und gerechnet. Rechtssätze und KontRegG nicht nachgeprüft.

## Befunde

1. **Klasse 1, `Auskunft.information`** (samt Dateikopf „Geltungsbeginn“ und Docstring). Vor dem 5. 10. 2016 ist das Ergebnis
   `nein`, „weil es keine Einsicht gibt“. § 4 Abs 1 nimmt aber gerade die Einsicht der Abgabenbehörden vom Beginn aus:
   „ausgenommen die Einsicht durch die Staatsanwaltschaften und Strafgerichte, die Abgabenbehörden, die Finanzstrafbehörden
   und das Bundesfinanzgericht, erfolgen im Verfahren FinanzOnline … und beginnen mit dem 5. Oktober 2016“. Abs 3 betrifft
   die Einsicht der Abgabenbehörde; die Verordnung nennt dafür keinen Beginn. Betroffen ist das Beispiel
   `information ⟨2016, 10, 4⟩ .betroffenerTeilnehmer false .ja = .nein`. Der Kopf nennt die Ausnahme beim Beginn nicht.
   Vorschlag: den Beginn des § 4 Abs 1 nicht auf Abs 3 anwenden (vor der Verordnung `offen`).

2. **Klasse 1, `Auskunft.eigeneAbfrage`.** `.eigene` mit `.parteienvertreter`, `.andererTeilnehmer` oder `.keinTeilnehmer` und
   `.dritter` mit `.keinTeilnehmer` geben `nichtGeregelt`. § 4 Abs 2: „ausschließlich in FinanzOnline“; „Eine solche Abfrage
   steht nur dem Teilnehmer an FinanzOnline im Sinn des § 2 Abs. 1 FonV 2006 zu.“ Für die Abfrage in FinanzOnline ist das
   „nein“. Der eigene Befund im Kopf sagt „bekommt nach § 4 Abs 2 keine Abfrage“ und widerspricht dem Ergebnis. Ob jemand, der
   auch Parteienvertreter ist, als Teilnehmer nach § 2 Abs 1 abfragt, ist `.teilnehmer`.

3. **Klasse 3, Satzzählung in `Datenuebermittlung.lean`.** § 3 Abs 6 Z 3 hat vier Sätze. Die Termine 2016 stehen in Satz 3
   und 4, nicht in „Satz 4 und 5“ (Kopf, Geltungsbeginn) oder „Satz 3 bis 5“ (Nicht modelliert; ebenso Prüfblatt).
   `tools/saetze.py` bestätigt die Zählung.

4. **Klasse 2, `zuMelden_gdw`.** § 3 Abs 2 sagt „nur zu melden, wenn“, also eine notwendige Bedingung. Dass über 25 % auch
   gemeldet werden muss, folgt erst aus dem KontRegG. Das ist vertretbar, steht aber weder an `eigentuemerMeldung` noch am Satz
   als Annahme oder Lesart; der Satz sagt „genau dann zu melden“.

5. **Klasse 3, Prüfblatt „no effect“.** § 0: zutreffend. § 1 Abs 2: Satz 2 („nur zulässig im Weg der Datenstromübermittlung
   und im Weg eines Webservices“) ist eine Zulässigkeitsregel, nicht wirkungslos. § 2 Abs 1 Satz 2 enthält eine Pflicht
   (Dienstleister „namhaft zu machen“), Abs 2 eine Befugnis (ablehnen, ausschließen). Richtig wäre „nicht modelliert“.

6. **Klasse 3, Stellen-Tags.** `tools/stellen.py`: 14 Warnungen. Ohne Zuordnung sind u. a. § 2 Abs 1 Satz 1 und 2, § 3 Abs 3
   Satz 2, § 3 Abs 6 Z 1, Z 2 und Z 3 Satz 3 und 4, obwohl der Kopf sie als nicht modelliert nennt (`@nicht-modelliert` fehlt).

Hinweis zum Stand: Der Diff enthält nur die drei Lean-Dateien. Einträge in `stand/`, Import und Modultabelle
(`tools/integrieren.py --eintraege`, `tools/module_erzeugen.py`) fehlen noch.

## Ohne Befund geprüft

* Termine selbst gerechnet (Änderungsmonat, Termin): 2016-10 25. 11. 2016; 2025-11 29. 12. 2025; 2026-11 28. 12. 2026;
  2027-01 25. 2.; 2027-03 26. 4.; 2027-08 27. 9.; 2027-11 27. 12. 2027; 2027-12 25. 1. 2028; 2028-04 26. 5. 2028.
* `folgeuebermittlungAm` von Oktober 2016 bis Dezember 2035 (231 Monate) gegen eine eigene Python-Rechnung: keine Abweichung.
* Anteil: 25 % nicht, 26 % schon (`eigentuemerMeldung`), auch Grenze, unmögliche Anteile, anderes Konto `nichtGeregelt`.
* Treugeber: 9. 8. 2016 `nichtAngeordnet`, 10. 8. `offen`, 11. 8. zu übermitteln; ausgenommene Anderkonten.
* Abfrage am 4. 10. 2016 nein, am 5. 10. ja (`eigeneAbfrage`, eigene Daten); Daten Dritter nie (`dritte_nie`).
* `information` ab 5. 10. 2016 (Empfänger, Vollmacht, Technik), `beendigungGemeldet` (Lesart gekennzeichnet), `korrekturAm`
  (Lesart gekennzeichnet, Unterschied gezeigt).
* Alle sechs Fragen: Antwort und Satz stimmen mit dem Text überein; Form (Ja/Nein, „Sie“, Österreich, Fundstelle am Ende).
* `lake build … --wfail` des Fragen-Moduls samt Importen und `tools/zitate.py`: erfolgreich.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 | `information` hängt nicht mehr an `beginnEinsicht`; nur vor der Verordnung `offen`. Kopf und Beispiele geändert. |
| 2 | `eigeneAbfrage` gibt außer dem Teilnehmer mit eigenen Daten `nein`; der Ausgang `nichtGeregelt` entfällt. |
| 3 | Satzzählung auf Satz 3 und 4 berichtigt (Modulkopf, Prüfblatt). |
| 4 | Annahme (wirtschaftlicher Eigentümer nach § 2 Abs 1 Z 3 KontRegG) in Kopf und `eigentuemerMeldung` genannt. |
| 5 | Prüfblatt: „no effect“ zu „nicht modelliert“ berichtigt. |
| 6 | `@nicht-modelliert`-Tags für die übrigen Sätze ergänzt. |
