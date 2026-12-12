# Semantisches Review vom 12. Dezember 2026: GKTG, Gebühren des Notars als Gerichtskommissär

Unabhängige Prüfung nach `AGENTS.md` (Abschnitt 3 und 3.2, 4.8) und `.agents/skills/semantische-pruefung/SKILL.md`, mit `PAKET.md`
(„Häufige Fehler“). Gegenstand sind vier neue Dateien: `AustrianLawLean/GKTG/Tarif.lean`, `AustrianLawLean/GKTG/Amtshandlungen.lean`,
`AustrianLawLean/Fragen/Notargebuehren.lean`, `AustrianLawLean/Faelle/Verlassenschaftsgebuehr.lean`. Geprüft in drei Schichten: RIS-Text,
Prosa (Köpfe, Docstrings, Befunde, Fragen) und Lean-Aussagen. Es wurde keine Datei außer diesem Bericht geändert.

## Gesamturteil

**Rechtslage, Beträge und Zitate stimmen. Kein Fund der Klasse 1.** Alle 3 × 34 Beträge, alle Klammergrenzen („über“ gegen „bis einschließlich“),
die Stufenzahlen mit § 12a, die Höchstgrenzen und die Rechenbeispiele habe ich in einer unabhängigen Python-Fassung nachgerechnet; es gibt keine
Abweichung. Die Funde sind Überzeichnungen in der Prosa (Klasse 2), fehlende Verbindungen und Tests (Klasse 3) und Wortlautfragen (Klasse 4).
Der wichtigste Fund ist die Frage `frage_hoechstgebuehr` (Antwort „Nein“, obwohl § 5 Abs 1 die Gebühr verdoppeln kann); als Zweites ist § 7
von keiner Gebührenfunktion berücksichtigt (`gebuehr13 .vo2023 0 = 17,10 Euro`).

| Klasse | Zahl |
|---|---|
| 1 (falsches Recht, falscher Satz) | 0 |
| 2 (Prosa behauptet mehr als bewiesen, Lesart nicht gekennzeichnet) | 9 |
| 3 (fehlende Grenze, Beispiel, Verbindung, Test) | 6 |
| 4 (Wortlaut, Unschärfe) | 5 |

## Was ich geprüft habe

* **RIS-Text:** alle 33 Bestimmungen des GKTG (Fassung 12. 12. 2026), beide Zuschlagsverordnungen (BGBl. II Nr. 217/2010 mit Anlage, Nr. 133/2023 ohne
  Anlage, nur als PDF), § 167 AußStrG, § 24 GGG, die zwölf Rechtssätze zu „GKTG“, den VfGH-Rechtssatz G 27/2014, die Erläuterungen der Regierungsvorlage 760 BlgNR
  XXI. GP zu § 12a (S. 6 und 7 der Vorlage, Texterkennung). Zusätzlich vier Abfragen älterer Fassungen: § 13 am 1. 6. 2001 (Schilling), am 1. 1. 2002
  und am 1. 6. 2005, § 18 am 1. 6. 2012, § 12 am 31. 7. 2008.
* **Zitate:** Jedes Zitat in den Köpfen von `Tarif.lean` und `Amtshandlungen.lean` (§§ 3, 4, 5, 6, 7, 10, 11, 12, 12a, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23,
  beide Verordnungen, § 167 Abs 2 und 3 AußStrG, § 24 GGG, die Rechtssätze RS0110031, RS0135467, RKL0000125, der VfGH-Rechtssatz, die Materialien zu § 12a) habe
  ich Wort für Wort gegen den RIS-Text gelegt: richtig. Auch die Dokumentnummern (`NOR…`) und die Gesetzesnummern der Verordnungen stimmen mit den RIS-Auszügen überein.
  Die Auslassungen sind mit „[…]“ gekennzeichnet. Die Anmerkungen des RIS für 2010 und 2023 sind richtig in `betraege13`, `betraege13Lw`, `betraege14` übernommen
  (alle 34 Zahlen je Stand verglichen).
* **Beträge je Stand:** `gebuehr13` und `gebuehr14` für alle drei `Stand`-Werte in Python neu gerechnet (Gesetz mit § 12a, Höchstgrenze), dazu die Werte in
  `beispiel_100000` (1 797,60 / 2 160,30 / 2 810,80 Euro), `hoechstgebuehr13_2023` (19 365,60 / 23 268,90 / 30 275,20 Euro; § 14: 2 689,20 / 3 229 / 4 213,60 Euro),
  `sprung_5090` (129,40 / 155,40 / 202,10 Euro), `landwirtschaft_nicht_monoton` (102,10 / 122,50 / 159,20 Euro), `grenzen14`, `ueberschuldet_beispiel`,
  `vfgh_einheitswert_beispiel`, `paragraph19_beispiel`, `kuerzung_zuschlag_beispiel`, `kleine_verlassenschaft`, `differenzmethode_beide_richtungen`, alle Werte des Falls
  und der Variante, `ersatz_fall` (1 209,86 Euro) und `ersatz_beispiel`. Alle stimmen.
* **Verordnungen:** Jeder der 34 Beträge 2010 ist Gesetzesbetrag mal 1,2, jeder von 2023 der Betrag 2010 mal 1,3, je auf 10 Cent aufgerundet; 18 der 34 liegen
  um 10 Cent über dem Gesetzesbetrag mal 1,56, 16 gleich, keiner anders. Das stimmt mit `zweimal_gerundet` überein.
* **Klammergrenzen:** Z 1 bis 3 (`≤ 7000`, `≤ 11000`, dann Z 3 bis 15000), alle Rahmen (`von` ausschließlich, `bis` einschließlich, „je angefangene“ als
  Aufrundung), § 13 Abs 2 Z 7 bis 9 (`≤ 436000`, `≤ 509000`, `≤ 109009000`), § 14 Z 1 bis 8, § 7 (`≤ 4000`) und die Stichtage (`standAm`, „nach dem 31. Juli 2010“,
  „nach dem 30. April 2023“, „nach dem 31. Dezember 2001“) entsprechen dem Wortlaut.
* **§ 12a:** Die Lesart (Steigerungsbetrag = Schritt der Bemessungsgrundlage, 50-Prozent-Schwelle strikt: `2 * Rest < Schritt` zählt nicht) ist **tragfähig**. Unabhängige
  Probe: Die Schilling-Fassung von § 13 Abs 1 (RIS, Fassung 1. 6. 2001) hat in Z 4, 5, 6, 10, 11, 12, 13 und 14 genau 13, 6, 6, 16, 4, 6, 40 und 450 Stufen; `hoechstStufen`
  liefert für jeden Rahmen dieselbe Zahl. Das ist das, was die Materialien wollen („nicht mehr Steigerungsstufen als nach der bisherigen Rechtslage“). Der Rest liegt in
  den echten Rahmen bei 43 % (Z 4), sonst unter 6 % oder über 83 %; die Schwelle von 50 % entscheidet also nirgends knapp.
* **Theoreme gegen Prosa:** `gebuehr13_monoton`, `gebuehr14_monoton` (Richtung und Quantor stimmen, Beweis über `min` und Summen), `mit12a_nie_hoeher` (Richtung stimmt: „nie
  höher“), `landwirtschaft_nie_teurer` (stimmt, ∀ Stand und `b`), `teilakt_nie_teurer_als_verfahren` (stimmt, Hypothese `nach13` im Docstring genannt),
  `spielraum_grenzen` (stimmt, Hypothese `10 ∣ t` genannt und begründet), `ersatz_hoechstens_gebuehr` (Hypothese `a ≤ n` genannt), `unternehmen_viertel`. Reine Definitionsentfaltungen
  sind ausgewiesen (`schulden_mindern_nicht`, `gesamt_hoechstens_13`, `groesste_einzelstufe`).
* **Wertungen:** Keine `Bool := true/false` und keine `Wertung := .ja/.nein` in den Strukturen (Suche in allen vier Dateien); `ermaessigung6` lässt eine feststehende Verneinung
  vor einer offenen Wertung siegen (`Wertung.und`), `erhoehung5` prüft den Antrag vor der Wertung, `erhoehungUmHaelfte` wertet die feststehende Zeit und das Verlangen vor der offenen
  Wertung aus; „offen“ wird nie zu „nein“. `zahlungspflichtig` gibt für „sonstige“ `.offen`.
* **Rechtsprechung:** Wortlaut richtig zitiert; die Landesgerichts-Entscheidung ist als solche gekennzeichnet; die Anwendungen (`vfgh_einheitswert_beispiel`, `ersatz_beispiel`)
  tragen das Wort „Anwendung“; die Gesetzesbestätigungen sind nicht als Rechtsprechungssatz ausgegeben.
* **Fragen:** Alle sechs beginnen mit Ja oder Nein; die Annahmen stehen in der Frage oder im Dateikopf (Stichtag, ohne Umsatzsteuer und Barauslagen).

## Funde

### Klasse 2: Prosa behauptet mehr als bewiesen, Lesart nicht gekennzeichnet

**2.1 `Fragen/Notargebuehren.lean`, `frage_hoechstgebuehr`: Antwort „Nein“ ist falsch gestellt, und die Grenze ist unscharf.** Frage: „Kann die Gebühr für das ganze Verlassenschaftsverfahren
nach § 13 Abs 1 GKTG je über 30 300 Euro steigen, wie groß das Vermögen auch ist?“ Antwort: „Nein. Sie steigt nur bis zu einer Bemessungsgrundlage von 3 633 640 Euro und beträgt
höchstens 30 275,20 Euro (vorbehaltlich einer Erhöhung nach § 5 GKTG bis zum Doppelten).“ Der Klammerzusatz widerspricht dem „Nein“: § 5 Abs 1 („nicht mehr als mit dem Doppelten dieser
Gebühr festzusetzen“) erlaubt bis zu 60 550,40 Euro, und § 21 oder § 5 Abs 2 können dazukommen. Bewiesen ist nur `gebuehr13 .vo2023 b ≤ 3027520` (die *tarifmäßige* Gebühr).
Zweitens steigt die Gebühr nicht „bis zu“ 3 633 640 Euro: Sie erreicht ihr Maximum schon über 3 627 590 Euro (`obergrenze13_grenze`: bei `362759001` schon `3027520`).
*Fix:* Die Frage auf die tarifmäßige Gebühr eingrenzen („…die Tarifgebühr nach § 13 Abs 1 …“) und die Antwort „Nein, die Tarifgebühr nicht; mit Erhöhung nach § 5 Abs 1 Ja, bis zum
Doppelten“ oder gleich mit „Offen/Ja“ beginnen; „ab 3 627 590,01 Euro bleibt sie gleich (die letzte angefangene Stufe), die Obergrenze 3 633 640 Euro liegt dahinter“.

**2.2 `Tarif.lean`, Befund „Ein Cent über 5 090 Euro kostet 202,10 Euro“: Schluss „der Sprung ist also gewollt“ und kumulative Lesart von Z 7 und Z 8 nicht gekennzeichnet.** Die Materialien
sagen nur: „…ein bei der Kundmachung des 1. Euro-Umstellungsgesetzes - Bund unterlaufenes Redaktionsversehen im § 13 Abs. 1 Z 8 Gerichtskommissionstarifgesetz richtiggestellt“ und geben den
Text „um 93,20 Euro und 36,20 Euro mehr“ wieder. Dass der Sprung gewollt ist, steht dort nicht; es ist ein Schluss des Autors. Er ist **stützbar**, aber aus einer Quelle, die der Kopf nicht nennt:
Die Schilling-Fassung (RIS, § 13, Fassung 1. 6. 2001) hat dieselbe Struktur („8. über 70 000 S bis einschließlich 80 000 S um 1 283 S und 498 S mehr“; 1 283 S sind 93,24 Euro, 498 S sind 36,19 Euro).
Ebenso ist die Lesart, dass „um 29 Euro mehr“ (Z 7) und „um 93,20 und 36,20 Euro mehr“ (Z 8) sich auf den jeweils vorigen Betrag aufaddieren und dauerhaft bleiben, nirgends als Lesart
gekennzeichnet (das Modell rechnet so: `rahmenAb4360`). *Fix:* Im Befund „gewollt“ ersetzen durch „der Wortlaut ist seit der Schilling-Fassung gleich gebaut (um 1 283 S und 498 S mehr); die
Materialien nennen die Fassung der Z 8 eine Berichtigung“, und die kumulative Lesart der Z 7 bis 9 im Kopf unter „Modell“ als Lesart nennen. Ein Cent über 5 090 Euro: „kostet“ im Befund
durch „erhöht die Gebühr um“ ersetzen (`sprung_5090` beweist den Zuwachs, nicht den Preis).

**2.3 `Amtshandlungen.lean`, Kopf („Nicht modelliert“, vorletzter Punkt) und `einzelgebuehr`, `gesamt`, `gekuerzt14Abs3`, `zuschlag21`: „Gebühr nach § 13“ wird als Abs 1 gelesen; die Lesart ist die schwächere, und der Punkt ist falsch beschriftet.**
Der Kopf: „Ob die Hundertsätze der §§ 16 bis 18 und 22 auf die Gebühr nach § 13 Abs 1 oder bei einem Hof auf die nach Abs 2 beziehen: Das Modell nimmt Abs 1 (Lesart; ‚der sich nach § 13 ergebenden
Gebühr‘ nennt keinen Absatz).“ (a) **§ 16 verweist nicht auf § 13, sondern auf § 14** („30 vH der sich nach dem § 14 ergebenden Gebühr“); der Punkt gehört zu den §§ 17, 18, 19, 22. (b) Die natürlichere Lesart von
„der sich nach § 13 ergebenden Gebühr“ ist die Gebühr, die sich nach § 13 ergibt, also bei einem Hof die nach Abs 2 (Abs 2 ist keine andere Norm, sondern eine Ausnahme *in* § 13). Das Modell gibt für
einen Hof (`gebuehr13Lw`) in `einzelgebuehr`, `gesamt` (die Obergrenze des § 19), `gekuerzt14Abs3` und `nachtrag` stets zu hohe Beträge aus, ohne dass der Typ es zeigt. (c) Dasselbe für § 14 Abs 2
(75 vH für Höfe) bei §§ 15, 16, 21: `einzelgebuehr .sperre` und `.bestaetigung` rechnen nur mit `gebuehr14`, nicht mit `gebuehr14Lw`; im Kopf steht das nicht. *Fix:* Parameter `hof : Bool` (Pflichtfeld, kein
Default) für `einzelgebuehr`, `gesamt`, `nachtrag`, die die Gebühr nach Abs 2 bzw. `gebuehr14Lw` wählt; oder die Lücke unter „Nicht modelliert“ ausdrücklich für §§ 15, 16, 17, 18, 19, 21, 22 und § 14 Abs 3 nennen; § 16 aus dem Punkt nehmen.

**2.4 `Amtshandlungen.lean`, `gesamt` und `zuschlag21`: total über alle `Einzelakt`, obwohl § 19 und § 21 enger gelten.** § 19 Satz 1 begrenzt nur die Amtshandlungen „im Zuge eines Verlassenschaftsverfahrens gemäß
§ 13 Abs. 1“; `gesamt` nimmt jede Liste, auch `.unterbleiben`, `.ueberlassungEinGlaeubiger`, `.pruefungRechnung` (§ 22 Abs 1 Z 3 „andere Sachen“) und `.sicherungAusland`, bei denen kein Verfahren nach § 13 Abs 1
durchgeführt wird. § 21 erfasst nur „§§ 14 bis 17“; `zuschlag21 .vo2023 25000000 .unterbleiben` liefert 596,20 Euro, obwohl § 18 nicht zu § 21 gehört (geprüft: `59620`).
`gesamt .vo2023 25000000 [.unterbleiben, .pruefungRechnung]` liefert 1 788,50 Euro, ein § 19, der dort nicht gilt. *Fix:* Die Funktionen auf die Akte der §§ 14 bis 17 (bzw. die des Verfahrens nach § 13 Abs 1)
einschränken (Teiltyp oder Hypothese) oder im Docstring ausweisen, dass sie für die anderen Akte keine Aussage über das Recht sind; ein Satz, der `zuschlag21` nur für `nach13`-freie Akte
und die vier Akte der §§ 14 bis 17 zulässt.

**2.5 `Amtshandlungen.lean`, `bemessungsgrundlage` und `unternehmenswert`: zwei Lesarten nicht gekennzeichnet.** (a) § 3 Abs 1 Satz 4: „Bei Anteilen an einer börsenotierten Gesellschaft ist deren Verkehrswert maßgeblich.“
Das Modell lässt den Schuldenabzug mit dem Viertel-Boden auch für börsenotierte Anteile gelten (`wert` = Verkehrswert). Der Satz kann auch heißen: für diese Anteile gilt der Verkehrswert ohne Abzug. Das ist offen
und hat kein Zeichen „Lesart“. (b) Dass der Abzug (Satz 3: „Betrifft die Amtshandlung ein Unternehmen …“) auch dann je Unternehmen gilt, wenn das Unternehmen nur ein Teil einer größeren Verlassenschaft ist
(Fall: Buchhandlung neben Wohnung und Sparbuch), ist eine Lesart (§ 12 Abs 1 spricht dafür, entschieden ist es nicht); die Antwort „Der Konsumkredit wird nicht abgezogen“ stimmt, die Behandlung des Betriebs steht ohne Lesart. *Fix:*
Beide Lesarten in den Docstrings von `unternehmenswert` und `bemessungsgrundlage` nennen; für (a) die Frage in ein Issue geben (Fundstelle fehlt), oder `börsenotiert : Bool` als Pflichtfeld und eine Gegenlesart.

**2.6 `Amtshandlungen.lean`, `ersatz`, Rechtsprechung zu RS0135467: breiter als der Rechtssatz.** Docstring: „Wer die Gebühr gezahlt hat, kann von einem Erben, Vermächtnisnehmer oder Pflichtteilsberechtigten den Teil verlangen …“.
Der Rechtssatz sagt: „Der Anspruch **des Erben** nach § 24 Abs 2 GGG auf anteiligen Ersatz der von ihm entrichteten Gerichtsgebühren … Aufgrund der identen Interessenlage ist diese Vorschrift im Wege der Analogie auch auf die
vom Erben entrichteten Gerichtskommissionsgebühren anzuwenden.“ Der Zahler ist dort der Erbe; „wer gezahlt hat“ (etwa ein Antragsteller, § 24 Abs 2 lit b GGG) ist nicht gedeckt. Der Fall ist unbedenklich (Kind B ist Erbe).
*Fix:* Im Docstring „Ein Erbe, der die Gebühr gezahlt hat“.

**2.7 `Amtshandlungen.lean`, `pflichtteilsberechtigter_erbe_zahlt` und `zahlungspflichtig`: der Satz beweist nichts über die Entscheidung hinaus.** `zahlungspflichtig .erbe = .ja` und `… .pflichtteilsberechtigterErbe = .ja`
sind gleich; der Satz `pflichtteilsberechtigter_erbe_zahlt` würde auch ohne RS0110031 gelten und unterscheidet nicht von der Lesart für den Erben. Der Docstring schreibt der Entscheidung zu: „…ist unmittelbar Beteiligter und haftet nach § 4
für die ganze Gebühr (zur ungeteilten Hand)“; der Rechtssatz sagt nur: „Zu den am Verfahren unmittelbar Beteiligten gehören auch Pflichtteilsberechtigte Erben.“ Die Haftung zur ungeteilten Hand steht im Gesetz (§ 4), nicht im Rechtssatz.
Die Entscheidung ist von 1998; § 4 spricht heute von „als Parteien am Verfahren unmittelbar Beteiligten“ (Fassung 2008). Ob der Rechtssatz unter dieser Fassung noch trägt, habe ich nicht geprüft; der Kopf sagt es nicht.
*Fix:* Den Satz als „bestätigt, dass die Rolle `.pflichtteilsberechtigterErbe` nicht offen ist“ kennzeichnen, die Haftung aus § 4 zuordnen, den Hinweis auf das Alter der Entscheidung in den Kopf nehmen.

**2.8 `Tarif.lean`, Befund „Die Gebühr steigt nie, wenn das Vermögen sinkt“ (`gebuehr13_monoton`, `gebuehr14_monoton`).** Die Überschrift sagt „Die Gebühr“; bewiesen ist es nur für § 13 Abs 1 und § 14 Abs 1. Der nächste
Befund zeigt selbst, dass § 13 Abs 2 nicht monoton ist (`landwirtschaft_nicht_monoton`); auch die Gesamtrechnung mit § 21 oder § 5 ist nicht Gegenstand. *Fix:* Überschrift „Die Tarifgebühr nach § 13 Abs 1 und § 14 Abs 1 steigt nie, wenn die Bemessungsgrundlage sinkt“.

**2.9 `Amtshandlungen.lean`, Befund „Kleine Verlassenschaft“ und `Tarif.lean`, `Stand` (Zeitgrenze der Fassungen).** (a) Der Befund sagt unbedingt: „Bei Aktiven bis 5 000 Euro unterbleibt die Abhandlung (§ 153 Abs 1 AußStrG …)“. Das Modell in
`AussStrG/Verlassenschaftsverfahren.lean` hat dazu eine offene Klammerungsfrage (Issue 32, `abhandlungUnterbleibtStreng`), und es braucht einen fehlenden Fortsetzungsantrag. Das steht im Docstring von `kleine_verlassenschaft` und in der Frage, nicht im Befund.
(b) Der Docstring von `Stand.euro2002` sagt „Eurobeträge im Gesetzestext (§§ 13, 14 in der Fassung BGBl. I Nr. 98/2001 und Nr. 132/2001)“, und `standAm` ordnet jedem Tag ab 1. 1. 2002 einen Stand zu, `einzelgebuehr`, `gesamt`, `nachtrag`
und `gebuehrUnterbleiben` nehmen den Stand an und rechnen mit dem **heutigen Wortlaut** der §§ 12 bis 22. Die Beträge sind unverändert (geprüft: § 13 in den Fassungen vom 1. 1. 2002 und 1. 6. 2005 hat dieselben Eurobeträge), der Wortlaut aber nicht:
die Fassung bis Ende 2007 enthielt in § 13 Abs 1 noch „oder für die Durchführung einer Nachtragsabhandlung“ (daher die Differenzmethode), § 12 Abs 2 galt bis 31. 7. 2008, § 18 hieß 2012 „zur Überlassung eines Nachlasses“, §§ 16 und 18 haben ihre
heutige Fassung ab 17. 8. 2015. Für Amtshandlungen, die zwischen 2002 und 2015 enden, trägt das Modell also die Beträge, nicht die Regeln. *Fix:* In Kopf und Docstring von `Stand`/`standAm` sagen: Die Beträge von § 13 und § 14 gelten seit 1. 1. 2002 unverändert, die Regeln der
§§ 12 bis 22 sind nur in der heutigen Fassung modelliert (Art. 17 § 17 BGBl. I Nr. 111/2007, Art. XII BGBl. I Nr. 68/2008 nennen die Stichtage); im Befund „Kleine Verlassenschaft“ die Bedingungen „ohne Fortsetzungsantrag, nach der Lesart des Moduls“ ergänzen.

### Klasse 3: fehlende Verbindung, Grenze oder Beispiel

**3.1 `Tarif.lean`, `entfaellt`, und alle Gebührenfunktionen: § 7 ist nirgends mit den Gebühren verbunden.** `gebuehr13 .vo2023 0 = 1710`, `nachtrag .vo2023 3000 = 1710` (geprüft), obwohl bei einem Wert bis 40 Euro nach § 7 keine Gebühr
zu entrichten ist (bei `nachtrag` bleibt offen, ob die neu hervorgekommenen Werte „ein Teil eines Vermögens“ sind). Der Docstring von `gebuehr13` sagt „ohne § 7“, aber `nachtrag`, `einzelgebuehr`, `gebuehrUnterbleiben` und `gesamt` sagen es nicht; kein Satz und keine Frage zeigt § 7 am
Tarif. Ein 0- oder 30-Euro-Nachlass gibt „17,10 Euro“ aus. *Fix:* `gebuehr13Netto (st) (b) (wert vermoegen) : Nat := if entfaellt wert vermoegen then 0 else gebuehr13 st b` und ein Satz oder `decide`-Beispiel (40,00 Euro: 0; 40,01 Euro: 17,10; 40 Euro als Teil eines Vermögens von
100 Euro: 17,10 Euro) und ein Satz im Befund; in `nachtrag` den Vermögensbegriff der Eingabe ausweisen.

**3.2 `Amtshandlungen.lean`, `Festsetzung`: kein `Verfeinerbar` und kein Satz `Monoton`.** `AGENTS.md` 3.2 („Schnittstelle für Offen-Ausgänge“) verlangt für neue Fach-Ergebnistypen mit offenem Ausgang eine Instanz
`Verfeinerbar` und einen Satz `… : Monoton …` (hier wäre es der Typ mit Konstruktor `offen` und einer Nutzlast, also kein flacher Typ; ein Satz zu `erhoehung5` und `ermaessigung6` wäre trotzdem möglich: jede Verfeinerung der Wertungen liefert, wenn
die Antwort nicht `offen` ist, dieselbe Festsetzung). Es fehlt; die Datei bleibt ohne Hinweis. *Fix:* Instanz und Satz ergänzen oder im Kopf sagen, warum nicht (Nutzlast).

**3.3 `Tarif.lean`, `hoechstStufen`: die Schwelle von 50 vH ist nirgends knapp getestet.** Kein echter Rahmen hat einen Rest zwischen 43 % und 83 %; `regel12a_wo` zeigt nur die vorhandenen Rahmen. Die Eigenschaft „weniger als 50 vH“ (strikt) ist nur durch die Definition
und nicht durch ein Beispiel abgesichert. Geprüft: `hoechstStufen 35 70 = 1` (genau 50 vH zählt), `hoechstStufen 34 70 = 0`, `hoechstStufen 105 70 = 2`, `hoechstStufen 104 70 = 1`. *Fix:* diese vier Werte als Satz „§ 12a an der Schwelle“ aufnehmen
(Schwelle beidseitig, PAKET.md Punkt 3).

**3.4 `Tarif.lean`: § 14 Abs 1 Z 2 bis 7 und die Stände 2002 und 2010 ohne Grenzbeispiele.** Beidseitig getestet sind nur 360, 14 530 und 363 360 Euro (`grenzen14`), und nur für 2023; 730, 1 450, 3 630, 5 090, 7 270 und 10 900 Euro (je mit dem Cent darüber) und § 13 Abs 2 Z 5 und 6
(1 090, 2 180 Euro) haben keinen Satz; die Beträge von 2002 und 2010 stehen nur in `vo2010_nachgerechnet`, nicht an einer Grenze (`sprung_5090` und `beispiel_100000` tragen alle Stände, die übrigen Grenzsätze nur 2023). Die Zuordnung der Beträge zu den Klammern ist für die Stände
2002 und 2010 also nur indirekt gesichert (die Rechnung der Verordnung ist richtig, aber ein Tippfehler im Zuordnungsfeld, etwa vertauschte `z4` und `z5` für 2010, würde `vo2010_nachgerechnet` nicht verletzen, wenn er auch in `euro2002` stünde). `ABGLEICH` räumt die Lücke selbst ein. *Fix:* `grenzen14_vollstaendig` (Z 2 bis 7 beidseitig, 2023) und ein Satz mit je einem Grenzwert je Stand (z. B. 70 und 70,01 Euro für alle drei Stände).

**3.5 `Amtshandlungen.lean`, Kopf „Nicht modelliert“: Lücken sind nicht aufgezählt.** Es fehlen: § 3 Abs 2 („Betrifft eine Amtshandlung nur einen Teil des Vermögens oder nur Einkünfte …“, Eingabe), § 19 Satz 2 („sinngemäß, wenn … mehr als ein Gerichtskommissär einschreitet“),
§ 22 Abs 1 Z 1 (Verfassung einer Rechnung, eines Ausweises, Durchführung einer Vermögensteilung: nur das Inventar ist als `Einzelakt.inventar` abgebildet; „andere Sachen“ sind kein Verlassenschaftsverfahren), § 14 Abs 2 für §§ 15, 16, 21 (siehe 2.3), § 14 Abs 3 für den Hof, § 12 Abs 1 Satz 2 für
die Nachtragsabhandlung nach § 183 Abs 3 AußStrG („ergänzte Gesamtwerte“; `nachtrag` deckt nur Abs 1 und 2). Der Kopf nennt § 1, § 2 und § 8 nicht (§ 8 steht dort). *Fix:* aufzählen.

**3.6 `Faelle/Verlassenschaftsgebuehr.lean`: Sachverhalt und Satz passen nicht ganz.** (a) `ersatz_fall` verwendet `zahlungspflichtig .erbe = .ja`; `Rolle.erbe` ist „Erbe, der eine Erbantrittserklärung abgegeben hat“ (Lesart), im Sachverhalt steht aber nicht, dass die drei Kinder sie
abgegeben haben. (b) Der Betragsstand ist fest `.vo2023`; der Fall (Einantwortung Jänner 2027) bindet ihn nicht an `standAm`; ein Satz `standAm ⟨2027, 1, 15⟩ = some .vo2023` fehlt (die Abhängigkeit von „beendet“ wird nirgends gezeigt). (c) Der Hinweis, dass nach 2027 eine neue Zuschlagsverordnung kommen
könnte, fehlt (Einantwortung liegt in der Zukunft). *Fix:* Sachverhalt um die Erbantrittserklärungen ergänzen, `standAm`-Satz ergänzen.

### Klasse 4: Wortlaut und Unschärfen

**4.1 `Tarif.lean`, `hoechstgebuehr13_2023`:** Der Name sagt 2023, der Satz beweist alle drei Stände und beide Paragraphen. Umbenennen (`hoechstgebuehren`).

**4.2 `Fragen/Notargebuehren.lean`, `frage_100000`:** „Vor Mai 2023 wären es 2 160,30 Euro gewesen.“ Das gilt nur für Amtshandlungen, die zwischen dem 1. 8. 2010 und dem 30. 4. 2023 enden; davor (ab 1. 1. 2002) 1 797,60 Euro (`beispiel_100000`). Zudem entscheidet das Ende der Amtshandlung, nicht der Todestag.
„Vor Mai 2023“ durch „für Amtshandlungen, die von August 2010 bis April 2023 enden“ ersetzen.

**4.3 `Fragen/Notargebuehren.lean`, `frage_ueberschuldet`:** „Nur bei besonderer Härte kann das Gericht sie nach § 6 bis auf die Hälfte (697,20 Euro) herabsetzen.“ § 6 wirkt je Zahlungspflichtigem und nach dessen Anteil („auf ihn entfallenden tarifmäßigen Gebühr“); die anderen haften nach § 6 Abs 2 Z 2 weiter für die gesamte Gebühr; § 6 Abs 2 ist nicht modelliert (der Kopf sagt es, die Frage nicht).
Außerdem nimmt die Frage ein Verfahren nach § 13 an; bei Überlassung an Zahlungs statt an einen Gläubiger (§ 154 AußStrG) wären es 30 vH (§ 18). Die Hälfte ist 697,15 Euro, die „697,20“ ist die nach § 11 aufgerundete (Lesart im Docstring von `ermaessigung6`, in der Frage nicht). *Fix:* Annahmen in die Frage („ein Zahlungspflichtiger, ganzes Verfahren“).

**4.4 `Fragen/Notargebuehren.lean`, `frage_nachtrag`: kategorisches „Nein“ ohne die gelesene Entscheidung.** Antwort: „Nein. Bemessungsgrundlage ist nach § 12 Abs 1 GKTG allein das neu hervorgekommene Vermögen: 585,50 Euro.“ In der Abfrage steht RES0000064 (LG Eisenstadt 21. 1. 2005, § 8): „Ist dem Gerichtskommissär vorzuwerfen, dass eine
Liegenschaft in der ursprünglichen Verlassenschaftsabhandlung nicht einbezogen wurde, dürfen dem Erben daraus keine Mehrkosten betreffend den Gebührenanspruch des Gerichtskommissärs entstehen.“ Das ist keine Entscheidung zu diesem Sparbuch, aber dieselbe Konstellation (später hervorgekommenes Vermögen, Verschulden des Notars, § 8 Abs 2);
der Kopf sagt „12 Rechtssätze, alle gelesen“, nennt RES0000064, RKL0000034 (Rechtskraft des Gebührenbeschlusses), RS0038264 und RS0006785 aber nicht. Die Frage sollte die Annahme „kein Verschulden des Notars“ nennen. *Fix:* Annahme ergänzen; in der Rechtsprechung die nicht modellierten Rechtssätze mit einem Satz je Entscheidung nennen.

**4.5 Sonstige Unschärfen.** (a) `erhoehung5`: Der Wortlaut „in einem höheren als dem tarifmäßigen Ausmaß“ ist strikt; der Spielraum hat `von = tarif` einschließlich („die Untergrenze bleibt der Tarif“, Docstring); das ist eine Lesart, ohne Zeichen. (b) `ermaessigung6`: „nicht unter dessen Hälfte“, das Modell nimmt die Hälfte des *Tarifs*; „dem sonst zu bestimmenden Ausmaß“ könnte
nach einer Erhöhung nach § 5 größer sein. (c) `umHaelfteErhoeht` setzt § 5 Abs 2 allgemein an; im Verlassenschaftsverfahren gilt § 21 (die Hälfte der Gebühr der Einzelhandlung zusätzlich). Der Docstring nennt den Unterschied nicht. (d) Befund „Ein einzelner Teilakt kostet nie mehr als das ganze Verfahren“: bewiesen nur für §§ 17, 18, 22
(`nach13`), nicht für § 14, 15, 16 und nicht für Zuschläge; die Überschrift sagt „ein einzelner Teilakt“. (e) `Tarif.lean`, Befund „Ab 3 633 640 Euro bleibt sie gleich“: stimmt, die Grenze liegt aber hinter dem Punkt, an dem die Gebühr schon ihr Maximum hat (siehe 2.1).

## Rechtsprechung

Die vier zitierten Entscheidungen (VfGH G 27/2014, RS0110031, RS0135467, RKL0000125) sind mit Fundstelle, Datum und wörtlich richtig angeführt; der VfGH-Rechtssatz sagt über `vfgh_einheitswert_beispiel` hinaus nur „Anknüpfen an § 167 Abs 2 AußStrG … nicht dem Gleichheitsgrundsatz widerspricht“; die Folgerung im Fall
(„wer die Schätzung beantragt, zahlt 1 733,70 Euro mehr“) ist die Anwendung des Gesetzes (§ 167 Abs 2 AußStrG, § 12 Abs 1 GKTG), nicht der Entscheidung, und als Anwendung gekennzeichnet. Das Urteil „überholt“ für RSP0000055 und RSA0000039 (§ 16 idF 2015 regelt die Amtsbestätigung) ist aus dem Gesetzestext richtig geschlossen; ein Eintrag unter `## Spannungen`
ist nicht erforderlich, denn der Wortlaut hat sich geändert.

## Hinweise für den Hauptagenten

* Keine Datei geändert, nichts committet. Fund 2.1 und 3.1 zuerst beheben (die Frage ist falsch gestellt, § 7 fehlt in der Gebührenfunktion); 2.2 braucht eine Zeile Schilling-Beleg im Kopf; 2.3 und 2.4 sind die einzigen, die Lean-Definitionen berühren (Parameter oder Teiltyp).
* Für `CORRECTIONS.md` kommt nichts in Betracht (nichts Veröffentlichtes geändert).
* Issue-Kandidaten: (1) § 3 Abs 1 Satz 4 GKTG „Verkehrswert“ börsenotierter Anteile: Abzug oder nicht (2.5a); (2) „der sich nach § 13 ergebenden Gebühr“ bei Höfen (2.3b). Websuche und Fundstelle stehen aus.

## Erledigung

Jeder Fund wurde zuerst gegen Code und RIS geprüft; die Schilling-Fassung des § 13 (Fassung vom 1. 6. 2001, `NOR12039986`) ist
nachgelesen und lautet in Z 8 wie im Fund zitiert. Alle Funde treffen zu und sind behoben.

| Fund | Klasse | Erledigung |
|---|---|---|
| 2.1 | 2 | `frage_hoechstgebuehr`: Frage auf die tarifmäßige Gebühr eingeschränkt, Antwort nennt das Maximum über 3 627 590 Euro, § 5 Abs 1 (bis zum Doppelten), § 5 Abs 2 und § 21. |
| 2.2 | 2 | `Tarif.lean`: Befund „erhöht die Gebühr um“, „gewollt“ ersetzt durch den Beleg der Schilling-Fassung (Zitat, `NOR12039986` als historisch im Kopf und in `stand.json`); fortlaufende Erhöhungen der Z 4 bis 14 unter „Modell“ als **Lesart** genannt. |
| 2.3 | 2 | `Amtshandlungen.lean`: neue Funktionen `tarif13` und `tarif14` mit Pflichtangabe *hof* (§ 13 Abs 2, § 14 Abs 2) für `einzelgebuehr`, `gesamt`, `gekuerzt14Abs3`, `zuschlag21`, `gebuehrUnterbleiben`, `nachtrag`; Lesart im Kopf; § 16 richtig § 14 zugeordnet; Beispiel `hof_beispiel`; `teilakt_nie_teurer_als_verfahren` gilt jetzt mit und ohne Hof (`gebuehr13Lw_zehn_cent`). |
| 2.4 | 2 | `gesamt` und `zuschlag21` liefern `Option`: `none` für Akte außerhalb der §§ 14 bis 17 (`nach14bis17`); `paragraph19_beispiel` und `kuerzung_zuschlag_beispiel` zeigen den `none`-Ausgang. |
| 2.5 | 2 | `unternehmenswert` (börsenotierter Anteil) und `bemessungsgrundlage` (Abzug je Unternehmen) als **Lesart** gekennzeichnet. |
| 2.6 | 2 | `ersatz` und Kopf: Zahler ist „ein Erbe“; andere Zahler als nicht entschieden genannt. |
| 2.7 | 2 | `pflichtteilsberechtigter_erbe_zahlt` als ausgewiesen bezeichnet; Haftung aus dem Wortlaut des § 4; Fortgeltung des Rechtssatzes von 1998 als Lesart. |
| 2.8 | 2 | Befund auf § 13 Abs 1 und § 14 Abs 1 beschränkt, Verweis auf die Nichtmonotonie des Abs 2. |
| 2.9 | 2 | Befund „Kleine Verlassenschaft“ nennt Fortsetzungsantrag und Klammerung; `kleine_verlassenschaft` prüft beide Lesarten (`abhandlungUnterbleibtStreng`) und den Fortsetzungsantrag; `Tarif.lean` „Nicht modelliert“: Stände tragen nur Beträge, Regeln in geltender Fassung. |
| 3.1 | 3 | § 7 verbunden: `gebuehr13Mit7` mit `paragraph7_grenze` (40 und 40,01 Euro), `tarif13` und `tarif14` mit § 7, `nachtrag` mit § 7 Satz 2 (Lesart, Beispiel 30 Euro neu mit und ohne alte Verlassenschaft). |
| 3.2 | 3 | Instanz `Verfeinerbar Festsetzung` (flach), Sätze `erhoehung5_monoton_exakt` und `ermaessigung6_monoton_exakt` über `flach_monoton_exakt`. |
| 3.3 | 3 | `regel12a_schwelle`: 35 und 34,99 Euro, 105 und 104,99 Euro bei Schritt 70 Euro. |
| 3.4 | 3 | `grenzen14_z2_bis_z7`, `landwirtschaft_grenzen_z5_z6`, `grenzen_aeltere_staende`. |
| 3.5 | 3 | „Nicht modelliert“ ergänzt: § 3 Abs 2, § 12 Abs 1 zu § 183 Abs 3 AußStrG, § 19 Satz 2, § 22 Abs 1 Z 1, § 8 Abs 2 mit RES0000064, Hof-Lesart. |
| 3.6 | 3 | Fall: unbedingte Erbantrittserklärungen im Sachverhalt; `stand_fall` bindet den Stand an das Ende des Verfahrens (Jänner 2027). |
| 4.1 | 4 | Umbenannt in `hoechstgebuehren`. |
| 4.2 | 4 | `frage_100000`: Zeitraum „zwischen August 2010 und April 2023 beendet“. |
| 4.3 | 4 | `frage_ueberschuldet`: Annahmen (kein Unternehmen, ganzes Verfahren, je Zahlungspflichtigem, aufgerundete Hälfte, zwei Wertungen). |
| 4.4 | 4 | `frage_nachtrag`: Annahme „kein Verschulden des Notars“ und RES0000064; Rechtsprechung im Kopf nennt die übrigen gelesenen, nicht modellierten Rechtssätze. |
| 4.5 | 4 | (a) Docstring von `erhoehung5`: Spielraum zeigt nur Grenzen; (b) `ermaessigung6`: Zusammenwirken mit § 5 offen, Gebühr je Zahlungspflichtigem; (c) `umHaelfteErhoeht` verweist auf § 21; (d) Befund auf §§ 17, 18, 22 beschränkt; (e) Befund nennt das Maximum über 3 627 590 Euro (`obergrenze13_grenze`). |

Die Issue-Kandidaten (Verkehrswert börsenotierter Anteile, „Gebühr nach § 13“ bei Höfen) stehen als Lesarten im Modell; ein Issue
legt der Maintainer an, wenn er es für nötig hält.

Keine Rechtsauskunft. Siehe README.
