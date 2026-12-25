# Semantische Prüfung: Feuerwehrgesetze Niederösterreich, Oberösterreich, Vorarlberg (Vertiefung)

Keine Rechtsauskunft. Stand: 25. Dezember 2026.

Geprüft: `NOeFwG.Mitglieder`, `NOeFwG.Pflichten`, `OoeFwG.Mitglieder`, `OoeFwG.Pflichten`, `VbgFwG.Mitglieder`,
`VbgFwG.Pflichten` und die Fragen zu diesen drei Ländern in `Fragen/FeuerwehrVertiefung.lean`. Zuerst wurden Gesetzestext und
Fragen gelesen und eigene Antworten notiert, dann der Code. Die Beispiele sind am Code abgelesen; ein Lean-Lauf war nicht nötig.

Klasse 1: falsches Rechtsergebnis. Klasse 2: irreführend. Klasse 3: klein oder Prosa. Innerhalb der Klassen nach Gewicht.

## Klasse 1

### 1.1 Getilgte Verurteilungen lösen Ausschluss und Enthebung aus

`OoeFwG.Mitglieder.ausschlussPflicht`, `enthebungGrund`; `NOeFwG.Mitglieder.ausschlussMoeglich`.

§ 1 Abs 2 Tilgungsgesetz 1972 (`NOR40270719`): „Mit der Tilgung einer Verurteilung erlöschen alle nachteiligen Folgen, die
kraft Gesetzes mit der Verurteilung verbunden sind, soweit sie nicht in dem Verlust besonderer auf Wahl, Verleihung oder
Ernennung beruhender Rechte bestehen.“

`ausschlussPflicht` und `enthebungGrund` lesen das vorhandene Feld `getilgt` nicht. Beispiel:
`ausschlussPflicht [⟨true, 24, 0, false, true⟩] .nein false ⟨2027,1,1⟩` ergibt `.ja` (Pflicht zum Ausschluss),
`enthebungGrund [⟨true, 6, 0, false, true⟩] .nein .nein ⟨2027,1,1⟩` ergibt `.ja`. In NÖ fehlt die Tilgung als Eingabe ganz
(§ 76 Abs 4 Z 3 und 4). Die Lesart im Kopf („Für den Ausschluss nennt das Gesetz die Tilgung nicht“) übergeht das allgemeine
Gesetz. Die Ausnahme des § 1 Abs 2 betrifft bereits verlorene Rechte, nicht einen neuen Ausschluss nach der Tilgung.

Vorschlag: in OÖ getilgte Verurteilungen ausfiltern, in NÖ ein Feld `getilgt`; Tilgungsgesetz im Kopf und im Prüfblatt nennen.

### 1.2 NÖ: Bestätigung der Betriebsfeuerwehr-Wahl

`NOeFwG.Mitglieder.wahlBestaetigt`. § 71 Abs 3: Der Betrieb hat „binnen zwei Wochen eine Zustimmungserklärung abzugeben oder
eine Ernennung vorzunehmen. Lässt diese die Frist ungenützt verstreichen, gilt die Wahl als bestätigt.“

* `.eigeneErnennung` ergibt immer `.nein`, auch wenn erst nach Fristablauf ernannt wird. Das Beispiel
  `wahlBestaetigt .eigeneErnennung ⟨2027,1,10⟩ ⟨2027,3,1⟩ = .nein` zeigt genau das: Der Stichtag ist nicht der Tag der
  Ernennung, und den kennt die Funktion nicht. Eine Ernennung nach Ablauf beseitigt die fingierte Bestätigung nicht.
* `wahlBestaetigt .keine ⟨2027,1,10⟩ ⟨2027,1,25⟩ = .ja`: Der 24. Jänner 2027 ist ein Sonntag. An der Frist hängt eine
  Handlung; ob sie auf Montag, den 25., rückt, ist nach der Methode des Projekts offen. Das Modell sagt am 25. „bestätigt“.

Vorschlag: Tag der Erklärung oder Ernennung als Eingabe; Fristende über `Fristende`.

### 1.3 NÖ: Der fünfte Jahrestag zählt nicht mehr zur Frist

`NOeFwG.Mitglieder.ueberoertlichErlischt`. § 72 Abs 8: „innerhalb einer Frist von 5 Jahren ab der Erstwahl“. Das Modell
rechnet `Datum.lt ende (erstwahl + 5 Jahre)`. Erstwahl 1. März 2026, Zurücklegung am 1. März 2031 (Samstag): Ergebnis `.nein`
(so auch in `ablauf_beendet_nicht`). Eine Fünfjahresfrist ab dem 1. März 2026 endet mit Ablauf des 1. März 2031. Bei der
Ausbildungsfrist zählt derselbe Modul den Jahrestag mit (`ausbildungsfrist_grenzen`).

Vorschlag: `Datum.le`, oder am Jahrestag `.offen`.

### 1.4 NÖ: Hilfeleistungspflicht der Betriebsfeuerwehr ohne Vereinbarung

`NOeFwG.Pflichten.auswaertsHilfepflicht`. § 35 Abs 2 verpflichtet „Freiwillige Feuerwehren, Berufsfeuerwehren sowie
Betriebsfeuerwehren im Rahmen bestehender Vereinbarungen“. Die Funktion kennt weder die Art der Feuerwehr noch die
Vereinbarung: Für eine Betriebsfeuerwehr ohne Vereinbarung ergibt `auswaertsHilfepflicht true .nein` die Pflicht `.ja`.

Vorschlag: Art und Vereinbarung als Eingaben.

### 1.5 NÖ: Durchführung der Ersatzwahl

`NOeFwG.Mitglieder.ersatzwahlRechtzeitig`, `ersatzwahlBeginn`; § 68 Abs 4, § 87 Abs 12.

* Keine Fristverschiebung, obwohl `ersatzwahlAusschreibungRechtzeitig` sie anwendet. Ende 6. März 2027, Ausschreibung
  3. April, beide Grenzen fallen auf Samstag, den 17. April: Wahl am Montag, 19. April, ergibt `.nein` statt `.offen`.
* § 87 Abs 12 unterbricht „die Fristen gemäß § 68 Abs. 4“, also auch die zwei Wochen für die Durchführung. Das Modell
  verschiebt nur nach dem Tag des Funktionsendes (ab 14. Februar 2020). Ende 1. Februar 2020, Ausschreibung 29. Februar,
  Wahl 10. Juli 2020: Ergebnis `.nein`, obwohl die am 13. März laufende Durchführungsfrist mit 1. Juli neu begann.

Vorschlag: beide Enden mit `Ende`/`rechtzeitig…`; die Unterbrechung auf die jeweils laufende Teilfrist anwenden.

### 1.6 OÖ: Fristenden auf Samstag und Sonntag

`OoeFwG.Mitglieder.anfechtungBis`, `neugruendungsWahlBis`; `OoeFwG.Pflichten.verdienstAntragBis`. An allen drei Enden hängt
eine Handlung (Anfechtung, Wahl, Antrag). Sie werden ohne Kalender gerechnet, was AGENTS.md („Fristen nie von Hand rechnen“)
ausschließt. Die Beispiele in `fristen_beispiele_ooe` legen als letzten Tag fest: `anfechtungBis ⟨2028,4,1⟩` = 13. Mai 2028
(Samstag), `neugruendungsWahlBis ⟨2026,11,30⟩` = 28. Februar 2027 (Sonntag). Eine Anfechtung am Montag, 15. Mai 2028, gilt
danach als verspätet, obwohl das nach § 33 Abs 2 AVG nicht feststeht.

Vorschlag: `Ende` bzw. `Wertung` mit `rechtzeitigAvgOderArt5`, wie bei `sachschadenRechtzeitig`.

## Klasse 2

### 2.1 OÖ: Verweis auf die Dienststrafe „Ausschluss“ geht seit 1. Juli 2026 auf das falsche Ziel

`OoeFwG.Mitglieder.ausschlussPflicht` (Parameter `dienststrafeAusschluss`). § 23 Abs 9 Z 3: Ausschluss „als Dienststrafe gemäß
§ 22 Abs. 2 Z 4“. Seit LGBl. Nr. 44/2026 ist § 22 Abs 2 Z 4 der Entzug von Berechtigungen, der Ausschluss ist Z 5. Ebenso nennt
§ 25 Abs 1 Z 4 für das Kommando nur „§ 22 Abs. 2 Z 3 und 4“, während § 22 Abs 5 „Z 3, 4 und 5“ sagt. Das Modell liest Z 3
stillschweigend als Ausschluss; der Befund fehlt (AGENTS.md 8a).

Vorschlag: nach Prüfung der Übergangsbestimmungen eine Seite `site/fehler/…` und ein Issue; im Doc-Kommentar die Lesart nennen.

### 2.2 NÖ: Vier Wochen Ausschreibungsfrist gegen „weitere zwei Wochen“

`ersatzwahlRechtzeitig` gegen `ausschreibungRechtzeitig`. § 65 Abs 2: Wahlen sind „spätestens vier Wochen vor dem festgesetzten
Wahltermin“ auszuschreiben. § 68 Abs 4: binnen vier Wochen ausschreiben, „binnen weiterer zwei Wochen“ durchführen. Das Beispiel
`ersatzwahlRechtzeitig ⟨2027,3,3⟩ ⟨2027,3,10⟩ ⟨2027,3,24⟩ = .ja` bewertet eine Wahl als rechtzeitig, für die dieselbe
Ausschreibung nach `ausschreibungRechtzeitig ⟨2027,3,10⟩ ⟨2027,3,24⟩` verspätet ist. Bei Ausschreibung am 28. Tag bleibt
zwischen beiden Vorschriften überhaupt kein zulässiger Wahltag.

Vorschlag: als Wortlautfrage festhalten; wo § 65 Abs 2 verletzt wäre, nicht `.ja` ohne Vorbehalt.

### 2.3 NÖ: `wahltagTermingerecht` kennt das Wahljahr nicht

§ 64 Abs 2: „… des jeweiligen Wahljahres abzuhalten.“ Die Funktion sagt für jedes Jahr `.ja` oder `.nein`: 31. Jänner 2027
(kein Wahljahr) `.ja`; eine Ersatzwahl der Kommandantin oder des Kommandanten am 1. Juni `.nein`, obwohl für sie § 68 Abs 4
gilt. `wahlperiodeJahre` wird nirgends gelesen.

Vorschlag: Wahljahr prüfen (2016, 2021, 2026 …) und die Funktion ausdrücklich auf regelmäßige Wahlen beschränken.

### 2.4 NÖ: Unterabschnittskommandant nach Wiederwahl

`ueberoertlichErlischt`. § 72 Abs 8: „Für den Unterabschnittsfeuerwehrkommandanten gilt dies auch im Fall der Wiederwahl.“ Das
Modell misst immer ab der Erstwahl. Bei fünfjähriger Wahlperiode liegt eine Wiederwahl regelmäßig am Ende oder nach dieser
Frist; der Satz liefe dann weitgehend leer. Erstwahl 2026, wiedergewählt 2031, Zurücklegung 2032: `.nein`. Ob die fünf Jahre
dann neu laufen oder die Folge ohne Frist gilt, ist offen.

Vorschlag: für `wiedergewaehlt && unterabschnitt` außerhalb der fünf Jahre `.offen`, Lesart nennen.

### 2.5 NÖ: Waldbrände und falsche Paragraphenbezeichnungen

§ 82: „Die Kostentragung bei Waldbränden wird durch das Forstgesetz 1975 … geregelt.“ `ersatzSonderloeschmittel` und
`ersatzVerschulden` fragen nicht nach dem Waldbrand und nennen keinen Vorbehalt. Der Kopf von `NOeFwG.Pflichten` führt § 82 als
„Haftung“, der Kopf von `NOeFwG.Mitglieder` führt die Disziplinarkommission als „§ 77“ (§ 77 ist das Feuerwehr- und
Sicherheitszentrum). Im Prüfblatt steht § 82 als ohne Wirkung.

Vorschlag: Vorbehalt „ohne Waldbrand (§ 82, Forstgesetz)“ oder Eingabe; Bezeichnungen berichtigen.

### 2.6 Vbg: Heranziehung mit 60

`VbgFwG.Mitglieder.heranziehbar`. § 36 Abs 3: „vom vollendeten 18. bis zum vollendeten 60. Lebensjahr“. Wer 60 Jahre alt ist, hat
das 60. Lebensjahr vollendet. Offen ist das Alter 60 bei § 15 Abs 1 („im Alter von 18 bis 60 Jahren“), nicht beim Bescheid nach
§ 36. `heranziehbar { mann with alter := 60 } true …` ergibt `.offen` statt `.nein`.

Vorschlag: eigene Altersprüfung für § 36 (`18 ≤ alter < 60`).

### 2.7 Vbg: Freiwillige Männer ab 18 bekommen „nein“

`freiwilligMeldbar true true true 30 …` ergibt `.nein`. § 30 Abs 1 zählt Männer ab 18 über die Dienstpflichtigen nach § 15 Abs 1
dazu, und nach § 36 Abs 1 wird die Ortsfeuerwehr aus Freiwilligen gebildet. Der Doc-Kommentar sagt das, der Name
und das Ergebnis lesen sich aber als „darf sich nicht freiwillig melden“.

Vorschlag: eigener Ausgang „fällt unter § 15 Abs 1“ oder die Funktion auf Jugendliche und Frauen beschränken und so benennen.

### 2.8 OÖ: Voraussetzung in `gemeindeErsatz` fehlt

§ 6 Abs 3 verpflichtet die Gemeinde nur gegenüber dem Kostenträger „einer pflichtbereichsfremden Feuerwehr“. Die Funktion hat
dafür weder Eingabe noch Annahme im Ergebnisnamen: `gemeindeErsatz true .nein = .ja` auch für die eigene Feuerwehr.

Vorschlag: Eingabe `pflichtbereichsfremd`.

### 2.9 OÖ: `wahlRechtzeitig` anders als NÖ

§ 24 Abs 1a („bis zum 30. April“). `wahlRechtzeitig ⟨2028,5,1⟩ = some false` und für den 2. Mai ebenso, obwohl der 30. April
2028 ein Sonntag und der 1. Mai Feiertag ist. NÖ führt denselben Fall als `.offen`.

Vorschlag: `rechtzeitigMitOderOhneVerschiebung`.

## Klasse 3

1. `OoeFwG.Pflichten.ersatzSondermittel` ergibt bei gewöhnlichen Einsätzen `.nein`, obwohl die Mittel dort mit den Kosten nach
   Satz 1 zu ersetzen sind; es geht nur um den gesonderten Ersatz nach Satz 2. Name oder Doc-Kommentar anpassen. Für
   `inInteresse = false` sagt Satz 2 nichts; `.nein` ist eine Lesart.
2. `VbgFwG.Pflichten.kostenersatzVerlangbar` gilt nur für die Ortsfeuerwehr. Eine nach § 39 Abs 2 herangezogene
   Betriebsfeuerwehr kann die Kosten des § 35 Abs 6 nach § 49 Abs 3 ohne Rücksicht auf den engeren Nachbarbereich verlangen
   (im Prüfblatt steht § 49 als ohne Wirkung). Einschränkung nennen.
3. `VbgFwG.Mitglieder.sacheAnforderbar`: § 16 Abs 2 spricht nur von Fahrzeugen und Zugtieren; der Name und der Parameter
   `bundOderLand` erfassen scheinbar jede Sache.
4. `VbgFwG.Pflichten.verstaendigungspflicht` ist die Identität, `hoechststrafe` liest zwei Parameter nicht (AGENTS.md:
   Scheinparameter). Entweder Voraussetzungen modellieren bzw. die Unerheblichkeit als Satz zeigen oder entfernen.
5. `OoeFwG.Mitglieder.gewaehlt 21 20 = true`; die NÖ-Fassung fängt die unmögliche Eingabe ab.
6. `sachschadenRechtzeitig`: § 21 Abs 2 verlangt „unverzüglich, längstens jedoch 14 Tage“. „Unverzüglich“ fehlt; `.ja` heißt nur
   „innerhalb der Höchstfrist“.
7. Frage `frage_vbg_frist`: Die Frist läuft nach § 48 Abs 6 lit b ab der „Erbringung des Dienstes“, nicht ab dem Lohnausfall.
   Die Frage soll den Diensttag nennen.
8. Frage `frage_ooe_aufnahme`: § 23 Abs 2 verlangt die ausdrückliche schriftliche Zustimmung; die Frage sagt nur „Zustimmung“.
9. `NOeFwG.Mitglieder`, Rechtsprechung: LVwG-AV-422/001-2026 erklärt nach dem Austritt die Beschwerde für gegenstandslos.
   LVwG-AV-275/002-2021 (15. Oktober 2021, Disziplinarstrafe Ausschluss, § 76 Abs 2 Z 6) hat beim selben Vorgang den Bescheid
   behoben und das Verfahren eingestellt. Das Abweichen sollte genannt werden.

## Rechtsprechung: nachgeprüft

* LVwG-AV-372/001-2020: Rückwirkung verneint; der Motivenbericht zu § 79 Abs 4 (Ltg.-687/F-6/1-2015) spricht von Rettungen. Wie im
  Kopf beschrieben; zu Bränden keine Aussage gefunden.
* LVwG-AV-1274/001-2021: Verfahren nach dem AVG; wie beschrieben. Das Gericht wendet zum Elementarereignis einen Maßstab an
  (Wetterlagen, die innerhalb von zehn Jahren auftreten können, sind keines; unter Berufung auf OGH 1 Ob 285/01w). Er wäre im
  Kopf einen Satz wert.
* LVwG-AV-1568/001-2017: Beschwerde gegen den Ausschluss abgewiesen, Fassung ohne Brandstiftung; wie beschrieben.
* LVwG-AV-422/001-2026: wie beschrieben, siehe Klasse 3 Punkt 9.

## Prüfblatt: Stichproben

Gelesen: NÖ §§ 36, 44, 82; OÖ §§ 20, 25, 30; Vbg §§ 39, 49, 50. Alle sind im Prüfblatt als ohne Wirkung geführt. Für das Modell
ohne Folgen ist von diesen nur NÖ § 44 (Senatsbesetzung). Die übrigen enthalten Regeln mit Rechtsfolge:

* NÖ § 82 (2.5), OÖ § 25 (2.1), Vbg § 49 (Klasse 3 Punkt 2) berühren modellierte Funktionen.
* NÖ § 36 Abs 1 und 6: Einsatzleiter nur aktive Mitglieder ab 18.
* OÖ § 20: Befehlsgehorsam mit zwei Ausnahmen, Teilnahmepflichten, Gelöbnis nach einem Jahr.
* OÖ § 30 Abs 5 bis 11: eigene Regeln zu Aufnahme (16 Jahre, Dienstverhältnis), Jugendgruppe, Reserve und Austritt bei
  Betriebsfeuerwehren; Abs 11 verweist auf § 23. `OoeFwG.Dienstpflicht` nennt das für die Altersgrenze; bei `aufnahme` in
  `OoeFwG.Mitglieder` fehlt der Hinweis, dass nur die Freiwillige Feuerwehr gemeint ist.
* Vbg § 39 Abs 2 und 3 (Heranziehung der Betriebsfeuerwehr), § 50 Abs 1 und 2 (Kosten trägt die Eigentümerin oder der
  Eigentümer, auch für die Brandwache).

Die Einstufung als ‚Organisation‘ trägt für diese Stellen nicht (AGENTS.md, ‚Der Grund muss tragen‘).

Die Abfrage zu Vorarlberg (‚Feuerpolizeiordnung Vorarlberg Feuerwehr‘, Entscheidungstexte) ergab wie angegeben VwGH 4, LVwG 4, ordentliche Gerichte 1,
VfGH 0 Treffer (unter den vier LVwG-Treffern ist einer aus Niederösterreich).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1.1 | § 1 Abs 2 Tilgungsgesetz 1972 im RIS nachgelesen (`NOR40270719`). `ausschlussPflicht` und `enthebungGrund` (OÖ) zählen getilgte Verurteilungen nicht; `Ausschlussgruende` (NÖ) hat `vorsatzstrafeGetilgt` und `brandstiftungGetilgt`; Beispiele dazu. |
| 1.2 | `wahlBestaetigt` nimmt den Tag der Ernennung; eine verspätete Ernennung beseitigt die fingierte Bestätigung nicht; Fristende mit `endeAvgOderArt5`. |
| 1.3 | Der fünfte Jahrestag zählt zur Frist; Lesart im Kopf. |
| 1.4 | `auswaertsHilfepflicht` hat die Eingaben `betriebsfeuerwehr` und `vereinbarung`. |
| 1.5 | `ersatzwahlRechtzeitig` rechnet beide Enden mit Verschiebung und lässt die Durchführungsfrist mit 1. Juli 2020 neu beginnen; Funktionsenden vor dem 14. Februar 2020 mit Frist in der Unterbrechung: `none`. Das Beispiel des Berichts (17. April 2027, Samstag) ergibt nach beiden Regeln `ja`, nicht `offen`. |
| 1.6 | `anfechtungRechtzeitig`, `neugruendungsWahlRechtzeitig` und `verdienstAntragRechtzeitig` mit Kalender statt rechnerischer Endtage. |
| 2.1 | Im RIS-Text bestätigt; die Lesart und die Unstimmigkeit stehen im Kopf von `OoeFwG.Mitglieder`. Eine Seite unter `site/fehler` und ein Issue sind nicht Teil dieses Pakets. |
| 2.2 | Als Wortlautfrage im Kopf; `ersatzwahl_grenzen_noe` zeigt beide Antworten für dieselbe Ausschreibung. |
| 2.3 | `wahljahr` ergänzt; außerhalb der Wahljahre `none`. |
| 2.4 | Unterabschnittskommandant nach Wiederwahl außerhalb der fünf Jahre: `offen`; Lesart im Kopf. |
| 2.5 | `Einsatzlage.waldbrand` und ein Parameter bei den Sonderlöschmitteln: `none`; Paragraphenbezeichnungen berichtigt. |
| 2.6 | `heranziehbar` prüft die Altersgrenze selbst: mit 60 `nein`. |
| 2.7 | Männer ab 18: `kreisZugehoerig` ist `none`. |
| 2.8 | `gemeindeErsatz` hat die Eingabe `pflichtbereichsfremd`. |
| 2.9 | `wahlRechtzeitig` gibt an freien Tagen `offen`. |
| K3 1 | Doc-Kommentar von `ersatzSondermittel` erklärt das `nein` und die Lesart. |
| K3 2, 3 | Einschränkungen in den Doc-Kommentaren von `kostenersatzVerlangbar` und `sacheAnforderbar`. |
| K3 4 | `verstaendigungspflicht` hat die Voraussetzung des Entdeckens; Satz `hoechststrafe_gleich` zeigt, dass Tatbestand und Versuch den Rahmen nicht ändern. |
| K3 5 | `gewaehlt` (OÖ) fängt mehr Stimmen als gültige ab. |
| K3 6 | Doc-Kommentar: `unverzüglich` ist nicht geprüft. |
| K3 7, 8 | Die beiden Fragen nennen den Diensttag und die schriftliche Zustimmung. |
| K3 9 | LVwG-AV-275/002-2021 gelesen und im Kopf genannt; zum Elementarereignis ein Satz zu AV-1274/001-2021. |
| Prüfblatt | Die genannten Stellen sind dort neu eingeordnet; wo nicht modelliert, steht es in den Köpfen. |
