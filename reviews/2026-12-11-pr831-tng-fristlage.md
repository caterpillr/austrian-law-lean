# Semantisches Review vom 11. Dezember 2026: PR #831 (caterpillr), TNG 2011: Rücktrittsfrist für jede Fristlage in Kalenderdaten, Randsätze, Fristende nach Art 5 Fristenübereinkommen

Geprüft nach `AGENTS.md` (Abschnitt 3, 3.2 Wertungen und Kernlogik, 4.8 Spannungen) und `.agents/skills/semantische-pruefung/SKILL.md`; Muster in Gliederung und Strenge: `reviews/2026-12-11-pr779-famzeitbg.md`. Dritte, unabhängige Prüfung nach `reviews/2026-12-11-tng-mutanten-fristlage.md` (erster Agent) und `reviews/2026-12-11-tng-mutanten-fristlage-pr.md` (zweiter Agent). Gegenstand: Branch `pr831` (Merge `667f6be` mit `main`), lokal. `git diff main` zeigt **8 Dateien, 572 Zeilen hinzu, 12 weg**: geändert `AustrianLawLean/TNG/Ruecktritt.lean` (+184), `TNG/Begriffe.lean` (+31), `TNG/Zahlung.lean` (+7), `Fragen/Teilzeitnutzung.lean` (+25), `CORRECTIONS.md` (eine Zeile), `site/module.md` (eine Zeile); neu die zwei mitgebrachten Reviews. Der PR ist **vertraut** (caterpillr); für die Prüfung ohne Bedeutung.

Im Arbeitsbaum geändert (siehe „Hinweise für den Hauptagenten“): **nur** `AustrianLawLean/TNG/Ruecktritt.lean` (ein Beispiel, ein Satz samt Beispiel-Definition, drei Prosa-Ergänzungen); **keine bestehende Definition geändert**. Keine git- oder gh-Schreibaktion, `PLAN.md`, `AGENTS.md`, `tools/`, `verify/`, `paper/` unberührt.

## Gesamturteil: mergen: ja

**Rechtslage, Zahlen und Zitate stimmen.** Die Korrektur zum Fristenablauf-Hemmungsgesetz ist richtig und im RIS belegt (aufgehoben mit Ablauf des 31. 12. 2011, BGBl. I Nr. 100/2011 Art 8 Abs 1 Z 2 und Abs 2 Z 2); Art 5 des Übereinkommens (BGBl. Nr. 254/1983) stimmt wörtlich, der Karfreitag ist notifiziert, und die Aussage „modelliert nur offen, nicht entschieden“ ist ehrlich und sogar vorsichtig (der OGH nennt Art 5 unmittelbar anwendbar, siehe unten). Die Mathematik der neuen Sätze (`Fristlage.lage_abstaende`, `lage_geordnet`, `frist_grenzen`, `beginnDatum_toTag`) habe ich in Python über **alle gültigen Daten von 2000 bis 2399** und alle Kombinationen der Nachhol-Tage an den Grenzen unabhängig nachgerechnet: 89 bis 92 und 365 bis 366 Tage, Ende 14 bis 380 Tage, alle Schranken erreicht. Kernlogik (3.2): keine neue Voreinstellung einer Wertung, kein neues `Bool := true/false`, Bestand 1 508 unverändert.

Der Mutationstest zeigt **fünf Überlebende** unter 84 gültigen Mutanten (vier gelockerte Schranken in `lage_abstaende` und `frist_grenzen`, ein Freitag-Fall in `moeglichFrei`); die Beweise der Sätze tragen eine gelockerte Zahl, kein Beispiel hielt sie fest. **Behoben** mit einem Beispiel und einem Satz, ohne Logik zu ändern. Funde in Klasse 1 und 2 gibt es **an diesem PR keine**; dieselbe falsche Aussage über das Gesetz von 1961 steht aber noch in vier anderen, schon veröffentlichten Modulen (siehe 1., Issue-Kandidaten und CORRECTIONS-Kandidaten).

| Klasse | Zahl | Stand |
|---|---|---|
| 1 (falsche Rechtsaussage) | 0 am PR | die Korrektur des PR ist richtig; im Bestand (nicht aus dem PR): dieselbe falsche Aussage in vier Modulen, nur gemeldet |
| 2 (Verhalten, direkter Widerspruch) | 0 | |
| 3 (Satz sagt weniger als der Name, fehlt) | 2 | fünf überlebende Mutanten: **behoben** (Beispiel `Fristlage.lage_abstaende` und `frist_grenzen` einzeln; Satz `freitag_grenze`) |
| 4 (Prosa) | 4 | zwei **behoben** (Art 5 ohne RIS-Nummer, Verweis auf die Aufhebung), zwei Hinweise |

## Werkzeuge und Quellen

* **RIS, Gesetz:** `ris.py "Teilzeitnutzungsgesetz 2011" § 2` und `§ 18` (Wortlaut von § 2 Abs 1 Z 1, 2, 5 und § 18 Abs 1, 2 gelesen); `ris.py gesetz "Europäisches Übereinkommen über die Berechnung von Fristen" --text` (Gesetzesnummer 10000765, 15 Bestimmungen: Art 1, 3, 4, 5, 11 und die Notifikation der Feiertage im Kopf gelesen); `ris.py "Samstage" § 1 --datum 2011-06-01` und `ris.py gesetz "Hemmung des Fristenlaufes durch Samstage" --datum 2011-12-31 --text` (NOR12026753, Kopf „aufgehoben durch BGBl. I Nr. 100/2011“, Außerkrafttreten 31. 12. 2011).
* **Bundesgesetzblatt** BGBl. I Nr. 100/2011 vom RIS geholt (Scratchpad) und Art 8 gelesen: Abs 1 Z 2 nennt das Bundesgesetz BGBl. Nr. 37/1961 idF BGBl. Nr. 189/1963, Abs 2 Z 2 „die sonstigen in Abs. 1 genannten Bundesgesetze mit Ablauf des 31. Dezember 2011“.
* **RIS, Rechtsprechung:** `ris.py judikatur "Eur Fristenübk Art5"` (nur RS0060996, GBG), Volltext der Entscheidung **OGH 6 Ob 138/18i** (31. 8. 2018, AußStrG-Rekursfrist) gelesen.
* **Nicht selbst nachgeprüft:** die Behauptung in der PR-Beschreibung und im zweiten Review, 6 Ob 138/18i sei „im Review-Bericht zitiert“: im Modul steht die Entscheidung nicht; ich habe sie selbst gelesen und eine Zeile in den Kopf aufgenommen (siehe 1.). Die Literaturangaben, auf die der OGH sich stützt (Aichberger-Beig in Klang, Bollenberger in KBB), habe ich nicht gelesen.
* **Eigene Rechnung:** `calc.py` im Scratchpad (Python, `datetime`): Monatsrechnung mit Klemmregel, `beginnNach`, `endeGetrennt`, `endeKumulativ` nachgebaut, 400 Jahre (2000 bis 2399) mal bis zu 14 mal 14 Kombinationen von Informations- und Formblatt-Tag (`None`, an den Grenzen und zufällig), beide Lesarten.
* **Alle vier Lean-Dateien und alle Diffs vollständig gelesen**, dazu `Grundlagen/Datum.lean` (`monate_laenge`, `monateUntergrenze`, `monateObergrenze`) und `PStG/Anzeige.lean` (Wortlaut Art 5).
* **Mutationstest** in einer Schattenkopie im Scratchpad (Symlink-Overlay der gebauten `.olean`-Dateien, geänderte Datei und alle Abhängigen — `TNG/Zahlung`, `Fragen/Teilzeitnutzung`, `Faelle/Timesharing` — neu übersetzt; nichts im Projekt geschrieben).
* **Gate** im Arbeitsbaum, `BEGRENZT_MAX=5G` bis `6G`.

## Die Prüfaufträge

### (1) Rechtslage

* **§ 8 Abs 2 TNG 2011:** Z 1 „mit dem Tag des Abschlusses“, Z 2 „mit dem Tag, an dem der Verbraucher das Dokument … erhält, sofern dieser nach dem in Z 1 genannten Zeitpunkt liegt“: `beginn` = `max`, `Fristlage.beginnDatum` = der spätere Tag. Richtig.
* **§ 9 Abs 1 und 2:** „innerhalb von drei Monaten“, „Nach dem Ablauf von drei Monaten und 14 Tagen“ beziehungsweise „einem Jahr und 14 Tagen ab dem in § 8 Abs. 2 genannten Zeitpunkt“: `grenzeInfo` (drei Monate) und `grenzeFormblatt` (zwölf Monate), jeweils plus 14 Tage; die Reihenfolge Monate zuerst, dann Tage ist im Kopf als Lesart gekennzeichnet. Dazu ein Hinweis: Art 4 Abs 3 des Übereinkommens („Ist eine Frist in Monaten und Tagen … ausgedrückt, so sind zuerst die ganzen Monate und danach die Tage … zu zählen“) stützt diese Lesart, falls das Übereinkommen gilt (kein Fund, siehe Klasse 4, Hinweis 3).
* **§ 2 Abs 1 Z 1, 2, 5** (`nutzungsobjekt_noetig`): Z 1 und Z 2 verlangen „ein oder mehrere Nutzungsobjekte“ beziehungsweise Preisnachlässe „in Bezug auf ein oder mehrere Nutzungsobjekte“, Z 5 „eine zu Wohn- oder Beherbergungszwecken dienende bewegliche oder unbewegliche Sache“; Richtung des Satzes (aus `imAnwendungsbereich` folgt `nutzungsobjektPasst`) richtig, Zahl „elf Jahre“ im Beispiel richtig (1. 1. 2027 bis 31. 12. 2037).
* **§ 18 Abs 1 und 2:** „Geldstrafe bis zu 1 450 Euro“ (Abs 1) und „bis zu 7 260 Euro“ (Abs 2): `hoechststrafe_wortlaut` stimmt.  `Uebertretung.zahlungsverbot` deckt nach seinem Docstring beide Ziffern von Abs 2 (Kosten nach § 11, Zahlungen nach § 12).
* **§ 902 ABGB:** Abs 1 (Tag des Ereignisses nicht mitgezählt) und Abs 2 (fehlender Tag: letzter Tag des Monats) im Wortlaut vom Werkzeug gegen das RIS bestätigt; die Rechnung des Modells ist dieselbe.
* **Fristenablauf-Hemmungsgesetz:** Das RIS führt das Gesetz (Gesetzesnummer 10002008, NOR12026753) mit dem Kopf „aufgehoben durch BGBl. I Nr. 100/2011“ und Langtitel „Bundesgesetz vom 1. Feber 1961 über die Hemmung des Fristenablaufes durch Samstage und den Karfreitag“; Außerkrafttreten laut Bundesgesetzblatt (Art 8 Abs 2 Z 2) „mit Ablauf des 31. Dezember 2011“. **Die Korrektur des PR ist richtig**, auch die Zitate Art 8 Abs 1 Z 2 und Abs 2 Z 2.
* **Art 5 des Übereinkommens (NOR12010626):** Wortlaut („Fällt jedoch der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag, gesetzlichen Feiertag oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin verlängert, daß sie den nächstfolgenden Werktag einschließt.“) wörtlich bestätigt. Art 1 Abs 1 (Zivil-, Handels- und Verwaltungsrecht, „durch Gesetz“ festgesetzte Fristen) und die Erklärung Österreichs nach Art 1 Abs 2 (nur Wahlen und Volksabstimmungen/Volksbegehren ausgenommen) im RIS bestätigt. Die Notifikation „anläßlich der Hinterlegung der Ratifikationsurkunde“ nennt den **Karfreitag** (neben 1. Jänner, 6. Jänner, Ostermontag, 1. Mai, Christi Himmelfahrt, Pfingstmontag, Fronleichnam, 15. August, 26. Oktober, 1. November, 8. Dezember, 25. und 26. Dezember): bis auf den Karfreitag genau die Liste von § 7 Abs 2 ARG; die Aussage „die Menge der Tage bleibt dieselbe“ (`moeglichFrei`) stimmt.
* **OGH 6 Ob 138/18i** (Volltext gelesen): „Nichts anderes ergibt eine Berechnung gemäß Art 5 des – unmittelbar anwendbaren (…), auch zivilverfahrensrechtliche Fristen erfassenden (…) – Europäischen Übereinkommens über die Berechnung von Fristen (BGBl 1983/254) iVm dessen Anlage 1, die Christi Himmelfahrt als einen von der Republik Österreich notifizierten Feiertag ausweist. Daher muss auf die allfällige Verdrängung regelungsgleicher nationaler Vorschriften durch das Übereinkommen (dies offen lassend 3 Ob 40/99z mwN) nicht eingegangen werden.“ Die Aussage des zweiten Reviews („nennt das Übereinkommen unmittelbar anwendbar“) stimmt also, mit zwei Einschränkungen: Der OGH bezieht sich dafür auf Literatur, und er lässt die Verdrängung nationaler Vorschriften offen. Er entscheidet **nichts zum TNG und nichts zum Samstag oder Karfreitag** (der Fall betrifft Christi Himmelfahrt). Ich habe das in den Abschnitt „Rechtsprechung“ des Moduls aufgenommen (siehe „Im Arbeitsbaum geändert“).
* **„Modelliert nur offen, nicht entschieden“ zu Art 5 und TNG:** **Stimmt** und ist, gemessen an Art 1 Abs 1 und 5 (Zivilrecht, gesetzliche Frist, Handlung vor Ablauf: die Absendung der Rücktrittserklärung nach § 10 Abs 1) und an 6 Ob 138/18i, eher vorsichtig; eine Festlegung auf „verschiebt sich“ würde aber über das hinausgehen, was eine Entscheidung zum TNG trägt, und der Karfreitag ist seit BGBl. I Nr. 22/2019 kein Feiertag nach dem ARG mehr, aber weiter notifiziert. Das Modell gibt für die Tage bis zum ersten Werktag `offen` aus, nie „verspätet“ (`sofort_grenze`: 25. und 26. Juli 2027 `none`, 27. Juli `some false`). Richtig und ehrlich.
* **Dieselbe falsche Aussage an anderen Stellen** (**nur gemeldet, nicht geändert**; alle stellen das Gesetz von 1961 als noch geltend dar):
  * `AustrianLawLean/GlBG/Fristen.lean`: Kopf Zeile 31 („steht nicht in den konsolidierten Gesetzen, nur in den Rechtssätzen zitiert; Wortlaut aus dem Bundesgesetzblatt“; es steht deshalb nicht drin, weil es aufgehoben ist), Zeile 49 und 57 („Nach dem Fristenablauf-Hemmungsgesetz wären … Samstag und Karfreitag Hemmungstage“), Docstring Zeile 119 („ohne das Fristenablauf-Hemmungsgesetz“) und **Zeile 241 mit einem Beispiel vom 14. Dezember 2026: „Mit dem Fristenablauf-Hemmungsgesetz (BGBl. Nr. 37/1961) wäre auch nach § 903 der Montag der letzte Tag“** (für ein Fristende 2026 falsch, das Gesetz gilt nicht mehr); `site/befunde.md` Zeile 296 wiederholt es.
  * `AustrianLawLean/GlBG/GueterRechtsfolgen.lean`: Zeilen 53 und 55 („die dritte Rechnung (§ 903 mit Hemmungsgesetz) ist nicht modelliert“).
  * `AustrianLawLean/BTVG/Ruecktritt.lean`: Zeile 61 („nach dem Fristenablauf-Hemmungsgesetz gilt das auch für Samstag und Karfreitag“), mit Verweis auf `GlBG/Fristen.lean`.
  * `AustrianLawLean/MedienG/Gegendarstellung.lean`: Zeile 162 („ebenso wenig an einem Samstag oder Karfreitag nach dem Fristenablauf-Hemmungsgesetz“; Zeile 117 gibt nur den Rechtssatz RS0017537 wieder und ist in Ordnung).
  * `AustrianLawLean/ABGB/VerjaehrungHemmung.lean` kennt die Aufhebung richtig (Kopf Zeilen 68 bis 76, 216, 578), sagt aber „Der Samstag verschiebt nach dem Modell nichts“, ohne Art 5 des Übereinkommens zu nennen; **zu prüfen** (keine Aussage zur Richtigkeit): Wenn Art 5 für Zivilrechtsfristen unmittelbar gilt, verschiebt sich auch dort ein Ende am Samstag. Das ist eine Frage an das Modell, nicht an diesen PR.
  * Zitate von Rechtssätzen, die das Gesetz nennen (`LAG/Abfertigung.lean` Zeile 57, `BTVG/Ruecktritt.lean` Zeile 45), sind Wiedergaben und in Ordnung.

### (2) Mathematik der neuen Sätze

Alle Zahlen und Daten in Python nachgerechnet (`calc.py`):

* **Abstände:** Für jedes gültige Datum von 1. 1. 2000 bis 31. 12. 2399 liegt `plusMonate d 3` 89, 90, 91 oder 92 Tage und `plusMonate d 12` 365 oder 366 Tage nach `d`; alle vier Schranken werden angenommen. Beispiele: 31. 1. 2027 plus drei Monate = 30. 4. 2027 (89 Tage), 1. 3. 2027 plus drei Monate = 1. 6. 2027 (92), 1. 1. 2027 plus ein Jahr = 1. 1. 2028 (365), 1. 3. 2027 plus ein Jahr = 1. 3. 2028 (366, über den 29. 2. 2028). Die Beispiele in `lage_abstaende_erreicht` und die Daten im Docstring stimmen.
* **Frist 14 bis 380:** Bei jedem Beginn (jedes Datum 2000 bis 2399) und jeder Kombination von `info` und `formblatt` (`None`, vor dem Beginn, am Beginn, an und um die beiden Grenzen, später, zufällig) liegen beide Enden zwischen Beginn plus 14 und Beginn plus 380, und `kumulativ ≤ getrennt` gilt immer. Minimum 14, Maximum 380, beide erreicht. Die Daten der Beispiele: 10. 7. 2027 plus 14 = 24. 7. 2027 (Samstag); 10. 7. 2027 plus zwölf Monate = 10. 7. 2028 (366 Tage) plus 14 = 24. 7. 2028 = Beginn plus 380; Beginn 20. 7. 2027 plus 380 = 3. 8. 2028; Beginn 20. 7. 2027 ohne Informationen: 20. 10. 2027 plus 14 = **3. 11. 2027**; Informationen am 1. 9. 2027: **15. 9. 2027**. Alle stimmen mit den Sätzen überein.
* **Sagt jeder Satz, was sein Name und seine Prosa behaupten?**
  * `Fristlage.beginnDatum_toTag`: ja, für jede Fristlage ohne Annahme; `Ruecktritt.beginn` ist damit angebunden; der Mutant `max` → `min` schlägt an (nur durch diesen Satz).
  * `Fristlage.lage_abstaende`: ja; Hypothesen nur über `f.beginnDatum` (gültig, ab 2000), nicht über `informationen` und `ruecktrittsformular`: richtig, denn die Abstände hängen nur vom Beginn ab.
  * `Fristlage.lage_geordnet`: ja (`Lage.geordnet` = Beginn ≤ drei Monate ≤ ein Jahr, aus 89 ≤ … ≤ 366).
  * `Fristlage.frist_grenzen`: ja; alle drei Aussagen („frühestens 14“, „`kumulativ` nie nach `getrennt`“, „spätestens 380“) für beide Lesarten; die Grenze 380 = 366 + 14 ist die Folgerung aus `frist_zwischen_14_tagen_und_jahr` und `lage_abstaende`. Die Behauptung „beide Grenzen erreicht“ (14 ohne Mangel, 380 ohne Rücktrittsformular) trägt `frist_grenzen_erreicht`; die 380 sind dort nur für `getrennt` festgehalten, `kumulativ` ist ohne Informationsmangel gleich (kein Fund).
  * `Fristlage.mangel_verlaengert_kalender`, `offen_nur_bei_beiden_maengeln_kalender`: ja, Beweise sind unmittelbare Anwendungen der allgemeinen Sätze mit den Hypothesen aus `lage_abstaende`.
  * `frage_hoechstens_380_tage`: Frage, Antwort und Satz stimmen überein, Annahmen (gültiges Datum ab 2000, vor jeder Verschiebung) stehen in der Frage, beide Absätze des § 9 sind genannt. Die Antwort „Nein“ trägt der Satz für **jede** Fristlage, nicht nur das Beispiel.
* **„Gültiges Datum ab 2000“:** Die Grenze ist die der Kalenderrechnung (`Datum.monate_laenge` ist bis dahin bewiesen); die Aussage „für jede Fristlage, deren Zeitpunkt nach § 8 Abs 2 ein gültiges Datum ab 2000 ist“ ist im Befund, in den Docstrings und in der Frage gleichlautend ausgewiesen.

### (3) Kernlogik nach AGENTS.md 3.2

* **Gate:** `verify/check_sources.sh`: Kernlogik 1 508 Bool-Voreinstellungen in 271 Dateien (Bestand 1 508, **kein Anstieg**), **0 harte Verstöße**, eine Warnung, die nicht aus diesem PR stammt (`KMG/Prospektverfahren.lean:169`).
* **Keine neue Voreinstellung** einer Wertung oder eines `Bool`; die neuen Sätze sind reine Folgerungen aus bestehenden Definitionen.
* **`aufloesungslage_voreinstellung_offen`:** ehrlich als *ausgewiesen* gekennzeichnet („Test der Regel, dass eine Wertung als Voreinstellung nur `.offen` haben darf“); der Satz quantifiziert über das einzige Pflichtfeld (`uebertragbar`) und sagt alle drei Wertungen `.offen`; die Mutanten `.ja`, `.ja`, `.nein` als Voreinstellung schlagen alle an (B09, B10, B11).
* **`nutzungsobjekt_noetig`:** ehrlich *ausgewiesen*, Name hält, was er sagt (notwendige Bedingung); die Prosa im Kopf sagt „die Feststellung selbst ist ein Parameter“. Die Struktur `Vertrag` trägt den Hinweis „das Modell hat dafür keinen Offen-Ausgang“. Hinweis (Klasse 4, Nr. 4): `nutzungsobjektPasst : Bool` bündelt eine Tatsache und eine Auslegung („zu Wohn- oder Beherbergungszwecken dienend“) in einem Bool; bei der nächsten Berührung als Wertung führen (nicht aus diesem PR).
* **`wichtiger_grund_hoechstens_offen`:** der Satz nennt `zumutbareVeraeusserung := .offen` jetzt selbst; inhaltlich gleich (Voreinstellung war schon `.offen`), der Satz ist dadurch nicht schwächer.
* **Lesarten:** Beginn, Reihenfolge Monate vor Tagen, Absenden vor dem Fristbeginn, `getrennt` gegen `kumulativ`, Nachholen am letzten Tag der drei Monate: alle gekennzeichnet; die Verschiebung über freie Tage ist **ausdrücklich nicht entschieden**, jede neue Aussage über die Frist nennt „vor jeder Verschiebung über freie Tage“ und „nach der Rechnung des Modells“ (Befund im Kopf, Docstrings, Frage).
* **Feststehend schlägt offen:** `rechtzeitig` prüft `formGewahrt` vor `stand` (nicht gewahrte Form gibt `some false`, nie `none`); `offen_nur_bei_beiden_maengeln` zeigt, dass der Offen-Ausgang nur im Zusammentreffen entsteht. Kein neuer Verstoß.
* **Schnittstelle für Offen-Ausgänge** (`Verfeinerbar`, `Monoton`): `TNG.Ruecktritt.Fristende`, `Stand` und `rechtzeitig` (`Option Bool`) haben sie nicht. Das Modul ist nicht neu (#739); „Bestehende Module ziehen bei Berührung nach; rückwirkender Zwang ist das nicht“. Keine Beanstandung, als optionaler Issue-Kandidat unten.

### (4) Mutationstest

Siehe Tabelle unten: 84 gültige Mutanten, davon 79 sofort erkannt; fünf überlebten, alle fünf werden jetzt erkannt.

### (5) Gate

Siehe Abschnitt „Gate“ am Ende.

## Funde

### Klasse 1: Falsche Rechtsaussage

Keine am PR. Die Korrektur der Rechtsgrundlage ist richtig und belegt. Im Bestand (nicht aus dem PR, nur gemeldet): dieselbe falsche Aussage in `GlBG/Fristen.lean`, `GlBG/GueterRechtsfolgen.lean`, `BTVG/Ruecktritt.lean`, `MedienG/Gegendarstellung.lean`, `site/befunde.md` (siehe (1)); CORRECTIONS-Kandidaten und Issue-Kandidat unten.

### Klasse 2: Verhalten, direkte Widersprüche

Keine.

### Klasse 3: Satz sagt weniger, als der Name behauptet, oder fehlt

**3.1 (behoben): gelockerte Schranken in `Fristlage.lage_abstaende` und `Fristlage.frist_grenzen` blieben unbemerkt.** Beweis per `omega`; eine gelockerte Zahl in der Aussage (89 → 88, 92 → 93, 365 → 364, `+ 14` → `+ 13` in `frist_grenzen`) beweist sich weiter, und kein Satz und kein Beispiel hängt an der genauen Zahl (die Beispiele `lage_abstaende_erreicht` und `frist_grenzen_erreicht` stehen für sich; die Zahlen 366 und 380 hielt schon der Beweis von `frist_grenzen` und die Frage fest). Vier überlebende Mutanten (R02, R04, R06, R10). **Behoben:** ein `example` in `TNG/Ruecktritt.lean` (nach `frist_grenzen_erreicht`), das die Zahlen einzeln wiederholt; alle vier Mutanten werden nun erkannt, die scharfe Seite (eine Schranke enger als nötig) bricht schon der Beweis (R03, R05, R07, R09, R12).

**3.2 (behoben): Ende an einem Freitag ohne Beispiel.** `moeglichFrei` mit `4 ≤ AVG.Fristen.wtNr t` (Freitag als „möglicher freier Tag“) überlebte (R35): alle Beispiele enden an Samstag, Sonntag, Dienstag oder Karfreitag. Der Mangel gehört nicht zu den Neuerungen des PR, aber der PR hat den Docstring von `moeglichFrei` angefasst. **Behoben:** `freitagVertrag` und `freitag_grenze` (Abschluss am Freitag, 9. Juli 2027: Ende Freitag, 23. Juli; Absenden am 23. Juli `some true`, am Samstag, 24. Juli `some false`, `moeglichFrei` am 23. Juli `false`).

### Klasse 4: Prosa

1. **(behoben) Zitat ohne RIS-Nummer:** `tools/zitate.py` meldete im Kopf von `TNG/Ruecktritt.lean` (Zeile 73, vor meiner Änderung) das Zitat „der wie ein gesetzlicher Feiertag behandelt wird“ als nicht gefunden, weil die Datei die Dokumentnummer von Art 5 nicht nennt (die PR-Beschreibung sagt, alle Normzitate seien gefunden). Wortlaut ist richtig (siehe (1)); jetzt steht `NOR12010626` im Kopf, das Werkzeug meldet `OK: Zitate` für die Datei.
2. **(behoben) Verweis ins Leere:** Der Kopf verwies für den Wortlaut des Gesetzes von 1961 auf `GlBG/Fristen.lean`, das es als geltend darstellt. Ergänzt: „(so auch `ABGB/VerjaehrungHemmung.lean`; `GlBG/Fristen.lean` stellt es noch als geltend dar)“. Entfällt, sobald `GlBG/Fristen.lean` korrigiert ist.
3. **(Hinweis) Art 4 Abs 3 des Übereinkommens stützt die Lesart „Monate zuerst, dann Tage“** („zuerst die ganzen Monate und danach die Tage“) und Art 4 Abs 2 die Klemmregel, die `Datum.plusMonate` rechnet; der Kopf nennt die Reihenfolge nur als Lesart. Falls das Übereinkommen gilt, ist sie keine bloße Lesart mehr; kein Fehler, nur eine Quelle, die beim Issue zur Anwendbarkeit mitzunehmen ist.
4. **(Hinweis, nicht aus diesem PR) `nutzungsobjektPasst : Bool`** und **PR-Beschreibung:** Sie schließt nur #758 (`Fixes #758`), der Beitrag beantwortet aber auch #759 (Randsätze: Nutzungsobjekt, Strafrahmen, Voreinstellungen, und `Ruecktritt.beginn`, jetzt angebunden statt entfernt); `Fixes #759` fehlt.

Im Kopf von `TNG/Ruecktritt.lean`, Abschnitt „Rechtsprechung“, kommt außerdem ein Absatz zu 6 Ob 138/18i dazu (siehe (1)); er ersetzt keinen Fund, sondern schließt, was der PR in der Beschreibung nennt, aber nicht im Modul hatte.

## Geprüft ohne Fund

* **Alle Zahlen und Daten der Beispiele:** 24. 7. 2027 (Samstag), 3. 8. 2027, 3. 11. 2027, 15. 9. 2027, 24. 7. 2028 (Beginn plus 380), 3. 8. 2028, 24. 10. 2027, 15. 3. 2028, 10. 10. 2027: nachgerechnet.
* **`beginn` angebunden:** Der Mutant `max` → `min` schlägt an; keine tote Definition mehr.
* **Docstrings `moeglichFrei` und `spaetestesEndeNach`:** die Menge der Tage ist dieselbe (ARG-Feiertage = notifizierte Liste ohne Karfreitag; Karfreitag eigens als `osterTag - 2`), die Prosa ist jetzt richtig.
* **Kopf, Zeile zu BGBl. I Nr. 22/2019:** `ARG.Feiertage.karfreitag_kein_feiertag` gibt es, und der Kopf von `ARG/Feiertage.lean` nennt dieselbe Novelle.
* **`CORRECTIONS.md`:** Eintrag richtig (Klasse 1, alt gegen neu, Review genannt, keine Parteinamen); `site/module.md`: Namen `Fristlage.lage_geordnet` und `Fristlage.frist_grenzen` gibt es, `verify/check_links.sh` grün.
* **Vollständigkeit der Doppelaussagen:** `frage_hoechstens_380_tage` („Informationen oder Rücktrittsformular fehlten“, beide Absätze von § 9) wird für jede Fristlage, jeden Mangel und beide Lesarten bewiesen; `hoechststrafe_wortlaut` nennt beide Absätze von § 18.
* **Sicherheit:** keine Skripte, kein Netzzugriff, keine `set_option`, `elab`, `macro`, `sorry`, `axiom`, `native_decide` in den geänderten Dateien; `#print axioms` über `verify/Axioms.lean`.
* **Die zwei mitgebrachten Reviews:** nur auf Befehle, Zugangsdaten und Namen von Privatpersonen durchgesehen: keine.

## Mutationstabelle

84 gültige Mutanten in den vier Dateien (Schattenkopie, jeweils ändern, die Datei und alle Abhängigen bauen, Ergebnis notieren, zurück). Ungültig und nicht gezählt: R21 (ein umgeschriebener Beweis, kein Mutant des PR) und R29 (äquivalent: 1. 2. 2027 plus ein Jahr sind ebenfalls 365 Tage).

| Datei | Mutanten | sofort erkannt | überlebten | nach Ergänzung |
|---|---|---|---|---|
| `TNG/Ruecktritt.lean` | 57 | 52 | 5 | 0 |
| `TNG/Begriffe.lean` | 12 | 12 | 0 | 0 |
| `TNG/Zahlung.lean` | 10 | 10 | 0 | 0 |
| `Fragen/Teilzeitnutzung.lean` | 5 | 5 | 0 | 0 |
| zusammen | 84 | 79 | **5** | **0** |

Die fünf Überlebenden wurden nach den Ergänzungen noch einmal einzeln durchlaufen (alle erkannt); die übrigen 79 sind nicht erneut gelaufen, die Ergänzungen sind reine Zusätze.

Auswahl, Ergebnis jeweils „erkannt“, wo nichts anderes steht:

| Nr. | Mutation | Ergebnis (Ort) |
|---|---|---|
| M01 | `beginn`: `max` → `min` | erkannt (`Fristlage.beginnDatum_toTag`) |
| M02 | `endeGetrennt`: `+ 14` → `+ 13` | erkannt (`ohne_maengel_14_tage`) |
| M03 | `Fristlage.lage`: ein Jahr (12 Monate) → 11 | erkannt (`formblatt_beispiele`) |
| M04 | `Fristlage.lage`: drei Monate → zwei | erkannt (`info_beispiele`) |
| M05 | `beginnDatum`: `<` → `>` | erkannt (`dokument_spaeter`) |
| M06/M07 | `endeKumulativ`: `min` → `max`; `grenzeInfo + 14` → `+ 13` | erkannt |
| M08 | `moeglichFrei`: Samstag weg (`5 ≤` → `6 ≤`) | erkannt (`sofort_grenze`) |
| M09 | `moeglichFrei`: Karfreitag `t + 2` → `t + 3` | erkannt (`spaetestesEnde_ostern`) |
| M10 | `spaetestesEnde`: 7 → 3 Schritte | erkannt (`spaetestesEnde_ostern`) |
| M11 bis M14 | `stand`/`rechtzeitig`: `≤` → `<`, `<` → `≤`, `min` → `max`, `!formGewahrt` weg | erkannt |
| M15 bis M18 | `beginnNach`: `min` → `max`; `infoMangel`/`formMangel`: `<` → `≤`; `fristende`: `=` → `≠` | erkannt |
| M19 | `hoechststrafeEuro`: 1 450 → 1 400 | erkannt (`hoechststrafe_wortlaut`) |
| M20 | 7 260 → 7 200 | erkannt (`hoechststrafe_wortlaut`) |
| M21 | 1 450 und 7 260 vertauscht | erkannt |
| M22 bis M27 | `max` → `min` in `endeGetrennt`; Beginn aus `abschluss`; `max k g` → `min`; `info := none`; `infoMangel none → false`; `beginnNach none → b` | erkannt |
| B01 | `imAnwendungsbereich` ohne `nutzungsobjektPasst` | erkannt (`nutzungsobjekt_noetig`) |
| B02 bis B08 | `dauerUeberEinJahr`: `≤` → `<`, `plusJahre 1` → 2; `fassung`: `≤` → `<`; ohne `entgeltlich`; ohne Verbraucher; Bindung 120 → 119, `180 <` → `≤` | erkannt |
| B09 bis B11 | `Aufloesungslage`: Voreinstellungen `.ja`, `.ja`, `.nein` statt `.offen` | erkannt (`aufloesungslage_voreinstellung_offen`) |
| B12 | `ohneVeraeusserungshindernis`: `.offen` → `.nein` | erkannt |
| R01, R23 | `Lage.geordnet`: `≤` → `<` (erste, zweite Stelle) | erkannt |
| R02 | `lage_abstaende` 89 → 88 (locker) | **überlebte**, jetzt erkannt (Beispiel) |
| R03 | 89 → 90 (scharf) | erkannt (Beweis) |
| R04 | 92 → 93 (locker) | **überlebte**, jetzt erkannt |
| R05 | 92 → 91 (scharf) | erkannt |
| R06 | 365 → 364 (locker) | **überlebte**, jetzt erkannt |
| R07 | 365 → 366 (scharf) | erkannt |
| R08, R09 | 366 → 367, 366 → 365 | erkannt |
| R10 | `frist_grenzen` 14 → 13 (locker) | **überlebte**, jetzt erkannt |
| R11, R12 | 380 → 381 (Frage), 380 → 379 (Beweis) | erkannt |
| R13 | `kumulativ ≤ getrennt` umgedreht | erkannt |
| R14 | `Fristlage.lage`: `info` und `formblatt` vertauscht | erkannt |
| R15, R16 | `frist_grenzen_erreicht` 380 → 379; `lage_abstaende_erreicht` 92 → 91 | erkannt |
| R17, R18 | `beginnDatum := abschluss`, `:= dokument` | erkannt |
| R19, R20, R22 | `mangel_verlaengert_kalender` `<` → `≤` (je Lesart); `offen_nur_…_kalender` `<` → `≤` | erkannt |
| R24 bis R28, R30 | Beispiele: 3. 11. → 4. 11., 15. 9. → 16. 9., Schranke 3. 8. 2028 gelockert und verschärft, Daten verschoben | erkannt |
| R31 bis R34 | `beginnNach` ohne `max b`; `endeKumulativ` ohne `infoMangel`; `sofort` Dokument am 11. Juli; Feiertag aus `moeglichFrei` weg | erkannt |
| R35 | `moeglichFrei`: `5 ≤` → `4 ≤` (Freitag frei) | **überlebte**, jetzt erkannt (`freitag_grenze`) |
| Z01 bis Z07 | `annahme` (`laeuft`, `offen`); Zinssatz +600 → +500; 14 → 13 Tage; zwei → eine Rate; `≤` → `<`; Kündigungsrecht Teilzeit statt Vergünstigung | erkannt |
| F01 bis F05 | Frage: 380 → 379, 380 → 381, Beispiel 379, Annahme „ab 2000“ weg, Zinssatz 601 | erkannt |

## Gate (im Arbeitsbaum, nach den Ergänzungen)

* `tools/begrenzt.sh lake build AustrianLawLean --wfail` (`BEGRENZT_MAX=6G`): Build completed successfully (2 835 Jobs, keine Warnung).
* `verify/check_sources.sh`: OK: Quellen; Kernlogik: 1 508 (Bestand 1 508), 0 harte Verstöße, 1 Warnung (nicht aus diesem PR).
* `lake env lean verify/Axioms.lean`: OK, 193 817 Deklarationen, Axiome innerhalb von `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: OK (19 Tests).
* `verify/check_links.sh`: OK, alle Verweise auf die API sind auflösbar (177 129 Einträge). Die Meldung zu `keinAnspruch` in `PLAN.md`, die der PR nennt, ist mit dem Merge von `main` verschwunden.
* `python3 tools/zitate.py` auf den vier Dateien: `TNG/Ruecktritt.lean` **OK**; `Fragen/Teilzeitnutzung.lean` ohne Meldung; `TNG/Zahlung.lean` drei Meldungen (Zeilen 62, 64, 66) und `TNG/Begriffe.lean` 18 Meldungen: alle **Zitate aus Entscheidungstexten und Rechtssätzen** (`RS0110645`, 1 Ob 176/98h, 3 Ob 132/15f, 8 Ob 147/08p und weitere im Kopf), die das Werkzeug laut Dokumentation nicht prüft; keine davon aus diesem PR.
* `git status`: geändert `AustrianLawLean/TNG/Ruecktritt.lean`; neu diese Datei. Keine git- oder gh-Schreibaktion.

## Gut gelöst

* **Die Grenzen werden nicht nur behauptet, sondern erreicht:** je Schranke ein Beispiel (`lage_abstaende_erreicht`, `frist_grenzen_erreicht`), und die Beispiele nennen die Kalenderdaten, an denen sie erreicht werden, mit dem Grund (29. Februar 2028).
* **Ehrliche Rechtsgrundlage:** Die Korrektur streicht die falsche Grundlage, ersetzt sie durch eine geprüfte und sagt dazu, was bleibt (Karfreitag seit 2019 kein ARG-Feiertag, aber notifiziert). Der Vorschlag des zweiten Reviews, die Tage einfach zu streichen, wurde mit Gründen nicht übernommen: richtig, denn das wäre eine Festlegung gewesen, die keine Quelle trägt.
* **Annahmen am Ergebnis:** Jede Aussage nennt „gültiges Datum ab 2000“, „vor jeder Verschiebung“ und „nach der Rechnung des Modells“ genau dort, wo man das Ergebnis liest.
* **Eingebauter Review-Prozess:** Zwei Reviews des Beitrags sind eingearbeitet; die Befunde zeigen sich in einem Beitrag, an dem es kaum noch etwas auszusetzen gibt.

## Hinweise für den Hauptagenten

* **Geändert im Arbeitsbaum** (nichts committet): nur `AustrianLawLean/TNG/Ruecktritt.lean`:
  * `def freitagVertrag` und `theorem freitag_grenze` nach `werktag_grenze` (Zeilen 534 bis 546),
  * ein `example` nach `frist_grenzen_erreicht` (die Zahlen aus `Fristlage.lage_abstaende` und `Fristlage.frist_grenzen` einzeln),
  * Kopf: `NOR12010626` hinter Art 5, ein Halbsatz zur Aufhebung mit Verweis auf `ABGB/VerjaehrungHemmung.lean`, `freitag_grenze` im Befund „Ende an einem freien Tag“, ein Absatz zu OGH 6 Ob 138/18i im Abschnitt „Rechtsprechung“.
  * Neu: `reviews/2026-12-11-pr831-tng-fristlage.md` (diese Datei).
* **Vor dem Merge**: `site/module.md`, `stand.json` und `PLAN.md` (Review-Stand) nicht angefasst; `tools/integrieren.py` nicht ausgeführt. Die neuen Sätze (`freitag_grenze`, das `example`) sind in `site/module.md` nicht aufgeführt (die Tabelle nennt nur die Hauptsätze). Prüfen, ob `stand.json` einen Eintrag für `NOR12010626` (Art 5) braucht: In `PStG/Anzeige.lean` ist er vermutlich schon verzeichnet, der Kopf von `TNG/Ruecktritt.lean` nennt ihn jetzt zusätzlich.
* **PR-Beschreibung:** `Fixes #759` ergänzen (neben `Fixes #758`).
* **Nach dem Merge:** Issue-Kandidaten und CORRECTIONS-Kandidaten unten anlegen.
* **Nicht erledigt:** Die Literaturangaben in 6 Ob 138/18i (Aichberger-Beig, Bollenberger) sind nicht gelesen; die Aussage „unmittelbar anwendbar“ ist dort eine Wiedergabe von Literatur, kein eigener Rechtssatz des OGH.

## Issue-Kandidaten

### Gilt Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen für die Rücktrittsfrist des TNG 2011 und ihre Höchstgrenzen, und zählt der notifizierte Karfreitag noch?

Wortlaut: Art 5 „Fällt jedoch der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag, gesetzlichen Feiertag oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin verlängert, daß sie den nächstfolgenden Werktag einschließt“ (NOR12010626); Art 1 Abs 1 (Zivilrecht, durch Gesetz festgesetzte Fristen); Notifikation: Karfreitag. Rechtsprechung: OGH 6 Ob 138/18i (Art 5 „unmittelbar anwendbar“, Verdrängung nationaler Vorschriften offen, 3 Ob 40/99z); RS0060996 (5 Ob 100/90, GBG). Beispiel: `TNG/Ruecktritt.lean`, `sofort_grenze` (Ende Samstag, 24. Juli 2027: 25. und 26. Juli `offen`). Zu klären: eine Entscheidung zu einer Rücktrittsfrist oder zu einem Samstag, Karfreitag; ob eine Frist des TNG „vor deren Ablauf eine Handlung vorzunehmen ist“ (Absenden nach § 10 Abs 1). Mitnehmen: Art 4 Abs 3 zur Reihenfolge Monate und Tage. Der PR nennt die Frage schon als offen.

### Wann beginnt die Rücktrittsfrist nach § 8 Abs 2 TNG 2011, wenn der Verbraucher das Vertragsdokument nie erhält?

Aus den offenen Fragen des PR (`Fristlage.dokument` verlangt ein Datum). Zu klären: Wortlaut § 8 Abs 2 Z 2 („sofern dieser nach dem in Z 1 genannten Zeitpunkt liegt“), eine Entscheidung, ob das Recht dann gar nicht beginnt oder die Höchstgrenze des § 9 greift; Datei `TNG/Ruecktritt.lean`, `Fristlage.dokument`.

### Gilt das Fristenablauf-Hemmungsgesetz (BGBl. Nr. 37/1961) in `GlBG/Fristen.lean`, `GlBG/GueterRechtsfolgen.lean`, `BTVG/Ruecktritt.lean`, `MedienG/Gegendarstellung.lean` und `site/befunde.md` noch, und was ersetzt es dort (Art 5 des Fristenübereinkommens)?

Beispiel: `GlBG/Fristen.lean` Zeile 241 („Mit dem Fristenablauf-Hemmungsgesetz (BGBl. Nr. 37/1961) wäre auch nach § 903 der Montag der letzte Tag“, Fristende 14. Dezember 2026) und der Kopf Zeile 31 („steht nicht in den konsolidierten Gesetzen“). Das Gesetz ist mit Ablauf des 31. 12. 2011 aufgehoben (BGBl. I Nr. 100/2011 Art 8 Abs 1 Z 2, Abs 2 Z 2; RIS NOR12026753, Kopf „aufgehoben“); `ABGB/VerjaehrungHemmung.lean` weiß es. Zu klären: die dritte Rechnung („§ 903 mit Hemmungsgesetz“) durch eine mit Art 5 ersetzen (oder streichen), die Parameter `Verschiebung` in `GlBG.Fristen` anpassen, `RS0017537`, `RS0058980`, `RS0038007` als Rechtssätze aus der Zeit des Gesetzes kennzeichnen.

### Verschiebt sich ein Fristende an einem Samstag im ABGB-Modell nach Art 5 des Fristenübereinkommens (statt „der Samstag verschiebt nichts“)?

`ABGB/VerjaehrungHemmung.lean`, Zeile 578 `samstag_verschiebt_nicht` („das Samstagsgesetz BGBl Nr 37/1961 ist aufgehoben“): richtig für das Gesetz, aber der Kopf nennt Art 5 nicht. Zu klären: ob Art 5 für Erklärungs-, Klage- und Verjährungsfristen gilt (6 Ob 138/18i, RS0060996; Verdrängung offen); Beispiel: Ende am Samstag, 5. Dezember 2026.

### Bekommen `TNG.Ruecktritt.Fristende`, `Stand` und `rechtzeitig` die Schnittstelle `Verfeinerbar` mit Monotonie? (optional)

`Fristende.offen`, `Stand.offen` und `rechtzeitig : Option Bool` (`none`) sind Offen-Ausgänge ohne Instanz und ohne Satz `Monoton` (AGENTS.md 3.2, „Schnittstelle für Offen-Ausgänge“; bestehende Module ziehen bei Berührung nach). Zu klären: Instanz über die zwei Lesarten (`getrennt`/`kumulativ`) und die Verschiebung über freie Tage, `Monoton rechtzeitig` über diese Wertungen; Exaktheit voraussichtlich nicht (Kleene gegen Supervaluation, wie in 3.2).

## CORRECTIONS-Kandidaten (Klasse 1 und 2 an bereits veröffentlichten Modellen)

Nicht aus diesem PR (dessen Zeile in `CORRECTIONS.md` ist richtig), sondern aus dem Befund (1):

* `GlBG/Fristen.lean` (Kopf, `Verschiebung`, `samstag_unterschied`-Prosa, Beispiel Zeile 241) und `GlBG/GueterRechtsfolgen.lean`: Das Fristenablauf-Hemmungsgesetz wird als noch geltend und als dritte Rechnung dargestellt. Alt: „Mit dem Fristenablauf-Hemmungsgesetz wäre auch nach § 903 der Montag der letzte Tag.“ Neu: Das Gesetz ist mit Ablauf des 31. 12. 2011 aufgehoben; Samstag und Karfreitag stehen jetzt über Art 5 des Fristenübereinkommens (Anwendbarkeit auf die Klagefristen offen). Quelle: dieses Review und `reviews/2026-12-11-tng-mutanten-fristlage-pr.md`.
* `BTVG/Ruecktritt.lean` (Kopf, Zeile 61) und `MedienG/Gegendarstellung.lean` (Zeile 162): dieselbe Prosa-Korrektur.
* `site/befunde.md` Zeile 296 folgt, sobald `GlBG/Fristen.lean` korrigiert ist.

## Rückmeldung für caterpillr

Vielen Dank für den Nachtrag zum Teilzeitnutzungsgesetz. Das Wichtigste stimmt: Ich habe die Rechtsgrundlage der Korrektur (Aufhebung des Fristenablauf-Hemmungsgesetzes mit Ablauf des 31. Dezember 2011, Art 5 des Übereinkommens, notifizierter Karfreitag) im RIS und im Bundesgesetzblatt selbst nachgelesen, und sie stimmt; auch die Aussage, dass das Modell die Verschiebung nur offen lässt, ist richtig. Die Mathematik der neuen Sätze habe ich in Python über 400 Jahre und alle Kombinationen der Nachhol-Tage nachgerechnet: 89 bis 92 Tage, 365 bis 366 Tage, Fristende 14 bis 380 Tage, alle Schranken erreicht, und ich habe 84 Mutanten auf die Dateien losgelassen (79 werden sofort erkannt). Besonders gefallen haben mir die Beispiele, die jede Grenze mit dem Kalendertag nennen, an dem sie erreicht wird, und dass die Annahmen (gültiges Datum ab 2000, vor jeder Verschiebung) genau dort stehen, wo man das Ergebnis liest.

Was ich ergänzt habe (keine Logik): Fünf Mutanten blieben unbemerkt, weil die Beweise eine gelockerte Zahl tragen (89 statt 88 und so weiter), ohne dass ein Beispiel sie festhält, und weil kein Beispiel an einem Freitag endet. Dafür gibt es ein `example` mit den Zahlen einzeln und den Satz `freitag_grenze`. Außerdem steht jetzt die RIS-Nummer von Art 5 im Kopf (das Werkzeug `tools/zitate.py` konnte das Zitat sonst nicht prüfen), der OGH 6 Ob 138/18i, den Sie in der Beschreibung nennen, steht jetzt auch im Modul, und der Verweis auf `GlBG/Fristen.lean` sagt, dass dort das aufgehobene Gesetz noch als geltend steht. Zum Mitnehmen: Bei einer Schranke im Beweis (`omega`) lohnt ein Beispiel, das die Zahl noch einmal einzeln hinschreibt, sonst trägt der Beweis auch eine lockerere Zahl.
