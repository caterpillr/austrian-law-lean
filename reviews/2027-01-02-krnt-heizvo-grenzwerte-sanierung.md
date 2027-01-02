# Review: K-HeizVO Kärnten, Grenzwerte, Brennstoffe, Sanierung, Entgelt

Unabhängige semantische Prüfung von `KrntHeizG/{Grenzwerte,Brennstoffe,Sanierung,Entgelt}.lean` und `Fragen/KrntHeizVOGrenzwerte.lean`
gegen die K-HeizVO (Gesetzesnummer 20000402) und das K-HeizG (20000257), Stand 2. Januar 2027. Die Funde 1, 3, 4, 5 und 7 sind mit `#eval`
nachgerechnet (bei 5 und 7 die dort genannten Eingaben, bei 3 zusätzlich die Verlustmessung 24,1 % zu 20 %). Keine Rechtsauskunft.

Klassen: 1 falsche Rechtsantwort, 2 fehlende Voraussetzung oder irreführend, 3 überzogen oder unvollständig, 4 kleinere Unschärfe.

| Nr. | Klasse | Stelle | Quelle | Fund und Eingabe | Vorschlag |
|---|---|---|---|---|---|
| 1 | 1 | `Sanierung.Fall`, `hoechstfristBei` (`mittelgross`) | § 21 Abs 1a: „bei mittelgroßen Feuerungsanlagen“; Abs 1: „die Feuerungsanlage oder das Blockheizkraftwerk“; K-HeizG § 3 Z 38a: „eine Feuerungsanlage“; Z 22: „nicht jedoch … stationäre Verbrennungskraftmaschinen“ | `Fall` unterscheidet Heizkessel und Blockheizkraftwerk nicht. Ein BHKW mit 2 000 kW (`brennstoffwaerme := 2000`) bekommt `ohneVermeidbareVerzoegerung`, Abschluss nach einem Jahr `offen`. Nach dem Text gelten acht Wochen (Abs 2 nur unter 1 MW): `nein`, ohne Altanlage. | Feld für die Anlagenart; Abs 1a nur für Feuerungsanlagen. Ebenso `befreiungMoeglich` als Annahme nennen. |
| 2 | 1 | `Brennstoffe.zulaessig`, `lagerZulaessig`; Frage `frage_krntheizvogrenzwerte_heizoel_leicht`; Befund `heizoel_leicht_nur_neu` | § 23 Abs 4: §§ 12 und 13 „gelten für die ab Inkrafttreten der Verordnung gemäß Abs. 1 neu angelieferten bzw. eingelagerten Brennstoffe“ | `Lieferung` und `Lager` haben keinen Liefer- oder Einlagerungstag; `tag` ist der Tag der Nutzung. Heizöl leicht, vor dem 1. April 2015 geliefert und heute noch im Tank: `some false`, nach § 23 Abs 4 gilt § 12 dafür nicht. Ebenso Altbestände im Lager. Der Kopf nennt die Regel, die Funktionen und Antworten nicht. | Liefertag als Pflichtfeld, davor `none`; Frage „neu geliefertes Heizöl leicht“. |
| 3 | 2 | `Sanierung.rechtzeitig` (`.offen => .offen`) | § 21 Abs 1 bis 3; Projektregel „Feststehend schlägt offen“ | Ist die Höchstfrist `offen`, ist jeder Abschlusstag `offen`. Altanlage mit `musterZweiStufen`: 4. März 2027 `offen` (nach Abs 1 sicher `ja`), 1. Januar 2040 `offen` (nach beiden Stufen sicher `nein`). Gleich bei der offenen Verlustzählung (241 zu 200). | Bis zum Ende der acht Wochen `ja`; nach der längsten in Betracht kommenden Frist `nein`. |
| 4 | 1 | `Entgelt.abmeldungRechtzeitig` | § 6a Abs 2 mit Abs 1: „Der Betreiber einer mittelgroßen Feuerungsanlage“ | Keine Eingabe zur Leistung oder Art der Anlage. Für jede Anlage, auch den 30-kW-Hauskessel, liefert `false ⟨2027,2,5⟩ ⟨2027,3,6⟩` `nein` (verspätet), obwohl keine Pflicht besteht. | Leistung und Art als Eingaben, sonst `none`. |
| 5 | 2 | `Entgelt.abmeldungRechtzeitig`, Lesarten | K-HeizG § 20a Abs 5: „innerhalb eines Monats ebenfalls der Behörde zu melden und in das Register einzutragen“; § 6a Abs 2: vier Wochen | Das Stammgesetz nennt für dieselbe Eintragung eine längere Frist; Modul und Kopf erwähnen sie nicht (`Begriffe.lean` führt sie). Außerbetriebnahme 5. Februar 2027, Eintragung 5. März bzw. 6. März: das Modell sagt am 6. März glatt `nein`, der Monat des Gesetzes ist noch nicht um. | Unter `## Spannungen` führen; zwischen vier Wochen und Monat `offen` oder das Ergebnis ausdrücklich „nach der Verordnung“ nennen. |
| 6 | 2 | Eingabe `bundesrecht` in allen vier Modulen | K-HeizG § 2 Abs 3: der 6. Abschnitt gilt nicht bei „gewerberechtlichen und/oder abfallwirtschaftsrechtlichen und/oder kesselrechtlichen und/oder elektrizitätsrechtlichen“ Regelungen; §§ 6a, 9 bis 22 beruhen auf §§ 20a, 21 | Die neuen Module erklären `bundesrecht` als Gewerbe-, Abfall- oder Elektrizitätsrecht (nur § 5a). `Verordnung.ueberpruefung` zählt Kesselrecht dazu. Dieselbe kesselrechtlich geregelte Anlage: keine Überprüfung, aber (mit `false`) Grenzwerte, Sanierungsfrist, Höchstentgelt. | § 2 Abs 3 K-HeizG in Köpfe und Feldbeschreibungen aufnehmen wie in `Verordnung.lean`. |
| 7 | 2 | `Brennstoffe.verbrennenErlaubt` gegen `zulaessig` | § 12 Abs 2: „nur die vom Hersteller genannten zulässigen Brenn- und Kraftstoffe“ | `.herstellerBrennstoff` ist stets `some true`, auch wenn der Stoff nach Abs 1 unzulässig ist: Heizöl leicht, vom Hersteller genannt, Altkessel: `verbrennenErlaubt` `some true`, `zulaessig` `some false`. „zulässig“ aus Abs 2 fehlt. | Zulässigkeit nach Abs 1 als Voraussetzung mitführen. |
| 8 | 3 | `frage_krntheizvogrenzwerte_heizoel_leicht` (Antwort) | § 12: „bis 1. 1. 2018 in bestehenden Anlagen > 70 kW“ | „In bestehenden Anlagen war Heizöl leicht nur bis 1. Jänner 2018 erlaubt“ lässt „über 70 kW“ weg (und § 23 Abs 4, Fund 2). | Ergänzen. |
| 9 | 3 | `frage_pellet_co` | § 15 Abs 3: „wenn der Beurteilungswert den Emissionsgrenzwert nicht überschreitet“; § 9: 6 % Sauerstoff | Ein „gemessener“ Wert von 1 900 ist noch nicht der Beurteilungswert; „Nein“ gilt nur für diesen. | „Nein, wenn 1 900 der Beurteilungswert bei 6 % Sauerstoff ist.“ |
| 10 | 3 | `frage_entgelt` | § 22 Abs 1 (§ 15), Abs 2 (Inspektion bis 100 Euro) | „Überprüfung Ihres Kessels“ kann auch Inspektion (70 Euro zulässig) oder umfassende Überprüfung (kein Betrag) sein. | Frage: „für die einfache Überprüfung (Abgasmessung)“. |
| 11 | 3 | `UEBERSICHT.md`, Zeile 3 | § 21 Abs 2 und 3 | „Verlängerung bis 2, 5 oder 8 Jahre, wenn erneuert werden muss“: acht Jahre nur für rechtmäßige Altanlagen (vor 1. April 2015), Abs 2 nur unter 1 MW. | Beide Bedingungen in die Zeile. |
| 12 | 3 | `Entgelt.dimensionierungZuPruefen` | § 19 Abs 4: „wenn … keine Änderungen vorgenommen wurden oder … keine Änderungen eingetreten sind“ | Nach dem Wortlaut mit „oder“ genügt eines von beiden; das Modell verlangt beides. Vermutlich richtig (Sinn der Regel), aber eine nicht ausgewiesene Lesart. Eingabe `false true false`: `true`. | Unter `## Lesarten` nennen. |
| 13 | 3 | `Entgelt.inspektionJahre`; Befund „Die Dimensionierung wird nur einmal bezahlt“ | § 19 Abs 1: „der zur Gebäudeheizung verwendeten Anlagen“; Abs 4 | Eine reine Warmwasseranlage mit 25 kW bekommt sechs Jahre (keine Eingabe zur Gebäudeheizung). „Nur einmal“ gilt nur ohne Änderungen. | Annahme nennen bzw. Eingabe; Befund einschränken. |
| 14 | 4 | `Brennstoffe.verbrennenErlaubt`, `belegNoetig`; `bhkwUnter1MW` | Geltungsbeginn § 12 (1. Dezember 2019); § 11 Abs 1 Schlussteil: „stationärer Verbrennungsmotor“ | Die beiden Funktionen haben keinen Tag, anders als der Kopf sagt („davor … `none`“). Der Ammoniakwert wird auch ohne Motor (Gasturbine) gegeben. | Im Kopf bzw. Docstring nennen. |

Geprüft ohne Fund: Tabellen der §§ 9, 11 und 12 Spalte für Spalte (Überschriften am RIS-HTML); Richtung aller Schwellen; die drei
Entgeltfassungen samt Wechseltagen; Geltungsbeginn 1. April 2015, 1. Dezember 2019, 1. Februar 2022; Stufen des § 21 Abs 2 und 3; acht und
vier Wochen samt Wochenende; Zitate (`tools/zitate.py`: OK); die Fragen zu Holzlager, Karton, acht Wochen, Altanlage und Gaskessel;
Rauchfangkehrer-Höchsttarife (kein Tarif für § 15). Prüfblatt: §§ 8, 20 und 24 nachgelesen, keine Wirkung; die Suche
‚Heizungsanlagenverordnung‘ bei VwGH und LVwG (Entscheidungstexte) und als Suchworte mit ‚Kärntner‘ (auch VfGH) wiederholt: 0 Treffer.

## Erledigung

| Nr. | Was geschah |
|---|---|
| 1 | Behoben: Feld `bhkw` in `Sanierung.Fall`, `mittelgrossFeuerung`; Satz `bhkw_acht_wochen`. `befreiungMoeglich` nennt die Annahme. |
| 2 | Behoben: `geliefert` in `Lieferung`, `eingelagert` in `Lager`, davor `none`; Satz `altbestand_nicht_erfasst`; Frage und Befund angepasst. |
| 3 | Behoben: `rechtzeitig` beurteilt jede Höchstfrist in Betracht (`kandidaten`, `beurteile`); Satz `alt_zwei_stufen_sichere_antworten`. |
| 4 | Behoben: Leistung und Art sind Eingaben, sonst `none`. |
| 5 | Behoben: zwischen vier Wochen und Monat `offen`, als Wortlautfrage geführt; Satz `abmeldung_vier_wochen_und_monat`. Zum Beispiel: Ein Monat nach dem 5. Februar 2027 endet am 5. März, der 6. März ist also nach beiden Fristen verspätet; der Unterschied zeigt sich in längeren Monaten (5. März bis 3. bis 5. April). |
| 6 | Behoben: Abschnitt in allen vier Köpfen und Frageteil nennt das Kesselrecht (§ 2 Abs 3 K-HeizG). |
| 7 | Behoben: `herstellerBrennstoff` trägt die Zulässigkeit. |
| 8 | Behoben: Antwort nennt „über 70 kW“ und § 23 Abs 4. |
| 9 | Behoben: Die Frage nennt den Beurteilungswert bei 6 % Sauerstoff. |
| 10 | Behoben: „einfache Überprüfung (Abgasmessung)“. |
| 11 | Behoben: Übersichtszeile nennt beide Bedingungen. |
| 12 | Behoben: Lesart im Kopf von `Entgelt.lean`. |
| 13 | Behoben: Eingabe `gebaeudeheizung`; Befund auf den Fall ohne Änderungen eingeschränkt. |
| 14 | Behoben: `verbrennenErlaubt` und `belegNoetig` haben den Tag; Lesart zum stationären Verbrennungsmotor im Kopf von `Grenzwerte.lean`. |
