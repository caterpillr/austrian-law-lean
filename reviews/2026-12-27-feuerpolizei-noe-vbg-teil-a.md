# Review: NÖ Feuerwehrgesetz 2015, §§ 7 bis 21 und 87 (Teil A), 27. Dezember 2026

Geprüft: `NOeFwG/Brandverhuetung.lean`, `Feuerbeschau.lean`, `Rauchfang.lean`, die zwei zugehörigen Fragen, das Prüfblatt (NÖ-Teil). Eigene Antworten zuerst am Normtext, dann Vergleich; F1 bis F6 und F8 mit `#eval` nachgerechnet. Keine Rechtsauskunft.

Die beiden Fragen (`beschau_eine_woche_vorher`, `selbst_kehren`) gehen im Grundfall auf (Einschränkungen F11). Die wörtlichen Gerichtszitate (LVwG-S-1757/001-2018, -1553/001-2022, -1094/001-2026) und die Angaben zu -1770/001-2020 und -978/001-2023 stimmen.

## Klasse 1: falsches Ergebnis

* **F1** `Feuerbeschau.naechsteBis` / `fristGewahrt`, ohne Beschau seit 2011. § 87 Abs 1: die Frist beginnt **mit** 1. Jänner 2011, § 14 Abs 1: „innerhalb von 10 Jahren“; der Zeitraum endet mit 31.12.2020. Modell: Ende 1.1.2021; `fristGewahrt none ⟨2021,1,1⟩ = ja`, `⟨2021,1,4⟩ = offen`. Die Regel „gleich bezeichneter Tag“ gilt für Fristen ab einem Ereignistag, nicht für einen Beginn „mit“ einem Tag; mindestens ist das offen, nicht `ja`.
* **F2** `Feuerbeschau.verstaendigungRechtzeitig`, Monatsende. Es wird vorwärts mit Klemmen gezählt: Verständigung 31.12.2025 für den Termin 28.2.2026 ist `true` (59 Tage), ebenso 31.7. für 30.9. Rückwärts gelesen („spätestens zwei Monate vor“) ist der letzte Tag der 28.12. bzw. 30.7. Die Lesart ist fest verdrahtet, der Kopf nennt den Unterschied nicht; `.offen` und ein Satz dazu fehlen. Prüfblatt Zeile „31.12.2025 für 28.2.2026: ja“ entsprechend. Auch Wochenenden bei den Rückwärtsfristen (§ 15 Abs 1, § 18 Abs 3) bleiben still unverschoben, entgegen AGENTS.md („nicht still unverschoben gelassen“).
* **F3** `Rauchfang.ausraeumenNoetig 11 = some false`. § 17 Abs 4: „nach Bedarf, jedoch mindestens einmal jährlich“. Vor zwölf Monaten kann bei Bedarf auszuräumen sein; `false` darf hier nicht stehen (Bedarf als Wertung; ab 12 Monaten `ja`).
* **F4** `Rauchfang.wiederbenuetzungZulaessig tag false = some false` für jede Anlage. § 18 Abs 2 Satz 3 („Diese Überprüfungsgegenstände“) meint nur länger als ein Jahr unbenützte; eine drei Monate stillgelegte braucht diese Prüfung nicht. Eingabe fehlt. Außerdem ist `true` schon bei „geprüft“, gleich mit welchem Ergebnis.
* **F5** `Brandverhuetung.beauftragtenEignung 16 .nein = ja`. § 13 Abs 3 verlangt die 16 Stunden „nach den Richtlinien der Feuerwehrverbände oder Brandverhütungsstellen“ (sonst zumindest gleichwertig). Ein beliebiger 16-Stunden-Kurs genügt nicht; die Bedingung fehlt, auch im Auszug des Kopfs.
* **F6** `Brandverhuetung.brandschutzPflicht`. (a) § 13 Abs 1 verlangt zusätzlich „und die deswegen einen erhöhten Brandschutz erfordern“: fehlt, ein Betrieb mit erschwerter Bekämpfung ohne solches Erfordernis erhält `true`. (b) § 13 Abs 2: „sofern Maßnahmen bereits nach anderen gesetzlichen Vorschriften getroffen wurden“ befreit nur, soweit sie getroffen sind. Ein einziger `Bool anderweitigGeregelt` (Name: „geregelt“ statt „getroffen“) lässt mit etwa nur einem anderweitigen Brandschutzplan alle fünf Pflichten entfallen.
* **F7** `Brandverhuetung.dachbodenLagerungZulaessig false false .nein = ja` (ebenso Erntegut). Abs 3 schweigt dann, aber § 11 Abs 1 (Lagerverbot in allen Bauwerken, nicht modelliert) kann greifen, etwa bei massenhaft gelagerten Möbeln. „Nicht modelliert“ wird als „zulässig“ ausgegeben; richtig `offen` oder ein Name, der nur Abs 3 nennt.

## Klasse 2: irreführend

* **F8** `Feuerbeschau.kostenpflicht (.gescheitert true none) = true` auch bei Verständigung eine Woche vorher, während `zutrittZuGestatten` dann `nein` sagt. Die „nachweisliche Verständigung“ des § 15 Abs 7 kann nur die des Abs 1 meinen oder jede nachweisliche; der Kopf nennt die Frage nicht. Bei verspäteter Verständigung `offen`.
* **F9** Kopf `Feuerbeschau`, Rechtsprechung: „Gelesen wurden die Entscheidungen des LVwG Niederösterreich zum NÖ FG 2015, soweit sie diese Paragraphen betreffen“. Die Suche liefert rund 38 niederösterreichische Treffer; mehrere (etwa LVwG-AV-73/001-2017, -AV-1014/001-2017, -M-14/001-2018) sind in den Arbeitsprotokollen nicht auffindbar. Satz auf das tatsächlich Gelesene kürzen.

## Klasse 3: Lücken

* **F10** `Rauchfang.mangelAnzeige`: § 21 Abs 2 verweist auf § 15 Abs 2 samt „Sinngemäßes gilt, wenn … verweigert wird“; die Verweigerung fehlt (`false false false = false`). Abs 3 und 4 sinngemäß (Bescheid, Ersatzvornahme, Nachbeschau) sind weder modelliert noch als nicht modelliert genannt. `@key p21/abs1` steht, obwohl die Bekanntgabe an den Eigentümer nicht abgebildet ist.
* **F11** `zutrittZuGestatten` und Frage: LVwG-S-1553/001-2022 behält die Zustimmung zur Verkürzung der Frist vor („nicht hervorgekommen, dass der Beschwerdeführer seine Zustimmung …“). Ausnahme fehlt in Funktion, Lesart und Antwort.
* **F12** `nachbeschauNoetig .nein = ja` ohne Bescheid und Fristablauf (§ 15 Abs 4). LVwG-S-533/001-2025 verneint gerade deshalb die Mitwirkungspflicht (kein Bescheid, nicht von der Gemeinde angeordnet); die Entscheidung fehlt. Ebenso setzen `anzeigePflicht`, `behebungsbescheid` und `mangelAnzeige` still voraus, dass die Frist abgelaufen ist (`…Behoben := false` bei laufender Frist ergibt „anzeigen“ und „Bescheid“).

## Klasse 4: Wortlaut

* `verstaendigungRechtzeitig`: Docstring „Satz 6“, richtig Satz 5 (wie der Tag).
* `mangelAnzeige`: Docstring beginnt mit § 20 Abs 2 (Unterschrift), den der Kopf als nicht modelliert führt.
* `ausbrennen_nie_bei_gefahr`: deckt `sonstErhoehteBrandgefahr = ja` nicht ab; der Name sagt mehr. `ausbrennenJetzt = ja` ohne die vorherige Verständigung (§ 19 Abs 3) als Annahme nennen.
* `verbrennenZulaessig`: Docstring ohne die statische Fassung des BLRG (BGBl. I Nr. 58/2017).
* `dachbodenLagerungZulaessig`: eine Wertung für zwei Merkmale (keine hohe Brandbelastung; nicht wesentlich erschwert). `nachbeschauNoetig`: „kann entfallen“ ist Ermessen, der Docstring liest sich als gebundener Entfall.

## Prüfblatt

§§ 1, 6 und 20 („ohne Wirkung“) am Text nachgelesen: trägt. § 6 ist in § 85 nicht strafbewehrt; § 20 Abs 2 enthält eine Unterschriftspflicht ohne Strafe. Abfragen wiederholt: ‚feuerpolizeiliche Beschau‘ in Entscheidungstexten 12 / 6 / 39, ‚Verbrennen im Freien‘ 1 Treffer: stimmt.

## Erledigung
| Fund | Erledigt |
|---|---|
| F1 | ohne Beschau seit 2011 endet die Frist am 31.12.2020 |
| F2 | `verstaendigungRechtzeitig` und `terminRechtzeitigBekannt` sind Wertungen mit beiden Zählweisen und offenem Wochenende; Wechselsperre als Zeitablauf mit Gegenlesart |
| F3 | `ausraeumenNoetig` mit Eingabe `bedarf` |
| F4 | `pruefungVorWiederbenuetzungErfuellt` mit Eingabe „länger als ein Jahr unbenützt“ |
| F5 | Eingabe `nachRichtlinien`; Kopfzitat ergänzt |
| F6 | erhöhter Brandschutz als Wertung; befreit nur, wenn alle fünf Maßnahmen getroffen sind |
| F7 | umbenannt in `dachbodenAbs3Eingehalten`; § 11 Abs 1 als nicht geprüft genannt |
| F8 | `kostenpflicht` ist bei verspäteter Verständigung `offen` |
| F9 | Kopf gekürzt: nur die genannten Entscheidungen sind ausgewertet |
| F10 | Verweigerung in `mangelAnzeige`; § 21 Abs 1 und die Verweise auf § 15 Abs 3 und 4 als nicht modelliert genannt |
| F11 | Eingabe `zugestimmt`; Frage nennt die Annahme |
| F12 | `nachbeschauNoetig` verlangt Bescheid und Fristablauf, Ermessen ist `offen`; LVwG-S-533/001-2025 zitiert; Bedeutung von `…Behoben` im Docstring |
| Klasse 4 | Docstrings, Satzname `ausbrennen_nie_bei_witterung`, Fassung des BLRG berichtigt |
