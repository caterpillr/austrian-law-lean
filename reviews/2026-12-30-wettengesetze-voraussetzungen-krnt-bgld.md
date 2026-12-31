# Review: Wettengesetze Kärnten und Burgenland (Voraussetzungen, Terminals, Strafen)

**K1: 4 · K2: 6 · K3: 5 · K4: 5**

Geprüft: `KrntTBWG/Voraussetzungen.lean`, `KrntTBWG/Terminals.lean`, `BgldWettGebG/Voraussetzungen.lean`, `Fragen/WettenVoraussetzungen.lean`. Zuerst wurden die Fragen und Grenztage allein am Gesetzestext beantwortet, dann mit dem Code verglichen. Die Ergebnisse zu K1-1, K1-3, K1-4, K2-2 und K2-4 sind mit `#eval` nachgerechnet. K1: falsches Ergebnis, K2: irreführend oder fehlende Voraussetzung, K3: Lesart oder Text, K4: Kleinigkeit. Inoffiziell, keine Rechtsauskunft.

**Nicht geprüft** (das RIS ist bei Tag gesperrt): keine Judikaturabfrage, insbesondere nicht zu getilgten Strafen bei der Zuverlässigkeit, zu § 33 Abs 2 AVG bei der Genehmigungsfiktion und zum Verfall. §§ 10, 11, 12, 20 und 55 VStG stammen aus der zwischengespeicherten Gesamtfassung vom 28. 12. 2026, Art 3 PersFrBVG aus dem Zitat in `PersFrBVG/Verfahren.lean`, das COVID-19-VwBG aus den Zitaten anderer Module.

## Eigene Antworten und Abweichungen

| Frage | eigene Antwort | Code |
| --- | --- | --- |
| Handelsakademie ohne Praxis | Ja (für die Befähigung) | gleich |
| Lehre und elf Monate | Nein | gleich |
| zwei Strafen, zuletzt 2026 | nicht wegen Z 3; über Z 2 offen | K2-6 |
| Bankbestätigung bis 31. 3. | Nein (am 31. 3. noch ja) | gleich; nach Erneuerung K1-1 |
| Terminal, angezeigt 1. 6. 2026 | Ja ab 14. 7. (13. 7. letzter Tag, Montag) | gleich |
| Geldwäsche März 2024 | Ja, bis März 2027 | gleich |
| Dulden im Gasthaus | Nein | gleich |
| sechs Monate Arrest | **Nein**, höchstens sechs Wochen | K1-2: „offen“ |
| Meldestelle schweigt, Auszahlung Dienstag | Ja nach § 2h; § 2a Abs 4 daneben | K2-3 |
| Belege fünf Jahre | Ja | gleich |

## K1 (falsches Ergebnis)

**K1-1 `KrntTBWG/Voraussetzungen.lean`, `erloschen`: Nach einer Erneuerung erlischt die Bewilligung nie mehr.**
§ 5 Abs 2: „… um mindestens ein weiteres Jahr erneuert … Dies gilt auch für alle nachfolgenden Bestätigungen.“ Die Dauer wird nur mit 12 verglichen, das Ende der erneuerten Bestätigung nicht. `erloschen ⟨2026,3,31⟩ ⟨2028,1,1⟩ (some (⟨2026,3,30⟩, 12))` ergibt `nein`, obwohl die erneuerte Bestätigung am 31. 3. 2027 ausgelaufen ist.
Vorschlag: nach `ablauf.plusMonate monate` `offen` (es hängt an der nächsten Bestätigung), dazu Beispiele für den letzten Tag und den Tag danach.

**K1-2 `BgldWettGebG/Voraussetzungen.lean`, `arrestZulaessig` und `frage_bgld_arrest`: 43 bis 184 Tage sind „offen“.**
§ 12 Abs 1 VStG: „Eine längere als eine sechswöchige Freiheitsstrafe darf nicht verhängt werden.“ § 10 Abs 1 VStG: Die Verwaltungsvorschrift gilt nur, „soweit in diesem Bundesgesetz nicht anderes bestimmt ist“. Art 3 Abs 2 PersFrBVG begrenzt auch die Drohung bei Verwaltungsbehörden auf sechs Wochen; nach § 2 Abs 5 straft die Bezirksbehörde. Offen ist hier nichts.
Vorschlag: über 42 Tage `nein`. Die Antwort der Frage beginnt dann mit „Nein“. Den Zweig „Monate als 30 Tage“ samt Docstring streichen (er ist zudem unverständlich) und § 12 VStG im Kopf zitieren. Die Modultabelle und `## Befunde` können den Widerspruch zwischen § 2 Abs 1 und § 12 VStG nennen.

**K1-3 `arrestZulaessig`: unter drei Tagen immer `nein`.**
§ 20 VStG: Bei beträchtlichem Überwiegen der Milderungsgründe oder bei Jugendlichen „kann die Mindeststrafe bis zur Hälfte unterschritten werden“. Zwei Tage (auch 36 Stunden) sind dann möglich; `arrestZulaessig … .wetten 2` ergibt `nein`.
Vorschlag: 2 Tage `offen` (oder Eingabe für § 20), unter 36 Stunden `nein`.

**K1-4 `fortsetzen`: `nein`, obwohl die Meldestelle schon geantwortet hat.**
Bis zum Ende des folgenden Arbeitstags gibt die Funktion `nein`, auch bei `geaeussert = true`. § 2h Abs 1 gibt das Recht, eine Äußerung zu verlangen, „ob gegen die unverzügliche Abwicklung einer Transaktion Bedenken bestehen“. Antwortet die Stelle am selben Tag ohne Bedenken, muss niemand bis übermorgen warten. `fortsetzen ⟨2026,6,1⟩ ⟨2026,5,29⟩ true false` ergibt `nein`.
Vorschlag: `geaeussert` vor der Fristprüfung behandeln (`offen`, Inhalt der Äußerung nicht modelliert).

## K2 (irreführend, fehlende Voraussetzung)

**K2-1 `arrestZulaessig`: `ja` für 3 bis 42 Tage ohne Voraussetzungen.**
§ 11 VStG: Arrest „darf nur verhängt werden, wenn dies notwendig ist“, um weitere gleichartige Übertretungen zu verhindern. § 12 Abs 1: mehr als zwei Wochen nur „wegen besonderer Erschwerungsgründe“. `arrestZulaessig … 30` ergibt `ja`.
Vorschlag: Eingaben `notwendig : Wertung` und `besondereErschwerung : Wertung`; Grenzbeispiele 14 und 15.

**K2-2 `verfall`: `ja` nur aus „auf frischer Tat vorgefunden“.**
§ 2 Abs 4 verlangt außerdem „zur strafbaren Handlung verwendete“ Betriebsmittel, Wetteinsätze und Gewinste „des Übertreters“ und eine Bestrafung. Nach dem Modell verfällt auch unbeteiligtes oder fremdes Geld.
Vorschlag: zwei Eingaben (`verwendet`, `desUebertreters`), bei Fehlen `nein`.

**K2-3 `fortsetzen` und `frage_bgld_meldestelle`: § 2a Abs 4 fehlt.**
§ 2a Abs 4 desselben Gesetzes: Bei begründetem Verdacht ist „bis zur Entscheidung der Geldwäschemeldestelle jede weitere Abwicklung des Wettvorgangs (Annahme der Wette, Ausbezahlung des Gewinns etc.) zu unterlassen“, ohne Fristablauf. Das steht in Spannung zu § 2h Abs 1 letzte Sätze. Die Antwort „Ja, sofern die Meldestelle das Unterbleiben nicht angeordnet hat“ nennt das nicht; das Modul erwähnt § 2a nirgends.
Vorschlag: im Kopf als Spannung bzw. Lesart führen (§ 2h als spätere Regel), die Antwort auf „nach § 2h Abs 1“ begrenzen und § 2a Abs 4 nennen, oder `offen`.

**K2-4 `KrntTBWG/Terminals.lean`, `genehmigt`: „offen“, obwohl rechtzeitig untersagt wurde.**
Der Wochenend- und der 2020-Zweig stehen vor der Prüfung von `behoerde`. Anzeige 30. 5. 2026, Untersagung zugestellt 1. 7. 2026, Stichtag 12. 7.: `offen`. Die Untersagung liegt innerhalb der sechs Wochen, die Antwort ist `nein`.
Vorschlag: `behoerde = some b` mit `b.toTag ≤ roh` zuerst auf `nein`.

**K2-5 `geldstrafeHoechstbetrag`: „bei Abs 1 nur neben dem Arrest“ ist falsch.**
§ 12 Abs 2 VStG: Darf nach § 11 keine Freiheitsstrafe verhängt werden, „so ist die für die Tat neben der Freiheitsstrafe angedrohte Geldstrafe zu verhängen“, also auch allein.
Vorschlag: Docstring berichtigen und § 12 Abs 2 VStG nennen. Der ungelesene Parameter `_ : Tat` kann dann entfallen.

**K2-6 `frage_kaernten_zwei_strafen`: „Andere Gründe können trotzdem gegen Sie sprechen“.**
Nicht nur andere Gründe: Die zwei Strafen selbst können „Tatsachen“ nach § 4 Abs 1 Z 2 sein. Der Satz beweist nur Z 3.
Vorschlag: „Nicht allein wegen der Zahl der Strafen (Z 3 verlangt mehr als zwei). Die Behörde kann die Strafen aber als Tatsachen werten, die Zweifel an der Zuverlässigkeit begründen (Z 2).“

## K3 (Lesart, Text)

**K3-1 `## Befunde` (Kärnten):** „lässt die Zuverlässigkeit erst bei der dritten Bestrafung entfallen“ sagt mehr als bewiesen; Z 1 und Z 2 greifen auch früher. Vorschlag: „Die Vorstrafenregel der Z 3 greift erst bei der dritten Bestrafung.“

**K3-2 `@key` zu weit:** `10000213/p1/abs4` steht an einer Funktion, die nur die Wochenfrist des Satzes 2 abbildet. `20000338/p2h/abs1` deckt laut `## Nicht modelliert` die Sätze 2 und 3 nicht. Vorschlag: Satzschlüssel.

**K3-3 `anzeigeRechtzeitig`:** kein Tag des Geltungsbeginns, obwohl der Kopf „Jede Funktion … gibt vor dem Beginn … `none`“ sagt. `beginn` ist keine Eingabe; die beiden Werktage sind ungeprüft und nicht an `wocheVor` gebunden. Vorschlag: aus `beginn` und Kalender rechnen (`Grundlagen/Fristende.lean`), oder den Kopfsatz einschränken.

**K3-4 § 1 Abs 4 Satz 1 K-TBWG** (höchstens zwei Wochen oder drei Veranstaltungen im Kalenderjahr) ist weder modelliert noch unter `## Nicht modelliert` genannt. Das sind Zahlen mit Rechtsfolge. Vorschlag: modellieren oder mit Grund nennen.

**K3-5 `arrestZulaessig`, Docstring:** „über 180 Tagen erst `nein`, wenn 184 Tage überschritten sind“ ist nicht lesbar (entfällt mit K1-2).

## K4 (Kleinigkeiten)

**K4-1** `## Befunde` (Burgenland) nennt `duldenOhneArrest`; den Namen gibt es nicht. Gemeint ist `kein_arrest_fuer_dulden`.

**K4-2** `genehmigt` gibt für Anzeigen aus dem Frühjahr 2020 an jedem späteren Stichtag `offen`, auch 2026. Nach dem weitesten verlängerten Ende steht das Ergebnis fest.

**K4-3** `verjaehrung_laenger` entfaltet nur zwei Konstanten; als Schlüsselsatz der Modultabelle taugt er nicht. Ein Satz über `verfolgungsEnde` wäre besser.

**K4-4** `Terminals.lean`, „für frühere Anzeigen und Taten `none`“: Bei `geldwaesche = false` liefern beide Verjährungsfunktionen auch für frühere Taten einen Tag.

**K4-5** Lesart „Tilgung“: Ergänzen, dass § 55 Abs 2 VStG für getilgte Strafen nur die Erwähnung in Auskünften für ein Strafverfahren und die Strafbemessung ausschließt. `offen` ist vertretbar.

## Ohne Fund

Fünfjahresgrenze (am Jahrestag `offen`, am Tag danach `nein`), Strafen mit alter letzter Bestrafung (`nein`), Befähigung 11/12 und 23/24 Monate, Ende der sechs Wochen am Wochenende, Fristen 3 und 5 Jahre nach § 12g samt Wiederverwendung von `VStG/Verjaehrung.lean`, folgender Arbeitstag nach Freitag, 29. 5. 2026 (1. 6.), Aufbewahrung am letzten Tag und am Tag danach, Geltungsbeginne der Fassungen laut Fassungsliste. Alle Antworten in `Fragen/` beginnen passend zum Satz; inhaltlich zu ändern sind die zu Arrest (K1-2), Meldestelle (K2-3) und zwei Strafen (K2-6).

## Erledigung

| Befund | Was geschah |
| --- | --- |
| K1-1 | `erloschen`: nach dem Ende der erneuerten Bestätigung `offen`; Beispiele für letzten Tag und Tag danach. |
| K1-2, K3-5 | `arrestZulaessig`: über 42 Tage `nein`; Monatsrechnung gestrichen; Frage beginnt mit „Nein“. |
| K1-3 | Zwei Tage hängen an der Eingabe `gemildert` (§ 20 VStG), ein Tag `nein`. |
| K1-4 | `fortsetzen`: Eine Äußerung ergibt `offen` auch vor Ablauf des folgenden Arbeitstags. |
| K2-1 | Eingaben `notwendig` und `erschwert`, Grenzbeispiele 14 und 15. |
| K2-2 | `verfall` verlangt Verwendung zur Tat und Sache des Übertreters. |
| K2-3 | § 2a Abs 4 im Kopf als Lesart; Antwort nennt das Warten bei begründetem Verdacht. |
| K2-4 | `genehmigt`: rechtzeitige Untersagung wird zuerst geprüft. |
| K2-5 | Docstring nennt § 12 Abs 2 VStG; der ungelesene Parameter ist entfernt. |
| K2-6 | Antwort nennt die Wertung der Strafen nach Z 2. |
| K3-1, K4-1 | Befunde berichtigt. |
| K3-2 | Satzschlüssel. |
| K3-3 | `anzeigeRechtzeitig` rechnet aus `beginn` und Kalender und hat den Geltungsbeginn. |
| K3-4 | Unter „Nicht modelliert“ genannt: Satz 1 steht in `KrntTBWG.Bewilligung`. |
| K4-2 | Nach dem 31. Juli 2020 wieder bestimmtes Ergebnis. |
| K4-3 | Modultabelle nennt nur `fiktion_nur_vollstaendig`. |
| K4-4 | Kopf unterscheidet die Fristen ohne § 12g. |
| K4-5 | § 55 Abs 2 VStG in der Lesart ergänzt. |

Nach dem Review: Die Rechtsprechung, die der Reviewer nicht prüfen konnte, wurde nachgesehen; die Ergebnisse stehen in den
Köpfen der Module (getilgte Strafen zur Gewerbeordnung als Analogie, ein Erkenntnis des VGW Wien zum Verfall,
Art 3 Abs 2 BVG über den Schutz der persönlichen Freiheit). An den Ergebnissen der Funktionen änderte sich dadurch nichts.
