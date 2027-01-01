# Review vor dem PR: Weingesetz-Formularverordnung und Kontrollverordnung (1. 1. 2027)

Geprüft gegen die RIS-Gesamtfassungen (`20007648`, `20006757`); Antworten und Grenzfälle wurden vor dem Lesen der Rümpfe und Antworten
notiert. Kürzel: F = `AustrianLawLean/WeinGFormularV/Formblaetter.lean`, K = `AustrianLawLean/WeinGKontrollV/Kontrolle.lean`,
Fr = `AustrianLawLean/Fragen/WeinVerordnungen.lean`. Klassen nach dem Skill `semantische-pruefung`.

## Klasse 1 (verdrehte Ungleichungen, Rundungsrichtung)

Keine.

## Klasse 2 (sachlicher Widerspruch, nicht gekennzeichnete Lesart)

1. Fr `frage_stammdaten_zu_spaet`, F `stammdatenAusgang`. Die Frage lautet nur „noch kein Stammdatenerhebungsblatt bei der Gemeinde
   abgegeben“, die Antwort „Ja, das ist zu spät“. § 9 letzter Satz: Das Blatt „kann auch im Wege der Weindatenbank … übermittelt werden“. Wer
   es so am 14. Dezember übermittelt hat, ist nicht zu spät. Nach § 29 Abs 1 Satz 3 WeinG 2009 (wiedergegeben in `WeinG/Meldungen.lean`) ist
   die Abgabe bei der Gemeinde sogar nur der Ausweichweg. Außerdem trifft § 9 nur Betriebe im Anwendungsbereich; „Ihr Betrieb“ sagt das nicht.
   Vorschlag: „Ihr Weinbaubetrieb hat das Blatt bis 16. Dezember 2027 weder bei der Gemeinde abgegeben noch über die Weindatenbank
   übermittelt“; im Docstring „Abgabe oder Übermittlung“ und den Hinweis auf § 29 Abs 1 WeinG 2009.
2. F Befunde (erster Punkt), Fr `frage_export_begleitpapier`. § 4 Abs 7: „Bei Änderung der Eigentumsverhältnisse ist unabhängig von einem
   tatsächlichen Transport ebenfalls eine Transportbescheinigung auszustellen.“ Der Befund „Eine Transportbescheinigung braucht es nur, wenn die
   Beförderung im Inland beginnt und endet“ ist damit falsch, und die Antwort „Nein“ zur Lieferung nach Deutschland ist bei einem Verkauf
   (Eigentumsübergang) nicht gedeckt. Vorschlag: Frage um „das Eigentum wechselt dabei nicht (Lieferung in das eigene Lager)“ ergänzen; Befund
   und Satzdocstring auf „nach § 2 Abs 1“ einschränken und § 4 Abs 7 daneben nennen; im Grund zu `@nicht-modelliert 20007648/p4/abs7` sagen,
   dass `begleitdokument` diese zusätzliche Pflicht nicht ausgibt.
3. F Kopf, `begleitdokument`, Fr `frage_sechzig_liter_kein_begleitpapier` (Unionsrecht fehlt). Die Verordnung (EG) Nr. 436/2009 ist durch
   Art. 55 der Delegierten Verordnung (EU) 2018/273 aufgehoben (CELLAR `32018R0273`). Deren Art. 9 regelt die Ausnahmen vom Begleitdokument
   neu: Nach Abs 1 lit. a braucht die Fahrt vom Weinberg zur Weinbereitungsanlage ohne Eigentümerwechsel bis 70 Straßenkilometer gar kein
   Begleitdokument; das ist der Beispielfall der ersten Frage, deren Antwort „genügt ein Geschäftspapier“ sagt. Art. 10 nennt die anerkannten
   Begleitdokumente. Das Modul führt Art. 25 lit. b als geltende Ausnahme und erwähnt die Aufhebung nirgends. Vorschlag: Abschnitt
   `## Spannungen` (Art: Unionsrecht) oder mindestens eine Zeile im Kopf und unter „Nicht modelliert“; in der Antwort „nach der
   Formularverordnung; das Unionsrecht ist nicht modelliert“. In K ebenso kurz nennen, dass die zitierten Verordnungen (EG) Nr. 607/2009
   (aufgehoben durch Art. 60 der VO (EU) 2019/33) und die Änderungen zur VO (EG) Nr. 1234/2007 (aufgehoben durch die VO (EU) Nr. 1308/2013)
   überholt sind.
4. F `weitergabeKopieAusgang`, `weitergabeKopieFrist`. § 4 Abs 2: „jährlich zum 31. Juli eine Kopie dieser Unterlagen zu übermitteln“. „Zum“
   kann der Stichtag der Unterlagen sein: § 6 gebraucht „zum 31. Juli“ für den Stichtag der Bestandsmeldung, deren Frist nach § 29 Abs 2
   WeinG 2009 erst am 15. August endet. Das Modell gibt ohne Lesart im Kopf sicher `verspaetet` aus. Auch die Voraussetzung (Weitergabe durch
   andere als die Ausgabebetriebe nach Abs 1) ist weder Eingabe noch im Docstring genannt. Vorschlag: nach dem 31. Juli `offen`, oder beide
   Lesarten im Kopf nennen und den Docstring um den Personenkreis ergänzen.

## Klasse 3 (überzogen, nicht mitmodelliert)

5. Fr `frage_sechzig_liter_kein_begleitpapier`: „Nein, wenn keine Ausnahme nach Art. 25 lit. b … vorliegt.“ Die Ausnahme befreit nach § 2
   Abs 2 vom Geschäftspapier; ein Begleitpapier verlangt sie nie. Vorschlag: „Nein. Das Begleitpapier verlangt § 2 Abs 1 erst bei Behältnissen
   über 60 Litern.“, die Ausnahme beim Geschäftspapier nennen.
6. F `@nicht-modelliert 20007648/p5`, `p6` und „Nicht modelliert“: „Frist in § 29 Weingesetz 2009, siehe `WeinG.Meldungen`“ trägt nur die
   Frist. § 5 Satz 2 (Leermeldung ohne Ernte), § 6 Satz 2 (Leermeldung der Vollablieferer) und § 6 Satz 3 (keine gesonderte Bestandsmeldung
   bei Mitteilung am Stammdatenerhebungsblatt) sind eigene Regeln, die `WeinG.Meldungen` nicht enthält. Vorschlag: als nicht modelliert mit
   diesem Inhalt nennen.
7. F `traubenDatenblattEnde`, `@key 20007648/p3`. Die Voraussetzungen des § 3 (Transport durch den Traubenerzeuger oder auf seine Rechnung
   durch einen Dritten, der nicht Empfänger ist; ab dem eigenen Weingarten; Anlage in der gleichen Weinbauzone) sind weder Eingabe noch als
   nicht modelliert genannt; dass das Datenblatt die Transportbescheinigung ersetzen kann, kennt `begleitdokument` nicht. Vorschlag: beides in
   Docstring und „Nicht modelliert“.
8. F Kopf, „Datenblatt (§ 3)“: Die Verschiebung sei „`offen`“. Es gibt aber keinen Ausgang für § 3, nur einen Endtag. Unter
   „Geltungsbeginn“ steht außerdem, die Funktionen mit Datum gäben davor `none` bzw. `offen` aus; `traubenDatenblattEnde`, `wochenfristEnde`,
   `vorlaufEingehalten` und `aufbewahrungStehtNichtEntgegen` tun das nicht. Vorschlag: Ausgang für § 3 über `fristAusgang` ergänzen oder den
   Satz streichen; den Geltungssatz auf die `…Ausgang`-Funktionen und `aufbewahrungAm` einschränken.

## Klasse 4 (kleinere Unschärfen)

9. F Befunde, K Befunde: `weingformularv_aufbewahrung_vor_jahrestag_nein`, `…_nach_jahrestag_ja`, `geschaeftspapier_bis_60_liter` und
   `brennwert_praedikat_ohne_formel` entfalten nur die Definition, stehen aber als Beleg eines Befunds. Vorschlag: im Docstring „ausgewiesen“.
10. Fr, beide Brennwertfragen und Beispiel in K: 10 g/l vorhandener Alkohol (rund 1,3 % vol) ist kein Qualitäts- oder Prädikatswein.
    Vorschlag: 100 g/l; Ergebnis 73,9944 kcal je 100 ml (`some (92493 / 1250)`).
11. K `einspruchAusgang`: `einspruchAusgang ⟨2020,3,1⟩ ⟨2027,1,1⟩` ist `offen`, obwohl auch eine Hemmung oder Unterbrechung 2020 das Ende
    nicht ins Jahr 2027 trägt. Ein Eingang vor dem Erscheinen (`⟨2027,3,1⟩ ⟨2027,2,1⟩`) ist `rechtzeitig`, obwohl der Text „ab dem
    Erscheinungsdatum“ sagt. Vorschlag: den COVID-Zweig nach oben begrenzen, Eingang vor Erscheinen `offen`.
12. K „Rechtsprechung“: „Der Reader hat das Stammgesetz abgefragt (WeinG 1985 und WeinG 1961, INDEX …)“. Die Verordnung beruht auf dem
    Weingesetz 2009, und „Reader“ und „INDEX“ versteht im Repository niemand. Eine Nachfrage `judikatur "WeinG 2009" --gericht Vwgh` ergibt
    sechs Treffer in den Rechtssätzen; die Verordnung wird in der Trefferliste nicht genannt. Auch F: „Ergebnis des Readers“ streichen.
13. `site/beitraege/befunde/APneu.md`: „Die Wochenfrist für die Kopie des Begleitpapiers endet an einem Samstag … nach dem Wortlaut nicht
    ausdrücklich auf dem nächsten Werktag“ liest sich, als ende sie immer an einem freien Tag. Vorschlag: „Fällt das Ende … auf einen Samstag,
    Sonntag oder Feiertag, sagt der Text nicht, ob es auf den nächsten Werktag rückt.“ Auch die Zeile zur Transportbescheinigung nach Nr. 2
    einschränken. F `vorlaufEingehalten`: im Docstring „nur bei Versendungen in andere Mitgliedstaaten“ ergänzen.

## Prüfblatt

Drei Einträge „no effect“ nachgelesen: § 4 Abs 7 (nicht haltbar, Nr. 2), § 6 (nicht haltbar, Nr. 6), Kontrollverordnung § 4 („kann …
umfassen“, keine eigene Rechtsfolge: haltbar). Rechtsprechung: eine Abfrage wiederholt (Nr. 12).

## Ohne Befund geprüft

- Grenzen 60/61 l und 500/499 m², Richtung von § 2 Abs 1 Z 1 und 2, Durchfuhr `nichtGeregelt`.
- Wochenfrist 2. 1. bis 9. 1. 2027, Datenblatt 1. 1. bis 11. 1. 2027, Stammdaten 15./16. 12. 2027, Einspruch 1. 5./3. 5./4. 5. 2027.
- Aufbewahrung: 31. 12. 2034 `nein`, 1. 1. 2035 `ja`.
- Brennwertformel, Faktoren, Sorten und Fassungsgrenze 16./17. 9. 2024; die Fassung davor (`NOR40117417`) nennt keinen Brennwert.
- Die Befunde 1 bis 20 des früheren Reviews sind umgesetzt; zu Nr. 7 siehe hier Nr. 8.
- Lake, Gate und Lean-Beweise wurden nicht ausgeführt.

## Erledigung

| Nr. | Was geschah |
| --- | --- |
| 1 | Frage und Docstring: Weinbaubetrieb, weder bei der Gemeinde abgegeben noch über die Weindatenbank übermittelt. |
| 2 | Frage mit „ohne dass das Eigentum wechselt“; Befund, Satzdocstring und Grund zu `p4/abs7` nennen § 4 Abs 7. |
| 3 | Aufhebung der VO (EG) 436/2009 (Art 55 VO (EU) 2018/273) und Art 9 Abs 1 lit a in CELLAR nachgelesen; Abschnitt „Unionsrecht (nicht modelliert)“ im Kopf; in der Kontrollverordnung die Aufhebungen der VO 607/2009 und 1234/2007 genannt. |
| 4 | `weitergabeKopieAusgang`: nach dem 31. Juli `offen`; beide Lesarten im Kopf, Personenkreis im Docstring. |
| 5 | Antwort neu: „Nein“, Ausnahme beim Geschäftspapier. |
| 6, 7 | Nicht Modelliertes zu §§ 3, 5 und 6 benannt; Voraussetzungen des § 3 im Docstring. |
| 8 | `traubenDatenblattAusgang` ergänzt; Satz zum Geltungsbeginn eingeschränkt. |
| 9 | Als ausgewiesen gekennzeichnet. |
| 10 | Beispiele und Fragen mit 100 g/l (73,9944 kcal je 100 ml). |
| 11 | COVID-Zweig nach oben begrenzt; Eingang vor dem Erscheinen `offen`. |
| 12 | Abschnitt „Rechtsprechung“ neu gefasst. |
| 13 | Befundzeile neu gefasst; Docstring zum Vorlauf ergänzt. |
