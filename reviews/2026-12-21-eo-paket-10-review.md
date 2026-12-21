# Review EO Paket 10 (PR #1220, Kopf 29b91b62 auf main 82335c9b)

## Befunde

keine (weder Klasse 1 noch 2 noch 3). Zwei Anmerkungen der Klasse 4, nicht blockierend:

1. (4) `Edikt167.zeugen176` / `vorschuss176` (Edikt167.lean:729, 737) sind wörtliche Kopien von `Schaetzung140.zeugen141` / `vorschuss141` (Schaetzung140.lean, neu). Der Brückensatz `zeugen176_wie_141` (Edikt167.lean:1041) gilt für alle Eingaben (`cases` über `Ausgang` und alle Bool, dann `decide`) und ist keine Funktion mit festem Ergebnis; er prüft aber nur, dass beide Kopien gleich geblieben sind. Wäre eine Definition die andere, entfiele der Satz; als Gleichheitswächter ist er vertretbar.
2. (4) `Zuschlag182.versagungsrekurs187` (Zeile 696): Das Ergebnis `besteht` bei fehlendem Widerspruch bezieht sich nur auf den Rekursgrund (Abs 3 Satz 1). Wer den Rekurs einlegen darf, regelt Satz 1 nicht; der Docstring fragt nur nach dem Grund, das ist so in Ordnung. Wer die Funktion später als Befugnis liest, würde überlesen, dass die Rekurslegitimation offen ist. Ein Hinweis im Docstring wäre sinnvoll.

## Werkzeuge

* **stellen** (`--streng`, alle vier Module): `88/88 Absätze, 149/149 Sätze zugeordnet; 0 Fehler, 0 Warnungen`. Die zwei `@nicht-modelliert` (Termin177.lean:139 `p179/abs2/satz2`, Zuschlag182.lean:242 `p184/abs1/z7/satz2`) sind reine Aufhebungsvermerke ohne Normtext: tragen.
* **hinweise** (vier Module): 0 Fehler, 0 Hinweise, 159 Rechtssatz-Zitate geprüft, 0 nicht prüfbar. Auch `Schaetzung140`: 0 Hinweise, 67 Zitate. Eigener Skriptlauf über alle Docstrings (Namen von Parametern und Feldern in Backticks): 0 Treffer. Schlusssatz „Keine Rechtsauskunft. Siehe README.“ in allen vier Modulen vorhanden.
* **mutiere**: Kein MUTBERICHT; ich habe das Werkzeug nicht neu laufen lassen (Auftrag: nur gezielt). Die Modulköpfe nennen die Läufe des Agenten (`-j 1`): Termin177 184/149 gültig/141 getötet/8 überlebt; Edikt167 210/184/176/8; Zuschlag182 81/62/53/9, Nachlauf 59/48/48/0, danach 6 Überlebende bei sechs Definitionen; Verwaltung188 155/114/101/13, Nachlauf 27/15/14/1; Schaetzung140 12/10/9/1. Jede Überlebendengruppe ist im Kopf einzeln begründet (symmetrische `beide5b`, `Wertung.und`, `gleicherRang`, Negation einer Sicht, die das Argument nicht liest, Schalter von `bekanntmachung71`); die echten sind mit neuen Grenzfällen getötet (`termin177_grenzen`, `edikt167_grenzen`, `weitererTermin188_grenze`, `herabsetzung188_grenze`, `frist187a_feiertag` u. a.). Die 8 Definitionen von Zuschlag182 ohne gültigen Werkzeug-Mutanten haben 12 Handmutanten. Unbehandelte Zeilen: keine gefunden. Die Zahl der Überlebenden im Kopf habe ich nicht nachgezählt.

## Satz für Satz

Alle 27 Paragraphen am Gesetzestext (`tools/saetze.py`) gegen Code gelesen. Ergebnis je Paragraph:

* § 167: in Ordnung. Abs 1 über `Saeumnis55a.fristVersaeumt56`; Abs 2 Satz 1 ein bis zwei Monate beide Grenzen eingeschlossen, Klemmregel; Abs 2 Satz 2 als `notwendigeBedingung` mit beiden Zählweisen, Ausnahmen für Wiederversteigerung und § 188; Abs 3 beide Voraussetzungen kumulativ (Richtung stimmt: Rechtskraft am selben Tag genügt); Abs 4 Fristende über `Rekurs65`, Zustellung `none` heißt Frist nicht begonnen.
* § 168: in Ordnung (Z 5 nur Befugnis, Z 4 für Anteil/Wohnungseigentum, Z 10 14 Tage wie § 146 Abs 2, bewiesen in `verzicht168_wie_146`).
* § 169: in Ordnung. Z 1 mit RS0002954 als Sicht; Z 3 Nachrang mit RS0002999 als Sicht und `Lesart169z3` (siehe unten); Z 4 Frist und Folge.
* § 170: in Ordnung (Abs 3 Beilagen wie § 141 Abs 4 bewiesen).
* §§ 171 bis 173: in Ordnung. Satz 2 nur Miteigentumsanteil ohne Wohnungseigentum, Übersendung statt Zustellung; § 172 „vor“ strikt, am Aufnahmetag `offen`.
* § 174: in Ordnung (Enthebung beim Erscheinen; Löschung wie § 71a Abs 2 plus rechtskräftige Verteilung, beide bewiesen).
* § 175: in Ordnung. 14 oder 15 Tage rückwärts als Zählweisen, Beispiel 22. 12. / 17. 12. rechnet richtig (3. 12. `offen`).
* § 176: in Ordnung. „Mehr als zwei“ ist `2 < n`, Grenztage `offen`; Abs 3 Satz 2 siehe Nachzug.
* § 177: in Ordnung (Hinweis: Gerichtsstelle „in der Regel“ als `besteht` ist ohne Umkehrschluss kodiert). RS0003029 als Sicht.
* § 178: in Ordnung. Z 3 und „sofern aus den Akten“ als Lesart mit `offen` bei Divergenz; RS0029521 als Sicht, die Folgerung aus § 146 ist gekennzeichnet.
* § 179: in Ordnung. 10 %, mindestens 1 000 Euro = 100 000 Cent, `reicht179_gdw` für alle Eingaben, Aufrundung dokumentiert, Befreiung nur mit vorgelegter Bestätigung.
* § 180: in Ordnung. Strafrahmen 10 000 Euro = 1 000 000 Cent (`>` ausgeschlossen); Erlassumfang `min deckung vadium`; Richtung in `eintragung180` stimmt (Eintragung nach der Anmerkung kann nicht hindern).
* § 181: in Ordnung (Lesart `Lesart181`, nur bei Erlass, ungeeignete Sicherheit `ausgeschlossen`).
* § 182: in Ordnung. Abs 1 Satz 2 und 3 und Abs 2 als Ausschlüsse, RS0113510 als Sicht.
* § 183: in Ordnung. Acht Tage über `fristEnde56` (Termintag zählt nicht), Vorbehalt nach Grundverkehr, Bekanntmachung über `Edikt167.pflicht168` und `beilage170` (`verweis183_wie_168_170`).
* § 184: in Ordnung. Z 1 „nicht einmal einen Monat“: vor Monatstag `ja`, am Monatstag `offen`, danach `nein`.
* § 185: in Ordnung. `bindung185` bindet nur das letzte Gebot (nur dieses ist „nicht durch ein höheres Anbot entkräftet“), bei entgegenstehenden Gründen nicht.
* § 186: in Ordnung. Z 1 und Z 5 nur über Widerspruch, Z 2, 3, 4, 6, 7 auch bei „offenbar“; Heilung Abs 2 Satz 1 und Satz 2 richtig zugeordnet (Z 5 Vadium, Z 7 Vertretungsnachweis); RS0003177/RS0122251 als notwendige Bedingung für Z 3.
* § 187: in Ordnung (Hinweis Anmerkung 2). Satz 1, 3 als notwendige Bedingungen zusammen mit Satz 2; Satz 4 14 Tage, nach Ablauf `ausgeschlossen` über Satz 1.
* § 187a: in Ordnung. Abs 1 und 2 mit Kleene-`und`/`oder`; Abs 3 vorrangig; vier Wochen = 28 Tage ab dem späteren von Zustellung und Rechtskraft (`ab dem Tag` zählt wie bei jeder Wochenfrist, Ende am gleichen Wochentag), drei Monate über `Datum.plusMonate`; Beispiel Rechtskraft 20. 11. mit Feiertag 8. 12. stimmt.
* § 188: in Ordnung. Abs 4 Satz 1 „weniger als das geringste Gebot“ (`<`), zwei Jahre mit offenem Rahmen (6. 5. 2027 Christi Himmelfahrt); Satz 3 `schaetzwert < 2 * erstes` entspricht „höher als der halbe Schätzwert“, Grenzwert bewiesen.
* § 189: in Ordnung (Abs 1 `ausgeschlossen` nur bei Rechtskraft und Titelaufhebung, Abs 2 Sichten).
* § 190: in Ordnung. Übergabe vor Zuschlag `none`, säumiger Ersteher nach Wortlaut `nichtGeregelt`, nach RS0123598 `ausgeschlossen` (zum früheren § 158, gekennzeichnet).
* § 191: in Ordnung. Z 3 „außer im zweiten Fall“ richtig; Z 4 `berichtigung191` nur Posten nach § 120 Abs 2 Z 1 bis 3 während der Verwaltung; Ersteher-Ausfolgung erst nach vollem Erlag, `früher` strikt.
* § 192: in Ordnung. Satz 3 geht Satz 2 vor, „erst dann“ als `ausgeschlossen` vor dem Zuschlag an einen anderen.

**Gezielte Fragen des Auftrags:**

* **Nachzug Paket 9, `zeugen141`/`vorschuss141`/`zeugen176_wie_141`:** echt. Die Definition liest den Ausgang von `oeffnen141` (Erlaubnis `besteht`), ruft für `besteht` `Vollzugsort25b.zeugenPflicht26` (Zeugen nur, wenn weder Verpflichteter noch Angehöriger anwesend), für `offen` das gleiche mit `offen`, sonst `nichtGeregelt`; § 26a Abs 2 Satz 1 über `vorschuss26a`. Der Satz gilt für alle Eingaben (siehe Anmerkung 1). Die `@nicht-modelliert`-Stelle in `Schaetzung140` ist entfernt, der Rest („sinngemäß“, § 26a Abs 2 Satz 2 und Abs 3) im Kopf ausgewiesen; `hinweise` auf `Schaetzung140`: 0 Hinweise.
* **`Lesart169z3`:** richtig als Lesart geführt. RS0003003 (1938) bezog sich auf § 172 Abs 2 der Fassung vom 31. 12. 1999 (Zustellung des Edikts an die Behörden); der geltende § 169 Z 3 hat diese Zustellung nicht mehr, der Wortlautvergleich trägt die Fortgeltung nicht. Keine Voreinstellung, `nachrang169` führt beide Lesarten mit `offen` bei Divergenz (`nachrang169_sichten`).
* **`Lesart186`:** richtig. Der geltende § 180 (nach `saetze.py`: Abs 1, 2, 2a, 3) nennt keine Urkunden; der Verweis in § 186 Abs 2 Satz 2 geht ins Leere. Die beiden Lesarten (frühere Urkunden heilen, oder Verweis leer: Vertretungsnachweis nicht heilbar, Vadium weiterhin heilbar) sind Eingabe, `versagung186` gibt bei Divergenz `offen`.
* **`stand/`:** §§ 159 und 160 (NOR40009531, NOR40009532) mit `ausser_kraft` 2021-06-30 und Notiz „heute § 191/192“, ohne Hash, wie § 200a in Paket 9: plausibel; in der Paketliste und im Stand gibt es kein geltendes § 159/160. Frühere Fassungen von §§ 167 bis 174, 180, 188, 189, 158 stehen als `historisch` am geltenden Eintrag.
* **Zuschlag, Vadium, Meistbot, Überbot:** Zahlen (100 000 Cent, 1 000 000 Cent, 10 %, Zehntel aufgerundet), Fristen (8 Tage, 14 Tage, 4 Wochen, 3 Monate, 2 Jahre über `fristEnde56`, `rahmen7`, `Rekurs65`), Vergleichsrichtung (`<` beim geringsten Gebot, `<` beim halben Schätzwert, `≤` bei Fristenden) stimmen. Meistbot = letztes Gebot einer streng steigenden Folge. Überbot: in diesem Paket nur § 183 Abs 3 Satz 3 (Bekanntmachung bei zulässigem Überbot) und § 192 (Wegfall bei Annahme eines Überbots); die Zulässigkeit regeln §§ 195 ff., nicht Teil des Pakets.

## Eigene Mutanten

* `Termin177.erlagGenuegt180`: `h ≤ b + v.erlassen` zu `h ≤ b` (Kopie unter `~/scratch/mut-review-p1220/mA.lean`, Zeile 523 im Original): getötet (`erlag180_beispiele`, Zeile 783 der Kopie).
* `Termin177.nichterlag180`: `if g then unverzueglich else .nein` zu `... else unverzueglich` (`mB.lean`, Original Zeile 543): getötet (`nichterlag180_beispiele`).

## Gegenprobe Offenes Recht

nicht gemacht (optional, keine Netzabfrage).

## Nicht geprüft

* Kein Neulauf von `tools/mutiere.py`, kein Gate, kein Build (nur `lake env lean` auf zwei Kopien).
* Wortlaut-Zitate, Hashes, ECLI und Rechtssatz-Zitate (Automatik).
* Der Inhalt der Rechtssätze selbst und die Treffer jenseits der zehn gelesenen (§§ 170, 171, 180, 183, 184, 186, 187), wie im Agentenbericht genannt; ob die alten Rechtssätze (RS0003024 von 1962, RS0003022 von 1928) seither bestätigt sind.
* Beispiele nach `decide`/`decide +kernel` habe ich nicht einzeln nachgerechnet, nur Stichproben (§ 175, § 187a, § 188 Abs 4).
* Kompilieren der Module im Worktree (der Agent meldet erfolgreichen Build); Namenskollisionen mit anderen Worktrees nicht geprüft, die vier Module sind in `AustrianLawLean.lean` einmal eingetragen, keine Dubletten im Diff.
