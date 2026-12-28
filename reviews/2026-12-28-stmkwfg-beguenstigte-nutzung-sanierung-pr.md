# Review: Stmk. WFG 1993 (begünstigte Personen, Nutzung, Förderungsarten, Sanierung, Mietzins)

Inoffiziell, keine Rechtsauskunft. Unabhängige semantische Prüfung eines KI-Agenten.

Geprüft: die fünf neuen Module `StmkWFG/{Beguenstigte,Foerderungsarten,Mietzins,Nutzung,Sanierung}.lean` und `Fragen/WohnbaufoerderungSteiermark.lean`
gegen die RIS-Texte (Gesamtfassung zum 28. Dezember 2026, Gesetzesnummer 20000948), einschließlich §§ 53, 55, 56.
Die Rechtsprechungsabfrage zu § 47 (VwGH) wurde wiederholt: ein Treffer, Ro 2018/16/0015, Zitat wörtlich richtig. Gebaut wurde nicht.

## Befunde

### F1 (K1) `werberZulaessig` verlangt die Vermieterzustimmung für jede Förderung eines Mieters
`StmkWFG/Sanierung.lean`, `werberZulaessig` (`.mieter z => innerhalbEinerWohnung && z`).
§ 45 Abs 3: „Wenn Mieter um Förderung gemäß § 28 ansuchen, haben sie … die Zustimmung des Vermieters zur Vornahme der Arbeiten nachzuweisen.“
Ein Mieter, der um einen Förderungsbeitrag nach § 29 ansucht, bekommt ohne Nachweis `some false`; § 25 verlangt das nicht.
Vorschlag: Eingabe `zuschuesseNachParagraph28 : Bool`; `.mieter z => innerhalbEinerWohnung && (!zuschuesseNachParagraph28 || z)`; Beispiel für beide Fälle.

### F2 (K1) `assanierungZulaessig` lässt „Neubauten“ weg
`StmkWFG/Sanierung.lean`, `assanierungZulaessig`.
§ 24 Abs 1 Z 13: „… und durch die Maßnahme Neubauten oder zumindest 50 Prozent Neubauanteil geschaffen wird.“
Entstehen Neubauten bei einem Neubauanteil unter 50 % (etwa 40 %), sagt das Modell `.nein`. Der Doc-Kommentar nennt „Neubauten oder ein Neubauanteil“, der Code nicht.
Vorschlag: Eingabe `neubautenGeschaffen : Bool`; `.ja`, wenn `neubautenGeschaffen || 50 ≤ neubauanteilProzent`.

### F3 (K1) `errichtungsbeitragZurueck` sagt bei widmungswidriger Verwendung vor dem 1. September 2016 „nein“
`StmkWFG/Foerderungsarten.lean`, `errichtungsbeitragZurueck` (`widmungswidrig && !Datum.lt stichtag fassung47`).
§ 47 Abs 8: „Bei widmungswidriger Verwendung sind Förderungen zurückzuzahlen.“
`errichtungsbeitragZurueck ⟨2010,1,1⟩ false true = some false`. Der 1. September 2016 ist nur der Beginn der gelesenen Fassung; über frühere Tage weiß das Modell
nichts (`Kuendigung.rueckzahlungPflicht` gibt dort richtig `none`).
Vorschlag: liegt kein Grund nach § 13 vor, `widmungswidrig` und `stichtag < fassung47`, dann `none`.
In `beitragZurueck` ist die Bedingung wirkungslos (`fassung2024` liegt später) und kann entfallen.

### F4 (K2) `umfassend`: Gleichstellung ohne die Voraussetzung „dienen“
`StmkWFG/Sanierung.lean`, `umfassend` (`if 80 ≤ erwerbsminderungProzent then .ja`).
§ 24 Abs 2: „Maßnahmen, die den Wohnbedürfnissen von Schwerbehinderten (mindestens 80 Prozent Erwerbsminderung) dienen, sind umfassenden Sanierungen gleichgestellt.“
Gleichgestellt ist die Maßnahme, nicht jede Sanierung bei einer Person mit 80 %. Eine Dachsanierung in einem solchen Haushalt ergibt `.ja`
(und über `erhaltungFoerderbar` förderbare Erhaltungsarbeiten).
Vorschlag: zusätzliche Eingabe `dientWohnbeduerfnissenSchwerbehinderter : Wertung`, mit `Wertung.und` an die 80 % gebunden.

### F5 (K2) `vermietungZulaessig` sagt fest „nein“ trotz § 8 Abs 3a und Abs 4
`StmkWFG/Nutzung.lean`, `vermietungZulaessig`, Zweig `.anPerson false`.
§ 8 Abs 3a: „Von den Vermietungsvoraussetzungen gemäß Abs. 3 ist abzusehen, …“; Abs 4: „… kann das Land eine höchstens kostendeckende Vermietung der geförderten Eigentumswohnung bewilligen.“
Sind die Bedingungen des Abs 3a erfüllt (`abgehen = .abzusehen`) oder ist die Vermietung nach Abs 4 bewilligt, ist sie an nicht Begünstigte zulässig.
Vorschlag: Eingabe „Ausnahme nach Abs 3a angewandt oder nach Abs 4 bewilligt“, dann nicht `.nein`; mindestens im Doc-Kommentar sagen, dass nur Abs 3 und 6 geprüft sind.

### F6 (K2) `vermietungZulaessig`: Abs 6 bei juristischen Mietern als feste Sperre
`StmkWFG/Nutzung.lean`, `vermietungZulaessig` (`if !verpflichtet then .nein` vor allen Zweigen).
§ 8 Abs 6: „… nur zulässig, wenn sich der Wohnungseigentumsbewerber bzw. Mieter verpflichtet, ausschließlich die geförderte Wohnung zur Befriedigung seines dringenden Wohnbedürfnisses regelmäßig zu verwenden.“
Ein Dienstgeber, eine Gebietskörperschaft oder eine juristische Person als Mieter hat kein eigenes dringendes Wohnbedürfnis. Wer sich dann verpflichten muss
(oder ob die Klausel entfällt), sagt der Text nicht.
Vorschlag: in den Zweigen `zurWeitergabeAnDienstnehmer`, `anKoerperschaft`, `anBehindertenbetreuung` ohne Verpflichtung `.offen`, oder die Eingabe ausdrücklich
als Verpflichtung der Person, die darin wohnt, beschreiben.

### F7 (K2) `uebertragungZulaessig`: Zeitpunkt der Begünstigung und § 53 Abs 2a
`StmkWFG/Nutzung.lean`, `uebertragungZulaessig` (`.person beguenstigt …`).
§ 8 Abs 5: „Bei Kauf einer Mietwohnung durch den bisherigen Mieter gilt der Mietvertrag als erster Vertrag.“ § 53 Abs 2a letzter Satz: „Bei einer sonstigen
Übertragung von geförderten Objekten … an im selben Haushalt lebende nahe stehende Personen entfällt die Prüfung des Familieneinkommens.“
Wer `beguenstigt` mit der heutigen Lage füllt, bekommt für die Mieterin aus `frage_mietkauf_mehr_verdient` `some false`, obwohl die Frage „Ja“ antwortet.
Bei Übertragung an Haushaltsangehörige zählt das Einkommen nicht.
Vorschlag: Doc-Kommentar: `beguenstigt` ist nach Abs 5 beim ersten Vertrag zu beurteilen, bei § 53 Abs 2a ohne Einkommensprüfung.

### F8 (K2) § 52: Abs 6a ohne die Grenzen des Abs 6, Abs 6 als „ja“
`StmkWFG/Mietzins.lean`, `deckel6a`, `mietzinsSanierungZulaessig`.
§ 52 Abs 6a gilt „abweichend von Abs. 6“; Abs 6 letzter Satz: „Die Bestimmungen dieses Absatzes gelten für die Laufzeit der jeweiligen Hauptförderung, nicht jedoch für
eine allfällige Nachförderung … sowie für umfassende Sanierungen, wenn lediglich der Einbau eines Personenaufzuges gefördert worden ist.“
a) Nach Ende der Hauptförderung oder bei reiner Aufzugförderung sagt das Modell weiter `.nein`.
b) Assanierung mit Neuvermietung nach umfassender Sanierung, 2015 gewährt, ohne vorrangige Beiträge: `.ja`, obwohl die ungeprüften Positionen des Abs 6 die Miete begrenzen können.
Vorschlag: Eingabe `innerhalbAbs6 : Bool` (Laufzeit der Hauptförderung, nicht nur Aufzug) für `deckel6a`; wenn Abs 6 anwendbar ist und 6a nicht greift, `.offen` statt `.ja`.

### F9 (K3) § 35 gilt und ist weder modelliert noch als ausgelassen genannt
`StmkWFG/Beguenstigte.lean`, `jungfamilie`; Modulköpfe.
§ 35 Abs 1: „Familien mit drei oder mehr Kindern und Familien mit einem behinderten Kind … sowie Förderungswerber, die schwer behindert sind (mindestens 80 % Erwerbsminderung)
und das 40. Lebensjahr noch nicht vollendet haben, sind Jungfamilien bei der Förderung der Hausstandsgründung gleichgestellt.“ Abs 2 knüpft die Förderung an einen
Erwerb, der „nicht länger als ein Jahr zurückliegt“.
`jungfamilie` gibt für ein Ehepaar über 40 mit drei Kindern `some false`. Das Prüfblatt führt §§ 31 bis 35 als entfallen; entfallen sind nur §§ 31 bis 34.
Vorschlag: § 35 Abs 1 (Gleichstellung) und Abs 2 (Jahresfrist) modellieren, oder im Doc-Kommentar von `jungfamilie` („nur § 2 Z 13, ohne Gleichstellung nach § 35 Abs 1“)
und unter „Nicht modelliert“ nennen; Prüfblatt berichtigen.

### F10 (K3) Zwei als „ohne Wirkung“ geführte Paragraphen wirken
a) § 10a Abs 2: „Der Errichtung eines Eigenheimes gleichzustellen ist die Errichtung einer Wohnung durch andere Maßnahmen, sofern diese Wohnung zur eigenen Wohnversorgung
des Förderungswerbers bestimmt ist.“ Das betrifft `Bauart.eigenheim` (§ 49), `Abschlussart.eigenheim` (§ 50 Abs 2) und `Foerderfall.eigenheim`: dort im Doc-Kommentar nennen.
b) § 12 Abs 3: Pfandbelastung höchstens die Gesamtbaukosten, „bei Eigenheimen 70 % der Gesamtbaukosten“. Das ist eine Zahlenregel (auch über § 55 Abs 4), unter
„Nicht modelliert“ nur als „Sicherstellung“ genannt. Modellieren oder mit der Zahl als ausgelassen führen.

### F11 (K4) `alleMieterGebunden`: Trakte nach § 52 Abs 3
`StmkWFG/Mietzins.lean`. Bei selbständigen Trakten kann die Vereinbarung von den Mietern des Trakts getroffen werden; dann zählen dessen Mietgegenstände.
Vorschlag: im Doc-Kommentar der Eingaben sagen.

### F12 (K4) Antworten nennen das Land nicht
`Fragen/WohnbaufoerderungSteiermark.lean`. Außer der ersten Frage nennt weder Frage noch Antwort die Steiermark; die Antworten gelten nur dort.
Vorschlag: je Antwort „In der Steiermark …“ nach dem Ja/Nein/Offen.

### F13 (K4) Befund zu Graz zu weit
`StmkWFG/Sanierung.lean`, Befund „Grazer Grundstücke“: „Zwischen 10 und 30 Prozent antwortet das Modell dort mit `offen`.“ Bei `ausnahmefall = .ja` antwortet es `.ja`.
Vorschlag: „… ohne festgestellten Ausnahmefall …“.

### F14 (K4) Sätze und Docstrings
* `kauf_durch_mieter_zaehlt_mietbeginn` ist `rfl`, steht aber in Befunden und Modultabelle und ist nicht als ausgewiesen gekennzeichnet.
* `eigenheim_ohne_zusicherung`: Der Satz gilt für eine ohne wesentliche Unterbrechung geführte Bauführung und für `.andere`; der Docstring („ein Geschoßbau nicht“) sagt beides nicht.
* `Foerderungsarten.fassung47`: Docstring „§ 56 Zitat in `…Kuendigung`“ ist unverständlich; gemeint ist der Beginn der gelesenen Fassung des § 47 (kein Zeitpunkt aus § 56).

### F15 (K4) `baubeginnUnschaedlich`: unterbrochen und nicht fertig
`StmkWFG/Sanierung.lean`. § 49 Abs 1 verbietet beim Eigenheim nur, dass „die ohne wesentliche Unterbrechung erfolgte Bauführung“ beim Ansuchen abgeschlossen ist.
Ein nicht abgeschlossener Bau erfüllt das auch bei Unterbrechung; das Modell sagt `.offen`. Vertretbar als Lesart, dann als Lesart benennen; sonst `.ja` bei
`bauAbgeschlossenBeiAnsuchen = false`.

### F16 (K4) `beguenstigt`: keine bisherige Wohnung
`StmkWFG/Beguenstigte.lean`. Lit d betrifft Rechte an „einer bisher … verwendeten Wohnung“. Wer keine hat, muss nichts aufgeben. Vorschlag: im Doc-Kommentar sagen,
dass `verpflichtetZurAufgabe` dann `true` ist.

## Ohne Befund

Grenzwerte und Zahlen der §§ 2 Z 12 und 13, 10, 11, 15, 16, 27 bis 30, 38 bis 39, 42 bis 44, 23, 47 Abs 3, 50, 51, 52 Abs 2, 4, 7 und 8 sowie die
Geltungsbeginne nach § 56 wurden nachgeprüft und passen, soweit oben nichts anderes steht.

## Erledigung

Alle Funde am Gesetzestext nachgeprüft; keine zweite Prüfrunde.

| Fund | Erledigung |
|---|---|
| F1 | `werberZulaessig` hat die Eingabe `zuschuesseNachParagraph28`; Beispiele für beide Fälle |
| F2 | Eingabe `neubautenGeschaffen` |
| F3 | `errichtungsbeitragZurueck` gibt dort `none`; wirkungslose Bedingung in `beitragZurueck` entfernt |
| F4 | Eingabe `dientSchwerbehinderten` |
| F5 | Eingabe `ausnahme` (Abs 3a oder Abs 4); dann `offen` |
| F6 | bei juristischen Mietern ohne Verpflichtung `offen` |
| F7 | Doc-Kommentar zu Zeitpunkt und § 53 Abs 2a |
| F8 | Feld `innerhalbAbs6`; greift Abs 6 ohne Abs 6a, höchstens `offen` |
| F9 | § 35 unter „Nicht modelliert“ und im Doc-Kommentar von `jungfamilie` genannt; Prüfblatt berichtigt |
| F10 | § 10a Abs 2 im Doc-Kommentar und Kopf, § 12 Abs 3 mit 70 % als ausgelassen genannt |
| F11 | Doc-Kommentar |
| F12 | Antworten nennen die Steiermark |
| F13 | Befund eingeschränkt |
| F14 | `rfl`-Satz als ausgewiesen gekennzeichnet und aus der Modultabelle genommen; Docstrings berichtigt |
| F15 | als Lesart benannt |
| F16 | Doc-Kommentar |
