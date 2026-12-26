# Review: Gemeindevorstand, Misstrauen und Abberufung in sieben Gemeindeordnungen (Gegenprüfung vor dem PR), 26. 12. 2026

Unabhängiges semantisches Review nach `.agents/skills/semantische-pruefung/SKILL.md`: `AustrianLawLean/{BgldGO,KtnAGO,NOeGO,OoeGO,SbgGO,StmkGO,TirGO}/Vorstand.lean` und `AustrianLawLean/Fragen/Gemeindevorstand.lean`. Zuerst wurden die Gesetzestexte gelesen und die Fragen und Grenzfälle selbst beantwortet, dann die Module. Es wurde nicht gebaut; die Werte unten sind aus den Definitionen von Hand gerechnet. Geändert wurde nichts außer dieser Datei.

## Ergebnis

Kein Fund der Klasse 1. Die früher gemeldeten Fehler bei Beschlussfähigkeit (Stmk, Bgld), Enthaltung (Tirol, Kärnten) und Zahl der Vizebürgermeister (OÖ) sind behoben: `OoeGO.Vorstand.vizebuergermeisterZulaessig` rechnet den einzurechnenden Bürgermeister mit (bei 9 Gemeinderäten höchstens zwei, sonst drei), und die zwei Drittel der Stimmberechtigten in `beschlussGefasst` erledigen Anwesenheit und Enthaltung. Falsch sind aber mehrere Absatznummern (F2 bis F4, F6, F9), auch bei der Enthaltung. Kein Satzname kommt in der Bibliothek doppelt vor.

Eigene Antworten zu den Fragen (NÖ 7 von 19: nein; NÖ 12 von 19: nein; OÖ ohne Volksabstimmung: nein; OÖ 13. 9.: nein; Sbg 400 zu 600: aufgelöst; Sbg ohne Anspruch: sechs; Stmk 8 von 12 bei 15: offen; Stmk 5.000: fünf; Tirol 800: einer; Tirol 8 zu 3: ja; Bgld 399: nein; Bgld 4 von 15: ja; Ktn 10 zu 5: ja; Ktn 3 von 7: nein) stimmen mit dem Modell überein.

## Funde

### Klasse 2: falsche oder zu sichere Aussage

**F1. OÖ: Der Docstring von `ooe_volksabstimmungstag_beispiel` sagt, der 25. Oktober 2026 sei zu spät.** Vom 3. August bis zum 25. Oktober sind es 83 Tage, der Tag ist ein Sonntag und liegt in der Frist von „spätestens zwölf Wochen“ (§ 31 Abs 4). `abstimmungstagZulaessig ⟨2026,8,3⟩ ⟨2026,10,25⟩ false` ergibt nach der Definition `some true`. Zu spät ist erst der 1. November (90 Tage, der bewiesene Fall).
Vorschlag: „der 1. November ist zu spät“; als Grenzfall 25. Oktober `some true` und einen Tag nach dem 84. (27. Oktober mit `feiertag = true`) `some false` in den Satz aufnehmen.

**F2. Kärnten: § 66 ist um einen Absatz verschoben zitiert.** Der Beschluss mit drei Vierteln Anwesenheit und zwei Dritteln der Stimmen steht in § 66 **Abs 1** („Für einen Beschluß des Gemeinderates auf Erlassung einer Verordnung auf Durchführung eines Volksentscheides …“, Satz 3), das Ende des Amtes bei mehr als der Hälfte in **Abs 2** („Wurde mehr als die Hälfte der abgegebenen gültigen Stimmen …“); Abs 3 ist die Kundmachung. Auch § 18 Abs 3 verweist für die Mehrheit auf „§ 66 Abs. 1“.
Betroffen: `KtnAGO/Vorstand.lean` Kopf (Zitate, Lesart „§ 66 Abs 2“), Docstrings `absetzungEingeleitet` und `amtEndet`, `Fragen.Gemeindevorstand.frage_ktn_absetzung_einleiten` (Antwort „§ 66 Abs 2 K-AGO“).
Vorschlag: Abs 2 zu Abs 1, Abs 3 zu Abs 2.

**F3. Enthaltung: falscher Absatz in Tirol und Steiermark.** Tirol: „Stimmenthaltung gilt als Ablehnung“ steht in § 45 **Abs 2**, nicht Abs 3 (Abs 3 regelt das Handheben). Steiermark: Der Satz steht in § 57 **Abs 5**; Abs 6 ist die Stimmengleichheit.
Betroffen: `TirGO/Vorstand.lean` (Kopf, Lesart, Docstring `selbstaufloesung`, Zeile „Modultabelle“), `frage_tirol_selbstaufloesung` („45 Abs 3“), `StmkGO/Vorstand.lean` (Kopfzitat „§ 57 Abs 6“).
Vorschlag: Tirol „§ 45 Abs 2“, Steiermark „§ 57 Abs 5“; danach die erzeugten Dateien neu erzeugen.

**F4. Salzburg: falsche Absätze bei § 50 und § 39.** Die Auflösung der Gemeindevertretung („Findet der Misstrauensausspruch durch die Bürgerabstimmung nicht die erforderliche Mehrheit …“) steht in § 50 **Abs 4**; Abs 3 regelt nur den bestätigten Ausspruch. Der Satz über das „zweitgereihte Mitglied“ bei mehr als 5.000 Einwohnern steht in § 39 **Abs 2**; Abs 3 sind die beratenden Mitglieder, einen Abs 4 gibt es nicht.
Betroffen: `SbgGO/Vorstand.lean` Kopfzitate „§ 50 Abs 3“ (zweiter Satz) und „§ 39 Abs 3“, Docstrings `Folge`, `folge` und `vizebuergermeister`, „Modultabelle“ („39 Abs 1 und 3“), „Nicht modelliert“ („§ 39 Abs 4“ zu Abs 3; Gemeindeversammlung ist § 50 Abs 2), `Fragen.Gemeindevorstand.frage_sbg_gescheiterte_abstimmung` („§ 50 Abs 3“ zu Abs 4).
Vorschlag: die Nummern wie angegeben ändern.

**F5. OÖ: Eine Voraussetzung des Einspruchs fehlt, und die Fassungsgeschichte ist unvollständig (`einspruchGueltig`).** § 31a Abs 5 (seit 31. Juli 2026): „Der Einspruch ist gültig, wenn er von mindestens 1% der Stimmberechtigten unter Angabe des Familien- und Vornamens, des Geburtsdatums und der Wohnadresse unterzeichnet ist und eine Begründung enthält“, und er ist „schriftlich“ zu erheben. Weder Eingabe noch Docstring noch Annahme nennen die Angaben oder die Schriftform; 20 bloße Unterschriften ergeben `ja`. Das Kopfzitat bricht vor den Angaben ab. „Geltungsbeginn“ sagt, die Fassung davor (`LOO40019329`) habe sich durch die Frist zur Überprüfung unterschieden (drei Tage statt eine Woche); sie verlangte aber auch die Angaben zur Person nicht (ebenso geändert: Stimmlisten in Abs 2, Durchführung in Abs 4).
Vorschlag: Docstring „`unterschriften` zählt nur Unterschriften mit Familien- und Vorname, Geburtsdatum und Wohnadresse; Schriftform ist Annahme“, Zitat vervollständigen, „Geltungsbeginn“ um die Angaben ergänzen.

**F6. Steiermark: Neuwahl steht in § 36 Abs 2, nicht Abs 3 (`neuwahlRechtzeitig`).** Die Vier-Wochen-Frist ist der vorletzte Satz des Abs 2; Abs 3 betrifft die Ersetzung der übrigen Vorstandsmitglieder. Auch „Nicht modelliert“ nennt diese Ersetzung „§ 36 Abs 4“ (richtig Abs 3, Abs 4 sind die Ausschüsse); der Regierungskommissär steht in § 17 Abs 3, nicht Abs 4.

### Klasse 3: kleiner Mangel

**F7. `SbgGO.Vorstand.beschlussGefasst` beantwortet unmögliche Zahlen.** Mehr Anwesende als Mitglieder wird nicht geprüft: `beschlussGefasst ⟨2026,3,1⟩ 14 30 21` ergibt `some .ja`. Vorschlag: `if anwesend < ja ∨ mitglieder < anwesend then .offen`.

**F8. Burgenland: Schriftlicher Antrag bei Abs 4 und beim Verlangen nicht genannt.** § 26 Abs 4 verlangt die Abstimmung „aufgrund eines schriftlichen Antrags“; `misstrauenVorstandsmitglied` hat dazu weder Eingabe noch Annahme. `verlangenBeschlossen` sagt `ja` ohne den Antrag eines Viertels (§ 26 Abs 1); `misstrauenBuergermeister` prüft ihn dagegen mit. Vorschlag: als Annahme in Kopf und Docstrings (Schriftform, Antrag nach `antragUnterfertigt` liegt vor).

**F9. Burgenland: Die neuerliche Sitzung steht in § 41 Abs 2, nicht Abs 1.** Kopf („§ 41 Abs 1 … In der neuerlichen Sitzung“), `beschlussfaehig` („§ 41 Abs 1“) und „Modultabelle“.

### Klasse 4: Prosa

* `NOeGO` und `SbgGO`, Kopf: Nach „Quelle aller Zitate:“ steht zuerst ein Zitat (§ 19 bzw. § 31) und erst danach „Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.“ Die Quellenangabe an den Satzanfang zurücksetzen.
* `TirGO`, Docstring von `tir_aufloesung_braucht_anwesenheit`: „Zehn von elf Anwesenden stimmen ab“ gilt nur für zwei der fünf Fälle, „acht sicher“ hat elf Stimmen. Die Fälle einzeln nennen.
* `TirGO.Vorstand.weigerung`: Der Docstring sollte sagen, dass `fehlInFolge` nur unentschuldigtes Fernbleiben von ordnungsgemäß einberufenen Sitzungen zählt (§ 25 Abs 2 lit c).
* `NOeGO.Vorstand.abberufungsschreiben`: `ja` heißt nur, dass genug unterschrieben haben. Das Amt endet erst „mit der Wahl eines neuen Mitgliedes“, und das Schreiben geht an den Bürgermeister (§ 111 Abs 3 lit c). Beides in den Docstring.
* `frage_noe_sieben_bei_neunzehn`: Für Laien dazusagen, dass der Bürgermeister in NÖ nicht zum Gemeindevorstand zählt.
* `frage_sbg_gescheiterte_abstimmung`: Die Auflösung tritt erst „mit Ablauf des Tages“ der Kundmachung ein (§ 50 Abs 4); in der Antwort nennen.

## Erledigung

| Fund | Entscheidung |
|---|---|
| F1 | Docstring berichtigt; 25. und 27. Oktober in `ooe_volksabstimmungstag_beispiel` ergänzt. |
| F2 | § 66 Abs 1 und Abs 2 K-AGO berichtigt. |
| F3 | § 45 Abs 2 TGO und § 57 Abs 5 StGO berichtigt. |
| F4 | § 50 Abs 4, § 39 Abs 2 und 3, § 50 Abs 2 SbgGO berichtigt. |
| F5 | Schriftform und Angaben zur Person als Annahme genannt, Zitat und Hinweis zur früheren Fassung ergänzt. |
| F6 | § 36 Abs 2, 3, 4 und § 17 Abs 3, 4 StGO berichtigt. |
| F7 | `SbgGO.Vorstand.beschlussGefasst`: mehr Anwesende als Mitglieder gibt `offen`. |
| F8 | Der schriftliche Antrag ist als Annahme genannt. |
| F9 | § 41 Abs 1 und 2 Bgld. GemO. |
| Klasse 4 | Quellenzeile, Docstrings (`tir_aufloesung_braucht_anwesenheit`, `weigerung`, `abberufungsschreiben`) und die zwei Fragen angepasst. |

## Nachtrag: letzte Durchsicht vor dem Pull Request

* `OoeGO.Vorstand` hatte Antrag, Beschluss, Sitzungsfrist und Abstimmungstag des § 31 neu definiert, obwohl `OoeGO.Sitzung` sie schon
  enthält. Die Doppel sind entfernt, das Modul und die Fragen verwenden `OoeGO.Sitzung`; der Satz über die zwei Zweidrittelschwellen
  entfällt (dort `misstrauen_zwei_drittel`).
* `SbgGO.Vorstand` hatte die Zweimonatsfrist des § 50 Abs 1 neu definiert; sie steht in `SbgGO.Volksrechte.abstimmungstagZulaessig`.
* `KtnAGO.Vorstand.abwahlDurchGemeinderat`: Nach dem Verweis auf § 23a Abs 4 zählen nur gültige Stimmen; jetzt am Docstring genannt.
* Der Befund nannte im Burgenland das Misstrauensvotum; ohne Bezugsgröße ist dort die Zweidrittelmehrheit für die Volksabstimmung
  (§ 26 Abs 1).
