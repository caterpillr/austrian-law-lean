# Review: Einforstungsrechte Steiermark und Tirol (Elementarholz, Bezüge, Verfahren)

Unabhängige semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, 31. 12. 2026. Stand: Commit `5e0bf0e85` samt der
nicht committeten Zeile in `StmkEinfG/Elementarholz.lean` (Annahme zu § 19; vor dem Push committen). Zuerst wurden die RIS-Texte
(`.ris-cache/LST…`, `LTI…`), die Fragen und die Signaturen gelesen, dann die Umsetzung. Module nicht geändert.
Pfade ohne Vorsatz liegen unter `AustrianLawLean/`.

## Klasse 1: falsche Ergebnisse

### 1. Frage 3 antwortet falsch (hoch)
`Fragen/EinforstungElementarholz.lean`, `frage_stmk_huette`. Frage: Kenntnis am 1. September 2026, „Reicht es, wenn Sie bis Ende September
melden?“, Antwort „Ja“. § 45 Abs 1: „innerhalb vier Wochen, nachdem ihm der Schadensfall bekannt geworden ist“. Die Frist endet am Dienstag,
29. September. Ende September ist der 30.; `meldungRechtzeitig .andere ⟨2026,6,3⟩ ⟨2026,9,1⟩ ⟨2026,9,30⟩ = some .nein` (nachgerechnet).
Wer der Antwort folgt, meldet einen Tag zu spät.
**Vorschlag:** „Nein. Melden Sie spätestens am 29. September“, Satz mit beiden Tagen (29.: ja, 30.: nein).

### 2. UVP: Verfahren nach § 29 ergibt „nein“ (hoch)
`StmkEinfG/Verfahren.lean`, `uvpErforderlich`. § 24a Abs 6: „Die Bestimmungen der Abs. 1 bis 5 gelten sinngemäß für die Schaffung von
Reinweide im Rahmen eines Verfahrens gemäß § 29.“ § 29 ist die Ablösung von Weiderechten, also kein Neuregulierungs- oder
Regulierungsverfahren. Die Funktion kennt nur `regulierung`; `uvpErforderlich ⟨2026,1,1⟩ false .ja .nein 250000 = some .nein` (nachgerechnet).
Docstring und `@key p24a@LST40013610/abs6` behaupten, Abs 6 sei umgesetzt.
**Vorschlag:** zweite Eingabe `verfahren29 : Wertung`; „nein“ erst, wenn beide `.nein` sind; Grenzfall als Beispiel.

### 3. Brennholz-Vorausbezug über drei Jahre ist nur „offen“ (hoch)
`StmkEinfG/Elementarholz.lean`, `brennholzVorausbezug`. § 11 Abs 1 Satz 4: „In besonders berücksichtigungswürdigen Fällen kann ein
Vorausbezug an Brennholz bis zu drei Jahren gewährt werden.“ Der Code sagt „nein“ nur bei `36 < monate ∧ besonders = .ja`. Für 48 Monate
mit `besonders = .nein` oder `.offen` kommt `offen` (nachgerechnet): Der gewöhnliche Fall wird also günstiger behandelt als der besondere.
Die Grenze steht aus den Tatsachen fest (feststehend schlägt offen).
**Vorschlag:** `36 < monate` allein gibt „nein“; ebenso `besonders = .nein` („nein“ nach Satz 4, im Docstring auf diesen Satz beschränkt),
oder die offene andere Grundlage für beide Fälle gleich begründen. Prüfblatt Abschnitt 4 entsprechend ergänzen.

## Klasse 2: Widersprüche und fehlende Voraussetzungen

### 4. Versäumte vier Wochen: Text sagt „offen“, Code sagt „nein“; Frage 2 beweist die Antwort nicht (mittel)
`Elementarholz.lean`, `## Annahmen` „Versäumte vier Wochen“: „Das Ergebnis ist dann `offen`“. `erloschen46` gibt `some .nein`; so beweist es
auch `versaeumte_vier_wochen_offen`, dessen Name und Zitat in `## Befunde` das Gegenteil nahelegen. `frage_stmk_vier_wochen` antwortet „Offen“,
der Satz beweist nur `meldungRechtzeitig = some .nein`, und `erloschen46` sagt für denselben Fall „nein“.
**Vorschlag:** Annahme berichtigen („§ 46 Abs 1: nein; die Folge des Versäumens ist nicht geregelt“), Satz umbenennen und entweder eine
Funktion für den Anspruch mit Ausgang „offen“ anlegen und in Frage 2 beweisen oder die Antwort auf „nach § 46 nicht erloschen, sonst offen“
stellen und beide Werte beweisen.

### 5. „Ordnungsgemäße Anzeige“ ohne Holzmenge (mittel)
`erloschen46`, `meldungRechtzeitig`. § 45 Abs 1 Satz 2: „Gleichzeitig ist die beanspruchte Holzmenge, wenn auch nur nach einer beiläufigen
Schätzung, anzugeben.“ § 46 Abs 1 lit a knüpft an die „ordnungsgemäße Anzeige (§ 45 Abs. 1)“. Der Tag `@nicht-modelliert …abs1/satz2`
(„keine eigene Rechtsfolge“) trifft deshalb nicht zu. Gegenbeispiel: Meldung ohne Holzmenge, dann Wiederaufbau, dann Nachreichung; das Modell
sagt mit dem ersten Meldetag „nicht erloschen“.
**Vorschlag:** `meldung` ausdrücklich als Tag der Meldung an beide **samt Holzmenge** definieren (Docstring, Annahme, Tag berichtigen) oder
eine Eingabe dafür führen.

### 6. § 11 Abs 3 ohne „ohne Verschulden des Verpflichteten“ (mittel)
`anteilBeiUnzulaenglichkeit`. Der Abzug gilt nur, wenn der Ertrag „ohne Verschulden des Verpflichteten unzureichend“ ist, und nicht bei
anderem Übereinkommen oder bei dauernder Unzulänglichkeit mit Ablösung. Nichts davon ist Eingabe; die Funktion kürzt auch bei Verschulden.
Der Docstring nennt nur Übereinkommen und Ablösung als nicht gerechnet, das Modul trägt `@key …/abs3`.
**Vorschlag:** `verschulden`, `andereVereinbarung`, `abgeloest` als Eingaben (Ergebnis `none` bzw. eigener Ausgang).

### 7. Verlustfristen werden still verschoben (mittel)
`erhebungRechtzeitig` (§ 46 Abs 1 lit b) und `nachbezugNachSperre` (§ 6 Abs 4: „bei sonstigem Verluste“) nehmen `antragsfrist`. Fällt das Ende
auf ein Wochenende, ist der spätere Werktag ein festes „ja“. Nachgerechnet: Ereignis 3. 6. 2021, Meldung 2. 1. 2023 ergibt „nicht erloschen“
(31. 12. 2022 war ein Samstag); Sperre 4. 3. 2021, Nachbezug 6. 3. 2051 ergibt „ja“ (4. 3. 2051 ist ein Samstag). Ob eine materielle
Ausschlussfrist rückt, ordnet der Text nicht an (AGENTS.md: Höchst- und Verjährungsfristen nicht still verschieben). Der Nachbezug läuft
zudem zwischen Privaten.
**Vorschlag:** beide Enden rechnen, dazwischen `offen` (wie `endeMitOderOhne`), mit Beispiel.

### 8. `@key` an Stellen, die nicht abgebildet sind (mittel)
* `verjaehrtDurchNichtausuebung`: `abs1/satz1` (keine Ersitzung) und `satz3` (Vereinigung). Die Funktion bildet nur Satz 2 ab; `## Befunde`
  sagt „auch Vereinigung beider Güter löscht es nicht“ ohne Satz dazu.
* `verjaehrtDurchNichtausuebungTir`: `p2/abs1/satz1`, `p2/abs3/satz1`, ebenso.
* `p24a/abs6` (Fund 2).
* `schadholzVorausbezug`: `@key …/abs1` deckt nach dem Schlüsselschema den ganzen Absatz, abgebildet ist nur Abs 1a.

**Vorschlag:** je eine kleine Funktion samt Satz oder `@nicht-modelliert` mit Grund.

### 9. Umweltorganisation: „ja“ ohne die Eigenschaft nach Abs 8 (mittel)
`organisationKannGeltendMachen`. § 24b Abs 10: „Eine Umweltorganisation gemäß Abs. 8 ist berechtigt …“ (Anerkennung nach § 19 Abs 6 UVP-G
2000 und Befugnis in der Steiermark). Die Funktion fragt nur Einwendung und Auflagefrist; jeder Einwender erhält `some .ja`.
**Vorschlag:** Eingabe `organisationNachAbs8 : Wertung`.

### 10. `vereinbarungBewilligt` ist die Identität (mittel)
`StmkEinfG/Bezuege.lean`. Die Funktion gibt ihre Eingabe zurück; `verzicht_ohne_bewilligung_nein` sagt „nicht bewilligt ist nicht bewilligt“,
ohne dass ein Verzicht vorkommt. Weder die Bewilligungspflicht (§ 5 Abs 1) noch VwGH Ra 2019/07/0065 L07 wird abgebildet, Frage 5 ist damit
nicht bewiesen.
**Vorschlag:** Eingabe Art der Vereinbarung (Übertragung, Löschung, Verzicht, sonstige rechtliche Veränderung) und Ergebnis „wirksam“ aus
Bewilligungspflicht und Bewilligung. Nebenbei: `schadholz_ohne_antrag_nein` wiederholt nur den Wortlaut („auf Antrag einer Partei“) und ist
nach AGENTS.md kein Rechtsprechungssatz (niedrig).

### 11. `tools/stellen.py`: neuer Fehler in einem fremden Modul (mittel)
`OoeBQAG/Anerkennung.lean:61`: „20000917/p6: § 6 gibt es mehrmals (… LOO40017910, LST40013592)“. Die Gesetzesnummer 20000917 gibt es in
Oberösterreich und in der Steiermark; der Stand-Eintrag `LST40013592` ist in diesem Paket neu (in `2281089cf` nicht vorhanden).
**Vorschlag:** Schlüssel dort mit Dokumentnummer schreiben oder `stellen.py` nach Land trennen. Vor dem Push prüfen.

## Klasse 4: kleinere Punkte

* `Verfahren.lean`, `## Befunde`: „Rodungsbescheid vom 16. November 2001“; § 68 Abs 3 meint einen an diesem Tag schon vorliegenden Bescheid
  (also auch ältere).
* `Bezuege.lean`: § 13 „seit 16. November 2011“ folgt den RIS-Metadaten (`LST40013670`); § 68 Abs 2 nennt für die Novelle LGBl 78/2001 (§ 13
  Abs 6) den 16. November **2001**. Vermutlich ein Tippfehler im RIS; als Annahme vermerken.
* `auflageAusreichend` hat keinen Stichtag, der Kopf sagt „davor `none`“.
* `vor_meldung_gebaut`: Der Docstring nennt „und wird im Folgejahr erhoben“, der Satz braucht das nicht.
* `StmkEinfG/Ablosung.lean` sagt weiter, § 11 Abs 1 Satz 4, Abs 1a und Abs 3 seien nicht modelliert.
* `geldstrafeImRahmen … 0 = some .ja`: Die Mindeststrafe nach § 13 VStG ist nicht berücksichtigt (nicht im RIS nachgelesen).
* Zu § 11 gibt es auch VwGH 2006/07/0070 X02 (besonderer Bedarf, Leistungsfähigkeit des Waldes, keine unzumutbare Belastung bei
  Vorausbezügen nach Abs 1); das Modul nennt drei Rechtssätze, führt diesen aber nicht als gelesen.

## Prüfblatt

Nachgelesen: § 44 und § 55 (keine Wirkung auf die Ergebnisse, bestätigt), § 51 (bestätigt; betrifft Übereinkommen, die hier nicht gerechnet
werden), dazu §§ 19, 25 und 29. **§ 29 ist falsch eingeordnet:** Über § 24a Abs 6 ändert er das Ergebnis von `uvpErforderlich` (Fund 2).

Rechtsprechung wiederholt (RIS, nach Norm, „EinforstungsLG Stmk 1983 §…“, VwGH): § 2 acht Rechtssätze, § 46 null, § 11 drei, wie angegeben;
§ 5 hat 26 (nicht als Zahl behauptet).

## Geprüft und in Ordnung

* Wortlautzitate: `tools/zitate.py` für die vier Module „OK“. Die »…«-Zitate aus Ra 2019/07/0065 L07, 2012/07/0127 X02 und Ro 2022/07/0012
  J02 stimmen wörtlich; die Wiedergabe von L07 (auch der Verzicht, Aufzählung demonstrativ) reicht nicht weiter als der Text.
* § 45 Abs 1: Beginn Ereignis bzw. Kenntnis, 28 Tage, 1./2. Juli 2026, Samstagsende; § 46 Abs 1: Wiederaufbau vor der Meldung, ohne Meldung
  schon wiederhergestellt, gleicher Tag offen, Folgejahr 31. 12. 2027; Frühjahr 2020 über den gemeinsamen Baustein.
* § 45 Abs 8, 9, 12 (Deckel; Lücke zwischen Gebühr und Höchstausmaß als `none`); § 17 (Grenze 20 Jahre, nie „ja“).
* § 3 Abs 2 (genau 50 Jahre noch nicht „mehr als“); § 2 Abs 2 und 3; § 4 Abs 2 Satz 3 (2000 m², höchstens „offen“); § 13 Abs 1 (ein Drittel,
  7/3 und 6/2); § 6 Abs 4 (30 Jahre) und § 8 Abs 3 (14 Tage) in der Länge; § 24a Abs 2 („mehr als 20 ha“), § 68 Abs 3; § 24a Abs 4 und
  § 24b Abs 3 (42 Tage); § 24b Abs 4 und 7; § 67 (2 200 Euro); Ersatzfreiheitsstrafe 14 Tage.
* Tirol § 2 Abs 2, 4, 5 und § 3 Abs 3 (höchstens 2000 m² mit Verbleibsklausel); Fragen 7 und 8.
* Fragen 1, 4, 6 inhaltlich richtig (Frage 6 im Rahmen des Wortlauts).

## Erledigung (1. 1. 2027)

1. Frage 3 antwortet jetzt „Nein“, spätestens am 29. September; der Satz beweist 29. und 30.
2. `uvpErforderlich` hat die Eingabe `verfahren29`; Prüfblatt und Frage 6 nachgezogen.
3. `brennholzVorausbezug`: über 36 Monate oder ohne besonderen Fall „nein“ (nach Satz 4).
4. Annahme berichtigt, Satz heißt `versaeumte_vier_wochen_kein_erloeschen`, Frage 2 beweist beide Werte.
5. Der Meldetag ist als Meldung samt Holzmenge definiert.
6. `anteilBeiUnzulaenglichkeit` hat Verschulden, anderes Übereinkommen und Ablösung als Eingaben.
7. `stmkeinfgVerlustfrist`: zwischen rechnerischem Ende und Werktag „offen“ (§ 46 Abs 1 lit b, § 6 Abs 4).
8. Ersitzung und Vereinigung haben eigene Funktionen; Schadholz trägt `abs1/satz5` (so zählt `saetze.py` Abs 1a).
9. `organisationKannGeltendMachen` verlangt die Eigenschaft nach Abs 8.
10. `vereinbarungWirksam` mit Art der Vereinbarung ersetzt die Identität; der Schadholz-Satz ist kein Rechtsprechungssatz mehr.
11. `OoeBQAG/Anerkennung.lean`: Schlüssel mit Dokumentnummer `LOO40017910` (eine Zeile in fremdem Modul).

Klasse 4: Rodungsbescheid, § 13-Datum (Annahme), Stichtag für `auflageAusreichend`, Docstring `vor_meldung_gebaut`, Mindeststrafe 7 Euro
(§ 13 VStG, `NOR40024044`), VwGH 2006/07/0070 X02 gelesen. Nicht geändert: der Kopf von `StmkEinfG/Ablosung.lean` (bestehendes Modul; seine
Liste des nicht Modellierten ist für § 11 überholt).
