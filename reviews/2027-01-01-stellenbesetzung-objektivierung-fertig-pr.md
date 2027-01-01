# Gegenprüfung Stellenbesetzung Sbg, Ktn, OÖ, Stmk, Bgld (1. 1. 2027)

Inoffiziell, keine Rechtsauskunft. Zuerst eigene Antworten aus den Texten, dann Diff, dann das frühere Review. Nichts geändert, kein Build
(Gegenbeispiele aus dem Code von Hand nachvollzogen).

**Klasse 1: 0, Klasse 2: 2, Klasse 3: 1, Klasse 4: 6**

## Klasse 2
1. `AustrianLawLean/SbgObjV/Auswahl.lean`, `vorrangArbeitslos`, `Person`, damit `reihungZ2Z3`/`endauswahl`.
   § 7 Abs 3 Z 2: „Arbeitslose ... sind gegenüber Bewerberinnen oder Bewerbern **in aufrechten Beschäftigungsverhältnissen** vorzureihen.“
   Das Modell reiht Arbeitslose vor jede nicht arbeitslose Person. Gegenbeispiel: gleiche Punkte, zwei Männer; A arbeitslos, B Student ohne
   Beschäftigung und alleiniger Familienerhalter. Nach dem Text greift Z 2 nicht, nach Z 3 liegt B vorne; `endauswahl` gibt `.a`.
   Behebung: Feld „in aufrechtem Beschäftigungsverhältnis“ (Pflichtfeld); Z 2 nur bei arbeitslos gegen beschäftigt.
2. `AustrianLawLean/KrntStBesG/Vertraege.lean`, Docstring und Ergebnis `hoechstbezugGewahrt` (Anwendung auf Zugewiesene), `besitzstandGreift`.
   § 1 Abs 4: „Bei Anwendung des Abs. 3 darf die besoldungs- oder entgeltrechtliche Stellung in folgenden Fällen nicht verschlechtert werden“.
   Der Docstring wendet die Obergrenze (`gilt = ja`, Summe) ohne diesen Vorbehalt an. Gegenbeispiel: Zugewiesener, Gehalt seit 24 Monaten
   130 000, Obergrenze 120 000: `besitzstandGreift` = `ja`, `hoechstbezugGewahrt d ja 130000 0 (some 120000)` = `nein`. Der Text verbietet
   dort gerade die Kürzung. Behebung: Vorbehalt im Docstring und bei Besitzstand `offen` (oder eigener Parameter), mit Beispielsatz.

## Klasse 3
3. `KrntStBesG/Vertraege.lean`, `befristungZulaessig`, Zweig `some f`. § 2 Abs 4: „die in Gesetzen für die Betrauung mit der Funktion
   vorgesehene Frist ... zu vereinbaren“. Sieht das Gesetz eine Höchstfrist vor (etwa Bestellung „auf höchstens fünf Jahre“), ist ein
   Dreijahresvertrag nicht klar unzulässig; `befristungZulaessig d (some 60) 36` = `nein`. Behebung: `f` als feste Frist benennen (Annahme) und
   Höchstfristen trennen bzw. `offen`.

## Klasse 4
4. `SbgObjV/Auswahl.lean`, „Geltungsbeginn“ und „Befunde“: „Vor dem 1. 10. 2025 ... die fünf besten“. Die Fassung von § 3 vom 1. 12. 2017 bis
   30. 11. 2020 ist laut Kopf nicht gelesen; Aussage auf 9 bis 11/2017 und 12/2020 bis 9/2025 einschränken.
5. `SbgObjV/Auswahl.lean`, `mitFrauenvorzug`: ohne Gutachten immer `.offen`, auch wenn `ausnahme = nein` und Z 2 für die Frau spricht
   (dann liegt sie mit und ohne Z 1 vorne). Zu vorsichtig, nicht falsch; Lesart nennen.
6. `KrntStBesG/Vertraege.lean`, Kopf: `@nicht-modelliert ...abs3/satz3: Abstufung` steht zweimal auf `satz3`; die Abstufung ist Teil von Satz 2
   (nach dem Strichpunkt).
7. Alle fünf Modulköpfe und PRUEFBLATT Abschnitt 3: Judikatur nur Vwgh/Lvwg/Vfgh gesucht, Verträge gehören aber vor den OGH. Meine
   Justiz-Abfrage „Stellenbesetzungsgesetz“: 1 Treffer, RS0124311 (Normen StBesG § 1 und UG; nach den Normangaben Bundesrecht, Text nicht
   gelesen). Suche ergänzen und nennen.
8. `BgldVertragsschablonenV/Schablonen.lean`, `wartefristGewahrt`: auch 120 Monate ergeben `ja`; dass „erst nach Ablauf von fünf Jahren“
   eine Mindest- und keine genaue Frist ist, ist eine Lesart und fehlt im Docstring.
9. `SbgObjV/Auswahl.lean`, `endauswahl`: ungültige Punkte (`endbewertungZulaessig` falsch, etwa 60 fachlich) werden still gereiht.

Hinweis ohne Zählung: Bgld § 3 Z 19 sagt „Neben den Vertragselementen gemäß Z 1 und 18“ (wohl „bis“); Kandidat für die Seite „Fehler“
(schon in den Fassungen 2020 so).

## Blinde Antworten gegen Modell
Alle 13 Fragen gleich: Sbg 31 Punkte nein; Vorauswahl ja; Frauenvorzug ja; Ktn 7 Jahre nein; Prämie zählt mit; OÖ einwohnergrößte Gemeinde
ja; andere Rahmen ja; Stmk 50:50 nein; Stmk Entgelt nein; Bgld 30+30:40 ja; Kündigung 1. 7. 2027 erst 31. 3. 2028; 40 Werktage nein;
Abfertigung neben BMSVG nein. Grenztage und Grenzwerte gleich. Abweichungen nur in den selbst konstruierten Fällen (Funde 1 bis 3).
Blind offen gesehen und im Modell auch offen bzw. als Lesart: Gleichstand in der Vorauswahl, Minderheitsgemeinde mit Sitz (OÖ), Ausnahme
beim Frauenvorzug.

## Früheres Review, PRUEFBLATT

* Fixes halten: Vorauswahl vor 1. 10. 2025 `offen` (an `LSB40024503` bestätigt: fünf bei Z 1 bis 3); `mitFrauenvorzug` offen bei offener
  Ausnahme; Stmk Satz 5; OÖ-Frage Salzburg; Fragen zu Führungsfunktion, § 3 Abs 3 Z 1 bis 3, „diese Kündigung“; `endauswahl` ab 1. 10. 2025;
  Gleichstand und Modellstelle; Kopf zu § 4 K-StBesG. Fund 9 (§ 1 Abs 3) ist behoben, lässt aber Abs 4 offen (Fund 2 oben).
* Frühere Fassungen Bgld § 3 (`LBG40022197`, `LBG40022906`) nachgelesen: Z 1 (Dauer, Frist), 12, 13, 14 in den modellierten Regeln gleich;
  Z 4 und 6 vor 21. 10. 2020 anders. Das Modell passt dazu.
* Nachgelesene „no effect“: Sbg § 5 (nur Kommission), Stmk § 3 (Form, Beratung), Bgld Schablonen § 2 (Organpflichten, Schriftform): bestätigt.
  OÖ § 3 Abs 1 („neben dem nur erfolgsabhängige sonstige Leistungen zulässig sind“) wäre modellierbar, ändert aber keine bestehende Funktion.
* Wiederholte Abfrage „Objektivierungsverordnung 2017“ (Vwgh): 0, wie angegeben.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | `vorrangArbeitslos` reiht Arbeitslose nur vor Personen in aufrechtem Beschäftigungsverhältnis (neues Pflichtfeld, Beispiel). |
| 2 | `hoechstbezugZugewiesen` mit dem Vorbehalt des § 1 Abs 4, Docstring ergänzt. |
| 3 | Annahme „feste Frist“ im Docstring. |
| 4 | Aussage zu früheren Fassungen auf die gelesenen beschränkt. |
| 6 | Schlüssel auf Satz 2. |
| 5, 7 bis 9 | als offene Punkte belassen (vorsichtig bzw. Lesart); Suche beim OGH nicht nachgeholt. |
