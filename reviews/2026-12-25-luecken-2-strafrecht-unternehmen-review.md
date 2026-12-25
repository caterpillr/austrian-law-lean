# Review Lückenpaket 2 (Strafrecht und Unternehmen), Stand 6c6c8991a (main eingemischt)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Urteil: **nicht reif.** Die Fehler sind einzeln klein, betreffen aber sieben Stellen mit falschem Ergebnis oder falscher Antwort.

## Befunde

### Klasse 1: falsches Recht

1. **§ 110 Abs 1 StGB** (`p110/abs1`), `StGB/AntragsdelikteFamilie.lean:95`: `pruefung110` gibt bei wirksamer Einwilligung `.offen`, sobald die Person ‚abgelehnt‘ hat (auch Test `behandlung_beispiele`). Richtig: Wer jetzt wirksam einwilligt, wird nicht ohne Einwilligung behandelt; die frühere Ablehnung darf nur den Zweig des Abs 2 (`straflosNachAbs2`) öffnen.
2. **§ 37 Abs 7 Satz 2 NO** (`p37/abs7/satz2`), `NO/Verschwiegenheit37.lean:138`: Für Kandidaten und Beschäftigte wird `gutglaeubig` ignoriert; eine bösgläubige Meldung gilt als erlaubt (`mitteilungErlaubt … .kandidatOderBeschaeftigte false false true true = some .besteht`). Richtig: Satz 2 sagt „Entsprechendes gilt“, also auch nur für die gutgläubige Mitteilung.
3. **§ 37 Abs 7 Satz 1 NO** (`p37/abs7/satz1`), ebenda: Für den Notar fehlt „gemäß §§ 36b und 36c“; jede gutgläubige Mitteilung an die Meldestelle gilt als erlaubt (auch ohne jeden Bezug zu Geldwäscherei, so im Test mit `false false`). Richtig: eigene Voraussetzung, dass es eine Mitteilung nach §§ 36b, 36c ist.
4. **Fragen und Kopftext zu §§ 110 Abs 3, 166 Abs 3 StGB**, `Fragen/Strafprozess.lean:115`, `Fragen/Patientenrechte.lean:74`, `StGB/AntragsdelikteFamilie.lean:7`: ‚Verfolgt ihn die Polizei von sich aus? Nein, … nur, wenn Sie es verlangen‘ lässt Laien glauben, auf Verlangen (Anzeige) ermittle die Polizei. Richtig nach § 71 Abs 1 und 3 StPO (`NOR40267165`): „Ein Ermittlungsverfahren findet nicht statt.“ Die verletzte Person muss selbst Privatanklage bei Gericht einbringen; das gehört in beide Antworten und in den Kopf.
5. **§ 38 Abs 1 Z 2 StGB** (`p38/abs1/z2`), `StGB/ZusammentreffenVorhaft.lean:264, 282`: Das Feld `verdachtStrafbareHandlung` und sein Doc-Text (‚mit Strafe bedrohten Handlung‘) lassen Verwaltungsübertretungen zu; eine Verwaltungsverwahrungshaft wegen eines Verwaltungsdelikts wird dann angerechnet. OGH 10Os156/79 (RS0091546): »einer Haft, die aus einem anderen Anlaß, etwa wegen des Verdachts von verwaltungsbehördlich ahndenden Delikten oder gar nur zur Sicherung der Vollstreckung eines Bescheides (hier: Abschiebung), angeordnet worden ist, mangelt es an dieser essentiellen Voraussetzung.« Richtig: ‚mit gerichtlicher Strafe bedroht‘ und der Rechtssatz im Kopf.
6. **§ 157 Abs 2 StPO**, `StPO/RollenAussageverweigerung.lean:209`: Die Lesart `.rechtsprechung` hebt den Schutz bei dringendem Tatverdacht auch für Wähler (Z 5) auf. OGH 13Os123/25z (RS0142758) betrifft »Der Schutz des § 157 Abs 1 Z 4 und Abs 2 StPO und des § 144 Abs 2 StPO« (Journalisten, Medieninhaber, Medienmitarbeiter) und spricht vom Berufsgeheimnisträger; Wähler sind keiner. Richtig: auf Z 4 beschränken (Z 2 und 3 als Übertragung benennen), Z 5 bleibt beim Wortlaut; die Beschränkung auf Medien im Kopf (Zeile 39 ff.) sagen.
7. **§ 48 Abs 1 Z 3 StPO** (`p48/abs1/z3`), `StPO/RollenAussageverweigerung.lean:113`: `angeklagter` verlangt über `verdaechtiger` das Feld `wirdErmittelt`; wer angeklagt ist und gegen den nicht mehr ermittelt wird, ist laut Modul kein Angeklagter. Richtig: Angeklagt ist der Beschuldigte, „gegen den Anklage eingebracht worden ist“; das Ermitteln darf nach der Anklage nicht mehr Voraussetzung sein. Kein Test deckt den Fall.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

8. **§ 28 Abs 1 Satz 1 StGB**, `StGB/ZusammentreffenVorhaft.lean:121`: `gesetze.length < 2` setzt mehrere Gesetze voraus; „mehrere strafbare Handlungen derselben oder verschiedener Art“ können unter ein Gesetz fallen (`strafart [d] true = none`, Doc: ‚§ 28 regelt den Fall dann nicht‘). Richtig: je Handlung einen Eintrag ausdrücklich verlangen oder die Zahl der Handlungen eigens führen.
9. **§ 28 Abs 2 StGB**, ebenda: Freiheitsstrafe allein neben ‚Freiheits- oder Geldstrafe‘ ergibt ohne Lesart `zwingendeUndKann`. OGH 10Os153/79 (RS0090840), nicht gelesen vom Autor: »so ist letztere Strafdrohung - im gesamten gesehen - milder; es ist daher die ausschließlich auf Freiheitsstrafe lautende Strafdrohung anzuwenden«. Richtig: am Entscheidungstext prüfen und als Wortlautfrage oder Spannung führen.
10. **§ 166 StGB**, `StGB/AntragsdelikteFamilie.lean:174`: Es fehlt, dass nur Angehörige geschädigt sein dürfen. OGH 11Os191/96 (RS0107365): »doch setzt diese Privilegierung voraus, daß die rechtsgutmäßige Beeinträchtigung ausschließlich den Angehörigen betrifft.« Daneben fehlt OGH 9Os33/80 (RS0094516: qualifizierter Betrug im Familienkreis, Urkundendelikt nicht gesondert verfolgt). Richtig: Parameter oder Nennung unter ‚Nicht modelliert‘ samt Rechtssatz.
11. **§ 157 Abs 2 StPO**, `StPO/RollenAussageverweigerung.lean:192`: `umgehtDasRecht` entscheidet allein nach der Art der Maßnahme; bei `.andere` immer `.offen`, obwohl der Kopf (‚Annahmen‘, Zeile 60) sagt, das sei Eingabe. Übersehen: OGH 14Os86/15a (RS0130580), Umgehung nur bei dem Staat zurechenbarer Einflussnahme, freiwillige Übergabe an den Sachverständigen ist keine. Richtig: Eingabe einführen oder Annahme streichen; Rechtssatz nennen.
12. **§ 212 Abs 1, 2 UGB**, `UGB/GeschaefteAufbewahrung.lean:136`: `belegOderLagebericht` ist fest ohne Bezugsjahr. Abs 1 nennt „Jahresabschlüsse samt den Lageberichten“, der Lagebericht folgt also dem Jahresabschluss; das BAO-Modul führt für Belege und Lageberichte ein geklärtes Bezugsjahr (`ugbSonstige (some j)`). Richtig: dieselbe Frage gleich beantworten (Jahr als Eingabe, Lagebericht beim Abschluss).
13. **GewO Anlagen 1, 4, 6 bis 9**, `GewO/SchlussUndAnlagen.lean:58` und `stand/`: Die sechs Anlagen stehen im Stand unter diesem Modul, haben aber weder `@key` noch `@nicht-modelliert` (auch `vonListeErfasst` trägt keinen); `stellen.py` zählt sie nicht mit. Anlage 6 (Berücksichtigungspflicht beim Stand der Technik) und Anlage 9 (Mindestkenntnisse) sind keine bloßen Stofflisten. Richtig: Tags mit Grund je Anlage, oder rechnen.
14. **§ 21 Abs 1 GGG**, `GGG/ExekutionVerlassenschaft.lean:57`: ‚Nicht modelliert‘ verweist auf `verpflichteter456`, das nur die Vollzugsgebühr rechnet; die Zahlungspflicht für die Gerichtsgebühren (Pauschalgebühr) ist damit nirgends gerechnet. Richtig: rechnen (die Ausnahmen stehen fest).
15. **§ 21 Abs 2a GGG**, ebenda:100: Für die Vorschreibung liefert `vollstreckung` `⟨false, false⟩` (‚nicht vollstreckbar, kein Vorrang‘), worüber Abs 2a nichts sagt. Richtig: `Ausgang` mit `nichtGeregelt`.
16. **§ 28 Abs 2 Satz 3 StGB**: ‚Strafen anderer Art folgen denselben Regeln; nicht gesondert geführt‘ ist eine nicht gerechnete Regel, kein Grund.
17. **Ergebnistypen**: `strafdrohung166` gibt `none` für ‚vor 2016‘ und ‚§ 166 mildert nicht‘ (:174); `verfolgung166` gibt `.offen` für ‚Abs 3 regelt das nicht‘ und prüft anders als die Strafdrohung keinen Stichtag (:181); `fristbeginn48` wirft ‚widerrufen‘ und ‚offen‘ in `none` (`StGB/Probezeit48.lean:96`).

### Klasse 3: schwacher Satz oder Test

18. Funktionen ohne Rechtsgehalt: `beschuldigtenvorschrift` gibt für drei Rollen die Eingabe zurück; `fristbeginn48` das Eingabedatum; `rueckzahlung` den Eingabebetrag; `zahlungspflichtig` und `vonListeErfasst` sprechen eine Liste nach; `veranstaltung` überschreibt zwei Felder seiner Eingabe (tote Felder).
19. `nicht_abgezogen` (`GGG/ExekutionVerlassenschaft.lean:182`) ist `rfl` über nie gelesene Felder und trägt nichts über den Wortlaut hinaus (vom Autor offengelegt).
20. `stimmt_mit_nachbarn` enthält als Mittelglied `RAO.Verschwiegenheit.umgehung true false = .unzulaessig`, das mit nichts verglichen wird.
21. Fehlende Grenzfälle: wirksame Einwilligung nach Ablehnung als richtiges Ergebnis; Angeklagter ohne laufende Ermittlung; bösgläubige Meldung eines Beschäftigten; `strafart` mit zwei Taten nach einem Gesetz.

### Klasse 4: Prosa

22. Die drei `###`-Spannungen (§ 38 `ZusammentreffenVorhaft.lean:36`, § 157 `RollenAussageverweigerung.lean:39`, § 344 `GeschaefteAufbewahrung.lean:35`) haben keine **Art**, kein Feld Wortlaut/Rechtsprechung/Modell (AGENTS.md, Format); die Aufzählungen heißen ‚Wortlautfragen:‘ statt ‚Wortlautfragen ohne eigenen Rechtssatz‘.
23. Die Köpfe zu §§ 28, 38, 110, 168 StGB, §§ 48, 157 StPO und §§ 343, 344 UGB sagen nicht, dass kein Stichtag geprüft wird (nur der Paketbericht). ‚Für frühere Taten antwortet das Modul zu § 166 nicht‘ stimmt nur für `strafdrohung166`.
24. `ZusammentreffenVorhaft.lean` (Feld `verbindbar`): ‚§ 56 StPO‘ ohne Hinweis, dass die alte Fassung gemeint ist. Unter ‚Nicht modelliert‘ fehlen § 29, §§ 31, 40 und § 66 StGB (ausländische Strafe; ausländische Vorhaft fällt unter § 38).
25. § 157: Kopf und Spannung nennen nicht, dass § 144 Abs 3 StPO die Ausnahme bei dringendem Tatverdacht für Ermittlungsmaßnahmen ausdrücklich enthält. Doc Z 3 (:160) verkürzt ‚eingetragene Mediatoren‘ und ‚Mitarbeiter anerkannter Einrichtungen‘.
26. `GGG/ExekutionVerlassenschaft.lean:48`: ‚Die Erhöhung steigt mit dem Tag der Verordnung‘ ist unverständlich; es fehlt auch, welches Ereignis `tag` meint.
27. `GewO/SchlussUndAnlagen.lean:6`: § 67 (Verordnungsermächtigung) steht nicht ‚am Ende der Gewerbeordnung‘; § 294 war schon in `GewO/Markt286.lean` zugeordnet (Paketbericht: ‚bisher nirgends‘).
28. Fragen: ‚viel milder‘ (`Strafprozess.lean`) ist bei sechs gegen drei Monate zugespitzt; in `ErbeUndStiften.lean:88` wechselt die Antwort unvermittelt von ‚wer die Gebühr zahlt‘ zu ‚Ihnen‘.

## Werkzeuge
* `stellen.py --streng` (zehn Module): 65/65 Absätze, 206/206 Sätze, 0 Fehler, 0 Warnungen (Anlagen nicht erfasst, Befund 13).
* `hinweise.py --nur-fehler`: 0 Fehler. Ohne Schalter ein Hinweis [name] `nicht_in_der_liste_ist_offen`: begründet (Satz zeigt beide Richtungen).
* `verify/zitate_gate.py`: Fehlzitate unter dem Bestand (1501 zu 1581). `verify/kernlogik.py`: 0 harte Verstöße; keine der 7 Warnungen betrifft die neuen Module.
* `doppelte-saetze.py`: nur gleiche Kurznamen in anderen Namensräumen (`…_beispiele`), unbedenklich. `spannung-namen.py`: ohne Ausgabe.
* Mutation: nicht gelaufen (VM-Last); die Angaben im Paketbericht sind ungeprüft.

## Wortvergleich je Funktion

| Funktion | Stelle | Ergebnis |
|---|---|---|
| strafart | § 28 Abs 1 S 1, Abs 2 S 1, 2 StGB | Abweichung (8, 9) |
| hoechsteFreiheitsstrafe / hoechsteGeldstrafe | § 28 Abs 1 S 2, Abs 2 S 4 | stimmt |
| untergrenze | § 28 Abs 1 S 3 | stimmt |
| ersatzNach37, nachAbs3 | § 28 Abs 3 | stimmt |
| massnahme | § 28 Abs 4 | stimmt |
| vorhaftAnrechnung | § 38 Abs 1 | Abweichung (5); Z 1, Verbrauch, ‚entschädigt‘ stimmen |
| aufFreiheitsstrafe / aufGeldstrafe | § 38 Abs 2, § 19 Abs 3 | stimmt |
| probezeit48 | § 48 Abs 1, 2 StGB | stimmt |
| fristbeginn48 | § 48 Abs 3 | stimmt (Typ: 17) |
| pruefung110 | § 110 Abs 1, 2 | Abweichung (1); Strafdrohung steht im ÄrzteG-Modul |
| Delikt166.erfasst | § 166 Abs 1 S 1 | stimmt, Liste vollständig |
| nahe, beguenstigt166 | § 166 Abs 1 S 1, 2, Abs 2 | Personenkreis stimmt; Befund 10 |
| strafdrohung166 | § 166 Abs 1 S 1 | stimmt (3/180, 6/360, ab 36 Monaten) |
| verfolgung166 | § 166 Abs 3 | ‚Verlangen‘ stimmt; Typ (17), Prosa (4) |
| geringeBetraege | RS0094788, RS0094719 | stimmt |
| ausnahme, veranstaltung | § 168 Abs 1 | stimmt |
| beteiligung168 | § 168 Abs 2 | stimmt (Ausnahme offen, benannt) |
| verdaechtiger, beschuldigter, betroffener, verteidiger | § 48 Abs 1 Z 1, 2, 4, 5 StPO | stimmt |
| angeklagter | § 48 Abs 1 Z 3 | Abweichung (7) |
| beschuldigtenvorschrift | § 48 Abs 2 | stimmt (Identität, 18) |
| aussagerecht157 | § 157 Abs 1 Z 1 bis 5 | stimmt; alle Berufe der Z 2 abgedeckt, Doc Z 3 verkürzt |
| umgehtDasRecht, umgehung157 | § 157 Abs 2 S 1 | Abweichung (6, 11) |
| unterlagenBeimBeschuldigten | § 157 Abs 2 S 2 | stimmt |
| verschwiegenheit37 | § 37 Abs 1 NO | stimmt |
| datenschutzrechte | § 37 Abs 4 | stimmt |
| informationen | § 37 Abs 5 S 1, 2 | stimmt |
| auskunftspflicht | § 37 Abs 6 S 1, 2 | stimmt |
| mitteilungErlaubt | § 37 Abs 7 S 1, 2 | Abweichung (2, 3) |
| schutz | § 37 Abs 7 S 3 | stimmt |
| viertesBuch, unternehmensbezogen | § 343 Abs 1, 3 UGB | stimmt |
| gehoertImZweifel | §§ 343 Abs 2, 344 | stimmt |
| fristbezug, fristende | § 212 Abs 1, 2 | Abweichung (12), sonst stimmt |
| weg, nachholung, rueckzahlung | § 21 Abs 2, 2a S 3, 3 S 2 GGG | stimmt |
| vollstreckung | § 21 Abs 2a S 1, 2 | Abweichung (15) |
| erhoehung | § 21 Abs 4 samt Anm 1 | stimmt (9,40 / 11,60 / 12,30) |
| reinerWert, zahlungspflichtig, ersatzforderung | § 24 Abs 1, 2 | stimmt |
| verschwiegenheit | § 160 Abs 1 S 1, 2, 4 GewO | stimmt |
| vonListeErfasst | Anlagen 4, 7, 8 | stimmt, ohne Gehalt |

## Zusatzfragen

1. **§§ 28, 38:** alle Fallgruppen vorhanden bis auf Befunde 8, 9, 16. § 37 zu Abs 3 richtig (Zulässigkeit nach Abs 2 bleibt offen). § 29, §§ 31, 40 nicht abgegrenzt (24). Beide Ziffern und der Verbrauch stimmen; die Rundung der Ersatzfreiheitsstrafe ist als Lesart im Befund benannt. RS0108399 steht im Text und stimmt wörtlich (OGH 15Os117/97). Kein Widerspruch zu `StPO.VollstreckungStrafurteil` (Schubhaft in beiden ausgeschlossen; § 400 regelt nur den Weg).
2. **§ 48:** Probezeiten je Fallgruppe richtig, Rechnung deckt sich mit `BewHG.Anordnung.probezeit`. Fassungsgrenze bestätigt: `NOR40110118` unterscheidet sich in Abs 2 nur in der Bezeichnung der Anstalt. Verlängerung und Widerruf (§ 53) sind als nicht modelliert genannt; § 49 (Einrechnung) rechnet das Modul nicht.
3. **§§ 110, 166, 168:** Einwilligung: Befund 1. Gefahr im Verzug und Irrtum richtig. Verfolgung: Befund 4 (Privatanklage, nicht Ermächtigung). Vorabverweigerung als `.offen` mit Wortlautfrage vertretbar. § 166: Liste vollzählig, Angehörige und Hausgemeinschaft richtig, Befund 10. § 168: Merkmale, geringe Beträge, gemeinnützig, Abs 2 richtig; kein Widerspruch zu `GSpG.Strafen.Veranstaltung168`.
4. **§§ 48, 157:** ‚Verurteilter‘ definiert § 48 nicht. Zu `verfahrenslage`: zwei verschiedene Fragen (Lage des Verfahrens, Rolle), im Kopf benannt, kein eigener Befund. § 157 Abs 1 vollständig. Abs 2 zu Z 1 als `offen` in `umgehtDasRecht`, als `nichtGeregelt` in `umgehung157`: vertretbar, da Satz 1 nur Z 2 bis 5 nennt. **RIS-Vermerk, im BGBl (PDF, BGBl. I Nr. 157/2024, ausgegeben 27. Dezember 2024) nachgelesen:**
   * Anordnung wörtlich: „56. § 157 Abs. 2 wird nach der Wendung „oder auf Datenträgern gespeicherte Informationen“ die Wendung „(§ 111 Abs. 2), durch Beschlagnahme von Datenträgern und Daten“ eingefügt.“
   * Bestehender Text (`NOR40181042`): „… insbesondere nicht durch Sicherstellung und Beschlagnahme von Unterlagen oder auf Datenträgern gespeicherten Informationen (Anm. 1) oder durch Vernehmung der Hilfskräfte …“
   * Die zitierte Wendung (‚gespeicherte‘) kommt im Text (‚gespeicherten‘) nicht vor. Das ist ein belegbarer Fehler im Bundesgesetzblatt und ein Kandidat für die Fehlerseite (AGENTS.md 8a: Issue und `site/fehler/…`), ohne Aussage, wie ein Gericht das behandeln muss.
   * RIS-Schreibfehler, nur genannt: Die RIS-Anmerkung nennt ‚Art. 1 Z 57‘, im BGBl ist es Z 56.
5. **§ 37 NO:** Umfang, Datenschutz, Auskunft, Beginn (1. Jänner 2025) richtig; Befunde 2, 3. Entbindung regelt § 37 nicht und wird nicht behauptet. Hilfskräfte (Abs 3) rechnet `RAO.Verschwiegenheit`, das § 37 NO im Kopf führt; Substituten nur im Sonderfall RS0129077 (OGH 2Ob61/13d). Kein Widerspruch zu `RAO.Verschwiegenheit` oder `NO.Verdachtsmeldung`.
6. **UGB:** Vorbereitungsgeschäfte, juristische Personen (nur Abs 1; Abs 3 gilt nur für natürliche), Zweifelsregel und Gegenbeweis (OGH 2Ob503/94, RS0062319, wörtlich richtig), Verhältnis zum KSchG (OGH 5Ob113/09t, RS0125670) richtig. § 212 hat keinen Abs 3; Befund 12. Der Satz zum Werktag in `fristende` ist eine unbelegte, aber zutreffende Randbemerkung; er kann dort bleiben.
7. **GGG:** Beträge stimmen; einen Prozentsatz oder eine Erhöhung nach Zahl der Verpflichteten kennt die gelesene Fassung der §§ 21, 24 nicht; Anmerkungen zu TP 4 nicht gelesen. Exekutionsgebühr je Weg richtig (Höhe nicht gerechnet, genannt). Reiner Wert und Zahler richtig. Befunde 14, 15. Kein Widerspruch zu `GKTG.Amtshandlungen` (OGH 2Ob67/25d, RS0135467, Analogie) und `EO.Vollzugsgebuehr454`.
8. **GewO:** § 160 richtig. §§ 0, 295, 381 und Art 1, 5, 25 zu Recht nur Rahmen; § 67 ist eine Verordnungsermächtigung mit Rechtsgehalt, die Begründung trägt. `SchlussUndAnlagen` hat keinen nennenswerten Rechtsgehalt; Befunde 13, 18.
9. **Geltung:** Befund 23. §§ 28, 38, 110, 168 StGB gelten in der gelesenen Fassung seit 1975, §§ 343, 344 seit 2007, § 157 seit 1. November 2016, § 48 StPO seit 1. März 2023 (ältere Antworten zur Unterbringung wären anders benannt). Die im BGBl. I Nr. 157/2024 genannte Änderung an § 157 wirkt sich auf den Text nicht aus.
10. **Fehlende `@key`:** Anlagen 1, 6, 9 (`@nicht-modelliert` mit Grund), 4, 7, 8 (`@key` an `vonListeErfasst`); § 21 Abs 1 GGG (rechnen).
11. **Rechtsprechung:** Alle »…«-Zitate der acht Module mit Rechtssätzen stehen wörtlich im abgerufenen Rechtssatz. Übersehen: RS0091546, RS0090840, RS0107365, RS0094516, RS0130580 (Befunde 5, 9, 10, 11). `StPO §157` VfGH: drei Zurückweisungen ohne Ertrag (G118/2022, G143/2022, G176/2022). `StGB §110`: 2 Rechtssätze, zur Patientenverfügung (Suchworte) 0 Treffer. `§ 344 UGB`: nichts Übersehenes. VwGH § 24 und § 21 GGG: Zitate richtig; 86/16/0110 und 97/16/0018 betreffen eine alte Fassung des § 21 Abs 2.
    **Fragen:** ‚Sie‘-Form, höchstens fünf Sätze, klares Ja oder Nein bei Ja/Nein-Fragen; keine Doppelungen gefunden. Befunde 4, 28.
12. **Kopftexte:** verständlich, je ein Befund vorhanden, keine lokalen Pfade; Befunde 4, 22, 23, 26, 27.
13. **Rechenprobe von Hand:** § 28 [12–120] und [24–60]: Höchstmaß 120, Untergrenze 24 (stimmt); § 38 zehn Tage, drei verbraucht: 7. § 48 lebenslang: 10; Anlasstat 120 Monate: 5. § 166 Diebstahl mit 120 Monaten: 6 Monate/360. § 168 Zeitvertreib um geringe Beträge: straflos. § 157 Anwalt, in dieser Eigenschaft: besteht. § 37 NO Rechtsberatung ohne Missbrauch: keine Auskunft. UGB Brief 2019: 31. Dezember 2026. GGG 100 000 minus 10 000 Verbindlichkeiten: 90 000; 900 zu einem Drittel: 300; 1. August 2026: 12,30. § 160 Arbeitnehmer mit Entbindung: entbunden. Anlage, nicht genannt: offen.
14. **Annahmen und Nicht modelliert:** nicht tragfähig: Befunde 11, 13, 14, 16; übrige tragen.
15. Siehe Befunde 8, 15, 17, 18. ‚ausgeschlossen‘ in `datenschutzrechte` und `umgehung157` richtig gebraucht.
16. **`@key`:** an den übrigen Stellen wird gerechnet; schwach nur `p48/abs2` und `art1p24/abs2/lit a–c` (Nachsprechen, 18) und `p212/abs1` (die Verlängerung wegen Verfahrens rechnet das BAO-Modul, `fristende` nicht).

## Satz für Satz
§ 28 (8, 9, 16); § 38 (5); § 48 StGB in Ordnung (17); § 110 (1, 4); § 166 (4, 10, 17); § 168 in Ordnung; § 48 StPO (7); § 157 (6, 11); § 37 NO (2, 3); §§ 343, 344 UGB in Ordnung; § 212 (12); § 21 GGG (14, 15); § 24 GGG in Ordnung; § 160 GewO in Ordnung; GewO Rahmen und Anlagen (13, 27).

## Eigene Mutanten
Keine (Auftrag).

## Gegenprobe Offenes Recht
Nicht gemacht.

## Nicht geprüft
Bau, Gate, Mutation, Tests und Beweise (nichts gebaut); Entscheidungstexte (nur Rechtssätze); VfGH außer § 157 StPO; Rechtsprechung zu GewO § 160 und zu den Schlussvorschriften; Anmerkungen zu TP 4 GGG; die Anmerkungsartikel der GewO und § 0 StGB inhaltlich; Webseite.

## Zahl je Klasse
Klasse 1: 7 (1–7). Klasse 2: 10 (8–17). Klasse 3: 4 (18–21). Klasse 4: 7 (22–28).

**Urteil: nicht reif.**

## Erledigung

Stand 25. Dezember 2026. Alle 28 Befunde wurden am Normtext nachgeprüft und tragen. Bei Befund 6 weicht die Erledigung im Umfang vom Vorschlag ab.

### Je Befund

1. `pruefung110`: Die wirksame Einwilligung bleibt auch nach einer früheren Ablehnung eine wirksame Einwilligung.
2. `mitteilungErlaubt`: Auch Kandidaten und Beschäftigte sind nur bei gutgläubiger Mitteilung erfasst.
3. `mitteilungErlaubt`: Für den Notar ist die Mitteilung nach §§ 36b, 36c als eigene Eingabe verlangt. Sie ist eine Eingabe, kein Satz verbindet sie mit `meldepflicht36c`.
4. Kopftext zu §§ 110, 166 und die Fragen in Strafprozess und Patientenrechte nennen die Privatanklage (§ 71 StPO). Die Jugendstrafrecht-Fragen wurden geprüft und brauchten keine Änderung.
5. Das Feld heißt `verdachtGerichtlichStrafbar`; RS0091546 steht im Kopf.
6. Die Ausnahme bei dringendem Tatverdacht wirkt in der Lesart `.rechtsprechung` nur noch für Z 2 bis 4, nicht für Wähler. Abweichung vom Vorschlag „nur Z 4“: Die gelesene Entscheidung 13Os123/25z spricht vom Berufsgeheimnisträger, und § 144 Abs 3 StPO erfasst Z 2 bis 4. Z 2 und 3 sind für § 157 Abs 2 als Übertragung benannt.
7. Neues Feld `beschuldigtBeiAnklage`: Angeklagt bleibt, wer bei Einbringung der Anklage Beschuldigter war, auch ohne laufende Ermittlung. Das Ende der Rolle regelt die Stelle nicht.
8. `strafart` verlangt einen Eintrag je Handlung; zwei Handlungen unter einem Gesetz sind getestet.
9. RS0090840 ist am Entscheidungstext 10Os153/79 geprüft und als Spannung mit Lesart als Eingabe geführt.
10. Neues Feld `auchAndereGeschaedigt` (RS0107365); RS0094516 steht unter ‚Nicht modelliert‘.
11. Neue Eingabe `einflussnahme` (14Os86/15a, RS0130580); sie wirkt nur bei der Maßnahme `.andere`.
12. `belegOderLagebericht` ist in `beleg` (Bezugsjahr) und `lagebericht` (Jahr der Feststellung des Abschlusses) geteilt.
13. Die Anlagen 1, 4 und 6 bis 9 tragen `@nicht-modelliert` mit Grund.
14. § 21 Abs 1 GGG rechnet jetzt `gerichtsgebuehrenpflicht21`.
15. `vollstreckung` liefert `Ausgang`; für die Vorschreibung `nichtGeregelt`.
16. § 28 Abs 2 Satz 3 rechnet `strafeAndererArt`.
17. `strafdrohung166` und `verfolgung166` haben eigene Ergebnistypen, `none` heißt nur ‚vor dem Stichtag‘; `fristbeginn48` ist gestrichen, § 48 Abs 3 steht unter ‚Nicht modelliert‘.
18. `beschuldigtenvorschrift` rechnet aus der Person; `rueckzahlung21` rechnet aus dem Grund der Einstellung; `zahlungspflichtig` ist in `ersatzforderung` aufgegangen; `fristbeginn48` und `vonListeErfasst` sind gestrichen; `veranstaltung` hat keine toten Felder mehr.
19. `nicht_abgezogen` ist als bloßes Auffalten bezeichnet, als Gebrauch im Modul behalten und nicht mehr als Befund geführt.
20. Das unverglichene Glied zur Rechtsanwaltsordnung ist aus `stimmt_mit_nachbarn` entfernt.
21. Die vier Grenzfälle sind als Tests ergänzt.
22. Die Spannungen zu §§ 28, 38, 157 und 344 haben das Format aus AGENTS.md; die Aufzählungen heißen ‚Wortlautfragen ohne eigenen Rechtssatz‘.
23. Die Köpfe sagen, dass kein Stichtag geprüft wird.
24. ‚§ 56 StPO‘ ist als alte Fassung gekennzeichnet; §§ 29, 31, 40 und 66 StGB stehen unter ‚Nicht modelliert‘.
25. § 144 Abs 3 StPO steht in Kopf und Spannung; der Doc-Text zu Z 3 ist vollständig.
26. Der Satz zur Erhöhung ist neu geschrieben; er sagt, dass das Ereignis, das den Tag bestimmt, nicht geprüft wird.
27. Die Einleitung in `SchlussUndAnlagen` und die Angabe zu § 294 im Paketbericht sind berichtigt.
28. ‚viel milder‘ ist gestrichen; die Antwort in `ErbeUndStiften` bleibt bei ‚Sie‘.

Zusätzlich: Der Fehler in BGBl. I Nr. 157/2024 (§ 157 Abs 2 StPO) hat eine Seite, [site/fehler/stpo-157-abs-2-einfuegung-gespeicherte.md](/site/fehler/stpo-157-abs-2-einfuegung-gespeicherte.md). Ein Issue dazu gibt es nicht.

### Mutation

Mit `tools/mutiere.py`, ein Lauf zur Zeit:

| Modul | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| StGB ZusammentreffenVorhaft | 155 | 135 | 134 | 1 |
| StGB AntragsdelikteFamilie | 52 | 45 | 45 | 0 |
| StGB Probezeit48 | 24 | 22 | 22 | 0 |
| StGB Gluecksspiel168 | 17 | 14 | 12 | 2 |
| StPO RollenAussageverweigerung | 86 | 81 | 65 | 16 |
| NO Verschwiegenheit37 | 44 | 42 | 42 | 0 |
| UGB GeschaefteAufbewahrung | 27 | 25 | 25 | 0 |
| GGG ExekutionVerlassenschaft | 53 | 47 | 47 | 0 |

Überlebende:

* Gluecksspiel168 (2) und StPO (2): vertauschte Argumente von `Wertung.oder` und `Wertung.und`, gleichwertig.
* ZusammentreffenVorhaft (1): Untergrenze in den Testdaten `nurSechs`; `strafart` liest sie nicht.
* StPO (14): Felder der Testdaten `unbeteiligt` und `angeklagtOhneErmittlung`, die das geprüfte Ergebnis dieser Fälle nicht ändern. Kein Mutant an `unbeteiligt` wird getötet.

Ohne gültigen Mutanten: `Drohung.geld`, `aussagerecht157`, `vollstreckung`. Ohne brechenden Mutanten: `verfahren_haelt_laenger` (nutzt die Funktion des BAO-Moduls), `nicht_abgezogen` (Befund 19).

### Offen

* Kein Gate, kein Vollbau, keine Webseite (VM-Last); gebaut sind die geänderten Module und die drei Fragen-Module.
* 11Os191/96 ist nicht im Volltext gelesen, nur RS0107365.
* Zu § 21 Abs 4 GGG ist nicht geprüft, welches Ereignis den Tag der Verordnung bestimmt.
* Ob eine spätere Kundmachung die Novellierungsanordnung Z 56 berichtigt, wurde nicht gesucht.
