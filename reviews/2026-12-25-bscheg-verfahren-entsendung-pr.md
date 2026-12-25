# Gegenprüfung vor dem Pull Request: BSchEG 1957 (Geltung, Rückerstattung, Versicherung, Beitrag, Entsendung), 25. 12. 2026

Grundlage: die gespeicherten RIS-Texte (BSchEG samt früheren Fassungen und Gesamtfassung mit §§ 2a, 9, 14, 18, 19; BUAG §§ 2 und 40; ASVG § 54) und die wiederholte Abfrage `BArbSchlwEntschG` beim VwGH (62 Treffer, dazu § 5). Die Fragen und Signaturen wurden vor den Antworten und Rümpfen beantwortet. Die Ergebnisse zu 2a und 3a sind mit einer Testdatei ausgewertet. §§ 2a, 9 und 14 wurden nachgelesen: ohne Folge für die Ergebnisse.

## Klasse 1

Kein Fund.

## Klasse 2

* **2a. `BSchEG/Beitragspflicht.Fall.ohneMetallausnahme`, `beitragspflichtig`; `Fragen/SchlechtwetterVerfahren.frage_spengler`: Spenglerbetriebe nach § 40 Abs 52 BUAG vor dem Ausscheiden.** Ein solcher Betrieb hat nach § 40 Abs 52 BUAG eine Gewerbeberechtigung Metalltechnik und montiert ausschließlich Fassaden, die nicht unter § 2 Abs 6 BUAG fallen (wortgleich mit den Montagen des § 1 Abs 7 BSchEG). § 19 Abs 19 BSchEG nimmt Rückerstattung und Beitragspflicht erst „für Zeiträume, in denen das BUAG nicht mehr zur Anwendung kommt“. Daraus folgt im Umkehrschluss, dass beides bis dahin weiterlaufen kann. Das Modell sagt ab 30. 7. 2026 fest `nein`: Spenglerbetrieb, `metalltechnik := some (.fassadeAnderes 9000)`, `buag := .ja`, 1. 9. 2026 ergibt `some .nein`. Damit hinge auch die Antwort für 2027 nicht am Antrag. `frage_spengler` verdeckt das mit `metalltechnik := none`, was zur Annahme „Voraussetzungen des § 40 Abs 52 erfüllt“ nicht passt. Vorschlag: in `Fall` eine Eingabe für den Betrieb nach § 40 Abs 52; ist sie nicht `nein` und gilt das BUAG noch, gibt `ohneMetallausnahme` `offen` statt `nein`. Die Wortlautfrage (§ 1 Abs 6 gegen § 19 Abs 19) unter „Lesarten“ nennen, auch in `BSchEG/Geltung.lean`. `frage_spengler` mit Metalltechnik stellen und ein Beispiel für 2026 ergänzen.

## Klasse 3

* **3a. `BSchEG/Entsendung.abschnittGilt`, Fall des § 12a Abs 2.** Der Zweig `arbeitsortOesterreich` liest `beginn` und `ende` nicht. Mit dem Musterfall (1. 1. 2026 bis 1. 3. 2027) ergeben der 1. 6. 2021 und der 1. 1. 2030 `some .ja`. § 12a Abs 2 erfasst „die Beschäftigung“; außerhalb davon gilt nichts. Vorschlag: auch hier `beginn.le tag && tag.le ende` verlangen (die Felder als Beginn und Ende der Entsendung oder, bei Abs 2, des Arbeitsverhältnisses beschreiben) und ein Beispiel ergänzen.
* **3b. `Fragen/SchlechtwetterVerfahren.frage_stein_zwei_cm` („Derselbe Betrieb“), `BSchEG/Geltung.abs7`, `arbeitErfasst`: Betrieb oder einzelne Montage.** Nach § 1 Abs 7 findet das Gesetz Anwendung „auf Metalltechnikbetriebe, die … errichten, sofern …“. Der Betrieb der vorigen Frage montiert Holzelemente. `Beitragspflicht.ohneMetallausnahme` hält ausdrücklich offen, ob Abs 7 nur die Montage oder den ganzen Betrieb zurückholt; `arbeitErfasst` und die Frage entscheiden es (nur die Montage). Vorschlag: in `BSchEG/Geltung.lean` unter „Lesarten“ nennen, dass je Arbeit geprüft wird und die betriebsbezogene Lesart möglich ist; in Frage und Antwort „im Modell, je Arbeit geprüft“ sagen und „Derselbe Betrieb“ durch einen Betrieb ersetzen, der nur diese Fassade errichtet.
* **3c. `BSchEG/Geltung.arbeitErfasst`, `ergaenzungsarbeit_nein`; `frage_ergaenzung`.** Dass § 1 Abs 6 Satz 3 auch Betriebe ohne Metalltechnik trifft, ist eine Lesart: Der Satz steht mit „Ferner“ im Absatz über die Metalltechnik (ebenso in § 2 Abs 5 BUAG). Für die Lesart spricht „auch wenn es sich um Tätigkeiten der … aufgezählten Betriebsarten handelt“. Vorschlag: unter „Lesarten“ mit Gegenlesart nennen.

## Klasse 4

* **4a.** `Beitragspflicht.dienstnehmer_nur_vom_tatsaechlichen` ist eine bloße Entfaltung (`rfl`), heißt im Docstring und Kopf „Rechtsprechungssatz“ und steht als Beleg im ersten Befund. Vorschlag: als ausgewiesen ohne „Rechtsprechungssatz“ führen; im Befund nur `kv_gesamt_wie_vollarbeit` nennen.
* **4b.** `BSchEG/Rueckerstattung.lean`, „Lesarten“: ‚ohne BUAG‘ sind eigene Wörter und stehen in „…“. Einfache Anführungszeichen verwenden.
* **4c.** `BSchEG/Beitragspflicht.lean`: Ergänzungsarbeiten (§ 1 Abs 6 Satz 3) haben in `Fall` keine Eingabe. Unter „Nicht modelliert“ nennen (für den betriebsbezogenen Beitrag vgl. 2012/11/0101).

## Geprüft ohne Fund

Antworten der übrigen Fragen; die wörtlichen Zitate der vier Module gegen die gespeicherten Texte; Grenzen 2 cm, 0,7 cm, 0,25 m², 60 vH, zwölf und achtzehn Monate, Schalttag; Fassungsgrenzen 1. 5. 1996, 1. 11. 2014, 1. 4. 2021, 1. 11. 2024, 30. 7. 2026; § 19 Abs 17 und § 18 Abs 3; Antragsfristen des § 40 Abs 52 BUAG samt Wochenende und Feiertag; § 12 Abs 2 (Monatsgrundlage, Anteile, Sonderzahlungsdeckel); § 7 Abs 1 und 2; § 10 Abs 2 und 3, § 11 Abs 1 samt Aufrechnung; die wiedergegebenen VwGH-Rechtssätze (95/08/0007, 2008/15/0279, 87/09/0226, 98/11/0037, 2012/11/0101, 95/08/0071, 86/09/0152, 90/09/0067, 0024/66).

## Erledigung

| Fund | Was getan |
|---|---|
| 2a | `Fall` hat die Eingabe `nach40Abs52`; solange das BUAG gilt, bleibt die Beitragspflicht eines solchen Metalltechnikbetriebs `offen`; Lesart im Docstring, Beispiele für 2026 und 2027, `frage_spengler` mit Metalltechnik. |
| 3a | `abschnittGilt` verlangt auch bei § 12a Abs 2 einen Tag zwischen `beginn` und `ende`; Beispiel ergänzt. |
| 3b | Lesart „je Arbeit“ in `Geltung`; Frage und Antwort angepasst. |
| 3c | Lesart und Gegenlesart zur Ergänzungsarbeit ohne Metalltechnik genannt. |
| 4a | `dienstnehmer_nur_vom_tatsaechlichen` nur noch als ausgewiesen geführt und aus dem Befund genommen. |
| 4b | Eigene Wörter in ‚…‘ gesetzt. |
| 4c | Unter „Nicht modelliert“ ergänzt. |
