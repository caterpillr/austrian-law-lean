# Semantisches Review vom 28. Dezember 2026: K-AGO, Mandat, Ausschüsse, Kontrollausschuss und Fragerecht (vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand und Prüfumfang

`AustrianLawLean/KtnAGO/{Mandate,Ausschuesse,Fragerecht}.lean` und `AustrianLawLean/Fragen/KtnGemeindeorgane.lean`.

* Zuerst Normtexte, Fragen und Signaturen gelesen und eigene Antworten und Grenztage notiert, dann mit den Definitionen verglichen.
  Frühere Reviews nicht gelesen.
* Normtexte aus dem Zwischenspeicher; keine Abfrage im RIS, `tools/zitate.py` nicht ausgeführt, kein Build. Ergebnisse sind aus den
  Definitionen abgeleitet.

**Funde: Klasse 1: keine, Klasse 2: 3, Klasse 3: 4, Klasse 4: 5.**

## Klasse 2: Widerspruch oder zu bestimmt

### 1. Nichtigerklärte Wahl: „nicht rechtzeitig“, wo nichts einzuberufen ist

`KtnAGO/Mandate.lean`, `einberufungRechtzeitig` und `ersteSitzungRechtzeitig` (Zeilen 153 bis 161).

Beleg: § 21 Abs 1 sagt „Von der Einberufung ist auch abzusehen, wenn die Wahl des Gemeinderates für nichtig erklärt wird.“ Die
Funktionen geben dann `.nein` („nicht rechtzeitig“), gleich an welchem Tag. Eine Wahl kann nach einer fristgerecht am zehnten Tag
erfolgten Einberufung aufgehoben werden; das Modell nennt diese Einberufung verspätet. Eine Fristversäumnis ordnet der Text nicht an.

Vorschlag: eigener Ausgang „nicht einzuberufen“, mindestens `.offen`; Docstrings und ein Beispiel anpassen.

### 2. „Ununterbrochen“ fehlt in der Eingabe zum Fernbleiben

`KtnAGO/Mandate.lean`, `Mitglied.ferngeblieben` (Zeile 336), `abwesend`, `zweiMonate`.

Beleg: § 31 Abs 1 lit c verlangt „während eines ununterbrochenen Zeitraumes von zwei Monaten“. Die Eingabe ist „vom ersten bis zum
letzten versäumten Sitzungstag“. Wer am 10. Jänner und am 10. März fehlt und am 10. Februar teilnimmt, liefert genau diese zwei
Daten und erhält `.ja`.

Vorschlag: Feld als „Zeitraum ohne jede Teilnahme, vom ersten bis zum letzten versäumten Sitzungstag“ festlegen und eine Tatsache
`dazwischenTeilgenommen : Bool` ergänzen (dann `.nein`).

### 3. Frage zum Fehlen setzt die Aufforderung stillschweigend voraus

`Fragen/KtnGemeindeorgane.lean`, `frage_ktn_fehlen` (Zeile 24).

Beleg: Die Antwort sagt „Der Grund für einen Mandatsverlust ist zwar gegeben“. Die Frage nennt keine Aufforderung des Bürgermeisters;
`musterFern` hat `aufgefordert := true`. Nach der Lesart des Moduls wäre ohne sie das Ergebnis `.offen`. Außerdem ist der zweite
Teil des Satzes (`mandatEndet false false false false false = false`) nur die Definition bei lauter `false` und hat mit dem Fall
nichts zu tun.

Vorschlag: In die Frage „nachdem der Bürgermeister ihn schriftlich unter Hinweis auf die Folgen zum Erscheinen aufgefordert hat“
aufnehmen; Antwort mit „nach dem Modell“ und dem Verweis auf den Antrag an den Verfassungsgerichtshof belassen.

## Klasse 3: Überzogen oder Voraussetzung fehlt

### 4. Obmann des Kontrollausschusses: allgemeine Frage, Beweis nur am Beispiel

`Fragen/KtnGemeindeorgane.lean`, `frage_ktn_obmann_kontrolle` (Zeile 46).

Beleg: Gefragt ist allgemein („wenn noch eine zweite Partei im Gemeinderat sitzt“). Antwort und Satz stützen das Nein auf ein
Beispiel mit drei Parteien und eine nicht vertretene Partei mit zwei Mandaten. Der Grund ist § 26 Abs 3: die Bürgermeisterpartei hat
„in keinem Fall“ Anspruch. Der passende Allsatz `nie_buergermeisterpartei` ist bewiesen und wird nicht benutzt.

Vorschlag: Frage mit `nie_buergermeisterpartei` beweisen (`2 ≤ ps.length`), Antwort mit Abs 3 begründen.

### 5. „Verlangen zulässig“ und „aufrufbar“ aus Teilbedingungen

`KtnAGO/Fragerecht.lean`, `verlangenZulaessig` (Zeile 287), `aufrufbar` (Zeile 267), `weitereFrageAufrufbar` (Zeile 241).

Beleg: § 49 Abs 5 setzt voraus, dass die Anfrage „nicht innerhalb von vier Wochen nach ihrem Einlangen“ in einer Fragestunde
beantwortet werden kann. `verlangenZulaessig` kennt kein Datum: schon am Tag nach dem Einlangen ist es `true`, sobald die Frage
nicht aufgerufen wurde. `nichtAufgerufen` schließt auch den Fall der Abwesenheit des Fragestellers ein, für den Abs 6 gilt.
`aufrufbar` gibt `.ja`, auch wenn der Fragesteller fehlt (§ 49 Abs 2) oder die 60 Minuten um sind; nur der Docstring sagt das.

Vorschlag: Einlangen und Prüftag als Eingaben (vier Wochen), Docstring zu Abs 6 abgrenzen. `aufrufbar` und `weitereFrageAufrufbar`
nach dem benennen, was sie prüfen (etwa `zustellungReicht`, `redezeitOffen`), oder die übrigen Voraussetzungen als Eingaben führen.
Ebenso nennen `veraenderungZulaessig` („nur dann, wenn“), `ersteSitzungZulaessig` („erst nach“) und `fristSetzbar` („kann“) nur eine
notwendige Bedingung; die Docstrings sollten das sagen.

### 6. Sitzungsgeld des Obmannes ohne Vorbehalt des Bezuges

`Fragen/KtnGemeindeorgane.lean`, `frage_ktn_sitzungsgeld_obmann` (Zeile 60).

Beleg: „Der Obmann bekommt das Doppelte“. Nach § 29 Abs 2 bekommt er gar keines, wenn er Anspruch auf einen Bezug nach Abs 4 bis 6
oder als Bürgermeister hat. Der Satz setzt `bezugsberechtigt = false`, die Frage („Gemeinderat“) und die Antwort sagen das nicht.

Vorschlag: „Haben Sie keinen Anspruch auf einen Bezug, bekommen Sie das Doppelte, nicht das Vierfache.“

### 7. Stammbeträge 2017 als Rahmen am Stichtag 2026

`KtnAGO/Fragerecht.lean`, `stammRahmen`, `imRahmen` (Zeilen 107 bis 112) und Beispiele.

Beleg: § 29 Abs 14 lässt die Beträge anpassen und kundmachen; die Kundmachungen sind laut Kopf nicht nachgezogen. Die Beispiele
werten die Stammbeträge zum 1. Jänner 2026 aus (`imRahmen … 17001 = some false`). Liegt die angepasste Obergrenze höher, ist das ein
falsches Nein. Die Eingabe und der Kopfhinweis mildern das.

Vorschlag: Beispiele ausdrücklich als „gegen den Stammbetrag“ kennzeichnen oder `imRahmen (stammRahmen …)` oberhalb des
Stammhöchstbetrags auf `offen` stellen; die Verordnung im Landesgesetzblatt bei offenem RIS-Fenster nachziehen.

## Klasse 4: Kleinere Unschärfen

8. `KtnAGO/Ausschuesse.lean`, Kopf „Geltungsbeginn“ (Zeile 50): LGBl. Nr. 104/2022 wird mit „Art. II Abs 2“ angeführt. In den
   Übergangsbestimmungen steht es unter „Artikel IV (LGBl Nr 104/2022)“, Abs 2 (Art. I Z 14 bis 18). Vorschlag: „Art. IV Abs 2“.
9. `KtnAGO/Ausschuesse.lean`, `nach_erweiterung_vertreten` (Zeile 125): „in einem anderen Ausschuss als dem Kontrollausschuss
   vertreten“ liest sich wie „irgendwo sonst“. Gemeint und bewiesen ist: im betrachteten Ausschuss, wenn er nicht der
   Kontrollausschuss ist.
10. `KtnAGO/Fragerecht.lean`: `ersatz_einmal` entfaltet nur `sitzungsgelderJeSitz` und steht als einziger Schlüsselsatz in der
    Zeile `Modultabelle` (Zeile 81), ohne „ausgewiesen“. Ebenso ohne Kennzeichnung: `religioes_unerheblich`,
    `parteiaustritt_unerheblich`, `bedingung_unwirksam` in `Mandate.lean`. Vorschlag: kennzeichnen und in der Modultabelle einen
    Satz mit Gehalt nennen (etwa keinen, bis es einen gibt). `zusatzfragen` ist eine Identität und ist bereits ausgewiesen.
11. `KtnAGO/Fragerecht.lean`: `ruht` und `ueberZweiMonate` rechnen mit Daten ohne Geltungsbeginn, obwohl der Kopf für Funktionen mit
    Ereignistag `none` vor Beginn der Fassung zusagt (`ruht ⟨2000,1,1⟩ ⟨2001,1,1⟩ false = .ja`). Vorschlag: `seit beginn29` oder
    die Zusage einschränken.
12. Befundzeile zu § 26 Abs 5a (Übergabe): Sie nennt weder die zwei Mandate und den Vorstandsanspruch der zunächst berechtigten
    Partei noch die im Kopf geführte Gegenlesart (das Recht bleibt bei der Partei nach Abs 5). Vorschlag: „Nach der Lesart des
    Modells …“.

## Prüfblatt: drei als wirkungslos geführte Stellen nachgelesen

* § 27: nicht wirkungslos. Abs 3 (Aufforderung mit Hinweis auf § 31 Abs 1 lit c) ist im Modell (`aufgefordert`) und zitiert; die
  Tabelle des Prüfblatts ist insoweit überholt. Abs 2 und 5 ohne Zahl oder Frist.
* § 105: Mitteilungspflichten „unverzüglich“, keine Zahl; keine Wirkung auf das Paket.
* §§ 106 und 107: Parteistellung, zuständiges Organ (§ 106 Abs 2) und Anhörung; keine Wirkung auf das Paket.
* § 28 lag nicht vor und ist nicht nachgeprüft.

## Nicht nachprüfbare Entscheidungen

* VwGH Ro 2022/07/0006: Gespeichert ist nur der Rechtssatz `J01`; er enthält § 21 Abs 7 nicht. Die zitierte Fundstelle `J03` mit den
  Worten ‚iSd § 21 Abs. 7 Krnt Allg GdO 1998‘ ist nicht nachgeprüft.
* VwGH Ra 2018/05/0218 (`…L02`, zu § 34 und § 50): nicht gespeichert, nicht nachgeprüft.
* LVwG Kärnten KLVwG-712/10/2021: nicht gespeichert, nicht nachgeprüft.
* Die Aussagen über Trefferzahlen der Abfragen: nicht nachgeprüft.

## Eigene Antworten und Grenztage im Vergleich

Die neun Fragen: Die Ergebnisse stimmen mit den eigenen Antworten überein; Einwände bei Funden 3, 4 und 6. Grenztage nach der Wahl am
28. Februar 2027 (vier Wochen 28. März, offen bis 30. März; sechs Wochen 11. April), Sperre nach Zustellung am 1. März (frei ab
9. März), zwei Monate ab 15. Jänner, § 41a ab 11. Mai 2026, § 43 am 11. Mai 2026 offen, § 29 Abs 11 (16. März; 16. Juli offen; ab
16. September ja) und § 26 (letzter Tag 28. Februar 2027) stimmen überein.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: nach Nichtigerklärung geben beide Funktionen `offen`; Beispiel ergänzt. |
| 2 | Behoben: Eingabe `dazwischenTeilgenommen`, dann `nein` für diesen Zeitraum; Beispiel ergänzt. |
| 3 | Behoben: Die Frage nennt die Aufforderung; der zweite Teil ist als Folge der Definition gekennzeichnet. |
| 4 | Behoben: Die Frage ist mit `nie_buergermeisterpartei` allgemein bewiesen und mit § 26 Abs 3 begründet. |
| 5 | Behoben: `verlangenZulaessig` mit Einlangen, Prüftag und Abwesenheit (Abs 6); `zustellungReicht` und `redezeitOffen` nach dem Geprüften benannt; die notwendigen Bedingungen stehen in den Docstrings. |
| 6 | Behoben: Die Antwort nennt den Vorbehalt des Bezuges. |
| 7 | Beantwortet: Der Rahmen bleibt Eingabe; Docstrings sagen, dass die Beispiele gegen den Stammbetrag rechnen. |
| 8 | Behoben: Art. IV Abs 2. |
| 9 | Behoben: Docstring neu gefasst. |
| 10 | Behoben: Sätze als ausgewiesen gekennzeichnet; die Modultabelle nennt sie nicht mehr. |
| 11 | Behoben: `ruht` gibt vor Beginn der Fassung `none`; `ueberZweiMonate` ist als Hilfsrechnung bezeichnet. |
| 12 | Behoben in der Befundzeile (Annahmen und Gegenlesart). |
| Prüfblatt | § 27 getrennt geführt. |

Offen: VwGH Ro 2022/07/0006 (`J03`), Ra 2018/05/0218 und LVwG Kärnten KLVwG-712/10/2021 sind nicht gespeichert.
