# Review: Stmk GVBG, Aufnahme, Zulagen, Kuraufenthalt und Zeitablauf

Keine Rechtsauskunft. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten aus dem Gesetzestext
(Fragen und Signaturen), dann Vergleich mit `AustrianLawLean/StmkGVBG/{Aufnahme,Befreiung,Zulagen}.lean` und
`AustrianLawLean/Fragen/GemeindedienstStmkAufnahme.lean`. Kein RIS-Abruf, kein Build.

Ohne Befund an den Grenztagen: 18. Geburtstag (Vortag, Tag, 29. Februar), zwei Wochen (§ 7 Abs 2, § 15), Jahrestag in § 9b Abs 3,
ein Monat (§ 19 Abs 5, Strafregister), 36 und 72 Monate, 28 und 29 Tage, Einwohnerstufen 1500/1501, 3000/3001, 10000/10001,
Trauung 1 bis 3 vH, dritter Grad in § 4.

## Klasse 1: falsches Ergebnis

### 1.1 Erschlichene Aufnahme durch ungültige Dokumente (`Aufnahme.entlassungsPflicht`)
§ 3 Abs 2: „durch Vorweis ungültiger Dokumente oder durch Verschweigung von Umständen erschlichen hat, die nach Abs. 1 die
Aufnahme ausschließen“. Der Relativsatz bezieht sich nach dem Satzbau auf die verschwiegenen Umstände. Wer die Aufnahme mit einem
ungültigen Dokument erschlichen hat (etwa ein falsches Zeugnis, kein Grund nach Abs 1), ist danach zu entlassen. Das Modell
liefert für `ausschliessend = .nein` ein sicheres `.nein`. Der Kopf gibt den Satz ebenso verkürzt wieder („wenn die Umstände nach
Abs 1 ausschließen“).
**Vorschlag:** eigener Eingang für das Erschleichungsmittel (ungültiges Dokument führt zu `.ja`; Verschweigen nur mit
Ausschließungsgrund). Wer die Gegenlesart für vertretbar hält: dort `.offen`, nie `.nein`, und unter „Lesarten“ nennen.

## Klasse 2: irreführend oder zu stark

### 2.1 § 21a Abs 6: zweiter Fall fehlt (`Zulagen.nachSelbstVertretener`, `Zulagen.ergaenzung`, Kopf)
Abs 6 gilt auch, wenn „der Zeitraum einer befristeten Bestellung … ohne Weiterbestellung“ endet, unabhängig vom Verschulden; dann
tritt die niedrigere Entschädigung an die Stelle oder sie entfällt ersatzlos. Kopf („bei selbst zu vertretender Abberufung“),
Docstring und Funktionsname kennen nur den ersten Fall. Gegenbeispiel: Die befristete Bestellung läuft nach vier Jahren wegen
einer Organisationsänderung ohne Weiterbestellung aus. Mit `nichtZuVertreten .organisation` und `ergaenzung 100000 48 false`
ergibt sich 75000, nach Abs 6 Z 2 entfällt die Entschädigung.
**Vorschlag:** den Fall als Eingang führen (Anlass: selbst zu vertretende Abberufung, Ablauf der befristeten Bestellung, andere
Abberufung); `ergaenzung` beim Ablauf 0; Kopf ergänzen.

### 2.2 „Davor `none`“ stimmt nicht (Köpfe von `Aufnahme` und `Befreiung`)
`Aufnahme`: „Die Prüfungen dieses Moduls rechnen einheitlich ab diesem Tag und geben davor `none`, auch für §§ 3, 4, 4a, 7 Abs 2
und 4 und 15“. Ein Datum haben nur `darfAufgenommenWerden`, `wiederholungZulaessig` und `anzeigeRechtzeitig`. `ausschliessung`,
`entlassungsPflicht`, `aufnahmehindernis`, `abhilfe`, `gemeinderatGesperrt`, `staatsangehoerigkeit`, `vertragAusserKraft`,
`zaehlt`, `pruefungsUrlaub` und `auskunftAktuell` haben keines. `Befreiung`: „Die Funktionen geben davor `none`“, aber `ende`
(§ 34) und `giltAlsKrankheit` haben keinen Stichtag.
**Vorschlag:** die datierten Funktionen beim Namen nennen.

### 2.3 Frage zur Kur und zum Zeitablauf ist nicht gedeckt (`frage_befristung`)
Die Frage lautet, ob die Kur das Dienstverhältnis verlängert. Der Satz `ende ablauf frueher ≤ ablauf` kennt keine Kur und folgt
allein aus `min`. „Ein Jahr nach Beginn Ihrer Kur“ ist zudem schwer verständlich. Der Name „nie nach dem Ablauf“ gilt nur im
Modell; andere Gesetze zur Ablaufhemmung sind nicht gelesen.
**Vorschlag:** „Ihr befristeter Vertrag läuft während einer Kur ab. Verlängert die Kur ihn?“, Antwort „Nach § 34 nicht“, und unter
„Nicht modelliert“: Ablaufhemmungen anderer Gesetze.

### 2.4 `frage_kur_gruende`: Berufung ist nicht Vorliegen
Die Frage sagt nur, die Dienststelle „beruft sich auf“ zwingende Gründe. Die Antwort „Nein“ setzt voraus, dass sie bestehen.
**Vorschlag:** „Zwingende dienstliche Gründe stehen tatsächlich entgegen.“

## Klasse 3: Lücken und Qualität

- **3.1** `Zulagen.abgeltungGebuehrt`: Voraussetzung „nicht dauernd“ fehlt (bei dauerndem Dienst gebührt keine Abgeltung, die
  Funktion sagt für 1000 Tage `.ja`); auch nicht als Annahme genannt. Ebenso fehlt, dass nur die Dienste nach Abs 1 und 2 zählen
  (Frage: „eine höher bewertete Stelle“). Bei Urlaubstagen wird `tage - urlaubsTage` als zusammenhängend behandelt: Liegt der
  Urlaub in der Mitte (20 + 20 + 20), ist unter der Lesart „Urlaubstage zählen nicht“ `.ja` nicht sicher.
  Vorschlag: Eingang `dauernd` und Annahme im Docstring.
- **3.2** `Zulagen.ergaenzung`: Abrunden auf ganze Cent, während `sonderzahlung` § 20 Abs 3 (10 Cent) anwendet. Bei 100007 Cent:
  Modell 75005, mit § 20 Abs 3 75010. Vorschlag: `Bezug.aufZehnCent` oder die Abweichung als Lesart nennen.
- **3.3** `sonderzahlung`, `teilentgelt`: Nach § 17 Abs 1 Satz 2 zählen Dienstzulagen und Ergänzungszulagen zum Monatsentgelt.
  Der Docstring von `entgelt` sollte das sagen, sonst wird die Sonderzahlung zu niedrig berechnet.
- **3.4** `Aufnahme.ausschliessung`: Der Eingang `entlassenAusOeffDienst` nennt die Voraussetzung nicht („auf Grund eines
  strafgerichtlichen Urteiles oder eines Disziplinarerkenntnisses“); eine gewöhnliche Entlassung darf nicht zählen.
- **3.5** § 15 verlangt die Anzeige „unter Vorlage der entsprechenden Urkunden“; `anzeigeRechtzeitig` prüft nur den Tag. Als
  Annahme nennen. Bei § 25 Abs 2 sagt `eingewiesen` nicht, durch wen und wozu.
- **3.6** `Befreiung.giltAlsKrankheit` ist die Identität (AGENTS.md: kein Modell), trägt aber `@key …/p25/abs3`.
- **3.7** `hoheitlich_trotz_nachsicht_offen`, `zusammen_hoechstens_basis`, `abgeltung_deckel`, `zeitablauf_nie_spaeter` entfalten
  nur eine Definition, sind nicht so gekennzeichnet und stehen in Modultabelle oder Befunden.
- **3.8** `pruefungsUrlaub` gibt bei `vollzeit = 0` still 0 (`teilentgelt` gibt `none`) und kappt `woche > vollzeit`.
- **3.9** § 21b Abs 3 Satz 1 („kann … zuerkannt werden, wenn die Aufwendungen nicht anders abgegolten werden“) fehlt in Modell,
  Kopf und „Nicht modelliert“.
- **3.10** Prüfblatt, drei Stichproben „ohne Wirkung“: § 22a (Verweis) und § 20a (Befugnis des Gemeinderats) sind vertretbar
  ausgelassen; § 16 (Ansuchen und Beschwerden „ausschließlich im Dienstweg“) ist eine Pflicht und weder Verweis noch Ermessen.
  § 41a (Zeiten vor dem 18. Geburtstag, Verjährung) steht in Beziehung zu § 7; „nichts zu den modellierten“ ist knapp.

## Klasse 4: Formulierungen

- **4.1** `Zulagen`, „Lesarten“: „Ab dem 1. einer Frist gerechnet“ ist unverständlich (gemeint: vom ersten Tag an).
- **4.2** `frage_urlaubsvertretung`: „40 Tage lang …, davon 40 Tage“ (gemeint: die ganze Zeit).
- **4.3** `Aufnahme.Verhaeltnis`: § 1b stellt die eingetragene Partnerschaft nicht allgemein gleich, sondern wendet bestimmte
  Paragraphen (darunter § 4 Abs 1) sinngemäß an.
- **4.4** Kopf § 4a: „hoheitliche Verwendungen“ verkürzt; der Text nennt die besondere Verbundenheit und hoheitliche Aufgaben „und“
  allgemeine Belange des Staates.
- **4.5** Kopf „Geltungsbeginn“: § 43 Abs 17 nennt von § 2 nur Abs 1a, nicht den ganzen Paragraphen.
- **4.6** `Befreiung`, „Befunde“: „keine Kur“ statt „keine Dienstbefreiung“.
- **4.7** Prüfblatt: „auch ‚Stmk GVBG 1962‘“ ist nur für den VwGH abgelegt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | `entlassungsPflicht` hat eigene Eingänge für ungültige Dokumente und Verschweigen; Lesart im Kopf, Zitat ergänzt. |
| 2.1 | `nachAbberufungOderAblauf` und `ergaenzung` (Eingang `befristungAbgelaufen`) bilden den Ablauf einer befristeten Bestellung ab; Kopf ergänzt. |
| 2.2 | Köpfe nennen die datierten Funktionen beim Namen. |
| 2.3, 2.4, 4.2 | Fragen umformuliert; Ablaufhemmungen unter „Nicht modelliert“. |
| 3.1 | `abgeltungGebuehrt` mit Eingang `dauernd`; bei jeder Urlaubsvertretung im Zeitraum offen. |
| 3.2 | `ergaenzung` rundet nach § 20 Abs 3 auf zehn Cent. |
| 3.3 bis 3.5, 3.9 | Docstrings und „Nicht modelliert“ ergänzt. |
| 3.6 | `giltAlsKrankheit` entfernt; § 25 Abs 3 als nicht modelliert geführt. |
| 3.7 | Entfaltende Sätze als ausgewiesen gekennzeichnet, aus Modultabelle und Befunden genommen. |
| 3.8 | `pruefungsUrlaub` gibt `none` bei unmöglichen Eingaben. |
| 3.10 | Prüfblatt berichtigt (§ 16 Dienstweg-Pflicht, § 41a berührt § 7). |
| 4.1, 4.3 bis 4.6 | Wortlaut berichtigt. |
| 4.7 | Die Suche mit ‚Stmk GVBG 1962‘ lief nur beim VwGH; der Kopf nennt die Norm ‚Stmk GVBG‘. |
