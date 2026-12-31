# Review StBSpG-DVO (Lehrgänge, Prüfungen, Eignungstest, Anerkennung; Steiermark)

Dateien unter `AustrianLawLean/StBSpGDVO/`, dazu `AustrianLawLean/Fragen/StBSpGDVO.lean`. Vorgehen: zuerst Verordnungstext, Fragen und
Signaturen, eigene Antworten und Randtage, dann der Diff. Die Werte unter 1.1 bis 1.4 und 3.1 sind mit `#eval` in einer Testdatei
nachgerechnet; `tools/zitate.py` über die Module meldet OK. Das StBSpG selbst wurde nicht gelesen. Der Bau des ganzen Projekts und das
ganze Gate wurden nicht ausgeführt.

## Klasse 1 (falsches Ergebnis)

### 1.1 Negative praktische Teilprüfung wird bei drei Berufen verschluckt
`Pruefung.lean`, `folgeBeruf`, `stmk_praktisch_unerheblich`, `folgeBerufAm`.

`folgeBeruf .bergwandern [] true` und `folgeBeruf .canyoning [] true` ergeben `.bestanden`. Nach § 19 Abs 2 und 4, § 33 Abs 2 und 4
(ebenso § 12) verhindert jeder Gegenstand mit „nicht genügend“ das Bestehen, auch ein praktischer. Der Docstring des Satzes („ändert
die Folge nicht“) ist als Aussage über das Recht falsch: § 26 Abs 5 fehlt anderswo nur als Sonderfolge (gesamte Prüfung), die negative
Leistung zählt trotzdem. Der Parametername `theorie` legt zudem nahe, die praktischen Noten wegzulassen.

Behebung: außerhalb des Sportkletterns `praktischNegativ` nicht annehmen (alle Gegenstände in einer Liste) oder ohne Zählung `.offen`;
den Satz streichen.

### 1.2 Diplomschilehrer mit Schiführerausbildung bekommt weniger als jeder Schiführer
`Anerkennung.lean`, `ersetztBergfuehrer`, Fall `.stmkDiplomschilehrer`.

Auch die Schiführerausbildung für Diplomschilehrer ist eine Schiführerausbildung nach dem Steiermärkischen Schischulgesetz 1997.
§ 34 Abs 2 Satz 1 ersetzt ohne Freeride-Bedingung den schisportlichen Teil der Aufnahmeprüfung und die Kurse Schitouren,
Schitechnik I und II; Satz 2 gibt nur den Kurs Freeriden dazu. Das Modell liefert für die drei Kurse `none` und für den schisportlichen
Teil ohne Freeride-Nachweis `.offen` (richtig: `ja`). Die Zweifelsfrage zum Satzbau des § 35 Abs 3 betrifft die Prüfungen, nicht das, was
§ 34 Abs 2 schon ersetzt.

### 1.3 Teile einer ganz ersetzten Ausbildung oder Prüfung sind „nicht geregelt“
`Anerkennung.lean`, `ersetztBergfuehrer`, Fälle `.bspaBergfuehrer`, `.ivbv`; Kopf, Lesart 5.

`.bspaBergfuehrer .kursSchitouren`, `.kursFreeriden`, `.pruefungSchitechnik1`, `.schisportlicherAufnahmeteil` und die entsprechenden
Fälle bei `.ivbv` ergeben `none`. § 34 Abs 1 und 3 ersetzen die Teilnahme am ganzen Ausbildungslehrgang, also an jedem Kurs; § 35 Abs 1
und 4 die Prüfung samt ihren Teilen. Die Vorbildung ist für die Leistung genannt. (Der Eignungstest vor der Ausbildung ist davon zu
trennen und kann offen bleiben.)

### 1.4 Zwei verschiedene Instruktor-Abschlüsse in einem
`Anerkennung.lean`, `SkVorbildung.instruktorSportklettern`, `skPruefung`.

* § 39 Abs 1 lässt den Lehrauftritt entfallen bei der Abschlussprüfung als Instruktor oder Trainer nach der
  BSPA-Prüfungsverordnung; § 39 Abs 3 nur bei der als Instruktor nach der Lehrpläne-Verordnung für Leibeserzieher und Sportlehrer.
  Der eine `instruktorPruefung : Bool` überträgt jeweils den falschen: ein BSPA-Trainer erhält bei `.ivbvBergfuehrer`
  `.mitErgaenzungspruefung false`.
* § 39 Abs 2 erkennt als Prüfung nur die Instruktorprüfung nach der Lehrpläne-Verordnung an; § 38 Abs 2 (Ausbildung) spricht von
  Instruktoren und Trainern nach der BSPA-Verordnung. Der gemeinsame Konstruktor gibt auch der BSPA-Trainerprüfung
  `.ohneFuenfGegenstaende true false`, die § 39 nicht nennt.

Behebung: Konstruktoren und Nachweise nach Verordnung trennen.

## Klasse 2 (Lesart nicht gekennzeichnet, Bedingung fehlt)

### 2.1 § 4 Abs 3 fehlt in der Zulassung
`Pruefung.lean`, `ZulassungBergfuehrer`, `zulassungBergfuehrer`; `Lehrgang.lean`, „Nicht modelliert“.

„Der positive Abschluss der praktischen Ausbildung ist Voraussetzung für die Zulassung zur Abschlussprüfung.“ Der Kopf von
`Lehrgang.lean` sagt, das stehe in `Pruefung.lean` als Eingabe. Dort gibt es kein solches Feld; `⟨.ja, true, true, true⟩` ergibt `.ja`
allein mit Kurs, Modul Hochtouren II und Praxis. `hochtouren2Positiv` ist nicht der Abschluss der ganzen praktischen Ausbildung.

### 2.2 Anerkannte Ausbildung ohne „Modul Hochtouren II“
`Pruefung.lean`, `zulassungBergfuehrer`, Lesart 3. § 34 Abs 1 und 3 ersetzen die Teilnahme am Lehrgang, zu dem Hochtouren II gehört.
Ob eine anerkannte Person den Kursabschluss dieses Moduls trotzdem braucht (§ 10 Abs 2), ist offen; das Modell sagt `nein`, ohne die
Lesart zu nennen.

### 2.3 Tourenbericht ohne „eigenverantwortlich in Wechselführung“
`Eignungstest.lean`, `Tourenbericht`, `tourenberichtErfuellt`. § 8 Abs 3 Z 5 verlangt den „Nachweis eigenverantwortlicher Ausübung
alpiner Tätigkeit in Wechselführung“. Kein Feld, keine Annahme, nicht unter „Nicht modelliert“: 15 nachgestiegene Touren ergeben `ja`.

### 2.4 `eignungstestNachweiseAm` sagt `ja` ohne den Aufstieg
`Eignungstest.lean`. § 8 Abs 2 Z 1 (1000 Höhenmeter in 105 Minuten, `Ausbildung.aufstiegOk`) geht nicht ein, ebenso nicht Z 2, Z 4 und
Abs 3 Z 3, 4. Der Kopf (Lesart 1) sagt, das Modell prüfe, „ob die genannten Leistungen vorliegen“. Entweder Aufstieg aufnehmen und die
übrigen als Wertung führen, oder im Docstring sagen, dass `ja` nur Tourenzahlen und Tourenbericht meint.

### 2.5 Fehlende Bestätigung macht die Praxis ungültig
`Lehrgang.lean`, `bergfuehrerPraxis`. § 6 Abs 2 Satz 2 („Diese haben … eine Bestätigung auszustellen“) ist eine Pflicht der
aufsichtführenden Person ohne genannte Rechtsfolge; das Modell macht daraus `nein`. Für § 10 Abs 2 („nachgewiesen“) kann die
Bestätigung zählen; das wäre als Lesart zu nennen oder `offen`.

### 2.6 „dies alles in verschiedenen Gebirgsgruppen“
`Eignungstest.lean`, Lesart 3. Die Beschränkung auf die Eis- und Hochtouren ist gesetzt, die Gegenlesart (der ganze Bericht) nicht
genannt. Bei dieser gäbe `ja` für die Gruppen der Eistouren nichts über 15 Felstouren aus einer einzigen Gruppe.

### 2.7 „im Ausmaß von“ als Mindestmaß
`Lehrgang.lean`, `Kurs.mindestTage`, `stmk_summen_der_kurse`; Fragen, erste Frage. In § 6 Abs 1 sagt nur Z 1 „mindestens“; Z 2 bis 5
(Theorie 3, Freeriden 7, Durchquerung 6, Hochtouren II 10) sagen „im Ausmaß von“. Dass diese Mindestmaße sind und daher mindestens 33
statt der 30 Tage des § 7 gelten, ist eine vertretbare Lesart (Z 3 bis 5 decken sich mit § 4 Abs 1), aber als solche zu nennen.

### 2.8 Frage zum alten Lehrplan
`Fragen/StBSpGDVO.lean`, `frage_stmk_alter_lehrplan`. Die Frage fragt, ob man noch eine Prüfung braucht, um Sportklettern zu
unterrichten. § 39 regelt nur den Ersatz der Sportkletterlehrerprüfung; § 22 Abs 3 nennt „Befugte gemäß § 3 Abs. 2 Z 1 oder 3 StBSpG“
für Sportkletterkurse. Ob eine Berg- und Schiführerin ohnehin befugt ist, hängt am nicht gelesenen StBSpG. Besser: „Ersetzt Ihre
Abschlussprüfung die Sportkletterlehrerprüfung?“ („Nein, nicht ohne Ergänzungsprüfung“). In der Antwort fehlt, dass der Lehrauftritt
beim Instruktor- bzw. Trainerabschluss entfällt.

## Klasse 3 (ungenauer Text)

* 3.1 `Pruefung.lean`, Lesart 1: „Fällt der frühere Tag auf einen Samstag … ist offen“. Für den Samstag stimmt das nicht: Die
  Rückwärtsfrist lässt ihn stehen (Termin 30. 4. 2024: `kundmachungRechtzeitig` am 30. 3. ergibt `ja`). Auch der Docstring des Beispiels
  („der Werktag davor ist der Karfreitag“) deutet eine Wirkung an, die es nicht gibt; offen ist der 31. 3. nur wegen des Monatsendes.
* 3.2 `Pruefung.lean`, Zitate: „§ 9 Abs 1 (ebenso § 23)“ mit „Bergsportverbandes“; § 23 sagt „Bergsportführerverbandes“.
* 3.3 Textfehler der Verordnung sind nicht festgehalten: § 16 „auf der Homepage … und zumachen“ (statt „kundzumachen“; trägt die Frage
  `frage_stmk_ausschreibung_spaet`), § 26 zählt „(2)“ doppelt. Mindestens im Kopf nennen (AGENTS.md 8a).
* 3.4 `Anerkennung.lean`, `Ersatz.ohneFuenfGegenstaende`: „Rettungstechniken und Erste Hilfe“ ist ein Gegenstand (§ 21 Z 3); es sind
  nach der Aufzählung des § 38 Abs 2 vier, nicht fünf.
* 3.5 `Anerkennung.lean`, `Vorbildung.stmkDiplomschilehrer`: „nach diesem Gesetz“; gemeint ist das Steiermärkische Schischulgesetz 1997.
* 3.6 `Anerkennung.lean`, `stmk_bspa_ausbildung_ganz_pruefung_je_lehrplan`: Der Docstring („die Sportkletterlehrerprüfung aber nur dann
  nicht ohne Weiteres, wenn …“) ist verdreht. Gemeint: Die Prüfung wird genau dann ohne Ergänzung ersetzt, wenn der Lehrplan ab
  1. Oktober 2018 galt.
* 3.7 `Pruefung.lean`, `stmk_kundmachung_mit_abstand`: „macht nicht nach dem gleichen Tag im Vormonat kund“ beweist der Satz nicht; er
  nennt nur `vormonatsFrueh`, nicht dessen Verhältnis zu `vormonatstag`.

## Klasse 4 (Kosmetik)

* `Pruefung.lean`, `kundmachungRechtzeitig`: `kund.jahr < 2000 → none` ist nirgends erklärt (eine sehr frühe Kundmachung ist nicht
  verspätet). Termin 13. 11. 2023 mit Kundmachung 10. 11. ergibt `nein`, obwohl die Frist vor dem Inkrafttreten ablief.
* `Lehrgang.lean`, `canyoningAnwaerterStatus`: auch mehr als 8 Tage ergeben `none`; der Docstring nennt nur den kürzeren Teil.
* § 29 Abs 2 (Aufteilung auf Winter und Sommer) ist weder modelliert noch genannt. § 38 Abs 2: Das Erfordernis des dreitägigen Moduls
  steht nicht im Ergebnis `.ohneFuenfGegenstaende false false`.

## Stichprobe „Nicht modelliert“ (Prüfblatt)

* § 11: Schriftlichkeit bzw. Beschluss der Kommission, zwei Prüfungstage, praktische Fächer, Protokoll: Verfahren, genannt.
* § 29 Abs 2: nicht genannt (siehe Klasse 4).
* § 43: gleich wie § 42 (bis auf „nach 2 bis 6“ in Abs 3), genannt.

Das Prüfblatt enthält § 4 Abs 3 nicht (2.1). Zum 1. 4. 2024 notiert es „nein-oder-offen“, das Modell sagt `nein` (im Rahmen seiner
Lesart richtig).

## Eigene Ergebnisse, die übereinstimmen

60 + 30 Tage (nein, unter 2.7), zwei Gegenstände (ganze Prüfung), dritte Wiederholung (nein), 5 Mio. Euro (nein), 39 Einheiten (nein),
16. 5. 2024 für den 15. 6. (verspätet), praktische Teilprüfung Sportklettern (ganze Prüfung), 14 Felstouren (nein), VAVÖ ohne
Wintermodule (nein), keine Frist bei Bergwanderführern (§ 30), Termine 31. 3. 2024 (bis 29. 2.) und 30. 4. 2024, Fachmindestmaße des
§ 4, Mindestdauern der §§ 15, 22, 29, § 36 Abs 3 nur Kann-Anerkennung.

## Nebenbefund (Gate)

`python3 tools/module_erzeugen.py --pruefen` schlägt fehl: Die neuen Module fehlen in `AustrianLawLean.lean` und `site/module.md`.
`stand/StBSpG-DVO-2023-20001769.json` enthält die Dokumentnummern der neu modellierten Paragraphen nicht.

## Erledigung

| Fund | Was gemacht wurde |
| --- | --- |
| 1.1 | `folgeBeruf` und `stmk_praktisch_unerheblich` entfernt; `Pruefung.folgeSportklettern` nur für § 26, für §§ 19 und 33 gilt `Ausbildung.folge` mit allen Gegenständen |
| 1.2 | § 34 Abs 2 Satz 1 auch für die Schiführerausbildung der Diplomschilehrer (als Anwendung ausgewiesen) |
| 1.3 | Ersetzt das Ganze, so auch die Teile (`ersetztBergfuehrer`, als Anwendung ausgewiesen) |
| 1.4 | Zwei Instruktor-Abschlüsse als zwei Konstruktoren und zwei Eingaben in `skPruefung` |
| 2.1, 2.2 | `ZulassungBergfuehrer` um `anerkannt34` und `praktischPositiv`; wo der Text schweigt, `offen` |
| 2.3 | `Tourenbericht.wechselfuehrung` als Wertung |
| 2.4 | `eignungstestAm` mit Aufstieg und den übrigen Teilen als Wertung |
| 2.5 | Fehlende Bestätigung ergibt `offen` |
| 2.6, 2.7 | Gegenlesart und Mindestmaß-Lesart im Kopf genannt |
| 2.8 | Frage auf die Anerkennung der Prüfung umgestellt, Entfall des Lehrauftritts genannt |
| 3 | Kopf zu Samstag berichtigt (nachgerechnet: der Samstag bleibt stehen), Zitat § 9 ohne § 23, Verschreibung § 16 genannt, `ohneVierGegenstaende`, Docstrings berichtigt |
| 4 | Jahr-2000-Grenze und § 29 Abs 2 benannt, Docstring zum Anwärterstatus, § 38-Modul im Ergebnistyp beschrieben |

Offen: § 26 hat im RIS-Text zweimal „(2)“ (Zählfehler, ohne Folge für das Modell).
