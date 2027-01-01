Methode: Schritt 1 aus dem Gesetz allein, Schritt 2 Vergleich. Geprüft: OoeSammlG, SbgKGV, TirPVG, TirBLV, Fragen/PrivatzimmerKleingarten2 (Pfade unter AustrianLawLean/).

## Klasse 1 (ändert ein Ergebnis)

1. **TirBLV/Bauzeiten: `samstagSpalte`, `ruhetag`, `samstag_luecke`, Befund 3, `frage_samstag_22_tirol`.** § 3 Abs 3: das Sonntagsfenster beginnt „mit 22.00 Uhr des Vortages“, also Samstag 22 Uhr. Samstag 22 und 23 Uhr ist damit `nurAusnahme`, es gibt keine Lücke. Datei: `offen`, „Lücke“, und die Frage begründet das gerade mit dem 22-Uhr-Beginn. Ursache: `ruhetagMorgen`/`ruhetagGestern` sind frei, `⟨5, false, 22, false, false⟩` ist unmöglich (ebenso Montag 0 bis 6 Uhr mit `ruhetagGestern = false`). Korrektur: in `ruhetag` Samstag ab 22 und Montag bis 5 Uhr aus `wochentag` ableiten; Befund, Satz und Frage auf „nur mit Ausnahme“ ändern.
2. **TirBLV/Bauzeiten: `ergebnis`, `stichtag_2016`, Geltungsbeginn.** Das RIS nennt für § 6 (`LTI40039212`, LGBl 135/2016) als Inkrafttretensdatum den 16.12.2016; die Verordnung gilt an diesem Tag. Datei: `none` bis einschließlich 16.12. (liest das Datum als möglichen Kundmachungstag). Korrektur: `Datum.lt stichtag ⟨2016,12,16⟩`; Satz, Befund 4 und Beispiel anpassen.
3. **TirBLV/Bauzeiten: `mitKeinePersonen`.** § 5: ohne dauerhaft anwesende Personen entfallen Lärmminderung und Ausnahmeerfordernis. An 50 m usw. sind beide Zeilen dann ohne Beschränkung; die Datei gibt bei `ja` weiter `offen`, weil `zelle` vorher auf `offen` zusammenfällt. Korrektur: bei `ja` in `ergebnis` stets `uneingeschraenkt` (Docstring anpassen).
4. **OoeSammlG/Sammlung: `ausschluss`, `Antrag.konkursEroeffnet`, `frage_konkurs_drei_jahre`.** § 2 Abs 7 Z 1 sagt „eröffnet wurde“, ohne Frist und ohne „anhängig“. Datei und Frage lesen „ist eröffnet“ und sagen „länger als drei Jahre her schließt nicht aus“. Nach dem Wortlaut der Z 1 schließt auch ein früher eröffnetes (beendetes) Verfahren aus; die einschränkende Lesart (sonst läuft Z 2 leer) steht nicht in den Annahmen. Korrektur: offene Lesart, also bei beendetem Verfahren außerhalb der drei Jahre `offen`, und in Annahmen und Frage nennen.

## Klasse 2 (falsche Aussage in Prosa oder Satzname)

5. **Fragen: `frage_sammeln_ohne_bewilligung`.** „Nur der Bund, das Land, eine Gemeinde oder ein Gemeindeverband brauchen sie nicht“ ist falsch: § 1 Abs 2 Z 2 bis 6 nehmen auch Parteien, Kirchen, Rettungsorganisationen, Feuerwehren (je für ihre Aufgaben) und Sammlungen in Schulen aus. Korrektur: alle nennen.
6. **TirPVG Kopf, Befund 3.** „für 2017 bis 2021 ist [der Versuch] nicht geprüft“ widerspricht dem Kopf („kein Versuch“, `LTI40039692` enthält keinen). „Die Fassung gilt seit dem 1. Jänner 2027“ ist falsch (geltend am 1.1.2027; Fassungen seit 1959/2014/2021). „Arrest bis zu zwei Wochen“ galt nur „im Uneinbringlichkeitsfall“.
7. **Fragen: `frage_anzeige_tirol`.** „davor 300 Euro“ gilt nur 31.3.2017 bis 31.8.2021 (davor S 3000). Der Satz belegt die Anzeigepflicht nicht, nur Strafhöhen.
8. **OoeSammlG „Nicht modelliert“.** § 3 sei „Tatsachen ohne Rechtsfolge“: § 3 Abs 2 ordnet den Entzug der Bewilligung an (Verstoß samt Wiederholungsgefahr, oder Voraussetzung weggefallen), § 6 Abs 1 Z 2 und 3 strafen Verstöße.
9. **SbgKGV Befund 2.** `holzbau_nur_aufenthalt` beweist nicht, dass ein Gewächshaus keine Holzbauweise braucht. Korrektur: Satz für `.gewaechshaus` ergänzen (`zulaessig` unabhängig von `holzbau`).
10. **TirBLV Befund 1.** „Sonn- oder Feiertag“: `ruhetag_nur_ausnahme` setzt `wochentag = 6` voraus, Feiertag ist nicht bewiesen; „ganze Zeit nur mit Ausnahme“ ohne § 5 und § 3 Abs 4.
11. **TirBLV Rechtsprechung.** „BauO Tir 2018/2022, Lvwg 678, Vwgh 67“: das sind nur die Zahlen für 2022 (2018: 790 und 129), und es sind Treffer zur Bauordnung, nicht zur Verordnung; „vermutlich“ streichen.

## Klasse 3 (fehlende Ausnahme oder Quelle)

12. **TirBLV „Nicht modelliert“, § 3 Abs 4.** Abschlussarbeiten und witterungsbedingte Komplettierungsarbeiten „dürfen jedenfalls beendet werden“, wenn rechtzeitig begonnen. Das ändert das Ergebnis (`o`, `-`); es ist keine bloße Befugnis ohne Einfluss. Eingabe ergänzen oder in Befund und `frage_sonntag_tirol`/`frage_abend_tirol` nennen; in `frage_sonntag_tirol` auch § 5 Abs 2.
13. **OoeSammlG `Antrag.verlaesslich`.** § 2 Abs 6: bei ungetilgter Verurteilung wegen Vorsatztat ist Verlässlichkeit „nicht anzunehmen“, eine harte Regel, keine freie Wertung. Eingabe ergänzen oder als nicht modelliert nennen.
14. **OoeSammlG Annahme „Zurechnung“.** § 2 Abs 8 rechnet den ganzen Abs 7 zu (auch Z 2 und 3), nicht nur `konkursEroeffnet`.
15. **OoeSammlG Kopf, `ausgenommen`.** § 1 (`LOO40022351`, seit 29.6.2021) fehlt in „Fassung“; die ältere Fassung (`LOO12007534`) ist nicht verglichen, die Funktion hat keinen Stichtag.
16. **TirPVG `hoechststrafeEuro`, „Nicht modelliert“.** § 8 Abs 1 seit 2021 straft nur Nicht- oder verspätete Anzeige und Vermieten trotz Untersagung (nicht etwa 11 Betten ohne Bescheid); 2017 bis 2021 jede Zuwiderhandlung, aber nur „soweit nicht Übertretungen der gewerberechtlichen Vorschriften vorliegen“. Beides fehlt (der Vorbehalt ist nur für „vor 2017“ genannt).
17. **TirPVG Rechtsprechung.** Es fehlen VwGH Ra 2024/06/0127 (Stammrechtssatz zu Ra 2025/06/0157), Ra 2025/04/0001 (räumlich-funktionelle Verbindung, lit a) und 99/06/0145; „die übrigen Treffer (Lvwg)“ ist daher unrichtig.

## Klasse 4 (Formulierung)

18. Fragen: `frage_sonntag_tirol` und `frage_abend_tirol` beginnen mit „Nur“, nicht mit Ja, Nein oder Das ist offen. „nach dem 1. März 2011“ soll „ab“ heißen.
19. SbgKGV Beispiele: 140001 cm² sind 14,0001 m², 100001 cm² sind 10,0001 m² (nicht „14,01“, „10,01“).
20. OoeSammlG: § 5 richtet sich nach der räumlichen Erstreckung der Sammlung, nicht nach „Gemeindegröße“; Titel von Befund 2 ist unverständlich. TirBLV Befund 2: auch 200 m ist ein Grenzfall.

## Erledigung

| # | Stelle | Was geschehen ist |
| --- | --- | --- |
| 1 | TirBLV Samstag 22 Uhr | Befund und Frage korrigiert: Samstag ab 22 Uhr liegt im Sonntagsfenster (`nurAusnahme`, Satz `samstag_vor_sonntag`); `offen` nur ohne Sonntag am Folgetag (Eingabe) |
| 2 | TirBLV Stichtag 16.12.2016 | nicht geändert, offen: der Text sagt „mit dem Ablauf des Tages der Kundmachung“, daher gilt die Verordnung am 16.12. selbst nach dem Wortlaut nicht; der RIS-Beginn 16.12. ist das Fassungsdatum. Ob 16.12. der Kundmachungstag ist, steht im LGBl und ist nicht geprüft. Das Modell gibt dort `none` (nicht geregelt). |
| 3 | TirBLV § 5 | `ja` gibt jetzt `uneingeschraenkt` auch bei offener Zelle (Satz im Docstring) |
| 4 | Oö § 2 Abs 7 Z 1 | `konkursEroeffnet` ist eine Wertung ohne Frist; ob ein beendetes Verfahren nach Z 1 zählt, ist `offen`. Die Dreijahresregel gilt für Z 2 und 3 |
| 5 | Oö Frage Sammeln | alle Ausnahmen des § 1 Abs 2 Z 1 bis 5 genannt |
| 6 | TirPVG Kopf und Strafe | Geltungsangabe, Arrest („im Uneinbringlichkeitsfall“), Versuch (fehlt 2017 bis 2021) korrigiert |
| 7 | Frage Anzeige | Strafhöhen seit 2021 und 2017 bis 2021 getrennt genannt |
| 8 | Oö § 3 | Entzug als Anordnung beschrieben, nicht modelliert |
| 9 | Sbg Befund 2 | Satz `holzbau_bei_gewaechshaus_ohne_wirkung` ergänzt |
| 10 | TirBLV Befund 1 | „Sonntag“ statt Sonn- oder Feiertag; Feiertag als Analogie benannt; Abs 4 genannt |
| 11 | TirBLV Rechtsprechung | Zahlen 2018 und 2022 getrennt; „vermutlich“ entfernt |
| 12 | TirBLV § 3 Abs 4 | Befund: nicht eingegeben, kann ein Ergebnis ändern; nicht als Zusatz gerechnet |
| 13 | Oö § 2 Abs 6 | Eingabe `verurteilt` (Pflichtfeld) mit Wirkung `nein` |
| 14 | Oö § 2 Abs 8 | Annahme auf alle Z 1 bis 3 erweitert |
| 15 | Oö Fassung | § 1 (`LOO40022351`) in der Fassung genannt; die ältere Fassung von § 1 (`LOO12007534`) ist nicht verglichen (offen) |
| 16 | TirPVG § 8 | Anwendungsbereich je Fassung in „Nicht modelliert“ beschrieben |
| 17 | TirPVG Rechtsprechung | weitere Treffer als „nicht einzeln gelesen“ benannt |
| 18 | Fragen Beginn | Antworten beginnen mit Nein, Ja oder Das ist offen; „ab“ statt „nach“ |
| 19 | Sbg Beispiele | 14,0001 m² und 10,0001 m² |
| 20 | Oö § 5, TirBLV Befund 2 | Zuständigkeit nach räumlicher Erstreckung; Grenzen 50, 100, 200 m als gemeinsame Zeilengrenzen |

Zusätzlich: Die Oö-Frage zur Dreijahresfrist beginnt jetzt mit „Nein“ (Z 2). Die Gegenlesart zum Ruhetag-Fenster (nur Nachtstunden) ist nicht gerechnet (offen im PR).
