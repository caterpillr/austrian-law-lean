# Zweite Prüfung: Grundsteuerbefreiung nach Landesrecht

## Review: Grundsteuerbefreiung Burgenland, Salzburg, Vorarlberg (zweite Prüfung, 31. 12. 2026)

Zuerst blind aus den gespeicherten RIS-Texten und den Fragesätzen, dann gegen das Modell. Ohne RIS-Abruf und ohne Build; die
Gegenbeispiele sind von Hand durch die Definitionen verfolgt, nicht im Kernel nachgerechnet. Klassen: 1 Ergebnis falsch,
2 irreführend oder fehlend, 3/4 kleiner.

### Befunde

#### G1 (1) Salzburg: Anzeige im Beendigungsjahr übergeht § 4 Abs 3 Z 2
`AustrianLawLean/SlbgBautenGrStBG/Befreiung.lean`, `wirkt`.
Gesetz: „Die Steuerbefreiung wird mit dem Beginn des Kalenderjahres wirksam, das auf die Beendigung der Bauführung (Abs. 5) folgt,
wenn […] 2. bis zu diesem Zeitpunkt die Voraussetzung gemäß § 2 Abs. 2 Z 1 oder 2 erfüllt ist“.
Bei `anzeige.jahr + 1 ≤ j` wird nur `baubehoerde` gelesen. `bezugsfertig` 15. 3. 2010, `anzeige` 1. 4. 2010,
`nutzungBisOkt := false`: für 2011 `ja`. Mit Anzeige am 1. 4. 2011 ergibt derselbe Fall `nein`. Die frühere Korrektur hat nur Z 3
nachgezogen.
Behebung: Den Zweig nach `j = y + 1` und `j > y + 1` trennen (oder nach `anzeige.jahr ≤ y`): Für das Jahr `y + 1` gilt bei jeder
Anzeige vor dem 1. Oktober `y + 1` die Verbindung von `nutzungBisOkt` und `baubehoerde`. Test mit obigem Fall.

#### G2 (1) `nein` aus einer Fassung, die das Modul selbst für nicht gelesen erklärt
`BgldGrStBG/Befreiung.lean` und `VlbgGrStBG/Befreiung.lean`, `befreitImJahr` (Zweig `| .nein => .nein`), ebenso Salzburg.
Kopf Burgenland: „Bescheide, die vor dem 19. Dezember 2024 ausgestellt wurden, gibt `befreitImJahr` als `offen` aus“. Kopf
Vorarlberg: „für Vollendungen davor gibt `befreitImJahr` `offen` aus“.
Das gilt nur für `ja` und `offen`:
- Burgenland: Bescheid 15. 3. 2010, wirksam 2010, Antrag 15. 5. 2011, Jahr 2011: `nein`. Das `nein` stammt allein aus der
  Sechsmonatsfrist des § 3 Abs 2 in der Fassung LGBl. 99/2024 (§ 8 Abs 6), die alte Fassung ist nicht gelesen.
- Vorarlberg: Vollendung 2010, ungeförderte Mietwohnung 81 m², Jahr 2011: `nein`, allein aus § 1 in der Fassung seit 2023.
- Salzburg: Bauführung vor dem 1. 7. 1998 mit nicht erfüllter Nutzung nach § 2: `nein`, obwohl der Kopf `offen` zusagt.
Behebung: Nur solche `nein` vor dem Tor durchlassen, die in jeder Fassung feststehen (etwa Jahr vor dem Beginnjahr); sonst `offen`.
Falls die Vorrangregel „nein bleibt nein“ bleiben soll, braucht es den Beleg, dass die alte Fassung gleich lautete.

#### G3 (1) Salzburg: Fristende 30. September am Wochenende
`SlbgBautenGrStBG/Befreiung.lean`, `wirkt` (`f.anzeige.monat < 10`).
Gesetz: „vor dem 1. Oktober dieses Jahres erstattet wird“.
Der 30. 9. 2012 ist ein Sonntag. `bezugsfertig` 15. 11. 2011, `anzeige` Montag 1. 10. 2012: für 2012 `nein`. Burgenland und
Vorarlberg behandeln denselben Fall (Ende nach § 108 Abs 3 BAO, für AVG gleich § 33 Abs 2) als `offen`; Salzburg erwähnt die
Verschiebung nirgends. Die Regeln zu Fristen in AGENTS.md verlangen den Kalenderbaustein und bei offener Verschiebung `offen`.
Behebung: Ende 30. 9. über `rechtzeitigBis` prüfen (zwischen rechnerischem und verschobenem Ende `offen`), Grenzfall 2012 als Satz.

#### G4 (2) Salzburg: § 5 Abs 3 führt zu `nein`
`SlbgBautenGrStBG/Befreiung.lean`, `befreitImJahr`; `PRUEFBLATT.md` („§ 5 […] Abs 3 (Wiederherstellung) no effect“).
Gesetz: „Im Fall einer Wiederherstellung des vorherigen Zustandes wird die Steuerbefreiung auf Antrag vom Beginn des der
Antragstellung folgenden Kalenderjahres an für die restliche Dauer der ursprünglichen Steuerbefreiung wieder gewährt.“
Entzug 2015, Wiederherstellung und Antrag 2017: für 2018 `nein`. „Nicht modelliert“ nennt das jetzt, aber nicht Modelliertes darf
nicht als `nein` erscheinen; „no effect“ im Prüfblatt ist falsch.
Behebung: Feld für den Wiederherstellungsantrag (dann `ja` ab dem Folgejahr bis `y + 12`), oder nach einem Entzug `offen`.

#### G5 (2) Salzburg: die Übergangsregel der Aufhebung wird nicht angewendet
`SlbgBautenGrStBG/Befreiung.lean`, `befreitImJahr`, `aufhebungJahr`, Kopf „Geltungsbeginn“.
LGBl. 69/2026 § 2: „Bis zum 31. Dezember 2026 auf Grund des im § 1 genannten Gesetzes gewährte Grundsteuerbefreiungen bleiben
unberührt.“
Der Kopf zitiert die Regel, das Modell gibt ab 2027 für jeden nicht ausgeschlossenen Fall `offen`: auch für eine längst gewährte
Befreiung (Beendigung 2020, Jahr 2027, klar `ja`) und für eine, die bis 31. 12. 2026 nicht gewährt wurde (klar nicht mehr). Die
Begründung „Weitergeltung neuer Befreiungen sind nicht geprüft“ passt nicht zum gelesenen § 2.
Behebung: Feld `gewaehrtBis2026 : Wertung`; `ja` führt zur gerechneten Antwort, `nein` ab 2027 zu `nein`, `offen` zu `offen`.
Test für beide Seiten.

#### G6 (2) Übersichtszeile: die 24-Monats-Frist des § 1 Abs 2 fehlt
`site/beitraege/fristen/BgldGrStBG.md` (ebenso `Alltagsfristen/BgldGrStBG.lean`).
Die Zeile nennt „geförderten oder förderbaren Neubau“, 6 Monate und als Folge „Die Befreiung beginnt erst später“. Ohne
Fördermittel gilt zusätzlich: „wobei ein solcher Antrag binnen 24 Monaten ab Erteilung der Baufreigabe bzw. Baubewilligung
einzubringen ist.“ Wer diese Frist versäumt, bekommt nach dem Modell (`gegenstand`) gar keine Befreiung. Die Zeile überlebt den
Fall nicht.
Behebung: Zweite Zeile (Feststellung der Förderbarkeit bei der Landesregierung, 24 Monate ab Baufreigabe/Baubewilligung) oder
die erste Zeile auf den Antrag bei der Gemeinde beschränken und die Vorstufe samt Folge nennen.

#### G7 (2) Salzburg-Fragen: das Jahr der Fertigstellung fehlt
`Fragen/GrundsteuerBefreiung.lean`, `frage_sbg_anzeige_vor_oktober` (und die Folgefrage).
§ 4 Abs 3: Beginn mit dem Jahr, „das auf die Beendigung der Bauführung (Abs. 5) folgt“.
Die Frage nennt nur die Anzeige am 30. September 2011. Ist der Bau 2011 fertig geworden, lautet die Antwort „nein, ab 2012“. Das
„Ja“ hängt an `bezugsfertig` 15. 11. 2010 im Beispiel.
Behebung: „Der Bau ist seit 15. November 2010 bezugsfertig.“ in die Frage.

#### G8 (3) Salzburg: Befund und Annahme zu „dieses Jahres“ passen nicht zum Code
`SlbgBautenGrStBG/Befreiung.lean`, „Befunde“, „Annahmen“.
Kopf: „Das Modell liest ‚dieses Jahres‘ als das Jahr der Anzeige“. Der Code prüft `anzeige.jahr = y + 1 ∧ monat < 10`, also das
auf die Beendigung folgende Jahr (die grammatisch nächstliegende Lesart). Unter „Jahr der Anzeige“ wäre eine Anzeige im März
`y + 3` rechtzeitig und wirkte ab `y + 1`; das rechnet der Code nicht. Behebung: Befund und Annahme auf das Folgejahr umstellen.

#### G9 (3) Zusammenrechnung und Mietgrenze sind als Lesart fest verdrahtet
`nutzungGenuegt` (§ 2 Abs 2 Z 1, „mindestens zur Hälfte ständigen Wohnzwecken oder der gewerblichen Fremdenbeherbergung“): 30 %
und 30 % geben `nein`. `grenzeLitB` (§ 1 Abs 1 lit b, „und bei Dienstnehmer- und Mietwohnungen 80 m²“): Einpersonen-Mietwohnung
mit 75 m² gibt `ja`. AGENTS.md verlangt `offen` oder die Lesart im Doc-Kommentar samt Satz, der den Unterschied zeigt; der Satz
fehlt in beiden Fällen.

#### G10 (4) Kleines
- `VlbgGrStBG`, `grenzeLitB`: Docstring „`none` bei einem Haushalt ohne Person“, aber `grenzeLitB 0 true = some 80`.
- `VlbgGrStBG`, Docstring `beispielVerschoben` und `frage_vlbg_frist_wochenende`: „erfüllt sind,.“ bzw. „erfüllt sind, (§ 4“.
- Burgenland-Fragen 1 und 2: Die Frist hängt am Ausstellungstag; die Frage sagt nur „im März 2025“ (gemeint 13. März).
- `BgldGrStBG`: `@key p5/abs1` doppelt in `befreitImJahr`.
- `PRUEFBLATT.md` Abschnitt 3 sagt „Nicht abgefragt“, die Modulköpfe berichten Abfragen vom 31. 12. 2026.

### Nachgelesen und ohne Fund
- Prüfblatt „no effect“: Bgld § 6 (Zuständigkeit) und Vlbg § 3 (Antrag, Unterlagen) bestätigt; Sbg § 5 Abs 3 nicht (G4).
- Bgld: 6 Monate, 15 Jahre (2039/2040), § 2 Abs 3 und § 7 Abs 1 (ab nächstem 1. Jänner), Aufrunden in `hundertsatz`, Entzug.
- Sbg: eineinhalbmal (`≤`), 120 m² einschließlich, zwölf Jahre, 1. Oktober an Werktagen.
- Vlbg: 130/150 (mehr als fünf, Rollstuhl), Tabelle lit b, 20 Kalenderjahre, Beginn im Antragsjahr bei Verspätung, 8./9. 5. 2027,
  Rundung bis 0,5 Cent ab.

## Review Grundsteuerbefreiung Burgenland, Salzburg, Vorarlberg (Lean-Sätze und Prosa)

Grundlage: der Diff des Pakets, Normtexte aus dem RIS-Zwischenspeicher. Kein Build, kein Netz.
Gegenbeispiele sind von Hand ausgewertet, nicht kompiliert.

### Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Keine gefunden. Wochentage, Grenzwerte in den Beispielen und `rundeCent` stimmen.

### Klasse 2 (Widerspruch zwischen Text/Prosa und Code)

**2.1 `SlbgBautenGrStBG/Befreiung.lean`, `wirkt`: „in jedem Fall“ ist falsch.**
Docstring: „Ab dem Jahr nach der Anzeige wirkt sie in jedem Fall (§ 4 Abs 4).“ Der Code gibt dort `baubehoerde` zurück, also `.offen` oder `.nein`.
§ 4 Abs 4 (späterer Antrag) nennt die Feststellung der Z 3 nicht.
Fix: entweder im späten Zweig `.ja`, oder Docstring und Annahmen: „Lesart: Z 3 gilt auch bei späterer Antragstellung“. Ist das offen, dann `.nein` dort zu `.offen`.

**2.2 `wirkt`: Anzeige im Beendigungsjahr übergeht Z 2.**
`anzeige.jahr + 1 ≤ j` greift schon für j = y+1. Gegenbeispiel: `befreitImJahr {beispielNeubau with anzeige := ⟨2010,12,1⟩, nutzungBisOkt := false} 2011 = .ja`.
Die Befunde sagen für diesen Fall: „dort gelten Z 2 und Z 3 ebenso“. Die Anzeige im Jahr y ist vor dem 1. Oktober y+1 erstattet, also gilt § 4 Abs 3.
Fix: den Abs-3-Zweig für `j = y+1 ∧ anzeige < 1. 10. y+1` zuerst prüfen; Satz für diesen Fall.

**2.3 Salzburg, Befunde und Annahmen: „dieses Jahres“ falsch beschrieben.**
Prosa: Das Modell liest „dieses Jahres“ als „Jahr der Anzeige“; genannte Gegenlesart ist das Beendigungsjahr.
Der Wortlaut legt das Folgejahr der Beendigung nahe („auf die Beendigung ... folgt, wenn ... dieses Jahres“), und genau das rechnet der Code (`f.anzeige.jahr = y + 1`).
Fix: Befund und Annahme entsprechend umschreiben, der Befund entfällt wohl ganz.

**2.4 `befreitImJahr` (alle drei Module): `nein` läuft am Geltungsbeginn-Tor vorbei.**
Die Köpfe sagen „... vor dem 19. Dezember 2024 ausgestellt ..., gibt `befreitImJahr` als `offen` aus“ (Bgld), „für Vollendungen davor gibt `befreitImJahr` `offen` aus“ (Vlbg), „Bauführungen vor dem 1. Juli 1998 ... `offen`“ (Sbg). Der Code gibt aber zuerst `.nein` zurück.
Gegenbeispiele:
- Vlbg: `{beispielFall with meldung := ⟨2010,5,10⟩, antrag := ⟨2012,5,10⟩, nutzflaecheGesamt := 200, nutzflaecheNeu := 200}`, 2011 ergibt `.nein`. Das folgt aus der Flächengrenze von 2023, die alte Fassung ist nicht gelesen.
- Bgld: `{beispielAlt2010 with antragEingebracht := ⟨2011,9,15⟩}`, 2010 ergibt `.nein` (nach der heutigen §-3-Frist).
- Sbg: `{beispielNeubau with bezugsfertig := ⟨1997,11,15⟩, anzeige := ⟨1997,12,1⟩, wohnzweckHalb := false}`, 1998 ergibt `.nein`.

Fix: das Tor vor die Auswertung ziehen (`if vorBeginn then .offen else r`), höchstens fassungsunabhängige `nein` (Zeitraum abgelaufen) davor. Je Modul ein Satz mit einem solchen Fall.

### Klasse 3 (mehr behauptet als bewiesen, stille Entscheidung)

**3.1 Sbg `baubehoerde_nein`:** „auch bei später Anzeige“, aber das Beispiel hat die rechtzeitige Anzeige 30. 9. 2011 und nur das Jahr 2012. Fix: `beispielSpaet` verwenden oder den Zusatz streichen (mit 2.1 abstimmen).

**3.2 Sbg `nach_aufhebung_offen` und Kopf „für Jahre ab 2027 `offen`“:** Allgemein falsch, `befreitImJahr beispielNeubau 2027 = .nein` (Zeitraum abgelaufen). Fix: „für im Jahr 2027 noch laufende Befreiungen“.
Außerdem sagt der Kopf selbst, bis 2026 gewährte Befreiungen blieben unberührt (§ 2 Aufhebungsgesetz). `beispielJung` (2021) gibt trotzdem `offen`. Fix: Gewährung als Eingabe, oder begründen, warum offen.

**3.3 Sbg `nutzungGenuegt`, offene Lesart im Code:** Wohnen und Beherbergung werden nicht zusammengerechnet, 30 % + 30 % ergibt `nein`. AGENTS.md: offene Lesarten nicht im Code entscheiden. Mit zwei `Bool` ist der Fall nicht einmal darstellbar, ein Beispiel oder Satz fehlt. Fix: Eingabe „zusammen mindestens Hälfte, einzeln nicht“ mit Ergebnis `.offen`.

**3.4 Sbg § 5 Abs 3:** Nach Entzug gibt `befreitImJahr` für alle Folgejahre `.nein`, obwohl der Text eine Wiedergewährung auf Antrag kennt. Steht unter „Nicht modelliert“, das `nein` ist trotzdem eine Aussage. Fix: `Entzug` um „wiederhergestellt“ erweitern und dort `.offen`.

**3.5 `rechtzeitigBis`/`wirkt` (Bgld, Vlbg): Antrag vor Fristbeginn zählt still als rechtzeitig** (Antrag vor Ausstellung des Bescheids bzw. vor Vollendung). Sbg gibt im gleichen Fall `offen`. Fix: `.offen` oder als Lesart in den Annahmen nennen.

**3.6 `neubau_unverbaut`:** „ist immer ein Neubau“, bewiesen für ein Beispiel. Fix: `∀ f, f.verbaut = false → neubauGilt f = true`.

**3.7 Bgld `hundertsatz`:** Die Lesart kehrt den Wortlaut um, aber kein Satz zeigt den Unterschied (AGENTS.md verlangt ihn). Fix: Beispiel mit dem Wortlautverhältnis (1000/333, aufgerundet 301 %) gegen 34.

**3.8 Fragen `frage_sbg_anzeige_vor_oktober` / `_nach_oktober`:** Die Frage nennt das Jahr der Fertigstellung (2010) nicht, die Antwort hängt daran. Fix: „bezugsfertig im November 2010“ ergänzen. In der zweiten ist „zwölf Jahre ab 2011“ nicht Teil des Satzes; `befreitImJahr beispielSpaet 2022/2023` aufnehmen.

### Klasse 4 (Unschärfen)

- Tippfehler „erfüllt sind,.“ (`beispielVerschoben`) und „erfüllt sind, (§ 4 Abs 1“ (`frage_vlbg_frist_wochenende`).
- Sbg Kopf „Geltungsbeginn“: „Das Modell gibt für sie `offen` aus“ steht doppelt.
- `grenze_null_personen`: gilt nur für `miet = false`; `grenzeLitB 0 true = some 80`. Docstring einschränken oder `none` auch dort.
- `grundsteuer_antrag_sechs_monate` (Alltagsfristen): „erst ab 2026“ ist nicht im Satz; `befreitImJahr beispielSpaet 2026 = .ja` ergänzen.
- Vlbg, fehlende Grenzfälle: 80/81 m² (nur 81), 130/131 m² (lit a), 5 Personen bei `grenzeLitA`, Tabellenwerte für 2 bis 4 Personen.
- Vlbg 80-m²-Lesart: Der Befund nennt nur den Einpersonenfall (Grenze höher). Ergebnisrelevant für das `nein` ist der Fall ab zwei Personen (80 statt 95 bis 130); ergänzen.
- Ohne Beispiel oder Satz: COVID-Zweig in `rechtzeitigBis` (beide Module), Weg `feststellung` mit `ja` und mit versäumter 24-Monats-Frist, `zusicherung := false`, `neubauOderAufbau := false`, `nutzungBisOkt := false`, Anzeige vor Bezugsfertigkeit.
- COVID-Zweig: Jedes `nein` wird `offen`, auch bei Eingang Jahre später. Auf ein spätestes mögliches Ende begrenzen.
- Bgld `gegenstand`: Weg `zusage` ohne Zusicherung gibt `nein`, auch wenn Abs 2 offenstehen könnte. Im Docstring sagen „nur für den gewählten Weg“.
- Sbg § 4 Abs 3 Z 3 „soweit dies nach dem Baupolizeigesetz vorgesehen ist“: nicht ausgewiesen. In den Annahmen sagen, dass `baubehoerde = .ja` diesen Fall mit abdeckt.
- Bgld § 7 Abs 1 (`altbescheid_spaet`): über `befreitImJahr` praktisch nicht erreichbar (Tor 2024); im Kopf sagen.
- Bgld Befund zu § 5 („ergibt sich aus dem Wortlaut nicht von selbst“): „mit Ablauf des Kalenderjahres“ ist eindeutig, das Jahr zählt mit. Befund, Annahme und `frage_bgld_entzug` („ist eine Auslegung“) entschärfen.
- `nach_letztem_jahr_nein`, `vor_beginn_nein`, `nach_zwanzig_jahren`, `vor_vollendung_nein`, `nach_gesamtzeitraum_nein`: entfalten nur den ersten Zweig; im Docstring so ausweisen.

### Ohne Befund

Keine unerfüllbaren Hypothesen, keine stillen `Bool`-Defaults (nur `Wertung := .offen`), keine ungelesenen Felder.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| G1, Lean 2.2 | Behoben: im ersten Jahr zählen Anzeigefrist, Nutzung und Feststellung immer (`wirkt`), Satz `anzeige_im_beendigungsjahr_ohne_nutzung`. |
| G2, Lean 2.4 | Behoben: Das Fassungstor steht in allen drei `befreitImJahr` vor der Auswertung. |
| G3 | Behoben: `anzeigeRechtzeitig` gibt zwischen 30. September und nächstem Werktag `offen`; Satz `anzeige_wochenende_offen`. |
| G4, Lean 3.4 | Behoben: `Entzug.wiederBeantragt`, Satz `wiedergewaehrung_2018`. |
| G5, Lean 3.2 | Behoben: Eingabe `gewaehrtBis2026`, Satz `nach_aufhebung`. |
| G6 | Behoben: Die Übersichtszeile nennt die 24-Monats-Frist und ihre Folge. |
| G7, Lean 3.8 | Behoben: Die Salzburg-Fragen nennen die Bezugsfertigkeit. |
| Lean 2.1 | Behoben: Docstring nennt die Lesart (Feststellung auch bei später Antragstellung). |
| Lean 2.3, G8 | Behoben: „dieses Jahres“ ist als Jahr nach der Beendigung beschrieben. |
| Lean 3.1 | Behoben: Satz nutzt die späte Anzeige. |
| Lean 3.3, G9 | Behoben für Salzburg (`zusammenHalb`, Ergebnis `offen`); Vorarlberg: Lesart bleibt, Satz `grenze_miet_lesart` zeigt den Unterschied. |
| Lean 3.5 | Als Lesart in den Annahmen genannt. |
| Lean 3.6, 3.7 | Behoben (`neubau_unverbaut` allgemein, `hundertsatz_lesart`). |
| G10, Klasse 4 | Tippfehler, Docstrings, Datum der Burgenland-Frage, doppelter `@key`, Prüfblatt behoben; Frage zum Entzug ohne den Zusatz. Offen gelassen: weitere Grenzfall-Beispiele, die Eingrenzung der Frühjahrs-2020-Hemmung (bleibt vorsichtig `offen`) und die Kennzeichnung der Sätze, die nur den ersten Zweig entfalten. |

## Schlussprüfung (31. 12. 2026)

Die Korrekturen oben gegen den Wortlaut der drei Gesetze und des Aufhebungsgesetzes gelesen. Geändert:

* Salzburg, `wirkt`: War die Anzeige rechtzeitig, die Nutzung aber nicht bis zum 1. Oktober erfüllt, gab das Modell ab dem Folgejahr `ja`. § 4 Abs 4 regelt nur die spätere Antragstellung; jetzt `offen` (`nutzung_erst_nach_oktober`).
* Salzburg, `befreitImJahr`: Wiedergewährung erst 2026 beantragt, Befreiung bis Ende 2026 nicht gewährt: jetzt `nein` statt `offen` (`wiedergewaehrung_nach_aufhebung`).
* Burgenland: Befund zu § 5 gestrichen (der Wortlaut ist eindeutig), Satz zur Suche beim VwGH berichtigt.
* Befund auf der Webseite neu gefasst: Der alte Text sprach von Förderzusagen für alle drei Länder und sagte, das Salzburger Gesetz sei schon aufgehoben.
