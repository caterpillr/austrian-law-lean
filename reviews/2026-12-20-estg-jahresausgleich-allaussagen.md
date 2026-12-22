# Review: EStG Jahresausgleich, Allaussagen (§§ 72 bis 74 EStG 1988), 20. 12. 2026

Geprüft: `AustrianLawLean/EStG/JahresausgleichAllaussagen.lean` und `AustrianLawLean/Fragen/JahresausgleichAllaussagen.lean` gegen den unveränderten `AustrianLawLean/EStG/Jahresausgleich.lean`, den RIS-Text von § 72 (`NOR12051440`), § 73 (`NOR12052255`) und BAO § 108 (`NOR12043881`, Fassung 20. 12. 2026, über `ris_gate.py`) sowie `Grundlagen/Fristende.lean`.

Gebaut: `lake build AustrianLawLean.EStG.JahresausgleichAllaussagen AustrianLawLean.Fragen.JahresausgleichAllaussagen --wfail` ist grün. Ein Lauf von `tools/mutiere.py` wurde nicht gemacht; die Mutanten unten sind gedanklich gegen die Sätze geprüft. `tools/stellen.py` wurde einmal gelaufen (siehe Fund 6).

## Gesamteindruck

Die Sätze sind überwiegend richtig und tragen, was ihre Namen sagen. Das gilt für `erstattung_gdw`, `keineDifferenz_gdw`, `vorschreibung_gdw`, `amtswegig_grenze_genau` (Summe „übersteigt“, also `<` und nicht `≤`), `antragRechtzeitig_gdw_jahr`, `lohnzettelFrist_gdw` und `austauschAntrag_gdw`. Auch `siebentel_schranken` stimmt mit der Rundung der Definition überein. Der Deckel des § 73 Abs 3 Satz 4 wird richtig gelesen („nicht höher als der 120 000 S übersteigende Betrag“). Die Lesart „Arbeitgeber vor Veranlagung“ ist nach dem Wortlaut von § 72 Abs 4 gedeckt (Abs 4 nennt nur „Abs. 2 oder 3“). Die Aussage „Vorschreibung 0 ohne Summenüberschuss“ ist im Docstring und im Befund als Modelleigenschaft markiert, aber nicht weit genug (Fund 2). Die Funde unten betreffen vor allem Überbehauptungen in Kopf und Fragen, eine unvollständig behandelte Lesart und Lücken bei den Mutanten.

## Klasse 1 (falsche Aussage, Modell oder Beweis trägt nicht)

Keine. Alle Sätze sind bewiesen und stimmen mit den Definitionen und dem Wortlaut überein, soweit er geprüft wurde.

## Klasse 2 (Modell oder Satz bildet den Text nicht oder nur zufällig ab; Lesart nicht ehrlich geführt)

**2.1 Fristverschiebung nur bei der Antragsfrist, die anderen Fristen stehen als feststehend da** (`EStG/JahresausgleichAllaussagen.lean`: `antragRechtzeitigW`, `lohnzettelFrist_gdw`, `austauschAntrag_gdw`, Befund „Fristen für jedes gültige Datum“, Beispiel `lohnzettelFristAbs3 2026 ⟨2027, 1, 31⟩`).
Das Modul führt für die Antragsfrist (§ 72 Abs 2) beide Lesarten zu § 108 Abs 3 BAO. Dieselbe Frage stellt sich aber bei den beiden anderen Tagesfristen, und dort sagt der Befund fest: „31. Jänner und 31. März sind jeweils der letzte Tag“.
* Der 31. Jänner 2027 ist ein Sonntag. Das Beispiel `lohnzettelFristAbs3 2026 ⟨2027, 1, 31⟩` liegt genau auf diesem Tag.
* Der 31. März 2024 ist Ostersonntag (`austauschAntragRechtzeitig`, § 74 Abs 5 Satz 2).
* `lohnzettelFrist_gdw` und `austauschAntrag_gdw` beweisen „genau dann“ nur für die Lesart ohne Verschiebung.

Das verstößt gegen die Regel „Fristen: Rahmen, Beginn, Richtung“ und gegen „Offene Lesarten nicht im Code entscheiden“. Entweder gilt die Lesart für alle drei Fristen (je ein `…W` mit einem Beispiel am Sonntag), oder die Docstrings und der Befund sagen ausdrücklich, dass die Lesart für sie nicht geführt wird und die Sätze nur für die Lesart ohne Verschiebung gelten. Die Zeile „Annahmen: … kein Feiertagskalender außer im Beispiel `antragRechtzeitigW`“ genügt dafür nicht, weil der Befund davor „jeweils der letzte Tag“ ohne Einschränkung sagt.

**2.2 Lesart zu § 108 Abs 3 BAO: Darstellung als offene Lesart ist vertretbar, aber nicht belegt und nicht sauber benannt** (`antragRechtzeitigW`, Kopf „Spannungen“, `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`).
* Der Wortlaut von § 108 Abs 3 Satz 2 BAO stimmt mit dem Zitat im Kopf überein (geprüft gegen `NOR12043881`). Er spricht ohne Einschränkung vom „Ende einer Frist“. Dass die EStG-Antragsfrist darunter fällt, ist nicht abwegig, sondern naheliegend. Als offene Lesart bleibt sie nur dann vertretbar, wenn die Frage der Anwendbarkeit (Verfahrensfrist, materiell-rechtliche Frist) wirklich offen ist. Das Modul belegt das nicht. Im Kopf steht „keine Rechtsprechung gelesen“. Die in dieser Prüfung abgefragten VwGH-Rechtssätze zu BAO § 108 (89 Treffer, die ersten zehn gelesen) betreffen Abs 4 (Postlauf) und die Einlaufstelle, nicht Abs 3. Ergebnis: Die Darstellung als offene Lesart ist zulässig (konservativ), der Kopf sollte aber sagen, dass Abs 3 zu den Antragsfristen des § 72 nicht gesucht wurde, und die Spannungs-Zeile „Der Text des EStG sagt es nicht“ um „§ 108 Abs 3 BAO nennt keine Ausnahme für materiell-rechtliche Fristen; ob er hier gilt, ist nicht belegt“ ergänzen.
* Die Berechnung nimmt `fristendeAvg33` (Regel § 33 Abs 2 AVG, Kalender mit Karfreitag) als Ersatz für § 108 Abs 3 BAO. Die Aufzählung (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember) ist in beiden Texten gleich, der Docstring nennt aber nur die BAO-Stelle. Er sollte den Ersatz benennen („gerechnet mit der Regel von § 33 Abs 2 AVG, deren Aufzählung der von § 108 Abs 3 BAO entspricht“). Der Rahmen ist damit nicht als Parameter geführt.
* Es fehlt ein Allsatz zur `…W`-Sicht. Der Kopf behauptet „bis zum rechnerischen Ende `ja`, nach dem verschobenen `nein`, dazwischen `offen`“, bewiesen sind aber nur Beispiele für 2026 und 2027. Vorschlag: `antragRechtzeitig kj d = true ↔ antragRechtzeitigW kj d = .ja` und `antragRechtzeitigW kj d = .nein → antragRechtzeitig kj d = false`, jeweils für gültige Daten.
* Das Beispiel selbst stimmt: der 31. 12. 2028 ist ein Sonntag, der 1. 1. 2029 ein Feiertag (Montag), der nächste Werktag ist der 2. 1. 2029.

**2.3 Nebenbehauptung „Vorschreibung 0“ nennt die Gegen-Lesart nicht** (`vorschreibung_null_ohne_summenueberschuss`, `vorschreibung_gdw`, Befund Gegenüberstellung).
Die Markierung als Modelleigenschaft ist da: Docstring und Befund sagen „Folge der Rechenform (Abzug in `Nat`) und kein Text des Gesetzes“. Das beantwortet Punkt (3) des Auftrags überwiegend mit Ja. Es fehlt aber die ehrliche Gegenlesart. § 73 Abs 3 Satz 4 begrenzt nur bei Bezügen „im Sinne des § 72 Abs. 3 Z 1 und 2“, und diese Ziffern verlangen eine Summe über 120 000 S. Bei `some t` mit `t ≤ 120000` ist die Voraussetzung des Deckels nicht erfüllt. Nach dem Wortlaut gälte der Deckel dann gar nicht, es bliebe der volle Unterschied, nicht `0`. Das Modell liefert `0`. Das ist eine Eingabe, die der Text nicht vorsieht (Docstring sagt das), aber der Satz zementiert das Ergebnis `.vorschreibung 0` und trägt zusätzlich ein `example`. Vorschlag: Name und Docstring sollen es als „Rechenform, Gegenlesart: Deckel entfällt“ kennzeichnen, oder der Satz entfällt und die Eingabe `some t` mit `t ≤ grenze` wird im Modul `Jahresausgleich` als Fehleingabe behandelt (eigener Ausgang). Der erste Befund-Satz „Vorschreibung genau dann, wenn sie niedriger ist“ gilt für diesen Fall nur im Modell.

**2.4 `kuerzungen_vollstaendig` und die Aussage „wer kürzt, ändert nichts“ beweisen nichts über den Text** (`kuerzungen_vollstaendig`, `unterschiedsbetrag_eq`, Befund Kürzungen, Frage `frage_wer_kuerzt`).
`wer` ist eine totale Funktion in einen Typ mit zwei Elementen, also gehört jede Kürzung für jede beliebige Definition von `wer` zu genau einer Stelle. Der Satz gilt unabhängig davon, ob `wer` § 73 Abs 2 Z 1 und Z 2 richtig abbildet. Ein Mutant, der `wer` für `.sonderausgaben`, `.aussergewoehnlicheBelastungen`, `.landarbeiterfreibetrag` oder `.betraegeNach62Abs2` ändert, überlebt alle neuen Sätze und auch alle Beispiele des Basismoduls (dort sind nur `werbungskosten`, `freibetrag105`, `pauschbetraege`, `kirchenbeitraege` und `berufsverbandsbeitraege` festgelegt). Gerade die Zuordnung ist der Inhalt des Gesetzestextes; ein Satz `∀ k, wer k = .finanzamt ↔ k ∈ [Z 1-Posten]` fehlt. Der Satz „Wer kürzt, ändert den Unterschiedsbetrag nicht“ steht in der Gleichung rechts nicht, weil `wer` dort nicht vorkommt; das ist Rechenform, nicht Recht.

**2.5 Gate `tools/stellen.py` meldet einen Fehler im neuen Modul** (`@nicht-modelliert p72/abs3/s1/satz3` im Kopf).
Meldung: „Kurzform 'p72/abs3/s1/satz3', aber der Kopf nennt 2 Gesetzesnummern; Schlüssel mit Gesetzesnummer schreiben“. Der Kopf nennt `10004570` (EStG) und `10003940` (BAO). Mit Gesetzesnummer schreiben (`10004570/p72/abs3/s1/satz3`) oder die BAO-Nummer aus der „Fassung“-Zeile nehmen. Außerdem zieht der erste Tag das Modul in die Prüfung der Stellen (alle Paragraphen aus der Fassungszeile gelten als beansprucht); ein reines Sätze-Modul mit nur diesem Tag ist dafür nicht gedacht. Entweder trägt es `@key`-Tags für seine Sätze, oder der `@nicht-modelliert`-Tag gehört nur in `Jahresausgleich.lean`.
(Die übrigen Fehler derselben Ausgabe betreffen fehlende Texte im Zwischenspeicher des Basismoduls und sind kein Fund.)

## Klasse 3 (Name, Überschrift, Befund oder Frage sagt mehr als der Beweis)

**3.1 Befund nennt einen Satz, den es nicht gibt:** Im Abschnitt „Fristen für jedes gültige Datum“ steht `belege_nie_nein`. Im Modul gibt es nur `offene_ausgaenge_nie_nein`. Der Bau der Webseite meldet unaufgelöste Namen in Code-Schrift als Fehler.

**3.2 Abschnitt „Mutationstest“ behauptet mehr, als belegt ist.** „Die Sätze scheitern an den Zahlen 120 000, 100, 6 und 12 der Definitionen, was die Beispiele im selben Modul an beiden Seiten belegen.“
* Die 100 S (`festsetzungUnterbleibt`, § 72 Abs 5) kommen in keinem neuen Satz vor.
* Die 12 (`monatsteil`): `monatsteil_mono` gilt auch für `/ 13` oder `/ 11`; nur `monatsteil_zwoelf` im Basismodul bricht.
* Die `example`-Zeilen sind überwiegend Anwendungen desselben Satzes (z. B. `antragRechtzeitig_gdw_jahr … (by decide)`), keine unabhängigen Beispiele.
Entweder `tools/mutiere.py` laufen lassen und das Ergebnis eintragen, oder den Absatz auf das Belegte kürzen („nicht ausgeführt“).

**3.3 `antragRechtzeitig_gdw_jahr` und `lohnzettelFrist_gdw` rechnen auch Daten vor dem Kalenderjahr als rechtzeitig.** Die Bedingung `d.jahr ≤ kj + 2` (Antrag) und `d.jahr ≤ kj ∨ …` (Lohnzettel) schließt Daten vor `kj` ein (Antrag für 2026 im Jahr 2020). Der Docstring von `lohnzettelFrist_gdw` sagt „im Kalenderjahr selbst oder im Jänner des Folgejahres“, das Theorem sagt „oder früher“. Das ist harmlos, aber der Docstring ist enger als der Beweis; „genau dann, wenn“ mit „früher oder gleich“ benennen. Die Überschrift „für jedes gültige Datum“ stimmt mit den Voraussetzungen überein (diese verlangen weniger als gültig).

**3.4 Fragen, die über den Beweis hinausgehen** (`Fragen/JahresausgleichAllaussagen.lean`):
* **`frage_zwei_arbeitgeber_summe`:** Der Teilsatz „Mit 120 001 S ja“ beantwortet die Frage „Führt das Finanzamt den Jahresausgleich von Amts wegen durch?“, bewiesen ist aber nur `amtswegig = true` (die Voraussetzungen von Abs 3). Ob das Finanzamt durchführt, entscheidet `zustaendigkeit` (Abs 1: Arbeitgeber geht vor; Abs 4: bei Veranlagung unterbleibt es). Bei gleichzeitigen Bezügen kommt Abs 4 durchaus in Betracht. Antwort anpassen: „Die Voraussetzungen des Abs 3 Z 1 liegen vor; ob das Finanzamt tätig wird, hängt noch von Abs 4 und Abs 1 ab“. Außerdem spricht die Frage von „verdient“, Z 1 meint die Summe der steuerpflichtigen Einkünfte; die Annahme gehört in die Antwort.
* **`frage_antrag_zweitfolgendes_jahr`:** Die erste Hälfte der Antwort („ab 1. Jänner des dritten Folgejahres nein“) steht im Widerspruch zur Lesart weiter unten (1. und 2. Jänner 2029 `offen`). Die Antwort auf die gestellte Frage (Antrag im Dezember: Ja) trägt unter jeder Lesart; die Aussage „ab 1. Jänner nein“ nur ohne Verschiebung. Umformulieren: „ab dem 1. Jänner: nach dem Modell ohne Verschiebung nein, bei Fristende auf einem freien Tag offen“.
* **`frage_wer_kuerzt`:** Die Frage „Macht es für das Ergebnis einen Unterschied, wer was abzieht?“ ist mit „Nein, im Modell nicht“ nur für die Rechenform richtig (Fund 2.4). Das Gesetz knüpft an die Stelle an: Z 1 gilt für das Finanzamt, Z 2 für den Arbeitgeber, und welche Posten bei einem Jahresausgleich des Arbeitgebers nach Abs 1 überhaupt berücksichtigt werden (Werbungskosten verweist Abs 2 Z 3 auf den Antrag beim Finanzamt), ist im Modell nicht abgebildet. Die Antwort sollte das sagen und die Frage enger fassen („Ändert sich der Unterschiedsbetrag, wenn derselbe Posten bei der anderen Stelle steht?“).
* Kopf der Fragen-Datei: „Fassung vom 15. Dezember 2026“, das Hauptmodul nennt den 20. Dezember 2026. Angleichen.

## Klasse 4 (Prosa, Wortlaut, Vollständigkeit)

* **4.1** `arbeitgeber_nur_ohne_stoerung`: Docstring „keine Lohnsteuerkarte mit Ordnungszahl vorgelegt“, das Feld lautet `lohnsteuerkarteOhneOrdnungszahl = true`, also „eine Karte ohne Ordnungszahl wurde vorgelegt“. Das ist enger als „keine Karte mit Ordnungszahl“ (auch „keine Karte vorgelegt“ wäre das). Wortlaut des Textes: „eine Lohnsteuerkarte ohne Ordnungszahl vorgelegt wurde“. Den Docstring angleichen.
* **4.2** `arbeitgeber_vor_veranlagung` ist die Richtung `.2` von `zustaendigkeit_arbeitgeber_gdw`; die Fassung „Lesart“ ist gedeckt (Wortlaut von Abs 4), aber der Satz zeigt die andere Lesart (`.unterbleibt`) nicht an einem Beispiel, wie es die Regel für fest verdrahtete Lesarten verlangt. Ein `example` mit einer Definition `zustaendigkeitAbs4AuchFuerAbs1` (oder ein Hinweis auf die Gegenlesart mit einem Satz) wäre ehrlicher.
* **4.3** `monatsteil_mono`: Docstring „Abrunden auf zwölftel verkleinert nie die Reihenfolge“ ist unklar; gemeint: Monatsteil ist monoton im Unterschiedsbetrag. Kein Befund bezieht sich darauf.
* **4.4** Der Kopf nennt das Modul „für alle Eingaben“, aber es fehlen Allaussagen zu `antragsgrund` (nur Beispiele im Basismodul), `gilltAlsAntrag`, `festsetzungUnterbleibt` (§ 72 Abs 5), `einzubeziehen` und `lohnsteuerkarteVorzulegen` (§ 74 Abs 4). Entweder ergänzen oder im Kopf unter „Nicht abgedeckt“ nennen.
* **4.5** Die Rundung des Siebentels steht im Docstring als Lesart („Rundung ist Lesart“), im Befund „Siebentel“ aber als Tatsache („Das Siebentel ist abgerundet“). Im Befund „Lesart“ ergänzen.
* **4.6** `antragRechtzeitigW_beispiel_2026`: Der Docstring wiederholt „am 3. Jänner 2029 `nein`“ doppelt; die Tabelle der Tage kürzen.

## Lücken bei den Mutanten (gedanklich geprüft)

| Mutation | Fängt sie ein neuer Satz? |
|---|---|
| `wer` für `.sonderausgaben`, `.aussergewoehnlicheBelastungen`, `.landarbeiterfreibetrag`, `.betraegeNach62Abs2` vertauscht | Nein (auch das Basismodul nicht); Fund 2.4 |
| `monatsteil`: `/ 12` zu `/ 13` | Nur `monatsteil_zwoelf` im Basismodul; `monatsteil_mono` bleibt grün |
| `festsetzungUnterbleibt`: `≤ 100` zu `≤ 101` | Nur das Basismodul (`festsetzung_grenze`); kein neuer Satz |
| `beitraegeZuBeruecksichtigen`: `.ja` mit `.offen` vertauscht | Nicht `offene_ausgaenge_nie_nein` (prüft nur `≠ .nein`), nur das Basismodul |
| `ausgleich`: `min` zu `max`, Grenze 120 000 zu 120 001, `<` zu `≤` in einem der Zweige | Ja (`vorschreibung_gdw`, `erstattung_gdw`) |
| `amtswegig`: `<` zu `≤`, `&&` zu `||`, `!antragGestellt` oder `!veranlagungDurchzufuehren` weggelassen | Ja (`amtswegig_grenze_genau`, `amtswegig_mit_antrag_nur_summe`, `amtswegig_ohne_summe`) |
| `zustaendigkeit`: Reihenfolge der Zweige vertauscht | Ja (`arbeitgeber_vor_veranlagung`, `unterbleibt_bei_veranlagung`, `amtswegig_vorrang_vor_antrag`) |
| `antragsfristEnde`: `kj + 2` zu `kj + 1`, 31 zu 30 | Ja (`antragRechtzeitig_gdw_jahr`) |
| `lohnzettelFristAbs3`, `austauschAntragRechtzeitig`: Monat oder Tag geändert | Ja (`lohnzettelFrist_gdw`, `austauschAntrag_gdw`) |
| `siebentelAlsFesterBezug`: 7, 6 oder 100 geändert | Ja (`siebentel_schranken`) |

## Zu den fünf Prüfpunkten im Auftrag

1. **Namen und Docstrings:** `_gdw` steht überall bei echten Äquivalenzen (`vorschreibung_gdw`, `erstattung_gdw`, `keineDifferenz_gdw`, `zustaendigkeit_arbeitgeber_gdw`, `antragRechtzeitig_gdw_jahr`, `lohnzettelFrist_gdw`, `austauschAntrag_gdw`, `amtswegig_grenze_genau`). „nie“ in `offene_ausgaenge_nie_nein` und `austauschWaehrendJahr_nie_ja` ist mit Allquantor bewiesen. Die Annahmen zu gültigen Daten (Monat ≤ 12, Tag ≤ 31) stehen als Voraussetzungen im Satz, nicht versteckt. Überbehauptungen: Funde 2.1, 2.4, 3.1, 3.2.
2. **Gesetzestext:** Summengrenze (§ 72 Abs 3 Z 1 und Z 2 „übersteigt“), Deckel (§ 73 Abs 3 Satz 4), Fristende 31. 12. des zweitfolgenden Jahres, 31. Jänner und 31. März stimmen mit dem RIS-Text überein. Die Lesart „Arbeitgeber vor Veranlagung“ ist vom Wortlaut von Abs 4 gedeckt. Die offene Lesart zu § 108 Abs 3 BAO ist vertretbar, aber nicht belegt (Fund 2.2) und nur für eine von drei Fristen geführt (Fund 2.1).
3. **„Vorschreibung 0“:** Als Modelleigenschaft markiert, aber ohne die Gegenlesart „Deckel entfällt“ (Fund 2.3).
4. **Fragen:** Alle Beweise tragen, aber drei der Antworten sind weiter gefasst als der Beweis (Fund 3.4).
5. **Mutanten:** Siehe Tabelle; Lücke bei `wer`, `monatsteil` und `festsetzungUnterbleibt` im neuen Modul.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Befund und Docstrings: 31. Jänner und 31. März ausdrücklich „ohne Verschiebung“; Hinweis auf den Sonntag 31. 1. 2027. |
| 2.2 | Docstring von `antragRechtzeitigW` und Wortlautfrage nennen `fristendeAvg33` als Ersatz und die nicht belegte Anwendbarkeit; Suche (10 VwGH-Treffer, Abs 4) vermerkt. Kein Allsatz zur `…W`-Sicht (nur Beispiele). |
| 2.3 | Wortlautfrage zum Deckel nach Satz 4 ergänzt (Gegenlesart: voller Unterschied); `0` als Eigenschaft der Rechenform gekennzeichnet. |
| 2.4 | `wer_zuordnung` (ausgewiesen als Entfaltung) fixiert alle neun Zuordnungen; Befund sagt, dass die Aussage für jede Zuordnung gilt. |
| 2.5 | Tag in Langform `10004570/p72/abs3/s1/satz3`. |
| Klasse 3 | Satzname `offene_ausgaenge_nie_nein` korrigiert; Abschnitt Mutationstest ehrlich neu gefasst; Docstrings zu Datumssätzen (frühere Daten zählen); Fragen 1 bis 3 und Fassungsdatum angepasst; Siebentel-Rundung als Lesart. |
| Klasse 4 | Docstring `arbeitgeber_nur_ohne_stoerung` und `monatsteil_mono` korrigiert; Gegenlesart-Beispiel zu `arbeitgeber_vor_veranlagung`. Allaussagen zu `antragsgrund`, `gilltAlsAntrag`, `festsetzungUnterbleibt`, `einzubeziehen`, `lohnsteuerkarteVorzulegen` bleiben offen (Folgepaket). |
