# Review Krankenanstalten: Bewilligung, Dienste, Aufsicht (Oberösterreich, Salzburg, Steiermark), 28. Dezember 2026

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

## Umfang und Vorgehen

Zuerst nur die Fragen, die Signaturen und die geltenden Gesetzestexte (Oö. KAG 1997, SKAG, StKAG), eigene Antworten und Grenztage;
dann die neun Module `{OoeKAG,SKAG,StKAG}/{Bewilligung,Dienste,Aufsicht}` und `Fragen/KrankenanstaltenBewilligung`. Rechtsprechung
und Fassungsgeschichte werden gesondert ergänzt und sind nicht geprüft. Nichts gebaut, nichts neu aus dem RIS abgefragt;
Funktionswerte folgen aus dem Code. Pfade relativ zu `AustrianLawLean/`.

**Ergebnis:** Klasse 1: fünf, Klasse 2: vier, Klasse 3: vier, Klasse 4: vier. Die Fragen stimmen in den Ja/Nein-Antworten bis auf
die Vorbehalte in 2.1 und 2.4; die Grenztage der Zwei-, Drei- und Ein-Jahres-Fristen stimmen.

## Klasse 1: falsches Ergebnis

### 1.1 Salzburg: Blutdepot gilt nicht für private Krankenanstalten
`SKAG/Dienste.lean`, `eigenesBlutdepotNoetigGeltend`, `eigenesBlutdepotNoetig`.
§ 51b steht im 3. Abschnitt (öffentliche Krankenanstalten). Für private gelten nach § 80 Abs 1 die §§ 1 bis 39 und aus dem
3. Abschnitt nur die §§ 42, 47 Abs 3, 50, 51a (ohne Abs 7) und 56; Abs 2, 3 und 6 nennen noch §§ 51, 51a Abs 7, 57, 60 bis 62, 64,
67. § 51b fehlt. Das Modell hat keine Eingabe dafür: Ein privates Sanatorium mit Bedarf und ohne externes Depot bekommt `ja`.
§ 51b Abs 1 nennt allerdings Sanatorien und selbstständige Ambulatorien; diese Spannung im Text gehört in den Kopf.
Vorschlag: Eingabe „öffentlich“; privat `nein` oder, wegen der Nennung der Sanatorien, `offen`. Nebenbei: § 18b Oö. KAG (2.
Hauptstück) und § 32 StKAG (2. Teil) gelten auch für private.

### 1.2 Salzburg: Keine Anstalt braucht eine „eigene“ Ethikkommission
`SKAG/Dienste.lean`, `eigeneEthikkommissionNoetigGeltend`, `ethik_faelle`.
§ 30 Abs 1: „Für die im Land Salzburg bestehenden Krankenanstalten ist eine Ethikkommission einzurichten“, die Mitglieder bestellt
die Landesregierung, Ausstattung stellt das Land bereit (Abs 1a). `eigeneEthikkommissionNoetig … false _` gibt `true`, also „eigene
Kommission nötig“. Abs 9 betrifft nur, ob die Landeskommission auch für Universitätsanstalten zu errichten ist.
Vorschlag: Funktion umbenennen (etwa `landeskommissionZustaendig`), Docstring und Frage `sbg_uni_ethik` entsprechend fassen.

### 1.3 Krankenversicherungsträger in Oberösterreich und Salzburg
`OoeKAG/Bewilligung.lean`, `Antrag`, `errichtungGeltend`; `SKAG/Bewilligung.lean` ebenso.
§ 4 Abs 5 Oö. KAG und § 11 Abs 1 SKAG: Die Errichtung einer bettenführenden Krankenanstalt durch einen Krankenversicherungsträger
bedarf keiner Bewilligung. `errichtung` kennt den Träger nicht und gibt etwa bei `bedarf := .nein` `versagen`. Nur die Steiermark
hat `bewilligungNoetig`. In beiden Köpfen steht die Ausnahme auch nicht unter „Nicht modelliert“.

### 1.4 Gewaltschutzgruppe ersetzt auch die Kinderschutzgruppe
`OoeKAG/Dienste.lean`, `SKAG/Dienste.lean`, `StKAG/Dienste.lean`, jeweils `kinderschutzgruppePflichtGeltend`.
§ 18a Abs 8 Oö. KAG, § 30a Abs 2 SKAG, § 34 Abs 4 StKAG: Die Gewaltschutzgruppe kann anstelle **beider** Gruppen eingerichtet
werden. Nur die Opferschutz-Funktionen haben den Parameter. Eine Anstalt mit Kinderheilkunde und Gewaltschutzgruppe bekommt
weiter `true` („Kinderschutzgruppe nötig“). Die Antwort zu `stmk_kinderpsychiatrie` braucht denselben Vorbehalt.

### 1.5 Salzburg: Hygienebeauftragter mit gleichwertiger Qualifikation
`SKAG/Dienste.lean`, `bestellbarGeltend`.
§ 28 Abs 2 lässt neben Grundausbildung und Fortbildung „eine gleichwertige Qualifikation“ genügen. Parameter und Docstring nennen
nur die Ausbildung; wer eine gleichwertige Qualifikation hat, muss `false` eingeben und bekommt „nicht bestellbar“.

## Klasse 2: zu fest oder irreführend

### 2.1 Steiermark, § 16: Die Frage liegt genau auf dem offenen Tag
`StKAG/Bewilligung.lean`, `erloschenOhneBetriebsbewilligung`, `erloeschen_grenzen`; Frage `stmk_fuenf_jahre`.
Erteilt 9. März 2020: Das rechnerische Ende, 9. März 2025, ist ein **Sonntag**. Ob es auf Montag, 10. März, rückt, sagt der Text
nicht; die Frage antwortet für diesen Montag mit „Ja“. Alle anderen Fristen des Pakets geben an solchen Tagen `offen`. Am Ende
hängt hier eine Handlung (Antrag auf Betriebsbewilligung bzw. deren Erteilung), die Ausnahme für bloßen Zeitablauf trägt nicht,
und der Kopf nennt keine Gegenlesart. Vorschlag: `offen` am 10. März 2025, Frage auf den 11. März stellen.

### 2.2 Oberösterreich und Steiermark: gemeinsame Ethikkommission
`OoeKAG/Dienste.lean`, `StKAG/Dienste.lean`, `eigeneEthikkommissionNoetigGeltend`.
§ 18 Abs 1a Oö. KAG und § 28 Abs 1 StKAG erlauben eine Kommission für mehrere Krankenanstalten. `true` unter dem Namen „eigene
Ethikkommission nötig“ behauptet mehr. Vorschlag: `ethikkommissionEinzurichten` und im Docstring die gemeinsame Kommission nennen.

### 2.3 Steiermark: rechtskräftige Verlängerung nach verspätetem Antrag
`StKAG/Bewilligung.lean`, `erloschenOhneBetriebsbewilligung`, Zweig `.bewilligt`.
War der Antrag nicht rechtzeitig, wird eine rechtskräftig bewilligte Verlängerung übergangen (`some true`). Ob ein solcher
Bescheid wirkt, ist eine Frage der Rechtskraft, die das StKAG nicht beantwortet. Vorschlag: `none`.

### 2.4 Frage zur Versicherung ohne die Trägerbedingung
`Fragen/KrankenanstaltenBewilligung.lean`, `ooe_versicherung_klein`.
„Privates Spital“ heißt ohne Öffentlichkeitsrecht. Betreibt es eine Gebietskörperschaft, eine Körperschaft öffentlichen Rechts
oder deren Eigengesellschaft, verlangt § 27a Abs 1 keine Versicherung (bei der Eigengesellschaft Durchgriff). Die Frage sollte den
sonstigen Träger nennen.

## Klasse 3: Lücken

### 3.1 Errichtungsbewilligung Steiermark und Salzburg
`StKAG/Bewilligung.lean`, `Antrag`; `SKAG/Bewilligung.lean`, `Antrag`, `errichtungGeltend`.
* § 4 Abs 9 StKAG (Hygiene und Wissenschaft, technische und wirtschaftliche Anforderungen, Barrierefreiheit) fehlt als Eingabe.
* § 4 Abs 2 StKAG („kann … nur erteilt werden, wenn“, „unbeschadet“ anderer Voraussetzungen) und § 7 Abs 1 SKAG („darf nur“)
  nennen notwendige Bedingungen; `erteilen` braucht mindestens eine ausgewiesene Lesart.
* § 6 SKAG: Die Bedenken (Abs 1) gelten nur für physische Personen. Für juristische Personen ohne Gebietskörperschaften verlangt
  Abs 2 zusätzlich die Berufung durch Gesetz oder Satzung und den zu erwartenden gesetzmäßigen Betrieb. Die erste Bedingung fehlt;
  eine Gebietskörperschaft mit `personOhneBedenken := .nein` wird zu Unrecht abgewiesen.

### 3.2 Versicherungsvertrag und Durchgriff in Salzburg und der Steiermark
`SKAG/Bewilligung.lean`, `StKAG/Bewilligung.lean` (`open … durchgriff vertragGenuegt`).
Die Köpfe führen § 20a und § 17 als modelliert, § 20a Abs 2 und § 17 Abs 2 haben aber keine eigene Funktion und keinen Satz. Die
geöffneten oberösterreichischen Funktionen haben den Stichtag 5. August 2011: für Salzburg zu spät (§ 20a ab 1. Juni 2011), für die
Steiermark zu früh (`some` vor dem 7. Dezember 2012).

### 3.3 Zurücknahme der Errichtungsbewilligung und weitere Eingriffe
§ 98 Abs 1 Oö. KAG, § 13 Abs 1 SKAG, § 15 Abs 1 StKAG (jeweils „ist zurückzunehmen“ oder abzuändern) sind weder modelliert noch
unter „Nicht modelliert“ genannt, obwohl die Überschriften die Zurücknahme ankündigen. Ebenso § 13 Abs 3a SKAG (Abänderung bei
überholten Auflagen) und § 4 Abs 4 SKAG (Anpassung an den Krankenanstaltenplan): `betriebsbewilligung` kann dort `keine` geben.

### 3.4 Fristfunktionen ohne Stichtag
`zuruecknahmeWegenNichtbeginnsErlaubt`, `erloschenWegenNichtbeginns`, `erloschenOhneBetriebsbewilligung`,
`erloschenDurchUnterbrechung`, `zuruecknahmeWegenNichtaufnahme` rechnen für jedes Erteilungsdatum mit der heutigen Fassung, ohne
`Geltend` im Namen und ohne datierte Variante. Mindestens als Annahme nennen.

## Klasse 4: Text

* 4.1 `Fragen/KrankenanstaltenBewilligung.lean`, `sbg_baufrist`: „eine Verlängerung wurde hier nicht beantragt“ passt nicht; die
  Frage sagt davon nichts, und § 10 Abs 2 SKAG kennt keinen Verlängerungsantrag (das ist § 16 Abs 2 StKAG).
* 4.2 `OoeKAG/Bewilligung.lean`, „Nicht modelliert“: „Mehrstandortregel (Abs 5a, 6)“; § 5 Abs 6 regelt Auflagen und Bedingungen.
* 4.3 `OoeKAG/Bewilligung.lean`, `Betriebsantrag.leitungenNamhaft`: § 6 Abs 2 Z 4 verlangt auch, dass die Bestellung nicht nach
  § 14 Abs 5 untersagt wurde; das Feld und sein Docstring sagen es nicht.
* 4.4 Prüfblatt, drei Zeilen „no effect“ nachgelesen: Oö. § 4 ist falsch eingestuft (Abs 5, siehe 1.3); Salzburg § 11 ist falsch
  eingestuft und falsch benannt („Forschung und Lehre“; er regelt die Errichtung durch Krankenversicherungsträger); Salzburg §§ 8
  und 9 (Antrag, Parteien) sind zutreffend. Auch die Blutdepot-Zeile braucht § 80 (1.1).

## Erledigung

Jeder Fund wurde gegen den geltenden Text geprüft. Danach bauen die neun Module und die Fragen mit `--wfail`.

| Fund | Ergebnis |
|---|---|
| 1.1 | Behoben: `oeffentlich` als Eingabe; privat höchstens `offen`, die Spannung zwischen § 80 Abs 1 und § 51b Abs 1 steht im Kopf. |
| 1.2 | Behoben: `landeskommissionZustaendig`, Frage `sbg_uni_ethik` neu gefasst. |
| 1.3 | Behoben: `bewilligungNoetig` für Oberösterreich und Salzburg. |
| 1.4 | Behoben: die Gewaltschutzgruppe ist in allen drei Ländern auch Eingabe der Kinderschutzgruppe. |
| 1.5 | Behoben: `ausbildungOderGleichwertig`. |
| 2.1 | Behoben: an freien Fristenden `none`; Frage auf den 11. März 2025 gelegt. |
| 2.2 | Behoben: `ethikkommissionEinzurichten`, gemeinsame Kommission im Docstring. |
| 2.3 | Behoben: `none` nach dem ursprünglichen Ende. |
| 2.4 | Behoben: die Frage nennt den sonstigen Träger. |
| 3.1 | Behoben: § 4 Abs 9 StKAG als Eingabe, ebenso § 4 Abs 5 StKAG (beim Nachlesen gefunden); § 6 SKAG nach physischer Person, juristischer Person und Gebietskörperschaft getrennt. Die gebundene Entscheidung bleibt als Lesart, `nachWortlaut` und `errichtung_lesart` zeigen den Unterschied. |
| 3.2 | Behoben: eigene `vertragGenuegt` und `durchgriff` mit dem Stichtag des jeweiligen Landes. |
| 3.3 | Behoben: `errichtungsbewilligungEingriff` in allen drei Ländern; § 13 Abs 3a und § 4 Abs 4 SKAG unter „Nicht modelliert“. |
| 3.4 | Behoben: Fristfunktionen mit `…Geltend` und datierter Variante. |
| 4.1 bis 4.3 | Behoben (4.3 siehe unten). |
| 4.4 | Prüfblatt berichtigt. |

## Rechtsprechung und frühere Fassungen (nach dem Review ergänzt, ungeprüft)

Die Rechtsprechungsabschnitte der neun Module und die Fassungsdaten kamen danach dazu. Dabei geändert: § 4 Abs 5 StKAG führt nun zwei
Lesarten (`bedarfsteil`): Bei in den Verordnungen nach dem G-ZG geregelten Leistungen und fehlender Übereinstimmung ist das Ergebnis
`offen`. Die Stichtage von § 13 SKAG sind auf den 1. März 2015 berichtigt.
Ebenfalls nach dem Review, von der Zeitprüfung gemeldet: `antragRechtzeitig` (§ 16 Abs 2 StKAG) rechnet die drei Monate jetzt vom
Fristende zurück (vorher vom Antragstag vorwärts, was am Monatsende zwei Tage zu spät zuließ); Beispiel `antrag_monatsende`.
