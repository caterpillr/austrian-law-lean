# Semantisches Review vom 21. Dezember 2026: AlVG §§ 41 bis 43a, Allaussagen und Fragen zur Krankenversicherung der Leistungsbezieher

Reviewer: ein weiteres KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3
(Kernlogik-Regeln; „Namen, Überschriften und Befunde halten, was bewiesen ist“).

## Gegenstand

* `AustrianLawLean/AlVG/KrankenversicherungLeistungsbezugAllaussagen.lean` (Kopf, `## Befunde`, 38 Sätze, acht `example`).
* `AustrianLawLean/Fragen/KrankenversicherungLeistungsbezugAllaussagen.lean` (`frage_drei_krankheitstage`, `frage_beitrag_2008_gegen_2006`,
  `frage_wochengeld_notstandshilfe`).
* Zum Verständnis gelesen: `AustrianLawLean/AlVG/KrankenversicherungLeistungsbezug.lean` (Kopf mit den wörtlichen Zitaten, `## Spannungen`, `## Annahmen`,
  Definitionen `abgeltungstage`, `jahresaufwand`, `monatsabgeltung`, `ausgleich`, `beitragssatz`, `krankengeld`, `wochengeld`, `wochengeldNotstandshilfe`,
  `tageImFenster`, `einmalzahlung…`, `faelligkeit`, `rechtzeitigEntrichtet`).

## Prüfumfang

* RIS nicht abgefragt (Tagsüber geschlossen); Maßstab sind die Zitate im Kopf des Grundmoduls. Kein Zitat im neuen Modul (es zitiert nicht neu).
* Lean: Das neue Modul, an das Grundmodul angehängt (Scratch-Datei unter `/tmp`, keine Repo-Datei geändert), übersetzt ohne Fehler.
* Mutationsprobe von Hand (neun Mutanten des Grundmoduls, geprüft, welche Fehler im **neuen** Modul, nicht nur im Grundmodul, auftreten):

  | Mutation im Grundmodul | Fehler im neuen Modul |
  |---|---|
  | `abgeltungstage`: `- 3` zu `- 2` | ja (`abgeltungstage_null_gdw`, `abgeltungstage_succ`-Beispiel) |
  | `monatsabgeltung`: `/ 12` zu `(… + 11) / 12` (Aufrunden) | ja (`zwoelf_monate_unter_jahresaufwand`, `ausgleich_nach_zwoelf_monaten`) |
  | `jahresaufwand`: `tage * hoehe` zu `tage + hoehe` | nur das `example` `ausgleich … 1201 100 = 4`; kein Allsatz |
  | `beitragssatz`/Staffel `some 30000` zu `some 15000` | ja (`einmalzahlung_jaenner_staffel_gdw`) |
  | `wochengeldNotstandshilfe`: `* 100` zu `* 101` | ja (`wochengeld_nh_gdw` u. a.) |
  | `faelligkeit`/`rechtzeitigEntrichtet`: Stichtag 1. März | ja (`rechtzeitig_*`) |
  | `tageImFenster`: `max` zu `min` | ja (`tageImFenster_hoechstens` u. a.) |
  | `tageImFenster`: `a ≤ b` zu `a < b` | **nein**, nur die Beispiele des Grundmoduls (Eintagesbezug) |
  | `krankengeld`: `some (bezogen - zusatzbetrag)` zu `some bezogen` | **nein**, nur `krankengeld_beispiele` im Grundmodul |

* Handrechnung: 28. 2. 2027 ist ein Sonntag (Python `datetime`), 1. 3. 2027 ein Montag.

## Gesamturteil

Die Sätze sind richtig herum und im Wesentlichen belastbar; keine verdrehte Ungleichung. Die Schwächen liegen (a) in den Fragen: Zwei Antworten behandeln
Abgeltungen und Beiträge zwischen Krankenversicherungsträger und Arbeitslosenversicherung, als wären es Zahlungen der Leistungsbezieherin, was § 42 Abs 3 und
§ 41 Abs 3 AlVG nicht trägt; (b) in Allsätzen, die Lesarten des Grundmoduls (Abrunden, keine Fristverschiebung) als Rechtsfolge ohne Kennzeichnung führen;
(c) in Sätzen, die nur die Definition entfalten und in der Modultabelle als Schlüsselsatz stehen.

**Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 7, Klasse 4: 5.**

## Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Keine. Geprüft: `zwoelf_monate_unter_jahresaufwand` und `jahresaufwand_unter_zwoelf_monate_plus_elf` (Abrunden ist die richtige Richtung für
`monatsabgeltung`), `ausgleich_nach_zwoelf_monaten` (Ausgleich = Jahresaufwand minus Geleistetes, positiv = nachzuzahlen, wie im Grundmodul),
`wochengeld_nh_gdw` (`max`, `≤`, Randfall Gleichheit 9 000 gegen 9 001 stimmt mit dem Beispiel der Frage), `einmalzahlung_jaenner_staffel_gdw`
(Schwellen 47/62/77 mit `<` und `≤` richtig gepaart), `rechtzeitig_*` (`≤` am letzten Februartag eingeschlossen).

## Klasse 2: Direkte sachliche Widersprüche

**1. `frage_beitrag_2008_gegen_2006`: Die Frage unterstellt einen Abzug vom Arbeitslosengeld, den § 42 AlVG nicht vorsieht**
(`Fragen/KrankenversicherungLeistungsbezugAllaussagen.lean`, Zeilen 23 bis 28).
Die Frage lautet: „Bekomme ich ab 2008 weniger Krankenversicherungsbeitrag vom Arbeitslosengeld abgezogen als 2006?“, die Antwort „Im Modell Nein, sondern mehr“.
§ 42 Abs 1 verlangt, dass die Aufwendungen der Träger „durch einen Krankenversicherungsbeitrag … abzugelten“ sind, und § 42 Abs 3 sagt: „Die Beiträge zur
Krankenversicherung werden aus den Mitteln der Arbeitslosenversicherung bestritten.“ (beide im Kopf des Grundmoduls zitiert, Abs 3 dort `@nicht-modelliert`).
Das Modell kennt keinen Abzug von der Leistung; `krankenversicherungsbeitrag` ist ein Betrag zwischen Arbeitslosenversicherung und Träger. Die Antwort „mehr“
liest sich als Mehrbelastung der Bezieherin und widerspricht damit dem Text. Außerdem gilt „mehr“ nur bei gleicher bezogener Leistung (`beitragssatz`
7,65 gegen 7,5 vH), nicht allgemein. Vorschlag: Frage umformulieren („Ist der Satz des Krankenversicherungsbeitrags, den die Arbeitslosenversicherung für
Leistungsbezieher abgilt, ab 2008 höher als 2006?“, Antwort: im Modell ja, bei gleicher Leistung; kein Abzug von der Leistung nach § 42 Abs 3).

**2. `frage_drei_krankheitstage`: „Nein“ auf die Frage, ob „für diesen Krankenstand etwas abgegolten“ wird, führt für die Bezieherin in die Irre**
(Zeilen 16 bis 21). Die „Abgeltung“ nach § 42 Abs 2 Satz 1 ist die Zahlung an den Krankenversicherungsträger („Aufwendungen der Träger … abzugelten“), nicht eine
Leistung an die Person. Für die ersten drei Tage regelt § 41 Abs 3: „gebührt … die bisher bezogene Leistung“ (Grundmodul `anspruchAmTag`). Wer die Antwort
„Nein“ als „bekomme ich für diese Tage nichts“ liest, liest sie falsch, und die Antwort nennt die Fortzahlung der bisherigen Leistung nicht. Der Satz im Lean-Text
(`abgeltungstage 3 = 0`) ist richtig; die Alltagsfrage trägt er nicht. Vorschlag: Frage als „Zahlt die Arbeitslosenversicherung dem Krankenversicherungsträger
für die ersten drei Tage eine Abgeltung?“ stellen und den Hinweis auf § 41 Abs 3 (bisherige Leistung) in die Antwort aufnehmen.

## Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile

**1. Lesart „Abrunden“ gilt als Rechtsfolge, nicht als Lesart (`zwoelf_monate_unter_jahresaufwand`, `jahresaufwand_unter_zwoelf_monate_plus_elf`,
`ausgleich_nach_zwoelf_monaten`, `ausgleich_null_gdw`; Befund 2).**
§ 42 Abs 2 Satz 2 nennt keine Rundung; das Grundmodul sagt ausdrücklich „das Modell rundet ab“ (`## Spannungen`). Die Sätze „Abrunden nach unten“ und
„Verlust höchstens elf“ beschreiben nur diese Lesart; bei Aufrunden wäre der Ausgleich negativ (Mutant oben). Der Kopf nennt die Abrundung unter „Lesarten und
Annahmen des Grundmoduls“, die Docstrings der vier Sätze und der Befund „nie negativ und höchstens elf Einheiten“ nicht; der Befund nennt nur die gleiche
Grundlage als Annahme. Nach AGENTS.md („Offene Lesarten nicht im Code entscheiden“) muss der Docstring die Lesart nennen und ein Satz den Unterschied zeigen
(etwa `ausgleich` bei Aufrunden = negativ). „Einheiten“ ist zudem unbestimmt (Cent, Jahresaufwand = Tage mal Cent).

**2. Befund 2: „sonst kann er jeden Wert haben“ ist nicht bewiesen.** Richtig ist es (`t = 1`, `hoehe = k`, geleistet frei), aber kein Satz belegt es.
Entweder beweisen (`∀ w : Int, ∃ …`) oder streichen.

**3. `rechtzeitig_nach_februar_nie` und `rechtzeitig_bis_februar`: „nie“ und „immer“ folgen aus der Lesart „keine Fristverschiebung“, die der Kopf nicht nennt.**
Das Grundmodul legt fest: „ein freier Tag verschiebt ihn nicht (kein § 33 Abs 2 AVG)“. Der 28. 2. 2027 ist ein Sonntag; das `example` (Zeile 366)
`rechtzeitigEntrichtet 2026 ⟨2027, 3, 1⟩ = false` legt damit für genau einen Fall ein Ergebnis fest, das der Text offen lässt (§ 43a nennt „bis spätestens Ende Feber“;
ob § 903 ABGB oder eine sinngemäße Verschiebung auf den Montag gilt, sagt er nicht). AGENTS.md („Fristen: Rahmen, Beginn, Richtung“; „kein Beispiel legt ein
Ergebnis fest, das der Text offen lässt“) verlangt für Höchst- und Zahlungsfristen eine offene Lesart oder den Rahmen als Parameter. Der Kopf des neuen
Moduls nennt nur Bezugstage und Abrunden als Lesarten, nicht die fehlende Verschiebung. Mindestens: Lesart im Kopf und in den Docstrings nennen und das Beispiel
von 2027 durch eines ersetzen, das nicht auf einem Sonntag endet, oder beide Ausgänge (28. 2. und Montag danach) als `offen` ausweisen.

**4. `wochengeld_asvg_nur_bei_weiterbildung`: Der Name sagt mehr als der Beweis.** Bewiesen ist nur die Hälfte „bei anderen Leistungen unerheblich“. Dass der Betrag bei
Weiterbildungsgeld und Bildungsteilzeitgeld wirkt, steht nur im `example` (`some 7000`, Zeile 253). Umbenennen (`wochengeld_asvg_unerheblich_ausser_weiterbildung`) oder
die Gegenhälfte als Satz ergänzen (`wochengeld .weiterbildungsgeld l (some a) = a * 100`).

**5. `wochengeld_nh_gdw`, `wochengeld_nh_mono`, `wochengeld_nh_untere_schranken`: Lesarten stehen nicht in den Docstrings, nur im Kopf und im Befund.** „Günstiger“ als
Maximum und der Arbeitsverdienst als Tagesbetrag mal 100 sind Annahmen des Grundmoduls (§ 162 Abs 3 ASVG, Durchschnitt, nicht modelliert). Die Docstrings sagen
„Arbeitsverdienst“ ohne Vorbehalt. Der Befund („ändert genau dann etwas, wenn der Arbeitsverdienst über dem 1,8-fachen der Notstandshilfe liegt“) hat nur den
Klammerzusatz „im Modell, mit der Rechnung aus dem Grundmodul“; genauer: „im Modell mit ‚günstiger = höherer Betrag‘ und dem Arbeitsverdienst als gegebenem
Tagesbetrag“.

**6. Sätze, die nur eine Definition entfalten, stehen als Schlüsselsatz in der Modultabelle (`abgeltungstage_null_gdw`, `einmalzahlung_jaenner_staffel_gdw`) und als Befund.**
`abgeltungstage_null_gdw` ist `n - 3 = 0 ↔ n ≤ 3` (Nat-Subtraktion, `omega`), `einmalzahlung_jaenner_staffel_gdw` die Wiederholung der `if`-Kette mit denselben
Zahlen, `einmalzahlung_dezember_gdw` ebenso; `beitragssatz_vor_2005`, `beitragssatz_ab_2008`, `beitrag_ab_2008_linear`, `krankengeld_gdw_basis`,
`krankengeld_pensionsvorschuss`, `arbeitsverdienst_kbg_hoechstens`, `abgeltung_additiv` (Distributivgesetz) sind es ebenfalls. Sie schützen vor Mutation (Tabelle oben),
sind aber nach AGENTS.md im Docstring als entfaltend auszuweisen und gehören nicht in die Modultabelle (dort besser `ausgleich_nach_zwoelf_monaten`, `wochengeld_nh_gdw`
und `beitragssatz_2005_2007_niedriger`). Der Befund „Die Karenz von drei Tagen ist scharf“ besagt nichts über das Gesetz hinaus, was die Definition `n - 3` nicht schon sagt;
„Karenz“ ist zudem kein Wort des Gesetzes (§ 41 Abs 3 spricht von den ersten drei Tagen mit bisheriger Leistung).

**7. Schwache oder fehlende Allsätze an Stellen, die der Text trägt (Mutationsprobe).**
(a) Krankengeld: `krankengeld_hoechstens_bezug` sagt nur `k ≤ bezogen`. Satz 1 verlangt „in der Höhe der zuletzt bezogenen Leistung … ohne Berücksichtigung eines allfälligen
Zusatzbetrages“. Der Mutant `some bezogen` (Zusatzbetrag nicht abgezogen) bleibt im neuen Modul unentdeckt. Ein Satz `krankengeld … = some (bezogen - zusatzbetrag)` für Basisleistungen
oder `k + zusatz = bezogen` (bei `zusatz ≤ bezogen`) fehlt, obwohl der Zusatzbetrag das Merkmal der Stelle ist. `krankengeld_z3_unerheblich` ist wegen `zusatzbetrag`-Gleichheit beider Seiten
blind für denselben Fehler.
(b) `tageImFenster`: Der Mutant `a < b` (Eintagesbezug zählt null) wird von keinem Allsatz gefangen, weil `tageImFenster_hoechstens` mit `0 ∨ …` und die Monotonie sätze ihn zulassen. Ein
Satz `von = bis ∧ im Fenster → = 1` fehlt (das Grundmodul hat ein Beispiel dafür).
(c) `jahresaufwand` (`tage * hoehe`) wird von keinem Allsatz festgelegt, weil alle vier Sätze nach `generalize tage * hoehe = x` über beliebiges `x` gehen; ein Mutant `tage + hoehe` fällt
nur dem einen `example` auf (Zeile 117). Beides sind lediglich Lücken der neuen Datei; das Grundmodul fängt (b) und (a) mit Beispielen.

## Klasse 4: Kleinere Unschärfen

**1. Der Kopf listet nicht alle Sätze.** In „Was bewiesen ist“ fehlen u. a. `abgeltungstage_mono`, `ausgleich_null_gdw`, `beitragssatz_vor_2005`, `beitragssatz_ab_2008`,
`beitrag_null_nur_zusatzbetrag`, `krankengeld_pensionsvorschuss`, `wochengeld_nh_untere_schranken`, `wochengeld_nh_mono_notstandshilfe`, `tageImFenster_mono_von`,
`einmalzahlung_jaenner_ohne_anschluss`, `einmalzahlung_dezember_mono_bis`, `rechtzeitig_bis_februar`. Umgekehrt ist jede genannte Deklaration vorhanden.

**2. `beitragssatz_ab_2008` hat keinen eigenen Docstring** (der Docstring von `beitragssatz_vor_2005` nennt beide Sätze, steht aber vor dem ersten); Zeile 133.

**3. `rechtzeitig_bis_februar`: Der Docstring sagt „oder früher“, die Voraussetzung `z.jahr = jahr + 1` deckt frühere Jahre nicht.** Entweder Voraussetzung auf `z.jahr ≤ jahr + 1` mit Fallunterscheidung
erweitern oder „oder früher“ streichen (Zeile 357).

**4. `beitragssatz_grenzen`: „in jedem Jahr“ meint im Modell jedes `Nat`, auch Jahre, in denen es das Gesetz nicht gab.** Dass Abs 1 (7,55 vH) für alle Jahre vor 2005 gelte, sagt der Text nicht
(Abs 5 nennt 2005 bis 2007 und ab 2008). Der Docstring von `beitragssatz_vor_2005` („Vor 2005 gilt 7,55 vH“) und Befund 3 („unter den Sätzen davor“) sollten „im Modell“ sagen.

**5. Befund 5 und Satz `einmalzahlung_jaenner_mono_bis`: „mit jedem weiteren Bezugstag“** meint ein späteres Bezugsende bei gleichem Beginn und einem durchgehenden Bezug (Annahme einer Bezugsstrecke, nicht
mehrerer Zeiträume) und die Fensterlesart des Grundmoduls; „ohne Anspruch als null gelesen“ steht im Docstring, nicht im Befund. In Befund und Kopf ergänzen.

## Was gut ist

* Die Hypothesen der Sätze stehen in den Aussagen (`h : 3 ≤ n`, `zusatz ≤ bezogen`, `2008 ≤ jahr`), keine versteckten Voraussetzungen; `ausgleich_nach_zwoelf_monaten` trägt die Annahme gleicher Grundlage in
  der Form der Aussage.
* `beitragssatz_2005_2007_niedriger` zeigt tatsächlich Nichtmonotonie (`frueher < mitte < spaeter`, aber `mitte` niedriger als beide); Schwellen 2004/2005/2007/2008 sind durch die Mutation `≤`/`<` gebunden.
* Die Aussagen zu `wochengeld_allgemein` (Faktor 180 gleich 80 vH erhöht, in Hundertstel Cent) und `wochengeld_nh_gdw` (`nh * 180` gegen `av * 100`) stimmen mit dem Grundmodul und Annahme 1 überein, und das Zahlenbeispiel der Frage
  (50 Euro NH, 90 Euro gegen 90,01 Euro) entspricht dem Lean-Satz. Die Antwort „Nein, nicht immer genau“ passt zum Modell; „nie niedriger als die um 80 vH erhöhte Notstandshilfe“ ist durch
  `wochengeld_nh_untere_schranken` belegt. Einzig der Beispielwert einer Leistung nach AlVG von 90 Euro über der Notstandshilfe von 50 Euro ist unrealistisch (Notstandshilfe liegt nahe am Arbeitslosengeld);
  als Rechenbeispiel zulässig.
* `einmalzahlung_jaenner_staffel_gdw` und `einmalzahlung_dezember_gdw` haben echte Äquivalenzen (`↔`), der Name `_gdw` ist gerechtfertigt; ebenso `krankengeld_gdw_basis` und `ausgleich_null_gdw`.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2 (1), `frage_beitrag_2008_gegen_2006` | Frage und Antwort auf den Beitragssatz bei gleicher Leistung umgestellt; wer den Beitrag trägt, steht als nicht modelliert da. |
| Klasse 2 (2), `frage_drei_krankheitstage` | Frage nennt die Abgeltung als Zahlung an den Krankenversicherungsträger; § 41 Abs 3 als eigene, nicht modellierte Frage genannt. |
| Klasse 3 (1), (2) | Abrundung als Lesart des Grundmoduls an den Sätzen, im Kopf und im Befund genannt; „kann jeden Wert haben“ gestrichen. |
| Klasse 3 (3) | Fälligkeitssätze als Lesart „keine Fristverschiebung“ gekennzeichnet; das Beispiel 1. 3. 2027 durch 1. 3. 2028 ersetzt. |
| Klasse 3 (4) | `wochengeld_asvg_nur_bei_weiterbildung` umbenannt in `wochengeld_asvg_sonst_unerheblich`. |
| Klasse 3 (5) | Annahmen „günstiger = Maximum“ und „Arbeitsverdienst hundertfach“ im Docstring und Befund genannt. |
| Klasse 3 (6) | Entfaltende Sätze im Kopf und an den Docstrings als ausgewiesen gekennzeichnet; Modultabelle nennt nur Eigenschaftssätze. |
| Klasse 3 (7) | `krankengeld_basis_gleich` ergänzt (fängt den Mutanten ohne Abzug des Zusatzbetrags); die Mutanten `a < b` in `tageImFenster` und `tage + hoehe` bleiben nur durch die Beispiele des Grundmoduls und einen `example` hier gedeckt. |
| Klasse 4 | Kopf um die fehlenden Sätze ergänzt, Docstring für `beitragssatz_ab_2008`, „oder früher“ präzisiert, „jedes `Nat`“ bei `beitragssatz_grenzen` genannt, Befund 5 präzisiert. |
