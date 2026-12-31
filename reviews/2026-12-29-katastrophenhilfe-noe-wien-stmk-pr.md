# Review: Katastrophenhilfe Niederösterreich, Wien, Steiermark (29. 12. 2026)

Gegenstand: `NOeKHG`, `WrKHG`, `StmkKSG` (je `Entschaedigung`, `Strafen`), `Fragen/KatastrophenhilfeLaender.lean`,
`Alltagsfristen/{NOeKHG,StmkKSG}.lean` mit den zugehörigen Zeilen unter `site/beitraege/`. Methode: `semantische-pruefung`,
zuerst Gesetzestext, Fragen und Signaturen, danach die Rümpfe. Text: gespeicherte Gesamtfassungen; NÖ § 22 zusätzlich im RIS
abgerufen. Nicht neu gebaut, keine Rechtsprechung nachgesucht. Keine Rechtsauskunft.

Ergebnis: Die Rümpfe der Entscheidungsfunktionen entsprechen bis auf die Punkte 3.3 bis 3.5 dem eigenen Ergebnis. Die
gröberen Fehler stehen in Prosa und Übersichtszeilen.

## Klasse 1: verdrehte Richtung

**1.1 `site/beitraege/befunde/APneu.md`, Punkt „Katastrophenhilfe in drei Ländern“.** „In Niederösterreich ist die
Entschädigung **nach** einem Jahr ab Ende der Katastrophe zu beantragen.“ § 21 Abs 2 NÖ KatHG: „**innerhalb** eines Jahres“.
Der Satz sagt das Gegenteil; wer ihm folgt, ist zu spät (`geltendmachungRechtzeitig` gibt dann `nein`).
Vorschlag: „binnen eines Jahres ab Ende der Katastrophe“.

## Klasse 2: sachliche Widersprüche

**2.1 Ebenda.** „In Wien gelten sechs Monate für Schadenersatz **und Entschädigung**.“ § 22 Wr KHKMG hat keine
Anmeldefrist. Die sechs Monate in § 22 Abs 2 sind die Wartezeit bis zum Gerichtsweg. Die Verlustfrist steht nur in § 23 Abs 2.
Vorschlag: „Schadenersatz für Helfer ist binnen sechs Monaten anzumelden; bei der Entschädigung ist der Gerichtsweg offen,
wenn binnen sechs Monaten ab Anmeldung keine Vereinbarung zustande kommt.“

**2.2 `WrKHG/Entschaedigung.lean`, Docstring von `wrkhg_gerichtsweg_grenze` (Z. 113).** „ohne Einigung ab dem 1. September
2021 Gericht“. Der Satz darunter beweist `gerichtsweg ⟨2021,3,1⟩ ⟨2021,9,1⟩ .nein = .offen`; `ja` erst am 2. September.
Vorschlag: „am 1. September 2021 noch `offen`, ab dem 2. September Gericht“.

**2.3 `site/beitraege/fristen/StmkKSG.md` und `verify/beitraege/fristen/StmkKSG.json`.** Fristbeginn „Kenntnis vom Eintritt
des Schadens“. § 15 Abs 2 sagt nur „ab Kenntnis“. Das Modul nennt als Lesart „Kenntnis des Anspruchs“ (ebenso
`frage_stmk_anmeldung`: „vom Anspruch erfahren“). Die Übersicht behauptet damit eine andere, unbenannte Lesart.
Vorschlag: „Kenntnis (wovon, sagt das Gesetz nicht)“; Prüfsumme neu (`--summen`).

**2.4 `WrKHG/Entschaedigung.lean`, `## Befunde`.** Der Punkt „Ende der sechs Monate (`schadenFristEingehalten`,
`gerichtsweg`)“ (Z. 37) sagt, ein freier Endtag rücke nach `antragsfrist`. Der nächste Punkt (Z. 40) und der Code sagen, bei
`gerichtsweg` rücke er nicht. Vorschlag: `gerichtsweg` aus dem ersten Punkt streichen.

## Klasse 3: überzogen oder nicht mitgeprüft

**3.1 `APneu.md`, letzter Satz.** „Wo der Text schweigt oder eine frühere Fassung gilt, antwortet das Modell `offen` bzw.
`none`, nie `nein`.“ Falsch: `NOeKHG…anspruch false _ = .nein` (andere Personen, dazu schweigt § 21);
`WrKHG…entschaedigung .leistung false _ = .nein`. `anspruch` und `kostenersatz` (NÖ), `entschaedigung` und `gerichtsweg` (Wien,
Steiermark) antworten auch für Zeiten vor dem Gesetz mit `ja`/`nein`. Vorschlag: Satz streichen.

**3.2 `site/beitraege/fristen/NOeKHG.md`.** „Der Anspruch ist verloren.“ Anders als Stmk § 15 Abs 2 und Wien § 23 Abs 2 sagt
NÖ § 21 Abs 2 nicht „bei sonstigem Verlust“, und das Modul behauptet den Verlust nirgends. Vorschlag: „Der Text nennt keine
Folge; als Verlust rechnen“ oder als Lesart im Modulkopf begründen.

**3.3 `NOeKHG…gerichtsweg` (Z. 120) ohne Rechtzeitigkeit.** Gegenbeispiel: Ende 1. 3. 2028, Geltendmachung 5. 5. 2030:
`geltendmachungRechtzeitig` = `nein`, aber `gerichtsweg ⟨2030,5,5⟩ ⟨2031,6,1⟩ .nein` = `ja`. Das steht zwar in den Befunden,
aber `StmkKSG…gerichtsweg` hat dafür die Eingabe `rechtzeitig`. Vorschlag: dieselbe Eingabe (`.nein` → `offen`, solange der
Verlust nur Lesart ist, sonst `nein`) und ein Satz dazu.

**3.4 `gerichtsweg` in Wien und Steiermark vor Fristablauf `offen`.** Beide Texte geben den Gerichtsweg erst, wenn „binnen“
bzw. „innerhalb von sechs Monaten“ keine Vereinbarung erzielt wird. Vorher ist die Bedingung nicht erfüllt; auf „Kann ich
schon vor Gericht gehen?“ (`frage_wien_gericht`, `frage_stmk_gericht`) antwortet der Wortlaut mit Nein. Die Begründung „eine
Einigung ist noch möglich“ spricht selbst dafür. Vorschlag: `.nein` vor dem Endtag, oder `offen` ausdrücklich als Lesart mit
Gegenlesart benennen. (NÖ ist anders gebaut: Dort ist offen, ob das Jahr Voraussetzung ist, und so steht es im Modul.)

**3.5 `WrKHG…entschaedigung` (Z. 89), „insoweit“.** Der Befund sagt, bei teilweisem Eigenschutz sei die Antwort `offen`. Der
Docstring der Eingabe `schutz` sagt das nicht; wer für teilweisen Schutz `ja` eingibt, erhält `nein` für den ganzen Schaden.
Vorschlag: im Docstring „`ja` = ganz zum Schutz; teilweise = `offen`“.

## Klasse 4: kleinere Unschärfen

* `frage_katastrophenhilfelaender_noe_frist`: „Bis wann …?“ wird mit „**Antwort:** Ja, bis …“ beantwortet; „Ja“ streichen.
* `frage_stmk_gericht`: „ist die Anmeldung verspätet, ist der Anspruch verloren“ ist im Satz nicht enthalten (nur im
  Modulsatz `stmkksg_gerichtsweg_grenze`); Konjunkt ergänzen.
* Grenztage nicht beidseitig: `stmkksg_gerichtsweg_grenze` prüft 30. 11. und 2. 12. 2010, nicht den 1. 12. (= `offen`);
  `anspruchNoe` prüft 31. 8. 2016, nicht 1. und 2. 9. 2016.
* „mit Einigung nie“ (`noekhg_gerichtsweg_grenze`) ist nur an einem Tag bewiesen; `∀ g t, gerichtsweg g t .ja = .nein`.
* `strafbar_veranlassung` (Wien) sagt „Z 12“, `strafbar` kennt aber keine Tatgruppe; der Satz gilt für alle Ziffern.
  `hoechstbetrag_gruppen`: „hängt nur an der Gruppe“, die Funktion hängt auch am Datum.
* Beispiel in `NOeKHG/Entschaedigung.lean` (Z. 103): „Maßnahme nach der Katastrophe im Jahr 2020“ ist unklar.
* `NOeKHG/Entschaedigung.lean` wendet § 10 Abs 2 an (Docstring von `anspruch`), zitiert ihn aber nicht im Kopf; `stand/`
  führt §§ 13, 20, 21, 22, nicht §§ 10, 16, 17.
* Wien § 6 Abs 2 und 3 (eigene Entschädigung für die Duldung des Alarmsystems) fehlt unter `## Nicht modelliert` von
  `WrKHG/Entschaedigung.lean`; ebenso § 17 (Entfernung „ohne Ersatzanspruch“).
* `schadenFristEingehalten` gibt mit Nachweis `ja`, obwohl die Frist nicht eingehalten ist; der Name sagt mehr.
* Wien § 23 Abs 2 (Verlustfrist, sechs Monate) hat keine Zeile auf der Fristen-Seite, NÖ und Steiermark schon.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1, 2.1, 3.1 | Befundtext neu |
| 2.2, 2.4, 3.5 | Docstrings und Befund berichtigt |
| 2.3 | „Ab wann“ nennt, dass das Gesetz nicht sagt, wovon Kenntnis |
| 3.2 | Seite „Fristen“: „Die Frist ist versäumt“ |
| 3.3 | NÖ `gerichtsweg` mit Eingabe `rechtzeitig` |
| 3.4 | Lesart und Gegenlesart im Kopf (Wien, Steiermark) |
| 4 | „Ja“ in der Fristantwort gestrichen, Wien § 6 Abs 2/3 und § 17 unter „Nicht modelliert“; die übrigen Punkte bleiben (Namen, zusätzliche Grenztage) |

## Nachtrag (Schlussprüfung)

* **`WrKHG/Entschaedigung.lean`, Geltungsbeginn (Klasse 1, behoben):** Der Kopf sagte, das Gesetz gelte seit dem 1. Jänner 2014 (§ 28) und
  davor sei das frühere Gesetz anzuwenden. § 28 nennt aber den Tag nach der Kundmachung, und das Gesetz ist LGBl. Nr. 60/2003; der 1. Jänner 2014
  ist nur das Inkrafttretensdatum, das das RIS zu §§ 21 bis 23 führt. Der Kopf sagt das jetzt, die Definition heißt `inkrafttretenLautRIS`, und `offen`
  vor diesem Tag bedeutet ‚nicht geprüft‘. Kein Ergebnis hat sich geändert.
* **`StmkKSG/Entschaedigung.lean` (Klasse 4, behoben):** § 14 Abs 2 zählt Entschädigungen zu den Kosten, nicht umgekehrt.
