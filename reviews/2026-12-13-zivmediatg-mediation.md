Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen Claude-Subagenten.

# Review: Zivilrechts-Mediations-Gesetz (ZivMediatG), Eintragung, Hemmung, Pflichten, Fragen, Fall

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `AustrianLawLean/ZivMediatG/Eintragung.lean`, `Hemmung.lean`, `Pflichten.lean`,
`AustrianLawLean/Fragen/Mediation.lean`, `AustrianLawLean/Faelle/Mediationsvergleich.lean`. Gegen den Gesetzestext (RIS, Fassung 13. 12. 2026, Arbeitsdatei
`gesetz.txt`) und die VwGH-Rechtssätze (`vwgh-mediator.txt`, `vwgh-p9.txt`, `vwgh-p13.txt`). Kein RIS-Zugriff, kein Build; Beweise wurden nicht ausgeführt,
sondern gelesen und die Zahlen von Hand nachgerechnet.

## Was stimmt (Stichproben, ohne Fund)

* Zahlen und Grenzen: 28. Lebensjahr (`le (geburtstag geb 28) stichtag`, Randtage beidseitig), 400 000 Euro (`≤`), 50 Stunden (`≤`), 3 500 Euro (`≤`),
  sechs Monate, 360 Tagessätze, fünf bzw. zehn Jahre, sieben Jahre: alle richtig übernommen.
* Rechnungen: Hemmung 1. 12. 2026 bis 15. 2. 2027 = 31 + 31 + 15 = 77 Tage; 31. 3. 2027 + 77 Tage = 16. 6. 2027; 14. 12. 1998 + 28 = 14. 12. 2026;
  29. 2. 1996 + 28 = 29. 2. 2024 (Schaltjahr); Fenster 15. 6. 2030 und 15. 3. 2031 zum Ende 15. 6. 2031; 15. 2. 2027 + 7 Jahre = 15. 2. 2034;
  29. 2. 2028 + 7 Jahre = 28. 2. 2035: alles stimmt. Die Tageszählung der Hemmung deckt sich mit `ABGB.VerjaehrungHemmung` (Stundung 1. 5. bis 31. 7. = 92 Tage).
* Die Antragsfenster-Vorwärtsrechnung ist nur an Monatsenden anders als die Rückrechnung (z. B. Ende 30. 6., Antrag 31. 3.: das Modell nimmt ihn an, die
  Rückrechnung „drei Monate vor 30. 6.“ ergäbe den 30. 3.); der Kopf nennt das ausdrücklich als Lesart. Vertretbar.
* Sanktionszuordnung in `sanktion` stimmt mit § 32 Z 2 überein (§§ 15 Abs 2, 16, 17, 19, 21 verwaltungsstrafbar; § 15 Abs 1 Z 2, § 18 ohne § 31, § 20 nicht).
* Die Rechtssatz-Zitate (X01, X04, L01, L02, Ra 2020/03/0048, 2007/06/0316, X06) stehen wörtlich in den Textdateien; Auslassungen sind mit „[…]“ gekennzeichnet.
* Keine `Bool := true/false`-Voreinstellungen, keine `Wertung := .ja/.nein`; Voreinstellungen nur `.offen`. Feststehend schlägt offen ist in
  `voraussetzungen`, `streichungNachAbs1`, `gehemmtAm`, `strafbar`, `verfolgbar` richtig umgesetzt.

## Funde

Klassen nach Skill: 1 verdrehte Ungleichung/Rundung, 2 direkter sachlicher Widerspruch, 3 überzogene Behauptung oder nicht mitbewiesener Teil, 4 kleinere Unschärfe.
Klasse 1 und 2: keine Funde.

### Klasse 3

**1. `Faelle/Mediationsvergleich.lean`, `fall_mediator_vertritt` und Abschnitt „Der Mediator darf nicht vertreten“: der Beweis trägt die Antwort nicht.**
Der Satz setzt `zustimmungAlle = true` und `befugt = true` und stützt „darf nicht“ allein auf `umsetzung = false`. Im Sachverhalt steht aber das Gegenteil
bzw. nichts: Person B erklärt, die Mediation nicht fortsetzen zu wollen, ein Mediationsergebnis gibt es nicht; die Zustimmung von Person B ist nirgends
angenommen und wäre nach dem Sachverhalt eher zu verneinen. Zudem ist „zur Umsetzung des Mediationsergebnisses“ (§ 16 Abs 1 Satz 3) eine rechtliche
Einordnung, die als `Bool` (`umsetzung`) in `darfTaetigSein` steht und im Fall als Tatsache gesetzt wird („Klage gegen Person B ist keine Umsetzung“), also eine
Wertung als Bool.
*Vorschlag:* Im Fall die tragenden Gründe nennen und modellieren: (a) kein Ergebnis, also nichts umzusetzen; (b) Zustimmung aller fehlt (Person B). Den Satz mit
`zustimmungAlle := false` beweisen; `umsetzung` in `darfTaetigSein` als `Wertung` führen (`ja`: Umsetzung, `offen`: unklar), dann gibt `darfTaetigSein` ein `Wertung`
mit Kleene-`und` zurück und `waehrend_nie` bleibt gültig.

**2. `ZivMediatG/Hemmung.lean`, `Mediation.fristende`, und `Faelle/Mediationsvergleich.lean`, `fall_nicht_eingetragen`: die Hemmungswirkung ist nicht mit dem Fristende verbunden.**
`fristende` ignoriert `hemmungWirkt` (nur im Docstring: „gilt nur, wenn `hemmungWirkt = ja`“); für einen nicht eingetragenen Mediator liefert `fristende` weiter
`some (e0 + n)`. Der Fall behauptet „Ohne eingetragenen Mediator wäre sie verspätet (`fall_nicht_eingetragen`) … die Frist bliebe am 31. März 2027“, der Satz beweist
aber nur `hemmungWirkt = .nein`; „Frist bleibt“ und „Klage verspätet“ stehen in keinem Satz für diesen Fall (nur der letzte Teil von `fall_klage_rechtzeitig`
zeigt, dass der 10. 6. 2027 nach dem Ende ohne Hemmung liegt). Auch die Frage 3 zieht zwei getrennte Aussagen zusammen.
*Vorschlag:* Eine Funktion `Mediation.fristendeWirksam (m) (e0) : …` mit Ausgang `Wertung`-gerechtem Ergebnis (z. B. `Option Nat` für „bestimmbar“ plus `Wertung`
für die Wirkung, oder drei Konstruktoren `gehemmt f`, `nichtGehemmt e0`, `offenZwischen e0 f`), und darauf die Sätze für den Fall stützen
(`nicht eingetragen → Ende = e0 → Klage am 10. 6. 2027 verspätet`).

**3. `ZivMediatG/Pflichten.lean`, `sanktion`, `Sanktion.gericht`: Wertung als `Bool` gepresst, `.keine` kann wie „straflos“ wirken, Docstring zu `.gericht` ist zu eng.**
(a) `gerichtlichStrafbar : Bool` ist die Projektion von `Offenbarung.strafbar : Wertung`; bei offener Strafbarkeit muss der Aufrufer `false` angeben, und
`sanktion .verschwiegenheit false` liefert `.keine` („Keine Strafdrohung“), was bei offener Rechtfertigung falsch wäre (die Strafdrohung des § 31 besteht, nur
ob sie greift, ist offen). Die Verbindung `Offenbarung.strafbar` zu `sanktion` fehlt. (b) `Sanktion.gericht` ist als „Gerichtliche Strafe nach § 31 (Freiheitsstrafe bis
sechs Monate …)“ beschrieben, wird aber für jeden Verstoß mit `gerichtlichStrafbar = true` geliefert (etwa `.fortbildung`, `.vermittlungsverguetung`); dort ist es
irgendeine gerichtlich strafbare Handlung (§ 32 Einleitung), nicht § 31. (c) `gericht_geht_vor` ist ausgewiesen, aber ein bloßes `rfl`.
*Vorschlag:* Für `.verschwiegenheit` die Sanktion aus der `Wertung` ableiten (`Wertung.ja` gericht, `.nein` keine, `.offen` eigener Konstruktor `offen`), für die übrigen
Verstöße den Parameter `gerichtlichStrafbar` als `Wertung` (Standard `.offen`) führen; `Sanktion.gericht` umbenennen oder den Docstring auf „gerichtlich strafbare Handlung (für die
Verschwiegenheit § 31)“ ändern.

**4. `ZivMediatG/Eintragung.lean`, `fortbildungErfuellt`, `unter_fuenfzig_streichung_ja`, Befund „Feststehend schlägt offen“: Fortbildungspflicht ohne Zeitbezug.**
§ 20 verlangt 50 Stunden „innerhalb eines Zeitraums von fünf Jahren“ und den Nachweis „alle fünf Jahre“. Das Modell zählt `stunden` und `nachgewiesen` ohne Stichtag
zum Zeitraum: Ein Mediator im dritten Jahr mit 20 Stunden oder ohne Nachweis (der erst am Ende des Zeitraums fällig ist) wird mit `fortbildungErfuellt = false`
zur Streichung `ja`, und `aufrechterhaltung` `nein`. Der Befund „unter 50 Stunden Fortbildung ist die Streichung `ja`“ gilt nur, wenn der Fünfjahreszeitraum
abgelaufen ist; das steht im Kopf nur als „Fortbildungszeitraum nicht an die Eintragungsdauer gebunden“ unter „Nicht modelliert“, nicht an den Sätzen und Befunden.
*Vorschlag:* Parameter „Zeitraum abgelaufen“ (Tatsache) in `fortbildungErfuellt`/`Eingetragen` aufnehmen (vor Ablauf: weder erfüllt noch verletzt, d. h. nur `ja`
bei erreichten 50 Stunden, sonst offen), die Satzvoraussetzung `h : e.fortbildungsstunden < 50` um „Zeitraum abgelaufen“ ergänzen und im Befund nennen.

**5. `ZivMediatG/Eintragung.lean` (Befund „Ein Quellberuf ersetzt die Mediationsausbildung nicht“, `quellberuf_aendert_nichts`) und `Fragen/Mediation.lean`, `frage_notar_ohne_ausbildung`: Rechtssatz X04 überdehnt.**
X04 sagt: aus § 10 Abs 2 folge nicht, dass die Ausbildung zum Quellberuf die Mediationsausbildung „gänzlich oder weitgehend ersetzen“ könne; die zweite Aussage
(„auch ein Angehöriger eines Quellberufes seine grundlegende Ausbildung in Mediation … aufweisen muss“) stützt der VwGH ausdrücklich auf „§ 34 iVm § 29“, also auf den
Stichtagsfall des § 34 (Anträge bis 30. 12. 2004), nicht unmittelbar auf § 9. Befund („ersetzt nicht“) und Frage („braucht eine grundlegende Ausbildung in Mediation“,
„Nach dem VwGH“) lassen das Wort „gänzlich oder weitgehend“ bzw. den Bezug auf § 34 weg. Der Satz selbst ist `rfl` und zeigt nur, dass das Modell das Feld `quellberuf` nicht liest (das
Feld ist tote Eingabe); die Kenntnisse aus dem Quellberuf wirken laut Docstring in die Wertung `mediationsausbildung` hinein, was kein Satz zeigt.
*Vorschlag:* Befund und Frage wörtlich an X04 anlehnen („ersetzt sie nicht gänzlich oder weitgehend“) und den Bezug auf § 34 iVm § 29 nennen; die Verallgemeinerung auf § 9
als **Analogie** kennzeichnen. Die Frage mit „Nein, jedenfalls nicht gänzlich oder weitgehend …“ beginnen.

**6. `Fragen/Mediation.lean`, `frage_mediator_nach_mediation` und `frage_verschwiegenheit_ohne_anzeige`: Annahme „eingetragener Mediator“ fehlt, Antwort zu sicher.**
(a) Nach § 3 Abs 1 Z 2 ZivMediatG heißt „Mediator“ im ganzen Gesetz die eingetragene Mediatorin bzw. der eingetragene Mediator; §§ 16 und 18 treffen also nur ihn (und bei § 18 die
Hilfspersonen). Beide Fragen sagen nur „der Mediator“ und nennen die Annahme nicht (die Frage zur Hemmung tut es). Auch `Offenbarung.verpflichtet` erwähnt das nicht, und
der Dateikopf von `Pflichten.lean` zitiert § 3 nicht. (b) Frage 6 („Wird er bestraft, wenn ich das nicht anzeige?“, Antwort „Nein, verfolgt wird er dann nicht“) setzt „nicht anzeigen“
mit „kein Verlangen nach Abs 3“ gleich; das Verlangen ist keine Anzeige und kann später kommen, und „Nein“ gilt nur, solange der Verletzte die Verfolgung nicht verlangt.
*Vorschlag:* In beiden Fragen „eingetragener Mediator“ schreiben und § 3 Abs 1 Z 2 im Kopf von `Pflichten.lean` zitieren; Antwort 6: „Nein, solange der Verletzte die Verfolgung nicht
verlangt (§ 31 Abs 3)…“.

### Klasse 4

**7. `Fragen/Mediation.lean`, `frage_verjaehrung_gehemmt`: Antwort beginnt mit „Ja“ auf eine „Wann“-Frage; die Lesart steht nicht vorn.** Die Frage lautet „Wann verjährt die Forderung dann?“,
die Antwort beginnt mit „Ja, die Verjährung ist gehemmt“. Die Zahl (16. 6. 2027) hängt an der Lesart „Hemmung = Verschiebung um die Tage, beide Randtage mitgezählt“ und steht erst im zweiten Satz.
*Vorschlag:* Frage ändern in „Verjährt die Forderung trotz der Mediation am 31. März 2027?“ mit Antwort „Nein, … nach der Lesart des Modells erst am 16. Juni 2027 (zwei Lesarten der Randtage möglich)“, oder die Antwort
mit „Offen im Detail:“ beginnen.

**8. `Eintragung.lean`, `antragZulaessig`, `antrag_zulaessig_grenzen`: Rechtssatz L02 betrifft nur den verspäteten Antrag.** L02 spricht von einem „unzulässigen – weil verspäteten – Antrag“; der Docstring
nennt L02 auch für den „zu frühen“ Antrag. Für ihn trägt nur der Wortlaut („frühestens“). Außerdem ist `antragZulaessig := antragRechtzeitig` eine bloße Umbenennung, der Satz
`antrag_zulaessig_grenzen` wiederholt `fenster_grenzen`.
*Vorschlag:* „zu früh“ als Wortlaut, nicht als Rechtssatz kennzeichnen; die Umbenennung streichen oder `antragZulaessig` zum Träger der Rechtsfolge machen (z. B. Ergebnis „zurückzuweisen“).

**9. `Hemmung.lean`, `nicht_eingetragen_keine_hemmung`: Bezeichnung „Rechtsprechungssatz“.** Nach AGENTS.md ist ein Satz nur dann Rechtsprechungssatz, wenn er über den Wortlaut hinausgeht. Der Docstring sagt selbst „der
Wortlaut des § 22 Abs 1 trägt ihn; ausgewiesen“, und der Kopf: „geht über den Wortlaut nicht hinaus“. Dasselbe gilt für Pflichten.lean (X01 zu § 32 Z 1, dort richtig als Quelle geführt).
*Vorschlag:* „Satz (Wortlaut des § 22 Abs 1, bestätigt von VwGH 2006/06/0220, X01)“; auch im Fall „Verwendete Normen“ und in `site/befunde.md` nicht als Rechtsprechungsbefund führen.

**10. Beispielabdeckung: Klemmregel und Verlängerung.** `alter_grenze` prüft den 29. 2. nur für ein Schaltjahr-Ziel (28. Geburtstag 2024), nicht die Klemmregel für ein Nicht-Schaltjahr (z. B. geboren 29. 2. 1996 mit 27. Geburtstag im Jahr 2023:
`geburtstag` ergibt 28. 2.); `verlaengerungsEnde` hat nur ein Beispiel (ohne Klemmfall 29. 2. + 10 Jahre). Der Docstring „am 29. 2. 2024 ist das Lebensjahr vollendet, am 28. 2. nicht“ stimmt, zeigt aber den Klemmfall nicht.
*Vorschlag:* Satz mit einer Geburt am 29. 2. und Ziel in einem Nicht-Schaltjahr ergänzen (Randtage 27./28. 2./1. 3.); Alter-Lesart „mit Ablauf des Geburtstages“ als Gegenprobe kurz nennen (ein Tag Unterschied).

**11. `Eintragung.lean` Kopf „Nicht modelliert“: § 9 Abs 2 fehlt.** § 9 Abs 2 (Angabe der Räumlichkeiten im Antrag) und § 12 Abs 1 („§ 9 Abs. 1 Z 1, 3 und 4 und Abs. 2“) sind weder modelliert noch aufgeführt; die Liste nennt §§ 8, 11, 12 pauschal,
`Bewerber.eintragung` heißt aber „Entscheidung nach § 13 Abs 1“. Auch die Wirkung des § 33 Abs 4 (Eintragung erst ab 1. 5. 2004) ist belanglos, aber ungenannt.
*Vorschlag:* § 9 Abs 2 in „Nicht modelliert“ aufnehmen.

**12. `Eintragung.lean`, `Eingetragen.aufrechterhaltung`: „übrige Voraussetzungen“.** § 13 Abs 3 Satz 2 verlangt die Gewährleistung der Qualifikation durch Fortbildung **und** das Fehlen „der übrigen“ Gründe des § 14. Das Modell verwendet `streichungNachAbs1`, in dem
`voraussetzungen` auch die Qualifikation (`fachlich`) und die Vertrauenswürdigkeit enthält; die Qualifikation wird also doppelt abgefragt (einmal als `qualifikationGewaehrleistet`, einmal als Teil von `voraussetzungen`), obwohl „übrige“ sie ausnimmt. Folge: Ist
`mediationsausbildung = .nein`, aber `qualifikationGewaehrleistet = .ja`, ist die Aufrechterhaltung `nein`. Das ist im Docstring als Lesart benannt, trifft aber die Qualifikation nicht richtig.
*Vorschlag:* In `aufrechterhaltung` die Qualifikation aus dem Streichungsgrund herausnehmen (Alter, Vertrauenswürdigkeit, Versicherung, Fortbildung, Verstoß) oder im Docstring die Doppelzählung ausdrücklich nennen.

**13. Offen-Schnittstelle (AGENTS 3.2, AP 209b) nicht überall bedient.** `Eintragung.eintragung_monoton` ist vorhanden. Für `Mediation.hemmungWirkt`/`gehemmtAm`, `Offenbarung.strafbar`/`verfolgbar` und `Eingetragen.streichung`/`aufrechterhaltung` fehlt
ein `Monoton`-Satz (und, wo read-once gilt, ein `Exakt`-Satz); `streichungNachAbs1` und `strafbar` sind read-once (jede Wertung einmal), `Exakt` wäre also beweisbar.
*Vorschlag:* `Monoton`-Sätze nach dem Muster `eintragung_monoton` ergänzen; bei Berührung `Exakt` für `strafbar` und `streichungNachAbs1`.

**14. `Hemmung.lean` Befund „verlängert sie genau um die Zahl der Hemmungstage“.** `fristende_verschiebung` gilt nur bei beendeter Mediation und Beginn nicht nach `e0`; der Befund nennt die zweite Voraussetzung im Folgesatz, die erste („beendet“) nicht, und `fristende` gilt nur
bei `hemmungWirkt = ja` (siehe Fund 2). Nach der Lesart gilt außerdem derselbe Satz, auch wenn die Mediation erst nach `e0` endet (der Teil davor wird entsprechend verlängert), das nennt der Befund nicht.
*Vorschlag:* Befund um „solange sie beendet ist, die Hemmung wirkt und die Mediation innerhalb der laufenden Frist beginnt“ ergänzen.

**15. `Fragen/Mediation.lean`, `frage_nicht_eingetragen`: Antwort „unabhängig davon, ob die Mediation gehörig fortgesetzt wurde“, Satz nur für das Muster.** Der Satz beweist den Fall `gehoerigFortgesetzt = .ja`; die Allaussage steht in `nicht_eingetragen_keine_hemmung`, die die Frage nicht verwendet.
*Vorschlag:* Den allgemeinen Satz in der Frage mitbeweisen (`(m : Mediation) (h : m.eingetragenerMediator = false) : m.hemmungWirkt = .nein`).

## Ergebnis

Keine verdrehte Ungleichung, kein Rechenfehler in den Beispielen, keine stille Wertung-als-Bool-Voreinstellung in Strukturfeldern. Zu beheben vor der Freigabe: die Funde 1 bis 6 (Fall und Pflichten bzw. Fragen, die mehr behaupten, als die Sätze
beweisen), danach die Klasse-4-Punkte gesammelt.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `Pflichten.darfTaetigSein` führt `umsetzung` als `Wertung` und gibt `Wertung` zurück; der Fall (`fall_mediator_vertritt`) stützt „nein“ auf die fehlende Zustimmung von Person B (Umsetzung `nein` und `offen` geprüft), Sachverhalt angepasst. |
| 2 | Neu `Hemmung.Mediation.fristendeSicher` (Wirkung `nein`: Ende bleibt; `offen`: nicht bestimmbar) und `nicht_eingetragen_ende_bleibt`; `fall_nicht_eingetragen` beweist jetzt Ende 31. 3. 2027 und verspätete Klage. |
| 3 | `sanktion` nimmt `gerichtlichStrafbar` als `Wertung`, neuer Ausgang `Sanktion.offen`, `sanktion_offen`, `sanktion_verschwiegenheit` (verbindet `Offenbarung.strafbar`); Docstring von `gericht` berichtigt. |
| 4 | `Eingetragen.fortbildungszeitraumAbgelaufen` und `fortbildungVerletzt`; `unter_fuenfzig_streichung_ja` verlangt den Ablauf; Beispiel vor Ablauf `nein`; Befund angepasst. |
| 5 | Befund, Frage und Kopf an X04 angelehnt („gänzlich oder weitgehend“, Bezug auf § 34 iVm § 29, Übertragung auf § 9 als Analogie). |
| 6 | Fragen nennen den eingetragenen Mediator, Frage 6 neu gefasst („solange der Verletzte die Verfolgung nicht verlangt“); § 3 Abs 1 Z 2 im Kopf von `Pflichten.lean` zitiert. |
| 7 | Frage 3 als Ja/Nein-Frage („Verjährt sie trotz der Mediation schon am 31. März 2027?“, Antwort Nein mit Lesart). |
| 8 | Docstring `antragZulaessig`: „zu früh“ nach Wortlaut, „verspätet“ auch nach L02. Die Umbenennung bleibt (ausgewiesen). |
| 9 | Satz zu § 22 nicht mehr „Rechtsprechungssatz“, sondern „Wortlaut, bestätigt von X01“. |
| 10 | `klemmregel_beispiele` (29. 2. 1996, 27. Geburtstag 2023) und Klemmfall in `ende_beispiele`. |
| 11 | § 9 Abs 2 und § 33 Abs 4 unter „Nicht modelliert“. |
| 12 | Doppelte Abfrage der Qualifikation im Docstring von `aufrechterhaltung` ausdrücklich genannt (strenger als „übrige“, Lesart). |
| 13 | Nicht erledigt: `Monoton`-/`Exakt`-Sätze für Hemmung, Strafbarkeit und Streichung (Offen-Schnittstelle); steht im PR-Text als offener Punkt. |
| 14 | Befund zu `fristende_verschiebung` nennt die Voraussetzungen (Wirkung, beendet, Beginn innerhalb der Frist). |
| 15 | `frage_nicht_eingetragen` beweist die Allaussage für jede Mediation. |
