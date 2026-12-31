# Review: Tiroler Krisen- und Katastrophenmanagementgesetz 2025 (`TirKKMG`, Fragen), vor dem PR

Frische semantische Prüfung: zuerst Gesetzestext (RIS-Auszug), Fragen und Grenztage, dann Modell. Ohne RIS-Abfragen und ohne `lake build`.

## Ergebnis

Alle acht Fragen und die Grenztage (1. 4. 2026, 10. 6. 2026 offen, 1. 3. 2028, 60/61 Minuten, 8 Stunden/101 Personen) stimmen
in den geprüften Sachverhalten mit meiner eigenen Lösung überein. Die Gesetzeszitate sind wörtlich. Die Angabe zu `LTI40056622`
(ab 1. 1. 2027 nur lit e neu) trifft zu. Die frühere Fassung von § 26 Abs 2 und 4 ist richtig beschrieben.

## Klasse 1 (falsches Ergebnis)

1. `TirKKMG.Kraefte.widerrufPflicht` (mit `bestellbar`, Feld `Person.andereEinsatzleitung`): Für ein rechtmäßig bestelltes Mitglied
   der Einsatzleitung, das (später) auch einer anderen Einsatzleitung angehört, ergibt
   `widerrufPflicht .einsatzleitung ⟨.ja, .ja, false, false, true⟩ = .ja`. § 4 Abs 4 verbietet aber nur die Bestellung zu einer
   **weiteren** Einsatzleitung. Bei der ersten Bestellung ist keine Voraussetzung „nachträglich weggefallen“ (§ 6 Abs 3); die zweite
   war von Anfang an unzulässig. Nach dem Modell wären beide Bestellungen zu widerrufen.
   Vorschlag: `widerrufPflicht` wertet `andereEinsatzleitung` nicht aus oder gibt dort `.offen`; dazu ein Beispiel.

## Klasse 2 (falsche Behauptung in der Prosa)

2. `Fragen.KatastrophenplaeneTirol.frage_tir_grossschaden`: „Mit 101 Personen wäre es eines.“ Die Frage nennt nur einen „Einsatz“.
   § 2 Abs 3 verlangt eine **Katastrophe** mit Schadenslage; der Satz setzt `istKatastrophe = .ja` still voraus.
   Vorschlag: in der Frage „Einsatz bei einer Katastrophe“.
3. `frage_tir_lawinenkommission_antrag`: „Den Ersatz schuldet die Gemeinde“, gefragt ist aber nur „ohne bei der Gemeinde angestellt
   zu sein“. § 26 Abs 2 Schlussteil schließt auch ein Dienstverhältnis zu einem Unternehmen im Eigentum der Gemeinde aus (das Modell
   führt das richtig). Vorschlag: die Frage entsprechend ergänzen.

## Klasse 3

4. `TirKKMG.Stufen` („Nicht modelliert“) und Prüfblatt (§§ 21 bis 23 „no effect“): § 21 Abs 4 wirkt auf die Antwort von `behoerde`.
   Bei Gefahr im Verzug kann die Bezirkshauptmannschaft bei örtlichen und bezirksüberschreitenden Katastrophen, die Landesregierung
   bei örtlichen und gemeindeüberschreitenden selbst Maßnahmen verfügen, bis die zuständige Behörde einschreitet. Die Ausnahme wird
   nirgends genannt. Vorschlag: unter „Nicht modelliert“ bei § 3 aufnehmen. §§ 1 und 29 (ebenfalls nachgelesen): „no effect“ trägt.
5. `frage_tir_polizei`: Die Antwort gibt den Ausschluss als Wortlaut ohne „weiteren“ und als gesichert wieder. `TirKKMG.Kraefte`
   führt ihn als Lesart mit Gegenlesart (`bestellbarGegenlesart`). Vorschlag: ein Halbsatz „nach der Lesart des Modells“.

## Klasse 4

- `TirKKMG.Kraefte`: Titel und Fassungszeile nennen § 15, „Nicht modelliert“ führt § 15 ganz auf.
- `TirKKMG.Notfallplaene.ueberpruefungUeberfaellig`: Bei wesentlicher Änderung schon am selben Tag „überfällig“ (`.ja`). § 12 Abs 8 und
  § 13 Abs 4 nennen dafür keine Frist; „fällig“ wäre gedeckt.
- „erlaubt“ (`Strafen`, `tatbestand`) und „zu spät“ (`Verguetung`, `antrag_jahr_grenze`) stehen in „…“, sind aber keine Normzitate
  (Hausstil: ‚…‘).
- `lagebild_dauer_grenze`: Für Eisenbahn, Strom und Kommunikation fehlt die 60-Minuten-Seite, die der Docstring mitnennt.

## Erledigung

- 1: behoben (`widerrufPflicht` bei zwei Einsatzleitungen `offen`, mit Beispiel)
- 2, 3, 5: Fragen ergänzt
- 4: § 21 Abs 4 unter „Nicht modelliert“ und im Prüfblatt
- Klasse 4: Anführungszeichen geändert; Fassungszeile § 15, „überfällig“ und das fehlende Grenzbeispiel nicht geändert (ohne Wirkung auf ein Ergebnis)
