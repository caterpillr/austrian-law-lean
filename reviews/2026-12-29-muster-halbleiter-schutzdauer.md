# Review: Musterschutz § 6 und Halbleiterschutz § 8

## Ergebnis
Die gerechneten Daten (Monatsende, Schaltjahr, Höchstdauer, Zwei-Jahres-Fälle ohne Wochenende) stimmen; die drei Module bauen. Falsch sind aber mehrere Aussagen über den Gesetzestext: Übergangs- und Inkrafttretensbestimmungen (beide Gesetze), Paragraphenverweise, das „Schweigen“ zur versäumten Anmeldefrist. Außerdem macht § 6 allein eine Zahlung nach dem Monatsende nicht zu „nein“. Vor einem PR sollten Befunde 1 bis 6 behoben sein.
Einschränkung zum Verfahren: Die Deklarationsliste zeigt bereits die Ergebnisse der `example`-Zeilen, und die Blindantworten wurden vor dem Lesen des Modells nicht eigens niedergeschrieben; Schritt 1 ist daher nur bedingt blind.

## Befunde
1. **Klasse 1** — `HalblSchG/Schutzbeginn.lean:37-38` und PRUEFBLATT Z. 33-34: „keine Übergangs- oder Inkrafttretensbestimmung … (Suche nach „Übergang“ und „Inkraft“ ohne Treffer)“. `Bund-10002876.txt` hat „§ 26b Übergangsbestimmungen“ und „§ 27 Inkrafttreten“ („tritt mit dem Beginn des dritten auf seine Kundmachung folgenden Monates in Kraft“). Vorschlag: beide lesen, Satz ersetzen (§ 26b nennt § 8 nicht).
2. **Klasse 1** — `Schutzbeginn.lean:21-23`, Befunde (`ohneRueckfallAufAnmeldung`: „weil der Text schweigt“), `Fragen…:57-58` („sagt der Text nicht“). § 8 Abs 1: „sofern diese innerhalb von zwei Jahren … angemeldet wird“ ist eine Bedingung; ist sie nicht erfüllt, entsteht der Schutz nicht mit der Verwertung. Und § 13 Abs 1 Z 2 erlaubt die Nichtigerklärung, wenn „die Frist zur Anmeldung (§ 8 Abs. 1) ungenützt verstrichen war“ (Abs 2: Rückwirkung). Die versäumte Frist ist also geregelt. Vorschlag: § 13 Abs 1 Z 2 zitieren; Antwort „Nein, weder ab 2019 noch nach § 8 Abs 1 ab der Anmeldung; ein dennoch eingetragenes Recht kann für nichtig erklärt werden“; Ausgang entsprechend benennen.
3. **Klasse 1** — `Erneuerung.rechtzeitig`, Beispiel `⟨2025, 4, 1⟩ = .nein`, `frage_muster_monatsende` („Am 1. April 2025 wäre es zu spät“). § 6 sagt nur „Für die Zahlung der Erneuerungsgebühr gilt als Ende der Schutzdauer jeweils der letzte Tag des Monats“ und „rechtzeitige Zahlung“; bis wann nach diesem Ende (Nachfrist) oder ab wann gezahlt werden kann, steht dort nicht. Der Kopf sagt selbst „Nachfrist … nicht modelliert“. So wird Schweigen zu „nein“ (und jede noch so frühe Zahlung zu „ja“). Vorschlag: die Gebührenregel (vermutlich Patentamtsgebührengesetz, hier nicht geprüft) lesen und modellieren, sonst nach dem Monatsende `offen` und „Zahlungsfrist“ in „maßgebliches Ende für die Zahlung“ ändern.
4. **Klasse 1** — `Schutzdauer.lean:46-48`: Inkrafttreten 27. August 2003 sei „aus der Übergangsbestimmung § 44c Abs 1 gelesen“. § 44c Abs 1 nennt kein Datum, nur „vor dem In-Kraft-Treten des Bundesgesetzes BGBl. I Nr. 81/2003“. Das Datum steht im RIS-Kopf von `NOR40044449`; die Regel ist § 46 Abs 6, der § 6 ausdrücklich nennt („§§ 5a, 6, die Überschrift des § 11 …“ treten „mit Beginn des auf die Kundmachung … folgenden Tag in Kraft“). § 46 Abs 4 (vor 1991 hinterlegte Muster: altes Recht) fehlt im Kopf.
5. **Klasse 1** — `Schutzdauer.lean:64`: „Wiedereinsetzung (§ 43a und § 43b-Verfahren)“. § 43a ist „Rekurs“, § 43b „Revision und Revisionsrekurs“. `Schutzbeginn.lean:55`: „Erlöschen, Nichtigerklärung, Aberkennung (§§ 23 ff)“. Richtig: §§ 4, 13, 14; §§ 23, 24 regeln Gerichtszuständigkeit und Vorfragen.
6. **Klasse 1** — PRUEFBLATT Z. 19 und 23. (a) §§ 20, 20a „ändert den Tag, von dem die Frist läuft … in „Nicht modelliert“ genannt“: § 6 knüpft an den „Tag der Anmeldung“, §§ 20, 20a sagen nichts, was diesen ändert, und „Nicht modelliert“ nennt die Priorität nicht. (b) § 46 „kein Einfluss auf § 6“: § 46 Abs 6 setzt § 6 n. F. in Kraft, Abs 4 lässt für Altmuster das alte Recht gelten.
7. **Klasse 2** — `Schutzbeginn.lean:154-157`, `frage_halbleiter_verwertung`, `frage_muster_monatsende`: `.zeitablauf` ist laut `Grundlagen/Fristende.lean` für reinen Zeitablauf; Anmeldung und Zahlung sind Handlungen, dafür führt die Bibliothek Art 5 EuFrÜb / § 903 ABGB als Voreinstellung (dort: am Sonntag „nicht mehr als Lesart zu führen“). Das Ergebnis `nichtGeregelt` bei Anmeldung am Montag, 2. Mai 2022, ist danach nicht als gleichwertige Lesart haltbar. Vorschlag: `.zivilrecht` oder die Abweichung begründen.
8. **Klasse 2** — `Schutzdauer.lean:52-54`: „endet immer im Monat des Anmeldetags, `5 · k` Jahre später (`erneuerungsMonatsEnde_monat`)“. Der Satz beweist nur den Monat, nicht Jahr oder letzten Tag; mit Verschiebung liegt das Ende auch im Folgemonat (31.5.2025 → 2.6.2025).
9. **Klasse 2** — `gesamtlaufzeit_hoechstens_25` ist reine Rechnung `5·(k+1) ≤ 25` über die selbst gesetzte Grenze `k ≤ 4`, kein Satz über eine Laufzeit; Befund „Eine fünfte Erneuerung ist nie rechtzeitig … höchstens 25 Jahre“ lässt die Hypothese „Anmeldung ab 27.8.2003“ weg.
10. **Klasse 2** — `Schutzbeginn.lean` „Nicht modelliert“: § 4 (Anspruch erlischt „fünfzehn Jahre nach dem Tag der ersten Aufzeichnung“ ohne Verwertung oder Anmeldung) fehlt, obwohl `beginn .keine` stets `mitAnmeldung` liefert.
11. **Klasse 3** — `spaetestensEnde_jahr` (Befund Z. 46) beweist nur das Jahr, nicht den 31. Dezember. Dieser ist kein „Lesart“-Punkt (Z. 25, 103): „mit Ablauf des zehnten Kalenderjahres nach dem Jahr des Schutzbeginnes“ ist eindeutig.
12. **Klasse 3** — `Schutzdauer.lean:13-16`: „Sie lautet“, aber der letzte Satz der Fassung 1991 („Die neue Schutzdauer ist vom Ende der vorangegangenen Schutzdauer an zu berechnen.“) fehlt. Z. 55-56: Samstag rückt nicht unter jeder Verschiebungsregel (`abgb903` nennt ihn nicht).
13. **Klasse 2** — PRUEFBLATT Abschnitt 1: § 44d steht weder in der Tabelle noch in der Liste der ungelesenen Paragraphen, obwohl Abs 4 die Erneuerungsgebühr (§ 41 a. F.) betrifft. Vorschlag: eintragen.

Geprüft ohne Befund: Zitate von § 6 und § 8 Abs 1 und 2; „viermal“, „25 Jahre“, „innerhalb von zwei Jahren“ (Zählweise als Lesart gekennzeichnet), „zuvor“; § 44c Abs 1 nennt § 6 nicht (Liste: „§§ 1, 2, 3, 12 Abs. 1, §§ 24, 25, 29 und 44 Abs. 3“), `vorFassung` = offen ist vertretbar.

## Schritt 1 gegen Schritt 2
| Frage | Blindantwort | Modell | gleich? |
|---|---|---|---|
| 15.3.2020, 1. Erneuerung; Zahlung 20.3. / 1.4.2025 | Ende 31.3.2025 (Monatsende); 20.3. davor; 1.4.: nach dem Ende, Folge sagt § 6 nicht | 31.3.; ja / nein | nein (1.4.) |
| 29.2.2020, 1. und 4. | 28.2.2025; 29.2.2040 | ebenso | ja |
| Fünfte Erneuerung | nein | nein | ja |
| Anmeldung 26./27.8.2003 | 27.8. neue Fassung (§ 46 Abs 6); 26.8. nicht durch § 44c entschieden; § 6 dort nicht genannt | vorFassung / gerechnet | ja |
| Verwertung 3.5.2020, Anmeldung 3.5. / 4.5.2022 | ab 3.5.2020 / nicht nach § 8 Abs 1; nichtig erklärbar (§ 13) | ab 3.5.2020 / „nicht geregelt“ | teils |
| 1.5.2020, Anmeldung 2.5.2022 | § 8 schweigt zum Sonntag; allgemeine Fristregeln entscheiden, die Fristfunktion ändert das Ergebnis | Parameter, beide Ausgänge | ja, siehe 7 |
| 1.3.2019, Anmeldung 2.5.2022 | weder ab Verwertung noch ab Anmeldung; § 13 Abs 1 Z 2 | „Text sagt es nicht“ | nein |
| Ende bei Beginn 31.12.2020 / 1.1.2021 | 31.12.2030 / 31.12.2031 | ebenso | ja |

## PRUEFBLATT
- Zeilen „keine Wirkung“, nachgelesen: § 22 (Eintragung dinglicher Rechte) trifft zu; § 45 (Verweise in geltender Fassung) trifft für die Rechnung zu; § 46 trifft **nicht** zu (Befund 6).
- § 44d fehlt (Befund 13).
- Abfrage `judikatur "MustG 1970 § 6" --gericht Vwgh` über das Gate wiederholt: 0 Treffer, stimmt (nur Rechtssätze). Die übrigen Abfragen wurden nicht wiederholt.
- Die Angabe zu HlSchG-Übergangsbestimmungen ist falsch (Befund 1).

## Erledigung
| Befund | Was geschah |
|---|---|
| 1 (HlSchG Übergang/Inkraft) | Geltungsbeginn korrigiert: § 27 Abs 1 als Inkraftsetzung, Datum aus RIS-Kopf von § 8; § 26b betrifft § 14 und PatG |
| 2 (Lücke) | `keinSchutz` statt `nichtGeregelt`, Bedingung „sofern“ und § 13 Abs 1 Z 2 genannt; Theorem umbenannt (`keinRueckfallAufAnmeldung`), Beispiele und Frage 4 angepasst |
| 3 (Zahlung 1. 4. 2025) | Frage 1 sagt: nach dem Wortlaut nicht rechtzeitig; Nachfrist nicht modelliert (offen) |
| 4 (27. 8. 2003) | Datum aus RIS-Kopf von § 6; Inkrafttretensbestimmung § 46 (Absatz nicht festgehalten) |
| 5 (§ 43a/§ 23 ff) | Verweise korrigiert: § 4, § 13, § 14; Verfahrensrecht als nicht gelesen |
| 6 (PRUEFBLATT Zeilen §§ 20/20a, § 46, § 44d) | Nicht geändert: die Blattdatei konnte nicht bearbeitet werden (Berechtigung verweigert). Die Korrekturen stehen in `ABGLEICH.md` und in der Übergabe; das Blatt ist als fehlerhaft zu behandeln |
| 7 (zeitablauf statt Handlung) | Beispiele und Fragen nutzen `Fristfunktion.handlung .keine` (ohne Verschiebung) |
| 8 (Befund Monat) | Befund auf die Zahlungsfrist im Anmeldemonat begrenzt |
| 9 (Gesamtlaufzeit) | Kommentar als rechnerische Grenze aus § 6 formuliert |
| 10 (§ 4 HlSchG Erlöschen) | in „Nicht modelliert“ mit Wortlaut |
| 11 (31. 12.) | nicht geändert: „mit Ablauf“ ist eindeutig; Lesart-Hinweis bleibt im Kopf zur Höchstdauer |
| 12 (Quote 1991) | Quote um den letzten Satz ergänzt, wörtlich |
| 13 (§ 44d Abs 4) | in „Nicht modelliert“ genannt |
Die Blindprüfung war nur teilweise blind (siehe Ergebnis oben).
