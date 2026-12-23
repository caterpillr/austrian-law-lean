# Review: `Grundlagen.AbwaegungAusgleich` (Ausgleich im beweglichen System, Issue #396)

Geprüft: das neue Modul, die zwei neuen Fragen in `Fragen/Wertung.lean` und die neue Kopfzeile in `Grundlagen/Abwaegung.lean`.
Die drei Dateien bauen; Gegenbeispiele unten mit einer Testdatei nachgerechnet. Ohne RIS (Rechtssatz-Wortlaut nur gegen `Grundlagen.Abwaegung`).
Klassen: 1 falsches Ergebnis, 2 Aussage zu weit oder Modellteil ungeprüft, 3 Beleg-, Test- oder Gate-Lücke, 4 Prosa.

Klasse 1: nichts gefunden. Die Antworten ‚Nein‘ und ‚Offen‘ stimmen. Beispiel, Spiegelbeispiel und Zertifikatsbedingungen nachgerechnet.
Die erfundenen Fälle sind gekennzeichnet, die Voraussetzungen von `ausgleich_ja`, `ausgleich_nein` und `monoton_einig_gdw` sind erfüllbar.

## Klasse 2

1. **Ohne verträgliche additive Regel sind die Zertifikatssätze leer, und das steht nirgends** (Modulkopf ‚Zwei Annahmen‘, `ausgleich_ja`,
   `ausgleich_nein`). Verträglichkeit mit einer additiven Regel ist strenger als mit einer monotonen. Gegenbeispiel: `tausch` und dazu
   „`tauschNeu`, nein“. Die Abwägung ergibt `nein` (gedeckt), es gibt keine verträgliche additive Regel über `alleFaktoren`, aber das
   Zertifikat für „ja“ aus `beispiel_ausgleich` (mit den drei alten Präjudizien) besteht weiter. ‚Jede verträgliche additive Regel sagt ja‘
   gilt dann nur, weil es keine gibt. Beim monotonen Teil ist der Vorbehalt genannt. Abhilfe: im Kopf und in den beiden Docstrings
   sagen, dass ein Zertifikat nur etwas besagt, wenn es eine verträgliche additive Regel gibt; das Gegenbeispiel als Satz aufnehmen.
2. **Faktoren außerhalb von `U` werden ignoriert** (`AusgleichJa`, `AusgleichNein`, `ausgleich_ja`, `ausgleich_nein`). Beispiel:
   `AusgleichJa [faktor .ueberrumpelung] [faktor .ueberrumpelung, faktor .eigeninteresse] [[faktor .ueberrumpelung]] [] 1` gilt, der
   Gegenfaktor Eigeninteresse zählt nicht. Der Kopf erwähnt `U` nicht. In der Anwendung ist `alleFaktoren` der ganze Katalog (alle acht
   Kriterien mit ihrer Katalogrichtung), die Beispiele sind also nicht betroffen. Abhilfe: ein Satz im Kopf und bei den Hauptsätzen
   (‚Regeln über die Faktoren `U`; was nicht in `U` steht, zählt nicht‘).

## Klasse 3

3. **Das Zitat-Gate schlägt fehl** (`verify/zitate_gate.py`): 7 Fehlzitate in `Grundlagen/AbwaegungAusgleich.lean` bei Bestand 0 (Zeilen
   30, 31, 43 und bei `spiegel`). Eigene Wörter stehen in „…“. Abhilfe: ‚…‘; „je weniger … umso geringer“ (RS0107723) als »Je weniger« und
   »umso geringer« hinter der RS-Nummer. Dieselbe Form steht in der Frage `frage_tausch_der_umstaende` (dort vom Gate nicht gemeldet).
4. **Erzeugte Dateien fehlen** (`python3 tools/module_erzeugen.py --pruefen`): Import in `AustrianLawLean.lean` und Zeile in
   `site/module.md` sind nicht da.

## Klasse 4

5. `punkte`: Der Docstring sagt, ein doppelt genannter Faktor im Fall zähle einmal. Richtig; in `U` doppelt genannt zählt er aber zweimal
   (`punkte (fun _ => 1) [x, x] [x] = 2`). Die Sätze bleiben wahr. Abhilfe: im Docstring ergänzen.
6. `frage_tausch_der_umstaende`, Antwort: „es gibt eine Regel, die zu allen drei passt und ihn verneint“ und danach „sagt jede passende
   Regel sittenwidrig“ widersprechen sich für Leser. Bewiesen ist eine **monotone** Regel; so benennen (‚eine Regel, bei der ein Umstand in
   seiner Richtung nie schadet‘).
7. Kopf: Der Befund ‚Dominanz ist vollständig für die Monotonie‘ nennt die Voraussetzung nicht (es gibt eine monotone, verträgliche
   Regel). Im Abschnitt ‚Zwei Annahmen‘ fehlt nach „`abwaegung` ist genau dann `ja` oder `nein`“ das ‚wenn alle so entscheiden‘.
8. RS0023237 betrifft die Pistensicherungspflicht (so in `Grundlagen.Abwaegung`). Das neue Modul und seine Modultabelle stützen den
   Ausgleich bei der Familienbürgschaft darauf, ohne die Übertragung als Analogie zu nennen. Für die Bürgschaft nennt RS0113490 selbst ein
   bewegliches System. In der Modultabelle fehlt bei Additivität das Wort ‚Lesart‘.
9. `n3_bleibt_offen`: Beide Zeugen geben dem Eigeninteresse das Gewicht 0 (`Nat` lässt das zu, der Faktor zählt dann nicht). Der Befund
   gilt auch mit lauter positiven Gewichten (etwa Überrumpelung 5 bzw. 1, Eigeninteresse 3, sonst 1, Schwelle 0); solche Zeugen wären
   überzeugender.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Kopf nennt, dass die Zertifikatsätze ohne verträgliche additive Regel nur leer gelten; neuer Satz `vierter_nicht_additiv` (monoton erklärbar, additiv nicht). |
| 2 | Kopf, „Nicht modelliert“: Faktoren außerhalb von `U` zählen nicht und werden nicht geprüft; die Anwendung verwendet `alleFaktoren`. |
| 3 | Eigene Wörter und erfundene Fälle stehen in ‚…‘, die Stellen aus RS0107723 in »…«. `verify/zitate_gate.py` meldet für das neue Modul und die Fragendatei nichts. |
| 4 | `AustrianLawLean.lean` und `site/module.md` mit `tools/module_erzeugen.py` erzeugt. |
| 5 | Docstring von `punkte` ergänzt. |
| 6 | Antwort von `frage_tausch_der_umstaende` neu gefasst: erst monotone, dann zusammenzählende Regeln. |
| 7 | Kopf nennt die Voraussetzung (monotone, verträgliche Regel) und den Zusatz ‚wenn alle so entscheiden‘. |
| 8 | Übertragung von RS0023237 auf die Bürgschaft als **Analogie** gekennzeichnet, Verweis auf RS0113490; Modultabelle nennt ‚Lesart‘. |
| 9 | `n3_bleibt_offen` mit Zeugen, die allen Faktoren ein positives Gewicht geben. |
