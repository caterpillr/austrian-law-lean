# Review: Lean-Aussagen zu Patientenentschädigung, Medienförderung/politischer Werbung, Heilvorkommen (29. 12. 2026)

Umfang: nur die Aussagen (Sätze gegen Docstrings, Modulköpfe, Fragen und die drei letzten Zeilen von `site/befunde.md`). Das Recht selbst
wurde nicht geprüft (kein RIS), Beweise nicht gelesen, nichts gebaut. Klassen nach `.agents/skills/semantische-pruefung/SKILL.md`.

Klasse 1 (verdrehte Ungleichung im Code): kein Fund.

## Klasse 2: Prosa widerspricht der Rechnung

1. `AustrianLawLean/SbgPatEG/Entschaedigung.lean`, Modulkopf, Befund „Lesart: Die Hemmung wird in Tagen gerechnet“ (Z. 63): „der 17. Juni
   2024 [ist] verspätet“. Das Modell sagt `offen`: obere Zahl 366, also `j + 366` = Samstag, 15. Juni 2024, verschoben auf Montag, 17. Juni;
   `rechtzeitigMitOderOhneVerschiebung` gibt bis dahin `offen`. Das Beispiel prüft den 18. Juni.
   **Behebung:** „der 18. Juni 2024 verspätet“.
2. `AustrianLawLean/Heilvorkommen/Fristen.lean`, `grosseAnalyse_ueberschreiten_erreichen` („Was Kärnten verlangt, verlangen die anderen
   auch“): Der Satz setzt dieselben Zahlen in beide Funktionen ein. Deren Parameter heißen aber verschieden
   (`naechtigungenKurort`/`literSonst` gegen `naechtigungenHeilbad`/`literVersand`). Messen sie Verschiedenes, folgt die Aussage nicht.
   **Behebung:** im Docstring die Annahme „gleiche Bezugsgröße“ nennen, oder, falls die Größen laut Text gleich sind, die Parameter gleich
   benennen.

## Klasse 3: Aussage weiter als der Satz, fehlende Fälle, unmögliche Eingaben

3. `KHKG/Heilvorkommen.lean`, Befund 2 und `untersagung_nach_frist_ohne_wirkung`: „Eine Untersagung nach dem Fristende wirkt nicht“ ist
   allgemein formuliert, bewiesen ist ein Datum. **Behebung:** ∀-Satz (Erledigung `u`, für die `leistungsfristAnhaengig … u = .nein`, ergibt
   `some .fiktion`) oder Name und Docstring als Beispiel.
4. `TirHKG/Heilvorkommen.lean`, Befund 1: „Fehlt einer der vier Punkte … nicht erteilt“. Die genannten Sätze decken nur lit a und d.
   **Behebung:** ein ∀-Satz `keinHindernisAusAbs5 ↔ …` wie bei `werbung_nur_bei_allen`.
5. `SbgHKG/Heilvorkommen.lean`, Befund 2: „Die genannten Punkte … sind notwendig“. Beide Sätze zeigen nur lit a (der zweite ist die
   Umkehrung des ersten). **Behebung:** ein Satz für lit a bis d.
6. `OoeHKG/Heilvorkommen.lean`, Befund 2 („in allen vier Fällen Pflicht“): Zitiert ist nur `altbestand_nie_pflicht`; für § 18 gibt es nur
   das Beispiel zu Z 4. **Behebung:** ∀-Satz über `zuruecknahme`.
7. `Fragen/Heilvorkommen.lean`, `frage_tirol_sperre`: Gefragt ist, ob man weiterbetreiben **darf**; der Satz sagt nur, dass die Sperre
   Pflicht ist. Das „Nein“ aus § 16 Abs 1 ist nicht modelliert. **Behebung:** Frage auf „Muss die Behörde sperren?“ umstellen.
8. `PresseFG/Foerderung.lean`, `anteile_54_46`: Die Aussage (Summe = `100 * k`) gälte auch bei 50 zu 50; 54 und 46 kommen nicht vor.
   **Behebung:** `anteilTag (100*k) = 54*k ∧ anteilWoche (100*k) = 46*k`.
9. `PolWerbG/Strafen.lean`, `rtr_drittel`: nur obere Schranke; `rtrBeitrag := 0` erfüllt sie. **Behebung:** zusätzlich
   `s < 3 * rtrBeitrag s + 3`.
10. `PolWerbG/Strafen.lean`, `strafeNachZeitpunkt`/`allgemeinInKraft`: unmögliche Daten ergeben `true` (etwa 2026, 13, 1 oder 2026, 6, 0).
    **Behebung:** unmögliche Daten abfangen (`Option`).
11. `PubFG/Foerderung.lean`, `zusatzJeTraeger` mit Beispiel „eine Partei mit 2 von insgesamt 8 Abgeordneten“ (`some 6000000`): Nach
    `bezeichnungMoeglich` (mindestens fünf) kann eine solche Partei keinen Träger bezeichnen. **Behebung:** unter fünf `none`, Beispiel
    anpassen (oder die Ausnahme im Docstring begründen).
12. `PresseFG/Foerderung.lean`, `tatsachenOk`: `auflage := 0, bundeslandAuflage := 6000` ist unmöglich und gilt als erfüllt.
    **Behebung:** `bundeslandAuflage ≤ auflage` verlangen (die Beispiele passen dazu).
13. `NoeHKG/Heilvorkommen.lean`, `kenntnisArzt`: `some true` allein aus der Tageszahl; Aussteller (Ärztekammer) und „fachspezifisch“ sind
    weder Eingabe noch ausgewiesene Annahme. **Behebung:** Parameter umbenennen (Tage eines fachspezifischen ÖÄK-Zertifikats) und die Annahme
    im Docstring nennen.

## Klasse 4: kleinere Unschärfen

14. `site/befunde.md`, Patientenentschädigung: Überschrift „drei Länder, drei Fristen“, der Text sagt, Tirol habe keine Antragsfrist.
    **Behebung:** „zwei Fristen“ oder neuer Titel.
15. `site/befunde.md`, Heilvorkommen: „Schweigt die Behörde auf eine Anzeige … Anerkennung oder Genehmigung“. Sbg § 6 Abs 4a betrifft einen
    Antrag, K § 18a Abs 4 ergibt „bedenkenfrei“. **Behebung:** „auf eine Anzeige oder einen Antrag … gilt … als anerkannt, genehmigt oder
    bedenkenfrei“.
16. `SbgPatEG`, Befund „Ein Verfahren verkürzt die Frist nie“: `verfahren_schadet_nie` folgt unmittelbar aus dem Zweig `| .ja => .ja` in
    `fristZ2`. Ebenso entfalten `feststehend_schlaegt_offen` (PubFG, PresseFG) und `akratopege_ohne_vollanalyse` (`rfl`) nur die Definition.
    **Behebung:** im Docstring als ausgewiesen kennzeichnen.
17. `TirPatEG`, `schweigen_ist_ablehnung`: zeigt nur „ohne jede zählende Zustimmung und ohne Vorsitz nie `.ja`“. Dass Schweigende im Nenner
    der Mehrheit bleiben, zeigen nur Beispiele. **Behebung:** Name oder Docstring enger.
18. `StmkPatEG`, Modulkopf Z. 40 „Die Funktionen mit Stichtag antworten ab dem 9. Juni 2016“: `ueberweisungRechtzeitig` antwortet erst ab
    10. Juli 2018. `hoechstbetrag_grenze` sagt „zulässig“, geprüft ist nur die Höchstgrenze.
19. `PresseFG`, `wochenwert_lesarten_verschieden`: „sobald ein zweites Tausenderpaket hinzukommt“ ist allgemein, bewiesen ist n = 2000.
    `frage_presse_wochen_offen` nennt 28 000 und 29 000, die Aussage ist nur `≠`.
20. `OoeHKG`, Befund 3 (Werbung „nur dann, wenn die Anerkennung vorliegt“): `werbung_kein_hindernis_nur_bei_allen` setzt `anerkannt = true`
    voraus und zeigt die Notwendigkeit nicht. **Behebung:** ∀-Satz `werbungStand false … ≠ .stehtNichtEntgegen`.
21. `NoeHKG`/`OoeHKG`, `altbestand_lesarten`: Docstring „eine Pflicht gibt keine“, die Aussage ist nur `≠`.
22. `strafrahmen_vor_fassung`/`_vor_2015` (fünf Länder): je ein Datum, die Befunde sagen „für frühere Taten“. Sbg-Befund sagt zudem „für den
    Betrieb ohne Bewilligung“, `strafrahmen` hat keinen Tatbestand als Eingabe.
23. `TirHKG`, Befund 2 „bei Mängeln nur eine Befugnis“: `.kann` nur, wenn alle drei Umstände vorliegen; so formulieren.
24. `Fristen.lean`, `fiktion_erledigung_nach_prueftag`: „Unmögliche Eingaben geben nie einen Stand“, bewiesen ist einer der drei Fälle.
25. `antragAbs1`/`antragRechtzeitig` (Stmk) und `fristZ2` (Sbg): Eingang vor der Kenntnis des Schadens ergibt `.ja`; `Fristen.frist` gibt in
    diesem Fall `none`. Ebenso `rueckerstattungRechtzeitig` (PubFG): Rückerstattung vor Erhalt ergibt `ja`.
26. Satznamen mehrfach vergeben (AGENTS.md verlangt projektweit eindeutige Namen; Namensräume sind verschieden):
    `feststehend_schlaegt_offen`, `erscheinungen_grenzen`, `nachweisAktuell_grenze`, `strafrahmen_vor_fassung`, `altbestand_nie_pflicht`,
    `altbestand_lesarten`.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1, 2 | Behoben. |
| 3 bis 6 | Prosa auf das Bewiesene eingeschränkt. |
| 7, 8, 9, 12, 13, 14, 15 | Behoben (Frage, schärfere Sätze, Auflagenbedingung, Annahme, Befunde). |
| 11 | Behoben: unter fünf Abgeordneten `none`. |
| 10, 16 bis 26 | Nicht geändert: ungültige Daten und Unschärfen ohne Wirkung auf ein Ergebnis; die doppelten Namen liegen in verschiedenen Namensräumen. |
