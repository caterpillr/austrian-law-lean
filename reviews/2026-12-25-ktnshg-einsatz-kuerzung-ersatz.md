# Review: K-SHG 2021, Einsatz, Arbeitskraft, Kürzung, Zuschläge, Verfahren, Ersatz (25. 12. 2026)

Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst wurde nur der Gesetzestext (samt den Fassungen
zum 1. 6. 2021 und 1. 6. 2024) und die Liste der Fragen ohne Antworten gelesen und jede Frage selbst beantwortet, danach
das Modell. Keine Rechtsauskunft. Siehe README.

Klassen: 1 = das Modell gibt ein falsches Rechtsergebnis; 2 = überzogene Behauptung oder nicht gekennzeichnete Lesart;
3 = kleinere sachliche Lücke; 4 = Prosa.

## Befunde

### 1. Klasse 1: Deckelung bei drei Erwachsenen mit falschen Ausgangsbeträgen

`Fragen.SozialhilfeKaernten.frage_deckel_mit_schutz`, `KtnSHG.Zuschlaege.schutz_zwei_lesarten`.
Die Frage lautet „Wir sind zu dritt erwachsen“, die Antwort rechnet mit je 700 Euro (zusammen 210 v. H.) und nennt
525 oder gut 583 Euro. Nach § 12 Abs 2 Z 2 und Abs 4 sind es bei drei Erwachsenen 185 v. H., gleich geteilt, also je
616,66 Euro (so auch `frage_drei_erwachsene_je_person`). Die beiden nicht geschützten Personen erhalten damit nach
Lesart A 566,66 Euro, nach Lesart B 583,33 Euro. 525 Euro ist für diesen Haushalt falsch.
**Vorschlag:** In Frage und Satz `betragCent := 61666` (Ergebnisse 56666 und 58333) und den Antworttext anpassen; das
Muster mit 70 000 Cent nur für Haushalte mit zwei Erwachsenen verwenden.

### 2. Klasse 1: Angespartes Schmerzengeld wird als Vermögen angerechnet

`KtnSHG.Einsatz.vermoegenAnzurechnen`, `schonvermoegen`, `Zufluss.schmerzengeld`.
§ 8 Abs 4 Z 12 Schlussteil (seit 1. 1. 2025): „Zahlungen aus diesen Leistungen sind auch nicht als Vermögen gemäß Abs. 6
zu berücksichtigen.“ Das Modell kennt das nicht: `vermoegenAnzurechnen ⟨2026,1,1⟩ 2000000 100000 = some 1400000`, auch
wenn die 20 000 Euro aus Schmerzengeld stammen, und `schonvermoegen` sagt `nein`. Unter „Nicht modelliert“ steht es nicht.
**Vorschlag:** Feld oder Parameter „stammt aus Leistungen der Z 12“ (ab 2025 ausgenommen), Grenztage 31. 12. 2024 und
1. 1. 2025.

### 3. Klasse 1: Erbenhaftung ohne die Ausnahme „sofern für sie nicht § 24 zur Anwendung gelangt“

`KtnSHG.Ersatz.haftungErben`.
§ 23 Abs 2 begrenzt die Haftung auf das erworbene Vermögen nur, „sofern für sie nicht § 24 zur Anwendung gelangt“; die
Grenze des Nachlasses bleibt. Das Modell wendet die erste Grenze immer an. Beispiel: Erbin ist zugleich nach § 24 Abs 1
ersatzpflichtig, Kosten 1 000, Nachlass 800, erworben 300: Das Modell sagt 300, nach dem Wortlaut entfällt diese Grenze
(bis 800).
**Vorschlag:** Eingabe `unterFaellt24 : Bool`; dann `min kosten nachlass`, mit Satz. Die Frage, ob § 24 dabei eigene
Schranken setzt, im Docstring nennen.

### 4. Klasse 2: Rückwirkung vor der ersten Antragstellung, § 4 nicht berücksichtigt

`KtnSHG.Verfahren.abWannZulaessig`.
§ 4: Bedarfszeitraum „frühestens beginnend mit dem Zeitpunkt der erstmaligen Antragsstellung“. § 21 Abs 2 Satz 3 erlaubt
rückwirkende Gewährung bis sechs Monate. Beim ersten Antrag stehen die beiden in Spannung; das Modell gibt `ja` und nennt
§ 4 weder im Docstring noch unter „Nicht modelliert“.
**Vorschlag:** Eingabe „erstmalige Antragstellung“, dann vor dem Antrag `offen`, mit Eintrag im Modulkopf.
Außerdem (Klasse 3): Satz 3 rechnet „ab Antragstellung oder Kenntnis der sozialen Notlage von Amts wegen“; der zweite
Anknüpfungspunkt fehlt. Parameter oder Docstring ergänzen.

### 5. Klasse 2: Fassung des § 25 nach dem Leistungstag gewählt

`KtnSHG.Ersatz.rechtzeitig`, `verjaehrung_vermoegenserwerb_nicht_genannt`.
Für eine Leistung vor dem 1. 5. 2023 wendet das Modell beim Vermögenserwerb die alte Zählung an (`ja`/`nein`), auch wenn
erst nach der Novelle geltend gemacht wird. Der Modulkopf sagt selbst, zum Übergang der §§ 23 und 25 sage das Gesetz
nichts. Diese Wahl ist eine Lesart und nicht gekennzeichnet.
**Vorschlag:** Für den Vermögenserwerb bei Leistungen vor dem 1. 5. 2023 die Lesart im Docstring nennen oder `none` geben,
wenn die Frist nach diesem Tag noch lief.

### 6. Klasse 2: Härteausgleich der Stammfassung „genau die Hälfte oder nichts“

`KtnSHG.Kuerzung.ausgleichZulaessig`.
„Darf … in Höhe von 50% des Differenzbetrages ausgeglichen werden“ lässt auch die Lesart zu, dass ein geringerer
Ausgleich gedeckt ist. Das Modell verdrahtet die strenge Lesart ohne sie so zu nennen. Bei ungeradem Differenzbetrag ist
danach außer 0 gar kein Betrag zulässig.
**Vorschlag:** Als Lesart kennzeichnen oder Beträge unter der Hälfte in der Stammfassung `offen`.

### 7. Klasse 3: Frage „Eltern, 25 Jahre“ nennt die falsche Grenze

`Fragen.SozialhilfeKaernten.frage_eltern_25`.
„ab dem 25. Lebensjahr sind Eltern frei“: Das 25. Lebensjahr beginnt mit dem 24. Geburtstag. Gesetz und `elternFrei`:
„ab Vollendung des 25. Lebensjahres“. **Vorschlag:** Wortlaut übernehmen.

### 8. Klasse 3: Voraussetzungen des § 11 Abs 5 fehlen

`KtnSHG.Kuerzung.imZeitraum`, `schenkungSumme`, `entfaellt`.
Vor dem Bezug muss die Notlage dadurch selbst herbeigeführt sein, während des Bezugs „hierdurch die soziale Notlage
verstärkt oder verlängert“ werden. Beides ist weder Eingabe noch unter „Nicht modelliert“ genannt (dort nur Abs 1).
**Vorschlag:** in „Nicht modelliert“ und im Docstring von `imZeitraum` nennen.

### 9. Klasse 3: § 7 Abs 1 Satz 2 nicht behandelt

§ 7 Abs 1 Satz 2 verneint die Notlage auch dort, wo „durch andere Gesetze zur Sicherung von Interessen Dritter Zugriffe
unter das jeweilige Leistungsniveau der Sozialhilfe zugelassen sind“. Das ist eine Regel mit Folge für das Ergebnis und
wird in §§ 8 bis 10 nicht ausgeformt. **Vorschlag:** in `KtnSHG.Einsatz` unter „Nicht modelliert“ nennen.

### 10. Klasse 3: Wertungen als `Bool`

`haftungErben` (`haerte`), `ausgleichZulaessig` (`haerte`), `ersatzHelfer` (`dringend`: „so dringend …“). AGENTS.md
verlangt `Wertung`. **Vorschlag:** umstellen, `offen` durchreichen.

### 11. Klasse 4: Veraltete Sätze „nicht modelliert“

`frage_alleinerziehend_acht_kinder` („die Deckelung nach § 13 ist nicht modelliert und kann das Ergebnis ändern“; bei
einem bzw. zwei Erwachsenen mit 100 und 140 v. H. greift sie ohne Zuschläge auch nicht), `frage_rundung_voller_euro`
(„die Kürzung ist nicht modelliert“), Kopf von `KtnSHG.LebensunterhaltAllaussagen`.

### 12. Klasse 4: Weitere Prosa

* `KtnSHG.Fassungen`: genannt ist nur LGBl. Nr. 47/2025 als spätere Änderung; das RIS führt auch LGBl. Nr. 71/2025.
* `KtnSHG.Kuerzung.rahmen`: Die Lesart zur „weitergehenden Kürzung“ steht nur beim Satz `rahmen_ausnahme`; sie gehört
  in den Docstring der Definition.
* `KtnSHG.Verfahren.abwesenheitAnzeigepflichtig`: „Kranken- oder Kuranstalten immer“ ist die naheliegende, aber eine
  Lesart („sonstige, länger als zwei Wochen dauernde“); so kennzeichnen.
* `frage_freibetrag`: die 24-Monate-Bedingung des § 8 Abs 5 Satz 2 erwähnen.
* `KtnSHG.Ersatz`, Befund zu § 25 Abs 1: Die Gegenlesart (Redaktionsversehen, gemeint Z 1 und 2) nennen. Der Fehler im
  Text wäre nach AGENTS.md 8a ein Kandidat für die Seite „Fehler“.

## Geprüft und in Ordnung

* Verweis in § 25 Abs 1: Die Stammfassung des § 23 Abs 1 hatte drei Ziffern (Sicherstellung, Erwerb, nachträglich
  bekannt), seit 2023 nur zwei; § 25 nennt weiter „Z 2 und 3“. Der Befund stimmt.
* Schlussteil zu § 12 Abs 2 Z 7: Im RIS-HTML steht er nach der Liste der lit und nach der Liste der Ziffern, also nicht
  in lit b. Ihn auf beide lit zu beziehen, ist gedeckt.
* § 13: beide Lesarten zum Schutz und zur Untergrenze sind als solche geführt; Z 6 und Z 7 sind richtig ausgenommen.
* Stichtage 1. 1. 2021, 1. 6. 2021, 1. 5. 2023, 21. 8. 2023 (16 Wochen), 1. 1. 2025; Beschwerdefrist 14. 2. bis
  30. 3. 2026; Schwellen in § 8 Abs 4 Z 5, Abs 5, Abs 6 Z 3, § 10 Abs 5, § 12 Abs 2 Z 5 und 7, § 21 Abs 3 bis 5, § 34.
* Die wörtlichen Zitate der neuen Modulköpfe stehen im Gesetzestext.
* Die übrigen Fragen stimmen mit der vorab gegebenen eigenen Antwort überein.
* Rechtsprechung, eine Abfrage wiederholt: `judikatur "K-SHG 2021 §12"` beim `Lvwg`, 0 Treffer.
  Berichtigung (Maintainer, 25. 12. 2026): Das RIS führt das Gesetz als „SHG Krnt 2021“; dort gibt es beim LVwG neun Treffer
  (`reviews/2026-12-25-pr-1380-maintainer.md`).
* Als „ohne Wirkung“ eingestufte Paragraphen nachgelesen: §§ 2 und 5 bestätigt; § 7 nicht ganz (Befund 9).

## Erledigung

| Befund | Was geschah |
|---|---|
| 1 | Muster mit je 616,66 Euro (`musterVonDreien`), Ergebnisse 566,67 und 583,33; Frage angepasst. |
| 2 | `vermoegenAnzurechnen` mit Anteil aus Z 12-Zahlungen, ab 2025 außer Betracht; Grenzsatz `vermoegen_z12`. |
| 3 | `haftungErben` mit Eingabe `unter24`; Satz `erben_unter_24`. |
| 4 | `abWannZulaessig` mit erstmaliger Antragstellung (davor höchstens `offen`) und Anknüpfung an Antrag oder Kenntnis. |
| 5 | Als Lesart mit Gegenlesart im Doc-Kommentar von `rechtzeitig` genannt. |
| 6 | Als Lesart mit Gegenlesart gekennzeichnet. |
| 7 | Frage auf „ab Vollendung des 25. Lebensjahres“ geändert. |
| 8 | Unter „Nicht modelliert“ in `Kuerzung` aufgenommen. |
| 9 | § 7 unter „Nicht modelliert“ in `Einsatz` aufgenommen. |
| 10 | Härte und Dringlichkeit sind jetzt `Wertung` (`haftungErben`, `ausgleichZulaessig`, `ersatzHelfer`). |
| 11 | Die veralteten Hinweise zur Deckelung verweisen jetzt auf `KtnSHG.Zuschlaege`. |
| 12 | LGBl. Nr. 71/2025, Lesarten in `rahmen` und `abwesenheitAnzeigepflichtig`, 24-Monate-Bedingung und Gegenlesart zu § 25 ergänzt. |
