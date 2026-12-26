# Review: BRPG, Lehrgänge und Verfahren (§§ 4 bis 12 BRPG, §§ 70, 71, 74 SchUG)

Datum: 26. Dezember 2026. Gegenstand: die Module `BRPG/Widerspruch`, `BRPG/Lehrgang`, `BRPG/Uebergang`, `BRPG/Kommission`,
`BRPG/Gebuehren`, `Fragen/BerufsreifepruefungLehrgang` und die Änderungen an `BRPG/Pruefung` und `BRPG/Zugang`.
Vorgehen nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst Normtexte, Fragen und Signaturen mit eigenen Antworten,
danach Definitionen, Sätze und Prosa. Geprüft nur gegen die gespeicherten RIS-Texte, ohne neue Abfrage und ohne Build.

Nicht prüfbar: Die Texte der angeführten Entscheidungen des BVwG (W227 2221233-2, W128 2250201-1, W227 2237340-1,
W111 2311459-2) liegen nicht im Zwischenspeicher, ebenso wenig die als leer gemeldeten Judikaturabfragen. Zu W111 2294156-2
stützt nur das schon bestehende Zitat in `BRPG/Pruefung.lean` die Aussage von `erfasst .lehrgangsAbschluss`.

## Klasse 1 (verdrehte Ungleichungen, Rundung)

Keine Funde. Die Grenztage (15./16. März 2027, 24. Dezember, Karfreitag, drei Monate rückwärts, zwölf Monate, fünf Jahre,
31. Dezember 2008 und 2011) stimmen mit der eigenen Rechnung überein.

## Klasse 2 (sachliche Widersprüche)

### 2.1 `Lehrgang.anerkennungWirkt`: zu lang befristete Anerkennung trägt an keinem Tag
`anerkennungWirkt` verbindet `dauerZulaessig ab bis` mit der Geltung am Tag. Gegenbeispiel:
`anerkennungWirkt ⟨2026,9,1⟩ ⟨2032,9,1⟩ false ⟨2027,1,1⟩ = .nein`. § 8 Abs 2 BRPG begrenzt die Dauer, auf die anerkannt
wird („auf die Dauer von höchstens fünf Jahren“), nennt aber keine Unwirksamkeit eines Bescheids mit längerer Frist; die
Anerkennung erfolgt nach Abs 3 durch Bescheid.
Vorschlag: Bei unzulässiger Dauer innerhalb von `ab` bis `bis` (ohne Planänderung) `.offen` statt `.nein`, mit Beispiel;
außerhalb des Zeitraums bleibt `.nein`.

### 2.2 `Kommission.terminOrgan`: andere lebende Fremdsprache ergibt `none`
Docstring: der Text sage für eine andere Sprache nichts. § 6 Abs 1 Satz 2 BRPG weist dem Bundesminister die genannten und die
durch Verordnung bestimmten Sprachen zu und sagt dann „hinsichtlich der übrigen Teilprüfungen durch den Vorsitzenden“.
Eine Teilprüfung in einer nicht erfassten Sprache ist eine solche übrige; auch § 8a Abs 4 Z 2 kennt die „Lebende
Fremdsprache“ (sofern nicht von Z 1 erfasst) als örtlich behandelt.
Vorschlag: `if genannteSprache then some .bundesminister else some .vorsitzender`, Beispiel und Docstring anpassen. Soll die
andere Lesart möglich bleiben, sie benennen, statt Schweigen des Textes zu behaupten.

## Klasse 3 (überzogene Behauptungen)

### 3.1 `Uebergang.wahlrecht` bei `.n2011`: Wahlrecht der Zugelassenen ohne die Beschränkung auf § 3 Abs 1a
Für `some ⟨2011,5,20⟩` liefert die Funktion `zulassungsrechtOderNeuZulassung`, der Konstruktor beschreibt das als Wahl der
ganzen Rechtslage bei Zulassung. § 11c Satz 1 gewährt das nur „hinsichtlich des § 3 Abs. 1a“. Die Beschränkung steht bloß
im Abschnitt ‚Geltungsbeginn‘, nicht an Funktion, Konstruktor, Satz `wahl_nur_bei_zulassung_vor_novelle` und in den
Befunden.
Vorschlag: im Docstring von `wahlrecht` und von `Wahlrecht.zulassungsrechtOderNeuZulassung` ausdrücklich nennen (bei `.n2011`
nur zu § 3 Abs 1a), oder einen eigenen Konstruktor führen.

### 3.2 `Uebergang`, Befund ‚Alte Antritte, alte Regel‘
Die Prosa sagt, wer vor dem 1. September 2015 nicht bestanden hat, habe nur zwei Wiederholungen gehabt.
`alte_antritte_hoechstens_zwei` verlangt zusätzlich, dass auch der neue Antritt vor diesem Tag liegt (und der alte ab dem
1. September 2008). Das eigene Modell gibt für `wiederholung false 3 ⟨2015,6,15⟩ ⟨2016,1,15⟩` `.offen`.
Vorschlag: ‚Für Wiederholungen vor dem 1. September 2015 (Antritt ab 1. September 2008) höchstens zwei.‘ Ebenso im
Docstring des Satzes.

## Klasse 4 (kleinere Unschärfen)

### 4.1 `Kommission`, Befund zum fehlenden Nachweis
‚bei abgeschlossener unvollständig (`ohne_nachweis_nie_vollstaendig`)‘: Der Satz beweist nur `≠ .ja`. Das `.nein` zeigt nur
das Beispiel in `ansuchen_ausgaenge`. Vorschlag: diesen Satz mit anführen oder `.nein` allgemein beweisen.

### 4.2 § 74 SchUG: in zwei Modulen verschieden sicher
`Uebergang` (Befunde) nennt die Geltung von § 74 SchUG für das BRPG-Verfahren nicht entschieden; `Widerspruch` rechnet mit
§ 74 Abs 2, 4 und 5, und `frage_widerspruch_zwei_wochen` sagt ohne Vorbehalt, der Postlauf zähle nicht. § 10 BRPG verweist
nur auf §§ 70 und 71. Für Abs 2 und 4 nennt das Modul eine Entscheidung, für Abs 5 keine.
Vorschlag: in Annahme 2 und in der Antwort als Annahme des Modells kennzeichnen und die beiden Module angleichen.

### 4.3 `Uebergang.wiederholung`: Drei-Monats-Zweifel reicht über den 2. April 2017 hinaus
Bedingt ist der Zweig nur durch den Tag `vorher`. `wiederholung true 1 ⟨2017,3,31⟩ ⟨2017,6,15⟩ = .offen`, obwohl am Tag der
Wiederholung § 8a Abs 2 den Satz mit den drei Monaten nicht mehr enthält (§ 12 Abs 13).
Vorschlag: zusätzlich `Datum.lt neu ⟨2017,4,2⟩` verlangen oder die Lesart (Regel des alten Antritts wirkt fort) nennen.

### 4.4 `Lehrgang.anerkennung` vor dem 1. September 2008
Der Kopf sagt, davor gebe das Modell nichts an. `anerkennung` mit einem Stichtag im Jahr 2000 und
`lehrplanGleichwertig := .nein` liefert dennoch `.keinAnspruch`, mit `sonstige` `.nichtVorgesehen`.
Vorschlag: vor dem 1. September 2008 `.offen`, oder den Kopf auf `geeignet` beschränken.

### 4.5 `Gebuehren`: Lehrabschlussprüfung bei der Abgeltung nicht erwähnt
§ 4 Abs 3 Satz 3 BRPG ordnet für die Fachbereichsprüfung im Rahmen der Lehrabschlussprüfung die sinngemäße Anwendung von
§ 11 Abs 1 an. `Kommission` kennt diesen Fall nicht; er fällt unter `.andere` und damit auf `none`.
Vorschlag: unter ‚Nicht modelliert‘ nennen oder als eigenen Fall führen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 | Behoben: `anerkennungWirkt` gibt bei zu langer Befristung innerhalb der Frist `offen`, außerhalb und nach Planänderung `nein`; Beispiele ergänzt. |
| 2.2 | Behoben: eine andere lebende Fremdsprache ergibt `vorsitzender` (‚übrige Teilprüfungen‘, § 6 Abs 1 Satz 2). |
| 3.1 | Behoben: Docstrings von `wahlrecht` und des Konstruktors nennen die Beschränkung auf § 3 Abs 1a. |
| 3.2 | Behoben: Befund und Docstring auf Wiederholungen vor dem 1. September 2015 eingeschränkt. |
| 4.1 | Behoben: Befund nennt das Beispiel und was der Satz allgemein zeigt. |
| 4.2 | Behoben: § 74 SchUG ist in `Widerspruch`, in der Frage und in `Uebergang` als Annahme gekennzeichnet. |
| 4.3 | Behoben: der Zweifel gilt nur für Wiederholungen vor dem 2. April 2017; Beispiel ergänzt. |
| 4.4 | Behoben: `anerkennung` gibt vor dem 1. September 2008 `offen`. |
| 4.5 | Behoben: unter ‚Nicht modelliert‘ genannt. |

## Nachprüfung der Entscheidungen

Am 26. Dezember 2026 im RIS (Bundesverwaltungsgericht, Entscheidungstexte) abgerufen und an den Stellen gelesen, auf die
sich die Module stützen: W227 2221233-2 (Fristende 20. Juni und 10. Juli 2018, § 74 SchUG, verspätet), W128 2250201-1
(Zustellung 28. Oktober 2021, Ende 11. November, E-Mail, Einlangen 19. November), W227 2237340-1 (mündlich 7. Juli,
Belehrung 14. September, Widerspruch 15. September), W111 2311459-2 (Ablehnung der Zulassung, Rechtsweg) und
W111 2294156-2 (Widerspruch gegen die Abschlussprüfung eines Lehrgangs unzulässig). Alle tragen die Aussagen der Module.
Bei W227 2237340-1 steht ‚frist- und formgerecht‘ nur im Verfahrensgang; das Modul sagt das jetzt so.

## Schlussdurchsicht

* § 11d BRPG (`NOR40221380`, inzwischen außer Kraft) war nicht berücksichtigt: Für das Schuljahr 2019/2020 konnte eine Verordnung von den
  §§ 5, 6 und 8a abweichen. Die Verordnung ist nicht gelesen. `terminOrgan`, `vorschlagRechtzeitig`, `betrauungBis`, `termineBis` und die
  Wiederholung im Lehrgang geben für diese Zeit jetzt `none` bzw. `offen`.
* Der Befund zum 24. Dezember auf der Seite „Befunde“ nennt jetzt die Annahme (§ 74 SchUG).
