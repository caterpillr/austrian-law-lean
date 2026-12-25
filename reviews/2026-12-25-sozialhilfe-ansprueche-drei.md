# Review: Sozialhilfe-Ansprüche NÖ, Burgenland, Salzburg (Zweitleser, 25. 12. 2026)

Zuerst blind aus dem Gesetzestext beantwortet, dann verglichen. Abweichung nur bei `fehler_der_behoerde`, `salzburg_offen` und Sbg nicht § 17, Hilfe 2015, geltend 18. 7. 2020. Alle übrigen Antworten und Grenztage stimmen. Nicht selbst gebaut.

## Klasse 1: falsches Ergebnis oder falsche Rechtsaussage
1. **`BgldSHG/Ansprueche.lean`, „Geltungsbeginn“; `BgldSHG/Ersatz.lean`, gleicher Abschnitt** (auch Prüfblatt: „§ 48 nur Bescheide gelten weiter“). Behauptet, § 48 regle das Übergangsrecht für Ersatz und Rückerstattung nicht. Falsch: § 48 Abs 7: „Für Verfahren über den Kostenersatz, die Rückerstattung oder die Einstellung betreffend Leistungen, die … vor Inkrafttreten dieses Gesetzes gewährt wurden, gelten die Bestimmungen des Bgld. SHG 2000 … weiterhin.“ Vorschlag: beide Absätze ersetzen, § 48 Abs 7 zitieren, `@key p48/abs7`; `none` mit „Bgld. SHG 2000“ begründen.
2. **`SbgSHG/Ansprueche.lean`, `fristEnde`; `Fragen`, `salzburg_offen`.** Hilfe vor und Geltendmachung ab 18. 7. 2020 ist immer `.offen`, auch wo feststeht: `fristEnde true 2015 2026` (alt und neu fünf Jahre, abgelaufen), `fristEnde true 2018 2021` (beide: läuft). Außerhalb § 17 war Hilfe 2015 seit 1. 1. 2019 abgelaufen; VwGH 2012/10/0239 (22. 4. 2015) sagt dazu »verjähren«. Die Neufassung ordnet kein Wiederaufleben an. Vorschlag: was bis 17. 7. 2020 nach alter Fassung abgelaufen war, bleibt `.abgelaufen` (Lesart benennen); § 17 nach beiden Fassungen gleich rechnen; `.offen` nur für damals noch laufende Fristen außerhalb § 17. Frage und Antwort ändern („Ja, verfallen“, ohne Hemmung, Unterbrechung, Sicherstellung).
3. **`SbgSHG/Ansprueche.lean`, `fristAlt`, `fristEnde`, `frist_frueher_kuerzer`.** Alte Fassung § 45 Abs 1 letzter Satz: „Ersatzansprüche, die gemäß § 8 Abs. 4 sichergestellt sind, unterliegen nicht der Verjährung.“ Fehlt ganz, auch unter „Nicht modelliert“; `fristEnde false 2015 2019 = .abgelaufen` ist für gesicherte Ansprüche falsch oder mindestens offen. Vorschlag: Parameter `sichergestellt` (dann `.offen` oder `.laeuft`), Annahme in `salzburg_alt` nennen.
4. **`BgldSHG/Ansprueche.lean`, `rueckerstattung`; `Fragen`, `fehler_der_behoerde`.** § 20 Abs 4 gilt allgemein („Die Rückerstattung zu Unrecht empfangener Leistungen darf nicht vorgeschrieben werden, wenn 1. … ohne Verschulden … und … gutgläubig“). Das Modell verwirft `verboten`, sobald keine Anzeigeverletzung vorliegt: `rueckerstattung t false .ja = none`. Der Fall der Frage (Rechenfehler der Behörde, alles gemeldet) ist bei Gutgläubigkeit ein feststehendes Nein. Vorschlag: `verboten = .ja` ergibt `some .nein`, sonst `none`; Antwort „Nein, wenn gutgläubig empfangen (Abs 4 Z 1)“; Docstring von `rueckerstattung_andere_ursache` („auch die Wertungen des Abs 4“) berichtigen.

## Klasse 2: fehlende Voraussetzung, überzogene Aussage
5. **NÖ `geltendmachbar .rueckerstattung`, `rueckerstattung_ohne_frist`.** § 35 Abs 4 sagt nur, Abs 1 und § 32 Abs 1 blieben unberührt, nicht dass es keine Frist gibt. `some .ja` „für jedes spätere Jahr“ ist zu viel. Vorschlag: Ergebnis als „§ 35 Abs 1 hindert nicht“ benennen oder `.offen`.
6. **Bgld, „Die Funktionen mit einem Datum antworten für die Zeit davor mit `none`“.** Falsch für `uebergangAb`, `kostentagErsatzfaehig`, `dieselbeHilfe`. Ebenso NÖ `rueckwirkend` (Kostenersatz ohne Leistungstag, trotz § 50 Abs 4). Vorschlag: Gate ergänzen oder Satz einschränken.
7. **Bgld `beitragsBasisCent` (`@key p8/abs1`).** Fehlen: gesetzlich oder vertraglich unterhaltspflichtig, „im Rahmen ihrer Unterhaltspflicht“, „in den Fällen des § 7 Abs. 1“, keine Anrechnung nach § 7 Abs 3. Vorschlag: als Eingaben aufnehmen oder als Annahmen nennen.
8. **Sbg `uebergangCent`.** § 44 Abs 1 verlangt Ansprüche, „aus denen er seinen Lebensbedarf ganz oder teilweise decken kann“; NÖ hat `dientDemBedarf`, Salzburg nicht.
9. **Sbg `weiterEntfernteAusgenommenAlt`, `ausgeschlossenAlt`.** Erstere liefert `some true` trotz „vorbehaltlich § 44a“ (ungeprüft); letztere hat kein Datum und gilt so scheinbar auch heute, obwohl der Kopf Wahl nach dem Datum ankündigt. Vorschlag: § 44a als Wertung; Datum und `Option`.

## Klasse 3: Modellierung
10. Bgld `beitragAbsehen` ist die Identität (AGENTS: kein Modell); Abs 5 („ist … abzusehen, wenn“) mit Beitrag verknüpfen oder streichen.
11. NÖ `rueckwirkend … false = some 0`: Für Leistungen ohne Rechtsanspruch schweigen §§ 31, 37; besser `none`.
12. `weiterEntfernteAusgenommenAlt` hat keinen Verwandtschaftsparameter, ist also eine Konstante je Datum.

## Klasse 4: Prosa und Kleines
13. `Faelle`, `strafe_noe`: Tattag 17. 8. 2026 ist der letzte rechtzeitige Tag; Übertretung erst ab 18. 8.
14. `fristKrankenhaus_nie_kuerzer` beweist nur `frueh`, nicht `spaet`; Docstring „endet nie vor“ entsprechend ergänzen.
15. `rueckwirkend_unerheblich` und `rueckerstattung_andere_ursache` entfalten nur die Definition, stehen aber in Befunden bzw. Modultabelle; als „ausgewiesen“ kennzeichnen.
16. `arbeitslosengeld_nachzahlung`: Die Frist des § 35 Abs 1 (drei Jahre) als Annahme nennen.
17. Randtage: § 26 Abs 2 offen, § 24 Abs 4 (`uebergangAb`, „Ab diesem Tag ja“) fest einschließend; angleichen oder als Lesart nennen.

## Lesarten, Prüfblatt
Bestätigt: Revision `none`; § 37 ohne Deckel; § 38 Abs 4 verkürzt nie; § 26 Randtage offen; 90-Tage-Zählung (89 gleiche Hilfe, 90 nicht). § 44 Abs 2 auch beim Übergang: vertretbar, weil benannt und mit Gegenlesart. Sbg-Mischfall: zu weit (Nr. 2).
„Kein Einfluss“ nachgelesen: NÖ § 26 (Kürzung bei Nichterfüllung, ändert keinen Anspruch), Bgld § 45 (Amtshilfe), Sbg § 47 (keine Ersatzregel): zutreffend. § 48 Bgld ist dagegen falsch eingeordnet (Nr. 1).
Abfrage `SHG Slbg 1975 §44` (VwGH) wiederholt: 4 Treffer, wie angegeben. Nicht abgefragt war `§45`: 1 Treffer (2012/10/0239), gehört in den Kopf.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | Stimmt. § 48 Abs 7 gelesen, in beiden Köpfen und im Prüfblatt berichtigt; datierte Funktionen geben vor dem 1. 10. 2024 `none`. |
| 2 | Übernommen: § 17 rechnet nach beiden Fassungen gleich, vor 2020 Abgelaufenes bleibt abgelaufen (Lesart im Kopf), nur sonst `offen`. Die Frage `salzburg_offen` handelt jetzt von Hilfe 2018, die damals noch lief. |
| 3 | Stimmt. Eingabe `sichergestellt`, Satz zitiert; im Mischfall `offen`; Annahme in `salzburg_alt` genannt. |
| 4 | Stimmt. Festes Verbot ergibt `some .nein`; Frage und Antwort geändert. |
| 5 | Funktion heißt `dreijahresfristLaesstZu`; Antwort der Frage sagt nur, dass § 35 Abs 1 nicht hindert. |
| 6 | `uebergangAb` und `kostentagErsatzfaehig` prüfen das Datum, `rueckwirkend` (NÖ) hat einen Leistungstag; der Satz im Kopf nennt die Funktionen ohne Datum. |
| 7 | Unterhaltspflicht, § 7 Abs 1 und § 7 Abs 3 sind Eingaben; Umfang der Unterhaltspflicht steht unter ‚Nicht modelliert‘. |
| 8 | Eingabe `dientLebensbedarf`. |
| 9 | § 44a ist eine Wertung; beide Funktionen haben ein Datum und geben außerhalb der früheren Fassung `none`. |
| 10 | `beitragAbsehen` gestrichen; § 8 Abs 5 steht unter ‚Nicht modelliert‘. |
| 11 | Ohne Rechtsanspruch `none`. |
| 12 | Mit 9 erledigt: Die Funktion liest die Tatsache `weiterEntfernt` und die Wertung zu § 44a. Die Einordnung des Grades bleibt Eingabe. |
| 13 | Tattag 18. 8. 2026. |
| 14 | Der Satz zeigt jetzt beide Enden. |
| 15 | Als ausgewiesen gekennzeichnet, aus Befunden und Modultabelle genommen. |
| 16 | Annahme in der Frage genannt. |
| 17 | § 24 Abs 4 steht als Lesart im Kopf. |

Zum Prüfblatt: die Abfrage zu § 45 (2012/10/0239) steht jetzt im Kopf des Salzburger Moduls.
