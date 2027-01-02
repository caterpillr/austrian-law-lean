# Zweites Review: Ehrungen-2 (Stmk. Hybridsaatgut, NÖ Rettungsmedaille, Wiener Symbole)

Keine Rechtsauskunft.

**Gegenstand:** `StmkHybridsaatgutG/Vermehrung.lean`, `NOeRettungsmedaille/Verleihung.lean`, `WrSymbole/Wappen.lean`, `Fragen/Ehrungen2.lean`.

**Vorgehen:** Zuerst nur Gesetzestexte (Fassung 2. 1. 2027) und die Fragesätze gelesen und eigene Antworten samt Grenztagen notiert, dann das Modell verglichen. Zusätzlich über das RIS: Stmk §§ 3 und 4 in der Fassung vom 26. 1. 2026 und eine Rechtssatzabfrage („Saatgut Schutzstreifen“, VfGH: kein Treffer). Nicht gebaut.

**Klassen:** 1 verdrehte Ungleichung oder Rundung, 2 direkter Widerspruch zum Text, 3 überzogene Behauptung, 4 kleinere Unschärfe.

## Funde

Klasse 1: keine.

### Klasse 2

**F1. `Fragen/Ehrungen2.lean`, `frage_eh2_stmk_strafe` (Docstring): „kann“ statt Pflicht, Bedingung fehlt.**
Antwort: „Die Bezirksverwaltungsbehörde kann außerdem mit Bescheid die Aussaat untersagen oder die Entfernung auftragen“.
§ 4: „Wird kein Übereinkommen nach § 3 abgeschlossen, hat die Kammer die Bezirksverwaltungsbehörde … in Kenntnis zu setzen. Die Bezirksverwaltungsbehörde hat mit Bescheid die Aussaat von sortenfremdem Saatgut zu untersagen und/oder die Entfernung … aufzutragen.“
Die Behörde hat kein Ermessen, ob sie tätig wird, und der Bescheid setzt voraus, dass kein Übereinkommen zustande kam.
Vorschlag: „Kommt kein Übereinkommen nach § 3 zustande, hat die Bezirksverwaltungsbehörde mit Bescheid die Aussaat zu untersagen und/oder die Entfernung bis zum Entfernungszeitpunkt aufzutragen; …“

### Klasse 3

**F2. `Fragen/Ehrungen2.lean`, `frage_eh2_stmk_strafe` (Docstring): Haftung und Einschränkung.**
Antwort: „Wer einen Schaden an den Feldbeständen verursacht, haftet dafür im Zivilrechtsweg (§ 8 Abs 2).“
§ 8 Abs 2: „Der Ersatz des verursachten Schadens an den Feldbeständen eines anerkannten Saatgutanbaugebietes ist im Zivilrechtsweg geltend zu machen.“
„Anerkannt“ fehlt, und der Satz nennt den Rechtsweg, keine eigene Haftungsvoraussetzung.
Vorschlag: „Ersatz eines verursachten Schadens an den Feldbeständen eines anerkannten Saatgutanbaugebietes ist im Zivilrechtsweg geltend zu machen.“

**F3. `StmkHybridsaatgutG/Vermehrung.lean`, `alt_keine_entfernungspflicht` und Befund im Kopf.**
Name und Befund sprechen von der Entfernungspflicht. Bewiesen ist nur `strafobergrenzeCent d .nichtEntfernt w = none`, also dass dafür keine Strafgrenze ausgegeben wird. In der Sache trägt die frühere Fassung (§§ 2, 4, 8) keine solche Pflicht; der Satz beweist das aber nicht.
Vorschlag: Satz in `alt_keine_strafe_nichtEntfernen` umbenennen; im Befund „keine Strafe für das Nichtentfernen“.

### Klasse 4

**F4. `StmkHybridsaatgutG/Vermehrung.lean`, `entfernungsfrist`, `entfernungRechtzeitig`: kein einziges Beispiel und kein Satz.** Die Tage aus § 2 Abs 1 sind damit ungesichert.
Vorschlag, je mit `.keine 2027 (Fristende.argKalender .offen)`: Mais 1. 6. `ja`, 2. 6. `nein`; Raps 15. 3. `ja`, 16. 3. `nein`; Roggen 1. 4. `ja`, 2. 4. `nein`; dazu `jahr` 2025 `offen`.

**F5. `NOeRettungsmedaille/Verleihung.lean`, Kopf „Nicht modelliert“ gegen `verleihungMoeglich`.** § 5 Abs 1 steht unter „Nicht modelliert“ und trägt zugleich `@key …/p5@LNO40000164/abs1`. Der Halbsatz „Abs 1 trägt den Tatbestand der Wertung `grosseGefahr` nicht“ ist unverständlich. Das erste Review (Nr. 11) ist hier nicht ganz erledigt.
Vorschlag: `@key` für Abs 1 durch `@nicht-modelliert …: Zuständigkeit` ersetzen und den Halbsatz streichen.

**F6. `NOeRettungsmedaille/Verleihung.lean`, `verleihungMoeglich`, `ausschlussMoeglich`: Namen sagen nicht, was `ja` bedeutet.** `ausschlussMoeglich true = .offen`, obwohl nach § 4 ein Ausschluss dann sicher möglich ist („können“); offen ist, ob ausgeschlossen wird. Ebenso ist bei `verleihungMoeglich` offen, ob verliehen wird.
Vorschlag: `ausgeschlossen` und `verleiht`, Befunde und Modultabelle nachziehen.

**F7. `NOeRettungsmedaille/Verleihung.lean`, `spange`: Grenze nicht beidseitig.** Beispiele nur für 1 und 3.
Vorschlag: `example : spange 2 = some 2 := by decide`.

**F8. `WrSymbole/Wappen.lean`, `eignung_offen_bleibt`: Prosa weiter als der Satz.** Der Docstring sagt allgemein, bei Flagge und rotem Schild bleibe der Verstoß offen; bewiesen ist Flagge nur ohne, rotes Wappen nur mit Organ.
Vorschlag: `∀ o : Bool` für beide Verwendungen.

**F9. `Fragen/Ehrungen2.lean`, `frage_eh2_stmk_alt`: Nebenstrafe und Einschränkung fehlen.** § 8 Abs 1 alt: Anbau im Schutzstreifen „eines anerkannten Anbaugebietes“, Geldstrafe bis 220 Euro, „im Falle der Uneinbringlichkeit mit Arreststrafen bis zu 2 Wochen“.
Vorschlag: beides in der Antwort nennen.

## Geprüft ohne Befund

* Stmk: Mindestausmaße, Meldefristen, Streifenbreiten und Strafgrenzen stimmen; „überschreiten“ als echt größer. Der 1. 2. 2026 war ein Sonntag; die Verschiebung ist als Parameter und Annahme ausgewiesen.
* NÖ: § 9 (1. 1. 1953 nein, 2. 1. 1953 offen), § 3 Abs 1, § 4 als Ermessen. Wien: Adler und Siegel nur Organe, § 5 nur rotes Schild und Flagge, Schlussteil für alle Ziffern, 3 500 Euro.
* `verwandt.py`: NÖ 20000014 und 20000025 (Verdienst-Ehrenzeichen) und Wien 20000743 ändern kein Ergebnis; zur Steiermark nichts. `gazette.py`: keine neuere Kundmachung unter den Titelwörtern seit 2. 11. 2026.
* Abschnitte „nicht modelliert“ (Stmk § 1 Abs 1 und 3, §§ 3 und 4, § 6 Abs 3): keine Wirkung auf die gerechneten Ergebnisse; zu § 4 siehe F1.

## Erledigung

| Fund | Was geschah |
|---|---|
| F1: Bescheid nach § 4 | Antwort nennt die Voraussetzung (kein Übereinkommen nach § 3) und die Pflicht. |
| F2: Schadenersatz | Wortlaut des § 8 Abs 2 übernommen. |
| F3: Satzname | `alt_keine_strafe_nichtEntfernen`, Befund entsprechend eingeschränkt. |
| F4: Entfernungsfrist | Beispiele zu den drei Fristen und zu `entfernungRechtzeitig` (letzter Tag, Tag danach, Jahr 2025). |
| F5: § 5 Abs 1 | `@nicht-modelliert` mit Grund, Halbsatz gestrichen. |
| F6: Namen | `verleiht` und `ausgeschlossen`. |
| F7: Spange | Beispiel `spange 2`. |
| F8: Eignung offen | Satz für jedes `organ`. |
| F9: alte Fassung | „anerkannten Anbaugebietes“ und Arrest bei Uneinbringlichkeit in der Antwort. |
