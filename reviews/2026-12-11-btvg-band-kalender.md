# Semantisches Review vom 11. Dezember 2026: BTVG, Rücktrittsband nach Kalender (Issue #772), Kleene-Zweig vor Baubeginn (#777), Satznamen (#778)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3 (wörtliche RIS-Zitate, Kennzeichnung als
Lesart/Anwendung/Analogie, Prosa sagt nicht mehr als der Satz, beide Seiten jeder Grenze, ehrliche Ergebnistypen, Wertungs- und
Kernlogik-Regeln 3.2, Beispiele zu jedem allgemeinen Satz). Gegenstand: die erste Fassung des Beitrags „BTVG: Rücktrittsband
nach Kalender, Kleene-Zweig vor Baubeginn, Namen“, drei Dateien, 698 Zeilen hinzu, 27 weg (die Erledigung am Ende beschreibt die
geänderte Fassung):

* `AustrianLawLean/BTVG/Ruecktritt.lean`: neuer Abschnitt „Kalender“ (`kalender`, `verschoben`, `fruehestes`, `spaetestes`,
  `Kalenderlage`, `pruefenAm`, Hilfssätze, `kein_band_am_werktag`, `rechtzeitig_bis_rechnerisch`, `verspaetet_nach_verschiebung`,
  `pruefenAm_wie_pruefen`, `pruefenAm_monoton`, `pruefenAm_exakt`, sechs Kalenderbeispiele); Kopf: § 903 ABGB,
  Feiertagsruhegesetz, das aufgehobene Fristenablauf-Hemmungsgesetz, ein Abschnitt `## Spannungen`, neue Lesarten und Befunde;
  `spaetere_info_nie_kuerzer` heißt jetzt `spaetere_info_ende_nie_frueher`.
* `AustrianLawLean/BTVG/Ratenplan.lean`: `vor_baubeginn_ueber_erster_rate` mit zwei Beispielen, `pruefen_monoton`,
  `pruefen_exakt_vor_baubeginn`, Gegenbeispiel `garantie_rest_nicht_exakt`, Befund im Kopf; `zusatzsicherheit_deckt_vorsprung`
  heißt jetzt `zusatzsicherheit_mindestens_vorsprung`.
* `AustrianLawLean/Fragen/Bautraeger.lean`: neu `frage_ratenplan_b_rohinstallationen` („Ja“-Frage) und
  `frage_ruecktritt_weihnachten`, geänderte Antwort von `frage_ruecktritt_sechs_wochen`.

Keine Datei außer dieser wurde geändert, nichts committet.

## Gesamturteil: Lean sauber, Zitate wörtlich, Daten richtig; ein sachlicher Fund zum Samstag (Klasse 2), vor dem Push zu klären

**Was stimmt.** Alle neuen Zitate (§ 903 Satz 3 ABGB, Art I § 1 Abs 1 Feiertagsruhegesetz 1957, § 1 Abs 1 Fristenablauf-
Hemmungsgesetz, BGBl. I Nr. 100/2011 Art 8 Abs 1 Z 2 und Abs 2 Z 2, RS0017537 mit Beisatz T1, der Volltext von 9 ObA 149/15z,
§ 10 Abs 3 BTVG) sind Zeichen für Zeichen der Text der heute gespeicherten RIS-Seiten; Dokumentnummern, Fassungsdaten und das
Ausgabedatum des BGBl. stimmen. Alle Wochentage und Feiertage der Beispiele sind richtig (Ostern 2027 am 28. März). Die
Kalenderprüfung `pruefenAm` ist ehrlich gebaut: zwei Wertungen mit Voreinstellung `offen`, ein Intervall aus frühestem und
spätestem letzten Tag, feststehendes `keinRecht` vor allem anderen, und die Schnittstelle aus `Grundlagen.WertungSchnittstelle`
(Monotonie und Exaktheit mit `entscheideWertung`) ist für beide Module richtig angeschlossen. Kein Satz beweist eine verdrehte
Richtung. Die Behauptung „seit 2012 höchstens drei freie Tage in Folge“ ist ausdrücklich als nachgerechnet und nicht bewiesen
gekennzeichnet, und die Rechnung stimmt (unten (5)). Die Issues #777 und #778 sind im Lean-Code erledigt, #772 im Kern.

**Was nicht stimmt.** Die neue Spannung und alle Samstags-Aussagen schließen aus der Aufhebung des Fristenablauf-
Hemmungsgesetzes, dass ein Samstag seit 2012 kein Fristende mehr verschiebt. Die Materialien zu eben dieser Aufhebung sagen, das
Gesetz sei „durch das Europäische Übereinkommen über die Berechnung von Fristen samt Erklärung der Republik Österreich, BGBl.
Nr. 254/1983, überholt“; dessen Art 5 verschiebt ein Fristende am Samstag, Sonntag oder Feiertag auf den nächsten Werktag, und
nach der Regierungsvorlage gilt das Übereinkommen unmittelbar und auch für gesetzliche Fristen des materiellen Rechts (Fund 2.1).
Das Übereinkommen fehlt im Kopf ganz; es betrifft auch die beiden offenen Wertungen (Fund 3.1). Dazu kommen kleinere
Überdehnungen („in jeder Lesart“, ein allgemeiner Befund nur mit Beispiel, ein Docstring stärker als sein Satz) und zwei
Integrationslücken (`site/module.md` nennt noch die alten Satznamen, das bricht `verify/check_links.sh`; `stand.json` ohne die
neuen Normen).

**Empfehlung:** nicht pushen, bevor Fund 2.1 entschieden ist (Wortlaut des Übereinkommens im RIS lesen, dann Spannung,
`samstag_kein_band`, Befunde, Lesarten und die Frage anpassen oder den Samstag als dritte Lesart führen) und Fund 4.1 behoben ist.

## Werkzeuge und Quellen

* **Diff gelesen** (alle drei Dateien vollständig, `Ruecktritt.lean` auch im Ganzen), dazu die benutzten Definitionen in
  `ABGB/VerjaehrungHemmung.lean` (`feiertag`, `naechsterWerktag`, `endeMitFeiertag`), `ARG/Feiertage.lean` (`feiertage`,
  Osterformel), `AVG/Fristen.lean` (`Kalender`, `wtNr`), `Grundlagen/WertungSchnittstelle.lean` (`Monoton`, `Exakt`,
  `entscheideWertung`, Instanz für Paare), die Issues #772, #777, #778 mit den Gemini-Kommentaren (nur lesend).
* **RIS**: nur die heute gespeicherten Seiten (Textfassung): § 903 ABGB samt Anmerkung, Art I § 1 Feiertagsruhegesetz 1957, § 1
  und Gesamte Rechtsvorschrift des Fristenablauf-Hemmungsgesetzes (Fassung 31. 12. 2011), BGBl. I Nr. 100/2011 (Kopf und Text),
  RS0017537, RS0017546, RS0017550, Volltext 9 ObA 149/15z (und 9 ObA 44/08y, 7 Ob 185/21p), die Trefferlisten der Suchen
  „Samstag“ (Norm ABGB §903: „keine Treffer“) und „Rücktrittsfrist 903“ (vier Treffer, keiner zum BTVG), der BTVG-Text (§ 10).
  Kein weiterer RIS-Zugriff, kein `tools/ris.py`.
* **Andere Quellen (Websuche, sparsam):** Parlament, Erläuterungen zur Regierungsvorlage 317 BlgNR 24. GP (BGBl. I Nr. 100/2011),
  HTML-Fassung, zu Art 8; Regierungsvorlage 156 BlgNR 14. GP (Europäisches Übereinkommen über die Berechnung von Fristen),
  gescanntes Original, Text über die OCR-Schicht gelesen (Zitate daraus deshalb mit Vorbehalt der Texterkennung). Zwei
  Entscheidungen nur als Wegweiser aus Suchergebnissen (nicht an der Quelle gelesen, siehe Fund 2.1).
* **Lean:** `lake build AustrianLawLean.BTVG.Ruecktritt AustrianLawLean.BTVG.Ratenplan AustrianLawLean.Fragen.Bautraeger
  --wfail` (über `tools/begrenzt.sh`, 4G): grün. Zwei Testdateien außerhalb des Repositorys mit `#eval` (Gegenbeispiele zu 2.1,
  3.3 und 4.3). `python3 verify/kernlogik.py`: 0 harte Verstöße, keine Warnung in BTVG-Dateien.
* **Python** (`datetime`, Gaußsche Osterformel wie in `ARG.Feiertage`): Wochentage aller Beispieldaten, längste Folgen freier
  Tage 2000 bis 2399.
* **Nicht gelaufen:** `verify/check_links.sh` (baut die Webseite), `verify/check_sources.sh`, `tools/zitate.py`; das ganze Gate.

## Die Prüfaufträge

### (1) Wortlaut und Fundstellen

| Zitat im Kopf | Quelle | Ergebnis |
|---|---|---|
| § 903 Satz 3 ABGB, `NOR12018627`, ab 1. 1. 1917 | RIS § 903 | wörtlich ✓; Anmerkung des RIS nennt dieselben dreizehn Feiertage ✓ |
| Art I § 1 Abs 1 Feiertagsruhegesetz 1957, `NOR40213432`, ab 22. 3. 2019 | RIS Art. 1 § 1 | wörtlich ✓; dieselben dreizehn Tage wie `ARG.Feiertage.feiertage` ✓ |
| § 1 Abs 1 BGBl. Nr. 37/1961 idF BGBl. Nr. 189/1963, `NOR12026753`, ab 11. 8. 1963, außer Kraft 31. 12. 2011 | RIS § 1 und Gesamte Rechtsvorschrift | wörtlich ✓, Daten ✓ |
| BGBl. I Nr. 100/2011 Art 8 Abs 1 (Einleitung, Z 2) und Abs 2 Z 2, ausgegeben 21. 11. 2011 | RIS BGBl. authentisch | wörtlich ✓, Datum der Kundmachung ✓ |
| RS0017537 mit Beisatz T1 | RIS Rechtssatz | wörtlich ✓ (Geschäftszahlen, ECLI ✓) |
| 9 ObA 149/15z, Volltext | RIS Entscheidungstext | wörtlich ✓; nennt das Hemmungsgesetz nicht ✓ |
| RS0017546 („nur für rechtsgeschäftliche Fristen oder Termine“) | RIS Rechtssatz | wörtlich ✓ (siehe aber 4.5) |
| § 10 Abs 3 BTVG („Fälligkeit der ersten Rate vor Baubeginn“) | BTVG-Text | wörtlich ✓ |
| Frage: Plan B 10 + 30 + 20 = 60 % (§ 10 Abs 2 Z 2 lit a bis c) | BTVG-Text | ✓; 60 % von 300 000 € = 180 000 € ✓ |

Die Aussagen über die Suchen („keine Treffer“ für Norm ABGB §903 mit „Samstag“; vier Treffer für „Rücktrittsfrist 903“, keiner
zum BTVG) stimmen mit den gespeicherten Trefferlisten.

### (2) Daten der Beispiele

| Beispiel | Daten | geprüft |
|---|---|---|
| `weihnachten_band`, `weihnachten_entschieden`, `frage_ruecktritt_weihnachten` | Fr 11. 12. 2026 + 14 = Fr 25. 12. (Feiertag), Sa 26. 12. (Feiertag), So 27. 12., Mo 28. 12.; Tag 18 = Di 29. 12. | ✓ |
| `samstag_kein_band` | Sa 10. 7. 2027 + 14 = Sa 24. 7. (`wtNr` 5), So 25. 7. | ✓ |
| Beispiel zu `kein_band_am_werktag` | Di 1. 6. 2027 + 14 = Di 15. 6. (kein Feiertag; Fronleichnam 27. 5., Pfingstmontag 17. 5.) | ✓ |
| `ostermontag_erloeschen` | Mo 15. 2. 2027 + 42 = Mo 29. 3. 2027 = Ostermontag (Ostern 28. 3. 2027) → Di 30. 3. | ✓ |
| `erloeschen_begrenzt` | Mi 17. 3. 2027 = Tag 30; + 14 = Mi 31. 3.; Tag 42 = 29. 3. | ✓ |
| Beispiel zu `pruefenAm_wie_pruefen` | Tag 19 = Mi 30. 12. 2026; Verschiebung 25. → 28. = drei Tage | ✓ |

### (3) Sätze gegen Prosa (Richtung, Quantoren, Hypothesen)

* `kein_band_am_werktag`: ∀ Lage, Datum; Hypothese „rechnerisches Ende kein Sonntag/Feiertag im Kalender des Vertragsjahres“;
  Ergebnis als Gleichung für jeden Tag ✓. Docstring „für jede Lage und jede Wertung“ ✓ (die Wertungen stecken in der Lage).
* `rechtzeitig_bis_rechnerisch`: `d ≤ rechnerischesEnde → rechtzeitig` ✓ Richtung; „in jeder Lesart“ siehe 3.2.
* `verspaetet_nach_verschiebung`: `verschoben … < d → verspaetet` ✓ Richtung; „in jeder Lesart“ siehe 2.1 und 3.2.
* `pruefenAm_wie_pruefen`: drei Teile, der dritte mit der Hypothese „Verschiebung höchstens vier Tage“, im Docstring und in den
  Lesarten genannt ✓. `rechnerischesEnde_wie_letzterTag`: ∀ Lage ✓.
* `enden_geordnet`, `fruehestes_spaetestes(_mono)`: `e ≤ frühestes ≤ spätestes ≤ verschoben`; Verfeinern hebt das früheste und
  senkt das späteste ✓ (Richtung am Beispiel Weihnachten: offen 25./28., `ja` 28./28., `nein` 25./25.).
* `pruefenAm_monoton`, `pruefenAm_exakt`: ∀ Lage, Datum; Exaktheit mit `entscheideWertung p.i .ja` → `rechtzeitig`, `.nein` →
  `verspaetet`, wie im Docstring ✓.
* `vor_baubeginn_ueber_erster_rate`: ∀ Stand mit Sicherung, ohne Abschnitt, über der ersten Rate → `ueberschritten` für jede
  Wertung ✓ (Docstring „für jeden Plan, jeden Preis und jeden Betrag“ ✓). `pruefen_monoton`: ∀ Stand ✓.
  `pruefen_exakt_vor_baubeginn`: nur vor Baubeginn, so auch im Docstring und Kopf ✓. `garantie_rest_nicht_exakt`: siehe 3.3.
* Umbenennungen: `zusatzsicherheit_mindestens_vorsprung` (`A ≤ B + 10`) und `spaetere_info_ende_nie_frueher` (`i ≤ i' →
  Ende i ≤ Ende i'`) sagen jetzt, was die Sätze beweisen ✓; Kopf und Beispiele nachgezogen ✓, `site/module.md` nicht (4.1).

### (4) Wertungen und Kernlogik (3.2)

`Kalenderlage` hat keine `Bool`-Voreinstellung; die beiden Wertungen stehen auf `.offen` ✓. `fruehestes`/`spaetestes` bilden eine
Wertung auf Tage ab (`offen` wie `nein` für den frühesten, wie `ja` für den spätesten Tag); das ist ein Intervall, keine stille
Projektion auf `Bool` ✓. Tatfrage (Kalender) und Rechtsfrage (gilt § 903 Satz 3?) sind getrennt ✓. `keinRecht` steht vor jeder
Wertung, in `Ratenplan.pruefen` schlägt der feststehende Mangel über der ersten Rate das Offen (#777) ✓. Beide neuen
Offen-Ausgänge haben `Verfeinerbar`, `Monoton` und, wo er exakt ist, `Exakt` ✓; wo er es nicht ist, steht ein Gegenbeispiel ✓.

### (5) „Seit 2012 höchstens drei freie Tage in Folge“

Nachgerechnet für 2000 bis 2399: Sonntag und die dreizehn Feiertage höchstens **drei** Tage in Folge (etwa 24. bis 26. oder 25.
bis 27. Dezember); Samstag, Sonntag, Feiertag und Karfreitag höchstens **vier** (Karfreitag bis Ostermontag; 25. bis 28. Dezember
bei Donnerstag). Beide Zahlen stimmen und sind im Kopf und im Docstring von `verschiebungHoechstens` als „nachgerechnet, nicht in
Lean bewiesen“ gekennzeichnet ✓. Ob „seit 2012“ die richtige Rechtslage ist, ist Fund 2.1: Nach dem Übereinkommen (Samstag,
Sonntag, Feiertag) wären es wieder vier.

## Funde

### Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Keine. Jede Ungleichung und Implikation der neuen Sätze ist in der Richtung gemeint, die der Docstring sagt (siehe (3)); es gibt
keine `Nat`-Subtraktion und keine Division im neuen Code.

### Klasse 2: Direkte sachliche Widersprüche

1. **„Seit 2012 verschiebt der Samstag kein Fristende mehr“ widerspricht den Materialien zur Aufhebung; das Europäische
   Übereinkommen über die Berechnung von Fristen (BGBl. Nr. 254/1983) fehlt.**
   * **Ort:** `Ruecktritt.lean`, Kopf `## Spannungen` (Titel und **Modell**), `## Lesarten` („Samstag und Karfreitag verschieben
     seit dem 1. Jänner 2012 nicht mehr“; „Seit 2012 … sind es drei“; „eine Obergrenze, die seit 2012 nicht mehr erreicht wird“),
     `## Befunde` („fällt das Ende auf einen Werktag, auch einen Samstag, gibt es kein offenes Band“), Docstrings von
     `verschiebungHoechstens`, `verschoben` („Der Samstag verschiebt nicht: Das Fristenablauf-Hemmungsgesetz ist … nicht mehr in
     Kraft“), `samstag_kein_band` („seit dem Außerkrafttreten … verschiebt er nichts. Am Sonntag, 25. Juli ist der Rücktritt in
     jeder Lesart verspätet“); `Fragen/Bautraeger.lean`, `frage_ruecktritt_sechs_wochen` (der Samstag ist aus der Antwort
     gestrichen).
   * **Was der Kopf sagt:** Die Aufhebung (BGBl. I Nr. 100/2011 Art 8) wird wörtlich und richtig zitiert; daraus wird geschlossen,
     dass Samstag und Karfreitag nicht mehr verschieben.
   * **Was die Materialien sagen:** Erläuterungen zur Regierungsvorlage 317 BlgNR 24. GP, zu Art 8 Abs 1 Z 2: „Das Bundesgesetz
     vom 1. Feber 1961 über die Hemmung des Fristenablaufes durch Samstage und den Karfreitag, BGBl. Nr. 37/1961, in der Fassung
     des Bundesgesetzes BGBl. Nr. 189/1963, ist durch das Europäische Übereinkommen über die Berechnung von Fristen samt
     Erklärung der Republik Österreich, BGBl. Nr. 254/1983, überholt.“ Der Gesetzgeber hob es also auf, weil er die Regel
     anderswo geregelt sah, nicht um sie abzuschaffen.
   * **Was das Übereinkommen sagt** (deutsche Übersetzung nach der Regierungsvorlage 156 BlgNR 14. GP, Text aus der OCR des
     gescannten Originals): Art 5: „Samstage, Sonntage und gesetzliche Feiertage werden bei der Berechnung einer Frist
     mitgezählt. Fällt jedoch der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag,
     Sonntag, gesetzlichen Feiertag oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin
     verlängert, daß sie den nächstfolgenden Werktag einschließt.“ Die Erläuterungen derselben Vorlage: Es handle sich „um einen
     gesetzändernden Staatsvertrag“, die Bestimmungen eigneten sich „für eine unmittelbare Anwendung im innerstaatlichen Bereich“,
     weder ein Beschluss nach Art 50 Abs 2 B-VG noch ein Durchführungsgesetz sei erforderlich (Allgemeiner Teil, Punkt 1); zu
     Art 1: umfasst seien „Fristen, die durch das Gesetz selbst festgelegt sind (also z.B. die Verjährungs- und
     Gewährleistungsfristen des materiellen Rechtes …)“; zu Art 5: die Regelung entspreche unter anderem „§ 903 dritter Satz
     ABGB“ und § 1 Abs 1 des Hemmungsgesetzes, und „[f]ür Österreich kommt hier der Karfreitag in Betracht“ (als Tag, der wie ein
     Feiertag behandelt wird).
   * **Gegenbeispiel (im Modell nachgerechnet, `#eval`):** Vertrag, Information und Belehrung am Freitag, 1. August 2031. Die 14
     Tage enden am Freitag, 15. August 2031 (Mariä Himmelfahrt). `verschoben` gibt Samstag, 16. August; `pruefenAm` mit
     `verschiebungFrist := .ja` gibt für Montag, 18. August `verspaetet`, ebenso mit offener Wertung, und
     `verspaetet_nach_verschiebung` nennt das „in jeder Lesart verspätet“. Nach Art 5 des Übereinkommens wäre der letzte Tag
     Montag, 18. August (Samstag 16., Sonntag 17.). Ebenso `samstag_kein_band`: Nach Art 5 endete die Frist am Montag, 26. Juli
     2027, und der Rücktritt am Sonntag, 25. Juli wäre rechtzeitig.
   * **Nicht geprüft (RIS-Zugriff in diesem Review nicht erlaubt):** der kundgemachte und konsolidierte Text von BGBl.
     Nr. 254/1983 und die Erklärung der Republik Österreich (eine Websuche nennt die Dokumentnummer `NOR12010626` für Art 5, in
     Kraft seit 28. 4. 1983; nur Wegweiser). Rechtsprechung, nur aus Suchergebnissen und **nicht an der Quelle gelesen**: VwGH
     15. 2. 2011, 2008/05/0075 (Art 5 des Übereinkommens neben § 33 Abs 2 AVG bei einem Fristende am Samstag); OGH 6 Ob 138/18i
     (2018, nennt das Übereinkommen bei einem Feiertag). Beides ist vor einer Änderung im RIS nachzulesen (`ris.py judikatur`,
     Volltexte).
   * **Vorschlag:** Den Text von BGBl. Nr. 254/1983 (Art 1, 5, Erklärung) im RIS lesen und zitieren. Dann entweder den Samstag
     (und den Karfreitag, falls die Erklärung ihn nennt) in `kalender`/`verschoben` aufnehmen, oder, solange das Verhältnis zu
     § 903 ABGB nicht belegt ist, den Samstag als eigene Lesart führen (etwa ein Kalender mit und einer ohne Samstag, das Band bis
     zum späteren Ende `offen`). Die Spannung neu fassen: Wortlaut § 903 Satz 3 („Sonntag oder anerkannten Feiertag“) gegen Art 5
     des Übereinkommens, Art „Materialien“ oder „Ergänzung“, mit dem Zitat aus 317 BlgNR 24. GP; der Titel stellt fest und urteilt
     nicht. `samstag_kein_band`, die Befunde, `verschoben`, `verschiebungHoechstens` und die Antwort von
     `frage_ruecktritt_sechs_wochen` entsprechend; die Zahl vier in der Tageszählung bliebe dann die richtige Obergrenze.
   * **Über dieses Paket hinaus (nur Hinweis):** `ABGB/VerjaehrungHemmung.lean` (`samstag_verschiebt_nicht`: „das Samstagsgesetz
     BGBl Nr 37/1961 ist aufgehoben“) und `GlBG/Fristen.lean` (Lesart „§ 903 ohne das Hemmungsgesetz“) ziehen denselben Schluss;
     kein Modul im Repository nennt BGBl. Nr. 254/1983. Issue-Kandidat (unten).

### Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile

1. **Die Wertungen „gilt die Verschiebung für die 14 Tage / für das Erlöschen?“ nennen nur § 903 Satz 3 ABGB.**
   `Kalenderlage.verschiebungFrist`, `Kalenderlage.verschiebungErloeschen`, Lesarten („für das Erlöschen nach sechs Wochen fand
   sich keine Entscheidung“), `frage_ruecktritt_weihnachten` („Ob § 903 Satz 3 für diese gesetzliche Frist gilt, entscheidet das
   Modell nicht“). Nach den Erläuterungen zur Regierungsvorlage des Übereinkommens (siehe 2.1) gilt Art 5 für „Fristen, die durch
   das Gesetz selbst festgelegt sind“, auch für Verjährungs- und Gewährleistungsfristen, wenn vor ihrem Ablauf „eine Handlung
   vorzunehmen ist“; die Rücktrittserklärung ist eine solche Handlung. Das spricht für `ja` bei beiden Wertungen, ohne dass es
   auf die gespaltene Rechtsprechung zu § 903 (RS0017546/RS0017550) ankäme. Die Wertungen können offen bleiben, bis der Text im
   RIS gelesen ist, aber die Lesart muss die Quelle nennen; die Aussage „keine Entscheidung gefunden“ ist richtig, „nichts spricht
   dafür“ wäre es nicht. Vorschlag: Lesart ergänzen, Docstrings der beiden Felder auf „§ 903 Satz 3 ABGB oder Art 5 des
   Übereinkommens“ erweitern.

2. **„In jeder Lesart“ deckt die eigene Gegenlesart nicht.** `rechtzeitig_bis_rechnerisch` und `verspaetet_nach_verschiebung`
   (Docstrings „in jeder Lesart“), Befund „Der Kalender entscheidet das Band“, `samstag_kein_band`, und in
   `frage_ruecktritt_weihnachten` „bis dahin ist der Rücktritt jedenfalls rechtzeitig“. Die Sätze quantifizieren nur über die
   beiden Wertungen (Kalenderlage), bei der Zählung nach § 902 Abs 1 ABGB. Der Kopf führt selbst die Gegenlesart „Beginn + 13“;
   danach endete die Frist im Weihnachtsbeispiel am Donnerstag, 24. Dezember 2026 (Werktag, keine Verschiebung), und ein
   Rücktritt am 25. Dezember wäre verspätet, nicht „jedenfalls rechtzeitig“. Ebenso die Samstags-Lesart (2.1). Vorschlag: „für
   jede Wertung (bei Zählung nach § 902 ABGB)“ statt „in jeder Lesart“; in der Frage „nach der Zählung des § 902 ABGB“.

3. **`garantie_rest_nicht_exakt` (Ratenplan): Der Docstring sagt mehr als der Satz.** Docstring: „Keine Entscheidung der Wertung
   macht das Ergebnis bestimmt.“ Der Satz ist `¬ Exakt (fun w => pruefen …)`, also nur: Es gibt keine zwei Verfeinerungen mit
   verschiedenen entschiedenen Ergebnissen. Die stärkere Aussage stimmt (`#eval`: für `ja`, `nein`, `offen` jedes Mal `offen`),
   steht aber nicht im Satz. Vorschlag: den Satz um `∀ w, pruefen { … hoherWertReicht := w } = .offen` ergänzen (ein `decide` über
   drei Fälle) oder den Docstring auf „nicht exakt“ zurücknehmen.

4. **Befund „Das Erlöschen nach sechs Wochen begrenzt auch eine verschobene 14-Tage-Frist, wenn es sich selbst nicht
   verschiebt“ ist allgemein formuliert, aber nur ein Beispiel** (`erloeschen_begrenzt`, ein Vertrag im Februar 2027). Ein
   allgemeiner Satz liegt nahe und ist kurz: Besteht das Recht und ist `verschiebungErloeschen = .nein`, dann gilt für jedes
   Datum nach `ende42` `pruefenAm l d = .verspaetet` (aus `spaetestesEnde ≤ ende42`), für jede Wertung der 14-Tage-Frist.
   Vorschlag: Satz mit ∀ ergänzen, `erloeschen_begrenzt` als sein Beispiel.

### Klasse 4: Kleinere Unschärfen

1. **`site/module.md` nennt noch die alten Satznamen** (Zeile der Tabelle zu `BTVG/Ratenplan.lean`:
   `zusatzsicherheit_deckt_vorsprung`; zu `BTVG/Ruecktritt.lean`: `spaetere_info_nie_kuerzer`). Beide Deklarationen gibt es nicht
   mehr; nach `AGENTS.md` 3.2 („Wer eine Deklaration umbenennt, muss die Texte nachziehen, der Bau meldet sie“) scheitert
   `verify/check_links.sh` daran (nicht laufen gelassen, aus der Regel und der Fundstelle geschlossen). Issue #778 nennt genau
   diese Datei. In derselben Tabelle fehlt bei `BTVG/Ruecktritt.lean` in der Spalte der Normen § 903 ABGB. **Vor dem Commit
   beheben**, sonst ist das Gate rot.

2. **`stand.json` kennt die neuen Normen nicht:** Der Eintrag ABGB § 903 (`NOR12018627`) führt `BTVG/Ruecktritt.lean` nicht in
   `dateien`; Art I § 1 Feiertagsruhegesetz 1957 (`NOR40213432`) fehlt ganz; das aufgehobene Hemmungsgesetz (`NOR12026753`)
   wäre als `historisch` einzutragen. Nach `AGENTS.md` 2 (Quelle B) und 4.3 gehört das zum Paket.

3. **Der Jahreswechsel ist von keinem Satz abgesichert.** `kalender j` nimmt die Feiertage des Vertragsjahres und des
   Folgejahres, aber jedes Kalenderbeispiel endet im Vertragsjahr. Mutation (in einer Testdatei): Mit nur den Feiertagen des
   Vertragsjahres bliebe jedes Beispiel grün, obwohl ein Vertrag am Mittwoch, 23. Dezember 2026 am Mittwoch, 6. Jänner 2027
   (Heilige Drei Könige) endet und sich auf Donnerstag, 7. Jänner verschiebt (das Modell rechnet es richtig: 6. Jänner
   `rechtzeitig`, 7. `offen`, 8. `verspaetet`). Vorschlag: dieses Beispiel als `decide`-Satz.

4. **„Nicht gefunden“ wird zu „gibt es nicht“.** `frage_ruecktritt_weihnachten`: „zum BTVG gibt es keine Entscheidung“; der Kopf
   sagt richtig „eine Entscheidung zum BTVG fand sich nicht“ (eine Suche, vier Treffer). Vorschlag: „eine Entscheidung zum BTVG
   fand sich nicht“.

5. **RS0017546 gegen RS0017550 als offene Spaltung zu Ausschlussfristen** (Lesarten, aus der Vorfassung übernommen):
   RS0017550 spricht von Verjährungsfristen (Beisatz T1: „Anfechtungsfrist“), nicht von Ausschlussfristen; und im Rechtssatz
   RS0017546 sind die späteren Entscheidungen als „Ausdrücklich gegenteilig“ bzw. „Gegenteilig“ vermerkt, zuletzt 4 Ob 546/92
   mit Beisatz T3: „§ 903 Satz 3 ABGB gilt für alle materiellrechtlichen Fristen des Privatrechts, also auch für
   Verjährungsfristen.“ Die Lesart sollte sagen, dass RS0017546 die ältere, überholte Linie ist; ob Ausschlussfristen erfasst
   sind, sagt keiner der beiden Rechtssätze ausdrücklich.

6. **Kopf von `Ratenplan.lean`, Befund zu #777:** „nur bis zur ersten Rate bleibt es bei offener Wertung offen“ gilt nur mit
   Sicherung und einem gezahlten Betrag über null (null ist `eingehalten`, ohne Sicherung ist jeder Cent `ueberschritten`), wie
   `vor_baubeginn_offen_dann` zeigt. Vorschlag: „(bei Sicherung und einer Zahlung)“ ergänzen.

## Gut gelöst

* **Das Band ist kein Pauschalwert mehr**, sondern ein Intervall aus frühestem und spätestem letzten Tag, das genau an den
  beiden offenen Wertungen hängt; `pruefenAm_exakt` beweist, dass `offen` nur dort steht, wo eine Entscheidung der Wertung das
  Ergebnis wirklich ändert, und `kein_band_am_werktag` zeigt, dass der Kalender an einem Werktag alles entscheidet.
* **Die beiden Modelle sind verbunden** (`rechnerischesEnde_wie_letzterTag`, `pruefenAm_wie_pruefen`), mit ausdrücklich
  genannter Hypothese für den verspäteten Ausgang.
* **Zwei Wertungen statt einer:** Frist und Erlöschen getrennt, mit einem Beispiel, in dem genau diese Trennung den Ausgang
  bestimmt (`erloeschen_begrenzt`, Ostermontag 2027).
* **#777 vollständig:** der verlangte Satz allgemein statt als `decide`, Monotonie für jeden Stand, Exaktheit genau dort, wo sie
  gilt, und ein ehrliches Gegenbeispiel, wo sie nicht gilt; die „Ja“-Frage rechnet beide Seiten der Grenze (180 000 € und ein
  Cent mehr).
* **Die Zitate zur Rechtslage bis 2011 sind sorgfältig:** Fassung, Inkrafttreten, Aufhebung, Ausgabedatum und der Hinweis, dass
  RS0017537 das aufgehobene Gesetz noch nennt, der Volltext von 9 ObA 149/15z aber nicht, stimmen alle.

## Hinweise für den Hauptagenten

* **Arbeitsbaum:** Während des Reviews war `AustrianLawLean/BTVG/Ruecktritt.lean` im Arbeitsbaum gegenüber dem Commit geändert
  (`tagNr` als eigene Definition entfernt, stattdessen `open AVG.Fristen (tagNr)`); die Änderung stammt nicht von diesem Review.
  Geprüft ist der Stand des Commits.
* **Vor dem Push:** Fund 2.1 entscheiden (RIS-Text von BGBl. Nr. 254/1983 lesen), 4.1 und 4.2 nachziehen, ganzes Gate laufen
  lassen.
* **Issue #772** ist im Kern erledigt (Kalender, Wertungen für Frist und Erlöschen); der Kommentar im Issue sollte den Samstag
  (Fund 2.1) als offenen Teil nennen. **#777** und **#778** sind erledigt, sobald 4.1 behoben ist.

## Issue-Kandidaten

### Verschiebt ein Samstag seit 2012 das Ende einer Frist nach Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen (BGBl. Nr. 254/1983)?

Das Modell (`BTVG.Ruecktritt.verschoben`, `ABGB.VerjaehrungHemmung.samstag_verschiebt_nicht`, `GlBG.Fristen`) verschiebt nach
§ 903 Satz 3 ABGB nur über Sonntage und Feiertage, weil das Fristenablauf-Hemmungsgesetz mit Ablauf des 31. 12. 2011 aufgehoben
ist. Die Erläuterungen zur Aufhebung (317 BlgNR 24. GP, zu Art 8) nennen es „durch das Europäische Übereinkommen über die
Berechnung von Fristen … BGBl. Nr. 254/1983, überholt“; Art 5 des Übereinkommens verschiebt ein Fristende am Samstag. Beispiel:
Frist endet am Freitag, 15. August 2031 (Feiertag): nach dem Modell am Samstag, 16. August, nach Art 5 am Montag, 18. August.
Zu klären: Text und österreichische Erklärung im RIS, Rechtsprechung des OGH nach 2011 zu einem Fristende am Samstag (Wegweiser:
VwGH 2008/05/0075, OGH 6 Ob 138/18i, nicht an der Quelle gelesen), Stellung zum Karfreitag.

### Gilt Art 5 des Übereinkommens für die gesetzliche Rücktrittsfrist und das Erlöschen nach § 5 Abs 2 BTVG?

`BTVG.Ruecktritt.Kalenderlage.verschiebungFrist` und `verschiebungErloeschen` stehen auf `offen`, begründet nur mit § 903 Satz 3
ABGB und der Rechtsprechung dazu. Nach der Regierungsvorlage zum Übereinkommen (156 BlgNR 14. GP) gilt es für gesetzliche Fristen
des materiellen Rechts und unmittelbar. Zu klären: ob das beide Wertungen entscheidet.

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 Samstag, Europäisches Übereinkommen über die Berechnung von Fristen | Bestätigt. Im RIS gelesen: BGBl. Nr. 254/1983, Art 1 (`NOR12010622`) und Art 5 (`NOR12010626`), die Erklärung Österreichs (schließt Art 5 nur für Wahlen, Volksabstimmungen und Volksbegehren aus) und die 1982 notifizierten Feiertage (mit Karfreitag); OGH 6 Ob 138/18i und VwGH 2008/05/0075 im Volltext; die Erläuterungen 317 BlgNR 24. GP zu Art 8 auf parlament.gv.at. `BTVG/Ruecktritt.lean`: Die Kalenderprüfung verlängert jetzt nach Art 5 über Samstag, Sonntag und die dreizehn Feiertage (`frei`, `naechsterWerktag`, `verschoben`; nicht mehr über `ABGB.VerjaehrungHemmung.endeMitFeiertag`); der Karfreitag ist eine dritte Wertung (`Kalenderlage.karfreitag`, seit 2019 kein Feiertag nach § 7 Abs 2 ARG, 1982 notifiziert). Spannung neu gefasst (Art „Ergänzung“: § 903 Satz 3 gegen Art 5, mit den Materialien); `samstag_kein_band` ersetzt durch `samstag_band`, neu `karfreitag_band`; Lesarten, Befunde, `verschiebungHoechstens` (vier ist wieder die längste Folge, nachgerechnet) und die Antwort von `frage_ruecktritt_sechs_wochen` nachgezogen. Das Gegenbeispiel 15. August 2031 rechnet jetzt bis Montag, 18. August. Die übrigen Module (`ABGB/VerjaehrungHemmung.lean`, `GlBG/Fristen.lean`, `TNG/Ruecktritt.lean`) sind nicht Teil dieses Beitrags; als offener Punkt genannt. |
| 3.1 Wertungen nennen nur § 903 | Docstrings von `Kalenderlage.verschiebungFrist` und `Kalenderlage.verschiebungErloeschen` nennen Art 5 des Übereinkommens (oder § 903 Satz 3 ABGB); die Lesart nennt den Wortlaut von Art 1 und 5 als Argument für beide Wertungen (Anwendung, keine Entscheidung gefunden). Die Wertungen bleiben `offen`. |
| 3.2 „in jeder Lesart“ | Ersetzt durch „für jede Wertung (bei der Zählung nach § 902 ABGB)“ in `rechtzeitig_bis_rechnerisch`, `verspaetet_nach_verschiebung`, im Befund und in der Lesart (Gegenlesart Beginn + 13 ausdrücklich ausgenommen); die Weihnachtsfrage sagt „bei dieser Zählung“. |
| 3.3 `garantie_rest_nicht_exakt` | Satz um `∀ w, … = .offen` ergänzt (für `ja`, `nein`, `offen` offen); Docstring entsprechend. |
| 3.4 Erlöschen begrenzt, nur Beispiel | Neuer Satz `erloeschen_ohne_verschiebung_begrenzt` (für jede Lage und jede andere Wertung), mit `example`; `erloeschen_begrenzt` bleibt als Beispiel. |
| 4.1 `site/module.md` alte Namen, § 903 fehlt | In der Integration nachgezogen (neue Namen, Normen der Zeile ergänzt). |
| 4.2 `stand.json` | In der Integration: ABGB § 903 mit dieser Datei, Feiertagsruhegesetz 1957 Art 1 § 1, Übereinkommen Art 1 und Art 5, das aufgehobene Gesetz mit `ausser_kraft` 2011-12-31. |
| 4.3 Jahreswechsel | Neuer Satz `jahreswechsel_band` (Vertrag 23. Dezember 2026, Ende 6. Jänner 2027, verlängert 7. Jänner). |
| 4.4 „gibt es keine Entscheidung“ | In der Frage: „eine Entscheidung zum BTVG fand sich nicht“. |
| 4.5 RS0017546 gegen RS0017550 | Rechtsprechung und Lesart neu: RS0017546 ist die ältere Linie, spätere Entscheidungen dort als „(Ausdrücklich) gegenteilig“ vermerkt, Beisatz T3 von 4 Ob 546/92 wörtlich; ob eine Frist, nach der ein Recht „erlischt“, erfasst ist, sagt keiner der Rechtssätze. |
| 4.6 Kopf von `Ratenplan.lean` | Ergänzt: bei Sicherung, Betrag über null; ohne Sicherung jeder Cent überschritten, null eingehalten. |
| Hinweis zu 2.1 „kein Modul nennt BGBl. Nr. 254/1983“ | Trifft nicht zu: `PStG/Anzeige.lean`, `LDG/Ruhestand.lean` und `WaffG/Waffenverbot.lean` zitieren Art 1 und Art 5 des Übereinkommens schon; `BTVG/Ruecktritt.lean` verweist jetzt auf sie. Der Schluss des Fundes bleibt richtig. |
