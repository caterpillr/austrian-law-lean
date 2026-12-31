# Review: Bgld. RPG 2019, Planverfahren (§§ 29 bis 51, § 56 Abs 16)

Gegen den geltenden Normtext geprüft, ohne Bau und ohne RIS-Abruf. Dateien unter `AustrianLawLean/BgldRPG/` und `AustrianLawLean/Fragen/BgldPlanverfahren.lean`.

## Eigene Antworten vor dem Lesen des Modells

| Frage | Antwort | Modell |
|---|---|---|
| (a) vollständig 3. 3. 2025 | erteilt ab 27. 5. 2025 | gleich |
| (b) vollständig 3. 6. 2024 | Frist ab 7. 1. 2025, erteilt ab 2. 4. 2025 | gleich |
| (c) vereinfacht, 3. 3. 2025 | erteilt ab 15. 4. 2025 | gleich |
| (d) 6 Wochen ab 2. 3. 2026 | je nach Zählung 12. oder 13. 4.; Folgetag verspätet | letzter Tag ist Eingabe |
| (e) Kundmachungsfrist bis 2. 3. 2026 | Beschluss ab 17. 3. | gleich |
| (f) rechtskräftig 4. 3. 2024 | letzter Tag 4. 3. 2026 | gleich |
| (g) § 44 | gilt am 31. 12. 2027, nicht am 1. 1. 2028 | gleich |
| Schweigen FWP / Konzept | Ja / Nein | gleich |
| Einwand am letzten Tag; ersatzlose Aufhebung | Ja; Nein | gleich |
| Baubescheid am 5. 3. 2026 | Nein (wegen Widmungswiderspruchs) | gleich |
| 2 000 m² „sicher ausgeschlossen?“ | Nein (Z 3, „insbesondere“, § 44a ohne Flächengrenze) | „Das ist offen“ (Fund 9) |

## Klasse 1: falsches Ergebnis

1. `Bebauungsplan.neueAuflage`: `geringfuegig = true` gibt immer `.kannEntfallen`, auch bei `aufGrundEingaben = false` oder `wesentlich = .ja`. § 48 Abs 5 Satz 2 erlässt nur „die neuerliche Auflage“ des Satzes 1, die Stellungnahmen oder Erinnerungen und keine wesentliche Änderung voraussetzt; sonst muss `.nichtGeregelt` herauskommen (Beispiel `⟨2026,11,2⟩ true false true .ja`). Zudem ist „geringfügig, punktuell“ eine Wertung und kein `Bool`; Tippfehler fehlen im Parameternamen.

## Klasse 2: falsche Aussage oder fehlende Voraussetzung

2. `Widmungsverfahren.aenderung`: Die Sperre des § 30 Abs 7 fehlt. `.darf` oder `.muss` auch dann, wenn `fwpGesperrt` `.ja` ergibt; weder Eingabe noch Annahme noch „Nicht modelliert“.
3. `Widmungsverfahren.z2`: Der Schlussteil des § 42a Abs 3 schaltet die ganze Z 2 ab, auch eine Verletzung des Landschafts- oder Ortsbildes ohne Artenbezug. Für diese Lesart spricht der Wortlaut („Ein Versagungsgrund im Sinne der Z 2“); „der betroffenen Tierarten …“ lässt aber auch die Beschränkung auf den Artenschutzteil zu. Die Lesart ist nirgends genannt; `versagen` sagt dann `.nein`. Als Lesart ausweisen oder offen lassen.
4. `Widmungsverfahren.genehmigung` und `fristbeginn`: § 56 Abs 16 gilt nur für am 7. 1. 2025 anhängige Verfahren; das ist weder Eingabe noch Annahme. Eine 2020 vorgelegte, längst erledigte Sache ohne `versagtAm` gilt als „durch Fristablauf“ genehmigt. Es fehlt auch die Genehmigung durch Bescheid: Nach ihr meldet die Funktion `.laeuft`, beim Konzept `.bescheidNoetig`.
5. `Entwicklungskonzept`, Modultabelle „§§ 29 Abs 1 bis 6 …“: Abs 1 (Kundmachung mindestens einen Monat) ist nicht modelliert. Von Abs 4 ist nur die Zeit modelliert: Der beschränkte Kreis der Berechtigten (anders als „jedermann“ in §§ 42, 44) fehlt, „Nicht modelliert“ nennt nur Satz 2.
6. `Bebauungsplan`, Befund „Zwei Jahre zum Anfechten eines Baubescheids“: Die Nichtigerklärung ist kein Anfechtungsrecht von Betroffenen; die Frist begrenzt die Nichtigerklärung durch die Behörde.
7. `Fragen.grosse_flaeche_offen`: Die Antwort verschweigt, dass nach einem rechtskräftigen Konzept § 44a ohne Flächengrenze gilt und § 44 mit 1. 1. 2028 außer Kraft tritt. Der Satz zeigt nur `beruecksichtigungswuerdig`, nicht das Verfahren.

## Klasse 3: Robustheit

8. `VereinfachtesVerfahren.erfasst`: `.bauland 5` ergibt `.nein`, obwohl § 44a Abs 1 Z 3 die Kategorie 5 bedingt erfasst (nur über `.baulandZ5`). Besser auf `.offen` oder die Eingaben zusammenführen.
9. `Fragen.grosse_flaeche_offen`: Auf „sicher ausgeschlossen?“ ist „Nein“ richtig (nicht sicher ausgeschlossen); „Das ist offen“ lässt offen, ob es sicher ist.
10. `Widmungsverfahren.genehmigung`: Bei `vollstaendig = none` wird ein vorhandenes `versagtAm` ignoriert (`.fristNichtBegonnen` trotz Versagung). `aenderung`: `notwendig = .offen` mit wesentlicher Änderung ergibt `.darf`, obwohl „muss“ möglich bleibt.
11. `Entwicklungskonzept.pruefungRechtzeitig`: Tage vor `inkraft` ergeben `.ja`.
12. Die Konstanten `auflageWochen` (vier Module) und `gutachtenWochen` liest kein Satz und keine Funktion; eine falsche Zahl bräche nichts. Durch ein Beispiel mit `auflageLangGenug` bzw. `gutachtenFrist` binden.

## Klasse 4: Prosa

13. Köpfe: Für § 45 Abs 6 und § 51 (`Bebauungsplan`) sowie § 56 Abs 16 (`Widmungsverfahren`) fehlt die Dokumentnummer.
14. `VereinfachtesVerfahren`: Die Fassung ab 29. 10. 2026 ändert in § 44 Abs 2 Z 1 nicht nur Wortlaut: Neu zählen Erschließungsflächen innerhalb der 1 500 m². Das steht weder im Kopf noch beim Parameter `m2`.
15. `Fragen.einwand_am_letzten_tag`: „jedermann“, „auch ohne Grundstück“, „schriftlich“ und „begründet“ beweist der Satz nicht, nur die Rechtzeitigkeit.
16. `Entwicklungskonzept.sperre_ausnahme_braucht_beides`: Der Docstring sagt auch „ohne Säumnis keine Sperre“ und „mit Säumnis“ allgemein; bewiesen ist nur der Fall der unterbliebenen Anpassung.
17. `neueAuflage` („ebenso § 44a Abs 6“): § 44a Abs 6 verweist auf Abs 3, 4 und 2, die nicht passen (Abs 4 ist die Umweltprüfung); nicht erwähnt. Ähnlich § 44b Abs 4 („Abs. 4“ statt Abs 3). Kandidaten für die Fehlerseite.
18. `Bebauungsplan.meldungRechtzeitig`: Der Satz „Danach ist es keine Säumnis mit Rechtsfolge …“ ist unverständlich.

## Ohne Befund

Wörtliche Zitate der vier Köpfe stehen im geltenden Text; die Dokumentnummern der genannten Fassungen passen. § 44a Abs 1 Z 4 geht nach dem Wortlaut in Z 5 auf und Z 7 in Z 8 (gleiche Flächen und Bedingungen, „keine“ schließt „keine unzumutbaren“ ein). Die Datumsgrenzen gegen die früheren Fassungen der §§ 29, 42, 42a und 48 stimmen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `Bebauungsplan.neueAuflage`: Entfall nur im Fall des Satzes 1; Geringfügigkeit als `Wertung`; Beispiele je Zweig. |
| 2 | `Widmungsverfahren.aenderung` hat die Sperre des § 30 Abs 7 als Eingabe. |
| 3 | Lesart ausgewiesen: Schlussteil wirkt nur sicher, wenn Z 2 allein auf den Artenschutz gestützt ist, sonst offen. |
| 4 | Annahme im Kopf: am 7. Jänner 2025 anhängig, kein Genehmigungsbescheid. |
| 5 | Modultabelle ohne Abs 1; Berechtigtenkreis unter ‚Nicht modelliert‘. |
| 6 | Befund umformuliert. |
| 7, 9 | Antwort beginnt mit ‚Nein‘ und nennt das Ende 2027 und § 44a. |
| 8 | Kategorie 5 ergibt ohne Angabe zur Ortsstruktur offen. |
| 10 | Bescheid ohne vollständige Vorlage ergibt `.versagt`; offener Anlass bleibt offen. |
| 11 | `pruefungRechtzeitig`: vor dem Inkrafttreten keine Antwort. |
| 12 | Die Wochenkonstanten werden an Beispielen geprüft. |
| 13, 14, 16, 17, 18 | Köpfe und Docstrings ergänzt bzw. berichtigt. |
| 15 | So belassen: Der Satz zeigt die Rechtzeitigkeit; der Kreis der Berechtigten steht als Zitat im Kopf von `Widmungsverfahren`. |

Nachträglich: `nichtigerklaerungInFrist` rechnet das Frühjahr 2020 als offen (`GrundverkehrFrist.behoerdenfrist`).
