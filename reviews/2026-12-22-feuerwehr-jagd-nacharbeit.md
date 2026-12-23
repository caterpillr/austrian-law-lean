# Review: Feuerwehrgesetze (Burgenland, Salzburg, Tirol, Wien) und Jagdgesetze (Salzburg, Kärnten, Wien), Nacharbeit

Unabhängige semantische Gegenprüfung vom 22. Dezember 2026 gegen die lokal vorliegenden RIS-Texte. Geprüft ist der Stand
der Module unter `AustrianLawLean/{BgldFwG,SbgFwG,TirLFG,WrFwG,SbgJagdG,KtnJG,WrJagdG}/`, der Fragen
`Fragen/{Feuerwehr,Jagdgesetze}.lean` und des Falls `Faelle/Feuerwehreinsatz.lean`. Es wurde nichts gebaut und keine
Rechtsprechung neu abgefragt. Keine Rechtsauskunft.

## Ergebnis

| Klasse | Bedeutung | Funde |
|---|---|---|
| 1 | Ergebnis in der falschen Richtung | keine |
| 2 | Widerspruch zum Wortlaut | 3 |
| 3 | überzogen oder Lesart nicht ausgewiesen | 12 |
| 4 | kosmetisch | 10 |

## Klasse 2

### 2.1 Salzburg: unentgeltliche Hilfe ohne Ersuchen

* **Datei:** `AustrianLawLean/SbgFwG/Kosten.lean`, `kostentraeger`, `kostentraeger_beispiele`.
* **Text:** § 34 Abs 2: Die unentgeltliche Hilfeleistung bis 30 Kilometer besteht über Anforderung.
* **Modell:** Der Zweig bis 30 km liest `ersucht` nicht. `kostentraeger 30 false .nein .nein` ergibt `some .unentgeltlich`, und
  der Satz behauptet das. Docstring und Befund sagen dagegen, wer ohne Ersuchen die Kosten trägt, sage § 34 nicht.
* **Vorschlag:** Im ersten Zweig das Ersuchen (die Anforderung) verlangen, sonst `none`; Beispiele anpassen und den Fall ohne
  Ersuchen bei 30 km als Gegenbeispiel aufnehmen.

### 2.2 Frage zur Jahresjagdkarte mit 16 sagt das Gegenteil

* **Datei:** `AustrianLawLean/Fragen/Jagdgesetze.lean`, `frage_sbg_16_jahresjagdkarte`.
* **Text:** § 42 Abs 2: Ausstellen nur, wenn die Voraussetzungen vorliegen.
* **Modell:** Die Antwort sagt, § 42 Abs 2 nenne die Voraussetzungen, unter denen nicht ausgestellt werden darf, ‚und diese
  sind bei Ihnen erfüllt‘. Gelesen heißt das: Die Verweigerung trifft zu. Der Satz beweist `voraussetzungen42 … = ja`.
* **Vorschlag:** ‚§ 42 Abs 2 nennt notwendige Voraussetzungen; bei Ihnen fehlt keine davon. Ob ein Anspruch auf die Karte
  besteht, sagt das Modell nicht.‘

### 2.3 Wien: ‚offen, solange eine Wertung offen ist‘

* **Datei:** `AustrianLawLean/WrFwG/Mitglieder.lean`, Befund ‚Feststehend schlägt offen‘ im Kopf.
* **Text:** § 5 Abs 4: Jede Aufnahmevoraussetzung ist notwendig.
* **Modell:** Richtig gerechnet (eine verneinte Wertung oder ein fehlender Wohnsitz ergibt `nein`). Der Befund behauptet aber,
  ohne feststehende Verurteilung bleibe das Ergebnis offen, solange eine der beiden Wertungen offen ist. Bei Eignung `nein`
  und Leumund `offen` ist es `nein`.
* **Vorschlag:** ‚… sonst, wenn auch keine andere Voraussetzung fehlt und keine Wertung verneint ist, …‘.

## Klasse 3

### 3.1 Burgenland: ‚Ganz kostenfrei sind nur Erstmaßnahmen und Rettung‘

* **Dateien:** `BgldFwG/Kosten.lean`, Befund zu `kostenfolge_keine_gdw`; `Fragen/Feuerwehr.lean`, `frage_bgld_brand`.
* **Text:** Die Kostenfreiheit steht in § 64 Abs 1; Abs 2 und Abs 3 regeln weitere Fälle, Abs 3 den Ersatz durch den, der
  den Einsatz vorsätzlich oder grob fahrlässig verursacht hat.
* **Modell:** `Anlass.kostenfolge` bildet nur Abs 1 ab. Befund und Antwort (‚nur für die verbrauchten Sondereinsatzmittel‘)
  sagen die Einschränkung nicht. Der Satz selbst ist als ‚Ausgewiesen (entfaltet die Definition)‘ markiert, trägt aber einen
  Befund.
* **Vorschlag:** Befund auf § 64 Abs 1 beschränken; in der Frage die Annahme nennen, dass der Brand nicht vorsätzlich oder
  grob fahrlässig verursacht wurde (Abs 3).

### 3.2 Burgenland: Voraussetzung ‚über Aufforderung‘ fehlt

* **Datei:** `BgldFwG/Kosten.lean`, `gemeindeErsetztSondermittel`.
* **Text:** § 64 Abs 4 knüpft den Ersatz auch an die Aufforderung.
* **Modell:** Drei Tatsachen (pflichtbereichsfremd, angeordnet, kein ersatzpflichtiger Dritter); die Aufforderung fehlt und ist
  nicht als Annahme genannt.
* **Vorschlag:** Als Eingabe ergänzen oder im Docstring und unter ‚Nicht modelliert‘ ausweisen.

### 3.3 Burgenland: Aufnahme Minderjähriger

* **Datei:** `BgldFwG/Mitglieder.lean`, `aufnahme`.
* **Text:** § 41 Abs 2 verlangt bei Minderjährigen die schriftliche Zustimmung.
* **Modell:** `ja` für 16- und 17-Jährige ohne Zustimmung; der Docstring fragt ‚Darf die Person … aufgenommen werden?‘. Die
  Lücke steht nur unter ‚Nicht modelliert‘.
* **Vorschlag:** Zustimmung als Eingabe aufnehmen (in Wien ist sie modelliert), sonst den Docstring auf § 41 Abs 3
  einschränken.

### 3.4 Fall Feuerwehreinsatz: Ländervergleich ungleich

* **Datei:** `Faelle/Feuerwehreinsatz.lean`, Befunde ‚Mindestalter‘ und ‚Kosten des Auspumpens‘, `keller_kosten`.
* **Modell:** Die Zustimmungspflicht für die 16-jährige Person A wird nur bei Wien genannt, obwohl sie auch im Burgenland gilt
  (§ 41 Abs 2); der Satz ‚in Salzburg und im Burgenland erfüllt‘ lädt zum Schluss ein, dort sei nichts weiter nötig. Beim
  Auspumpen ‚nachdem die unmittelbare Gefahr beseitigt ist‘ wird nur die Wiener Einordnung als **Anwendung** ausgewiesen. Dass
  das spätere Auspumpen in Tirol noch ein Einsatz ‚bei Elementarereignissen‘ ist, ist ebenso eine Anwendung.
* **Vorschlag:** Zustimmung auch beim Burgenland nennen; die Tiroler Einordnung als Anwendung kennzeichnen und ‚nach dem
  Wortlaut niemand‘ entsprechend abschwächen.

### 3.5 Tirol: ‚endet immer am 31. Dezember‘

* **Dateien:** `TirLFG/Mitglieder.lean`, Befund zu `aktivdienst_jahresende`; `Fragen/Feuerwehr.lean`, `frage_tirol_aktivdienst`.
* **Text:** § 17 Abs 1: Der aktive Dienst endet ‚jedenfalls‘ mit Ablauf des Jahres des 65. Lebensjahres. Das ist der späteste
  Zeitpunkt, kein einziger.
* **Modell:** ‚Endet immer am 31. Dezember … alle in einem Jahr Geborenen scheiden am selben Tag aus‘; die Antwort ‚Ja am
  31. Dezember 2027‘ setzt voraus, dass der Dienst nicht früher aus anderem Grund geendet hat.
* **Vorschlag:** ‚spätestens‘ schreiben und die Annahme in der Frage nennen.

### 3.6 Tirol: Schlüsselsatz entfaltet nur die Verknüpfung

* **Datei:** `TirLFG/Kosten.lean`, `ausruecken_ohne_grund`.
* **Modell:** `verursacherErsatz w .ja = .ja` ist `oder w ja = ja`. Ein Anlass kommt in der Aussage nicht vor, ‚auch bei einem
  Brandalarm‘ ist nicht bewiesen, sondern folgt daraus, dass die Funktion keinen Anlass liest. Der Satz ist nicht als
  ausgewiesen markiert und steht in Befund und Modultabelle.
* **Vorschlag:** Als ‚Ausgewiesen‘ kennzeichnen und in der Modultabelle durch einen Satz mit Gehalt ersetzen, oder eine
  Funktion über Anlass und beide Wertungen formulieren und darüber beweisen.

### 3.7 Salzburg: Befund zum Verschuldensersatz zu weit

* **Datei:** `SbgFwG/Kosten.lean`, Befund ‚Mindestens der Tarif‘, `tarifErsatz`.
* **Text:** § 37 Abs 5: Verlangt werden kann der Ersatz der Kosten, die nach Abs 3, nach § 39 oder nach § 19 Abs 2 der
  Feuerpolizeiordnung entstanden sind; ‚zumindest der Tarif‘ ist heranzuziehen.
* **Modell:** Der Befund lässt die Beschränkung auf diese Kosten weg (sie steht nur im Zitat im Kopf). Unter dem Tarif ergibt
  das Modell `offen`, während ‚zumindest‘ eine Untergrenze nennt.
* **Vorschlag:** Die Kostenarten im Befund nennen. Für die Forderung unter dem Tarif entweder `nein` oder begründen, warum
  ‚zumindest … heranzuziehen‘ das offen lässt.

### 3.8 Salzburg: ‚Ja‘ zum aktiven Dienst nach Alter allein

* **Datei:** `Fragen/Feuerwehr.lean`, `frage_salzburg_aktivalter`.
* **Modell:** Gefragt ist, ob die Person in den aktiven Dienst kann; bewiesen ist nur § 7 Abs 1 lit a (Alter). Die Antwort
  nennt das, beginnt aber mit ‚Ja‘ und spricht die übrigen Voraussetzungen nur teilweise an.
* **Vorschlag:** ‚Die Altersvoraussetzung ja; ob Sie aufgenommen werden, hängt von den übrigen Voraussetzungen ab.‘

### 3.9 Burgenland: Wahltermin, firmes ‚Nein‘ am Montag nach einem Sonntag

* **Datei:** `Fragen/Feuerwehr.lean`, `frage_bgld_wahltermin`.
* **Modell:** Der 28. Februar 2027 ist ein Sonntag; für den 1. März antwortet das Modell mit ‚Nein‘. Bei anderen Fristenden an
  freien Tagen ergibt dieses Paket `offen`. Für die Nichtverschiebung spricht, dass die Periode an den letztmöglichen
  Wahltermin anschließt, die Lesart ist aber nicht genannt.
* **Vorschlag:** Als Lesart (keine Verschiebung eines Wahlfensters) im Docstring ausweisen.

### 3.10 Salzburg: unplausible Annahme zum Waffenrecht

* **Datei:** `Fragen/Jagdgesetze.lean`, `frage_sbg_16_jahresjagdkarte`.
* **Text:** § 11 Abs 1 WaffG (so auch in `WaffG/Dokumente.lean` zitiert) verbietet Menschen unter 18 den Besitz von Waffen;
  Ausnahmen bewilligt die Behörde ab 16 (Abs 2). § 42 Abs 2 Z 3 verlangt die erforderliche Bewilligung.
* **Modell:** Die Frage nimmt für eine 16-jährige Person an, für den Besitz von Jagdwaffen sei keine Ausnahmebewilligung nötig
  (`beispielBewerber` setzt `waffenAusnahmeNoetig := false`).
* **Vorschlag:** In Frage und Satz annehmen, dass die Bewilligung nötig ist und vorliegt.

### 3.11 Kärnten: Lesart zum Waffengesetz ohne Gegenstück

* **Datei:** `KtnJG/Jagdkarte.lean`, `keinesfallsNichtVerlaesslich`, `keinesfallsNichtVerlaesslichEng`.
* **Text:** § 37 Abs 4 lit b: ‚… oder des Waffengesetzes bzw. vergleichbarer gesetzlicher Bestimmungen eines anderen Staates
  oder wiederholt wegen anderer Übertretungen …, wenn … zu befürchten ist‘.
* **Modell:** Die Bestrafung nach dem Waffengesetz braucht die Prognose (als Annahme genannt). Ebenso vertretbar ist, dass sie
  wie die erste Gruppe ohne Prognose genügt. Beide vorhandenen Funktionen verlangen bei `litBWaffen` die Prognose, kein Satz
  zeigt den Unterschied.
* **Vorschlag:** Die dritte Lesart als Vergleichsfunktion mit Trennungssatz ergänzen oder bei fehlender Prognose `offen`
  liefern.

### 3.12 Salzburg Jagd: Aussage über den Zweck ohne Beleg

* **Datei:** `SbgJagdG/Jagdkarte.lean`, Befund ‚Offen: Tilgung und beschränkte Auskunft‘.
* **Modell:** ‚nach dem Zweck läge „und“ näher‘. Ein Beleg (Materialien oder Rechtsprechung) ist nicht angegeben.
* **Vorschlag:** Streichen oder als eigene Vermutung ohne Beleg kennzeichnen; das offene Ergebnis bleibt.

## Klasse 4

1. `BgldFwG/Mitglieder.lean`, Befund zu `periodenende_lesarten`: Die Lesarten trennen sich laut Satz auch bei der Wahl 2026,
   die kein Schaltjahr ist (das Periodenende 2032 ist eines). ‚Bei einer Wahl im Schaltjahr‘ berichtigen; ‚nur außerhalb des
   Zyklus‘ ist nur für 2027 und 2033 bewiesen.
2. `BgldFwG/Kosten.lean`, Befund zu den Fristen: ‚innerhalb eines Jahres‘ betrifft die Einsätze im örtlichen Rahmen
   (§ 65 Abs 1); das dazuschreiben.
3. `Fragen/Feuerwehr.lean`, `frage_bgld_vorstrafe`: Unter den übrigen Voraussetzungen fehlen das Mindestalter von 16 Jahren
   und die Zustimmung bei Minderjährigen.
4. `SbgJagdG/Jagdkarte.lean`, Kopf ‚Übergangsrecht‘: ‚§ 161 ff. Abs 7‘ soll ‚§ 161 Abs 7‘ heißen.
5. `SbgJagdG/Jagdkarte.lean`, Docstring `gastkarte`: ‚Sind Alter, Jagdkarte und Verweigerungsgründe erfüllt (`ja`)‘ heißt
   gemeint ‚und liegt kein Verweigerungsgrund vor‘.
6. `KtnJG/Jagdkarte.lean`, ‚Nicht modelliert‘: Nach Anlage 1 gelten die alten Jagdkarten ‚bis zu ihrem Ablauf‘; der Zusatz
   fehlt. Docstring `jagdkarte` (ebenso `landesjagdkarte` in Wien) sagt ‚darf ausgestellt werden‘, wo der Text eine Pflicht
   zur Ausstellung enthält.
7. `WrJagdG/Jagdkarte.lean`: `ohne_verurteilung_ja` überschreibt `litD := false` mit dem Wert, den der Musterfall schon hat,
   und sagt nichts über Verurteilungen. § 51 Abs 5 (Verweigerung von Gastkarten) fehlt unter ‚Nicht modelliert‘.
8. `TirLFG/Mitglieder.lean`, ‚Nicht modelliert‘: § 4 Abs 2 und 3 (Nachholen der Ausbildung) sind nicht genannt.
9. `WrFwG/Betrieb.lean`, Kopf: ‚die §§ 14 bis 16 gelten ab dem 1. November 2025‘ ist aus dem vorliegenden Text nicht je
   Paragraph belegbar, und § 15 trägt eine ältere Dokumentnummer (`LWI40012579`). Gegen das RIS prüfen.
10. Unverschobene Fristenden ohne Vermerk, wo andere Fristen des Pakets an freien Tagen `offen` liefern:
    `nachholungSpaetestens` (`BgldFwG/Mitglieder.lean`). Als Höchstfrist ohne Verschiebungsregel kennzeichnen.

## Ohne Beanstandung

Strafgrenzen und Ortsklassen im Burgenland, die Gruppentabelle und der Satz zum Median; die Fristrechnungen in Salzburg
(14. März 2026, 26. Dezember 2026), Tirol und Wien an den geprüften Grenzen; § 15 Abs 4 W-FWG und die Wiener Strafrahmen;
die Perioden nach § 89 Abs 4 Bgld. FwG; die Wahrheitstafel zu ‚oder‘ und ‚und‘ in § 44 Salzburger Jagdgesetz; die
Altersgrenzen 16 und 18 der drei Jagdgesetze; die Gastkarten in Kärnten und Wien. In Prosa und Modultabellen der geprüften
Module wurden keine Namen aus früheren Fassungen gefunden (Stichprobe nach den umbenannten Deklarationen).

## Erledigung

Alle Funde wurden gegen Code und Gesetzestext geprüft und bearbeitet; die betroffenen Module, Fragen und der Fall bauen danach mit `--wfail`.

| Fund | Erledigung |
|---|---|
| 2.1 | Behoben: `kostentraeger` verlangt auch bis 30 km die Anforderung, sonst `none`; Gegenbeispiel in `kostentraeger_beispiele`. |
| 2.2 | Behoben: Antwort zu `frage_sbg_16_jahresjagdkarte` neu gefasst. |
| 2.3 | Behoben: Befund im Kopf von `WrFwG/Mitglieder` eingeschränkt. |
| 3.1 | Befund auf § 64 Abs 1 beschränkt, Haftung des Verursachers nach Abs 3 genannt. Die Frage `frage_bgld_brand` nennt § 64 Abs 1 und bleibt. |
| 3.2 | Behoben: `gemeindeErsetztSondermittel` hat die Eingabe `aufgefordert`. |
| 3.3 | Behoben: `Werber.zustimmungVertreter`, Satz `aufnahme_minderjaehrig` an der Grenze (16, ohne und mit Zustimmung), Zitat § 41 Abs 2 Satz 2. |
| 3.4 | Behoben: Zustimmung auch für das Burgenland genannt; Einordnung des Auspumpens in Tirol als Anwendung gekennzeichnet. |
| 3.5 | Behoben: „spätestens“ im Befund und in der Frage, Annahme genannt. |
| 3.6 | `ausruecken_ohne_grund` als ausgewiesen gekennzeichnet und aus der Modultabelle genommen. |
| 3.7 | Kostenarten im Befund genannt. `offen` unter dem Tarif bleibt, mit Begründung: Der Ersatz „kann“ verlangt werden, ein teilweiser Verzicht ist nicht ausdrücklich geregelt. |
| 3.8 | Behoben: Antwort beginnt mit der Einschränkung auf das Alter. |
| 3.9 | Als Lesart ausgewiesen (Docstring `Ebene.imFenster` und Frage). |
| 3.10 | Behoben: Die Frage nimmt an, dass die Ausnahmebewilligung nötig ist und vorliegt. |
| 3.11 | Behoben: `keinesfallsNichtVerlaesslichWaffenOhnePrognose` mit Trennungssatz `waffengesetz_lesarten`. |
| 3.12 | Behoben: Aussage über den Zweck gestrichen. |
| 4.1 bis 4.3 | Behoben. |
| 4.4 | Behoben (§ 161 Abs 7, im Gesetzestext nachgesehen). |
| 4.5, 4.6 | Behoben; die Jagdkarte ist nach dem Wortlaut auf Antrag auszustellen. |
| 4.7 | Behoben: leerer Satz durch ein Beispiel ersetzt, § 51 Abs 5 unter „Nicht modelliert“. |
| 4.8, 4.10 | Behoben. |
| 4.9 | Angabe zum Geltungsbeginn der §§ 14 bis 16 gestrichen. |

Außerdem hat jeder allgemeine Satz der sieben Gesetze (ausgenommen die Hilfssätze zu `und` und `Datum.le`) ein `example` mit konkreten Werten bekommen.
