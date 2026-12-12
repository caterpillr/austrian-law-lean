# Review: StbG § 10 Abs 5 Satz 4 bis 6 (Lebensunterhalt), Fall 7.1 und Fragen

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, AGENTS.md Abschnitte 3 und 4.
Gegenstand: `AustrianLawLean/StbG/Lebensunterhalt.lean`, `AustrianLawLean/Faelle/Einbuergerung.lean`,
`AustrianLawLean/Fragen/Staatsbuergerschaft.lean`. Ein früheres Review der Autorenseite wurde nicht herangezogen.

Quellen: RIS über das Gate (StbG § 10, ASVG § 292 und § 293, EO § 291a, VwGH-Rechtssätze zu
`StbG 1985 §10 Abs5` mit den Suchworten „freien Station“, „einkommensstärksten“, „kumulativ“, „durchgehend“,
„Haushaltsrichtsatz“, „Rückzahlung“, „reicht allein“, „Durchrechnung“, „Vermögen“, „Kinderbetreuungsgeld“);
Materialien ErläutRV 2303 BlgNR 24. GP und ErläutRV 330 BlgNR 24. GP (parlament.gv.at). Die Lean-Beweise
habe ich nicht neu gebaut; die Zahlen und die Richtung jeder Ungleichung habe ich von Hand nachgerechnet.

## Ergebnis in Kürze

* Klasse 1 (verdrehte Ungleichung, Rundung): **0 Funde.**
* Klasse 2 (sachlicher Widerspruch): **0 Funde.**
* Klasse 3 (überzogen, nicht mitbewiesen): **3 Funde.**
* Klasse 4 (kleinere Unschärfe): **6 Funde.**

## Was geprüft und in Ordnung ist

* **Gesetzeszitate:** Satz 1 bis 6 des § 10 Abs 5 StbG, Abs 1 Z 7 und Abs 1b im Kopf stimmen Wort für Wort mit dem
  RIS überein. Ebenso § 292 Abs 3 Satz 2 ASVG samt Anm. 1 und die Richtsätze in § 293 ASVG (Anm. 2 gehört zu
  Abs 1 lit a sublit bb, Alleinstehende).
* **Beträge:** Freie Station 2025 = 376,27 Euro, 2026 = 386,43 Euro (`freieStation2025`, `freieStation2026`);
  Richtsätze 1 217,96 / 1 273,99 / 1 308,39 Euro; Summe 3 800,34 Euro, Durchschnitt genau 1 266,78 Euro (kein
  Rundungsrest, 380 034 / 3 = 126 678). Alles stimmt mit den Anmerkungen des RIS überein.
* **Materialien:** Die beiden Zitate aus ErläutRV 2303 BlgNR 24. GP (Wahl der Monate; neuer letzter Satz mit
  „Entscheidungszeitpunkt“) stehen wörtlich so in der Vorlage.
* **Entscheidungen** (gelesen und gegen das RIS verglichen): VwGH Ra 2021/01/0338 und Ra 2023/01/0208 (freie
  Station, Regelmäßigkeit), Ra 2017/01/0127 („einkommensstärksten“, Antragszeitpunkt), Ra 2019/01/0085 und
  Ra 2021/01/0261 (kumulativ; „Es reicht allein …“), Ro 2020/01/0003 (Rückzahlung), Ra 2019/01/0138
  (Haushaltsrichtsatz), Ra 2017/01/0013, 2006/01/0888, 2008/01/0494, Ro 2017/01/0003, Ra 2019/01/0004,
  Ra 2025/01/0149. Geschäftszahl, Datum, ECLI und die zitierten Wortlaute stimmen. Die Aussage „zu
  Kinderbetreuungsgeld kein Treffer“ ist auf Rechtssatzebene bestätigt (0 Treffer, auch ohne Normfilter).
* **Rechnung:** `gleichmaessig_genau` ist richtig (`⌈Summe/3⌉` durch `(Summe+2)/3`, Zusatz `a - f` mit `Nat`-Klemme
  bei 0); `miete600_genau` (126 678 + 21 357 = 148 035; ohne Satz 4 186 678), `miete_bis_freie_station_genau`
  (126 678 / 126 678 / 126 679), `satz4_entscheidet`, `monateSchwankend` (Durchschnitt 1 300 Euro, jeder Monat
  nicht), `monateKbgGemischt`, `monateKbgNiedrig`, `monateKbg` habe ich nachgerechnet; alle Aussagen stimmen und
  decken beide Seiten jeder Grenze ab. Richtungen: `satz4_hilft_nur` (ohne Satz 4 erreicht, dann mit Satz 4
  erst recht), `summeMit_mono`, `lesartB_dann_lesartA` (B ⇒ A, also A mindestens so günstig), `jeder_monat_dann_durchschnitt`
  (jeder Monat ⇒ Durchschnitt, nicht umgekehrt), `unterhalt_monoton` („sinkt nie“) stimmen mit der Prosa überein.
  Die Hypothesen der Sätze sind erfüllbar (Beispiele in denselben Dateien).
* **Fall 7.1:** Die Änderung (Miete 820 statt 520 Euro, Aufwendungen 950 statt 650 Euro) ist begründet: Mit 650 Euro
  wirkte Satz 4 nicht auf das Ergebnis der regulären Prüfung (1 900 - 650 = 1 250 und 2 100 - 650 = 1 450 ergeben
  im Durchschnitt 1 316,67 Euro, das reicht auch ohne Satz 4). Mit 950 Euro: Ohne Satz 4 liegen auch die
  2 100-Euro-Monate bei 1 150 Euro unter 1 266,78 Euro (`schwelleErreicht = false`), mit Satz 4 ist der Durchschnitt
  der 36 Monate (12 · 1 536,43 + 24 · 1 336,43) / 36 = 1 403,10 Euro. `monateLuecke` ergibt rund 1 058 Euro (reicht
  nicht), `monateAlternativ` rund 1 503 Euro (reicht); `luecke_bei_650_euro` stimmt (ungünstiger Verlauf
  mit 650 Euro: Durchschnitt rund 1 358,65 Euro nach Satz 4, ohne Satz 4 rund 972 Euro). Alle übrigen Aussagen des
  Falls (`dilara_zu_lange_im_ausland`, `dilara_ohne_pruefung`, `dilara_ehe`) hängen nicht vom Lebensunterhalt ab
  oder setzen ihn voraus und bleiben gültig. Der gestrichene Absatz („der einmalige Freibetrag würde die Summe
  nur erhöhen; er ändert keines der Ergebnisse“) war für den alten Fall richtig, für den neuen nicht mehr; die
  Streichung ist folgerichtig.
* **Wertungsregeln:** Keine `Bool := true/false`-Voreinstellung in `Richtsaetze`, `Monat`; `unverschuldet` ist
  eine `Wertung` ohne Voreinstellung; `pruefen` wertet Feststehendes (Zeitraum, Sozialhilfe, Schwelle) vor dem
  offenen Abs 1b aus und liefert `.unverschuldet` nur bei `.ja`; keine stille Projektion einer `Wertung` auf `Bool`
  im Modul (Ausnahme siehe Fund 4.6). Alle fünf Ausgänge von `pruefen` werden in `pruefen_ausgaenge` erreicht.

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

### 3.1 „Durchgehend“: die Rechtssätze nach 2013 sind stärker, als Kopf und Frage es darstellen; Spannung fehlt

**Dateien:** `StbG/Lebensunterhalt.lean` (Kopf, Abschnitt „Rechtsprechung“, Punkt „Durchgehend“; Befund
„Die strengere Lesart ‚jeder Monat‘“; Theoreme `jeder_monat_dann_durchschnitt`, `durchschnitt_ohne_jeden_monat`),
`Fragen/Staatsbuergerschaft.lean`, `frage_schwankendes_einkommen`.

**Behauptung:** Die Formel „durchgehend“ stamme „aus der Rechtslage vor der Novelle BGBl. I Nr. 136/2013“ (belegt
durch 2006/01/0888 und 2008/01/0494, „damals lehnte der VwGH eine Durchrechnung ab“); ein Rechtssatz nach 2013 stelle
nicht auf einzelne Monate ab; die Frage beantwortet das schwankende Einkommen mit „Ja“.

**Befund im RIS:**

* Der Rechtssatz mit „durchgehend“ steht wortgleich in mindestens sechs Entscheidungen von 2018 bis 2022
  (Ra 2017/01/0013, Ra 2019/01/0085, Ro 2019/01/0010, Ra 2020/01/0289, Ro 2020/01/0003, Ra 2019/01/0138). Er
  zitiert selbst die Novelle 2013 und „RV 2303 BglNr 24. GP, 8“ und ist mit dem Satz über den Sozialhilfebezug in
  der „nicht geltend gemachten Zeit“ verbunden: „… wenn in der geltend gemachten Zeit der letzten sechs Jahre vor
  Antragstellung sein Einkommen durchgehend dem Durchschnitt der Richtsätze des § 293 ASVG … erreicht hat, ohne
  dass dabei Sozialhilfeleistungen … in Anspruch genommen wurden.“ Ra 2019/01/0138 (RS L04) schließt unmittelbar
  an die Materialien zu den 36 geltend gemachten Monaten an. Der Rechtssatz ist also kein bloßes Überbleibsel der
  Rechtslage 2006; dass er „dem Zusammenhang nach“ nur den Sozialhilfebezug betrifft, ist eine Lesart des Moduls,
  nicht Wortlaut des Rechtssatzes.
* Die Schilderung der Vorgeschichte ist unvollständig: 2008/01/0494 lehnte nur die Durchrechnung über 36 Monate ab
  und ließ eine Durchrechnung über das Kalenderjahr zu (so ausdrücklich 2010/01/0001, X01); nach der Novelle
  BGBl. I Nr. 122/2009 stellte der VwGH auf den Durchschnitt der letzten drei Jahre ab (2010/01/0057, 19. 10. 2011, X01,
  „… ist nunmehr … der Durchschnitt der letzten drei Jahre zum Entscheidungszeitpunkt heranzuziehen“). „Durchgehend“
  und Durchschnitt standen also auch vor 2013 nebeneinander.

**Folge:** Nach AGENTS.md Abschnitt 4 Punkt 8 ist das eine Spannung (Wortlaut „im Durchschnitt“ gegen
Rechtssatzformel „durchgehend … erreicht“, Art: Höchstgericht), die in einen Abschnitt `## Spannungen` im Kopf gehört;
das Modul hat keinen. Die Antwort „Ja“ in `frage_schwankendes_einkommen` ist als Modellantwort gekennzeichnet und
nennt die Gegenseite, geht aber zu glatt aus; „eine Entscheidung nach 2013 … wurde nicht gefunden“ trifft nur auf
Entscheidungen zu, die Monat für Monat prüfen, nicht auf die Formel selbst.

**Vorschlag:** Abschnitt `## Spannungen` mit Wortlaut (§ 10 Abs 5 Satz 1 „im Durchschnitt von 36 Monaten“ und Satz 2),
den Rechtssätzen (Ra 2017/01/0013 RS 4 und gleichlautende, mit Wortlaut) und dem Modell (`durchschnitt_ohne_jeden_monat`);
die Vorgeschichte um 2010/01/0001 und 2010/01/0057 ergänzen; in der Frage „Ja, nach dem Wortlaut; die
Rechtssätze zu ‚durchgehend‘ lassen auch die strengere Lesart zu“ statt eines einfachen „Ja“.

### 3.2 Satz 4 gilt „je Monat“: Lesart steht in den Befunden und Antworten als Gesetz da

**Dateien:** `StbG/Lebensunterhalt.lean` (Befunde „Miete bis 386,43 Euro zählt nicht“ und „Das nötige Einkommen in
einer Formel“; Theoreme `aufwendungen_bis_f_zaehlen_nicht`, `miete_bis_freie_station_genau`, `miete600_genau`),
`Fragen/Staatsbuergerschaft.lean`, `frage_miete_350` und `frage_miete_600`.

**Behauptung:** „Nach Satz 4 bleiben regelmäßige Aufwendungen bis zum Wert der vollen freien Station (2026:
386,43 Euro) unberücksichtigt“; Frage 2: „eine regelmäßige Aufwendung bis 386,43 Euro im Monat (2026) bleibt …
unberücksichtigt“.

**Gesetz und Rechtsprechung:** Satz 4 sagt „einmalig ein Betrag bis zu der in § 292 Abs. 3 ASVG festgelegten Höhe“;
nichts über „je Monat“, „je Jahr“ oder „über alle Aufwendungen“. VwGH Ra 2021/01/0338 und Ra 2023/01/0208 sagen nur,
der Wert der freien Station „schmälert … die in Abzug zu bringenden regelmäßigen Aufwendungen“. Der Wert ändert sich
jährlich (Anm. 1); das Modul rechnet mit dem Wert 2026 für alle 36 Monate aus bis zu sechs Jahren.

**Befund:** Der Kopf nennt das in der Annahme 5 ausdrücklich „Lesart“, die Befunde, die Theoremdocstrings
(„schmälern die Einkünfte eines Monats überhaupt nicht, für jeden Monat“) und vor allem die beiden Frageantworten
behaupten es dagegen ohne Vorbehalt. Der Grenzfall in Frage 1 (1 480,35 Euro, „mit einem Cent weniger reicht es
nicht“) hängt an drei Lesarten zugleich (Wert 2026 für alle Monate, Richtsätze 2024 bis 2026, Satz 4 je Monat);
mit dem Wert 2025 (376,27 Euro) oder den Richtsätzen 2023 bis 2025 wäre das Ergebnis ein anderes.

Stütze, die der Kopf nicht nennt: Die ErläutRV 330 BlgNR 24. GP (Fremdenrechtsänderungsgesetz 2009) enthalten zur
gleichlautenden Regelung in § 11 Abs 5 NAG: „… hat der Wert der freien Station einmalig unberücksichtigt zu bleiben
(‚Freibetrag‘). Dies bedeutet, dass letztlich nur jene Mietbelastungen … in Abzug zu bringen sind, welche über dem
in § 292 Abs 3 zweiter Satz ASVG genannten (Frei)Betrag liegen. Das bedeutet aber im Umkehrschluss nicht, dass der
Betrag … die notwendigen Unterhaltsmittel … dann schmälert, wenn etwa gar kein Mietaufwand anfällt.“ Das trägt die
Form `a - f` mit Klemme bei 0 (und widerspricht dem Modell nicht), ist aber eine Vorlage zum NAG und für das
StbG höchstens eine **Analogie**. Eine Fundstelle zu StbG Satz 4 selbst fand ich nicht.

**Vorschlag:** In den Befunden und den beiden Frageantworten „Lesart des Moduls (Annahme 5)“ sagen; die NAG-Materialien
als Analogie in den Kopf aufnehmen; in Frage 1 den Grenzfall mit dem Hinweis versehen, dass der Wert für andere Jahre
anders ausfällt.

### 3.3 `Ergebnis` hat zwei Offen-Ausgänge, aber keine `Verfeinerbar`-Instanz und keinen `Monoton`-Satz

**Datei:** `StbG/Lebensunterhalt.lean`, `inductive Ergebnis` (Konstruktoren `offenLesartSatz6`, `offenAbs1b`),
`pruefen`.

AGENTS.md (Kernlogik-Regeln, Schnittstelle für Offen-Ausgänge) verlangt für **neue** Fach-Ergebnistypen mit offenem
Ausgang eine Instanz `Verfeinerbar` und einen Satz `pruefen … : Monoton …` aus `Grundlagen.WertungSchnittstelle`.
`Ergebnis` ist neu und hat beides nicht. `Verfeinerbar.flach` passt nicht (zwei Konstruktoren statt genau einem
`offen`); es braucht eine eigene Instanz, etwa mit der Ordnung „`offenLesartSatz6` und `offenAbs1b` werden durch
`unverschuldet`, `gesichert`, `nichtGesichert` verfeinert“. Hinzu kommt, dass `offenLesartSatz6` keine Wertung im
Sinne von `Grundlagen.Wertung` ist, sondern eine Auslegungsfrage des Gesetzes (Lesart A gegen B); diese beiden Arten
von „offen“ im selben Typ zu halten ist ehrlich, aber für die Schnittstelle nicht dasselbe, und das sollte im
Docstring des Typs stehen. Es ist kein Fehler im Ergebnis (die Priorität „feststehend schlägt offen“ ist
richtig umgesetzt), aber eine Lücke gegen die ausdrückliche Regel. `gesichert_nur_wenn_beide_lesarten` ersetzt
den Monotonie-Satz nicht; dort fehlt insbesondere die Aussage, dass die Verfeinerung der Wertung `unverschuldet`
von `.offen` auf `.ja` oder `.nein` nie ein bereits entschiedenes Ergebnis ändert.

## Klasse 4: kleinere Unschärfen

### 4.1 Satz 6: Auslöser „je Monat“ ist eine Lesart, die nur halb gekennzeichnet ist

`StbG/Lebensunterhalt.lean`, `kbgMonat`, Annahme 7. Der Gesetzestext („in den letzten geltend gemachten sechs Monaten …
Kinderbetreuungsgeld … bezogen, so gilt in dem Zeitraum in dem Kinderbetreuungsgeld bezogen wird …“) und die
Materialien („in diesem Zeitraum“) lassen offen, ob ein Bezug in einem einzigen der sechs Monate schon ausreicht
(so das Modell: jeder Monat mit Bezug ist privilegiert) oder der Bezug die sechs Monate abdecken muss. Annahme 7 nennt nur
die Sozialhilfefrage als Lesart. Ein Satz dazu genügt.

### 4.2 Reine Entfaltungen als „Befund“

`hoehere_aufwendungen_nie_besser`, `mehr_einkommen_nie_schlechter`, `besserer_monat_nie_schlechter`,
`kbg_schadet_nie` sind Monotonie-Sätze, die aus den Definitionen folgen; `kbg_schadet_nie` gilt zudem schon deshalb,
weil `erreichtB` den Durchschnitt aller Monate als Disjunkt enthält (Lesart B ist so gebaut, dass Satz 6 nie schadet;
das sagt der Docstring von `erreichtB` auch). Das Gegenstück dazu, `besserer_monat_nie_schlechter`, wird im Kopf als von
VwGH Ra 2017/01/0127 „getragen“ bezeichnet; das Urteil trägt die freie Wahl der Monate, der Satz ist eine Folgerung
daraus. Die Sätze sind richtig; im Docstring als „ausgewiesen: folgt aus der Definition“ kennzeichnen (wie
`nettoMit_null` es schon tut).

### 4.3 Frage „Unterhaltsanspruch gegen den Vater“: die Begründung ist nur eine hinreichende Bedingung

`Fragen/Staatsbuergerschaft.lean`, `frage_unterhalt_vater`. Die Antwort begründet „nichts zählt“ damit, dass 1 300 Euro
nicht über dem Richtsatz von 1 308,39 Euro liegen. Mit einem Unterhaltsberechtigten (dem Fremden) erhöht der
Unterhaltsgrundbetrag den unpfändbaren Betrag aber auf 1 308 + 261 = 1 569 Euro (§ 291a Abs 2 Z 2 EO); auch bei
1 500 Euro Berechnungsgrundlage zählte nichts. Das Ergebnis stimmt; der Satz, den der Beweis führt
(`verpflichteter_am_richtsatz_zaehlt_nichts`), ist die schwächere Aussage. Die Antwort sollte den höheren Grenzwert
nennen, sonst entsteht der Eindruck, der Richtsatz sei die Schwelle.

### 4.4 Frage Kinderbetreuungsgeld: Einkunftsfrage offen

`frage_kinderbetreuungsgeld`: „Ja“ unter der Annahme, dass das Kinderbetreuungsgeld selbst keine Einkunft ist, die
den Durchschnitt hebt (im Kopf unter „Nicht modelliert“, in der Antwort nicht genannt). Antwort um diese Annahme ergänzen.

### 4.5 Zeitgebundene Hinweise im Quelltext

`Faelle/Einbuergerung.lean`: „Fassung des Falls bis 11. 12. 2026“ (Kopf und Docstring von `luecke_bei_650_euro`) ist
Änderungsgeschichte, die in `git log` und in die Korrekturenliste gehört, nicht in den Fall. Dem Fall selbst würde
„mit 650 Euro Aufwendungen“ genügen. Die Änderung am Fall (Wert geändert, damit Satz 4 entscheidet) wäre eine Zeile
in `CORRECTIONS.md` wert, weil der frühere Fall Satz 4 ausdrücklich als folgenlos bezeichnet hatte.

### 4.6 `lebensunterhalt` im Fall presst `Ergebnis` auf `Bool`

`Faelle/Einbuergerung.lean`, `def lebensunterhalt … := pruefen … == .gesichert`. Die Offen-Ausgänge werden als
„nicht gesichert“ gelesen; der Docstring sagt das und begründet, dass sie mit diesen Eingaben unerreichbar sind
(richtig: ohne Kinderbetreuungsgeld fallen die Lesarten zusammen, Abs 1b ist `.nein`). Nach dem Geist der Regel
„keine stille Projektion“ wäre der Name `lebensunterhaltFestgestellt` angemessen (das Gate warnt hier nicht, weil
`Ergebnis` keine `Wertung` ist).

## Sonstiges ohne Befund

* `Nicht modelliert` und `Annahmen` benennen die Grenzen (Haushaltsrichtsatz, Vermögen, freiwillige Zuwendungen,
  Beweislast) ehrlich; die Judikaturzitate geben Wortlaut statt eigener Zuschreibung wieder (Wortlauttreue gewahrt).
* Das „Sozialhilfe in wirtschaftlicher Betrachtungsweise“-Zitat (Ro 2020/01/0003, J06) ist wörtlich; die Folgerung
  „bestimmt, wie `ohneSozialhilfe` zu belegen ist“ ist ausdrücklich als Eingabe gedacht.

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 | Abschnitt `## Spannungen` im Kopf von `StbG/Lebensunterhalt.lean` („Im Durchschnitt“ gegen „durchgehend erreicht“, Art Höchstgericht, mit Wortlaut, Ra 2017/01/0013 L04 und Ra 2017/01/0127 L03, Modell mit `durchschnitt_ohne_jeden_monat`). Die Vorgeschichte im Kopf ist um VwGH 2010/01/0001 (X01, Durchrechnung über das Kalenderjahr) und 2010/01/0057 (X01, Durchschnitt der letzten drei Jahre) ergänzt, beide am 12. 12. 2026 im RIS nachgelesen; „dem Zusammenhang nach nur Sozialhilfe“ ist jetzt als Lesart gekennzeichnet. `frage_schwankendes_einkommen` nennt die Rechtssätze und die Lesart. |
| 3.2 | Befunde „Miete bis 386,43 Euro“ und „Das nötige Einkommen in einer Formel“ und die Antworten von `frage_miete_600` und `frage_miete_350` nennen die Lesart (Annahme 5) und die Abhängigkeit der Zahlen von den Jahren. Die Materialien zu § 11 Abs 5 NAG sind nicht aufgenommen: Sie sind nicht selbst nachgelesen, und für das StbG wären sie nur eine Analogie. |
| 3.3 | Eigene Instanz `Verfeinerbar` für `Ergebnis` (`offenAbs1b` wird zu jedem Ausgang, `offenLesartSatz6` durch die Wertung nur zu `unverschuldet`) und Satz `pruefen_monoton`; der Docstring sagt, dass der Ausgang zu Satz 6 an der Lesart hängt und daher nicht exakt ist, mit einem Beispiel. |
| 4.1 | Annahme 7: Auslöser je Monat als Lesart gekennzeichnet. |
| 4.2 | `hoehere_aufwendungen_nie_besser`, `mehr_einkommen_nie_schlechter`, `besserer_monat_nie_schlechter` (Folgerung aus Ra 2017/01/0127) und `kbg_schadet_nie` als „ausgewiesen“ markiert. |
| 4.3 | Antwort von `frage_unterhalt_vater` sagt, dass die Grenze mit dem Unterhaltsgrundbetrag noch höher liegt; der Richtsatz ist nur die schwächere, bewiesene Aussage. |
| 4.4 | Antwort von `frage_kinderbetreuungsgeld` nennt die Annahme, dass das Kinderbetreuungsgeld nicht als Einkunft gerechnet wird. |
| 4.5 | Datumsangaben zur früheren Fassung des Falls aus `Faelle/Einbuergerung.lean` entfernt; Zeile in `CORRECTIONS.md`. |
| 4.6 | Nicht umbenannt: `lebensunterhalt` ist eine bestehende Definition des Falls; ihr Docstring sagt, dass die Offen-Ausgänge mit diesen Eingaben unerreichbar sind. Ein Umbenennen gehört zum Abbau der Altlasten, nicht in diesen Beitrag. |
