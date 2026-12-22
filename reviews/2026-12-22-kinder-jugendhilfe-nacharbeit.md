# Semantische Prüfung: Kinder- und Jugendhilfe (B-KJHG §§ 37, 39, 41, 44; WKJHG §§ 33, 36; K-KJHG §§ 4, 48; Fall, Fragen)

Geprüft gegen die zwischengespeicherten RIS-Texte, ohne neue Abrufe und ohne Lean-Lauf. Unabhängige Gegenprüfung durch ein Modell.

## Klasse 2: direkte Widersprüche

**F1. „wenn“-Lesart: Prosa sagt „offen“, Code sagt „ja“.** `WKJHG/JungeErwachsene.lean` und `KKJHG/JungeErwachsene.lean`,
`hilfeMoeglich`, `wkjhg_ohne_erziehungshilfe`, `kkjhg_ohne_erziehungshilfe`, Abschnitt `## Lesarten`.
Der Kopf sagt: ohne Erziehungshilfe „mit `nurWenn = ja` ‚nein‘, sonst ‚offen‘“. Tatsächlich ergibt `nurWenn = nein` bei zwei
bejahten Wertungen `ja` (`nicht w`). Auch in der Sache trägt das „ja“ nicht: Ist „wenn“ nur eine hinreichende Bedingung, folgt aus
ihrem Fehlen weder „nein“ noch eine Befugnis; § 33 Abs 1 bzw. § 48 Abs 1 schweigt dann.
Vorschlag: ohne Erziehungshilfe nur `nein` (bei `nurWenn = ja`) oder `offen`; Sätze und Docstrings angleichen.

**F2. Derselbe „wenn“-Satz wird zweierlei gelesen.** Dieselben Dateien, `wkjhg_dringend_nein`, `kkjhg_dringend_nein`.
Abs 1 lautet „wenn … Erziehungshilfen gewährt wurden [Kärnten: werden] und dies … dringend notwendig ist“: beide Bedingungen
hängen am selben „wenn“. Für die Erziehungshilfe ist offen, ob sie notwendig ist; bei `dringendNotwendig = .nein` steht dagegen
hart „nein“, ohne dass eine Lesart genannt wird. (`weiter_nein` ist gedeckt: Abs 2 sagt „nur solange“.)
Gegenbeispiel: 19 Jahre, Zustimmung, keine Erziehungshilfe, `nurWenn = .nein` ergibt „ja“; dieselbe Lage mit Erziehungshilfe,
aber nicht dringend notwendig, ergibt „nein“.
Vorschlag: beide Bedingungen gleich behandeln, entweder beide als notwendig (benannte Lesart, `nurWenn` entfällt; dann ändert
sich `frage_wien_ohne_erziehungshilfe_offen` samt Antwort) oder `nurWenn` auf beide anwenden.

## Klasse 3: überzogene Behauptung

**F3. `rueckwirkendMoeglich` prüft nur das Zeitfenster.** `WKJHG/JungeErwachsene.lean`.
Der Docstring fragt „Kann am Tag … Kostenersatz … verlangt werden?“, `ja` prüft aber weder „tatsächlich geleistet“ noch „im
Stande“ (§ 36 Abs 1 Satz 1, nicht modelliert). Liegt `geltendmachung` vor `leistung`, ist das Ergebnis ebenfalls `ja`, obwohl
noch nichts geleistet ist. Vorschlag: Docstring auf „liegt im Rückwirkungszeitraum“ beschränken und den Fall
`geltendmachung < leistung` abfangen oder als nicht geprüft ausweisen.

## Klasse 4: kleinere Unschärfen

**F4.** `Fragen/JungeErwachsene.lean`, `frage_wien_ohne_erziehungshilfe_offen`: Der Fragetext nennt nur „dringend notwendig“,
eingesetzt ist auch `weiterNotwendig := ja`. Das widerspricht dem Dateikopf („nur dort als ja …, wo der Fragetext das sagt“).

**F5.** `WKJHG/JungeErwachsene.lean`, `## Befunde`, erster Punkt: „Wer 21 ist oder war“ (besser „das 21. Lebensjahr vollendet
hat“), und `wkjhg_keine_hilfe_ab_21` steht zweimal.

**F6.** `BKJHG/Verfahren.lean`, `## Modell` zu § 44: „der Widerruf der Zustimmung nur bei dem Träger, der … beurkundet hat“ liest
sich als „sonst nein“; `beurkundung` und `## Befunde` sagen „offen“.

**F7.** `BKJHG/Mitteilung.lean`, `entsprichtAbs1Und4`: „entspricht den Vorgaben“ der Abs 1 und 4, ohne den in Abs 1 genannten
Empfänger (örtlich zuständiger Träger). Unter „Nicht modelliert“ steht er; der Docstring der Funktion sollte das mitsagen.

## Ohne Fund

* § 37: Rollen Z 1 bis 6 und Abs 3 Z 1 bis 3, Abs 1a, „zumindest zwei“, Abs 4, Abs 5 (nur Abs 1 und 3) entsprechen dem Wortlaut.
* §§ 39, 41, 44 B-KJHG: Aufzählungen und und/oder stimmen; Einkommenshöhe und Widerruf beim anderen Träger bleiben offen.
* § 4 Z 2 und Z 6 K-KJHG sowie die Altersgrenzen 17/18 und 20/21 stimmen.
* Nachgerechnet: 1. 3. 2026 ist Sonntag, 3. 3. 2026 Dienstag, 28. 2. 2028 Montag, 2028 ist Schaltjahr. Alle sieben Ergebnisse in
  `rueckwirkend_grenze` und `rueckwirkend_schalttag` folgen aus den drei Zählweisen.
* Fall 1.30 und `Fragen/Kinderschutz.lean`: Ja, Nein und Offen decken sich mit den Sätzen; die Annahmen sind genannt.

## Erledigung

| Fund | Erledigt |
|---|---|
| F1 | `hilfeMoeglich` (Wien, Kärnten): Fehlt eine Bedingung des Abs 1, ist das Ergebnis mit `nurWenn = ja` „nein“, sonst „offen“; nie „ja“. |
| F2 | Die Lesart gilt jetzt für beide Bedingungen des Abs 1; neuer Satz `…_dringend_nicht_notwendig`, `…_dringend_nein` mit Voraussetzung `nurWenn = ja`. |
| F3 | Docstring von `rueckwirkendMoeglich`: nur das Zeitfenster, Geltendmachung nicht vor der Leistung vorausgesetzt. |
| F4 | Fragetext nennt „solange nötig“. |
| F5 | Befund sprachlich berichtigt, doppelte Nennung entfernt. |
| F6 | Kopf von `BKJHG/Verfahren`: anderer Träger „offen“. |
| F7 | Docstring von `entsprichtAbs1Und4` nennt den nicht geprüften Empfänger. |
