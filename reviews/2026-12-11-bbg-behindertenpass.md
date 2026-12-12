# Semantisches Review vom 11. Dezember 2026: BBG (neu): Behindertenpass, Einschätzung, Zusatzeintragungen, Verfahren

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` (beide Achsen), `AGENTS.md` Abschnitt 3 (besonders 3.2 Wertungen und Kernlogik) und `PAKET.md` („Was du lieferst“, „Häufige Fehler“). Gegenstand ist das neue Paket mit seiner Integration:

* neu: `AustrianLawLean/BBG/Einschaetzung.lean`, `BBG/Behindertenpass.lean`, `BBG/Zusatzeintragungen.lean`, `BBG/Verfahren.lean`, `Fragen/Behindertenpass.lean`, `Faelle/Behindertenpass.lean` (Fall 2.22);
* geändert: `AustrianLawLean.lean` (sechs Importe), `stand.json` (15 neue Normen, 6 neue Judikatur-Einträge, kein bestehender Eintrag verändert), `site/module.md` (fünf Zeilen), `site/befunde.md` (eine Zeile), `site/build.py` (`BBG` in `THEMA_GESETZ` 2, `FRAGEN_GRUPPE["Behindertenpass"] = 2`).

Dieses Review ändert keine Datei außer sich selbst.

## Gesamturteil: übernehmen, mit kleinen Korrekturen in Prosa und zwei, drei ergänzenden Sätzen

**Wortlaut und Rechtsprechung stimmen.** Jedes Normzitat steht Zeichen für Zeichen im RIS-Text der geltenden Fassung (11. 12. 2026), jede Dokumentnummer gehört zum genannten Paragraphen, die geprüften Fassungsdaten stimmen (§ 41 BBG: `NOR40163653` am 31. 8. 2026, `NOR40278486` seither, Abs 2 in beiden Fassungen wortgleich; § 42 BBG: `NOR40190951` am 18. 7. 2024, `NOR40263948` seither). Alle zitierten Rechtssätze stehen wörtlich im RIS und sind der richtigen Geschäftszahl und ECLI zugeordnet. Die Wertungsregel 3.2 ist eingehalten: keine Voreinstellung in den neuen Strukturen (`Antragsteller`, `Pass`, `Begleitlage`, `Fahrpreislage`, `Mobilitaet`), jede Wertung als `Wertung`, ein Offen-Ausgang in jedem Ergebnistyp, Feststehendes vor Offenem (`mindestensFuenfzig`, `begleitperson`, `ausgang`), Schnittstellensätze `…_monoton_exakt` für `mindestensFuenfzig`, `pruefe`, `unzumutbarW` und `ausgang` (nur der neue Typ `Befristung` hat keinen, Klasse 4, Fund 8). Keine Klasse 1, keine Klasse 2.

Die Mängel liegen in Prosa, die mehr sagt als der Satz (zwei Funde der Klasse 3), und in Kennzeichnung, Randabsicherung und Schnittstelle (acht Funde der Klasse 4).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 8.

## Werkzeuge und Quellen

* **Normtexte** (`tools/ris.py`, Fassung 11. 12. 2026, je eine Abfrage): BBG §§ 1 (`NOR40120870`), 40 (`NOR40035675`), 41 (`NOR40278486`, dazu `--datum 2026-08-31`), 42 (`NOR40263948`, dazu `--datum 2024-07-18`), 43 (`NOR40263949`), 44 (`NOR12104729`), 45 (`NOR40263950`), 46 (`NOR40170149`), 48 (`NOR12108190`); Einschätzungsverordnung §§ 1 (`NOR40121289`), 2 (`NOR40121290`), 3 (`NOR40121291`); Verordnung über die Ausstellung von Behindertenpässen und von Parkausweisen §§ 1 (`NOR40186879`), 3 (`NOR40160413`); VwGVG § 14 (`NOR40235308`); VersStG § 4 (für den Fall, Abs 3 Z 9 lit b).
* **Rechtsprechung** (`tools/ris.py judikatur … --gericht Vwgh --text`): „BBG §41“ (11 Treffer, 10 gezeigt: Ro 2021/11/0008 J01 und J02, Ra 2020/11/0190, 2007/11/0228, 2008/11/0083, 93/09/0377 u. a.), „BBG §46“ (2: Ra 2023/11/0140 L02, Ra 2022/11/0204), „EinschätzungsV 2010 §3“ (3: Ra 2014/11/0109 L03, Ra 2017/11/0055, Ra 2017/11/0256), „Behindertenpässe Ausstellung 2014 §1“ (8: Ra 2016/11/0018 L02 und L03, Ra 2016/11/0137, Ra 2017/11/0008, Ra 2016/11/0158 u. a.); Volltextsuche „geringerer Hundertsatz“ (1 Treffer, ASVG, nicht einschlägig; bestätigt, dass zu § 2 Abs 3 Satz 2 der Einschätzungsverordnung nichts zu finden ist).
* **Alle sechs Lean-Dateien vollständig gelesen**, dazu die Diffs der Integrationsdateien; `BEinstG/Beschaeftigungspflicht.lean` (`Person`, `Person.beguenstigt`), `AVG/Fristen.lean`, `VwGVG/Beschwerde.lean`, `VersStG/Gegenstand.lean` (`Behinderung`), soweit das Paket sie benutzt.
* **Bau:** `lake build AustrianLawLean.Faelle.Behindertenpass AustrianLawLean.Fragen.Behindertenpass --wfail` grün (zieht alle vier Module). `verify/kernlogik.py`: keine Meldung für die neuen Dateien. `verify/check_links.sh`: alle Namen in Code-Schrift aus dem Paket lösen auf (der einzige Fehler betrifft `keinAnspruch` in `plan.html`, nicht dieses Paket).
* **Gegenproben in einer Testdatei** (nicht im Repo, `lake env lean -M 2048`): `gesamtgrad [30, 30] 30 = 60`; die Umkehrung von `fahrpreis_luecke_genau` (siehe Klasse 3, Fund 2); die fehlenden Grenzsätze aus Klasse 4, Fund 3 (alle mit `decide` bewiesen); `abzuliefern false false = true`.
* **Kalender nachgerechnet:** 2. 3. 2026 Montag; 4. 12. 2026 Freitag; + 4 Wochen = 1. 1. 2027 (Neujahr, Freitag) → Montag 4. 1. 2027; + 6 Wochen = Freitag 15. 1. 2027; 12. 1. 2027 Dienstag; 12. 1. 2027 + 84 Tage = Dienstag 6. 4. 2027 (nach Ostermontag 29. 3. 2027); 4. 12. 2026 + zwei Monate = Donnerstag 4. 2. 2027, + zwölf Wochen = Freitag 26. 2. 2027. Alle Angaben im Paket stimmen.

## Prüfung im Einzelnen

### Achse 1: Rechtstext und Rechtsprechung gegen das Modell

* **§ 40 BBG** (`kreisAbs1`, `pruefe`): drei Voraussetzungen (Inland, mindestens 50 %, eine der Z 1 bis 5), Abs 2 nur außerhalb des Kreises des Abs 1, unbekannte Ermächtigung als `.offen`. Richtig; `grenze_fuenfzig` (49/50). VwGH 2007/11/0228 ist zu Recht als den Wortlaut bestätigend gekennzeichnet („aus dem insoweit klaren Wortlaut“), der weitergehende Teil (Invalidität nach § 255 Abs 3 ASVG führt „nicht zwingend“ zu 50 %) ist richtig wiedergegeben.
* **§ 42 Abs 2, § 44, § 43 Abs 1** (`befristung`, `gueltigAm`, `neuerPassNach44`, `einzuziehen`): Ermächtigung zur Befristung (Ro 2021/11/0008 J01 wörtlich), Rechtskraftwirkung endet mit Ablauf der Befristung (Ra 2020/11/0190 wörtlich), „bis einschließlich“ als Lesart gekennzeichnet; Einziehung aus `.offen` bleibt `.offen`. Richtig.
* **Einschätzungsverordnung** (`festgestellterGrad`, `gesamtgrad`, `mindestensFuenfzig`): Die Rundung „45 bis 54 ergeben 50“ ist als Lesart gekennzeichnet; Rechtsprechung dazu gibt es im RIS nicht (eigene Volltextsuche bestätigt). `festgestellt_abstand` richtig herum („höchstens fünf über, höchstens vier unter“, 45 → 50, 54 → 50, 55 → 60). § 3 Abs 2 („auszugehen“, „ob und inwieweit … erhöht“) trägt `gesamtgrad_nie_unter_hoechstem`; die Erhöhung als Eingabe aus dem Gutachten stützt sich zutreffend auf Ra 2014/11/0109 L03 und Ra 2017/11/0055.
* **Verordnung BGBl. II Nr. 495/2013**: Schwellen 80/70 (gehörlos), 50 (schwer hörbehindert), 90/80 (Kinder), 20 (lit g bis i), 70 oder Pflegegeld (Z 2 lit b), 36 Lebensmonate (Z 3), 6 Lebensjahre (Z 2 lit a) richtig übernommen; Altersgrenzen „bis zum vollendeten 10.“ und „vom 11. bis zum vollendeten 14. Lebensjahr“ als `alterJahre < 10` und `alterJahre < 14` richtig umgerechnet. § 48 BBG Z 1 bis 5 in `kreis48` vollständig und richtig. Die Kinderregel ohne Bezug ist ehrlich als drei Lesarten modelliert.
* **Verfahren**: § 41 Abs 2 (ein Jahr, Lesart § 32 Abs 2 AVG gekennzeichnet), Offenkundigkeit nach 2008/11/0083 (geht über den Wortlaut hinaus: zu Recht Rechtsprechungssatz), Antragsrecht nach Ro 2021/11/0008, § 45 Abs 6 („50 km … nicht übersteigt“ → `50 < km`), § 46 (sechs Wochen, zwölf Wochen, Neuerungsverbot erst ab Vorlage nach Ra 2023/11/0140 und VfSlg. 20.515/2021). Richtig. `bbg_frist_nie_kuerzer` und `bve_laenger_als_zwei_monate` sind echte Sätze über jeden Kalender (Schranke der Verschiebung 14 Tage, 28 + 14 ≤ 42, 62 + 14 < 84).

### Achse 2: Prosa gegen Lean

Alle Ungleichungen in Worten nachgelesen und an beiden Seiten geprüft; die Richtungen stimmen (`festgestellt_abstand`, `festgestellt_monoton`, `gesamtgrad_nie_unter_hoechstem`, `bbg_frist_nie_kuerzer`, `bve_laenger_als_zwei_monate`). Fragen: sechs, jede Antwort beginnt mit „Nein“ (fünf) oder „Offen“ (eine), die Beweise tragen die Antworten bis auf den Punkt in Klasse 3, Fund 1. Fall 2.22: Zahlen und Tage stimmen; Abweichung bei der Sperrfrist siehe Klasse 4, Fund 7. Nicht-Leerheit: Jede Entscheidungsfunktion erreicht jeden Ausgang (`pruefe_beispiele`, `zweimal_dreissig_offen`, `kinderregel_drei_lesarten`, `diaet_grenze`, `begleitperson_altersgrenze`, `fahrpreis_beispiele`, `inkontinenz_ausserhalb_der_liste`, `zwei_monate_nach_zustellung`, `einziehung_beispiel`), jeder Hauptsatz mit Annahmen hat ein erfüllendes Beispiel.

## Funde

### Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine.

### Klasse 2: Direkte sachliche Widersprüche

Keine.

### Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

1. **„Zwei Beeinträchtigungen von je 30 vH ergeben nicht 60 vH“ gilt im Modell nur ohne Erhöhung.**
   * Datei und Stelle: `AustrianLawLean/BBG/Einschaetzung.lean`, `## Befunde`, Zeilen 62 bis 64 („Zwei Beeinträchtigungen von je 30 vH ergeben nicht 60 vH (`zweimal_dreissig_nicht_sechzig`)“); dazu `AustrianLawLean/Fragen/Behindertenpass.lean`, `frage_zweimal_dreissig`, Zeilen 19 bis 25 („Habe ich damit 60 vH? **Antwort:** Nein.“).
   * Was Lean sagt: `zweimal_dreissig_nicht_sechzig` (Zeilen 174 bis 178) und `frage_zweimal_dreissig` beweisen `gesamtgrad [30, 30] 0 = 30`, also nur mit der Erhöhung 0. Der Docstring des Satzes sagt richtig „ohne Erhöhung“, der Befund lässt es weg.
   * Gegenbeispiel: `gesamtgrad [30, 30] 30 = 60` (mit `decide` geprüft). § 3 Abs 2 Satz 2 Einschätzungsverordnung („ob und inwieweit dieser durch die weiteren Funktionsbeeinträchtigungen erhöht wird“) setzt der Erhöhung keine Obergrenze unterhalb des zweiten Werts, und das Modell auch nicht. Die Antwort der Frage sagt selbst, ob 50 vH erreicht sind, sei offen; dann ist auch 60 vH nicht ausgeschlossen. Das „Nein“ stimmt nur für „durch Addition“.
   * Vorschlag: Befund „Zwei Beeinträchtigungen von je 30 vH ergeben nicht von selbst 60 vH: ohne Erhöhung 30 vH; was darüber liegt, entscheidet das Gutachten“; Frage „Nein, nicht durch Zusammenzählen. …“ (die Antwort sonst unverändert).

2. **„Außer genau dann, wenn …“: bewiesen ist nur eine Richtung.**
   * Datei und Stelle: `AustrianLawLean/BBG/Zusatzeintragungen.lean`, `## Befunde`, Zeilen 101 bis 105 („bekommt die Eintragung „Fahrpreisermäßigung“, außer genau dann, wenn er erhöhte Familienbeihilfe wegen … Selbsterhaltungsunfähigkeit bezieht, unter 70 vH liegt und kein Pflegegeld bezieht“), Satzname `fahrpreis_luecke_genau`, auch in `site/module.md`.
   * Was Lean sagt: `fahrpreis_luecke_genau` (Zeilen 361 bis 370) zeigt nur „im Kreis und keine Eintragung ⇒ Familienbeihilfe ∧ Selbsterhaltungsunfähigkeit ∧ unter 70 ∧ kein Pflegegeld“. Die Rückrichtung („wer diese Lage hat, ist im Kreis und bekommt keine Eintragung“) ist nur an einem Beispiel gezeigt (`fahrpreis_beispiele`, 50 vH). Der Docstring des Satzes ist richtig (einseitig formuliert), Befund und Name sagen „genau“.
   * Die Rückrichtung gilt im Modell (in einer Testdatei bewiesen):
     ```lean
     theorem fahrpreis_luecke_umkehr (l : Fahrpreislage) (h1 : l.erhoehteFamilienbeihilfe = true)
         (h2 : l.selbsterhaltungsunfaehig = true) (h3 : l.grad < 70) (h4 : l.pflegegeld = false) :
         kreis48 l = true ∧ fahrpreisEintragung l = false := by
       have : ¬ 70 ≤ l.grad := by omega
       simp [kreis48, fahrpreisEintragung, h1, h2, h4, this]
     ```
   * Vorschlag: diesen Satz ergänzen und im Befund neben `fahrpreis_luecke_genau` nennen (oder „genau“ streichen).

### Klasse 4: Kleinere Unschärfen

1. **§ 1 Einschätzungsverordnung „sagt dasselbe“ wie § 1 Abs 2 BBG: nicht ganz.** `BBG/Einschaetzung.lean`, Kopf, Zeilen 16 bis 17. Der RIS-Text von § 1 der Verordnung (`NOR40121289`) lautet „… die Teilhabe am Leben in der Gesellschaft, **insbesondere am allgemeinen Erwerbsleben**, zu erschweren“; § 1 Abs 2 BBG (`NOR40120870`) hat den Zusatz nicht. Das Zitat mit „[…]“ ist wörtlich, die Aussage „dasselbe“ nicht. Für das Modell ohne Folge (nur die Dauer ist modelliert, und die ist in beiden gleich). Vorschlag: „§ 1 der Einschätzungsverordnung hat dieselbe Dauer und nennt zusätzlich „insbesondere am allgemeinen Erwerbsleben““.

2. **„80 vH Hörverlust“ statt „Grad der Behinderung von 80 %“.** `site/befunde.md`, Zeile 308 („Für ein achtjähriges Kind mit 80 vH Hörverlust …“). § 1 Abs 4 Z 1 lit c der Verordnung (`NOR40186879`) spricht von einem „Grad der Behinderung von 80% entsprechend der Positionsnummer 12.02.01“; ein prozentualer Hörverlust ist eine andere Größe. Modul, Frage und Satz verwenden richtig den Grad. Vorschlag: „mit einem Grad der Behinderung von 80 vH nach Position 12.02.01“ (PAKET.md, „Alltagswort statt Fachbegriff“).

3. **Drei Schwellen ohne Satz genau an der Grenze** (PAKET.md, Punkt 3, „Grenzen beidseitig“):
   * Kinderschwelle 90 vH (unter 10 Jahren) und 80 vH (10 bis 13 Jahre), `BBG/Zusatzeintragungen.lean`, `kinderschwelle` (Zeilen 168 bis 169): `hoeren_altersgrenzen` (Zeilen 225 bis 240) prüft die Altersgrenzen (9/10, 13/14) mit 85 und 60 vH, aber keinen Grad an 89/90 oder 79/80 für Kinder; `kinderregel_drei_lesarten` liegt mit 80 vH zehn Punkte unter 90. Eine auf 85 oder 81 verschobene Kinderschwelle fiele nicht auf.
   * 70 vH in `kreis48` und `fahrpreisEintragung` (Zeilen 352 bis 359): `fahrpreis_beispiele` (Zeilen 377 bis 386) prüft 50, 60 und 70 vH, nicht 69.
   * Vorschlag (in einer Testdatei mit `decide` bewiesen):
     ```lean
     theorem kinderschwelle_grenzen :
         hoereintragung .beide .einschaetzungsverordnung 9 89 = .keine ∧
         hoereintragung .beide .einschaetzungsverordnung 9 90 = .gehoerlos ∧
         hoereintragung .beide .einschaetzungsverordnung 13 79 = .keine ∧
         hoereintragung .beide .einschaetzungsverordnung 13 80 = .gehoerlos := by decide

     theorem fahrpreis_grenze_siebzig :
         kreis48 { lueckenlage with erhoehteFamilienbeihilfe := false, beguenstigt := true, grad := 69 } = false ∧
         fahrpreisEintragung { lueckenlage with erhoehteFamilienbeihilfe := false, beguenstigt := true, grad := 70 } = true ∧
         fahrpreisEintragung { lueckenlage with grad := 69 } = false := by decide
     ```

4. **Z 3 fünfter Spiegelstrich verlangt das Vorliegen, nicht die Eintragung nach lit b oder d.** `BBG/Zusatzeintragungen.lean`, Feld `Mobilitaet.eintragungSehenTaubblind` (Zeilen 401 bis 402: „Fünfter Spiegelstrich: Eintragung nach Abs 4 Z 1 lit b oder d“), ebenso der Docstring von `unzumutbarW` (Zeile 410: „Eintragung nach lit b oder d“). Der Wortlaut (`NOR40186879`, § 1 Abs 4 Z 3) lautet „eine hochgradige Sehbehinderung, Blindheit oder Taubblindheit nach Abs. 4 Z 1 lit. b oder d **vorliegen**“; anders Z 2 lit a, die ausdrücklich Passinhaber nennt, „die über eine Eintragung nach Abs. 4 Z 1 lit. b oder d **verfügen**“. Folge: Wer das Feld nach der Beschreibung füllt, gibt einer blinden Person ohne (beantragte) Eintragung nach lit b `false` und erhält statt „unzumutbar“ ein offenes Ergebnis. Die Sätze (`blind_36_monate`: „Ein blindes Kind“) lesen das Feld schon als Vorliegen. Vorschlag: Feld und Docstring auf „Voraussetzungen von Abs 4 Z 1 lit b oder d liegen vor (Tatsache)“ umstellen; der Name kann bleiben oder `sehenTaubblindNachLitBD` heißen (dann `site/`-Texte nachziehen).

5. **`parkausweis_oder_abliefern` entfaltet nur die Definition und sagt mehr, als § 43 Abs 1a trägt.** `BBG/Zusatzeintragungen.lean`, Zeilen 489 bis 500, Befund Zeilen 111 bis 113 („genau komplementär“, Docstring: „In jeder Lage steht entweder ein Parkausweis zu, oder er ist abzuliefern, nie beides und nie keines“). `abzuliefern p e` ist als `!p || !e` definiert, `parkausweis p e` als `p && e`; der Satz ist De Morgan (`cases … <;> rfl`) und nicht als *ausgewiesen* gekennzeichnet (PAKET.md, „Sätze, die nur eine Definition entfalten“). Zudem verpflichtet § 43 Abs 1a BBG (`NOR40263949`) nur „den Inhaber oder die Inhaberin“ eines ausgestellten Parkausweises; im Modell ist auch für jemanden ohne Pass und ohne Parkausweis `abzuliefern false false = true`. Vorschlag: Satz als *ausgewiesen* kennzeichnen und im Docstring „für den Inhaber eines Parkausweises“ ergänzen (oder einen Parameter `inhaber : Bool` in `abzuliefern` aufnehmen); den Befund entsprechend kürzen.

6. **Drei Rechtsprechungssätze in `BBG/Verfahren.lean` entfalten nur die Definition, ohne es zu sagen.** `pruefung_noetig_nicht_offenkundig` (Zeilen 134 bis 137, `cases g <;> rfl` über `Wertung.und (Wertung.nicht .ja) g`), `kein_antrag_auf_befristungsaenderung` (Zeilen 170 bis 174, `simp` über `antragsrecht .befristungAendern = false`), `neuerungen_in_der_beschwerde` (Zeilen 316 bis 321, `decide` über die drei Fälle von `neuerungenZulaessig`). Die Kennzeichnung „Rechtsprechungssatz“ ist inhaltlich berechtigt (alle drei gehen über den Wortlaut hinaus, im RIS geprüft), aber die Rechtsprechung steckt in der `def`, der Satz wiederholt sie. Andere Sätze des Pakets mit derselben Eigenschaft sind schon *ausgewiesen* (`befristung_nur_wenn_aenderung_moeglich`, `kein_altersausschluss`, `jede_erledigung_bescheid`). Vorschlag: „Ausgewiesen: Die Rechtsprechung steht in der Definition `…`; der Satz hält sie fest.“ in den drei Docstrings.

7. **Fall 2.22: Der Tag, ab dem die Sperrfrist läuft, ist eine nicht gekennzeichnete Lesart, und Frage und Fall wählen verschieden.**
   * `Faelle/Behindertenpass.lean`, „Was der Fall zeigt“, Zeilen 45 bis 47 („Rechnet man das Jahr ab der Zustellung des Bescheids (wie VwGH 2008/11/0083, Anwendung) … Ab 5. Dezember 2027 wäre er inhaltlich zu prüfen“), `auer_sperrfrist` (Zeilen 114 bis 121, `some ⟨2026, 12, 4⟩` = Tag der Zustellung).
   * § 41 Abs 2 BBG (`NOR40278486`) sagt „seit der letzten rechtskräftigen Entscheidung“. Im Fall wird der abweisende Bescheid erst mit Ablauf der sechswöchigen Beschwerdefrist am 15. 1. 2027 rechtskräftig (`auer_beschwerde`). Der Rechtssatz zu 2008/11/0083 (`ECLI:AT:VWGH:2008:2008110083.X01`) erwähnt die Zustellung nur als Zeitangabe („Nicht einmal zwei Monate nach Zustellung dieses Bescheides“); ab wann das Jahr läuft, musste der VwGH dort nicht entscheiden, weil der Antrag nach jeder Rechnung im Jahr lag. „wie VwGH 2008/11/0083“ schreibt ihm also eine Entscheidung zu, die er nicht getroffen hat.
   * `frage_sperrfrist` (`Fragen/Behindertenpass.lean`, Zeilen 36 bis 42) rechnet dagegen ab dem Tag der Rechtskraft („der seit 10. März 2025 rechtskräftig ist“).
   * Wirkung: Der Antrag vom 1. 3. 2027 ist nach beiden Rechnungen zurückzuweisen; das Ende der Sperre („ab 5. Dezember 2027“) hängt an der Wahl (ab Rechtskraft: Mitte Jänner 2028).
   * Vorschlag: im Fall „Lesart: ab der Zustellung“ schreiben, die andere Rechnung (ab Eintritt der Rechtskraft, Ende der Sperre Mitte Jänner 2028) daneben nennen, „wie VwGH 2008/11/0083“ streichen oder durch „der Rechtssatz nennt die Zustellung als Zeitangabe“ ersetzen; im Kopf von `BBG/Verfahren.lean` (Zeilen 83 bis 84, „im Fall des VwGH die Zustellung des Bescheids“) ebenso. Möglicher Issue-Kandidat: „Läuft das Jahr des § 41 Abs 2 BBG ab Erlassung oder ab Rechtskraft der letzten Entscheidung?“

8. **Der neue Ergebnistyp `Befristung` hat einen Offen-Ausgang, aber keine Schnittstelle.** `BBG/Behindertenpass.lean`, `Befristung` (Zeilen 266 bis 273, Konstruktor `offen`) und `befristung` (Zeilen 276 bis 280). `AGENTS.md` 3.2 („Schnittstelle für Offen-Ausgänge“): Neue Fach-Ergebnistypen mit offenem Ausgang bekommen eine Instanz `Verfeinerbar` und einen Satz `… : Monoton …`. Die anderen beiden neuen Typen mit Offen-Ausgang (`Behindertenpass.Ergebnis`, `Antragsergebnis`) haben beides, `Befristung` nicht. Vorschlag (in einer Testdatei bewiesen):
   ```lean
   instance : Verfeinerbar Befristung := Verfeinerbar.flach Befristung.offen

   theorem befristung_monoton_exakt : Monoton befristung ∧ Exakt befristung :=
     flach_monoton_exakt Befristung.offen (fun w => w) (fun _ => .befristungZulaessig) (fun _ => .unbefristet)
       (fun w => by cases w <;> rfl) (fun _ _ h => h) exakt_wertung
       (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)
   ```

## Gut gelöst

* **Die Kinderregel** des § 1 Abs 4 Z 1 lit c ist nicht stillschweigend entschieden, sondern als drei Lesarten mit drei Ergebnissen geführt; die Frage antwortet „Offen“, und `ab_vierzehn_gleich` zeigt allgemein, wo die Lesarten gleich ausgehen.
* **„Nicht addieren“** ist sauber zerlegt: Was feststeht (höchster Wert ab 50, ein einziger Wert unter 50), entscheidet vor der Wertung; die Wertung des Gutachtens ist monoton und exakt; `zahl_verfeinert` verbindet die Zahl mit der Wertung.
* **Die Lücke zwischen § 48 BBG und der Verordnung** (Selbsterhaltungsunfähigkeit ohne 70 vH und ohne Pflegegeld) ist ein echter Befund nach dem Wortlaut, ausdrücklich ohne Aussage über die Vereinbarungen mit den Verkehrsunternehmen.
* **Die Fristvergleiche** sind für jeden Feiertagskalender bewiesen, nicht nur an einem Beispiel.
* **Rechtsprechung genau zugeordnet**: Bestätigung des Wortlauts (2007/11/0228) und weitergehende Aussage sind getrennt; die alte Gliederung der Verordnung (§ 1 Abs 2 Z 3 und Abs 3 vor BGBl. II Nr. 263/2016) ist erklärt; der VfGH ist ehrlich als „nur über diesen Rechtssatz gelesen“ markiert.

## Hinweise (keine Funde)

* **Anzeigefrist nach § 43 Abs 2 BBG** (`anzeigefristEnde`, `anzeige_beispiel`): Die Verschiebung nach § 33 Abs 2 AVG ist als Lesart gekennzeichnet. Die Frist trifft den Passinhaber außerhalb eines anhängigen Verfahrens und könnte materiell-rechtlich sein; `AVG/Fristen.lean` überlässt die Einordnung dem Aufrufer (Ra 2022/04/0026: im Zweifel verfahrensrechtlich). Wer es genauer will: Judikatur zu „AVG §33“ mit „Anzeigepflicht“ abfragen; ohne Verschiebung endete die Frist im Beispiel am 1. 1. 2027.
* **`zwei_monate_nach_zustellung`**: Die erfundenen Tage (Zustellung 2. 6. 2008, Antrag 30. 7. 2008) liegen knapp vor der Entscheidung des VwGH vom 16. 9. 2008; dazwischen hätten Zurückweisung, Rechtsmittel und Beschwerde an den VwGH kaum Platz. Das ist als erfunden gekennzeichnet; ein Jahr früher wirkte weniger wie der echte Sachverhalt.
* **`stand.json`**: Der Fall nennt § 43 Abs 1a BBG unter „Verwendete Normen“, der Eintrag zu BBG § 43 führt `Faelle/Behindertenpass.lean` aber nicht in `dateien`. Ohne Wirkung auf die Prüfung.
* **Fragen**: fünf von sechs Antworten beginnen mit „Nein“. Eine „Ja“-Frage böte sich an, etwa „Ich habe 60 vH und beziehe Pflegegeld. Bekomme ich einen Behindertenpass?“ (`pruefe_beispiele`) oder „Meine Untersuchung ist 51 km entfernt. Bekomme ich die Reisekosten ersetzt?“.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3, Fund 1 | Befund in `BBG/Einschaetzung.lean` lautet jetzt „nicht von selbst 60 vH: ohne Erhöhung 30 vH; was darüber liegt, entscheidet das Gutachten“; die Antwort von `frage_zweimal_dreissig` beginnt mit „Nein, nicht durch Zusammenzählen“ und sagt „Ohne Erhöhung bleibt es bei 30 vH“. |
| Klasse 3, Fund 2 | Satz `fahrpreis_luecke_umkehr` in `BBG/Zusatzeintragungen.lean` ergänzt (Vorschlag des Reviews); Befund und Tabelle der Module nennen beide Sätze, „genau“ ist damit bewiesen. |
| Klasse 4, Fund 1 | Kopf von `BBG/Einschaetzung.lean`: § 1 der Einschätzungsverordnung hat dieselbe Dauer und nennt zusätzlich „insbesondere am allgemeinen Erwerbsleben“. |
| Klasse 4, Fund 2 | `site/befunde.md` (und die Übergabe): „mit einem Grad der Behinderung von 80 vH nach Position 12.02.01 (Hörvermögen)“. |
| Klasse 4, Fund 3 | Sätze `kinderschwelle_grenzen` (89/90, 79/80) und `fahrpreis_grenze_siebzig` (69/70 für § 48 Z 5 und für die Lage der Lücke) ergänzt, im Befund genannt. |
| Klasse 4, Fund 4 | Feld `Mobilitaet.eintragungSehenTaubblind` heißt jetzt `Mobilitaet.sehenTaubblind` und beschreibt das Vorliegen der Voraussetzungen von lit b oder d (Tatsache), mit Hinweis auf den Unterschied zu Z 2 lit a; Docstrings von `unzumutbarW` und `unzumutbar` und der Fall nachgezogen. In `Begleitlage` bleibt `eintragungSehenTaubblind` (Z 2 lit a verlangt die Eintragung). |
| Klasse 4, Fund 5 | `parkausweis_oder_abliefern` ist als ausgewiesen gekennzeichnet und auf den Inhaber eines Parkausweises beschränkt; Docstring von `abzuliefern` und Befund ebenso („für den Inhaber eines Parkausweises“). Kein neuer Parameter. |
| Klasse 4, Fund 6 | `pruefung_noetig_nicht_offenkundig`, `kein_antrag_auf_befristungsaenderung` und `neuerungen_in_der_beschwerde` tragen den Zusatz „Ausgewiesen: Die Rechtsprechung steht in der Definition …“. |
| Klasse 4, Fund 7 | Fall 2.22 nennt den Beginn des Jahres als Lesart und rechnet beide Varianten (ab Zustellung: frei ab 5. 12. 2027; ab Rechtskraft 15. 1. 2027: frei ab 16. 1. 2028) in `auer_sperrfrist`; „wie VwGH 2008/11/0083“ ist gestrichen. Der Kopf von `BBG/Verfahren.lean` sagt, dass der Rechtssatz die Zustellung nur als Zeitangabe nennt und die Frage offen lässt. Die Frage `frage_sperrfrist` nennt die Rechnung ab der Rechtskraft ausdrücklich als Lesart. Issue-Kandidat für den Maintainer (nicht eröffnet). |
| Klasse 4, Fund 8 | Instanz `Verfeinerbar Befristung` und Satz `befristung_monoton_exakt` ergänzt (Vorschlag des Reviews), im Befund genannt. |
| Hinweis Anzeigefrist | Unverändert: Die Rechnung nach §§ 32, 33 AVG ist im Kopf als Lesart gekennzeichnet. |
| Hinweis `zwei_monate_nach_zustellung` | Die erfundenen Tage liegen jetzt ein Jahr früher (2007), Docstring „nach dem Muster von VwGH 2008/11/0083“. |
| Hinweis `stand.json` | Der Eintrag zu BBG § 43 nennt jetzt auch `Faelle/Behindertenpass.lean`. |
| Hinweis Fragen | Neue „Ja“-Frage `frage_pflegegeld_sechzig` (60 vH, Pflegegeld, Inland). |

Keine Rechtsauskunft. Siehe README.
