# Semantische Prüfung: MTD-Gesetz 2024, Kompetenzbereiche, Anordnung, Notfall, Tätigkeitsvorbehalt (28. 12. 2026)

Gegenstand: `MTDG/Kompetenzen.lean`, `MTDG/Anordnung.lean`, `MTDG/Notfall.lean`, `MTDG/Vorbehalt.lean`, `Fragen/MtdKompetenzen.lean`
sowie die Änderungen an `MTDG/Ausuebung.lean`, `MTDG/Berechtigung.lean` und `MTDG/Pflichten.lean`.

Vorgehen: Zuerst wurden die §§ 2 bis 26, 32, 33, 43, 57, 59 und 60 (gespeicherter Gesamttext) gelesen und die Fragen und Randtage ohne
Modell beantwortet, danach wurde mit dem Code verglichen. Nichts wurde neu vom RIS geholt, nichts gebaut.

**Ergebnis:** Keine verdrehte Ungleichung. Die Antworten der zehn Fragen und die Randtage (31. 8./1. 9. 2024, 31. 8./1. 9. 2025,
31. 12. 2029/1. 1. 2030) stimmen mit der eigenen Lösung überein, mit dem Vorbehalt bei der Schiene (Fund 6). Ein Fund der Klasse 2, sechs
der Klasse 3, mehrere der Klasse 4.

## Klasse 2: sachlicher Widerspruch

### 1. Genannte Maßnahmen gelten auch dann als erlaubt, wenn keine Lebensrettung vorliegt

`MTDG/Notfall.lean`, `sofortmassnahmeErlaubt` (Zeile 88), Satz `genannt_ohne_arzt_ja` (Zeile 104).

§ 26 Abs 1 Z 2 erlaubt „lebensrettende Sofortmaßnahmen“ bei Notfällen. Abs 2 zählt Beispiele solcher Maßnahmen auf. Das Modell fragt
bei den genannten Maßnahmen weder nach einem Notfall noch liest es `lebensrettend`: `sofortmassnahmeErlaubt ⟨2026, 12, 28⟩ .sauerstoff
false .nein` ergibt `some .ja`. Eine Sauerstoffgabe ohne jede Lebensgefahr wäre damit eigenverantwortlich erlaubt. Der Satz
`genannt_ohne_arzt_ja` schreibt das sogar für `l = .nein` fest.

Vorschlag: eine Eingabe `notfall` (Tatsache oder Wertung), die auch bei genannten Maßnahmen zählt, oder `lebensrettend = .nein` immer
zu `nein` führen und nur `.offen` bei genannten Maßnahmen zu `ja` heben. Satz und Beispiele anpassen.

## Klasse 3: überzogene Behauptungen, fehlende Voraussetzungen

### 2. `zahnarzt_nur_weiterverordnung` beweist den behaupteten Teil nicht

`MTDG/Anordnung.lean`, `weiterverordnen` (Zeile 164), `zahnarzt_nur_weiterverordnung` (Zeile 181), Absatz „Wortlautfragen“ im Kopf
(Zeile 43), Modultabelle.

`weiterverordnen` kennt weder Beruf noch Anordner, nur `angeordnet : Bool`. Die dritte Konjunktion
`weiterverordnen ⟨2026, 12, 28⟩ true .ja = some .ja` sagt nichts über Zahnärztinnen, Ergotherapie oder Orthoptik. Der Docstring („eine
Verordnung kann die Weiterverordnung nach ihr erlauben“) und der Satz im Kopf („lässt die zahnärztliche Anordnung dort nur für die
Weiterverordnung zählen“) stehen damit nicht im Code.

Vorschlag: `weiterverordnen` mit `(anordner : Option Anordner)` (Z 1 nennt bei allen sieben Berufen beide) und den Satz als
`∀ b` formulieren, oder Satz und Kopf auf die ersten zwei Konjunktionen zurücknehmen.

### 3. `vorbehalten` und `vorbehalt_gdw` lassen § 2 Abs 4 weg

`MTDG/Vorbehalt.lean`, `vorbehalten` (Zeile 70), `vorbehalt_gdw` (Zeile 81), Modultabelle (Zeile 50).

Das Modell sagt „vorbehalten“ genau dann, wenn Humanmedizin und kein Gesetz des Abs 3. Nach § 2 Abs 4 werden aber auch die Tätigkeiten
nach ÄrzteG, GuKG, ZÄG, MABG, SanG und so weiter und die gewerberechtlichen Tätigkeiten nicht berührt. Eine Tätigkeit, die ein Arzt oder
ein Gewerbetreibender ausüben darf, ist nicht den nach dem MTDG Berechtigten allein vorbehalten. Der Docstring von `vorbehalt_gdw`
(„genau in der Humanmedizin außerhalb der Gesetze des Abs 3“) und die Modultabelle („§ 2 Abs 2 bis 4“) sagen mehr als das Modell.

Vorschlag: Docstrings auf „Abs 2 und 3, unbeschadet Abs 4“ einschränken und die Modultabelle auf „Abs 2 und 3“ ändern, oder eine
Eingabe `unberuehrtNachAbs4` ergänzen.

### 4. § 3 Abs 3 ohne Staatsangehörigkeit

`MTDG/Vorbehalt.lean`, `Ausbildungsbezeichnung`, `ausbildungsbezeichnungNachAbs3` (Zeile 103).

Abs 3 berechtigt „Staatsangehörige eines EWR-Vertragsstaates oder der Schweizerischen Eidgenossenschaft“. Diese Voraussetzung fehlt:
Eine drittstaatsangehörige Person mit Anerkennung nach § 44 erhält `true`. Vorschlag: Feld `ewrOderSchweizStaatsangehoerig` und ein
Gegenbeispiel.

### 5. `anordnungGenuegt` kennt die §§ 25 und 26 nicht

`MTDG/Anordnung.lean`, `anordnungGenuegt` (Zeile 118), `ohne_anordnung_nein`.

§ 25 gibt allgemeine Kompetenzen „über die jeweiligen Berufsbilder und Kompetenzbereiche hinaus“ (etwa Gutachten, Forschung, Beratung),
§ 26 die eigenverantwortlichen Sofortmaßnahmen. Für beide verlangt das Gesetz keine Anordnung. Die Funktion nimmt eine unbestimmte
„Tätigkeit“ und antwortet ohne Anordnung außerhalb der Prävention `nein`. Der Docstring nennt nur die Verordnung nach §§ 6 ff als
Ausnahme. Vorschlag: im Docstring auf Tätigkeiten im Kompetenzbereich (§§ 4 bis 24) beschränken, §§ 25 und 26 als nicht erfasst nennen
(auch in `## Nicht modelliert`).

### 6. Schiene: „Ja“ ohne den Vorbehalt der Anordnung

`Fragen/MtdKompetenzen.lean`, `frage_schiene` (Zeile 72).

Gefragt ist „Darf …?“, die Antwort ist „Ja“, bewiesen ist aber nur `imKompetenzbereich`. Nach § 11 Abs 1 braucht die Ergotherapeutin
außerhalb der Prävention eine ärztliche Anordnung, und § 10 Abs 2 Z 5 bindet die Herstellung an den ergotherapeutischen Prozess und
dessen Ziele. Vorschlag: „Ja, was den Kompetenzbereich betrifft; ob eine Anordnung nötig ist, richtet sich nach § 11.“

### 7. Die Lesart zur zahnärztlichen Anordnung ist fest verdrahtet, ohne an der Funktion benannt zu sein

`MTDG/Anordnung.lean`, `anordnerPasst` (Zeile 110), `anordnungGenuegt`.

`.zahnarzt` ergibt bei Ergotherapie und Orthoptik hart `nein`. Die Lesart ist naheliegend: §§ 11 und 17 sagen nur „ärztlicher“, und bei
§§ 12 und 18 wird auch die Zahnärztekammer nicht angehört. §§ 12 und 18 Z 1 nennen aber für dieselben Berufe „ärztlicher oder
zahnärztlicher Anordnung“. AGENTS.md (offene Lesarten) verlangt dann, dass der Docstring die Lesart als Lesart nennt und ein Satz den
Unterschied zur Gegenlesart zeigt. „Lesart“ steht nur im Kopf und in der Frage. Vorschlag: Docstrings beider Funktionen ergänzen,
Gegenlesart als Satz (`wortlaut ≠ gegenlesart`) führen oder `.offen` geben; im Kopf „Materialien nicht gelesen“ vermerken.

## Klasse 4: kleinere Unschärfen

8. `MTDG/Vorbehalt.lean`, `## Annahmen` und Tag `p2/abs4` (Zeilen 34 und 39): Die Eingabe `andereBerechtigung` in
   `MTDG.Ausuebung.uebertretungZ1` gibt es nicht. Die Eingabe heißt `berechtigtFuerTaetigkeit`.
9. `MTDG/Kompetenzen.lean`, Befund und `verordnenOrthoptikNachWortlaut` (Zeilen 44 bis 46, 217): „§ 16 Abs. 4 Z 4“ steht in § 60 ohne
   das eingefügte „§“ (dort „§§ 4 Abs. 2 Z 4, …, 16 Abs. 4 Z 4, …“). Als Zitat „16 Abs. 4 Z 4“ schreiben. Die Sache selbst stimmt:
   § 16 (`NOR40264075`) hat nur Abs 1 und 2, und die Anmerkung der Fassung vom 1. 9. 2024 steht bei § 16.
10. Derselbe Befund ist ein mutmaßlicher Fehler im geltenden Text. AGENTS.md 8a verlangt dafür eine Seite `site/fehler/…` samt Issue.
    Beides fehlt. Ein Issue darf die Flotte nicht anlegen, der Punkt gehört also mindestens in die PR-Beschreibung.
11. `verweis_orthoptik_ohne_folge` (Zeile 224): Die erste Konjunktion setzt `erfasst = .nein` selbst ein und folgt dann aus der
    Definition. Im Docstring als ausgewiesen kennzeichnen. Ebenso entfalten `ohne_anordnung_nur_praevention`,
    `hilfsmittel_herstellen_nur_ergotherapie_genannt`, `nur_humanmedizin`, `vorbehalt_gdw` und `arzt_verfuegbar_nichts_aus_26` nur
    Definitionen und stehen als Schlüsselsätze in den Modultabellen.
12. Zitatform: „nicht genannt“, „hier nicht genannt“ und die Suchworte („MTD-Gesetz §2“, „MTD-Gesetz Anordnung“) stehen in „…“, sind
    aber kein Normtext. Sie gehören in ‚…‘ (Köpfe von `Kompetenzen.lean` und `Notfall.lean`, Docstrings von `genannt` und
    `aufsichtGenannt`).
13. Veraltete oder widersprüchliche Tags: `MTDG/Ausuebung.lean` führt `p28/abs1` und `p60/abs2` weiter als `@nicht-modelliert` und sagt
    im selben Satz, wo sie modelliert sind (`p60/abs2` hat in `Kompetenzen.lean` zugleich ein `@key`). `MTDG/Pflichten.lean` nennt
    „§ 41 bis § 43“ als nicht modelliert, § 43 Abs 1 steht jetzt in `Kompetenzen.lean`. `Kompetenzen.lean` nennt § 43 Abs 2 doppelt.
14. `MTDG/Anordnung.lean`, Kopf: Bei den Dokumentnummern fehlen §§ 9, 15, 21 und 24, obwohl `weiterverordnen` und
    `verordnenOhneAnordnung` Tags auf sie tragen.
15. `frage_zahnarzt_ergotherapie`: Der letzte Satz der Antwort („Außerhalb der Prävention und abgesehen von Verordnungen nach § 12.“)
    ist ein Bruchstück. Gemeint ist wohl: „Das gilt außerhalb der Prävention; Verordnungen nach § 12 bleiben unberührt.“
16. `weiterdelegieren` (Zeile 216) gibt `ja`, ohne dass geprüft ist, ob die Tätigkeit zum Tätigkeitsbereich der Assistenz nach dem MABG
    gehört. `## Nicht modelliert` nennt nur die Voraussetzungen der Aufsicht. Als Annahme ergänzen.

## Gate (vor dem Commit nötig, offline geprüft)

* `AustrianLawLean.lean` importiert die vier Module und die Fragendatei nicht, und `site/module.md` ist nicht neu erzeugt
  (`tools/module_erzeugen.py --pruefen` schlägt fehl). `lake build AustrianLawLean` prüft die neuen Dateien so nicht. Einzeln gebaut
  sind die Module laut vorhandenen `.olean`-Dateien; für die Fragendatei wurde das nicht geprüft.
* `stand/MTDG-20012653.json` hat für die neuen Dokumentnummern keine Einträge (`tools/stellen.py` warnt, die Stellen werden so lange
  nicht geprüft). `tools/integrieren.py --eintraege …` ausführen, danach `tools/stellen.py` erneut.
* `verify/zitate_gate.py` meldet zu den MTDG-Dateien nichts (Meldungen zu anderen Gesetzen wurden nicht untersucht).

## Geprüft ohne Fund

* Zitate der Modulköpfe gegen den Gesamttext: wortgleich, außer den in Fund 9 und 12 genannten.
* Rechtssätze gegen die gespeicherten Seiten: RS0106558, RW0000477, RW0000478 und der Beisatz T7 zu RS0118088 stimmen im Wortlaut;
  Gericht und Fassung (MTD-Gesetz 1992) sind genannt.
* § 32 Abs 3 Z 1 und Z 2: als Lesart mit Voreinstellung `.offen` ausgewiesen. Näher liegt, dass jede Ziffer für sich genügt
  (Aufzählung von Fällen nach „insbesondere“); das Modell lässt das als Eingabe zu.
* § 57 Abs 1 Z 4 nennt § 32, nicht §§ 26 und 33 (`nur_32_strafbar`). § 33 Abs 2 („informieren oder weiterverweisen“, nur
  Sekundärprävention) und § 59 Abs 6 stimmen.
* Nicht genannte Kompetenzen geben `.offen`, nie `.nein`. Die generelle Überweisung gibt `.offen`.

## Prüfblatt: Stichproben

* Abschnitte ohne Wirkung: § 41, §§ 54 bis 56 und § 58 wurden gelesen. § 58 und § 54 sind zu Recht ohne Ergebnis. § 56 Abs 2 legt für
  Verweise auf das MTD-Gesetz 1992 die Fassung BGBl. I Nr. 82/2022 fest (berührt § 3 Abs 4 und § 59 Abs 6, ändert keine Funktion).
  **§ 41 ist nicht ganz ohne Ergebnis:** Abs 3 schließt die Rechte nach Art 13, 14, 18 und 21 DSGVO aus. Das Prüfblatt sollte das als
  nicht modellierte Regel führen statt als „kein Ergebnis“ (Klasse 4, außerhalb dieses Pakets).
* Judikaturabfrage wiederholt aus der gespeicherten Liste (Justiz, Norm ‚MTD-Gesetz §2‘): 5 Treffer, RS0106558, RS0118088, RW0000478,
  RW0000477, RS0106557, wie im Prüfblatt.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | Eingabe `notfall` in `sofortmassnahmeErlaubt`; ohne Notfall `nein` (`ohne_notfall_nichts_aus_26`), die Zählung genannter Maßnahmen als lebensrettend im Notfall ist als Lesart genannt. |
| 2 | `weiterverordnen` nimmt den Anordner; `weiterverordnen_zahnarzt_wie_arzt` und `zahnarzt_nur_weiterverordnung` zeigen die Aussage. |
| 3 | `vorbehalten` nennt nur noch Abs 2 und 3; die Modultabelle ebenso. |
| 4 | Feld `ewrOderSchweizStaatsangehoerig` mit Gegenbeispiel. |
| 5 | Docstring und Annahmen beschränken die Anordnungsregeln auf §§ 4 bis 24. |
| 6 | Antwort von `frage_schiene` auf den Kompetenzbereich beschränkt, Anordnung genannt. |
| 7 | Lesart im Docstring genannt, `zahnarzt_lesarten` zeigt den Unterschied; Materialien nicht gelesen. |
| 8 | Name der Eingabe berichtigt (`berechtigtFuerTaetigkeit`). |
| 9 | Zitat nur noch als ‚16 Abs. 4 Z 4‘. |
| 10 | Keine Seite unter `site/fehler/`: sie braucht ein Issue. Der Befund steht im Kopf von `MTDG/Kompetenzen.lean` und in der Beschreibung des PR. |
| 11 | Sätze, die eine Definition entfalten, als ausgewiesen gekennzeichnet. |
| 12 | Suchworte in ‚…‘. |
| 13 | Veraltete Vermerke in `MTDG/Ausuebung.lean`, `MTDG/Pflichten.lean` und `MTDG/Kompetenzen.lean` berichtigt. |
| 14 | Dokumentnummern ergänzt. |
| 15 | Satz umformuliert. |
| 16 | Annahme ergänzt. |
| Prüfblatt | § 41 Abs 3 schließt Rechte nach der DSGVO aus; nicht modelliert, für kein Ergebnis dieser Module erheblich. |
| Gate | Importe, Modultabelle und Stand im Integrationscommit. |
