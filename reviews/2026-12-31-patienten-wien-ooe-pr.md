# Zweitprüfung: Behandlungsbeitrag Wien, Patientenvertretung Oberösterreich

Geprüft: `AustrianLawLean/WrBehandlungsbeitrag/Beitrag.lean`, `AustrianLawLean/OoPatBestellung/Verfahren.lean`,
`AustrianLawLean/OoPatEntschaedigung/Entschaedigung.lean`, `AustrianLawLean/Fragen/PatientenLaender.lean`.
Verfahren: Fragen und Randtage zuerst aus den zwischengespeicherten RIS-Texten beantwortet, dann mit dem Modell verglichen.
Kein Bau, keine RIS-Abfrage. Die Beträge, Prozentsätze und die Grenzen 28/29 und 21/20 Tage stimmen mit dem Wortlaut überein.

## Funde

### Klasse 1 (falsches Ergebnis)

**1. `frage_wien_schwelle_nein`: „in einem Wiener Krankenhaus“, 87,35 Euro, „Nein“.**
Die Frage nennt kein Krankenhaus. In Gruppe 3 (Baumgartner Höhe, Z 3) liegt die Schwelle des § 4 bei 45,20 Euro. Dort werden von
212,93 Euro **42,15 Euro abgezogen**. Auch der „volle Beitrag von 231,10 Euro“ gilt nur für die Gruppen 1 und 5. In der Frage fehlen
außerdem die allgemeine Gebührenklasse und der Wohnsitz außerhalb Wiens.
*Vorschlag:* Frage „Ich wohne nicht in Wien, bin sozialversichert und liege in der allgemeinen Gebührenklasse im Wilhelminenspital …“,
in der Antwort auf 45,20 Euro für Gruppe 3 hinweisen.

**2. `frage_ooe_ausschreibung_vier_wochen`: falsche Person.**
Die Frage lautet, die Patientenvertretung sei frei, „weil ihr Mitglied vorzeitig ausgeschieden ist“. § 1 Abs 1 Satz 2 der
Bestellungsverordnung gilt für das Ausscheiden **der Patientenvertreterin oder des Patientenvertreters**. Die Mitglieder der
Patientenvertretung (Entschädigungsverordnung, § 13 Abs 1 Oö. KAG) sind etwas anderes. Für das Ausscheiden eines Mitglieds ordnet
diese Verordnung keine Ausschreibung an; „Ja“ ist dafür falsch.
*Vorschlag:* „Die Patientenvertreterin ist vorzeitig ausgeschieden. Muss die Funktion innerhalb von vier Wochen ausgeschrieben werden?“

**3. `beitragProTag`: Ausnahme Pavillon 23 (§ 1 Abs 1 Z 3, über § 2 Z 3 auch für nicht Sozialversicherte).**
Für freiheitsbeschränkte Patienten der 8. Medizinischen Abteilung im Pavillon 23 gibt das Modell einen sicheren Betrag der Gruppe 3
aus, obwohl der Text sie ausnimmt. Der Kopf sagt, das gelte, „sofern die Eingabe nicht anders gesetzt wird“: Eine solche Eingabe gibt
es nicht.
*Vorschlag:* Pflichtfeld (Tatsache) `ausgenommenPavillon23 : Bool`; bei `g3` und `true` `.nichtGeregelt`; Kopfabsatz anpassen.

**4. `fristgerecht`: zu kurz gesetzte Frist.**
`fristgerecht ⟨2027,2,1⟩ ⟨2027,2,8⟩ ⟨2027,2,18⟩ = .nein`. Die gesetzte Frist (7 Tage) verstößt gegen § 1 Abs 3 (mindestens drei
Wochen). Was dann für eine am 17. Tag eingelangte Bewerbung gilt, sagt der Text nicht; ein sicheres „nein“ ist nicht gedeckt. Ebenso
antwortet die Funktion ohne Stichtag auch für Verfahren vor 2004 mit `ja`/`nein`, obwohl die Vorfassung nicht gelesen ist.
*Vorschlag:* `.offen`, wenn `ende` vor `verlautbarung.plusTage 21` liegt und der Eingang nach `ende`; Stichtag wie bei den anderen
Fristen.

**5. `ausschreibungNachEnthebung`, `beruehrt2020`: verschobenes Ende vor dem 22. März 2020.**
Ereignis 22. Februar 2020: Das rechnerische Ende ist Samstag, der 21. März 2020. `beruehrt2020` ist `false`, eine Ausschreibung am
15. April 2020 ergibt `.nein`. Nach den eigenen Lesarten des Moduls kann sich das Ende auf Montag, den 23. März, verschieben, und
damit in den Zeitraum der Hemmung fallen. Das Ergebnis müsste `.offen` sein. Dasselbe gilt für `fristgerecht` und
`bewerbungsfristMindestens`.
*Vorschlag:* `beruehrt2020` mit dem Ende einschließlich der sieben Tage aufrufen (für `ausschreibungNachEnthebung` und
`fristgerecht`).

### Klasse 2 (Prosa gegen Satz, fehlende Bedingung)

**6. `frage_wien_nicht_sozialversichert`: allgemeine Gebührenklasse fehlt.**
Der Satz setzt `allgemeineKlasse = true`, die Frage sagt es nicht. In der Sonderklasse gilt die Verordnung nicht.
*Vorschlag:* „in der allgemeinen Gebührenklasse“ in die Frage aufnehmen.

**7. `Ergebnis` (Wien): „Kein Fall ist ‚kostenlos‘“, aber `betrag 0`.**
`beispiel_mehrbetrag_groesser_als_beitrag` liefert `.betrag 0`. Der Text sagt nicht, was geschieht, wenn Kostenbeitrag und Mehrbetrag
den Beitrag übersteigen.
*Vorschlag:* in diesem Fall `.offen`; sonst den Satz im Docstring streichen und die Null als Lesart ausweisen.

**8. `vor_stichtag_offen_entschaedigung`: Docstring weiter als der Satz.**
„Vor dem Stichtag gibt die Funktion nie einen Betrag aus“; bewiesen ist nur der 29. Oktober 2004.
*Vorschlag:* `∀ stichtag, Datum.lt stichtag fassungStichtag = true → … = .offen`.

**9. `stellungnahmeObergrenzeEingehalten` gegen den Kopf.**
Der Kopf sagt, ein Zeitraum im Frühjahr 2020 sei „`offen`, nie `nein`“, und Fristenden blieben eine Woche offen. Diese Funktion nimmt
nur eine Zahl von Tagen und sagt bei 29 Tagen immer `.nein`, auch wenn der 28. Tag ein Sonntag ist oder der Zeitraum im April 2020
liegt.
*Vorschlag:* im Docstring und Kopf sagen, dass die Funktion nur die Länge ohne Kalender vergleicht (Annahme: keine Verschiebung,
keine Hemmung), oder Daten als Eingaben nehmen.

**10. Befund „die Frist nach § 1 Abs 1 Satz 1 gilt daneben nicht“ (`Verfahren.lean`).**
Satz 1 enthält keine Frist, und kein Satz beweist ein Verhältnis der beiden Fälle.
*Vorschlag:* den Halbsatz streichen.

**11. Befund „Vier Posten, zwei Prozentsätze für denselben Gegenstand“ (`Entschaedigung.lean`).**
Die vier Posten haben drei Prozentsätze (4, 8, 2, 4), und die Sitzung der Patientenvertretung und die der Ethikkommission sind
verschiedene Gegenstände.
*Vorschlag:* „Zwei verschiedene Sitzungen, derselbe Satz von 4 vH“ oder Befund streichen.

**12. Befund „Gleicher Betrag für mehrere Gruppen“ (`Beitrag.lean`).**
Die Gruppen 1 und 5 haben dieselben Beträge **und** dieselbe Schwelle. Die Zuordnung zwischen beiden ändert also nichts; „trägt also
den Unterschied, nicht die Höhe“ ist falsch. Belegt ist der Befund durch keinen Satz.
*Vorschlag:* streichen.

### Klasse 3

**13. Fristen von Hand (`ausschreibungNachEnthebung`, `bewerbungsfristMindestens`, `fristgerecht`).**
Die Enden werden mit `plusTage` und einem pauschalen Band von sieben Tagen gerechnet, nicht mit dem Kalender aus
`Grundlagen/Fristende.lean` (AGENTS.md, „Fristen nie von Hand rechnen“). Folge: `frage_ooe_bewerbung_nach_frist_offen` antwortet
`offen` bei einem Ende am **Montag**, 22. Februar 2027, und Eingang am Donnerstag, 25. Februar. Dort gibt es nichts zu verschieben;
die Begründung mit Wochenende und Feiertag trägt nicht. Umgekehrt ist das Ende in `beispiel_bewerbungsfrist_zu_kurz`
(21. Februar 2027) ein Sonntag, und dort antwortet das Modell trotz offener Verschiebung sicher `nein`.
*Vorschlag:* Ende zwischen rechnerischem Tag und nächstem Werktag mit den Bausteinen bestimmen; `offen` nur dazwischen.

**14. Reihenfolge von Abzug und Umsatzsteuer (`nettoSV`, `bruttoZehntel`).**
Die Lesart steht nur im Kopf; kein Satz zeigt den Unterschied zur Gegenlesart (Umsatzsteuer vom ungekürzten Betrag, dann Abzug).
*Vorschlag:* ein Beispiel `wortlaut ≠ gegenlesart` und die Lesart im Docstring von `nettoSV` nennen.

### Klasse 4

**15. Nicht abgesicherte Zahlen und Ausgänge.**
Kein Satz verwendet: die Beträge der Gruppen 3, 4, 5 (und Gruppe 2 sozialversichert), die Schwelle 45,20 Euro, einen
Kostenbeitrag größer null, die Posten `berichtJurist` und `ethik` mit Betrag, `ausschreibungNachKonstituierung` überhaupt,
`verlautbarungVollstaendig = .ja` und `linzer = false`, `voraussetzungen = .ja`/`.offen`, `fristgerecht = .ja`/`.nein`.
*Vorschlag:* Grenzpaare, etwa Gruppe 3 bei 4520 → 234223 und 4521 → 234212 Zehntel-Cent; Kostenbeitrag 1000 Cent; zwei
Tageszeitungen → `.ja`; Bewerbung am letzten Tag → `.ja`.

**16. Kopf von `Verfahren.lean`.**
* „das Ende der Bewerbungsfrist liegt höchstens 21 Tage nach der Verlautbarung nicht vor dem 21. Tag“ ist kein verständlicher Satz;
  gemeint ist: frühestens am 21. Tag nach der Verlautbarung.
* Der Absatz zum „Schlussteil nach Z 2“ und zur Markierung „zu allen Punkten davor“ passt nicht zum Text: Das Studium steht in Z 2
  selbst. Die Lesart, es könne auch Z 1 erfassen, ist überflüssig.
* Der Docstring von `beruehrt2020` sagt „vor“/„nach“, der Code rechnet einschließlich.
* § 1 Abs 4 (die Ausschreibung hat die Voraussetzungen des § 2 zu enthalten) ist weder modelliert noch unter „Nicht modelliert“
  genannt.

**17. `Beitrag.lean`, Abschnitt „Nicht modelliert“.** § 3 steht dort, ist aber gerechnet.

## Ohne Befund

Als wirkungslos geprüft: Wien § 5 (Neuausfertigung der Zahlungsaufforderung), Oö. Bestellung § 5 (kein Rechtsanspruch, formlose
Mitteilung) und § 7, Oö. Entschädigung § 2 (Inkrafttreten). Keiner ändert ein gerechnetes Ergebnis.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Frage nennt Spital der Gruppe 1, Klasse, Wohnsitz; Schwelle 45,20 erwähnt. |
| 2 | Frage auf die Patientenvertreterin umgestellt. |
| 3 | Pflichtfeld `ausgenommenPavillon23`; sozialversichert `nichtGeregelt`, § 2 `offen`. |
| 4 | Zu kurz gesetzte Frist nach ihrem Ende `offen`; `fristgerecht` hat einen Stichtag. |
| 5 | `beruehrt2020` erhält das verschobene Ende; Satz `beispiel_ende_vor_hemmung_offen`. |
| 6 | Gebührenklasse in der Frage. |
| 7 | Übersteigen die Abzüge den Beitrag: `offen`. |
| 8 | Satz für jeden Stichtag vor der Fassung. |
| 9 | Obergrenze rechnet mit Daten und Kalender. |
| 10 | Halbsatz gestrichen. |
| 11 | Befund gestrichen. |
| 12 | Befund gestrichen. |
| 13 | Enden mit `Grundlagen.Fristende`; `offen` nur zwischen rechnerischem und verschobenem Ende. |
| 14 | Satz `reihenfolge_umsatzsteuer`, Lesart im Docstring. |
| 15 | Grenzpaare und fehlende Ausgänge ergänzt. |
| 16 | Kopf berichtigt, § 1 Abs 4 unter „Nicht modelliert“. |
| 17 | § 3 aus „Nicht modelliert“ entfernt. |
