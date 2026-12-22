# Review PR #1256: EO-Fristen Teil (c), § 95 EheG, § 38 EPG

Zweiter Leser, Stand 13b73c5a. Nur gelesen, nichts gebaut: Sätze und Beweise sind **nicht** geprüft.

**Ergebnis:** K1: 0 · K2: 3 · K3: 0 · K4: 5. Die umgestellten Zeitabläufe stimmen am Normtext und in der Richtung; keine versteckte Handlungsfrist, keine doppelte Verschiebung gefunden.

## Befunde

### K2-1 Hemmung des § 95 EheG: flaches „erloschen“
`AustrianLawLean/Fragen/EingetragenePartnerschaft.lean:74-83`, `EheG/Aufteilung.lean:275-290`, `EPG/Aufteilung.lean:257`, `EO/Ehewohnung382j.lean:204-214`

Norm (§ 95 EheG): „Der Anspruch auf Aufteilung ehelichen Gebrauchsvermögens und ehelicher Ersparnisse erlischt, wenn er nicht binnen einem Jahr nach Eintritt der Rechtskraft der Scheidung, Aufhebung oder Nichtigerklärung der Ehe durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht wird.“

RS0034613: „Die allgemeine Verjährungsbestimmung des § 1497 ABGB ist auf die Präklusivfrist des § 95 EheG - auch in Ansehung des vom Antragsgegner gestellten Gegenantrages - analog anzuwenden.“ Ebenso 1 Ob 536/92 (Vergleichsverhandlungen hemmen).

Die Frage antwortet „Ja, im Modell: Der Anspruch erlischt“, `anspruchBleibt` gibt `.nein`, `grenzeAnspruch382j` `.ausgeschlossen`, die Sätze sagen „nie“. Die Hemmung steht nur im Modulkopf („nicht modelliert“). Wer verhandelt hat oder nach § 1497 ABGB unterbrochen hat, bekommt eine falsche Auskunft. Beim EPG ist auch das eine Folgerung.

Vorschlag: Entweder Eingabe für Hemmung/Unterbrechung (Voreinstellung „nein, behauptet keine“, bei Behauptung `offen`), oder mindestens in Frage, Antwort und Doc-Kommentaren ausdrücklich „ohne Hemmung (etwa durch Vergleichsverhandlungen, § 1497 ABGB analog, RS0034613)“. Die Ausgleichszahlung (1 Ob 46/13s) berührt keine Frage, die Nennung im Kopf genügt.

### K2-2 Vor 2000 `offen`, wo das Ergebnis feststeht
`EO/Anfechtungsfrist444.lean:128-131` (Satz `:475`), `EheG/Aufteilung.lean:262-269`

`else if ende.jahr < 2000 then .offen` gilt für **jeden** späteren Tag, auch 13 Monate oder 20 Jahre nach dem Ende. Das ist sicher verspätet; `verschiebung_ab_2000_444` wurde dafür von `.nein` auf `.offen` geändert. Beim § 95 EheG (auch § 38 EPG, § 382j) bekommt eine vor Jahrzehnten geschiedene Person „offen“, und 2 Ob 636/90 kann nur an nachgebildeten Jahren (2016/17) gezeigt werden.

Vorbilder, die vor 2000 rechnen: `GmbHG.Uebergang1980.tag1980`/`kalender1980`, so genutzt in `WGG.UebergangBestand.fristBis` mit `Regel.zivilrecht`. (Der Doc-Kommentar von `kalender1980` sagt „nur für `Regel.keine` und `Regel.art5`“; vor der Übernahme klären.)

Vorschlag: Diese Bausteine verwenden. Einfacher: `offen` nur für die ersten Tage nach dem Ende (höchstens so weit, wie eine Verschiebung reichen kann), danach `.nein`.

### K2-3 Widerspruch zu AGENTS.md: Höchstfristen fest unverschoben
`EO/Fristart78.lean:34-37`, betroffen `EO/Verkauf264.lean:221`, `Verkaufsverwahrung274f.lean:367`, `Durchfuehrung276.lean:256`, `Verwertung269.lean:484` und die übrigen Zeitabläufe

AGENTS.md: „Rückwärts-, Höchst- und Verjährungsfristen werden nicht still verschoben und nicht still unverschoben gelassen; wo weder Text noch Rechtssatz es anordnen, ist die Verschiebung eine offene Lesart (beide Enden rechnen, dazwischen `offen`).“

Der Kopf sagt selbst: „Dass ein bloßer Zeitablauf nicht rückt, ist unsere Lesart; eine Entscheidung zur EO ist nicht gefunden“. Trotzdem liefern die Module `ja`/`nein`. Still ist das nicht (Lesart genannt, Beispiel vorhanden, `Art78.zeitablauf` steht schon seit Teil (a) auf main und entspricht dem Plan des Auftraggebers), aber die Regel verlangt bei Höchstfristen `offen`.

Vorschlag: Entscheidung der Betreuung. Entweder AGENTS.md um den Zeitablauf ergänzen (bloßer Zeitablauf darf als genannte Lesart mit Beispiel fest sein) oder §§ 264a, 273 Abs 1, 275a Abs 2, 277 Abs 3 Z 4 auf `ungeklaert`. In jedem Fall „Lesart“ in die Doc-Kommentare der Definitionen, die es noch nicht sagen.

### K4-1 4 Ob 285/04x: Aussage ist nicht tragend
`EheG/Aufteilung.lean:66-69`, `:273`. Die Stelle („nach herrschender Auffassung … Die Postaufgabe des Antrags reicht nicht aus, weil § 89 GOG nur auf prozessuale Fristen anzuwenden ist“) ist Ausgangspunkt der Begründung; der Antrag war rechtzeitig, entschieden wurde über die Verbesserungsfrist. Vorschlag: „(nicht tragend)“ ergänzen.

### K4-2 Antwort zum EPG schreibt dem OGH zu viel zu
`Fragen/EingetragenePartnerschaft.lean:78-83`. „Die letzten drei Sätze … folgen aus … der Rechtsprechung dazu (4 Ob 285/04x, 2 Ob 636/90)“: „An diesem Tag wäre der Antrag noch rechtzeitig“ folgt aus dem Wortlaut; 2 Ob 636/90 entscheidet nur den **Sonntag** (Samstag: Art 5 EuFrÜb, Feiertag: Wortlaut § 903 Satz 3 ABGB, Karfreitag offen). Vorschlag: „Die Regel zur Post folgt aus 4 Ob 285/04x (dort nicht tragend), die zum freien Tag aus § 903 ABGB, für den Sonntag entschieden in 2 Ob 636/90; beides zum EheG.“

### K4-3 Abgrenzung zu § 304 Satz 3 unvollständig erklärt
`EO/Fristart78.lean:37`. §§ 264a und 275a Abs 2 sind wie § 304 Satz 3 („höchstens so lange zuwarten, dann handeln“): nach Ablauf muss das Organ anordnen bzw. versteigern. Warum dort keine Leistungsfrist? Bei § 277 Abs 3 Z 4 („bis zu welchem Zeitpunkt Gebote zulässig sind … vier Wochen nicht überschreiten“) sind die Gebote Handlungen innerhalb der Frist; begrenzt ist freilich die festzusetzende Dauer. Vorschlag: beide Gegenargumente in einem Satz beantworten.

### K4-4 CORRECTIONS.md unvollständig
`CORRECTIONS.md:17-21`. In der EPG-Zeile fehlt: `anspruchBleibt` gibt bei einem Jahresende vor 2000 jetzt `offen`. Außerdem ist `uebrige71a_wie_119ZPO` (`EO/Ediktsdatei71.lean:391`) durch eine neue Hypothese schwächer; das nennen, falls Sätze als veröffentlichte Ergebnisse gelten.

### K4-5 Lokale Pfade in Modulköpfen (schon vor dem PR)
`EO/Ediktsdatei71.lean:115`, `EO/Einstellung148.lean:201`: Pfad zu lokalen Handmutanten. Die Zeilen wurden im PR neu umbrochen. Vorschlag: Pfad streichen.

## Die Fragen

**1. Zeitabläufe** (Grenztage von Hand, alle richtig):

| § EO | Art | versteckte Handlung? | Richtung | Grenztage |
|---|---|---|---|---|
| 18 Abs 3 | Wartezeit | nein | richtig | 8.6.→8.12.2026 (Di); 5.6.→5.12. (Sa) |
| 45a Abs 1 S 2 | Sperre | nein | richtig | 8.9.→8.12.; 10.9.→10.12. |
| 71a | Löschung durch Zeitablauf; Stichtag selbst offen | nein (Abs 2b Z 1 auf Antrag, gleicher Zeitablauf) | richtig | 12.12.2024→12.12.2026 (Sa); 8.11.→8.12. |
| 148 Z 2 | Sperre | nein | richtig | 8.6.→8.12.; 8.12. ausgeschlossen, 9.12. frei |
| 243 (geht über § 148 Z 2 mit) | Verweis: Fristen nicht einzuhalten | nein | richtig | wie § 148 |
| 282 Abs 1 (ebenso) | sinngemäß § 148 Z 2 und 3 | nein | richtig | wie § 148 |
| 158 Abs 2 | Sperre (ein Jahr) | nein | richtig | 8.12.2025→8.12.2026 |
| 252e | Wartezeit | nein | richtig | wie § 158, sechs Monate |
| 264a | Höchstdauer | Organ handelt danach (K4-3) | richtig | 8.8.→8.12.; 31.5.→30.9. |
| 273 Abs 1 | Mindestabstand | nein | richtig | 17.11.+21=8.12.; 20.11.+14=4.12. |
| 275a Abs 2 | Höchstdauer | Zahlung zugesagt, keine Zahlungsfrist im Text | richtig | 5.12.+3=8.12.; 14.12.+3=17.12. |
| 277 Abs 3 Z 4 | Grenze der festgesetzten Bietfrist | Gebote innerhalb (K4-3) | richtig | 28.11.+28=26.12. (Sa) |
| 336 Abs 3 | Sperre | nein | richtig | 24.11.+14=8.12. |
| 476 Abs 1 | Auflagedauer | nein | richtig | 5.12.+21=26.12.; 1.9.+21=22.9. |

**2.** § 476 richtig geteilt: Abs 1 Dauer, Abs 2 Stellungnahme „innerhalb der Auflagefrist“ ist Handlung (`ungeklaert`). § 71a in sich stimmig. §§ 261 Abs 5, 377 Abs 4, 400: `offen` begründet und offengelegt; bei § 261 Abs 5 als eigene Annahme. §§ 377/400 verhalten sich wie vorher.

**3.** § 382i Abs 1 Z 2 offen ist am Text vertretbar (Pflicht des Vollstreckungsorgans), passt zu §§ 25 Abs 3, 25d, 252d (`rahmen7`). Schutzrichtung: vorher „ja“ bis zum verschobenen Tag, jetzt offen; nichts verharmlosend. Keine Frage und kein Fall nutzt `abholfrist382i` oder `dauer382j`. § 382j ist mit § 95 EheG stimmig (vorbehaltlich K2-1).

**4.** 2 Ob 636/90 (tragend): Präklusivfrist, Berechnung nach §§ 902, 903 ABGB, Sonntag → nächster Werktag „in analoger Anwendung des § 903 dritter Satz“; Rechtskraft je Partei verschieden möglich. 4 Ob 285/04x: Postlauf nicht tragend (K4-1). 1 Ob 536/92 (tragend): § 1497 ABGB analog. 1 Ob 46/13s/RS0109615: Ausgleichszahlung richtig wiedergegeben. 6 Ob 594/92: Zitat richtig, lässt die Einordnung offen. 3 Ob 285/97a: Sperre beim Verkaufsverfahren (nur teilweise gelesen). Fristbeginn, ein Jahr und 29.2.2024→28.2.2025 richtig; 22.1.2017 und 22.1.1989 Sonntag, Karfreitag 3.4.2026→offen bis 7.4. Gegenstimmen: keine gefunden („EheG §95“ 37 Rechtssätze; mit „Sonntag“ 12, „Samstag“ 8, „§ 903“ 1, auch Entscheidungstexte).

**5.** § 38 EPG enthält keinen Verweis auf § 95 EheG; der Wortlaut entspricht ihm. Die Folgerung ist in Modul, Antwort und Fall als solche bezeichnet. Frage verständlich; siehe K2-1 und K4-2. Der Satz zur Frage behauptet zusätzlich Daten aus 2025, die die Frage nicht nennt (harmlos).

**6.** Ehrlich, aber zu schwach; vorhandene Bausteine nicht beachtet (K2-2).

**7.** Aufrufer nachgezogen: `anspruchBleibt` (Fragen und Faelle EPG), `inJahresfrist95` (EheG, 382j), `monateSeit382j` und entfallene Sätze ohne Reste, `sperrEnde148` auch Bergwerk241, `ausfolgung377` auch Verfuegungskosten393, `fortsetzung18` auch Zahlungsunfaehigkeit49a (nicht betroffen). `site/befunde.md` ohne betroffene Bezüge. Keine doppelte Verschiebung.

**8.** Zeilen im Wesentlichen vollständig (K4-4). Modultabelle passt (`check_sources` grün).

**10.** `stellen.py --streng`: 0 Fehler, 0 Warnungen. `hinweise.py`: 0 Fehler, 191 Hinweise, keine zu den geänderten Dateien. `zitate.py --offline`: ganzes Repo Exit 1 (Cache unvollständig, betroffen andere Gesetze); nur geänderte Lean-Dateien Exit 0, 25 Dokumente ohne Cache ungeprüft. `check_sources.sh --ohne-tests`: Exit 0 (2 alte Warnungen). `kernlogik.py`: 0 harte Verstöße, 2 Warnungen.

## 9. Fristen außerhalb der EO auf main (nicht Teil dieses PR)

**Klasse 1: heute falsch, wenn das Ende auf Samstag, Sonntag oder Feiertag fällt (Handlungsfrist ohne Verschiebung)**

| Stelle | Befund |
|---|---|
| § 57 EheG (`verschuldensklageZulaessig`) | Monatszahl < 6 bzw. < 120: am Montag danach „unzulässig“ |
| § 14 Abs 4 EPG (`klagefristEnde`) | reine Jahresaddition, Montag „verfristet“ |
| § 16 Abs 2 EPG (`verschuldensklageRechtzeitig`) | reines `Datum.le` |
| § 412 ABGB (`fristEnde412`) | Montag führt zum Eigentumsverlust |
| § 936 ABGB (`recht936`) | Montag „erloschen“ |
| §§ 1097, 1111 ABGB | Klage am Montag „erloschen“; der Kopf nennt den freien Tag als nicht modelliert, das Ergebnis bleibt falsch |
| § 10 Abs 5 MRG (`gerichtlichGeltendMachbar`) | `Datum.le` sechs Monate |
| § 12a Abs 2 MRG (`anhebungsbegehrenRechtzeitig`) | `Datum.le` sechs Monate |
| § 12a Abs 2 S 3 MRG (`unwirksamkeitRechtzeitig`) | `Datum.le` drei Jahre; **fehlt in der Liste des Berichts** |
| § 22 Abs 7 KMG (`rechtzeitigGeltendGemacht`) | `Datum.le` zehn Jahre |
| § 38 Abs 1 VersVG (`ruecktrittFiktion`) | Fiktion tritt zu früh ein |

**Wahrscheinlich Klasse 1:** § 12a Abs 8 MRG (Veräußerung binnen eines Jahres, `Datum.le`). Art 4 § 11 Z 1 BGBl I 58/2004 (`UebergangAbstammung2005.rechtzeitig`): ebenso, aber historischer Zeitraum.

**Grob oder am Datum nicht bestimmbar (Zählweise klären):** § 16 Abs 8 MRG (`monateSeitVereinbarung ≤ 36`), § 13 PHG (Monate), § 25 Abs 3 GSpG (`klagefristGewahrt`, „ganze Monate“ ≤ 36), § 201 Abs 1 Z 1 ABGB und § 200 Abs 1 Z 5 (`AdoptionEnde`, ≤ 12 bzw. ≤ 60 Monate). Sind vollendete Monate gemeint, ist „≤ n“ bis zu einen Monat zu großzügig, also auch falsch.

## Nicht geprüft

* Kein Build: Sätze, Beweise, `decide`, Mutanten und die Angaben des Berichts dazu.
* Zitate in Dateien, deren Quelle nicht im Cache liegt; Links.
* 3 Ob 285/97a nur teilweise gelesen; VwGH, VfGH und Literatur nicht.
* Liste 9 nur am Wortlaut und an der Rechenstelle, ohne Aufrufer und Judikatur je Norm; weitere Fristen außerhalb der Liste nicht gesucht.
