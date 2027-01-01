# Review vor dem PR: Fristen der Landesdienstleistungsgesetze Burgenland, Salzburg, Steiermark, Tirol

**Urteil: nicht freigeben, bevor F1 bis F3 behoben sind.** Keine verdrehte Ungleichung und keine falsche Rundung (Klasse 1). Klasse 2: drei Funde.

Vorgehen: zuerst die vier Gesetzestexte (Fassung 1. 1. 2027), Fragen und Signaturen, eigene Antworten und Grenztage; danach die Rümpfe. Die
Antworten der Fragen standen im selben Doc-Kommentar wie die Fragen und waren daher vorher sichtbar. Dazu RIS: § 1 und § 3 des Salzburger
Gesetzes in der Fassung vom 1. 1. 2015, eine Rechtsprechungssuche. Zeilen unten mit `#eval` am gebauten Modul nachgerechnet.

Übereinstimmend mit der eigenen Rechnung: 4. 6. 2027 (Burgenland, dritter Werktag 4. 3.), 1. 6. 2027 (Tirol), 30. 3. 2027 nach Karfreitag
(Salzburg), 1. 2. 2027 nach Samstag (Tirol), 8. 3. 2027 vor dem dritten Werktag (Steiermark), keine Maßnahme am 8. 3. 2027. Sieben der acht
Antworten stimmen; Ausnahme Salzburg (F1). Die Fristenhemmung 2020 liegt vor dem Stichtag.

## Klasse 2: sachliche Widersprüche

### F1. Salzburg: Der dritte Werktag ist nicht offen, sondern gilt

`SbgLDLG.dritterWerktag`, `ausserhalb_abs2_offen`, `Fragen.DienstleistungLandesrecht.frage_slbg_beginn`, Kopf von
`SbgLDLG/Dienstleistung.lean` („Befunde“, „Wortlautfragen“).

§ 1 Abs 1: „Dieses Gesetz gilt für landesgesetzlich geregelte Dienstleistungen …“, also samt § 3 Abs 4; § 2 richtet den Ansprechpartner „für
den Anwendungsbereich dieses Gesetzes“ ein. § 1 Abs 2 erweitert:

* Die Fassung vor dem 1. 7. 2017 (`LSB40013008`) bestand nur aus dem heutigen Abs 1, und § 3 Abs 4 enthielt den Werktagssatz schon
  (`LSB40013010`). Abs 2 kam mit LGBl 35/2017 hinzu.
* Materialien, gelesen in der Regierungsvorlage Nr. 269 der Beilagen, Salzburger Landtag, 5. Session der 15. Gesetzgebungsperiode, Art XVIII,
  Zu Z 1: ‚Der sachliche und persönliche Geltungsbereich wird bei den landesgesetzlich reglementierten Berufen gemäß den Vorgaben der
  Richtlinie 2013/55/EU auf die Verfahren und die Informationspflicht des einheitlichen Ansprechpartners ausgedehnt.‘
  (<https://www.salzburg.gv.at/00201lpi/15Gesetzgebungsperiode/5Session/269.pdf>)

Die Antwort „ohne zu sagen, ob er sonst gilt“ ist daher falsch. Der Einwand des ersten Reviews (Fund 1) trifft zu.

**Behebung:** `dritterWerktag` liefert mit Ansprechpartner `.ja`, ohne `.nein`; Parameter `reglementiert` streichen (siehe F2).
`ausserhalb_abs2_offen` durch einen Satz ersetzen, der das `ja` zeigt. Frage: „Ja. Das Gesetz gilt für alle landesgesetzlich geregelten
Dienstleistungen, § 1 Abs 2 erweitert nur.“ Kopf („Befunde“, „Wortlautfragen“), Modultabelle und `site/beitraege/befunde/APneu.md`
(„jedenfalls für reglementierte Berufe“) nachziehen; erzeugte Dateien neu erzeugen.

### F2. Salzburg: Genehmigungsfiktion auch für Personen, die nur § 1 Abs 2 erfasst

`SbgLDLG.entscheidungRechtzeitig`, `SbgLDLG.genehmigungFingiert`, Parameter `reglementiert`.

§ 1 Abs 2 erstreckt nur „die Bestimmungen des 2. Abschnittes sowie die §§ 9 und 12“. § 10 (Fiktion, drei Monate, vier Wochen) und § 17 gehören
nicht dazu. Wer nur nach Abs 2 erfasst ist (abhängig Beschäftigte, Schweizer Staatsangehörige), hat nach diesem Gesetz keine Fiktion.
`reglementiert` meint laut Doc-Kommentar gerade „die dort genannten Personen“; `genehmigungFingiert false true .ja .nein .nein 1.3.2027
1.3.2027 2.6.2027` ergibt `some .ja`.

**Behebung:** mit F1 `reglementiert` streichen und unter „Nicht modelliert“ schreiben: „Vorausgesetzt ist eine Dienstleistung nach § 1 Abs 1.
Für nur nach § 1 Abs 2 Erfasste gelten § 10 und § 17 nicht.“ Alternativ eine Eingabe dafür, die `none` liefert.

### F3. Die Ausnahme von der Verwaltungszusammenarbeit fehlt bei der Wartefrist (alle vier Länder)

`wartefristGewahrt` in allen vier Modulen, `LandesDLG.Fristen.wartefrist`, `frage_stmk_massnahme`.

Bgld § 12, Slbg § 13, Stmk § 13, Tir § 13: „Die Bestimmungen dieses Abschnitts sind nicht anzuwenden, soweit …“ andere Unionsrechtsakte eine
Verwaltungszusammenarbeit vorsehen. Die Wartefrist (Bgld § 16 Abs 3, Slbg § 17 Abs 3, Stmk § 18 Abs 4, Tir § 17 Abs 3) steht in diesem
Abschnitt. Das Modell sagt ein sicheres `nein`, wo das Gesetz die Frist abschaltet. Die Bestimmung ist weder Eingabe noch unter „Nicht
modelliert“ als Annahme genannt.

**Behebung:** Eingabe `andereZusammenarbeit : Wertung` (`ja` ergibt `none`, `offen` macht das Ergebnis `.offen`, wie `vorgesehen` in der
Steiermark), je ein Beispiel; in der Frage „kein anderer Unionsrechtsakt regelt die Zusammenarbeit“ ergänzen; §§ 12 bzw. 13 in Kopf und Stand.

## Klasse 3: überzogene Behauptungen, fehlende Bedingungen

### F4. „Nie vor fünfzehn Kalendertagen“ ohne die Dringlichkeit

Kopf von `LandesDLG/Fristen.lean`, „Befunde“: „unter keiner Lesart des Werktags“ nie gewahrt. `wartefrist_mindestens_15_tage` gilt nur für
`dringend = .nein`; mit `.ja` ist die Wartefrist am Absendungstag gewahrt. **Behebung:** „Ohne Dringlichkeit ist …“.

### F5. Allaussagen aus einem Beispiel

`StmkDLG.nicht_vor_dem_dritten_werktag` („läuft die Frist nie“) prüft zwei Tage eines Datums. Der Burgenland-Befund „Ein Antrag über den
einheitlichen Ansprechpartner lässt der Behörde mehr Zeit“ (`ansprechpartner_verlaengert_bis_zum_dritten_werktag`) ist ein Beispiel und gilt
nicht allgemein (bei später Verbesserung hängt es an einer offenen Lesart oder entfällt). **Behebung:** Steiermark allgemein beweisen
(`einlangen` ab Stichtag, `einlangen ≤ t < werktagNach true einlangen 3` ergibt `some .nein`); im Burgenland „kann … mehr Zeit lassen, zum
Beispiel …“.

### F6. Entfaltete Definitionen als Befund

`verlaengerung_nie_nein` (und `ohne_vorsehung_keine_frist`) folgen unmittelbar aus der Definition; der erste steht als Befund und in der
Modultabelle, nur für `.ja`. **Behebung:** im Docstring als ausgewiesen kennzeichnen, aus „Befunde“ und Modultabelle nehmen.

### F7. Nicht genannte Bedingungen

* Schriftform des Antrags (Bgld § 8 Abs 3, Slbg § 10 Abs 3, Tir § 10 Abs 3): weder Eingabe noch „Nicht modelliert“; `genehmigungFingiert`
  sagt `ja` auch für den mündlichen Antrag. **Behebung:** als Annahme je Modul nennen oder Eingabe.
* `verlaengert`: „einmal“, „angemessen“, begründet und vor Fristablauf mitgeteilt. Genannt ist nur die Dauer. **Behebung:** Doc-Kommentar:
  `ja` heißt wirksam verlängert.
* Bgld § 8 Abs 4 und Slbg § 10 Abs 4 beginnen mit „Wenn in den Verwaltungsvorschriften nicht anderes bestimmt ist“; `begehrenRechtzeitig`
  und `frage_slbg_begehren` nennen den Vorbehalt nicht. **Behebung:** in Docstring, Kopf und Antwort als Annahme nennen.

### F8. Fristenübersicht fehlt

Für die vier Wochen gibt es im Baum weder `site/beitraege/fristen/<Gesetz>.md` noch Übersichtsmodul und Prüfdatei (AGENTS.md, 3c). Die
vorgesehene Zeile stimmt in Dauer und Beginn, nennt aber für Burgenland und Salzburg den Vorbehalt der Verwaltungsvorschriften nicht.
**Behebung:** Beitrag samt Modul und JSON anlegen, mit „soweit die Vorschriften nichts anderes bestimmen“.

## Klasse 4: kleinere Unschärfen

* **F9.** `LandesDLG.Fristen.entscheidung` mit `vorgesehen = .offen`: auch bei einem Bescheid am Antragstag liefert `genehmigungFingiert`
  `.offen`, obwohl feststeht, dass keine Fiktion eintritt. **Behebung:** in `fingiert` die Rechtzeitigkeit vor der offenen Vorsehung auswerten
  (`entscheidung` müsste dafür `r` durchreichen, wenn `r = .ja`).
* **F10.** `LandesDLG.Fristen.fingiert` gibt bei `vorgesehen = .nein` auch vor dem Stichtag und bei Bescheid vor dem Antrag `some .nein`; der
  Kopf sagt „kein Ergebnis“. **Behebung:** Satz im Kopf auf die Fristenrechnung einschränken oder die Tage auch hier prüfen.
* **F11.** Bgld § 16 verweist versetzt (Abs 2 auf ‚Abs. 2‘ statt 1, Abs 3 auf die ‚in Abs. 3 genannte‘ Mitteilung statt 2, Abs 4 auf
  ‚Abs. 2 bis 4‘). Das Modell liest richtig, sagt es aber nicht. **Behebung:** im Kopf von `BgldLDLG/Dienstleistung.lean` vermerken (AGENTS.md,
  8a).

## Prüfblatt und Rechtsprechung

Nachgelesen: Bgld § 9 und Stmk § 11 („no effect“ trifft zu, keine eigene Frist); Bgld § 12 mit den Parallelbestimmungen („no effect“ trifft
**nicht** zu, F3). Wiederholte Abfrage (Lvwg, Suchwort „Landesdienstleistungsgesetz“): 0 Treffer, wie angegeben.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| F1 | Geprüft an § 1 und § 3 Abs 4 in der Fassung vom 1. 1. 2015 und an der Regierungsvorlage 269 BlgLT, Zu Art XVIII, Zu Z 1. `SbgLDLG.dritterWerktag` gibt mit Ansprechpartner `ja`; Satz `ansprechpartner_dritter_werktag`, Frage und Kopf nachgezogen. |
| F2 | Parameter `reglementiert` gestrichen; vorausgesetzt ist § 1 Abs 1, im Kopf unter „Nicht modelliert“. |
| F3 | Eingabe `andereZusammenarbeit` in `wartefrist` und allen vier `wartefristGewahrt` (`ja` ergibt `none`, `offen` ergibt `offen`), Beispiele, Frage, Stand mit §§ 12 bzw. 13. |
| F4 | Befund nennt Dringlichkeit und andere Zusammenarbeit. |
| F5 | `nicht_vor_dem_dritten_werktag` allgemein (als Entfaltung ausgewiesen); Schlüsselsatz der Steiermark ist `stmk_wartefrist_mindestens_15_tage`; Burgenland-Befund „kann, zum Beispiel“. |
| F6 | Beide Sätze als Entfaltung ausgewiesen, aus Befunden und Modultabelle genommen. |
| F7 | Schriftform, wirksame Verlängerung und „nichts anderes bestimmt“ als Annahmen genannt, auch in der Frage. |
| F8 | Beitrag `site/beitraege/fristen/LandesDLG.md` mit Übersichtsmodul und Prüfdatei. |
| F9 | Ein innerhalb von drei Monaten erlassener Bescheid ist auch bei offener Vorsehung rechtzeitig. |
| F10 | Satz im Kopf auf die Fristenrechnung eingeschränkt. |
| F11 | Versetzte Verweise des Bgld § 16 im Kopf vermerkt. |
