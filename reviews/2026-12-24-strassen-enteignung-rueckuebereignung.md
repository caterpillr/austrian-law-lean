# Review: Enteignung und Rückübereignung, Straßengesetze NÖ, Burgenland, Salzburg, Vorarlberg (24. 12. 2026)

Geprüft gegen die zwischengespeicherten Normtexte (§§ 11, 11a NÖ; §§ 27, 28, 30, 31 Bgld; §§ 13, 15, 15a, 16, 47 Sbg; §§ 46 bis 50, 52 Vbg;
§ 37 EisbEG), die Gesamttexte für Übergangsrecht und die gespeicherten VwGH-Rechtssätze. Zuerst eigene Antworten zu Fragen und Grenztagen,
dann die Module. Einschränkung: Die Frage-Kommentare nennen die Antwort selbst, die erste Runde war insoweit nicht blind. Sieben der acht
Antworten stimmen mit dem Text überein, die Frage zur Wohnung im Burgenland nicht (1.1).

Abkürzungen: N = `NOeStrG/Enteignung.lean`, B = `BgldStrG/Enteignung.lean`, S = `SbgStrG/Enteignung.lean`, V = `VbgStrG/Enteignung.lean`,
F = `Fragen/StrassenEnteignung.lean`.

## Klasse 1 (falsches Rechtsergebnis)

1. **§ 28 Abs 3 Bgld: „gleichwertig“ gilt nur für die Betriebsanlage.** F `frage_bgld_wohnung` antwortet auf eine „gleichwertige Wohnung“ um
   220 000 Euro mit Ja; der Kommentar zu B `entschaedigungMindestens` sagt „die Kosten eines gleichwertigen Ersatzes“. Der Text verlangt für die
   Wohnung nur eine „nach Größe und Ausstattung ausreichenden Wohngelegenheit“; der Nachsatz „die … der enteigneten entspricht“ hängt an der
   Betriebsanlage. Gegenbeispiel: große Villa, gleichwertiger Ersatz 400 000, ausreichende Wohnung 220 000; geschuldet sind als Mindestbetrag
   nicht 400 000. Vorschlag: Frage auf „ausreichende Wohnung“ umstellen, Kommentar und Eingabenamen nach Wohnung und Betrieb trennen.
2. **§ 31 Abs 1 Bgld: Das Jahr begrenzt die Dauer der Ausführungsfrist, nicht ihr Ende ab Bestimmung.** B `ausfuehrungsfristZulaessig bestimmt ende`
   rechnet `ende ≤ bestimmt + 1 Jahr`. Gegenbeispiel: Bescheid vom 15. 1. 2026, Frist von zwölf Monaten ab 1. 3. 2026 bis 1. 3. 2027: „ein Jahr
   nicht überschreitende Ausführungsfrist“, das Modell sagt `some false`. Vorschlag: Eingaben `beginn`, `ende`; oder den Beginn mit der
   Bestimmung ausdrücklich als Lesart führen (Ergebnis sonst `offen`).

## Klasse 2 (Lücke oder Fehler mit möglicher Ergebnisfolge, falsche Fundstelle)

1. **Falsche ECLI in V, `## Rechtsprechung`.** Zur rechtzeitigen Geltendmachung vor Ablauf der zehn Jahre steht
   `…RA2018030108.L14`. L14 (Dokument `JWR_2018030108_20181010L13`) sagt, dass der Antrag kein Anbot auf Rückersatz enthalten muss. Der zitierte
   Inhalt steht in `…RA2018030108.L14.1` (Dokument `JWR_2018030108_20181010L14`).
2. **Vbg § 64 Abs 8 übersehen.** „Verfahren, die bereits vor dem 1. Jänner 2013 nach … Bestimmungen des 10. Abschnitts in der Fassung vor
   LGBl.Nr. 72/2012 eingeleitet wurden, sind nach den bisher geltenden Vorschriften zu beenden.“ Der 10. Abschnitt enthält § 52. V
   `kostenersatz` und `rueckuebereignung` wenden für solche Verfahren neues Recht an; der Kopf nennt nur § 65 Abs 2. Das Prüfblatt führt
   §§ 63 bis 68 als „keine Wirkung“. Mindestens unter `## Geltungsbeginn` nennen.
3. **V `bausperreGilt` antwortet `ja` für Tage vor der Erlassung.** `bausperreGilt ⟨2023,3,1⟩ 0 false ⟨2000,1,1⟩ = some .ja` (nachgerechnet).
   Vorschlag: `none` bei `tag < erlassen`.
4. **Ganze Jahre statt der kleinsten Einheit** (V `bausperreGilt`, `durchfuehrungsfristZulaessig`). Eine Verlängerung der Bausperre um sechs
   Monate ist nicht darstellbar (mit `1` gilt sie ein halbes Jahr zu lang); eine Grundfrist von sechs Jahren und sechs Monaten wird bei `6` zu
   `ja`. Eingaben in Monaten.
5. **V `durchfuehrungsfristZulaessig`: Voraussetzung „auf Antrag“ fehlt.** § 52 Abs 3 erlaubt die Verlängerung nur „auf Antrag der Person, auf
   deren Antrag die Enteignung erfolgt“. `durchfuehrungsfristZulaessig 6 3 .ja = .ja` auch ohne Antrag.
6. **V `kostenersatz`: „soweit“ wird zu einem Alles oder nichts.** Voller Ersatz gebührt, „soweit“ der Antrag ab- oder zurückgewiesen wird.
   Bei teilweiser Abweisung mit festgesetzter Entschädigung für den Rest liefert `abgewiesen := true` insgesamt `.voll`, `false` insgesamt die
   Pauschale. Teilfall als `offen` führen oder unter `## Nicht modelliert` nennen.
7. **COVID, S `wiederherstellungRechtzeitig` (§ 15a Abs 3).** `COVID-19-VwBG` wurde jetzt gelesen (`NOR40222502`, `NOR40222503`). § 2 Abs 1
   Z 1 und 3 (Antragsfristen, Verjährung: 22. 3. bis 30. 4. 2020 nicht eingerechnet) passt zum Ansatz mit 40 Tagen; `offen` ist dort
   vertretbar, „Gesetze nicht gelesen“ ließe sich ersetzen. § 1 Abs 1 unterbricht dagegen Fristen in anhängigen Verfahren, und sie beginnen neu;
   die drei Monate des § 15a Abs 3 laufen in einem anhängigen Verfahren. Verständigung 2. 3. 2020: Nach § 1 liefe die Frist ab 1. 5. 2020 neu
   (bis Anfang August), das Modell sagt am 31. 7. 2020 `nein`. Gleiches Muster kann andere Fristen in anhängigen Verfahren treffen; für die
   Gerichtsfristen (`neufestsetzungRechtzeitig`, `gerichtRechtzeitig`) ist das Justiz-Begleitgesetz nicht gelesen.

## Klasse 3 (überzogen oder unvollständig)

1. **B: Rückersatz des § 31 Abs 2 ist nicht modelliert,** der Kopf sagt „außer der Obergrenze und dem Rückersatz aus `NOeStrG.Enteignung`“.
   B hat keine solche Funktion und importiert keine für sich; das Prüfblatt führt § 31 als modelliert.
2. **N, B, S `stattzugeben` ohne Prüfung, ob erst eine Ausführungsfrist zu bestimmen ist.** `ausfuehrung = none` und `ausfuehrungsfristZuBestimmen`
   sind nicht verbunden: Sind die Voraussetzungen der Fristsetzung glaubhaft, darf noch nicht stattgegeben werden. Kommentar ergänzen oder
   verknüpfen. Ebenso sind in N `ausfuehrungsTage = 365` und `ausfuehrung = none` zugleich möglich.
3. **Frühe Aufforderung (N `stand`).** Als offene Lesart gilt nur `a + 1 Jahr ≤ anspruchAb`. Endet das Jahr wenige Tage danach, antwortet das
   Modell nach diesen Tagen `erloschen`. Ra 2020/03/0037 L06 (Verjährung darf nicht beginnen, ohne dass der Anspruch geltend gemacht werden
   kann; in V nicht zitiert) spricht auch hier für eine genannte Lesart.
4. **V § 47 Abs 2:** Die Verständigung durch Veröffentlichung (Satz 2) fehlt im Zitat, im Modell und unter `## Nicht modelliert`.
5. **`## Nicht modelliert` unvollständig:** Ratenzahlung bei unbilligen Härten (N, B, S); § 28 Abs 3 Satz 2 Bgld (Bestandnehmer); § 37 Abs 2
   (Anrechnung zwischenzeitlicher Rechte, Raten), Abs 3 und 5 EisbEG (V); §§ 46 Abs 5, 48 Abs 3, 49 Abs 1, 52 Abs 1 und 6 Vbg.

## Klasse 4 (Prosa und Kleinigkeiten)

1. B `## Geltungsbeginn`: Es ist § 43 Abs 4 (nicht Abs 5), und er nennt „§ 31 Abs. 1 bis 3“ (nicht 1 bis 5).
2. N Kopf: „beide gültig ab 1. 1. 2015“ ist laut RIS-Text nur der Erfassungsstichtag für früher geänderte Vorschriften.
3. N `## Nicht modelliert`, § 11a Abs 4: Der Satz über die Dreimonatsfrist ist unverständlich. B zu § 31 Abs 3 verweist auf die Salzburger
   Rechnung, die erst ab 2001 und nach Salzburger Recht gilt; die burgenländische Frist ist nicht modelliert.
4. V `## Befunde`: „ab 500 000 Euro gedeckelt“ steht in `pauschal_gedeckelt` (nur für den 1. 1. 2026), nicht in `pauschal_hoechstens`.
5. V `## Rechtsprechung`: „Der Anspruch entsteht erst mit Ablauf der Frist“ steht in L04 (auch L01, L02), nicht in L05.
6. S `## Rechtsprechung`: „wirkt lastenfrei“ gilt laut 2009/06/0227 „grundsätzlich“, soweit Rechte nicht aufrechterhalten oder übernommen sind.
7. N `einverleibbar` gibt für Zeiten vor 2015 `true`/`false` statt `none`, entgegen `## Geltungsbeginn`.
8. N Lesart „Der reine Zeitablauf wird nicht verschoben“ nennt die Gegenlesart (§ 33 Abs 2 AVG, § 903 ABGB) nicht.
9. B `ausfuehrungsfrist_hoechstens_ein_jahr` und `ersatz_mindestens` entfalten nur die Definition, stehen aber ohne Hinweis als Schlüsselsätze
   in Modultabelle und Befunden. Der Kommentar zu `entschaedigungMindestens` nennt eine Eingabe `wohnungOderBetriebEntzogen`, die es nicht gibt.
10. V `zehnEnde`: Endet die Frist genau am zehnten Jahrestag (nur bei unzulässig langer Frist), ist der Anspruch nie ausübbar; V Kopf
    „Gesetzesnummer siehe RIS“ ist ein Platzhalter.

## Nachgeprüft ohne Fund

* Grenzen: drei Jahre, ein Jahr ab Aufforderung, zehn Jahre (samt Wochenende 1. 3. 2031 und 1. 3. 2026), drei und sechs Monate, zwei Jahre und
  ein Jahr (Vbg), 1,5 vH mit 500 und 7 500 Euro, höchstens sechs plus drei Jahre, Bausperre drei plus zwei Jahre, § 47 Abs 3 Sbg.
* Ausführungsfrist zählt nur in NÖ nicht in die zehn Jahre; Sperre des Vollzugs: Bgld Betrag oder Sicherheit, Sbg nur Betrag.
* Ra 2020/03/0037 L07, 2010/06/0236 X02 reichen so weit wie zitiert; die Übertragung auf Vorarlberg ist als Analogie gekennzeichnet.
* Prüfblatt, „ohne Wirkung“: NÖ § 26 und § 27 Abs 3 bestätigt; Vbg §§ 63 bis 68 nicht bestätigt (2.2).
* Judikaturabfrage wiederholt (`LStG Slbg 1972 §15a`, VwGH): 3 Rechtssätze, wie angegeben.

## Erledigung

Dateien wie oben abgekürzt.

| Fund | Erledigung |
|---|---|
| 1.1 | Frage und Docstring von `entschaedigungMindestens` trennen Wohnung (ausreichend) und Betriebsanlage (entsprechend). |
| 1.2 | `ausfuehrungsfristZulaessig` misst die Dauer von `beginn` bis `ende`. |
| 2.1 | ECLI auf L14.1 berichtigt. |
| 2.2 | § 64 Abs 8 zitiert; `kostenersatz` gibt für vor dem 1. 1. 2013 eingeleitete Verfahren `none`. Die Rückübereignung wird erst ab 2014 beurteilt. |
| 2.3, 2.4 | `bausperreGilt` gibt vor der Erlassung `none`; beide Funktionen rechnen in Monaten. |
| 2.5 | `durchfuehrungsfristZulaessig` hat die Eingabe `antrag`. |
| 2.6 | `Erledigung.teilweise` ergibt `offen`. |
| 2.7 | `wiederherstellungRechtzeitig` antwortet bis 3. 8. 2020 `offen` (§ 1 Abs 1 COVID-19-VwBG); Kommentar zu `fristWahrt` angepasst. Die Gerichtsfristen bleiben wie bisher: die Justiz-Begleitgesetze sind nicht gelesen (offener Punkt). |
| 3.1 | `BgldStrG.Enteignung.rueckersatzCent` ergänzt. |
| 3.2 | Docstrings sagen, was `ausfuehrung = none` voraussetzt; die Verknüpfung mit `ausfuehrungsfristZuBestimmen` bleibt beim Aufrufer. |
| 3.3 | `stand`: eine Aufforderung vor dem Antragsrecht führt nie allein zum Erlöschen; Lesart im Kopf, Beispiel ergänzt. |
| 3.4, 3.5 | Veröffentlichung als Lesart in `verstaendigungRechtzeitig`; `## Nicht modelliert` ergänzt. |
| 4.1 bis 4.10 | Berichtigt (Fundstellen, Erfassungsstichtag, Gegenlesart, `einverleibbar` mit `none`, ausgewiesene Sätze, `zehnEnde` mit `le`). |
