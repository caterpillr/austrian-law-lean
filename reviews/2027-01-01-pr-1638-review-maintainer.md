# Review PR #1638 (Notfallpläne, Personalvertretung Steiermark, Kärntner Urlaub, Pflichtschulen OÖ/Stmk)

Stand 1. Jänner 2027. Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

**Zahl je Klasse:** K1: 0 · K2: 4 · K3: 8 · K4: 5

**Vor dem Merge:** K2-1 bis K2-4, K3-1, K3-2, K3-3, K3-7, K4-1 (Frühkarenz ohne Bezüge).

## K2 (unehrlicher Typ, Widerspruch)

**K2-1 Verbrauchsgrenze widerspricht dem Ausmaß.** `KtnDRG/Erholungsurlaub.lean:173` gegen `:140`.
Normtext § 73 Abs 2: „ein Zwölftel des jährlichen Ausmaßes für jeden begonnenen Monat des Dienstverhältnisses nicht übersteigen“; § 70 Abs 4 rundet „gemäß Abs. 2 und 3“ auf.
Im Austrittsjahr mit einem Monat gibt `begonneneMonate 224 1 = some 19`, `verbrauchGrenzeEingehalten 224 1 19 … = some false`. Wer die zustehenden 19 Stunden nimmt, „überschreitet“.
Vorschlag: zwischen 18,67 und dem aufgerundeten Wert offen (benannte Lesart) oder mit aufgerundeter Grenze rechnen und den Satz dazu zeigen.

**K2-2 Anspruch ohne eigenen Tatbestand.** `KtnDRG/Freistellungen.lean:244, 256, 469`.
§ 79a Abs 1 Z 3: „einer demenziell erkrankten oder minderjährigen, in § 79b Abs. 1 genannten Person mit Anspruch auf Pflegegeld ab der Stufe 1 nach § 5 BPGG **widmet**“. `anspruchAngehoerige` sagt `true`, ohne dass jemand pflegt (keine Eingabe). Gleiches bei Z 1 (`anspruchKind` `.ja`, „sich der Pflege … widmet“).
§ 80 Abs 2a lit b: „wegen der notwendigen Pflege … neuerlich verhindert ist“. `zweiteWoche` gibt `.ja`, ohne Eingabe für notwendige Pflege und neuerliche Verhinderung (der Docstring nennt sie).
Vorschlag: je eine Eingabe.

**K2-3 `ja` aus „nur, wenn“.** `StmkPflSchErhG/Schulliegenschaften.lean:118`. § 53 Abs 5: „kann vom gesetzlichen Schulerhalter **nur** mit Bewilligung der Bildungsdirektion aufgehoben werden, wenn … entbehrlich oder nicht mehr geeignet“. `widmungAufhebbar` gibt `.ja`, ohne Bewilligung als Eingabe.
Vorschlag: Bewilligung als Eingabe, oder erfüllt → `.offen`/eigener Wert „kommt in Betracht“.

**K2-4 `bewilligungsfrei` verschweigt Einigung und Berufsschule.** `OOePflichtschulorgG/Sprengelfremd.lean:108`. § 47 Abs 1: „sofern es sich nicht um eine öffentliche Berufsschule handelt und es zu keiner gültigen Einigung zwischen den beteiligten Gemeinden kommt und nicht Abs. 2 und 3 anzuwenden sind“. Die Funktion („Braucht es keine behördliche Bewilligung?“) sagt `false` auch bei gültiger Einigung; `einigungGueltig` ist mit nichts verbunden.
Vorschlag: umbenennen (`bewilligungsfreiNachAbs2`, `false` nicht als „Bewilligung nötig“) oder eine Funktion `bewilligungNoetig` mit allen drei Ausnahmen.

## K3 (fehlende Prüfung)

**K3-1 Fünf Module ohne jeden Stellenschlüssel.** `OOePflichtschulorgG/{Organisation,Sprengelfremd,Erhaltungsbeitraege}.lean`, `StmkPflSchErhG/{Cluster,Schulliegenschaften}.lean`: 0 `@key`, 0 `@nicht-modelliert` (§§ 3b, 3c, 25, 27b, 47, 51, 52; 10a, 33, 37a, 46, 53). PAKET.md verlangt jede Stelle. `stellen.py --streng` meldet das nicht, weil die Dateien gar nicht erfasst werden.

**K3-2 Schlüssel decken Ungerechnetes, Gründe tragen nicht.**
- `p73/abs2` umfasst Satz 2 (keine Rückerstattung), nicht gerechnet.
- `p79b/abs1/s1/satz3-4` an `hospizGesamt`: Dienstbetrieb und §§ 53 bis 55 werden nicht gerechnet.
- `p80/abs2` umfasst Satz 1 und 2 (tageweise/stundenweise, volle Stunden bei Schichtdienst), nicht gerechnet.
- `p71/abs2` (`Erholungsurlaub.lean:101`): der Grund passt nicht zu Satz 2 („Nicht verfallene Ansprüche … aus vorangegangenen Kalenderjahren bleiben davon unberührt“), einer eigenen Rechtsfolge.

**K3-3 § 76 Abs 5 K-DRG fehlt.** „Die Abs. 1 und 2 gelten auch für die notwendige Pflege eines Angehörigen gemäß § 80 Abs. 1 lit. a, Abs. 2a und Abs. 6 während des Erholungsurlaubes …“. Gleiche Rechnung wie `gutschrift`; der Grund („mit den Gründen des § 80“) trägt nicht. Für Eltern im Urlaub sehr alltagsnah.

**K3-4 Übergang Sabbatical: klare Zahlen nur als `none`.** Anlage 11: „die Rahmenzeit ein Jahr und die Dienstfreistellung sechs Monate“, „erst nach Zurücklegung einer sechsmonatigen Dienstleistungszeit“. `sabbaticalDauer`, `rahmenzeit`, `freistellungAb` könnten das rechnen. Der Vermerk steht zudem unter `p82/abs4` (`Freistellungen.lean:132`).

**K3-5 Zweijahresfrist Stmk/NÖ (§ 8 Abs 1) nicht gerechnet.** „spätestens innerhalb von zwei Jahren nach dem im Abs. 4 genannten Zeitpunkt“. Beide Lesarten (Liefertag, letzter Liefertag) lassen sich rechnen: `ja`, wenn beide ja sagen, `nein`, wenn beide nein sagen, sonst `offen`. Wien hat die Frist gerechnet.

**K3-6 § 51 Abs 3 Satz 5 Oö. POG fehlt.** „zwei Wochen nach Zustellung der Zahlungsaufforderung bzw. des Bescheides fällig, wenn aus Billigkeitsrücksichten nicht andere Zahlungsbedingungen festgesetzt sind“. Die Entscheidung dazu steht unter „Rechtsprechung“ (VwGH 2010/10/0006), gerechnet wird nichts, und unter „Nicht modelliert“ fehlt es. `zinsenAlsSchulerhaltungskosten` (`Cluster.lean:87`) gibt im Gegenzug nur seine Eingabe zurück.

**K3-7 Übersichtsseiten (höchstens fünf, Vorschlag):**
1. Meldepflichten: Krank im Urlaub, Kärnten: nach dreitägiger Krankheit unverzüglich mitteilen, beim Dienstantritt Zeugnis, sonst keine Gutschrift (§ 76 Abs 2 K-DRG).
2. Fristen/Meldepflichten: Betriebe der oberen Klasse, Stmk und NÖ: Informationen spätestens drei Monate vor Inbetriebnahme oder Änderung (jeweils § 8 Abs 4).
3. Fristen: Karenzurlaub zur Pflege eines behinderten Kindes über drei Monate: Antrag zwei Monate vorher (§ 79a Abs 5 K-DRG; `antragPflegeKindRechtzeitig` ist schon da).
4. Altersgrenzen: Pflegefreistellung Kärnten, zweite Woche und Spitalsbegleitung bis zum 12. Lebensjahr (§ 80 Abs 1 lit c, Abs 2a K-DRG).
5. Beträge: Zweckzuschuss ganztägige Schulform Stmk, 30 Euro je Schüler und Öffnungstag, 600 bis 3.000 Euro je Gruppe, Nachweis bis Ende des Unterrichtsjahres (§ 37a StPEG).
Eine Altersgrenze „Urlaub ab 43“ gibt es nicht (das Gesetz stellt auf 28 Jahre Dienstalter ab).

**K3-8 Spannung zum Unionsrecht fehlt (nicht am Urteil geprüft).** § 71 Abs 2 rechnet das Ausmaß nach dem Jahresdurchschnitt neu. Die EuGH-Rechtsprechung zum Übergang Vollzeit → Teilzeit (etwa C-486/08) schützt bereits erworbenen Urlaub, auch aus demselben Jahr. Unter `## Spannungen` prüfen und eintragen.

## K4 (Text)

**K4-1 Fragen.**
- `frage_ktn_fruehkarenz_partnerin` (`Fragen/KtnDienstrechtUrlaub.lean:54`): es fehlt „ohne Bezüge“ (§ 79c: „Urlaub unter Entfall der Bezüge“) und die Meldung spätestens vier Wochen vorher. Beides vor dem Merge ergänzen.
- `frage_stmk_zuschuss`: „Sie führen … eine Gruppe“; Anspruch hat der Schulerhalter.
- `frage_ktn_urlaub_frist`: „darauf hingewiesen“ ist schwächer als § 74 Abs 2 („rechtzeitig, unmissverständlich und nachweislich … hinzuwirken“).
- `frage_ktn_sabbatical_beginn`: nennt die Übergangsgruppe (§ 15b, vor dem 31. März 1966 geboren: sechs Monate) nicht.
- `frage_ktn_schwiegermutter`: „gibt es sie nicht“ liest sich auf die Schwiegereltern bezogen; besser „gibt es die Freistellung nicht“. Pflegekarenz (§ 79a) wäre ein zweiter Weg.
- `frage_stmklpvg_vier_ab_5001`: „So ist der Wortlaut hier gelesen; eine Gerichtsentscheidung … wurde nicht gefunden“ redet über die Arbeit; kürzen.
- Ähnliches Muster im Befund `site/beitraege/befunde/StmkLPVG.md`: „das das Modell nicht nachrechnet“.

**K4-2 Zu viele Fragen.** PAKET.md: 3 bis 6 je Datei. Pflichtschulen hat 8, Notfallpläne 7.
Behalten (Alltag): Krankheit im Urlaub, Verfall (eine von zwei), Schwiegermutter, Frühkarenz, sprengelfremder Antrag, Mindestzahl, Deutschförderung, Wohnung in Wien, Datenlöschung.
Weg: `frage_ktn_urlaub_ohne_hinweis` (in `…_frist` einbauen), `frage_stmk_cluster`, `frage_stmk_privatschule`, `frage_stmk_zuschuss`, `frage_noe_ueberpruefung`, `frage_noe_auflage`, `frage_stmklpvg_zwei_drei`.

**K4-3** `karenzEnde` mit `pflegeBehindertesKind` gibt „spätestens“ nach dem Alter des Beamten, auch wenn der 40. Geburtstag des Kindes (§ 79a Abs 1 Z 1) früher liegt. Steht im Docstring, die Ausgabe führt trotzdem in die Irre.

**K4-4** Die Kärntner Köpfe und die Fragendatei nennen „Fassung am 31. Dezember 2026“. Die RIS-Liste zum 1. Jänner 2027 zeigt §§ 69 bis 82 unverändert; Datum nachziehen.

**K4-5** `Grundlagen/Pflichtschulcluster.lean` sollte die gemeinsame Quelle nennen: § 5a PflSchErh-GG (NOR40196865). Abs 2 bis 4 decken sich mit § 10a StPEG und § 27b Oö. POG; kein Widerspruch.

## Wortvergleich

| Funktion(en) | Stelle | Ergebnis |
| --- | --- | --- |
| `jahresausmass`, `dienstalterErreicht` | § 70 Abs 1, 5 | stimmt |
| `begonneneMonate`, `gekuerzt`, `aufrunden` | § 70 Abs 2 bis 4 | stimmt |
| `anteilig` | § 71 Abs 1 | stimmt (keine Rundung, `none`) |
| `nachVertragsdienst` | § 72 Abs 1 | stimmt |
| `verbrauchGrenzeEingehalten` | § 73 Abs 2, § 72 Abs 1 | K2-1 |
| `verfallEnde`, `verfallen` | § 74 | stimmt |
| `gutschrift` | § 76 Abs 1 bis 4 | stimmt; Abs 5 K3-3 |
| `behinderungStunden` | § 77 | stimmt (40/50/60 am HTML geprüft) |
| `karenzurlaubNichtAusgeschlossen`, `karenzEnde`, `anrechenbareMonate`, `abberufung` | § 79 | stimmt; K4-3 |
| `gaenzlichBeansprucht`, `pflegekarenzDauer`, `pflegekarenzZulaessig`, `antragPflegeKindRechtzeitig` | § 79a | stimmt |
| `anspruchKind`, `anspruchAngehoerige` | § 79a Abs 1 | K2-2 |
| `hospizErst`, `hospizGesamt`, `hospizWeitere`, `rueckkehrAb` | § 79b | stimmt; K3-2 |
| `fruehHoechstTage`, `imDrittenMonat`, `kindUnterZwei`, `meldungRechtzeitig` | § 79c | stimmt (Altfassungen nicht nachgelesen) |
| `pflegeKreisLitA`, `begleitungAlter`, `restStunden`, `umgerechnet`, `alterZweiteWoche` | § 80 | stimmt (Altfassungen Abs 1, 6 stichprobenweise geprüft) |
| `zweiteWoche` | § 80 Abs 2a, 6 | K2-2 |
| Sabbatical-Funktionen | § 82, Anlage 11 | stimmt; K3-4 |
| `foerderung`, Berufsschulfunktionen | Oö. § 3b, 3c, 25 | stimmt |
| Cluster (beide Länder) | § 27b, § 10a | stimmt |
| `antragRechtzeitig`, `abs4`, `abs5`, `entscheidung`, `entscheidungsfristLaeuft`, `erhalterZustimmungNoetig`, `einigungGueltig` | § 47 | stimmt |
| `bewilligungsfrei` | § 47 Abs 1, 2 | K2-4 |
| `netto`, `beitrag`, `berufsschulBeitrag`, `einspruchRechtzeitig`, `festsetzung`, `vorauszahlung`, `kopfquoteHoechst` | §§ 51, 52 | stimmt; K3-6 |
| `zuschussCent`, `infrastrukturSchwelle`, Ausschussfunktionen | §§ 37a, 33, 46, 47 | stimmt |
| `mitverwendung`, `auslagerung` | § 53 Abs 2, 3, 6 | stimmt |
| `widmungAufhebbar` | § 53 Abs 2, 5 | K2-3 |
| `planNoetig` (3 Länder), `planRechtzeitig` (Wien) | Wien §§ 9, 9a; Stmk §§ 8, 8a, 8b; NÖ §§ 8, 9 | stimmt; K3-5 |
| `informationenRechtzeitig`, `auflageReicht`, `ueberpruefungFaellig`, `nachbarInformieren` | § 8 Abs 4, 6, 7/8, 9 | stimmt |
| `zulaessig`, `besteht`, `anschlagAbnehmbar`, `loeschungUeberfaellig` | Wien §§ 20, 24 Abs 6 | stimmt |
| `landesFreigestellt`, `dHondt`, `freistellungen` | Stmk LPVG § 22 Abs 3 bis 5 | stimmt; kein zu frühes oder zu spätes `none` gefunden |

## Übrige Prüfungen

- Werkzeuge: `stellen.py --streng` 0 Fehler (siehe aber K3-1), `stellen.py` 0 Fehler, `kernlogik.py` 0 harte Verstöße (keine neuen stillen Voreinstellungen), `zitate.py --offline` 4 Treffer in `site/module.md` außerhalb der neuen Zeilen, `hinweise.py` 0. `vorpruefung.py`: 6 Hinweise „keine Übersichtsseite“ (K3-7).
- Satznamen: nicht alle mit Gesetzespräfix, aber keine gleich lautenden Namen in anderen Modulen gefunden.
- `stand/`: nur Zusätze, keine gelöschten Zeilen. Vier der Gesetzesnummern gibt es auch in anderen Ländern; jede Datei führt ihr Land, keine Vermischung.
- Rechtsprechung: VwGH Ro 2023/10/0004, 2002/10/0149 (samt Stammsatz 92/10/0362), 2010/10/0174, 2010/10/0006 am Rechtssatz geprüft; Aussagen gedeckt.
- Mitgelieferte Reviews, Stichprobe von sechs behobenen Punkten (erstes Kalenderjahr bei § 72; § 79a Abs 2; kurze Mitverwendung; Privatschule bei Entwidmung; Anschlag am 43. Tag; Gleichstand ohne Los): alle im Code.
- Fehler der konsolidierten Fassung (`site/ris-abweichungen`): keiner gefunden, der eine Rechtsfolge trifft.

## Nicht geprüft

- Lean nicht gebaut.
- Rest der Fragen-Beweise nur gelesen.
- Früher geltende Fassungen außer § 80.
- Stmk LPVG § 4 (17 Mitglieder, Mindestmandate): Abruf ohne Treffer.
- Landesgesetzblätter 70, 72, 92/2026 nicht selbst gelesen.
- Entscheidungen zum K-DRG, Suche nach Urteilen zu den anderen Gesetzen.
- Urlaubsersatzleistung und Dienstrecht der Vertrags- und Gemeindebediensteten (außerhalb des Pakets).
- Verordnungen zu Stmk § 8 Abs 10 und § 53 Abs 3; § 8 PflSchErh-GG (neu ab Februar 2026) gegen § 47 Oö. POG.
