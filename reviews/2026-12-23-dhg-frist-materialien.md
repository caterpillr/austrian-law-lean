# Semantische Gegenprüfung: § 6 DHG, Materialien und vereinbarte Verlängerung (Issue #135)

Stand 23. 12. 2026. Gegenstand: Änderung an `AustrianLawLean/DHG/Fristen.lean` (Abschnitte `## Geltungsbeginn`, `## Materialien`, `## Spannungen`, Annahmen,
`Verlaengerung`, `ausgangVerlaengert` und zugehörige Sätze), `AustrianLawLean/Fragen/Dienstnehmerhaftung.lean` (zwei Fragen) und der Befundtext in
`site/befunde.md`. Geprüft gegen § 3, § 5 und § 6 DHG, Art II 1965 und 1983, die gescannten Seiten von RV 631 und AB 653 BlgNR X. GP sowie RV 1280 und
AB 1423 BlgNR XV. GP und die Rechtssätze zu §§ 5 und 6 DHG. Zuerst wurden die Fragen ohne das Modell beantwortet, dann verglichen. Keine Rechtsauskunft.

## Ergebnis

Klasse 1: keine Funde. Die wörtlichen Zitate aus den Materialien (an den Seitenbildern verglichen) und aus RS0055087, RS0034629 und RS0034575 stimmen.
`tools/zitate.py` ist grün, beide Module bauen mit `--wfail`. Die Antworten ohne Modell (Frist gilt auch für § 3 Abs 3; Verlängerung am 1. und 15. Juli
wirkt, am 16. Juli nicht; Vereinbarung am 14. Jänner und Ende 30. Juni nicht geregelt; Anerkenntnis unterbricht, nach AB 653 lit d erfasst die Frist eine
konstitutiv anerkannte Forderung nicht) stimmen mit dem Modell überein, ausgenommen F1 und F2.

## Klasse 3: überzogen oder unvollständig

**F1. Eine zweite Verlängerung innerhalb der schon verlängerten Frist gilt als verspätet.** `ausgangVerlaengert` misst „nach Ablauf“ am gesetzlichen Ende.
Beispiel: Nach der Vereinbarung vom 1. Juli (bis 30. September) wird am 1. August bis 31. Dezember verlängert, Klage am 1. September. Der Aufruf mit der
zweiten Vereinbarung liefert `some .erloschen`, obwohl die Frist am 1. August noch lief (RS0055087, AB 653 lit c: „während ihres Laufes“) und schon die
erste Vereinbarung die Klage deckt. Die Signatur kennt nur eine Vereinbarung; das steht weder im Docstring noch unter „Nicht modelliert“ (dort nur das
Zusammentreffen mit einem Anerkenntnis). Auch `verlaengerung_nach_ablauf_wirkungslos` und der Befund „eine Vereinbarung nach Fristablauf rettet nichts“
gelten nur für eine erste Vereinbarung. Vorschlag: „nur eine Vereinbarung“ in Docstring und „Nicht modelliert“ nennen und nach gesetzlichem Ablauf von
„Ablauf der gesetzlichen Frist ohne frühere Verlängerung“ sprechen, oder eine Liste von Vereinbarungen führen.

**F2. `none`, obwohl jede Lesart dasselbe ergibt.** Vereinbarung am 14. Jänner (vor Erhebbarkeit) oder „neues Ende“ 30. Juni, Klage am 1. März:
`ausgangVerlaengert` liefert `none`. Die Klage liegt aber innerhalb der gesetzlichen Frist und auch innerhalb jedes vereinbarten Endes; ob die
Vereinbarung wirkt, ändert nichts (AGENTS.md: feststehend schlägt offen). Vorschlag: `bestehtNachParagraph6`, wenn die Klage bis zum früheren der beiden
Enden erhoben ist, `erloschen`, wenn sie nach dem späteren liegt, sonst `none`; je ein Beispiel.

**F3. „Alle Ansprüche der §§ 2 bis 4“.** `frage_verguetung_entschuldbar` sagt, der Justizausschuss „wollte alle Ansprüche der §§ 2 bis 4 erfassen“; die
Annahme „Entschuldbare Fehlleistung“ nennt als Zweck „alle in den §§ 2 bis 4 geregelten Ansprüche“. Der Satz in AB 653 lit a („alle jene Ansprüche“)
bezieht sich auf die Frage, welche Paragraphen die Fassung der Regierungsvorlage erfasst (vor allem auch § 2). Derselbe Abschnitt setzt zugleich „Auf einem
minderen Grad des Versehens beruhende“ davor; die geltende Frist erfasst also gerade nicht alle Ansprüche (Vergütung nach § 3 Abs 2 bei grobem Versehen,
RV 1280 zu Z 3 und 4, und `unterliegtFrist` selbst). Die Lesart bleibt gut gestützt, aber durch die vom Ausschuss eingefügte Klammer „§ 3 Abs. 2 bis 4“.
Vorschlag für die Antwort: ‚§ 6 nennt „§ 3 Abs. 2 bis 4“; diese Klammer hat der Justizausschuss eingefügt, um die erfassten Ansprüche deutlich zu machen
(AB 653 BlgNR X. GP).‘

## Klasse 4: Kleines

**F4. Grenztage der Verlängerung sind nicht abgesichert.** Zwei Mutanten von `ausgangVerlaengert` ändern keine Beispielaussage:
`ende0 < v.vereinbartAm.toTag` zu `≤` (nur der Beweis von `verlaengerung_nach_ablauf_wirkungslos` bricht, kein `decide`) und
`v.vereinbartAm.toTag < erhebbar.toTag` zu `≤` (alles bleibt grün). Das Beispiel zum 15. Juli klagt am 1. Oktober und wäre auch bei unwirksamer
Vereinbarung `erloschen`. Vorschlag: Vereinbarung am 15. Juli mit Klage am 30. September (`bestehtNachParagraph6`) und Vereinbarung am 15. Jänner.

**F5. Docstring von `beispiel_verlaengerung`.** „Am 1. Juli vereinbart … am 1. Oktober nicht“: Der Fall mit Klage am 1. Oktober verwendet die
Vereinbarung vom 15. Juli. Zusammen mit F4 beheben.

**F6. Spannung zum Anerkenntnis.** Sie ist durch beide Zitate belegt und neutral. RS0034575 sagt aber „unterbricht entsprechend den Umständen“; dass
jedes rechtzeitige Anerkenntnis eine neue volle Sechsmonatsfrist auslöst, ist eine Lesart des Modells und sollte im Absatz „Modell“ so heißen.
`beispiel_anerkenntnis_neue_frist_endet` zeigt nur die Seite des Modells; die Aussage zum Ausschussbericht beweist er nicht (Verweis entsprechend
formulieren).

**F7. „Eine Verlängerung schadet nie“.** `verlaengerung_schadet_nie` gilt für den Anspruchsteller; dem Schuldner (bei § 2 und § 4 dem Dienstnehmer) nimmt
eine Verlängerung den Ablauf. Befund und Docstring sollten „schadet dem Anspruchsteller nie“ sagen. In `site/befunde.md` steht der Satz als Beleg hinter
„die Parteien können sie verlängern“, was er nicht beweist. Zu § 5 DHG: Er nennt nur die Rechte aus den §§ 2 bis 4, AB 653 lit c spricht allgemein von
„den Parteien“; ein Rechtssatz zur Verlängerung zulasten des Dienstnehmers fand sich unter §§ 5 und 6 nicht. Ein Halbsatz in der Annahme genügt.

## Bestand (nicht Teil dieser Änderung)

**F8 (Klasse 2). Ein Anerkenntnis vor der Erhebbarkeit verkürzt die Frist.** `ausgang` mit Erhebbarkeit 15. Jänner 2027, Anerkenntnis 1. Jänner 2027 und
Klage am 10. Juli 2027 liefert `erloschen`, obwohl die gesetzliche Frist bis 15. Juli läuft: Die neue Frist ersetzt die alte, auch wenn sie früher endet.
Vorschlag: ein Anerkenntnis vor `erhebbar` nicht berücksichtigen (oder das spätere der beiden Enden nehmen) und ein Beispiel dazu.

## Prüfblatt und Recherche

§ 1, § 5 und § 8 DHG („no effect“) nachgelesen: Die Einordnung trägt (§ 1 Geltungsbereich, § 5 nur §§ 2 bis 4, § 8 nur Inkrafttreten von § 2 Abs 4).
Wiederholt: Rechtssätze „DHG §6“ (26 Treffer, wie angegeben) und die Volltextsuche „DHG Ausschlußfrist konstitutives Anerkenntnis“ (1 Treffer,
1 Ob 542/90, zu § 95 EheG; er erwähnt Vergleichsverhandlungen und Treu und Glauben bei Ausschlussfristen, was unter „Hemmung“ als nicht modelliert
ausgewiesen ist). Zusätzlich „DHG §5“ (2 Treffer, RS0032716 und RS0055000): nichts zur Verlängerung.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| F1 | Annahme „Verlängerung“ in `DHG/Fristen.lean`: nur eine Vereinbarung modelliert, „Ablauf“ heißt Ablauf des gesetzlichen Endes; zweite Verlängerung nicht abgebildet. |
| F2 | `ausgangVerlaengert`: bei Vereinbarung vor Beginn oder früherem Ende `none` nur zwischen dem früheren und dem späteren Ende; sonst steht das Ergebnis fest. Beispiele ergänzt. |
| F3 | Annahme und Frage stützen sich auf die eingefügte Klammer und den genannten Zweck; das Gegenargument (minderer Grad) ist genannt. |
| F4 | `beispiel_verlaengerung` prüft ersten und letzten Tag des Laufes und den Tag danach. |
| F5 | Docstring von `beispiel_verlaengerung` neu. |
| F6 | Die volle neue Frist ist als Lesart genannt („entsprechend den Umständen“); der Verweis auf das Beispiel sagt nur, was es zeigt. |
| F7 | Befunde: „schadet dem Anspruchsteller nie“; § 5 DHG und Art II Abs 2 in der Annahme als offen genannt. |
| F8 | `ausgang`: Das Ende nach Anerkenntnis ist das spätere der beiden (`max`); neues `beispiel_anerkenntnis_vor_erhebbarkeit`; Zeile in `CORRECTIONS.md`. |
