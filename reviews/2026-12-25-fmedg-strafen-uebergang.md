# Review: FMedG, Strafen, Übergangsrecht 2015, Einrichtung und Aufzeichnungen, 25. 12. 2026

Geprüft: `FMedG/Strafen.lean`, `FMedG/Uebergang.lean`, `FMedG/Einrichtung.lean`, `FMedG/Aufzeichnungen.lean`, die letzten
fünf Fragen in `Fragen/Kinderwunsch.lean` und die geänderten Absätze in `FMedG/Spende.lean` und `FMedG/Zulaessigkeit.lean`.
Methode nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst die Fragen und Grenztage nur aus den Normtexten
beantwortet, dann mit den Modellen verglichen. Es wurde nicht gebaut. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Ergebnis

Kein Fund der Klasse 1. Sechs Funde der Klasse 2, zwei der Klasse 3, fünf der Klasse 4. Geändert wurde nichts.

Die Zitate in „…“ der vier Modulköpfe stehen wörtlich in den gespeicherten Normtexten. Beträge und Tage der
Ersatzfreiheitsstrafen (50 000/14, 10 000/7, 5 000/3; alt 36 000, 7 260, 3 600), die 30 Jahre, der 31. März und der
30. September stimmen. Die Antworten der fünf Fragen decken sich im Ergebnis mit den eigenen (Einschränkung in Fund 11).

## Klasse 2: Widerspruch zwischen Text und Modell

### 1. `Uebergang.formAm`: „schriftlich“ steht seit 2015 nicht mehr im Gesetz

§ 8 Abs 1 (`NOR40168495`, ebenso `NOR40204955`) verlangt die Zustimmung und nennt als Form nur den Notariatsakt (bei
Lebensgefährten oder Keimzellen Dritter). Die alte Fassung (`NOR40124518`) verlangte bei Ehegatten ausdrücklich die
„schriftliche Zustimmung“; dieses Wort ist 2015 entfallen. Schriftlich festzuhalten ist nach Abs 4 nur der Widerruf, durch den
Arzt. Abs 3 („Die Erklärung hat zu enthalten“) regelt den Inhalt. Dennoch liefert `formAm .ehe false` und
`formAm .eingetragenePartnerschaft false` ab dem 24. 2. 2015 `.schriftlich`, als **Lesart** bezeichnet, aber fest
verdrahtet (AGENTS 3.2, offene Lesarten und Schweigen des Textes). Darauf beruht auch `form_ehe_unveraendert` („Für
Ehegatten und Lebensgefährten ist die Form vor und nach 2015 gleich“): Für Ehegatten ohne Keimzellen Dritter gibt der
Wortlaut das nicht her. Vorschlag: eigener Ausgang (etwa „keine Form genannt“) oder offen, und den Satz auf
Lebensgefährten beschränken. Die Materialien wurden nicht gelesen.

### 2. `Uebergang.altFenster`: Eizellen der Partnerin werden erlaubt

§ 3 Abs 3 (`NOR40160924`): Eizellen „dürfen nur bei der Frau verwendet werden, von der sie stammen“. Das erfasst auch die
Eizellen der Partnerin. `Keimzellen` kennt nur `eizellenDritter` („Eizellen einer dritten Person“). Gegenbeispiel: zwei
Frauen in Lebensgemeinschaft, In-vitro-Fertilisation im Jänner 2015 mit den Eizellen der einen, Übertragung auf die andere.
Mit `eizellenDritter := false` ergibt `pruefenAm` `.altErfuellt`, nach dem Text ist es unzulässig. Ebenso fehlen fremde
entwicklungsfähige Zellen. Der Doc-Kommentar („Eizellen nur die eigenen“) sagt das Richtige, die Eingabe bildet es nicht ab.

### 3. `Strafen.rahmenAlt`: Strafrahmen für Verhalten, das die alte Fassung nicht erfasst

`rahmen` gibt für Taten von 2002 bis 23. 2. 2015 je Konstruktor einen Strafrahmen, obwohl die alten Ziffern enger sind:

* `p22ZurVerfuegung` (7 260 Euro): § 22 Abs 1 Z 2 alt nennt nur „seinen Samen“, keine Eizellen.
* `p22Verwendung` (36 000 Euro): Z 3 alt nennt nur „entgegen § 9“, ohne § 10, § 14 Abs 3 und ohne das Überlassen an andere.
  Beispiel: Ein Verstoß gegen § 10 im Jahr 2014 ergibt `.strafe ⟨36000, 14⟩`, richtig ist `.keinTatbestand` (§ 22 alt).
  Das Mischen von Samen ist erfasst, weil es damals in § 9 Abs 3 stand (`NOR12036056`).
* `p23DritteOrt`, `p23Paare`, `p24ZweiteAnstalt`: alt nur Samen eines Dritten.
* `p23Behandlung`: § 23 Abs 1 Z 1 alt nennt keine Präimplantationsdiagnostik.

Die Doc-Kommentare der Konstruktoren beschreiben die Fassung 2015 („Samen oder Eizellen“, „§§ 9, 10 oder § 14 Abs 3“),
der Aufrufer kann den Unterschied also nicht erkennen.

### 4. `Aufzeichnungen.meldung`: Meldepflicht ohne Pflichtigen

§ 21 Abs 1 trifft nur die ärztlichen Leiter der Krankenanstalten. § 19 Abs 1 alt (`NOR12036066`) traf zusätzlich die
Fachärzte, die in der Ordination mit dem Samen des Partners inseminieren. `meldung (kalenderjahr)` fragt nicht, wer meldet.
Für einen solchen Facharzt und das Jahr 2026 ergibt sie `.goeg …`; nach § 21 hat er nicht zu melden. Vorschlag: Eingabe für
den Pflichtigen und eigener Ausgang.

### 5. `Einrichtung.verwendung (.untersuchen …)`: Voraussetzung für Samen und Eizellen fehlt

§ 9 Abs 2 Satz 2 beschränkt Untersuchung und Behandlung von Samen und Eizellen nur, wenn sie „für medizinisch unterstützte
Fortpflanzungen verwendet werden sollen“. `Handlung` nennt entwicklungsfähige Zellen, Samen und Eizellen, `untersuchen` hat
diese Eingabe aber nicht. Gegenbeispiel: eine Samenuntersuchung zu anderen Zwecken (etwa ein rein diagnostisches
Spermiogramm). Mit `erforderlich := .nein` (nicht zur Herbeiführung einer Schwangerschaft) ergibt das Modell `.verboten`.

### 6. Kopf `Einrichtung.lean`, Geltungsbeginn

„Jede Funktion nimmt den Tag der Handlung; davor gibt sie `nichtModelliert`.“ Nur `verwendung` nimmt einen Tag.
`erforderlich`, `zulassungEntscheidung` und `einschreiten` haben keinen.

## Klasse 3: Behauptung geht über den Beweis hinaus

### 7. „Drei Tatbestände erst seit 2015“ und „genau diese drei“

`neue_tatbestaende_erst_2015` beweist nur, wo die Tabelle `rahmenAlt` den Wert `none` hat. Neu strafbar wurden 2015 auch die
in Fund 3 genannten Fälle (Eizellen, § 10, Überlassen, Präimplantationsdiagnostik in § 23 Z 1). Der Docstring „Genau diese
drei“ und der Befund stimmen nur für ganze Konstruktoren, das steht nirgends.

### 8. Befund zum 31. März 2024

„Die Meldung für 2023 konnte noch am 2. 4. 2024 erstattet werden“ steht ohne Vorbehalt. Bewiesen ist: rechtzeitig, **wenn**
§ 33 Abs 2 AVG oder Art 5 EuFrÜb gilt. Der Abschnitt „Nicht modelliert“ lässt selbst offen, ob eine Verfahrensfrist
vorliegt; die Meldung geht an eine GmbH. Die Bedingung gehört in den Befund. `meldung` nennt daneben als `termin` weiter den
31. 3. 2024.

## Klasse 4: Kleinere Unschärfen

9. Grenzen nur einseitig geprüft: 1. 5. 2011 (`formAm`, nur 30. 4.), 1. 1. 2010 (`pruefenAm`, nur 31. 12. 2009), 1992 in
   `meldung` (nur 1991), 1. 7. 1992 in `ausnahmeAuskunft` (nur 30. 6.). `form_ehe_unveraendert` sagt „(ab 1. 5. 2011)“, beweist
   aber nur den 23. gegen den 24. 2. 2015.
10. `zulassungEntscheidung`: Der Text verlangt die Möglichkeit zu einer „ausreichenden“ Beratung. Das ist eine Wertung, im
    Modell eine `Bool`-Tatsache.
11. `frage_strafe_arzt`: „Für eine Tat vor dem 24. Februar 2015 wäre das Höchstmaß 36 000 Euro gewesen“ gilt nur ab 2002;
    davor ist im Modell `nichtModelliert`.
12. Kopf `Einrichtung.lean`: „Zu §§ 9 und 14 Abs 3 wurde keine Entscheidung gefunden“ nennt keine Abfrage.
13. `FMedG/Spende.lean`, „Nicht modelliert“, führt § 14 Abs 3 ohne den Hinweis auf `FMedG/Einrichtung.lean`. In
    `altBis2014` erhalten zwei Frauen in eingetragener Partnerschaft den Grund `keineBeziehung`, nicht `gleichesGeschlecht`.

## Eigene Antworten an den Grenztagen (vor dem Vergleich)

| Frage | Antwort aus dem Text | Modell |
|---|---|---|
| Strafen 23./24. 2. 2015 | alt / neu (§ 26 Abs 5 „nach dem Inkrafttreten“, 24. 2. als neu ist Lesart) | gleich |
| Zwei Frauen 31. 12. 2014, 1. 1., 23. 2., 24. 2. 2015 | unzulässig, §§ 2 und 3 erfüllt, ebenso, neues Recht | gleich; anders bei Eizellen der Partnerin (Fund 2) |
| Zustimmung 30. 4. / 1. 5. 2011 | davor nicht geprüft / § 8 alt | gleich |
| Spenderunterlagen 24./25. 5. 2018 | keine Frist im Text / 30 Jahre | gleich |
| 30 Jahre ab 29. 2. 1996 | Ende 28. 2. 2026, ab 1. 3. übermitteln | gleich |
| Meldefrist 31. 3. 2024 | Ostersonntag; 2. 4. nur, wenn eine Verschiebungsregel gilt | Fund 8 |
| Berichtsjahre 2015 / 2016 | § 19 an den Landeshauptmann / § 21 | gleich; anders für Fachärzte (Fund 4) |
| Auskunft für ein 2012 gezeugtes Kind | nur mit Gericht (§ 26 Abs 3) | gleich |

## Gegengelesen

* § 6 (`NOR40168493`), § 10 (`NOR40168497`) und § 12 (`NOR40168499`): Die Einordnung ohne Rechengehalt ist vertretbar.
  § 6 Abs 2 enthält zwar ein Benachteiligungsverbot, aber ohne Zahl, Frist oder bestimmte Rechtsfolge.
* `ris.py judikatur "FMedG §23" --gericht Lvwg --text`: nur LVwG-S-2717/001-2017 (Text und Rechtssatz). Die Wiedergabe im
  Kopf von `Strafen.lean` (5 000 Euro, 2013 bis 27. 7. 2015, Unzuständigkeit) stimmt.
* § 15 und § 18 in der Fassung von 1992 (`NOR12036062`, `NOR12036065`): Die Angaben „keine Frist“ und „30 Jahre seit 1992“
  stimmen. § 25 Abs 1 bis 3 lautete schon vor 2015 gleich (`NOR12036072`).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Neuer Ausgang `Form.keineBesondereForm` für die Zeit seit 24. 2. 2015; `form_ehe_unveraendert` ersetzt durch `schriftform_entfallen` und `notariatsakt_unveraendert`; Befund im Kopf. |
| 2 | Feld `Keimzellen.eizellenFremd`: Eizellen und entwicklungsfähige Zellen, die nicht von der behandelten Frau stammen. |
| 3 | `Strafen.rahmen` und `ahndung` nehmen `altErfasst` (deckt der alte Wortlaut das Verhalten?); Befund umformuliert; Grenzbeispiel. |
| 4 | `Aufzeichnungen.meldung` nimmt `Melder`; Fachärzte ab dem Jahr 2016 `keine`. |
| 5 | `Handlung.untersuchen` mit `entwicklungsfaehig` und `fuerFortpflanzungBestimmt`; Beispiel für die diagnostische Untersuchung. |
| 6 | Kopf von `FMedG/Einrichtung.lean` berichtigt. |
| 7 | Mit Fund 3 erledigt (Befund sagt, dass andere Tatbestände enger waren). |
| 8 | Befund zum 31. 3. 2024 bedingt formuliert. |
| 9 | Grenzbeispiele 30. 4./1. 5. 2011, 31. 12. 2009/1. 1. 2010, 1992 und 1. 7. 1992. |
| 10 | Die Beratungsmöglichkeit ist eine `Wertung`. |
| 11 | Frage nennt den 1. Jänner 2002 als Beginn. |
| 12 | Abfragen im Kopf genannt (§§ 9, 14: Justiz und VwGH, kein Treffer). |
| 13 | Verweis in `FMedG/Spende.lean` ergänzt; zwei Frauen in eingetragener Partnerschaft bis 2014: `gleichesGeschlecht`. |
