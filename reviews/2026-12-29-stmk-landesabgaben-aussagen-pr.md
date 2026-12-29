# Review Lean-Aussagen: stmk-volksrechte-gemeinde und landesabgaben-strafen-wasserverband

Nur gelesen (Diffs, einzelne Bausteine, lokaler Normtext-Zwischenspeicher), nichts gebaut, keine Webabfrage.
Klassen: 1 falsches Ergebnis, 2 inhaltlicher Mangel, 3 kleinere Modellschwäche, 4 Prosa.
Kein Fund der Klasse 1. Keine unerfüllbare Hypothese in den neuen Sätzen gefunden.
Pfade relativ zu AustrianLawLean/.

## Landesabgaben / Wasserverband

L1 (2) NOeWVTriesting/Strafen.lean, Kopf „Lesarten“: „Das Modell gibt bis zum 14. Tag `ja`, danach `offen` aus, nie `nein`.“ Der Code (`anzeigeVerpasst`) macht das Gegenteil.
Fix: „Bis zum 14. Tag `nein` (nicht verpasst), danach `ja`; nur wenn der 14. Tag kein Werktag ist, bis zum nächsten Werktag `offen`.“

L2 (2) TirAbgG/Strafen.lean, „Geltungsbeginn“: erst „Frühere Fassungen sind jetzt gelesen“, zwei Absätze später „Die früheren Fassungen … sind nicht gelesen“.
Fix: einen Absatz streichen, den zutreffenden Stand einmal nennen; „Nicht modelliert“ anpassen.

L3 (2) Köpfe NOeWVTriesting/{Gebuehren,Strafen}, {Ooe,Tir}AbgG/Strafen: interne Arbeitsartefakte im öffentlichen Repo (gespeicherte RIS-Seiten, `work/…/RIS-WANT.md`, „RIS-Auftrag“, „Der Leser hat 18 Treffer gesehen“, „Zwischenspeicher“). Die Pfade gibt es im Repository nicht; „Die Abfrage steht im RIS-Auftrag“ sagt zudem, dass die Judikaturabfrage offen ist.
Fix: Pfade und Auftragsverweise streichen; nur „Rechtsprechung: abgefragt am …, Ergebnis …“ bzw. „nicht abgefragt“.

L4 (2) TirAbgG/Strafen.lean, „Befunde“: `verkuerzung_bewirkt` gibt es nicht (Deklaration heißt `verkuerzungBewirkt`, kein Satz). Der Link-Check wird das melden; der Befund hat keinen Satz.
Fix: Satz `verkuerzungBewirkt a b c d true = true` (∀) beweisen und diesen Namen nennen.

L5 (2) NOeWVTriesting/Gebuehren.lean, „Lesarten“: „soweit … nichts anderes bestimmt ist (Eingabe) bleibt offen“. `absoluteMehrheit (ja anwesend : Nat) : Bool` hat keine solche Eingabe und kein `offen`. § 5 Abs 6 (Umlauf: einfache Mehrheit) fehlt auch unter „Nicht modelliert“.
Fix: Parameter `andereRegel` mit Ergebnis `Wertung`, oder Satzteil streichen und § 5 Abs 5/6 als nicht modelliert nennen.

L6 (2) Gebuehren.lean, `grossAnschluss`: verlangt `tarif80Cent % 41 = 0`, liefert also `none` auch bei glattem Ergebnis (z. B. Bedarf 41). Beispiel-Docstring „Stundenbedarf 3: 300 Euro je Einheit“ ist falsch: 300 Euro ist die ganze Gebühr.
Fix: `if (tarif80Cent * stundenbedarf) % 41 = 0 then some (tarif80Cent * stundenbedarf / 41)`; „300 Euro Anschlussgebühr“.

L7 (2) `anzeigeVerpasst` und Fragen/Landesabgaben `frage_triesting_anzeige`: die Fristverlängerung (§ 29 Abs 3) ist stillschweigend ausgeschlossen (Docstring: „kann den Verstoß ganz beseitigen“, aber keine Eingabe). Die Frage lautet „Ist das strafbar?“, der Satz beweist nur „Frist verpasst“ (ohne `strafbar`).
Fix: Pflichtparameter `verlaengertBis`/`verlaengert : Bool`; Antwort „Die Frist ist versäumt, wenn nicht verlängert; strafbar, soweit keine gerichtlich strafbare Handlung“.

L8 (2) Mindestumfang: NOeWVTriesting/Strafen.lean hat keinen einzigen `theorem`, Gebuehren.lean nur `stimmen_minimum`. Die `-- Modultabelle:`-Zeilen (auch Ooe, Tir) nennen in der Spalte für Sätze Definitionen (`tarifpost`, `wohnhausanlage`, `anzeigeVerpasst`, `strafbar`, `hoechstbetrag`, …).
Fix: je Modul nichttriviale Sätze (z. B. `stimmen` monoton, `verrechnungsgroesse` monoton, `fristVerpasst` monoton in `tage`) und diese in die Tabelle.

L9 (3) `frage_tirol_nachsicht`: „Ja … Verkürzung“ liest sich als Vorwurf; § 7 Abs 1 verlangt zusätzlich vorsätzliche Pflichtverletzung (Satz prüft nur `verkuerzungBewirkt`).
Fix: Antwort um „Strafbar ist das erst, wenn … (§ 7 Abs 1)“ ergänzen.

L10 (3) TirAbgG `selbstberechnet`/`ordnungVerstoss`: `ja` ohne jedes Verschulden. Der Wortlaut nennt keine Schuldform, das Modell unterstellt damit Verschulden still.
Fix: `verschulden : Wertung` als Eingabe oder im Docstring „`ja` = objektiver Tatbestand; Verschulden nicht geprüft“.

L11 (3) Unmögliche oder widersprüchliche Eingaben werden still beantwortet: `beschlussfaehig` (anwesend > mitglieder), `absoluteMehrheit` (ja > anwesend), `fristVerpasst` (`fristendeKeinWerktag = true`, `tageBisWerktag = 0` ergibt `ja`).
Fix: `Option`/`offen` für diese Fälle.

L12 (3) `wohnhausanlage`: bei einer Wohnung `none`, wenn die Tarifpost nicht durch 3 teilbar ist, obwohl kein Drittel gebraucht wird. `grossabnehmerZulaessig` prüft „Unternehmung mit größerem Verbrauch“ nicht und sagt das nicht.
Fix: Teilbarkeit nur bei `wohnungen > 1`; Annahme im Docstring.

L13 (4) Gebuehren „Befunde“: `wasserbezugsgebuehr` mit „Verringerung der Grundlage ist nicht geregelt“ begründet; `none` steht dort für einen gefallenen Zählerstand (ungültige Eingabe). `frage_triesting_wohnhausanlage`: „Ja, die Anschlussgebühr beträgt …“ auf „Wie hoch“ (das „Ja“ streichen). `fahrlaessig`-Docstring („ohne den Vorrang des § 7 Abs 1 (eine Eingabe)“) ist unverständlich. `Verstoss` (NOeWV) wird von keiner Funktion gelesen. `wertungUnd` dupliziert `Wertung.und` (verwenden).

## Steiermark, Gemeindeteil

S1 (2) StmkVolksrechteG/Versammlung.lean `eingangsmitteilung`: kennt Name/Adresse und erkennbares Begehren nicht; liefert für anonyme Eingaben eine geschuldete Mitteilung. `frage_stmk_eingangsmitteilung` sagt „Das gilt nicht für anonyme …“, was Funktion und Satz nicht tragen.
Fix: `eingabeZuBehandeln …` als Vorbedingung einbauen (`.nein` → `none`), Satz ergänzen.

S2 (2) GemeindeAbstimmung.lean `ergebnisRichtigzustellen (unrichtig) := unrichtig`: Identität mit `@key p153/abs2`; der Grenzsatz prüft nur `.ja = .ja`.
Fix: Funktion streichen und `@nicht-modelliert`, oder mit Inhalt (Ermittlungsfehler getrennt von Aufhebung nach Abs 3).

S3 (3) `eingabeZuBehandeln false` und `beschwerdeZuBehandeln false`: fehlende Adresse ergibt `.nein`; die Sätze „nicht zu behandeln“ nennen nur anonyme Eingaben (bei „allgemeiner Art“ führt das Modul denselben Schweigefall als `offen`). Name/Docstring von `stmkvolksrechteg_anonym_nie` sagen „anonym“, der Parameter ist „Name und Adresse“.
Fix: `name`, `adresse` trennen; ohne Adresse, mit Name `offen`.

S4 (3) `ergaenzungZulaessig`: Einbringen vor Zustellung und Verlautbarung ergibt `.nein`, die Schwester `ergaenzungNachEinspruchZulaessig` in derselben Lage `.offen` (Text nennt keinen Beginn).
Fix: auch hier `offen`, oder den Unterschied in „Lesarten“ begründen.

S5 (4) `zettel_widerspruch_ungueltig`: Docstring „gleich was sonst darin liegt“, Satz sind sieben Einzelfälle.
Fix: ∀-Satz (`some true ∈ z → some false ∈ z → kuvert z = .ungueltig`) oder Docstring „zum Beispiel“.

S6 (4) `beschluss_gilt_grenze`: „die Zahl der Stimmberechtigten spielt keine Rolle“ kann der Satz nicht sagen (kein solcher Parameter). Fix: Halbsatz streichen.

S7 (4) Befunde/Modultabelle führen Entfaltungen als Ergebnisse: `ohne_gemeinderatsbeschluss_keine_abstimmung` (Eingabe `false` → `nein`), `stmkvolksrechteg_anonym_nie`, `gemeinderat_braucht_keine_unterschriften`, `zwei_fragen_unzulaessig`. Die Hälfte „Unterfragen nicht“ steht nur in einem `example`; „hilft auch die nötige Zahl an Unterschriften nicht“ (`fertig_genehmigtes_projekt`) hat keine Unterschriften in der Aussage.
Fix: Docstrings „entfaltet die Definition“, Befundtexte kürzen; in der Modultabelle stattdessen `schwelle…`-Sätze.

S8 (4) `punktAufzuklaeren` ist nur `Wertung.nicht`; „bleibt der Rest aufzuklären“ sagt keine Aussage. Fix: „je Punkt gerechnet“ oder Listenfunktion mit Satz. `befragungGegenstandZulaessig`: die Bauprojekt-Sperre wirkt auf jeden Gegenstand; Docstring ergänzen „außerhalb von Bauprojekten ist `alleBeschluesseGefasst = .nein` zu setzen“ oder eigener Parameter.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| alle | Die Funde sind in den beiden Berichten zum selben Paket miterledigt (Zeilen L1 bis L13 und S1 bis S8). |
