# Semantisches Review vom 25. Dezember 2026: Fischereigesetze Tirol, Kärnten, Salzburg (Vertiefung, vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/TirFischG/Gastkarte.lean`, `KtnFischG/Eignung.lean`, `SbgFischG/Eignung.lean`, `Fragen/FischereiVertiefung.lean` und das
Prüfblatt zum Paket.

## Prüfumfang

* Zuerst Fragen, Signaturen und Gesetzestexte (Fassung 25. 12. 2026) gelesen und eigene Antworten samt Grenztagen notiert, dann mit dem Modell verglichen.
* Lean-Gegenproben (`#eval` in einer Testdatei außerhalb des Repositorys) für 2.1, 2.2, 2.3 und 3.4. Kein voller Bau, kein Gate.
* Kopfzitate grob gegen die Gesetzestexte verglichen (kein `tools/zitate.py`): nur eine Auslassung mit „…“ weicht ab, kein Fund.
* RIS zusätzlich: VStG § 55; K-FG § 26 zum 1. 9. 2010 und 1. 6. 2016 (dieselbe Fassung `LKT40001753`); K-FV 2020 gesucht, nicht gefunden.

**Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 7, Klasse 4: 4.**

## Klasse 2: Sachliche Widersprüche

**2.1 Salzburg § 17 Abs 1: Docstring sagt „oder“, der Code rechnet „und“; ein abgewiesener Bewerber braucht keinen Nachweis mehr**
`SbgFischG/Eignung.lean`, `erstmalig` (Zeile 188 bis 193), `eignungSbg`.
Docstring: „Erstmals bewirbt sich, wer noch nie beworben hat **oder** keine gültige Jahresfischerkarte in den letzten fünf Jahren vor dem
1. Jänner 2003 […] nachweisen kann.“ Code: `!frueherBeworben && !(…)`, also nie beworben **und** keine alte Karte. Gesetz: „Erstmals bewirbt
sich **auch** eine Person, die nicht den Besitz einer gültigen Jahresfischerkarte innerhalb der letzten fünf Jahre vor Inkrafttreten dieses
Gesetzes nachweisen kann.“
Gegenbeispiel: `erstmalig true [] = false`, daher `eignungSbg ⟨2026,5,1⟩ false none false false = ja`. `frueherBeworben` ist als „frühere
Bewerbung“ beschrieben, also auch eine abgewiesene. Wer einmal ohne Zeugnis beworben hat und abgewiesen wurde, hätte damit die Eignung „nachgewiesen“.
Vorschlag: statt der Bewerbung eine frühere **Ausstellung** nach diesem Gesetz als Eingabe (als Lesart im Kopf, mit der wörtlichen
Gegenlesart, nach der auch ein solcher Inhaber ohne Karte 1998 bis 2002 „erstmals“ bewirbt: dann `offen`), Docstring anpassen.

**2.2 Salzburg §§ 16, 19: Im Voraus bezahlte Umlage macht die Karte im Modell ungültig**
`SbgFischG/Eignung.lean`, `Jahreskarte.umlagen`, `umlageGezahlt`, `jahreskarteGueltig` (Zeile 237 bis 245).
`umlageGezahlt` verlangt `z.jahr == tag.jahr`: Nur eine Zahlung, die **im** Kalenderjahr selbst geleistet wird, zählt. § 19 Abs 1 verlangt die
Umlage „für das betreffende Jahr“, nicht im betreffenden Jahr; § 16 Abs 4 lässt Karten für das folgende Jahr schon nach dem Landesfischertag
ausstellen, was nach § 16 Abs 3 lit d die vorherige Zahlung voraussetzt.
Gegenbeispiel: `ausgestellt := 2026`, `umlagen := [⟨2025,12,10⟩]`, Tag 1. 6. 2026 ergibt `some false`. Richtig wäre gültig.
Vorschlag: je Eintrag Beitragsjahr und Zahltag führen (`jahr == tag.jahr && Datum.le zahltag tag`), Beispiel mit Zahlung im Dezember davor.

**2.3 Kärnten § 26 Abs 5 bis 6a: `eignung` sagt „nein“, obwohl ein Weg des Gesetzes nicht modelliert ist**
`KtnFischG/Eignung.lean`, `Nachweis`, `eignung` (Zeile 150).
Nach Abs 6 sind anerkannte Unterweisungen und Studien aus anderen Ländern und EWR-Staaten, nach Abs 6a anerkannte Berufsausbildungen den
Nachweisen „gleichzuhalten“ (je mit Anerkennungsbescheid und vierstündiger Unterweisung). `Nachweis` hat dafür kein Feld; wer Bescheid und
vier Stunden hat, bekommt `nein`. „Nicht modelliert“ nennt Abs 6 und 6a, das rechtfertigt aber kein `nein`. Außerdem ist Abs 5 eine
Fiktion („gilt als erbracht, wenn“); dass ohne lit a bis e kein anderer Nachweis nach Abs 4 möglich ist, ist eine Lesart, die nirgends steht.
Vorschlag: Feld `anerkannt` (wie `eignungSbg`), das mit `4 ≤ kaerntenRechtStunden` zu `ja` führt; das `nein` sonst als Lesart ausweisen.

## Klasse 3: Unvollständig oder überzogen

**3.1 Kärnten § 26 Abs 4: Der Nachweis ist nur „bei der erstmaligen Antragstellung“ verlangt**
`KtnFischG/Eignung.lean` (Kopf, `eignung`); Fragen `frage_kaernten_drei_jahre`, `frage_kaernten_randjahr`.
Die Voraussetzung fehlt im Modell und in beiden Antworten („Abs 4 (Kenntnisse)“ steht nur als nicht modelliert). Wer 2016 bis 2018 schon
eine Kärntner Jahresfischerkarte hatte, stellt nach dem Wortlaut nicht „erstmalig“ einen Antrag; die Antwort „Offen“ setzt ohne Hinweis die
Gegenlesart voraus. Die Gegenlesart hat Gründe: lit b (frühere Kärntner Karte) liefe sonst weitgehend leer. Außerdem nennt das Gesetz für die
Karte keinen Ablauf (§ 26 Abs 9, § 28 Abs 2: Abgabe je Jahr); wer sie noch hat, stellt wohl gar keinen neuen Antrag.
Vorschlag: beide Lesarten im Kopf und in den Antworten nennen; Eingabe „erstmalig“ wie in Salzburg, bei früherer Karte ohne erfüllte lit `offen`
statt `nein`.

**3.2 Kärnten § 26 Abs 3 lit b und c: Tilgung nach VStG § 55 nicht als Lesart ausgewiesen**
`KtnFischG/Eignung.lean`, `keinesfallsVerlaesslich`, `keinesfallsVerlaesslich_litB` („schließt immer aus“), Frage `frage_kaernten_bestraft`.
VStG § 55 Abs 1 (`NOR40205659`): Ein Straferkenntnis „zieht, sofern gesetzlich nicht anderes bestimmt ist, keinerlei Straffolgen nach sich und
gilt mit Ablauf von fünf Jahren nach Eintritt der Rechtskraft als getilgt“. Ob eine getilgte Verwaltungsstrafe die Verlässlichkeit noch
ausschließt, ist mindestens offen; das Modell antwortet für jedes Alter der Strafe `ja`. Die Frageantwort sagt nur, „die Bestimmung“ regle das
nicht, und lässt das allgemeine Gesetz weg; auch das Prüfblatt nennt § 55 nicht.
Vorschlag: Eingabe `verwaltungsstrafeGetilgt`, bei `true` für lit b und c `offen`; Satzdocstring und Antwort anpassen.

**3.3 Kärnten § 30 Abs 3: ungültige Gastkarte „gilt“ im Modell**
`KtnFischG/Eignung.lean`, `gastGueltigKtn` (Zeile 329).
§ 30 Abs 3 letzter Satz: „Fischergastkarten, die den vorhergehenden Bestimmungen nicht entsprechen, sind ungültig“ (Name, Hauptwohnsitz, Tag
der Weitergabe, Abgabenbestätigung). Die Funktion gibt nur nach Daten `ja`; der Kopf führt Abs 3 bloß als „Formulare“. Tirol hat dafür den
Parameter `lesbarUndVollstaendig`.
Vorschlag: Parameter `entsprichtAbs3`, oder die Annahme im Docstring und unter „Nicht modelliert“ ausdrücklich nennen.

**3.4 Kärnten § 29 Satz 2: `gastWeitergabeW` kennt die Entziehung nicht**
`KtnFischG/Eignung.lean`, `gastWeitergabeW` (Zeile 357).
Während der Entziehung kann keine gültige Gastkarte erworben werden; die Funktion fragt nur § 27 lit a und b und antwortet für einen
Erwachsenen unter Entziehung `ja`.
Vorschlag: `erwerbGesperrt` einbeziehen, oder im Docstring sagen, dass `ja` nur „§ 30 Abs 1 steht nicht entgegen“ heißt.

**3.5 Kärnten: Abgaben 2023 ohne die damals geltende Verordnung**
`KtnFischG/Eignung.lean`, `jahresabgabeCent`, `gastabgabeCent`, Kopf „Geltungsbeginn“.
K-FV 2024 § 3 Abs 2 (`LKT40018719`) hebt erst mit 1. 1. 2024 die K-FV 2020 (LGBl Nr 79/2019) auf. 2023 stand also noch eine Verordnung in
Geltung, die nicht gelesen ist; das Modell gibt trotzdem die Gesetzesbeträge als sicher aus (`abgaben_verordnung`).
Vorschlag: K-FV 2020 aus dem LGBl lesen, oder 2023 auf `none` setzen.

**3.6 Kärnten: Befundtitel zu lit b und lit c sagt etwas Falsches**
`KtnFischG/Eignung.lean`, Kopf `## Befunde` (Zeile 61), `litC_folgt_litB`.
„Drei aufeinanderfolgende Jahre genügen auch für lit b“: lit c verlangt Karten **anderer** Länder, lit b zählt nur Kärntner. Dieselben Jahre
können nie beides sein; drei Folgejahre nach lit c genügen für lit b gerade nicht. Der Klammerzusatz widerspricht der Überschrift.
Vorschlag: Befund streichen; den Satz als Hilfslemma über Jahreslisten führen, nicht in der Modultabelle.

**3.7 Tirol: Antwort „Ohne schriftliche Zustimmung: Nein“ gilt nicht im Angelteich**
`Fragen/FischereiVertiefung.lean`, `frage_tirol_kind_begleitet`.
§ 35 Abs 4: Im Angelteich dürfen Kinder bis 14 „mit einer Begleitperson, die das 14. Lebensjahr vollendet hat“ fischen, ohne schriftliche
Zustimmung. Die Frage nennt kein Gewässer; die Einschränkung auf Fischwässer steht nur im Modulkopf. Im Prüfblatt ist § 35 als „ohne Wirkung“
geführt, das trifft nicht zu.
Vorschlag: „In einem Fischwasser (nicht im Angelteich, dort § 35 Abs 4)“ in Frage und Antwort; Prüfblatt berichtigen.

## Klasse 4: Kleinere Unschärfen

**4.1** `mussEntziehenSbg` und `fischereiabgabeZehntelCent` sind Identitäten (AGENTS: „eine Identität ist kein Modell“). Vorschlag: streichen oder
mit den übrigen Voraussetzungen bzw. dem Satz von 10 % in einer gröberen Einheit rechnen.

**4.2** `tageskarteGueltig` rechnet in ganzen Stunden; bei Beginn 18:30 lässt sich die Grenze nicht ausdrücken. Vorschlag: Minuten, oder die
Annahme „voller Stundenbeginn“ nennen.

**4.3** `ohneKarteZ2Z3` hat keinen Stichtag, obwohl § 15 in der gelesenen Fassung erst seit 24. 3. 2020 gilt und der Kopf sagt, die Funktionen
davor gäben `offen` bzw. `none` (gemeint: nur die mit Datum). Vorschlag: im Docstring nennen.

**4.4** `frage_kaernten_abgabe`: Die Frage heißt „Was kostet …?“, die Antwort beginnt mit „Nein“. Vorschlag: „43 Euro, nicht 39“.

## Ohne Befund

* Tirol: Gastkarte 14 Kalendertage (1. 6.: 14. 6. ja, 15. 6. nein), Alter 14 und Glaubhaftmachung, 14. Geburtstag bei § 28 Abs 2 offen,
  Prüfungszulassung am Jahresrand, drei Antritte, Strafrahmen 5 000 und 2 000 Euro.
* Kärnten: Zehnjahresfenster für lit b und c, lit a mit Tilgung und beschränkter Auskunft, Gastkarte am gleichnamigen Wochentag offen,
  Meldefrist 28. Jänner (2024: 29. Jänner), 43/8/17 Euro ab 2024, § 63 Höhen.
* Salzburg: Prüfung ab 11, Gastkarte ab 12, 24 Stunden gegen Kalendertag, Entziehung nicht unter zwei Kalenderjahren, Kostenersatz mindestens
  8 Euro, 15. Juli mit Wochenende, Strafrahmen und eine Woche Ersatzfreiheitsstrafe.

## Prüfblatt

* Erneut gelesen: Tir § 35 (Einordnung falsch, siehe 3.7), Sbg § 29 (ohne Wirkung, bestätigt), Ktn §§ 64 und 64a (ohne Wirkung, bestätigt).
* Rechtsprechung wiederholt: „Fischerkarte UND Entziehung“ VwGH und LVwG ohne Volltextsuche je 0, LVwG mit Volltextsuche 0; „Kärntner
  FischereiG 2000 §26“ LVwG 0. Kein Widerspruch zum Prüfblatt (dessen VwGH-Treffer der Volltextsuche ist 2002/03/0175 zum NÖ FischereiG und
  wurde hier nicht erneut gelesen).
* Bei den allgemeinen Gesetzen fehlt VStG § 55 (siehe 3.2).

## Erledigung

Alle Funde gegen Gesetzestext und Code geprüft und behoben.

* 2.1: `SbgFischG.erstmalig` ist eine `Wertung`; Eingabe ist eine frühere Ausstellung, nicht eine Bewerbung; die Gegenlesart steht im Kopf (`offen`).
* 2.2: Umlagen tragen Beitragsjahr und Zahltag; Beispiel mit Zahlung im Dezember davor.
* 2.3: Feld `anerkannt` (mit vier Stunden); `KtnFischG.eignung` antwortet ohne erfüllten Weg `offen`, nie `nein`.
* 3.1: Abs 4 (nur erstmalige Antragstellung) als Lesart im Kopf und in der Frage zum Randjahr; wirkt über das `offen` aus 2.3.
* 3.2: Eingabe `verwaltungsstrafeGetilgt`, für lit b und c dann `offen`; Frage angepasst.
* 3.3: `gastGueltigKtn` verlangt `entsprichtAbs3`.
* 3.4: `gastWeitergabeW` berücksichtigt die Entziehung.
* 3.5: Abgaben 2023 sind `none`.
* 3.6: Befund und die Sätze über lit b aus lit c gestrichen.
* 3.7: Frage auf Fischwässer eingeschränkt, Kopf und Prüfblatt nennen § 35 Abs 4.
* 4.1: beide Identitäten gestrichen. 4.2: Tageskarte in Minuten. 4.3: Stand im Docstring. 4.4: Antwort umgestellt.

Dazu Beispiele, die die allgemeinen Sätze auf Daten anwenden.
