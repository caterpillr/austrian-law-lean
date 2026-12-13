Gemini nicht verfügbar (Quota); Review durch Claude-Subagent

# Review: Journalistengesetz (JournG), Pakete Kündigung, Veräußerung, freie Mitarbeiter, Fragen

Geprüft (ungetrackt, nichts gebaut, nichts geändert): `AustrianLawLean/JournG/Kuendigung.lean`, `AustrianLawLean/JournG/Veraeusserung.lean`,
`AustrianLawLean/JournG/FreieMitarbeiter.lean`, `AustrianLawLean/Fragen/Journalisten.lean`. Wortlaut der Köpfe gegen `.ris-cache/NOR*.txt`
(§§ 1, 3, 4, 8, 9, 10, 11, 12, 14, 16, 19, 20, 22): alle Zitate stimmen. Rechtssätze (RS...) liegen nicht im Cache; ihr Wortlaut ist
von mir nicht nachgeprüft. Zahlen der Fragen und Beispiele von Hand nachgerechnet.

Ergebnis in Kürze: Klasse 1: 1, Klasse 2: 1, Klasse 3: 4, Klasse 4: 4.

Ausdrücklich geprüft und in Ordnung:

* Lesart § 4 (`kuendigungsfristMonate`, Kuendigung.lean Z. 189): `jahre < 5 → 3`, sonst `min 12 (jahre - 1)`; 4 Jahre 3, 5 Jahre 4, 7 Jahre 6, 12 Jahre 11, 13 Jahre 12. Deckt sich mit dem
  Kopf und den Sätzen `kuendigungsfrist_sprung_fuenf`, `kuendigungsfrist_hoechstfrist`, `kuendigungsfrist_ab_13`.
* § 8 Abs 2 (`halbeJahresentgelte`, Veraeusserung.lean Z. 131): `3 + (jahre + angebrochen + 4 - 10) / 5` ergibt 4 Jahre 11 Monate 2, 5 Jahre 3, 10 Jahre 3, 10 Jahre 1 Tag 4,
  15 Jahre 4, 15 Jahre 1 Tag 5; die `Nat`-Subtraktion klemmt für `jahre + angebrochen < 6` auf 0 (dort ohnehin 3). Halbcent: 3 mal 5 432 167 = 16 296 501 stimmt, 81 482,505 Euro stimmt,
  Anrechnung 16 296 501 minus 12 000 000 = 4 296 501 stimmt.
* Fristen: `plusMonate` und `plusJahre` mit Klemmregel, `le`/`lt` in `Grundlagen/Datum.lean`; Grenzbeispiele (31. 1. nach 28. 2., Hinterlegung 1. 3. nach 15. 3., Kundmachung 8. 3., Anzeige 3. 5.,
  Gesamtvertragsende) rechnen richtig. Zählung ist als Lesart ausgewiesen.
* Fragen: Zahlen stimmen (7 Jahre gleich 6 Monate; 15 Jahre gleich 12; 8 Jahre gleich 18 000 000 Halbcent gleich 90 000 Euro; Sperre bis 31. 1. 2027).

## Klasse 1 (falsch)

1. **`geltungAbs2` ignoriert die Betrauung mit Text oder Bild** (`JournG/Kuendigung.lean`, `geltungAbs2`, Z. 132 f.; Feld `textOderBild`, Z. 111).
   § 1 Abs 2 verlangt wie Abs 1, dass der Mitarbeiter „mit der Gestaltung des Textes oder mit der Herstellung von Bildern (Laufbildern) über aktuelles Tagesgeschehen betraut“ ist.
   `geltungAbs2` verknüpft nur `andereMediumsunternehmung && festeBezuege`, `aktuellesTagesgeschehen` und `hauptberuflich`; `textOderBild` kommt dort nicht vor (das Feld ist nur als Abs-1-Tatsache dokumentiert).
   Gegenbeispiel: Eine Mitarbeiterin einer Rundfunkunternehmung mit festen Bezügen, `textOderBild := false` (etwa Buchhaltung), `hauptberuflich := .ja`, `aktuellesTagesgeschehen := .ja`
   ergibt `geltung = .ja`, obwohl ein feststehend fehlendes Merkmal `nein` verlangt (Regel „feststehend schlägt offen“). `geltung_rundfunk` setzt `textOderBild := true` und fängt das nicht.
   Vorschlag: `textOderBild` in Abs 2 einbeziehen (Docstring des Feldes auf Abs 1 und 2 erweitern), Satz mit `textOderBild := false` ergibt `nein` ergänzen.

## Klasse 2 (irreführend)

1. **RS0063062 trägt die Lesart „verspätete Ablehnung gleich Sperre“ nicht** (`JournG/Veraeusserung.lean`, Dateikopf „Wie das Modell liest“, erster Punkt, Satz mit „RS0063062 sagt, nach dem Ablauf sei der
   Möglichkeit der außerordentlichen Aufkündigung ‚endgültig der Boden entzogen‘“).
   Der im Kopf selbst unter „Rechtsprechung“ zitierte Wortlaut betrifft den vorzeitigen Austritt nach § 25 KO aus einem vom Masseverwalter gekündigten Verhältnis; von einem „Ablauf“ der Monatsfrist
   des Abs 1 steht dort nichts, und die Aussage „endgültig der Boden entzogen“ bezieht sich auf die nachträgliche Erfüllung der Anspruchsvoraussetzungen, nicht auf die Sperre des Abs 3.
   Die Verknüpfung Abs 1 und Abs 3 stammt aus dem Wortlaut („innerhalb der Frist ... nicht ausdrücklich abgelehnt“), nicht aus dem Rechtssatz. Der Verweis ist als Stütze zu streichen (oder ausdrücklich als
   Analogie/Hinweis zu kennzeichnen, vgl. Wortlauttreue bei Rechtssätzen).

## Klasse 3 (Lesart, Lücke, überzogene Antwort)

1. **Frage nach dem Verkauf antwortet „Nein“ ohne § 8 Abs 4** (`Fragen/Journalisten.lean`, `frage_kuendigung_nach_verkauf`, Z. 51 bis 58).
   § 8 Abs 4 lässt „das Recht beider Teile, die vorzeitige Auflösung des Vertrages aus wichtigen Gründen zu verlangen“ unberührt (im Kopf von Veraeusserung.lean unter „Nicht modelliert“).
   Die Antwort „Nein, kann er nicht kündigen“ gilt nur für die ordentliche Kündigung; der Satz zeigt nur `kuendigungGesperrt`. Antwort auf „ordentlich“ einschränken und den Vorbehalt nennen.
2. **Frage zur Entschädigung lässt die Rechtzeitigkeit aus** (`Fragen/Journalisten.lean`, `frage_entschaedigung_acht_jahre`, Z. 42 bis 48).
   Frage: „lehnt den Eintritt ausdrücklich ab“, Antwort: „Ja“. Nach § 8 Abs 2 und dem Modell (`folge`, `folge_genau_eines`) besteht der Anspruch nur, wenn die Erklärung „innerhalb der Frist“ von einem Monat
   abgegeben wurde; verspätet bleibt es bei der Sperre. Der Satz rechnet nur `entschaedigungHalbcent`. Voraussetzung in Frage oder Antwort nennen.
3. **Zusätzliche Voraussetzung „wirtschaftliche Abhängigkeit“ ohne Beleg ihrer Wirkung** (`JournG/FreieMitarbeiter.lean`, `staendigerFreier`, Z. 114 bis 119; Feld `wirtschaftlicheAbhaengigkeit`, Z. 109).
   RS0121566 sagt, die Einordnung „hängt davon ab“; das Modell macht daraus eine zwingende weitere Voraussetzung und gibt bei `wirtschaftlicheAbhaengigkeit := .nein` `nein`, obwohl der Wortlaut des § 16 Abs 1 erfüllt sein kann.
   Das ist im Kopf als Lesart gekennzeichnet, aber kein Satz zeigt die Wirkung (nur `nein_trotz_offen` mit `persoenlich`), und ein Eintrag unter `## Spannungen` (Wortlaut allein anders als Rechtsprechung, Art „Höchstgericht“) fehlt.
   Vorschlag: Satz `staendigerFreier { musterFreie with wirtschaftlicheAbhaengigkeit := .nein } = .nein` und Spannungseintrag.
4. **Kündigungsfrist nicht nach Kündigendem unterschieden** (`JournG/Kuendigung.lean`, `kuendigungsfristMonate`, `massgeblicheFrist`, `fristNachAnlass`).
   `fristNachAnlass` spricht im Docstring von der Kündigung „des Arbeitgebers“; `kuendigungsfristMonate` und `massgeblicheFrist` sind neutral, § 4 sagt „Die Kündigungsfrist“ und § 8 Abs 4 spricht von der „gesetzlichen
   oder vereinbarten Kündigungsfrist“ bei Kündigung durch den Redakteur. Ob § 4 auch für dessen Kündigung gilt, und ob für ihn die Günstigkeitsrichtung „länger ist günstiger“ (§ 14) passt, ist weder gelesen noch unter „Nicht modelliert“ genannt.
   Die Frage `frage_kuerzere_vereinbarung` ist nur für die Kündigung durch die Zeitung richtig.

## Klasse 4 (Prosa, kleinere Unschärfen)

1. `ende_ist_monatsletzter` (`JournG/FreieMitarbeiter.lean`, Z. 192) ist `rfl`, also nur die Definition entfaltet; der Docstring und der Befund („Der Gesamtvertrag endet immer am Monatsletzten“) weisen das nicht aus.
2. `folge_genau_eines` (`JournG/Veraeusserung.lean`, Z. 241): Name und Docstring („Es tritt genau eine der beiden Folgen ein“) versprechen mehr, als der Satz sagt; bewiesen ist nur die Äquivalenz
   „Entschädigungsanspruch genau dann, wenn Erklärung rechtzeitig“ (die Disjunktheit folgt aus der Typdefinition `Folge`).
3. `Anlass.konkurseroeffnung` (`JournG/Kuendigung.lean`, `fristNachAnlass`, Z. 264 bis 268) hat denselben Zweig wie `.sonstiger`; `konkurs_keine_auflassung` zeigt nur den Unterschied zu `.auflassung`.
   Der Dateikopf-Satz „Das Modell setzt das um“ zu RS0063083 ist richtig, aber ein Satz `fristNachAnlass .konkurseroeffnung v j = fristNachAnlass .sonstiger v j` (für alle) fehlt. Außerdem schreibt der Kopf zu RS0063036
   („das Modell folgt ihm in der Folge `entschaedigungsanspruch`“), obwohl das Modell die Einordnung als außerordentliche Kündigung nirgends abbildet; besser: „nicht modelliert“.
4. `frage_freie_mitarbeiterin` (`Fragen/Journalisten.lean`, Z. 63 bis 68): Die Aufzählung der Wertungen in der Antwort lässt „ohne in einem Arbeitsverhältnis zu stehen“ (`keinArbeitsverhaeltnis`) aus, die der Satz mit `musterFreie` bejaht;
   die Frage nennt „regelmäßig“ statt „ständig“.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 1: `geltungAbs2` ohne `textOderBild` | Bedingung ergänzt, Satz `geltung_rundfunk_ohne_text_oder_bild` (Kuendigung.lean), Befund ergänzt |
| Klasse 2: RS0063062 trägt die Lesart nicht | Verweis im Kopf von Veraeusserung.lean gestrichen, Lesart nur aus dem Wortlaut |
| Klasse 3: Vorbehalt § 8 Abs 4 | in `Nicht modelliert` und in `frage_kuendigung_nach_verkauf` ergänzt |
| Klasse 3: Rechtzeitigkeit in `frage_entschaedigung_acht_jahre` | Annahme in der Frage genannt |
| Klasse 3: `wirtschaftlicheAbhaengigkeit` | Lesart bleibt, Spannung als nicht geprüft vermerkt (FreieMitarbeiter.lean) |
| Klasse 3: wer kündigt | im Docstring von `massgeblicheFrist` als nicht unterschieden vermerkt |
| Klasse 4: `ende_ist_monatsletzter` | als Definitionsentfaltung ausgewiesen |
| Klasse 4: `folge_genau_eines` | umbenannt `folge_anspruch_gdw`, Docstring angepasst |
| Klasse 4: `Anlass.konkurseroeffnung` | Gleichheit mit `sonstiger` im Docstring begründet |
| Klasse 4: RS0063036 „folgt ihm“ | Satz geändert: Modell bildet die Einordnung nicht ab |
| Klasse 4: Aufzählung in `frage_freie_mitarbeiterin` | „kein Arbeitsverhältnis“ ergänzt |
