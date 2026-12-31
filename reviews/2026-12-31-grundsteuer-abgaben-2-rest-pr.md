# Review: Jagdrechtsabgabe Salzburg, Kanalgesetz Steiermark, Abgabengesetz Vorarlberg (§§ 10 bis 12)

Semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, in zwei Schritten: zuerst Gesetzestext, Fragen und
Signaturen, dann die Rümpfe. Geprüft gegen die gespeicherten Gesamtfassungen und Trefferseiten, ohne neue RIS-Abfrage, ohne Build
(Ergebnisse sind am Code abgelesen). Klassen: 1 falsches Ergebnis, 2 Aussage, Docstring oder Frage sagt mehr oder anderes als
Gesetz oder Satz, 3 und 4 kleinere Punkte.

## Klasse 1

### 1. Regenwasser-Ausnahme auch außerhalb des Anschlussverpflichtungsbereichs
`AustrianLawLean/StmkKanalG/Anschluss.lean`, `regenwasserPflicht`.
§ 4 Abs 5: „Ausnahmen von der Verpflichtung nach Abs. 1 …“, Satz 2 „Gleiches gilt für Regenwässer …“. Der Modulkopf sagt selbst,
dass Abs 5 nicht für die Pflicht nach Abs 3 gilt, und `anschlussPflicht` hält das ein. `regenwasserPflicht` wendet `regenAusnahme`
aber immer an. Beispiel: 250 m, kein Bauland, Mehraufwand der Gemeinde und Bestandteil, Regenkanal, `regenAusnahme = .ja` ergibt
`.nein`; nach der Lesart des Moduls ist es `.ja`.
**Vorschlag:** `regenAusnahme` nur im Bereich `innen` anwenden, dazu ein Beispiel.

## Klasse 2

### 2. Ausnahme wegen eigener Schmutzwasserentsorgung hebt still auch die Regenwasserpflicht auf
Dieselbe Datei, `anschlussPflicht`, `regenwasserPflicht`, Parameter `ausnahme`.
§ 4 Abs 5 Satz 1 nennt unter anderem „Bauten mit einer … entsprechenden Schmutzwasserentsorgung“, Satz 2 gibt für Regenwässer
eigene Voraussetzungen (Versickerung, Betriebsmittel). `ausnahme = .ja` liefert `.nein` auch für das Regenwasser, gleich welcher
der drei Fälle vorliegt. Ob die Schmutzwasser-Ausnahme das Regenwasser erfasst, ist eine offene Lesart (Satz 1 verlangt zwar
schadlose Entsorgung „der Abwässer nach § 1 Abs. 1“, Satz 2 spricht aber dafür, dass Regenwasser gesondert zu prüfen ist).
**Vorschlag:** Den Fall der Schmutzwasserentsorgung als eigene Eingabe führen und für die Regenwasserpflicht dann `.offen` geben,
oder die Lesart im Kopf und im Docstring nennen.

### 3. VwGH Ra 2015/06/0118 ist im Kopf falsch wiedergegeben
`StmkKanalG/Anschluss.lean`, Abschnitt Rechtsprechung: ‚Die Frage, wie die kürzeste Entfernung zu messen ist, wurde nicht
entschieden‘. Die gespeicherte Seite sagt (Rz 6), dass es nach dem klaren Wortlaut des § 4 »auf die Entfernung zum Bauwerk und
nicht zu einem Hausanschluss ankommt« (Gebäudeaußenkante). Offen blieb nur, ob Luftlinie oder tatsächliche Anschlusslänge.
**Vorschlag:** Satz so fassen und den ersten Teil auch in den Docstring von `abstandCm` übernehmen.

### 4. Frist der Jagdrechtsabgabe: AVG statt BAO, Kopf widerspricht sich
`SbgJagdrAbgG/Abgabe.lean`, Annahmen, `zahlungRechtzeitig`, `erklaerungRechtzeitig`.
Erster Annahmen-Punkt: ‚Die Verschiebung … nach § 33 Abs 2 AVG ist die gewählte Lesart‘; letzter Punkt: beide Lesarten, dazwischen
`offen`. Für eine Landesabgabe gilt nicht das AVG, sondern die BAO. § 108 Abs 3 BAO: „Fällt das Ende einer Frist auf einen Samstag,
Sonntag, … so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“
**Vorschlag:** Mindestens `rechtzeitigMitOderOhneVerschiebungBao` verwenden und den ersten Punkt streichen. Zu entscheiden ist, ob
17. Juli 2028 dann nicht schlicht `ja` ist; bleibt es `offen`, soll die Antwort zu `frage_sbg_jagd_frist_wochenende` § 108 Abs 3 BAO
nennen (heute nur: das Gesetz sagt es nicht). Am Ergebnis der Beispiele ändert der Austausch allein nichts.

### 5. Hinterziehung: Täterkreis und Vorteil fehlen als Eingabe
`VbgAbgG/Strafen.lean`, `hinterziehungVerstoss`, `fahrlaessigVerstoss`.
§ 10 Abs 1: „die als abgabepflichtige Person oder bei Wahrnehmung der Angelegenheiten für eine abgabepflichtige Person zu ihrem
oder einer anderen Person Vorteil vorsätzlich …“ (§ 11 Abs 1 ebenso). Unter ‚Nicht modelliert‘ steht ‚Tatsache der Eingabe‘, eine
solche Eingabe gibt es nicht. `hinterziehungVerstoss .ja true true` ist `.ja`, auch ohne Vorteil und außerhalb des Täterkreises.
**Vorschlag:** Zwei Pflichtparameter (Täterkreis, zum Vorteil) oder die Voraussetzungen im Kopf und Docstring ausdrücklich als
angenommen bezeichnen. Die Verursachung (‚dadurch‘) ebenso nennen.

### 6. Versuch: `.nein` ohne Vorbehalt
`VbgAbgG/Strafen.lean`, `hinterziehungVerstoss`, `hinterziehung_ohne_verkuerzung`.
§ 10 Abs 4: „Der Versuch ist strafbar.“ Der Docstring des Satzes sagt ‚Der Verstoß nach § 10 setzt eine Verkürzung voraus … auch
bei Vorsatz‘. Die Annahmen verweisen auf ‚Nicht modelliert‘, dort steht kein Punkt zu § 10 Abs 4.
**Vorschlag:** Docstrings auf die vollendete Hinterziehung beschränken, Punkt unter ‚Nicht modelliert‘ ergänzen. Den Satz, der nur
die Definition entfaltet, als solchen kennzeichnen.

### 7. ‚Droht mir Haft? Nein.‘
`Fragen/AbgabenKanalJagdVbg.lean`, `frage_vlbg_fahrlaessig`.
§ 11 Abs 3 sieht keine Freiheitsstrafe vor. Nach § 16 Abs 1 VStG ist aber mit jeder Geldstrafe „für den Fall ihrer
Uneinbringlichkeit eine Ersatzfreiheitsstrafe festzusetzen“ (nach Abs 2 hier höchstens zwei Wochen). Der Modulkopf klammert das
aus, die Antwort nicht.
**Vorschlag:** ‚Als Strafe ist keine Freiheitsstrafe vorgesehen. Wird die Geldstrafe nicht bezahlt, gibt es eine
Ersatzfreiheitsstrafe (§ 16 VStG).‘

### 8. Kanal-Fragen verschweigen § 4 Abs 5a
`frage_stmk_kanal_80_meter`, `frage_stmk_kanal_bauland_kosten`.
§ 4 Abs 5a: „Die Verpflichtung zum Anschluß … entfällt, wenn der Anschluß nur mit unverhältnismäßig hohen Kosten hergestellt werden
könnte“. Die Antworten sagen ‚Ja‘ und nennen nur Abs 5; die Sätze setzen beide Wertungen auf `.nein`.
**Vorschlag:** ‚Ausnahmen nach § 4 Abs 5 und unverhältnismäßig hohe Kosten (Abs 5a) sind nicht berücksichtigt.‘

## Klasse 3 und 4

9. (3) § 4 Abs 1 Satz 2 (Erstreckung auf verbundene oder eng benachbarte Bauwerke desselben Eigentümers, „wenn Schmutz- oder
   Regenwässer anfallen“) ist weder gerechnet noch unter ‚Nicht modelliert‘ genannt. **Vorschlag:** dort ergänzen.
10. (3) `kostenLaengeCm` deckelt im erschlossenen Bauland auch bei Gebäuden innerhalb von 100 m. Satz 4 sagt „In diesem Fall“;
    ob das den Fall innerhalb von 100 m (dort schon Satz 1, „auf eigene Kosten“) erfasst, ist offen. **Vorschlag:** als Lesart nennen.
11. (3) `fahrlaessigStrafbar`: § 11 Abs 2 gilt nur „in Ausübung ihres Berufes bei der Vertretung oder Beratung in Abgabensachen“.
    Der Parametername `berufsvertreter` sagt das nicht. **Vorschlag:** in den Docstring.
12. (4) `tatbestandAbs12Lita`: `andererTatbestand : Bool` kann ein offenes Ergebnis nach §§ 10, 11 nicht aufnehmen, und die
    Voraussetzung ‚als abgabepflichtige Person oder in Wahrnehmung …‘ fehlt. **Vorschlag:** im Docstring nennen.
13. (4) Kopf Vorarlberg: Der Satz zur ‚Frühjahrs-2020-Hemmung … für den Strafrahmen‘ ist unverständlich (eine Hemmung betrifft
    Fristen, keinen Strafrahmen). **Vorschlag:** streichen oder sagen, was nicht geprüft ist.
14. (4) Kopf Vorarlberg: ‚der dort zitierte § 17‘ steht nach zwei Zahlen; § 17 zitiert nur 2011/17/0217, 2013/17/0507 zitiert § 18
    (fahrlässige Verkürzung). **Vorschlag:** beide getrennt nennen.

## Geschäftszahlen in den Modulköpfen

| Zahl | Stützt die gespeicherte Seite die Aussage? |
| --- | --- |
| VwGH 2007/17/0142 | Ja (Ausnahme nach § 4 Abs 5 setzt Bescheid der Baubehörde voraus). |
| VwGH 99/17/0185 | Ja, als Verweis in 2007/17/0142; selbst nicht gelesen. |
| VwGH 2015/06/0118 | Nur zum Teil, siehe Fund 3. |
| VwGH 2011/17/0217 | Ja (Stammfassung § 17 Abs 1 bis 4, gleicher Strafrahmen). |
| VwGH 2013/17/0507 | Ja für ‚ältere Fassung‘ (§ 18 Stammfassung), siehe Fund 14. |
| VwGH 2015/17/0015 | Ja (Kriegsopferabgabe, kein Strafrahmen). |

Die Trefferzahlen (Salzburg je 0; Steiermark 80, 0, 11, 72; Vorarlberg 3, 1, 1, 0 und Normsuche 0) stimmen mit den Seiten überein.
Zur Verordnungssuche in Salzburg zeigen die Seiten nur das Gesetz und ein Begleitgesetz, keine Verordnung.

Ohne Fund: Beträge und Grenzen des § 2 Abs 2 Sbg. JagdrAbgG, 100-m-Grenze, § 2a Abs 1, Strafrahmen und Schwelle von 30 000 Euro.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: die Regenwasser-Ausnahme zählt nur im Bereich des § 4 Abs 1; Beispiel. |
| 2 | Behoben: eine Ausnahme nach Satz 1 macht die Regenwasserpflicht `offen`, nicht `nein`; Beispiel. |
| 3 | Behoben: Aussage zu VwGH 2015/06/0118 neu gefasst. |
| 4 | Behoben: seit 2010 gilt § 108 Abs 3 BAO (`bis15Juli`); Frage und Beispiele angepasst; 2005 bis 2009 zwischen den Enden `offen`. |
| 5 | Kopf berichtigt: Täterkreis und Vorteil sind vorausgesetzt; Docstring nennt das. |
| 6 | Docstrings auf die vollendete Tat beschränkt, Versuch unter „Nicht modelliert“. |
| 7 | Frage umformuliert, Ersatzfreiheitsstrafe genannt. |
| 8 | Antworten nennen § 4 Abs 5 und 5a. |
| 9, 10 | Kopf ergänzt (Abs 1 Satz 2 nicht gerechnet; Kostendeckel als Lesart). |
| 11, 13, 14 | Behoben im Text. |
| 12 | Belassen: `tatbestandAbs12Lita` nimmt feststehende Tatsachen. |

## Zweite Lesung der Sätze

Ein weiterer frischer Agent prüfte nur die Sätze und die Texte dazu (alle drei Pakete): keine leeren Annahmen. Behoben: Befundzeile
zur Jagdabgabe (Bemessung je Hektar), Docstring von `zahlungRechtzeitig`, Antwort zum Kanalanschluss außerhalb von 100 Metern,
Befundzeile und Docstring zur Registrierung im Burgenland, Kopf von `BgldHKG/Laerm.lean`; Sätze, die nur eine Definition entfalten,
sind als ausgewiesen gekennzeichnet.
