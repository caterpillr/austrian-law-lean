# Review VbVG Paket 1 (§§ 8–18, 20–31, Art 24), Stand 4ac32dd47

Geprüft gegen den RIS-Text (geltend und alle Vorfassungen), die ErläutRV 994 BlgNR 22. GP, StPO §§ 25, 36, 409 und Entscheidungen im Volltext. Nichts gebaut, keine Mutation, kein Gate.

**Urteil: nach kleinem Fix.** Die Fehler liegen an wenigen Stellen; Nr. 1 und 2 sind falsche Ergebnisse.

## Befunde

1. **Klasse 1 – § 15 Abs 2 Satz 2 (p15/abs2/satz2), Verfahren.lean:167.** `vbvgZustaendigkeit` gibt bei inländischem Sitz stets `.sitz`; der Tatort kommt nicht vor. Die §§ 25 Abs 2 und 36 Abs 3 StPO, die § 15 Abs 2 „mit der Maßgabe“ anwendet, greifen erst, wenn der Tatort (dann Erfolgsort) nicht zuständigkeitsbegründend ist: § 36 Abs 3 StPO „in dessen Sprengel die Straftat ausgeführt wurde“. ErläutRV zu § 15: eine Änderung sei ‚nur insofern erforderlich‘, als an Wohnsitz oder Aufenthalt angeknüpft wird. Richtig: Tatort und Erfolgsort als vorrangige Eingabe, Sitz/Betrieb/Niederlassung nur als Ersatz für den Wohnsitz; Test und Doc anpassen (Ermittlung: auch § 25 Abs 1 und 3).
2. **Klasse 1 – § 27 Abs 1 Satz 2 mit Abs 2 und 3, Vollstreckung.lean:56.** `vbvgEinbringung` ist nach 14 Tagen ohne Zahlung `true`, auch wenn der Vorsitzende aufgeschoben oder Raten gewährt hat (etwa OLG Linz 7Bs6/25v: Raten über rund 19 Monate). Richtig: Aufschub/Raten und Terminsverlust als Eingabe, oder die Funktion ausdrücklich auf ‚ohne Aufschub‘ beschränken.
3. **Klasse 2 – § 22 Abs 2 und 3, Hauptverfahren.lean:127 und Fragen/Verband.lean:108.** `vbvgNachUrteil` und die Frage unterscheiden nur Schuld- und Freispruch des ganzen Urteils. Wird bei mehreren Angeklagten wegen derselben Tat einer schuldig gesprochen, läuft Abs 2 ohne Erklärung weiter (ErläutRV zu § 22: ‚Freisprüchen (aller) natürlichen Personen‘). Die Antwort „darf sie die Firma dafür nicht mehr verfolgen“ ist dann falsch; der Zusatz nennt nur ‚eine andere Tat‘. Richtig: je Tat rechnen und in der Frage annehmen, dass niemand sonst wegen dieser Tat schuldig gesprochen wurde.
4. **Klasse 2 – § 11, Rechtsnachfolge.lean:102 und Frage `frage_rueckgriff`.** Die Materialien nennen ausdrücklich Weisungskosten, Diversionsleistungen und **Verteidigungskosten** als vom Ausschluss erfasst. Modul und Frage sagen nur ‚Sanktion oder Folge‘ und ‚für andere Schäden sagt § 11 nichts‘; Verteidigungskosten liest man so als anderen Schaden. Richtig: die drei Beispiele in Doc und Frage, mit Fundstelle.
5. **Klasse 2 – § 20 Satz 1, Sicherung.lean:55.** Die Materialien sagen: gesichert wird nur, ‚soweit nicht mit bedingter Nachsicht zu rechnen ist‘. Die Funktion ordnet bis zur ganzen „erwarteten Buße“ an und lässt die Frage in den Spannungen offen, ohne `offen` zu geben. Richtig: Parameter als ‚erwarteter nicht bedingt nachgesehener Teil‘ definieren (oder für den bedingten Teil `offen`); die Lesart steht auch nicht in der Berichtstabelle.
6. **Klasse 2 – § 18 Abs 1 Satz 2, Verfolgungsermessen.lean:60.** `aufwandUnverhaeltnis : Bool`, obwohl „beträchtlichen Aufwand“ und „offenkundig außer Verhältnis“ Wertungen sind; ein offener Aufwand lässt sich nicht ausdrücken. Richtig: `Wertung`.
7. **Klasse 2 – § 15 Abs 1 Satz 1, Verfahren.lean:146.** Der erste Satzteil (Zuständigkeit für die natürliche Person begründet die für den Verband, RS0133396) wird nirgends gerechnet, steht auch nicht unter ‚Nicht modelliert‘; die Stelle gilt nur über die Führung als erfasst.
8. **Klasse 2 – § 28 Abs 1, Geltung.lean.** Dass das Gesetz nur Taten ab dem 1. Jänner 2006 trifft (§ 12 Abs 1 VbVG mit §§ 1, 61 StGB), rechnet kein Modul, und ‚Nicht modelliert‘ sagt es nicht. Funktionen ohne Datum antworten für alte Tage wie heute. Mindestens offenlegen.
9. **Klasse 3 – Echo-Funktionen.** `vbvgPrivatanklage` (Verfahren.lean:91), `vbvgKontenauskunft` (Vollstreckung.lean:63) und `vbvgUeberwachungsersuchen` (Hauptverfahren.lean:206) geben ihre Eingabe hinter einem Stichtag zurück; die Sätze darüber prüfen nur das Datum. Entweder Voraussetzungen rechnen oder als Stichtagsfunktion kennzeichnen.
10. **Klasse 3 – AllgemeineStrafgesetze.lean:77.** `vbvgVollstreckbarBis_80` ist `rfl` und nicht als Ausrollen gekennzeichnet (AGENTS.md).
11. **Klasse 3 – § 8 Abs 2, Weisungen.lean:66.** `vbvgWeisungZulaessig … .schadensgutmachung` ist `ja`, auch wenn nichts mehr offen ist („soweit dies noch nicht erfolgt ist“), im Widerspruch zu `vbvgWeisung_pflichtrest … = none`.
12. **Klasse 4 – § 22 Abs 3, Spannung.** Sie ist echt und gehört als `### …` mit `**Art:** Gerichte` hinein (so erscheint sie auf der Spannungsseite). Dazu: die Stelle in 15Os67/22z [112] ist beiläufig (eine Antragstellung wurde dort anders bejaht, [113]).
13. **Klasse 4 – alle zehn Modulköpfe.** Kein **Befund**, kein Abschnitt ‚## Befunde‘; die Spannungen sind Aufzählungen ohne die vorgeschriebene Form (Wortlautfragen unter fettem Einleitungssatz, Rechtssatz-Spannungen mit ‚###‘ und ‚Art‘).
14. **Klasse 4 – Rechtssätze.** Nicht eingeordnet, obwohl im Paket geliefert: RS0133395, RS0133393, RS0134214, RS0131120, RS0130765, RS0131921, RS0134461, RS0133814. RS0143782, RS0130506, RS0133675, RS0133674 stehen ohne oder mit unvollständiger Einordnung (Tabelle unten).
15. **Klasse 4 – § 9 Abs 4 Satz 1, Widerruf.lean:96.** `beiGemeinsamerNichtNachgesehen` sagt nicht, ob der schon unbedingte Teil beider Bußen mitzählt. Zählt er mit, ist `min` zu hoch. Richtig: ‚von den nachgesehenen Tagessätzen‘.
16. **Klasse 4 – §§ 21 Abs 2/3, 26 Abs 2.** `none` vor 2008, obwohl § 21 Abs 3 Satz 1 gar nicht geändert wurde, Abs 2 nur ‚Anklage‘ zu ‚Anklageschrift‘, und das Ersuchen des Gerichts nach § 26 Abs 2 alt gleich möglich war.
17. **Klasse 4 – `frage_rueckgriff`.** ‚auch wenn ein Vertrag das anders vorsieht (OGH 1Ob200/23b)‘: Der Fall betraf einen Anspruch gegen eine Rechtsanwältin oder einen Rechtsanwalt; der Satz zum Vertrag ist beiläufig und aus der Literatur übernommen. So sagen.

## Werkzeuge

* `stellen --streng`: 66/66 Absätze, 101/101 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise; 14 Rechtssatz-Zitate geprüft.
* `zitate_gate`: keine Meldung zu VbVG. `kernlogik`: 0 harte Verstöße, die 2 Warnungen liegen außerhalb des Pakets.
* doppelte Satznamen, Namen in Spannungen: keine.
* Mutation (Berichte des Autors gelesen, nicht neu gelaufen): die Angaben im Paketbericht stimmen mit den Logs überein.

## Wortvergleich (eigene Tabelle)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `vbvgWeisungZulaessig` | § 8 Abs 1, 3 | Abs 3 stimmt (Zustimmung, drei Arten, Zweck); ‚soweit‘ aus Abs 2 fehlt (Nr. 11) |
| `vbvgWeisung_pflichtrest` | § 8 Abs 2 | stimmt |
| `vbvgProbezeittat`, `vbvgWiderrufFall`, `vbvgWiderruf` | § 9 Abs 1, 2 | stimmt (Verurteilung, Tatzeit samt Satz 2, förmliche Mahnung, ‚geboten‘) |
| `vbvgProbezeitVerlaengerung`, `vbvgNeueWeisungen` | § 9 Abs 3 | stimmt |
| `vbvgWiderrufZusatz` | § 9 Abs 4 S 1 | Parameter unklar (Nr. 15) |
| `vbvgProbezeitZusammentreffend` | § 9 Abs 4 S 2 | stimmt in der offengelegten Lesart; Teilwiderruf wird wie Vollwiderruf behandelt (nicht erklärt) |
| `vbvgTrifftNachfolger` | § 10 Abs 1, 2 | stimmt |
| `vbvgGeldbusseVollstreckbar`, `vbvgFolgeZuordenbar` | § 10 Abs 3 | stimmt |
| `vbvgRueckgriff` | § 11 | Wortlaut stimmt; Umfang unvollständig erklärt (Nr. 4) |
| `vbvgStrafgesetzGilt`, `vbvgInlandsbezug` | § 12 Abs 1, 2 | stimmt |
| `vbvgVollstreckungsfrist`, `vbvgVollstreckbarBis` | § 12 Abs 3 | stimmt |
| `vbvgVerfolgungspflicht` | § 13 Abs 1 S 1 | stimmt |
| `vbvgPrivatanklage` | § 13 Abs 2 | Echo (Nr. 9) |
| `vbvgBegriff`, `vbvgVerfahrensvorschriftGilt` | § 14 Abs 1, 3 | stimmt, auch die alte Fassung; `none` bei `.anderer` heißt zweierlei |
| `vbvgFuehrung` | § 15 Abs 1, 2 S 1 | Führung stimmt; Zuständigkeit fehlt (Nr. 7) |
| `vbvgZustaendigkeit` | § 15 Abs 2 S 2, 3 | **falsch** (Nr. 1) |
| `vbvgEigeneHaendeOrgan` | § 16 Abs 1 | stimmt |
| `vbvgAmtsverteidiger`, `vbvgBestellungEndet`, `vbvgBekanntgabeAnNachfolger` | § 16 Abs 2, 3 | stimmt |
| `vbvgAlsBeschuldigter`, `vbvgFehlendeBelehrungen` | § 17 | stimmt |
| `vbvgVerzichtbar`, `vbvgGeboten`, `vbvgAbsehenZulaessig` | § 18 | Bool statt Wertung (Nr. 6), sonst stimmt |
| `vbvgBeschlagnahme` | § 20 S 1 | Nr. 5, sonst stimmt |
| `vbvgAntragsform`, `vbvgAntragsweg` | § 21 | stimmt (Nr. 16) |
| `vbvgNachUrteil` | § 22 Abs 2, 3 | Nr. 3 |
| `vbvgErklaerungRechtzeitig`, `vbvgSelbststaendigNachFreispruch` | § 22 Abs 3 | stimmt |
| `vbvgNichtigNachAbs4` | § 22 Abs 4 | stimmt |
| `vbvgAbwesenheit` | § 23 | stimmt |
| `vbvgWiderrufZustaendig` | § 25 | stimmt |
| `vbvgVerstaendigungspflicht`, `vbvgUeberwachungsersuchen` | § 26 | stimmt; zweite ist Echo |
| `vbvgZahlungsfristEnde` | § 27 Abs 1 S 1 | stimmt (Annahme § 84 StPO) |
| `vbvgEinbringung` | § 27 Abs 1 S 2 | **unvollständig** (Nr. 2) |
| `vbvgKontenauskunft` | § 27 Abs 1 S 3 | Voraussetzung entspricht § 409 Abs 2 S 2 StPO; Echo |
| `vbvgAufschub`, `vbvgRaten`, `vbvgLetzteRateSpaetestens`, `vbvgTerminsverlust` | § 27 Abs 2, 3 | stimmt |
| `vbvgArt24` | Art 24 | stimmt |

## Zusatzfragen

1. **Übergangsrecht.** An der Fassungsliste geprüft: § 28 Abs 2 bis 4 und die Grenztage stimmen. §§ 8–12, 18, 24, 29, 30 unverändert seit 2006; §§ 23, 25 nur sprachlich; § 27 alt ohne Satz 3; § 17 Abs 1 S 1 unverändert. § 22 hat laut RIS seit 29. Dezember 2007 eine neue Fassung (nur ‚Umstände‘/‚Umständen‘), § 31 seit 1. November 2025; beides ohne Folge. § 28 selbst und Tatzeit: Nr. 8. Für alte Tage sind die undatierten Funktionen ab 2006 richtig, davor ohne Aussagewert. Art 24: Die Lesart trägt; die RIS-Anmerkung nennt die §§ 1, 13–17, 19–23, 25, 26, die Gründe sind die fünf, der Stichtag 1. Jänner 2008 folgt § 28 Abs 2; die Beschränkung auf ‚Strafbestimmungen‘ ist offengelegt.
2. **§ 8.** Pflichtweisung nur bei bedingter Nachsicht trägt; die Materialien lehnen eine ‚völlige Loslösung der Weisungen von der bedingten Nachsicht‘ ab (im Modul nicht genannt, wäre die beste Stütze). Abs 3 stimmt. `offen` für anderes ist vertretbar, die Materialien sprechen aber von ‚zwei Arten von Weisungen‘; das gehört dazugeschrieben.
3. **§ 9.** Siehe Tabelle. ‚Mutwillig‘ fehlt zu Recht (anders als § 53 Abs 2 StGB). Abs 4 S 1 weicht bewusst von § 55 StGB ab (Teilwiderruf, Materialien). Der Fünfjahresbeginn ist wie im StGB-Modul gewählt und offengelegt.
4. **§§ 10, 11.** § 10 in Ordnung. 1Ob200/23b (OGH, gelesen): Rückgriff auf Entscheidungsträger und Mitarbeiter aus jedem Rechtsgrund ausgeschlossen (beiläufig); gegen die Rechtsberatung kein Ersatz der Buße wegen der Beratung zur Tat, aber möglich bei unterlassenem Hinweis auf tätige Reue oder Kronzeugenregelung. 12Os67/25g (OGH, gelesen): wegen § 11 keine Haftungsbeteiligung. Ausgeschlossen sind Buße und andere Folgen samt Verteidigungskosten (Nr. 4); Schadenersatz an Geschädigte und Steuern sind keine Folgen nach dem VbVG. Kapitalgesellschaftsrechtliche Haftung ist für diese Posten mit ausgeschlossen (‚jede Rechtsgrundlage‘). Frage: Nr. 4 und 17.
5. **§ 12.** In Ordnung; Anschluss an § 59 Abs 2 und § 60 StGB plausibel (Annahme offengelegt). Die Verdrängung der §§ 4, 12–16, 19, 43, 43a, 50, 51, 53, 55 StGB nennen die Materialien namentlich; das Modul könnte sie nennen.
6. **§§ 13–17.** Nr. 1, 7, 9. Verdacht gegen sämtliche Organmitglieder, eigene Hände, Vernehmung und Belehrung stimmen. Die 15 Treffer zu §§ 14 und 15 ändern kein gerechnetes Ergebnis; RS0133396 stützt Nr. 7.
7. **§ 18.** Zwei Schranken: tatsächlich drei Ziffern unter einem Schlussteil, richtig verknüpft; „darf jedoch nicht“ sperrt. § 19 ist über die Eingabe in `VbVG.Ruecktritt` angeschlossen. Nr. 6.
8. **§ 20.** Verdacht, Erwartung, Gefährdung, Antrag, ‚wenn und soweit‘ stimmen; Nr. 5. §§ 109 ff StPO nur verwiesen, zulässig.
9. **§§ 21–26.** § 24 nicht zu modellieren trägt (reine Verweisung). Zum Widerspruch: 13Os40/26w (OGH, 22. Juli 2026) [9] sagt Verschweigung, weder Abweisung noch Einstellung, und lehnt Gegenmeinungen der Literatur ab; 15Os67/22z (OGH, 29. Juni 2023) [112] sagt ‚abzuweisen und das Verfahren einzustellen‘. Es ist wirklich ein Gegensatz zur Rechtsfolge (Nr. 12); eine spätere Entscheidung brachte die Volltextsuche nicht. Die Materialien (Zurückziehung der Anklage, Freispruch) sind richtig wiedergegeben. Die zwölf Rechtssätze: Tabelle.
10. **§ 27.** Nr. 2. Frist und Verschiebung stimmen (15. Dezember 2026). § 409 Abs 2 S 2 StPO passt. ‚§ 409a StPO gilt nicht‘ ist behauptet, nicht begründet: § 409a Abs 1 kennt auch den Aufschub ohne Raten; ob er über § 14 Abs 1 gilt, sollte als offen dastehen. OLG Linz 9Bs100/26h (Lastschriftanzeige, keine Beschwerde) ändert kein Ergebnis, passt aber ins Modul.
11. **Fragen.** Alltagssprache und Länge gut; keine Kollision mit den vorhandenen Fragen. `frage_rueckgriff`: Nr. 4, 17. `frage_freispruch_firma`: Nr. 3. `frage_neue_gesellschaft`: stimmt; ein Satz zum praktischen Vorgehen fehlt.
12. **Nicht modelliert, Volltextsuche.** Die Begründungen tragen (§§ 29–31, §§ 13 Abs 1 S 2, 14 Abs 2, 15 Abs 1 S 2, 16 Abs 2 S 2, 17 Abs 1 S 2, 20 S 2, 21, 22 Abs 1 und 5, 24, 26 Anmerkung). Justiz samt OLG, Entscheidungstexte: § 9: 0; § 10: 5; § 12: 2; § 18: 1; § 20: 1; § 21: 5; § 23: 6; § 24: 17; § 27: 1; § 22 Abs 3: 7; VfGH ‚VbVG‘: 15; VwGH § 30: 0. Gelesen 9Bs100/26h, 9Bs163/25x (Auszug), 31Bs242/24a, 6Ob239/20w (Auszug), 13Os18/24g: keine ändert ein Ergebnis. Die im Modul genannten OLG Wien 30Bs389/25p und OLG Linz 7Bs6/25v sind richtig wiedergegeben.
13. **ausgeschlossen/nicht geregelt/none/offen.** Grundsätzlich sauber. Schwächen: Nr. 5, 6; `none` mit zwei Bedeutungen bei `vbvgBegriff .anderer` und `vbvgWeisung_pflichtrest`; Umkehrschlüsse sind als ‚nicht nach dieser Bestimmung‘ gekennzeichnet. Toter Parameter: nur die Maßnahmenart in § 8 (bewusst). Tage vor 2000: unauffällig.
14. **@key.** Gerechnet, außer: p15/abs2/satz2 (falsch, Nr. 1), p15/abs1/satz1 (halb, Nr. 7), p13/abs2 (Echo). p23 S 2 und p26 Abs 1 (Ausfertigung) stehen nur im Konstruktornamen oder Doc.
15. **Rechtsprechung.** Tabelle unten.
16. **Widersprüche.** Zu §§ 1–7, 19, StGB, FinStrG § 28a (nennt für die Behörde §§ 10, 11, 12 Abs 2) und Fragen/ keine; § 15 Abs 2 widerspricht dem StPO-Recht (Nr. 1). Keine veröffentlichten Ergebnisse geändert. Offene Mängel im Bestand, nur genannt: `VbVG.Geldbusse` und `VbVG.Ruecktritt` rechnen ohne Datum (§ 4 Abs 4 neu seit 1. September 2023, § 19 neu seit 2008).
17. **Werkzeuge, Tests, Köpfe.** Werkzeuge siehe oben; Grenztests sind da (50/51, 100/101, 55/56, 60/61, 6/7, 24/25, Stichtage). Es fehlen Tests zu Nr. 1 und 2, weil die Eingaben fehlen. **Befund** fehlt überall (Nr. 13).

## Rechtsprechung: Einordnung gegen den Text

| Rechtssatz | im Modul bei | passt? |
|---|---|---|
| RS0132555 | § 12 | ja |
| RS0143782 | §§ 13–17 | Text richtig; gehört zu § 22, keine Einordnung |
| RS0130506 | §§ 13–17 | Text richtig; betrifft § 24, keine Einordnung |
| RS0133815 | §§ 13–17 | ja (§ 15 Abs 2 S 1) |
| RS0133157 | §§ 13–17 | ja |
| RS0131631 | §§ 13–17 | ja |
| RS0133396 | §§ 21–26 | Text richtig; die Zuständigkeit wird nicht gerechnet (Nr. 7) |
| RS0133645 | §§ 21–26 | ja |
| RS0133646 | §§ 21–26 | ja für mehrere Taten eines Angeklagten; mehrere Angeklagte nicht erfasst (Nr. 3) |
| RS0143783 | §§ 21–26 | ja |
| RS0133675 | §§ 21–26 | Text richtig, keine Einordnung (Anfechtung, § 24) |
| RS0133674 | §§ 21–26 | Text richtig, keine Einordnung (Feststellungswirkung) |
| RS0135271 | §§ 21–26 | ja |
| RS0135512 | §§ 21–26 | ja (§ 16/§ 24) |
| RS0133395, RS0133393, RS0134214, RS0131120, RS0130765, RS0131921, RS0134461, RS0133814 | fehlen | Nr. 14 |

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Build, kein Gate, keine Mutation, keine Webseite. Nur in den einschlägigen Auszügen gelesen: 1Ob200/23b, 15Os67/22z, 6Ob239/20w, 9Bs163/25x, 7Bs6/25v, 30Bs389/25p. Nicht gelesen: 13Os1/21b, 20Bs287/24p, 21Bs21/25d, 18Bs1/25s, die 15 VfGH-Entscheidungen, die übrigen Treffer zu §§ 21, 23, 24. VwGH nur zu § 30. Die Materialien zu BGBl I 112/2007 und 26/2016.

## Zahl und Zeilen

Klasse 1: 2 · Klasse 2: 6 · Klasse 3: 3 · Klasse 4: 6

1. (1) § 15 Abs 2: Tatort fehlt, `.sitz` oft falsch.
2. (1) § 27: Einbringung trotz Aufschub oder Raten.
3. (2) § 22: Freispruch je Tat und je Person, Frage zu sicher.
4. (2) § 11: Verteidigungs-, Weisungs-, Diversionskosten fehlen.
5. (2) § 20: bedingte Nachsicht nicht berücksichtigt.
6. (2) § 18: Bool statt Wertung.
7. (2) § 15 Abs 1: Zuständigkeit nicht gerechnet.
8. (2) § 28: Tatzeit nicht gerechnet, nicht offengelegt.
9. (3) Drei Echo-Funktionen.
10. (3) `rfl`-Satz nicht gekennzeichnet.
11. (3) § 8 Abs 2: ‚soweit‘ fehlt in der Zulässigkeit.
12. (4) § 22-Spannung mit ‚Art: Gerichte‘.
13. (4) **Befund** und Spannungsform in allen Köpfen.
14. (4) Rechtssätze nicht eingeordnet.
15. (4) § 9 Abs 4: Parameterbeschreibung.
16. (4) `none` vor 2008 ohne Grund.
17. (4) Vertragssatz in `frage_rueckgriff` ist beiläufig.

**Urteil: nach kleinem Fix.**

## Erledigung

Alle 17 Befunde am Normtext geprüft; alle tragen. Gelesen für die Prüfung: §§ 25, 36 StPO, die Fassungen der §§ 21, 26 VbVG vor 2008, §§ 1, 61 StGB,
§ 4 VbVG (Fassung bis 31. August 2023), RV 994 BlgNR 22. GP (zu §§ 8, 9, 11, 12, 15, 20, 22), die zwölf Rechtssätze, 1Ob200/23b und 15Os67/22z.

1. `vbvgZustaendigkeit` rechnet über `StPO.ermittlungszustaendigkeit` und `StPO.ortHauptverfahren`: Tatort, Erfolgsort, dann Sitz bzw. Betrieb statt Wohnsitz, sonst Wien; Zuvorkommen (§ 25 Abs 3 StPO) gegen Wien ist `offen`.
2. `vbvgEinbringung` nimmt den `Zahlungsstand` (ohne Aufschub, Aufschub, Raten); eine Rate im Verzug ist `offen`, zwei führen über `vbvgTerminsverlust` zur Einbringung. § 409a StPO: Behauptung gestrichen, `vbvgAufschubNachP409a` gibt `offen` mit zwei Lesarten.
3. `vbvgNachUrteil` rechnet je Tat über die Aussprüche aller Angeklagten; die Frage nimmt an, dass niemand sonst wegen dieser Tat schuldig gesprochen wurde.
4. `vbvgRueckgriff` nimmt den `Anspruchsgegenstand`; Weisungs-, Diversions- und Verteidigungskosten sind mit Fundstelle ausgeschlossen (Doc und Frage).
5. § 20: Parameter `erwarteterUnbedingterTeil`, Spannung mit Art Materialien.
6. § 18 Abs 1 Satz 2: `aufwandUnverhaeltnis` ist `Wertung`.
7. Neu `vbvgZustaendigkeitGemeinsam` (§ 15 Abs 1 Satz 1, RS0133396).
8. Neu `vbvgTatErfasst` in `VbVG.Geltung` (§ 12 Abs 1 VbVG, §§ 1, 61, 67 StGB).
9. § 13 Abs 2: als Stichtagsfunktion gekennzeichnet, `@nicht-modelliert` statt `@key`. § 26 Abs 2: rechnet Stelle, zuständige Behörde und Gegenstand. § 27 Abs 1 Satz 3: rechnet offene Buße und Annahme über `StPO.kontenauskunftZulaessig`.
10. `vbvgVollstreckbarBis_80` als Ausrollen gekennzeichnet.
11. § 8 Abs 2: die Gutmachung ist nur zulässig, soweit ein Rest offen ist.
12. Spannung zu § 22 Abs 3 im vorgeschriebenen Format (Art Gerichte), mit dem Hinweis, dass 15Os67/22z Rz 112 beiläufig ist.
13. Alle zehn Köpfe haben `## Befunde` und die Spannungen in der vorgeschriebenen Form.
14. Alle genannten Rechtssätze aufgenommen und eingeordnet; RS0143782 und RS0130506 stehen jetzt bei den §§ 21 bis 26.
15. § 9 Abs 4: ‚von den nachgesehenen Tagessätzen‘.
16. § 21 Abs 2 und 3 und § 26 Abs 2 rechnen ab 2006.
17. `frage_rueckgriff`: der Vertragssatz als beiläufig gekennzeichnet, dazu der Satz zur Rechtsberatung.

Zusatzfragen: Materialien zu § 8 und die verdrängten StGB-Bestimmungen in den Köpfen; `frage_neue_gesellschaft` um den praktischen Weg ergänzt; `VbVG.Geldbusse` und `VbVG.Ruecktritt` nennen im Kopf, dass nur die heutige Rechtslage gerechnet ist.

### Geänderte Signaturen (nur Funktionen dieses, noch unveröffentlichten Pakets)

`vbvgZustaendigkeit`, `vbvgAmtsverteidiger` (`List Wertung`), `vbvgNachUrteil`, `vbvgUeberwachungsersuchen`, `vbvgEinbringung`, `vbvgKontenauskunft`, `vbvgRueckgriff`, `vbvgVerzichtbar` und `vbvgAbsehenZulaessig`, `Weisungen.Inhalt.schadensgutmachung`. Veröffentlichte Ergebnisse sind nicht geändert, daher keine Zeile in CORRECTIONS.md.

### Wertende `Bool` im Paket

Umgestellt: `aufwandUnverhaeltnis`, der Verdacht in `vbvgAmtsverteidiger`. Als Eingaben `Bool` geblieben, obwohl ihnen eine rechtliche Einordnung vorausgeht: `imVbVGGeregelt` (§ 12 Abs 1), `gesetzKnuepftAnPerson` (§ 12 Abs 2), `abweichend` (§ 14 Abs 1), `wirksamZugestellt` (§ 16 Abs 3), `ladungWirksam` (§ 23), `nichtBefolgt` (§ 9 Abs 2). `verify/bool_defaults.json` ist unverändert.

### Offen

* Zuvorkommen nach § 25 Abs 3 StPO gegen § 15 Abs 2 Satz 3; § 37 StPO bei mehreren natürlichen Personen und Sonderzuständigkeiten sind nicht gerechnet.
* § 409a StPO neben § 27; Einbringung bei genau einer Rate im Verzug.
* OLG Linz 9Bs100/26h (Zusatzfrage 10) ist nicht aufgenommen.
* Kein Gate, kein Vollbau, keine Webseite (Auftrag).

### Mutation

`tools/mutiere.py -j 1` über die zehn Module des Pakets. Ein Überlebender in `vbvgEinbringung` (Tag des Aufschubendes) und zwei in `vbvgZustaendigkeitGemeinsam` wurden durch Beispiele geschlossen und die zwei Funktionen neu geprüft (keine Überlebenden). Es bleiben elf gleichwertige Mutanten: vertauschte Argumente von `Wertung.und`/`Wertung.oder` bzw. einer Summe (`vbvgTrifftNachfolger`, `vbvgVerfolgungspflicht`, `vbvgBekanntgabeAnNachfolger`, `vbvgAlsBeschuldigter`, `vbvgVerzichtbar`, `vbvgGeboten`, `vbvgAbsehenZulaessig`, `vbvgBeschlagnahme`, `vbvgZahlungsfristEnde`, `vbvgAufschub`) und in `vbvgZustaendigkeit` der Platzhalter für den Sitz der Staatsanwaltschaft, der nie im Ergebnis steht. Für `vbvgVollstreckbarBis` und `vbvgVerbandsAnknuepfung` gibt es keinen gültigen Mutanten.

## Gate

Volles Gate am 24. Dezember 2026 auf `e8fd1a275`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
