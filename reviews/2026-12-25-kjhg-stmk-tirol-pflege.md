# Semantisches Review vom 25. Dezember 2026: Kinder- und Jugendhilfe Steiermark und Tirol (Pflege, Einrichtungen, Auskunft, Strafen)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/StKJHG/Pflege.lean`, `Auskunft.lean`, `Strafen.lean`, `AustrianLawLean/TKJHG/Pflege.lean`, `Auskunft.lean`,
`Einrichtungen.lean`, `Strafen.lean`, `AustrianLawLean/Fragen/PflegeverhaeltnisseStmkTirol.lean`.

## Prüfumfang

* Zuerst Gesetzestext (StKJHG 20001012, TKJHG 20000550, Fassung 25. 12. 2026), Fragen und Signaturen gelesen und Antworten und Grenztage
  notiert, dann mit dem Modell verglichen.
* Zitatprüfung der acht Dateien: ohne Fehler. Kein Bau; die Gegenbeispiele sind aus den Definitionen von Hand gerechnet.
* Rechtsprechung: Die Abfrage `StKJHG §35` (VwGH) ergibt wie angegeben 0 Treffer. VwGH Ra 2024/11/0149 L01 und der Rechtssatz zu LVwG
  Steiermark 47.31-2562/2016 sagen, was `Pflege.lean` wiedergibt. VStG § 8 im RIS nachgelesen.
* Aus der Liste „keine Wirkung“ nachgelesen: StKJHG §§ 1 bis 3, TKJHG §§ 1 bis 3, StKJHG §§ 24 bis 30, TKJHG §§ 45 bis 47. Bei den §§ 24
  bis 30 trifft die Einstufung zu, bei den drei anderen nicht (1.1 bis 1.3, 3.3).

**Funde: Klasse 1: 4, Klasse 2: 2, Klasse 3: 6, Klasse 4: 6.**

## Klasse 1: Falsche Rechtsfolge

**1.1 Steiermark: Wer mit Pflege und Erziehung betraut ist, hat kein „Pflegekind“; der Befund zur Obsorge ist falsch**
`StKJHG/Pflege.lean`, `PflegeLage`, `bewilligungNoetig`; `StKJHG/Strafen.lean`, `aufnahmeOhneBewilligung`; `TKJHG/Strafen.lean`, Abschnitt
`## Befunde` und `tkjhg_stkjhg_obsorge_unterschied`.
§ 35 Abs 1 und § 48 Abs 1 Z 7 StKJHG gelten für ein „Pflegekind“. § 3 Z 6 definiert: Kinder, „die von anderen als den Eltern oder sonst mit
Pflege und Erziehung betrauten Personen nicht nur vorübergehend gepflegt und erzogen werden“; § 3 Z 5: betraut sind Personen, „denen Pflege und
Erziehung zukommt“. Wem das Gericht die Obsorge in Pflege und Erziehung übertragen hat, braucht also auch in der Steiermark keine Bewilligung
und begeht keine Übertretung (vgl. auch den Rechtssatz LVwG 47.31-2562/2016: mit dem Übergang von Pflege und Erziehung ist die Person
„vormalige Pflegeperson“). Der Befund „Das Steiermärkische Gesetz nennt diese Ausnahme nicht“ und der Satz, der dort `.ja` beweist, sagen das
Gegenteil des Gesetzes.
Vorschlag: Eingabe „Eltern oder sonst mit Pflege und Erziehung betraut“ mit `.nein`; Befund und Satz streichen oder durch „in beiden Ländern
keine Bewilligung“ ersetzen (Tirol zusätzlich ausdrücklich in § 31 Abs 1 Satz 2).

**1.2 Nahe Angehörige: Bewilligungspflicht und Strafe, wo das Gesetz kein Pflegekind kennt**
`StKJHG/Pflege.lean`, `bewilligungNoetig`; `TKJHG/Pflege.lean`, `bewilligungNoetig`, `aufsichtPflicht`; beide `aufnahmeOhneBewilligung`.
§ 3 Z 6 Satz 2 StKJHG und § 2 Abs 10 Satz 2 TKJHG: Kinder, die von nahen Angehörigen (bis zum dritten Grad, Partner eines Elternteils)
gepflegt werden, sind nur im Rahmen der vollen Erziehung Pflegekinder. Die Großmutter, die ihr 8-jähriges Enkelkind dauerhaft aufzieht,
braucht keine Bewilligung und ist nicht strafbar; das Modell antwortet `.ja` und `.ja`. Weder Eingabe noch „Nicht modelliert“ erwähnt das.
Vorschlag: Eingabe `naheAngehoerige` (ohne volle Erziehung: `.nein`), Grenzfälle dazu, Antwort in `frage_stmk_bewilligung` ergänzen. In Tirol
die Spannung nennen, dass § 31 Abs 2 Satz 3 trotzdem vom Absehen von der Ausbildung bei nahen Angehörigen spricht (nicht selbst auflösen).

**1.3 Tirol: Bewilligung auch bei vorübergehender Betreuung und im öffentlichen Pflegeverhältnis**
`TKJHG/Pflege.lean`, `bewilligungNoetig`, `tkjhg_obsorge_keine_bewilligung`; `TKJHG/Strafen.lean`, `aufnahmeOhneBewilligung`.
§ 31 Abs 1 betrifft nur das private Pflegeverhältnis eines „Pflegekindes“; Pflegekind ist nach § 2 Abs 10 nur, wer „nicht nur vorübergehend“
von anderen als Eltern, Adoptiveltern oder Obsorgebetrauten gepflegt wird; öffentliche Pflegeverhältnisse (§ 23 Abs 1) brauchen diese
Bewilligung nicht. Die Funktion fragt nur Alter und gerichtliche Obsorge: Ein Wochenende bei Nachbarn, die Eltern selbst und die
Pflegeperson in voller Erziehung erhalten `.ja` und damit die Übertretung nach lit c.
Vorschlag: wie in der Steiermark eine Lage mit `dauerhaft : Wertung`, „öffentlich (Erziehungshilfe)“, „Eltern oder obsorgebetraut“, „nahe
Angehörige“.

**1.4 § 12 Abs 4 TKJHG: zweiter Versagungsgrund fehlt**
`TKJHG/Einrichtungen.lean`, `bewilligungPrivat` (Docstring „§ 12 Abs 1 und 4“).
Die Bewilligung ist auch zu versagen, wenn „die Einrichtung sonst kinder- und jugendhilferechtlichen Vorschriften widerspricht“. Sind lit a bis d
erfüllt und widerspricht die Einrichtung solchen Vorschriften (etwa der Verordnung nach Abs 6), antwortet das Modell `.ja`.
Vorschlag: Feld `widersprichtVorschriften : Wertung` (Ergebnis `und … (nicht …)`), mit Beispiel.

## Klasse 2: Behauptung weiter als der Text oder irreführend

**2.1 § 48 Abs 1 Z 7 StKJHG bei Übernahme aus Kindeswohlgründen und verspätetem Antrag**
`StKJHG/Strafen.lean`, `aufnahmeOhneBewilligung`.
Erfordert das Kindeswohl die Übernahme, war die Aufnahme nach § 35 Abs 5 Satz 1 erlaubt. Ein Antrag am vierten Tag verletzt Satz 2; dass
dadurch das „Aufnehmen ohne die erforderliche Bewilligung“ nachträglich strafbar wird, sagt weder § 35 noch § 48. Das Modell antwortet `.ja`;
die Lesart im Kopf nennt nur den rechtzeitigen Fall.
Vorschlag: bei `kindeswohlErfordert = .ja` und verspätetem Antrag `.offen`, oder die Lesart ausdrücklich nennen und die Gegenlesart zeigen.

**2.2 Falsche Fundstelle für die Strafe des Versuchs**
`TKJHG/Strafen.lean`, `## Lesarten`, „Versuch“.
„die Drohung ist dieselbe (VStG § 8 Abs 2)“: § 8 Abs 2 VStG regelt den Rücktritt. Dass der Versuch der Strafe der Vorschrift unterliegt, steht in
§ 8 Abs 1, und zwar nur bei Vorsatz.
Vorschlag: „§ 8 Abs 1“ zitieren; Vorsatz und Rücktritt (Abs 2) auch in `frage_tirol_versuch` nennen. Deren Satz belegt nur die Drohung für die
Tat, `strafe` kennt keinen Versuch.

## Klasse 3: Unvollständig oder ungenau

**3.1 `vorlaeufigZulaessig` lässt bei § 22c die Räume fallen**
`TKJHG/Einrichtungen.lean`. Die Einschränkung „im Fall einer stationären Betreuung“ steht nur in § 12a Abs 1. § 22c Abs 1 verlangt immer, dass
„insbesondere die für die Unterbringung der Minderjährigen vorgesehenen Räume hierfür geeignet sind“. Mit `stationaer = false` werden
ungeeignete Räume übergangen. Vorschlag: zwei Funktionen oder Parameter „§ 12a oder § 22c“.

**3.2 `pauschalen` ohne die Ausnahmen nach § 34 Abs 3 Z 3 StKJHG**
`StKJHG/Pflege.lean`. Für Kurzzeit- und familienpädagogische Pflegepersonen (§ 3 Z 7 lit a bis c) kann die Verordnung „Ausnahmen von einzelnen
Leistungen“ festlegen; das Modell gibt beiden immer beide Pauschalen. Vorschlag: unter „Nicht modelliert“ und im Docstring nennen.

**3.3 Aufbewahrung in Tirol: § 45 Abs 8 und das Ende der Akte fehlen**
`TKJHG/Auskunft.lean`, `Fragen`, `frage_tirol_akte`. § 45 Abs 8 TKJHG enthält eigene Aufbewahrungsfristen für die Daten (50 bzw. 10 Jahre ab
18, Archivwürdigkeit) und steht weder im Modul noch unter „Nicht modelliert“. Die Antwort an die 40-jährige Person sollte sagen, dass bei
bloßer Unterstützung der Erziehung nur bis zum 28. Geburtstag aufzubewahren war; die Akte muss es nicht mehr geben.

**3.4 Fristenunterbrechung 2020: Ende wird erst durch die Verschiebung in den Zeitraum gerückt**
`StKJHG/Pflege.lean`, `antragRechtzeitig`. Aufnahme 18. 3. 2020: rechnerisches Ende Samstag 21. 3., also vor dem Fenster; verschoben auf Montag
23. 3. und damit im Zeitraum der Unterbrechung. Ein Antrag am 4. 5. 2020 erhält `.nein` statt `.offen`. Vorschlag: das Fenster am verschobenen
Ende prüfen (Beispiel dazu).

**3.5 `frage_stmk_strafe` antwortet ohne die Kindeswohlausnahme**
„Ja, es droht eine Geldstrafe“ gilt nach der eigenen Lesart nicht sicher, wenn das Kindeswohl die Übernahme erfordert (§ 35 Abs 5), und gar
nicht bei Kindern naher Angehöriger (1.2). Vorschlag: beide Einschränkungen in die Antwort.

**3.6 Module noch nicht eingebunden**
Die neuen Module stehen nicht in `AustrianLawLean.lean` und `site/module.md`, und `stand/` hat keine Einträge dazu. Vorschlag: Erzeuger und
Stand-Einträge nach `AGENTS.md` 3d, dann das ganze Gate.

## Klasse 4: Prosa

* `StKJHG/Pflege.lean`, `widerrufPflicht`: Der Docstring nennt „§ 35 Abs 3“; der Widerruf steht nur in Abs 6.
* `StKJHG/Pflege.lean`, Lesart „Frühjahr 2020“: Sie spricht vom Fristende im Zeitraum, der Code auch von Fristen, die darüber hinaus enden.
* `TKJHG/Einrichtungen.lean`, `## Rechtsprechung`: Der erste Satz ist unverständlich; schreiben, ob gesucht wurde.
* `TKJHG/Einrichtungen.lean`, `## Befunde`: Rechtsnachfolger und „kein Antrag nötig“ zeigt `erloschen` nicht. `anzeigeRechtzeitig` gibt für
  Anzeigen vor 2000 `.offen`, ohne das zu nennen.
* `StKJHG/Strafen.lean`, `## Befunde`: `stkjhg_hoechststrafe` beweist nur die Schranken, nicht, welcher Tatbestand oben und welche unten liegt.
* `TKJHG/Auskunft.lean`, Befund zur Aufbewahrung: dazusagen, dass die Gefährdungsabklärung dem Träger vorbehalten ist (§ 4 Abs 2); dass Abs 6 sie
  nicht nennt, ist deshalb keine Lücke.

## Ohne Befund

Grenztage des 14., 10. und 18. Geburtstags, Dreitagesfrist außerhalb 2020, vier Wochen zurückgerechnet, zwei Jahre Nichtbetrieb, 30 und 10/50
Jahre Aufbewahrung, Strafrahmen beider Länder, § 34 Abs 4 StKJHG (gutgläubiger Verbrauch).

## Erledigung

Alle Funde wurden gegen den Wortlaut geprüft und behoben.

| Fund | Was getan wurde |
|---|---|
| 1.1 | `StKJHG/Pflege`: Eingabe `elternOderBetraut`, neue Funktion `pflegekind` (§ 3 Z 6). Der Befund zur Obsorge nur in Tirol und sein Satz sind gestrichen. |
| 1.2 | Eingabe `naheAngehoerige` in beiden Ländern (§ 3 Z 6 StKJHG, § 2 Abs 10 TKJHG), mit Beispielen; Wortlautfrage zu § 31 Abs 2 Satz 3 TKJHG im Kopf; Frage ergänzt. Neuer Satz `tkjhg_stkjhg_angehoerige_keine_uebertretung`. |
| 1.3 | `TKJHG/Pflege`: Struktur `PflegeLage` (dauerhaft, volle Erziehung, Eltern oder obsorgebetraut, nahe Angehörige, übertragene Obsorge); `aufsichtPflicht` und lit c nutzen sie. |
| 1.4 | `bewilligungPrivat` hat die Eingabe `widersprichtSonst` (§ 12 Abs 4). |
| 2.1 | `aufnahmeOhneBewilligung` (Steiermark) gibt bei Kindeswohlgrund `offen`, unabhängig vom Antragstag; Lesart ergänzt. |
| 2.2 | Lesart zum Versuch zitiert § 8 Abs 1 und 2 VStG richtig; Frage nennt Vorsatz und Rücktritt. |
| 3.1 | `vorlaeufigPrivat` (§ 12a) und `vorlaeufigSozialpaedagogisch` (§ 22c) getrennt. |
| 3.2 | `pauschalen` hat die Eingabe `besondereForm` (§ 34 Abs 3 Z 3): `none`. |
| 3.3 | § 45 Abs 8 TKJHG unter Nicht modelliert; Antwort zur Akte nennt die Aufbewahrungsfristen. |
| 3.4 | Das COVID-Fenster wird am verschobenen Fristende geprüft. |
| 3.5 | Antwort zur Strafe nennt Pflegekind-Begriff und Kindeswohl. |
| 3.6 | Einbindung im Integrationsschritt. |
| 4 | Docstrings, Lesarten, Befunde und Kopftexte berichtigt. |
