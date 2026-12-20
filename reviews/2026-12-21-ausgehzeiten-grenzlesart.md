# Review: Ausgehzeiten, Lesart „Grenzminute verboten“ (`Jugendschutz/AusgehzeitenGrenzlesart.lean`)

Gelesen: das neue Modul `AustrianLawLean/Jugendschutz/AusgehzeitenGrenzlesart.lean`, die zwei neuen Fragen am Ende von `AustrianLawLean/Fragen/JugendschutzAusgehzeiten.lean`, die geänderte Kopfzeile in `AustrianLawLean/Jugendschutz/Ausgehzeiten.lean` sowie die Änderungen an `site/befunde.md`, `site/module.md` und `AustrianLawLean.lean`. Gebaut: `lake build AustrianLawLean.Jugendschutz.AusgehzeitenGrenzlesart --wfail` und `…Fragen.JugendschutzAusgehzeiten --wfail` laufen durch; `python3 tools/module_erzeugen.py --pruefen` meldet OK. Kein RIS-Zugriff; das Modul zitiert keinen Gesetzestext, die Zahlen hängen an `erlaubteZeit_minuten`.

## Befunde

Klasse 1 (falsches Recht): keine. Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp): keine.

Prüfung 1 (Grenzminuten): `istGrenzminute` stimmt mit den Rändern von `erlaubteZeit_minuten` überein. Standard: unter 14 Jahren 300 und 1380, 14 und 15 Jahre 300 und 60. Oberösterreich: unter 14 Jahren 300 und 1320, 14 und 15 Jahre 300 und 0 (dort `t.minute = 0` als Rand). Salzburg: unter 12 Jahren 300 und 1260, 12 und 13 Jahre 300 und 1380, 14 und 15 Jahre 300 und 60. Ab 16 Jahren gibt es keine. Der Satz `erlaubteZeitStreng_minuten` beweist das mit echten Ungleichungen für alle neun Länder; die Zahlen der Landesmodule sichert `erlaubteZeit_minuten` (Entfaltung der Landesmodule). Eine Mutation einer Zahl in `istGrenzminute` bricht `erlaubteZeitStreng_minuten`, die Sätze sind also nicht redundant. Prüfung 3: `streng_trennt_standardgruppe` ist ausdrücklich als Beispiel („Lesart gemischt, nur ein Wert“) gekennzeichnet; die Zuordnung Wien „erlaubt“ und Tirol „verboten“ folgt dem Kopf von `Ausgehzeiten.lean` (Wien beschreibt die erlaubte Zeit, Tirol die verbotene).

1. **Klasse 3, `site/befunde.md` (neuer Eintrag „Auch bei „Grenzminute verboten“ bleiben Ordnung und Monotonie der Ausgehzeiten“) behauptet „nicht gegeneinander ordenbar“ für die strenge Lesart.**
   Das Modul beweist nur `streng_ooe_strenger_als_standard`, `streng_salzburg_strenger_als_standard` und `streng_laender_gleich_gdw`; ein Satz „Oberösterreich und Salzburg unvergleichbar“ in der strengen Lesart fehlt (das Gegenstück zu `ooe_salzburg_unvergleichbar`). Die Aussage stimmt im Modell (13 Jahre 22:30 Uhr: Salzburg erlaubt, Oberösterreich nicht; 11 Jahre 21:30 Uhr: umgekehrt), ist aber hier nicht bewiesen. Vorschlag: einen Satz `streng_ooe_salzburg_unvergleichbar` (zwei `decide`-Werte) ergänzen oder die Wendung im Befund streichen. Der Befund im Modulkopf selbst sagt es richtig (nur „strenger als“).

2. **Klasse 4, Fragen `frage_grenzminute_verboten_aelter_nie_strenger`, Antwort: Das Beispiel „23:00 Uhr ist mit 13 Jahren Grenzminute und damit verboten, mit 14 Jahren erlaubt“ gilt nicht in jedem der neun Länder.**
   `Fragen/JugendschutzAusgehzeiten.lean`, die Antwort folgt auf „in jedem der neun Länder“. In Oberösterreich liegt der Rand mit 13 Jahren bei 22:00 Uhr, 23:00 Uhr ist dort ohnehin verboten (auch in der einheitlichen Lesart), und mit 14 Jahren ebenso (Rand 0:00 Uhr); in Salzburg ist 23:00 Uhr mit 13 Jahren Grenzminute, mit 14 aber erlaubt. Das Beispiel gilt für die sieben Länder der Standardgruppe (`streng_grenze_wandert`). Ebenso der Satz in der Frage („zum Beispiel 23:00 Uhr bei Kindern unter 14“). Vorschlag: „in den sieben Ländern der Standardgruppe“ ergänzen. Der Allsatz selbst (Hypothese erlaubt mit 12, Schluss erlaubt mit 15) ist im Wortlaut richtig und bewiesen.

3. **Klasse 4, Hausstil der Zitate: „…“ für eigene Wörter und Lesartnamen.**
   `AusgehzeitenGrenzlesart.lean` (Kopf, Modultabelle, Docstrings: „Grenzminute verboten“, „erlaubt“, „verboten“, „nicht bewiesen“ im Kopf von `Ausgehzeiten.lean`), ebenso `Fragen/JugendschutzAusgehzeiten.lean` und `site/befunde.md`. Nach AGENTS.md 3.2 steht „…“ nur für den Wortlaut einer Norm, eigene Wörter und Begriffe stehen in ‚…‘. Das Gate stört sich offenbar nicht daran (es bleibt beim Bestand der alten Dateien, `Ausgehzeiten.lean` schreibt ebenso), es ist also eine Stilfrage. Vorschlag: ‚Grenzminute verboten‘ usw. in den neuen Texten; der Bestand zieht bei Berührung nach.

4. **Klasse 4, `streng_gdw` steht in der Modultabelle als Beispielsatz, ist aber ausgewiesen eine Entfaltung.**
   Die Zeile `-- Modultabelle:` nennt `streng_gdw`; sein Docstring sagt „Ausgewiesen (Entfaltung der Definitionen)“, und AGENTS.md 3.2 verlangt, dass solche Sätze nicht als Schlüsselsatz in der Modultabelle stehen. Im Befund steht er ebenfalls als erster Punkt („Der Unterschied liegt genau an den Grenzminuten“). Vorschlag: aus der Tabelle nehmen (z. B. durch `erlaubteZeitStreng_monoton`, `streng_laender_gleich_gdw` und `streng_grenze_wandert` ersetzen) und im Befund als Entfaltung kennzeichnen.

5. **Klasse 4, Name `streng_trennt_standardgruppe` sagt mehr als der Beweis.**
   Bewiesen ist ein einziger Wert (Wien 13 Jahre 23:00 Uhr erlaubt, Tirol verboten). Der Docstring sagt das („nur ein Wert“), der Name klingt wie ein Satz über die Gruppe. Vorschlag: `streng_gemischt_beispiel` o. Ä.; der Satz „zerfällt“ im Docstring in „unterscheiden sich dort“ ändern.

## Zusammenfassung

Funde: Klasse 1: 0. Klasse 2: 0. Klasse 3: 1 (Fund 1). Klasse 4: 4 (Funde 2 bis 5). Die Grenzminuten stimmen mit `erlaubteZeit_minuten` überein, `streng_trennt_standardgruppe` ist als gemischtes Beispiel ehrlich gekennzeichnet, im Modul stehen keine Gesetzeszitate und keine Wertungen mit stillen Defaults.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3: Oberösterreich und Salzburg in der strengen Lesart nicht ordenbar, ohne Satz | Satz `streng_ooe_salzburg_unvergleichbar` in `Jugendschutz/AusgehzeitenGrenzlesart.lean` ergänzt, in Kopf und Modultabelle genannt |
| Klasse 4: Beispiel 23:00 Uhr nur für die Standardgruppe | Frage in `Fragen/JugendschutzAusgehzeiten.lean` nennt „Standardgruppe, nicht Oberösterreich“ |
| Klasse 4: „…“ für eigene Begriffe | auf ‚…‘ umgestellt in Modul und Fragen |
| Klasse 4: `streng_gdw` als Beispielsatz in der Modultabelle | durch `streng_ooe_salzburg_unvergleichbar` ersetzt |
| Klasse 4: Name `streng_trennt_standardgruppe` | umbenannt in `streng_beispiel_gemischte_lesart` |
