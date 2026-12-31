# Zweite Gegenprüfung: Vertrag, Geldbuße und Widerruf in Wien, Oberösterreich, Tirol, Niederösterreich (31. 12. 2026)

Keine Rechtsauskunft.
Geprüft: `LandesVergabe/Vertragskern.lean`, die vier `Rechtsfolgen.lean`, `Fragen/VergabeRechtsfolgenLaender.lean`, die Änderungen an
den `Fristen`-Modulen und der Befundeintrag. Zuerst eigene Antworten aus Gesetzestext und Fragen, dann das Modell.

**Geldbuße (seit dem ersten Review neu geschrieben):** Auslöser je Land, Oberschwellenbezug (nur Wien), verspäteter Antrag (OÖ keine),
freiwillige Bekanntmachung, Tiroler Direktzuschlag (§ 21 Abs 9 Z 3), offene Wertungen über alle Ausgänge und Höchstgrenzen (20 bzw.
10 %, Rest nur Wien und Tirol) stimmen mit dem Text bzw. mit den im Kopf genannten Lesarten. Kein Fund der Klasse 1.

## Klasse 2: Widerspruch zum Gesetzestext oder zu den Regeln

**G1. `frage_ti_direkt`: „kann“ statt Pflicht, und „Ja“ geht zu weit.** `Fragen/VergabeRechtsfolgenLaender.lean`, Antwort zu Tirol.
„Ist ein Teil der Leistung schon nicht mehr rückgabefähig, kann der noch offene Teil aufgehoben werden“: § 21 Abs 4 sagt „hat ...
auszusprechen“ (das Modell liefert `.teilweise`, kein Ermessen). Außerdem lautet die Antwort auf „Bleibt dieser Vertrag gültig?“
uneingeschränkt „Ja“, obwohl Abs 4 eine teilweise Aufhebung vorschreibt und Abs 5 eine Aufhebung auf Antrag des Auftraggebers
erlaubt. Vorschlag: „Für nichtig erklärt wird er nicht ... Ist ein Teil nicht mehr rückstellbar, ist der noch offene Teil aufzuheben;
auf Antrag des Auftraggebers kann er auch für die Zukunft aufgehoben werden.“

**G2. Tirol, Widerruf bei Konzession: `offen`, obwohl „nein“ feststeht.** `TirVergabenachpruefung/Rechtsfolgen.lean`,
`widerrufUnwirksam`. `widerrufUnwirksam ⟨2026,1,5⟩ .widerrufOhneMitteilung false true true .nein` ergibt `some .offen` (ausgewertet).
Überwiegt das Interesse der Bieter nicht, scheidet die Unwirksamerklärung nach beiden Lesarten aus (§ 22 Z 2). Vorschlag: `offen`
nur, wenn `interesseBieterUeberwiegt ≠ .nein`, mit Beispiel.
## Klasse 3: überschießende oder unvollständige Aussagen

**G3. OÖ, verspäteter Antrag: Vorbehalt aus der zitierten Entscheidung fehlt.** `OoeVergaberechtsschutz/Rechtsfolgen.lean`,
Rechtsprechung und Befunde. VwGH Ra 2017/04/0005 betraf selbst einen Antrag nach Ablauf von sechs Monaten: Die Frist des § 332
Abs 3 BVergG 2006 blieb wegen Unionsrechts unangewendet, die Geldbuße wurde trotz Verspätung bestätigt. Ob eine Regel, die bei
solcher Verspätung von der Geldbuße absieht, unionsrechtskonform wäre, ließ der VwGH ausdrücklich offen („unerheblich“). § 16 Abs 9
Oö. ist eine solche Regel. Der Wortlaut bleibt richtig wiedergegeben; der Vorbehalt gehört als Satz unter Lesarten oder Befunde.

**G4. `frage_noe_teilweise` nennt ihre Annahmen nicht.** Die Antwort gilt für den Oberschwellenbereich und rechtzeitigen Antrag. Im
Unterschwellenbereich ohne offenkundige Unzulässigkeit liefert das Modell für dieselbe Lage `offen` (ausgewertet, `.ohneMitteilung`,
`nichtRueckstellbar := .ja`). Auch Absehen (Abs 2) und Aufhebung nach Abs 5 sind nicht erwähnt. Vorschlag: „großer Auftrag
(Oberschwellenbereich)“ und „grundsätzlich“.
## Klasse 4: Kleinigkeiten

* **G5.** Eine ausgesprochene Aufhebung mit dem Zeitpunkt der Entscheidung lässt sich nicht eingeben (nur `zeitpunktBeantragt`).
  Im Regelfall (Oberschwelle, rückstellbar, beantragt) bleibt die Geldbuße deshalb `offen`, obwohl der Text sie nach Ausspruch
  anordnet (Wien § 31 Abs 8, Tirol § 21 Abs 9 Z 1, NÖ § 17 Abs 9). Unter „Nicht modelliert“ nennen.
* **G6.** OÖ, Lesart „Geldbuße bei teilweiser Aufhebung“: `busseEntschieden` wendet die Analogie auch auf die Aufhebung nach Abs 5
  an; im Titel nicht genannt.
* **G7.** In den Abschnitten „Rechtsprechung“ fehlt beim Satz „unerheblich, aus welchem Grund“ (zu § 334 BVergG 2006) die
  Kennzeichnung **Analogie** (in OÖ steht sie nur unter Lesarten).
* **G8.** OÖ-Befund „Anders als Wien, Tirol und Niederösterreich“: Wien verhängt nach verspätetem Antrag nur im
  Oberschwellenbereich.
## Rechtsprechung

* Ra 2017/04/0005, Ra 2015/04/0073 (Volltext: „Aus welchem Grund es zu keiner Nichtigerklärung gekommen ist ... ist danach
  irrelevant“) und Ra 2021/04/0012 (Beschluss, Auftragssumme mit Umsatzsteuer): tragen die wiedergegebenen Aussagen; siehe G3.
* 2013/04/0046 X04: Zitat wortgleich im gespeicherten RIS-Rechtssatz eines früheren Pakets; Übertragung als **Analogie** markiert.
  Die im ersten Review offene Prüfung ist damit erledigt.
**Prüfblatt:** Die Einträge „ohne Wirkung“ (Wien § 31 Abs 8 Satz 3, OÖ § 16 Abs 8, Tirol § 21 Abs 11, NÖ § 17 Abs 10) nachgelesen: Sie tragen.

**Nicht geprüft:** Kein neuer RIS-Abruf (gespeicherte Texte), keine VfGH-Suche, nicht das ganze Gate; gebaut wurde nur das Fragen-Modul mit seinen
Abhängigkeiten.

## Erledigung

| Fund | Was geschah |
|---|---|
| G1 | Frage zu Tirol: „ist aufzuheben“ und die Aufhebung auf Antrag nach Abs 5 genannt. |
| G2 | `widerrufUnwirksam` (Tirol) antwortet bei `interesseBieterUeberwiegt = nein` nicht mehr `offen`; Beispiel. |
| G3 | Vorbehalt des VwGH zum verspäteten Antrag unter den Lesarten (Oberösterreich). |
| G4 | Frage zu Niederösterreich nennt Oberschwelle und rechtzeitigen Antrag. |
| G5 | Unter „Nicht modelliert“ in allen vier Modulen. |
| G6, G7, G8 | Titel der Lesart, Kennzeichnung **Analogie**, Befund zu Wien berichtigt. |
