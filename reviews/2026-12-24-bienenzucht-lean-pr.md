# Review: Lean-Aussagen zu den Bienenständen in sechs Ländern (24. 12. 2026)

Geprüft: Sätze, Definitionen und Docstrings der sechs `Bienenstand.lean`, `Grundlagen/Mindestabstand.lean`, `Fragen/Bienen.lean` und die
Zeile in `site/befunde.md`, gegen die RIS-Texte. Kein Code geändert, kein Build. Klassen: 1 falsches Ergebnis, 2 Randfälle, 3 Prosa, 4 Stil.

Kein Fund der Klasse 1. Die Zahlen stimmen mit den Texten überein; jedes gebaute `offenZwischen` hat `unten ≤ oben`. Keine widersprüchlichen
Voraussetzungen, kein ungelesener Parameter; alle Fragen beginnen mit Ja, Nein oder Offen.

## Klasse 2

* **L1 Vereinbarung oder Zulassung erlaubt jeden Abstand.** `BgldBZG` `wanderHausRegel`: `genuegt (wanderHausRegel ⟨false,false,true⟩) 0 =
  some true`, obwohl § 9 Abs 4 nur „geringere Abstände“ zulässt, die der Bürgermeister bestimmt (Annahme (4): ‚wird nicht gerechnet‘). Die
  Steiermark gibt beim Bescheid `offen`, Oberösterreich führt die Zahl. Ebenso bei Vereinbarung, Zustimmung oder Gestattung (alle Länder):
  Nirgends steht, dass das `Bool` ‚über den geprüften Abstand vereinbart‘ heißt; nur `frage_bgld_wander_vereinbart` nennt das als Annahme,
  der Satz bildet es nicht ab. Fix: Bedeutung in den Docstrings der Felder festlegen; § 9 Abs 4 als `offenZwischen 0 600`.
* **L2 `OoeBZG` `heimRegel`, sensibel ohne Aufstellung:** `offenZwischen 0 50` liest `vereinbart` und `bewilligt` nicht. Mit Vereinbarung
  ergibt jede Lesart ‚ja‘, mit Bescheid über 20 m ist ab 20 m ‚ja‘ sicher; das Modell gibt `none`.
* **L3 `OoeBZG` `heimRegel`, Bescheid unter 3 m:** `.offen`, obwohl ab dem Grundabstand jede Lesart genügt. Ein Bescheid über dem Grundabstand
  (`some 12`, `ooe_bescheid`) ist eine unmögliche Eingabe und liefert still 10 m.

## Klasse 3

* **L4** `KtnBiWG`, Befund ‚Zustimmung nimmt die Wanderzahlen weg‘: `ktn_wander_zustimmung` beweist das nur für `wanderWanderRegel`, nicht für
  die 300 und 500 m (`wanderHeimRegel`; dafür kein Satz).
* **L5** `StmkBZG`, Befunde: ‚500 m … 1000 m … außer bei Einverständnis‘ verweist auf `stmk_wander_mono` (nur Monotonie); richtig ist
  `stmk_wander_500_1000`. Die Ausnahmen zu den 7 m stehen in `stmk_ausnahmen`, nicht in `stmk_heim_sieben`.
* **L6** `frage_bgld_wander_vereinbart`: ‚Ja … nach § 9 zulässig‘ sagt nicht, dass § 9 Abs 1 Satz 2 (‚genügend weiter Abstand‘) ungeprüft ist.
  Besser ‚Ja, die 600 m stehen nicht entgegen‘ mit diesem Vorbehalt.
* **L7** `TirBWG`, Befund ‚nie weniger Abstand‘: `tirol_stand_mono` gilt nur für `standRegelNeu` ohne Vereinbarung und ohne Übergangsrecht.
  `tirol_altbestand_sechzig`, ‚Unter 60 Stöcken wirkt Abs 6 nicht‘: bei 59 geben alte und neue Fassung dieselben 200 m, der Satz zeigt nichts.
* **L8** `site/befunde.md`: ‚andere Bienenstände‘ ist zu weit; § 8 Abs 1 schützt besiedelte Heimbienenstände und rechtmäßig aufgestellte
  Wanderbienenstände.

## Klasse 4

* **L9** Modultabelle nennt Sätze, die nur die Definition entfalten oder Grenztage ausrechnen: `bgld_heim_zahl`, `stmk_bescheid_offen`,
  `ktn_stichtag`. Auch `bgld_verkehrsweg_trotz_zustimmung` stellt nur zwei unabhängige Regeln nebeneinander.
* **L10** Allgemeine Sätze ohne anwendendes `example`: `ktn_heim_stufen`, `ktn_wander_zustimmung`, `vbg_altplatz`.
* **L11** Namen sagen mehr als die Sätze: `ktn_reduktion_nur_mit_wertung` (die 3-m-Höhe ist gerade offen),
  `vbg_wander_vierhundert_genuegt_nicht` (bei `.nein` genügen 400 m). `verkehrswegRegel` (`StmkBZG`): Docstring nennt ‚Wanderbienenstände‘ nicht.

## Erledigung

| Fund | Behoben |
|---|---|
| L1 | `Abstandsregel.ohneMindestzahl`: eine Vereinbarung oder Zustimmung muss den geprüften Abstand decken. Die Zulassung nach § 9 Abs 4 Bgld ist offen zwischen 0 und 600 m. |
| L2, L3 | `OoeBZG.Bienenstand.heimRegel` geändert wie in L2 beschrieben; Bescheid unter 3 m offen zwischen Bescheid und Grundabstand; ein Wert über dem Grundabstand erhöht ihn nicht (Docstring). |
| L4 | Neuer Satz `ktn_wander_heim_zustimmung`. |
| L5 | Befunde der Steiermark nennen `stmk_ausnahmen` und `stmk_wander_500_1000`. |
| L6 | Frage um die nicht geprüfte Regel des § 9 Abs 1 Satz 2 ergänzt. |
| L7 | Befund zu Tirol auf die heutige Fassung ohne Vereinbarung und Übergangsrecht eingeschränkt; Docstring zu 59 Stöcken berichtigt. |
| L8 | `site/befunde.md` nennt die geschützten Stände. |
| L9 | Reine Ausrechnungen aus den Modultabellen genommen. |
| L10 | Beispiele zu `ktn_heim_stufen`, `ktn_wander_zustimmung`, `vbg_altplatz`. |
| L11 | Umbenannt in `ktn_reduktion_mit_hindernis` und `vbg_wander_vierhundert_und_beeintraechtigung`; Docstring zu `verkehrswegRegel` (Steiermark) ergänzt. |
