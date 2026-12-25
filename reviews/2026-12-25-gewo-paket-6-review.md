# Review GewO Paket 6 (§§ 130 bis 148a), Zweig gewo-6

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand: 25. Dezember 2026. Gelesen: Stellentext, alle elf Module, die fünf Fragen, beide Fehlerseiten, der Paketbericht. Nichts gebaut, keine Mutation, kein Gate, nichts geändert. Pfade relativ zu `AustrianLawLean/`.

**Urteil: nicht reif** (ein verdrehtes Ergebnis mit passendem Testsatz bei § 139, dazu vier weitere Fehler der Klasse 1).

Zahl je Klasse: Klasse 1: 5, Klasse 2: 9, Klasse 3: 2, Klasse 4: 9.

## Befunde

### Klasse 1: falsches Recht

1. **§ 139 Abs 4, p139/abs4, `GewO/Waffen139.lean:194` (Test `ort_waffen`, :306).** `ortErlaubt` gibt auf der genehmigten Schießstätte `verboten` für `erzeugungBearbeitungInstandsetzung`, `vermietenNichtmilitaerisch`, `vermietenMilitaerisch` und `feilbietenVerkaufen`; erlaubt ist nur das Sammelglied `schiessstaettenbetrieb`. Richtig: „Das Vermieten und die Instandsetzung von Schusswaffen sowie der Verkauf des dazugehörigen Schießbedarfes“ sind dort den Berechtigten gestattet, und „Ansonsten ist das Vermieten von militärischen Waffen unzulässig“; Vermieten (auch militärisch) und Instandsetzen dürfen für Berechtigte nicht `verboten` sein. Der Testsatz schreibt das falsche Ergebnis für das militärische Vermieten fest. Der Doc-Text beschreibt die Regel richtig, der Code nicht.
2. **§ 139 Abs 2 Z 5, Abs 3, p139/abs3, `GewO/Waffen139.lean:194`.** Bei der Volksbelustigung ist `feilbietenVerkaufen` mit dem Gegenstand Druckluft-, CO2-Waffe, Zimmerstutzen `gestattet`. Richtig: Z 5 nimmt nur das Vermieten dieser Waffen und den „Verkauf der dazugehörigen Munition“ aus, nicht den Verkauf der Waffe.
3. **§ 135 Abs 2 Z 1, p135/abs2/z1, `GewO/Arbeitskraefte135.lean:132`.** Bei mehreren Zeiträumen gilt „bis 181 Tage sicher ja, über 184 sicher nein“. Sechs Monate sind aber nicht auf 181 bis 184 Tage begrenzt: Jänner, März, Mai, Juli, August, Oktober 2027 sind 186 Tage und sechs Monate (Modell: `nein`). Februar, April, Juni, September, November 2027 und Jänner 2027 sind 179 Tage und sechs Monate; zwei Tage im März dazu ergeben 181 Tage und mehr als sechs Monate (Modell: `ja`). Richtig: `ja` höchstens bis 179, `nein` erst über 186, dazwischen `offen`, oder nach Monaten rechnen.
4. **§§ 136a Abs 5, 10, 12, 136b Abs 3, 137c Abs 5, `GewO/Vermoegensberatung136.lean:136`.** `entzugBinnenZweiMonaten` antwortet bei unverzüglich neuem Nachweis sicher `keinEntzug`. § 87 Abs 1 Z 4b, 4c und 5 verlangen dagegen die Entziehung bei Wegfall, und `Entziehung87.grundAbsicherung` auf main gibt dafür `gilt true`; für die gleich liegende Frage bei § 99 Abs 10 und § 117 Abs 10 antworten die Pakete 4 und 5 `offen` bzw. `nichtGeregelt`. Zwei Module widersprechen sich. Richtig: `offen` mit beiden Lesarten und Spannung (oder Wortlautfrage), ein gemeinsamer Baustein statt der Verdopplung zu `Baumeister99`. Die Aussage des Paketberichts, es sei dieselbe Regel, trifft nicht zu; Paket 4 ist inzwischen auf main.
5. **§ 130, `GewO/Sicherheitspersonal130.lean:45`.** Befund 1 behauptet: ‚Ein Bewacher darf keine fremden Aufgaben an sich ziehen.‘ Das steht nirgends in § 130 und wird von keinem Satz getragen. Befund 2 sagt ‚bei Sicherheitsgewerben‘; § 130 Abs 7 knüpft nur an die Tätigkeiten des § 129 Abs 1 an. Richtig: Befund 1 streichen oder auf das Gesagte beschränken, Befund 2 auf Berufsdetektive.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

6. **§ 134 Abs 1, p134/abs1, `GewO/Handwerk131.lean:228` (Kopf :46, :55).** Für alle Leistungen außer Gutachten gibt das Modell bei fehlendem Fachgebiet `offen`. VwGH Ro 2017/04/0001 (3. März 2020, Rn. 19 und 34) liest die Fachgebietsbindung für alle Tätigkeiten: »Die Lehrinhalte der jeweils einschlägigen Studienrichtung bzw. Schulart stecken somit auch den Rahmen des jeweiligen Fachgebietes des Ingenieurbüros ab.« Richtig: `ausDieserStelleNicht`, oder die Gegenlesart als Spannung. Der Kopfsatz, keiner der zwölf Treffer betreffe den gerechneten Inhalt, stimmt nicht; die Annahme nennt außerdem § 134 Abs 2 statt Abs 1.
7. **§ 135 Abs 6 Satz 3, p135/abs6/satz3, `GewO/Arbeitskraefte135.lean:343`.** `beschwerderecht` fehlt die Bedingung „Gegen einen Bescheid auf Grund eines solchen Antrages“. Mit `nichtGehoert` gibt es auch beim amtswegigen Bescheid ein Recht. Richtig: eigener Parameter.
8. **§ 133 Abs 1 Z 2, `GewO/Handwerk131.lean:148`.** `grabausmauerung` ist immer `nebenrecht`. Richtig: nur die „erforderlichen Ausmauerungsarbeiten“.
9. **§ 133 Abs 5 Satz 1, `GewO/Handwerk131.lean:200`.** Die Pflicht, ohne Planungsrecht „die Bezeichnung „Steinmetzgewerbetreibender“ … zu verwenden“, kommt nicht vor; eine andere, nicht irreführende Bezeichnung ergibt `nichtGeregelt`. Richtig: die Pflicht ausdrücken.
10. **§ 136a Abs 12 Satz 4, p136a/abs12/satz4, `GewO/Vermoegensberatung136.lean:410`.** Doc-Text und @key behaupten ‚Anmeldung mit Versicherungsnachweis‘ (§ 117 Abs 8 sinngemäß); keine der beiden Funktionen rechnet die Anmeldung. Richtig: Anmeldefunktion ergänzen.
11. **§ 137b Abs 6 Satz 2, `GewO/VersicherungsvermittlerPflichten137b.lean:132`.** ‚Nicht modelliert: Aufzeichnungspflicht der Behörde‘ ist falsch. Die Pflicht trifft „Die zur Versicherungsvermittlung Berechtigten“ (Aufzeichnungen führen, evident halten, Überprüfung ermöglichen). Richtig: modellieren.
12. **§ 136a Abs 6a Satz 3 und § 137b Abs 3a Satz 3, `GewO/Vermoegensberatung136.lean:97`.** Begründet mit ‚Verordnungsermächtigung‘ bzw. ‚Lehrplan‘. Inhaltlich ist festgelegt, dass mindestens die Hälfte der Weiterbildung nur bei bestimmten unabhängigen Bildungsinstitutionen absolviert werden darf; das will ein Betrieb wissen. Richtig: als Bedingung ausdrücken oder ehrlich begründen (§ 136a Abs 6a betrifft einen Lehrplan der Fachorganisation, keine Verordnung).
13. **§ 136a Abs 12, p136a/abs12/satz1, `GewO/Vermoegensberatung136.lean:376`.** Die angepassten Summen gelten als nicht belegt. Die Wirtschaftskammer (Fachverband Finanzdienstleister, Seite zur Vermögensschadenhaftpflicht, abgerufen 25. Dezember 2026) nennt seit 15. Jänner 2023: 1.503.730 Euro je Schadensfall, 2.255.594 Euro je Jahr. Eine Kundmachung im BGBl wurde nicht gefunden; das Gesetz passt die Beträge selbst an. Richtig: Fundstelle prüfen (Verbraucherpreisindex nachrechnen) und die Zahlen samt Quelle führen.
14. **§ 139 Abs 2 Z 4, `GewO/Waffen139.lean:133`.** „das Gravieren und Ziselieren von Schusswaffen“ ist ohne Einschränkung kein reglementiertes Gewerbe; für militärische Schusswaffen sagt das Modell nur `ausDieserStelleNicht`, weil der Gegenstand Waffe und Munition zusammenfasst. Richtig: `keinReglementiertes` für die militärische Schusswaffe.

### Klasse 3: schwacher Satz oder Test

15. **§ 136a Abs 12, `GewO/Vermoegensberatung136.lean:376`.** `mindestsummen136a` gibt nur die Eingabe zurück, und `none` heißt zugleich ‚unbekannte Beträge‘ und ‚vor der gelesenen Fassung‘ (anders als die Trennung in `GewO/Aussage.lean`). Richtig: eigener Ergebnistyp oder Funktion streichen.
16. **§ 135 Abs 2 Z 1, `GewO/Arbeitskraefte135.lean:132`, und `GewO/Sprengung132.lean` (`gleiche_erledigung`).** Ein für das Jahr belangloser zweiter Zeitraum schaltet von der Monats- auf die Tagesrechnung um (aus `nein` kann `offen` werden); dafür fehlt ein Test, ebenso für die Fälle aus Befund 3. `gleiche_erledigung` vergleicht dieselbe Funktion mit sich und trägt keinen Rechtsinhalt.

### Klasse 4: Prosa

17. **§ 136a, `GewO/Vermoegensberatung136.lean:74`.** Falsche Fundstelle: Das Zitat »keinen Hinweis darauf, dass … ausgeübten Tätigkeiten zustehen sollen« steht in VwGH Ro 2024/04/0004 im Rechtssatz J03, nicht J01.
18. **§ 130 Abs 10, `GewO/Sicherheitspersonal130.lean:35`.** Die Rechtsprechung nennt VwGH Ro 2025/04/0021 (25. November 2025, J03, J04) nicht, obwohl sie unmittelbar § 130 Abs 8 bis 10 betrifft: »Die Mitteilung … zeitigt weder für den Gewerbeinhaber noch für den betreffenden Arbeitnehmer unmittelbare Rechtsfolgen.« Die Ergebnisse ändern sich dadurch nicht.
19. **Spannungen ohne `**Art:**`** in `Arbeitskraefte135`, `Vermoegensberatung136`, `Versicherungsvermittlung137`, `VersicherungsvermittlerPflichten137b`, `WaffenbuchUndBetrieb143` (AGENTS 3.8). Mehrere sind Wortlautfragen oder Sache der Fehlerseite (KMG-Verweis, Kategorie D, Entwicklungshilfegesetz) und gehören nicht als Spannung geführt.
20. **§ 135 Abs 2 Z 5, `GewO/Arbeitskraefte135.lean:54` und Fehlerseite.** ‚Fachkräfte nach dem Entwicklungshilfegesetz‘; der Wortlaut sagt „Überlassung von Arbeitskräften bei der Entwicklungshilfe“. Richtig: Arbeitskräfte.
21. **Frage Elektrohändler (`Fragen/Gewerbe.lean:269`).** Die Antwort lässt ‚als Nebentätigkeit‘ weg (§ 137a Abs 1) und den Vorbehalt ‚Soweit … nicht anderes bestimmt ist‘.
22. **Frage Zahntechniker (`:288`).** ‚im Einzelfall‘ fehlt, ebenso die Handwerksberechtigung.
23. **Frage Sommerverleih (`:279`).** ‚vorübergehend‘ fehlt.
24. **`GewO/Sicherheitspersonal130.lean`.** Der Satzname `detektiv_bewacht_nur_beim_personenschutz` behauptet ein ‚nur‘, das Ergebnis ist `ausDieserStelleNicht`.
25. **§ 133 Abs 4, Frage Steinmetz (`:298`).** ‚Bestellungen darf er sonst in seinem Betrieb …‘: Die Annahme ist auch beim erlaubten Besuch zulässig; das ‚sonst‘ ist missverständlich.

## Werkzeuge

* `tools/stellen.py … --streng` (elf Module): 130/130 Absätze, 376/376 Sätze zugeordnet, 0 Fehler, 0 Warnungen.
* `tools/hinweise.py` (mit und ohne `--nur-fehler`): 0 Fehler, 0 Hinweise; 9 Rechtssatz-Zitate geprüft. Die falsche Rechtssatznummer (Befund 17) erkennt es nicht.
* `verify/zitate_gate.py` (offline): keine Meldung zu den neuen Modulen; Bestand unter der Ratsche.
* `verify/kernlogik.py`: 0 harte Verstöße, 7 Warnungen.
* `doppelte-saetze.py`: nur `hoechstdauer_grenzen` mehrfach (verschiedene Namensräume, unschädlich). `spannung-namen.py`: keine Meldung.
* Mutation: keine eigene (Auftrag); Zahlen nur im Paketbericht, nicht nachgeprüft.

## Wortvergleich

Jede rechnende Funktion gegen den im Modulkopf zitierten Wortlaut; einzelne Stellen zusätzlich gegen RIS (§§ 117, 130, 133, 135, 136a, 136e, 137a, 137b, 137d, 137e, 144).

| Funktion | Stelle | Ergebnis |
|---|---|---|
| bewachungDurchDetektiv, fahrzeugbegleitung, bezeichnung130, untersuchungsgrenze, verschwiegenheit, versagen130, verwendbar | § 130 Abs 1 bis 4 Satz 1, 5, 7, 8 | stimmt |
| anordnungZuBefolgen, legitimationspflicht | § 130 Abs 4 Satz 2, 6 | stimmt; `false` steht auch für ‚Satz regelt das nicht‘ |
| sicherheitsbehoerde, verzeichnisRechtzeitig, aenderungAnzeigeRechtzeitig, angabenVollstaendig, mitteilungUnzuverlaessig | § 130 Abs 9, 10 | stimmt |
| speditionsrecht | § 131 | stimmt |
| steinmetzrecht | § 133 Abs 1 bis 3 | Abweichung (Befund 8) |
| aufsuchenHinterbliebene, bestellungEntgegennehmen | § 133 Abs 4 | stimmt |
| bezeichnung133 | § 133 Abs 5 | Abweichung (Befund 9) |
| ingenieurumfang | § 134 Abs 1, 2 | Abweichung (Befund 6) |
| statikDurchBefugten, gruendung134, ingenieurVertretung | § 134 Abs 2 bis 4 | stimmt |
| zahntechnikerImMund | § 148a | stimmt |
| sprengungVoraussetzungen, lpdAnhoeren, erledigung, beginnAmNeuenStandort, waffenVoraussetzungenAnzeige | §§ 132, 147 Abs 1 | stimmt |
| ueberlassungBrauchtGewerbe, werkvertragIstUeberlassung | § 135 Abs 1, §§ 3, 4 AÜG | stimmt |
| hoechstdauerGewahrt (und darüber ausnahmeZ1) | § 135 Abs 2 Z 1 | Abweichung (Befund 3) |
| ausnahmeZ2 bis Z5, ausnahmeGreift, arbeitskraefteUeberlassung | § 135 Abs 2 | stimmt; alle fünf Ausnahmen vorhanden |
| mensch135, voraussetzungen135, zuverlaessigkeit135, entziehungPflicht, antragsrecht, gutachtenEinzuholen, gutachtenFristgerecht | § 135 Abs 3 bis 7 | stimmt |
| beschwerderecht | § 135 Abs 6 Satz 3 | Abweichung (Befund 7) |
| revisionsrecht | VwGH Ro 2021/04/0019 | stimmt; Wirtschaftskammer vorsichtig `offen`, die Begründung des VwGH (Wortlaut nennt nur Beschwerde) träfe auch sie |
| fuehrungskraefteVermittlung, istFuehrungskraft, unternehmensberaterLeistung, vermoegensberaterTaetigkeit, versicherungsrechtGilt, wertpapierForm, anmeldungVermoegensberater, vermittlerBeginn, wegfallPflichten | §§ 136, 136a Abs 1 bis 5, 8 bis 10 | stimmt |
| schulungVermoegensberater, schulungsnachweisBereit, personalEinsetzbar, hoechstensDreiUnternehmen, offenlegungErfuellt, haftungGeschaeftsherren, paragraf56WAGGilt | § 136a Abs 6, 7, 11 | stimmt; KMG 2019 § 1 Abs 1 Z 3 bestimmt die Veranlagungen |
| textsummen136a, mindestsummen136a, versicherung136a | § 136a Abs 12 | Befunde 13, 15 |
| nachhaftungZweiMonate, versicherungsentzug, vertreterEntzug | § 136a Abs 5, 10, 12 | Befunde 4, 10 |
| wertpapiervermittlerTaetigkeit, anmeldung…, beginn…, schulungZaehlt, dreijahresSchulung, schulungsnachweis136c, zuverlaessigkeitNachSchulungsverstoss, unternehmenGrenze, haftungOhneOffenlegung | §§ 136b bis 136d | stimmt |
| wertpapiervermittlerEntzug | § 136b Abs 3 | Befund 4 |
| istKreditvermittlung, anmeldung…, beginn…, bindung, unabhaengigerKreditmakler, mitteilungspflichtAusland, behoerdeInnerhalbMonat, mitteilungsinhaltVollstaendig, auslandBeginn, bedingungenRechtzeitig | §§ 136e bis 136g | stimmt |
| nichtAnzuwenden, hoechstensDreiMonate, jahrespraemieBis600, kleinvermittlungAusgenommen | §§ 137 Abs 6, 137a | stimmt (600 und 200 Euro, zeitanteilig, drei Monate) |
| vermittlungsArt, istVersicherungsvermittlung, istVersicherungsvermittler, form, andereFormRuht, wiederaufnahmeWirksam, inNebentaetigkeit, nichtGewerblicheBerufe, herkunftsstaat, istAufnahmestaat, istZweigniederlassung, istBeratung, versicherungsanlageprodukt, dauerhafterDatentraeger | § 137 | stimmt; istBeratung gibt nur die Eingabe zurück |
| fachlicheEignung, mindeststunden, schulung137b, schulungsnachweis137b, einsetzbar137b, euVermittlerDarfTaetig | § 137b | stimmt (bis auf Befunde 11, 12) |
| mindestsummen137c, versicherung137c, haftungserklaerungGenuegt, haftungSolidarisch, anmeldungVermittlung, beginnVermittlung, wirktGegenDritte, auslandUnterrichten | § 137c | stimmt |
| entzugVermittlung | § 137c Abs 5 | Befund 4 |
| aufnahmeNachMitteilung, mitteilungspflichtVermittler, angabenWeiterleitung, behoerdeWeiterleitet, auslandAufnahme, feststellungsbescheid137e, aenderungRechtzeitig, aenderungBekanntgabe | §§ 137d, 137e | stimmt |
| honorarAnspruch, geldweg, nebengeschaefte, nebenrechtEndet, anzeigepflichtGisa | § 138 | stimmt |
| vor1871, brauchtWaffengewerbe | § 139 Abs 1, 2 | stimmt |
| nichtReglementiert | § 139 Abs 2 | Befund 14; Munitionsverkauf der Z 5 nicht abgebildet |
| ortErlaubt | § 139 Abs 3, 4 | Abweichung (Befunde 1, 2) |
| istMilitaerisch, patronenladenIstErzeugung, waffenVoraussetzungen, betriebEinzustellen, nebenrecht142 | §§ 140 bis 142 | stimmt; Abs 3 nennt nur die Erzeugung, das Modell fasst lit a zusammen |
| bescheidMassnahme, zustaendigWeitereStaette, waffenbuchPflicht, waffenbuchFuer, eintragVollstaendig, buchVorlage, inverkehrbringen, nachInstandsetzung | §§ 143 bis 145 | stimmt; § 144 alt/neu am 29. und 30. Oktober 2026 im RIS verglichen (nur Abs 2 Z 4 geändert) |
| lpdBeiziehen, pflichtenGegenSicherheitsbehoerden, anzeigeRuhenRechtzeitig, anzeigeEmpfaenger147, behoerdeUnterrichtet, wirtschaftsministerZustaendig | §§ 146 bis 148 | stimmt |

## Zusatzfragen

1. **Nicht modelliert.** § 136f Abs 2 Satz 3 (EBA-Leitlinien), § 137d Abs 4 und 5 (Ministeraufgaben): Begründung trägt. § 136a Abs 6a und § 137b Abs 3a: nicht (Befund 12). § 137b Abs 7 Satz 4 und 5: Satz 5 hat eine Rechtsfolge (das Verfahren nach dem VI. Hauptstück entfällt); ‚Verweis‘ begründet das schwach. § 144 Abs 5 Satz 2: Die Gestaltungsvorgabe (Beweissicherung, waffenpolizeiliche Kontrolle) richtet sich auch an die Führung der Bücher; vertretbar als Verordnungsvorgabe, aber knapp.
2. **§ 130, §§ 131 bis 134, 148a.** Befunde 5, 6, 8, 9. Meldefristen und Zuverlässigkeit bei § 130 stimmen. Ein verstecktes Umkehrschluss-Ergebnis: Befund 5 (Prosa). Schlussteile nach Aufzählungen: nur die Module geprüft, keine eigene HTML-Sichtung.
3. **§ 135.** Ausnahmen vollständig; Höchstdauer falsch (Befund 3). Handfälle: ein Zeitraum 1. 1. bis 30. 6. 2027: `ja`; 1. 1. bis 1. 7. 2027: `nein`; Jahreswechsel wird auf das Kalenderjahr beschnitten (1. 11. 2026 bis 30. 6. 2027 zählt für 2027 sechs Monate: `ja`). Schaltjahr 2028: ein Zeitraum nach Monaten richtig, Summen mit derselben Schwäche. AÜG-Module (§§ 3, 4): gleiche Antwort.
4. **§§ 136, 136a.** Summen: Befund 13. Zweimonatsfrist: Befund 4. Der Vergleich mit § 87 Abs 1 Z 4a bis 4d und § 99: Paket 4 lässt § 99 Abs 10 offen, Paket 5 (`Baumeister99`, `Immobilien117`) `nichtGeregelt` bzw. `offen`, Paket 6 `keinEntzug`: dreimal verschieden bei sonst gleicher Zeitrechnung (verdoppelter Baustein). Schulung und Bezeichnung: stimmig.
5. **§§ 136b bis 136g.** Funktionen stimmen mit dem Wortlaut. HIKrG hat kein Modul; `MaklerG/Personalkredit` und das VKrG-Modul wurden nur per Suche auf Überschneidung geprüft, nicht Satz für Satz; kein Widerspruch bemerkt.
6. **§§ 137 bis 138.** Ausnahme § 137a richtig. Mindestsummen: 1 300 380 / 1 924 560 EUR (Delegierte VO (EU) 2019/1935, anwendbar ab 12. Juni 2020; die deutsche Fassung enthält statt des Datums einen Platzhalter) und 1 564 610 / 2 315 610 EUR (VO (EU) 2024/896, „Sie gilt ab dem 9. Oktober 2024“): im Volltext bestätigt.
7. **§§ 139 bis 148.** Befunde 1, 2, 14. § 144 in beiden Fassungen richtig (ab 30. Oktober 2026 Munition für alle Schusswaffen). WaffG-Vergleich nur für Kategorie C/D (§ 30).
8. **Fristen.** Rückwärts- und Behördenfristen nutzen `Grundlagen.Fristende`, freie letzte Tage `offen`; die Gutachtenfrist des § 135 Abs 6 verschiebt nach § 33 Abs 2 AVG. Nachhaftung zwei Monate ohne Verschiebung: vertretbar (Wirksamkeit, keine Handlungsfrist).
9. **Fragen.** Alle höchstens fünf Sätze, Sie-Form, klare Antwort am Anfang; Lücken siehe Befunde 21 bis 23, 25. Die Theoreme tragen die Zahlen und Ergebnisse. **Fehlerseiten:** Entwicklungshilfegesetz (§ 27 Abs 1 EZA-G: „tritt außer Kraft“) und Kategorie D (§ 30 WaffG: C sind alle Schusswaffen, die weder A noch B sind) im RIS bestätigt, sachlich; die Seite zur Kategorie D nennt die ändernde Novelle und Übergangsrecht nicht (nicht geprüft). **Zeit vor der Fassung:** nur `mindestsummen136a` vermischt sie mit ‚unbekannt‘ (Befund 15). **Rechtsprechung** zu den laut Bericht nicht abgefragten Paragrafen (nur Trefferzahlen, Rechtssätze VwGH): § 131: 21 (Güterbeförderung), § 132: 2, § 133: 0, § 136: 19, §§ 136b bis 137a: 0, § 137b: 8 (u. a. Ro 2024/04/0013, Ro 2021/04/0021 zu Abs 1 mit §§ 9, 39), §§ 137d, 137e, 140, 147: 0, § 142: 20, § 143: 6, § 144: 3, § 145: 1, § 146: 1, § 148: 18, § 148a: 1. Die Treffer wurden nicht gelesen.
10. **Rechenproben.** § 130: Verwendungsbeginn 18. 1. 2027, Verzeichnis spätestens 4. 1. (`ja`), 5. 1. (`nein`). § 134: Baumeistervorbehalt, anderes Büro: `verboten`. § 132: Sicherheitsbedenken offen, Zuverlässigkeit ja: `offen`. § 135: siehe 3. § 136a: Wegfall 4. 1. 2027, Einleitung 11. 1.: Bescheid 4. 3. `ja`, 8. 3. `offen`, 12. 3. `nein`. § 136b: wie § 136a. § 136f: Mitteilung 4. 1. 2027, Weiterleitung bis 4. 2. rechtzeitig. § 137: Prämie 600,00 Euro im Jahr ausgenommen, 600,01 nicht. § 137c: 8. 10. 2024: 1 300 380 EUR, 9. 10. 2024: 1 564 610 EUR. § 139: Befund 1. § 144: Gewehrmunition 29. 10. 2026 nicht einzutragen, 30. 10. 2026 einzutragen.
11. **Alle Nicht-modelliert-Stellen.** § 130 Abs 5 Satz 3, § 134 Abs 5, § 136a Abs 6a Satz 1, 2, 4 bis 6, § 137 Abs 5 Z 5, 7, § 137b Abs 4, Abs 6 Satz 1, § 137c Abs 6, § 138 Abs 3 Satz 2, § 141 Abs 2 Satz 2, § 142 Abs 6, § 143 Abs 1, 2, § 144 Abs 5 Satz 1: tragen. § 136c Satz 5, 6 (Lehrplan, Minister): tragen. § 138 Abs 5 Satz 1 (§§ 85, 86 sinngemäß): als Verweis vertretbar, nicht näher geprüft. Nicht tragend: Befunde 11, 12.
12. **Ausgeschlossen / nicht geregelt / offen.** Befunde 1, 2, 6, 14, 15; `false` als ‚regelt nichts‘ bei anordnungZuBefolgen und legitimationspflicht. Nur Eingabe zurück: istBeratung, anzeigepflichtGisa, zustaendigWeitereStaette, mindestsummen136a.
13. **@key.** Nicht berechnet: § 136a Abs 12 Satz 4 Anmeldung (Befund 10).
14. **Rechtsprechung zu §§ 130, 134, 135, 136a, 137, 139, 141.** § 130: Ra 2025/11/0065 und Ra 2026/01/0089 richtig eingeordnet (Parteienvertretung), Ro 2025/04/0021 fehlt (Befund 18). § 134: Ro 2017/04/0001 ändert ein Ergebnis (Befund 6). § 135: Ro 2021/04/0019 J02 passt; Ra 2025/06/0269 betrifft das Baurecht, kein Einfluss; Ra 2017/09/0005 L04 passt. § 136a: Ro 2024/04/0004 passt inhaltlich (Befund 17). § 137: Ro 2025/15/0017 J04 passt (Abs 2). §§ 139, 141: nur Trefferlisten, nicht gelesen.
15. **Übergang.** Vor den verwendeten Fassungen antworten die Module `none`; ein Übergangsrecht der §§ 376 ff ändert, soweit gesehen, nur den Nachweistermin nach § 376 Z 2 (Verweis in § 87 Abs 1 Z 4c), nicht die Ergebnisse dieses Pakets. §§ 376 ff nicht vollständig gelesen.
16. **Grenztests und Befunde.** Grenztests sind vorhanden; es fehlen die aus Befund 16 und die Schießstätte mit den Einzelhandlungen. Spannungen: keine hat eine `**Art:**` (Befund 19). Jedes Modul hat einen verständlichen Befund-Abschnitt; in `Sicherheitspersonal130` inhaltlich falsch (Befund 5).

## Satz für Satz

Alle elf Module und ihre zitierten Absätze gelesen (§§ 130, 131, 132, 133, 134, 135, 136, 136a bis 136g, 137, 137a bis 137e, 138 bis 148a); Ergebnisse in der Wortvergleichstabelle.

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Bau, kein Gate, keine Mutation; Testsätze nur gelesen.
* Die Höchstzahl von 15 Entscheidungsabrufen wurde **überschritten** (rund 21 Dokumente: fünf Volltexte, sonst einzelne Rechtssätze, ein Fehlabruf). Volltext gelesen bzw. durchsucht: Ro 2025/04/0021, Ro 2017/04/0001, Ro 2021/04/0019, Ro 2025/15/0017, Ra 2025/06/0269.
* Trefferlisten zu den übrigen Paragrafen nicht gelesen; OGH und VfGH nicht abgefragt.
* §§ 142, 143 und 145 bis 148 nur gegen die Zitate im Modulkopf, nicht neu aus dem RIS; die Kundmachung oder Indexrechnung zu § 136a Abs 12; die Novelle und Übergangsbestimmungen zur Kategorie D.
* Pakete 7 und 8 nicht gelesen.

## Erledigung

Jeder Befund wurde am Normtext geprüft. 24 treffen zu und sind behoben, Befund 17 trifft nicht zu.

1. `ortErlaubt` rechnet jede Handlung einzeln; auf der genehmigten Schießstätte sind Vermieten und Instandsetzen von Schusswaffen (auch militärisch) und der Verkauf von Schießbedarf für Berechtigte `gestattet`.
2. Bei der Volksbelustigung sind nur das Vermieten von Druckluftwaffen und der Verkauf ihrer Munition ausgenommen (neuer Gegenstand `munitionDruckluft`).
3. Höchstdauer: Tage des Jahres, ein Zeitraum und ganze Kalendermonate nach Monaten, sonst `ja` bis 179 und `nein` erst über 186 Tagen. Die Beispiele des Berichts sind Sätze (`ganze_monate_135`).
4. Gemeinsamer Baustein `GewO/EntzugNachWegfall`; mit unverzüglich neuem Nachweis `offen`. Benützt von §§ 99, 117, 136a, 136b, 137c (`entzug_ueberall_gleich`). Geändert ist damit auch § 99 Abs 10 (`CORRECTIONS.md`).
5. Befunde im Kopf von `Sicherheitspersonal130` auf das Gesagte beschränkt, Berufsdetektive statt Sicherheitsgewerbe.
6. Fachgebietsbindung für alle Leistungen (VwGH Ro 2017/04/0001 im Volltext gelesen): `ausDieserStelleNicht`; Kopf berichtigt.
7. `beschwerderecht` hat den Parameter `bescheidAufAntrag`.
8. `grabausmauerung` nur, soweit erforderlich.
9. Neu `bezeichnungspflicht133`.
10. Neu `anmeldung136a` (§ 136a Abs 12 Satz 4).
11. Neu `aufzeichnungspflicht137b`.
12. Neu `haelfteBeiUnabhaengigen136a` und `haelfteBeiUnabhaengigen137b`; die übrigen Sätze mit eigener Begründung.
13. Eine Kundmachung wurde nicht gefunden. Die Zahlen stehen als ‚nach Angabe des Fachverbands‘ mit Quelle und Abrufdatum in einem eigenen Ergebniswert; nicht aus dem Verbraucherpreisindex nachgerechnet.
14. Militärische Schusswaffe eigener Gegenstand: Gravieren und Ziselieren ist `keinReglementiertes`.
15. `mindestsummen136a` hat keine Eingabe mehr; vor der Fassung (`none`), unbekannt und Angabe des Fachverbands sind verschieden.
16. Ein Zeitraum ohne Tag im Jahr ändert nichts (Test); `gleiche_erledigung` gestrichen.
17. **Trifft nicht zu.** Das zitierte ECLI ‚…RO2024040004.J01‘ gehört im RIS zum Dokument `JWR_2024040004_20250605J03`, das den zitierten Satz enthält; die Nummer des RIS-Dokuments und die des ECLI laufen dort verschieden. Nichts geändert.
18. VwGH Ro 2025/04/0021 in der Rechtsprechung ergänzt.
19. Echte Spannungen haben `**Art:**`, Wortlautfragen stehen als Stichpunkte darunter.
20. ‚Arbeitskräfte‘ in Modul und Fehlerseite.
21. Frage Elektrohändler nennt Nebentätigkeit und den Vorbehalt; Satz dazu.
22. Frage Zahntechniker nennt Einzelfall und Handwerksberechtigung; Fälle im Beweis.
23. Frage Sommerverleih nennt ‚vorübergehend‘.
24. Satz heißt `detektiv_bewacht_beim_personenschutz`.
25. Frage Steinmetz nennt Betrieb oder erlaubten Besuch.

Außerdem: `anordnungZuBefolgen` und `legitimationspflicht` antworten mit `GewO.Aussage`; `istBeratung`, `anzeigepflichtGisa` und `zustaendig143` rechnen jetzt Bedingungen statt die Eingabe zurückzugeben; die Seite zur Kategorie D nennt BGBl. I Nr. 97/2018 (Übergangsrecht nicht gelesen, nicht erwähnt). Rechtsprechung zu §§ 131, 136 und 137b durchgesehen; sie ändert kein Ergebnis, Ro 2021/04/0021 und Ro 2024/04/0013 sind für die Zuordnung ‚Leitungsorgan‘ vermerkt.

**Offen:** ob § 139 Abs 3 auch die Gegenstände des Abs 2 erfasst und ob das Feilbieten auf Schießstätte und Volksbelustigung mitgemeint ist (Wortlautfragen); Kundmachung zu § 136a Abs 12; Übergangsrecht zur Kategorie D; §§ 376 ff. Mutation siehe Paketbericht. Kein Gate und kein Vollbau.
