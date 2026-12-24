# Review: Landesstraßengesetze OÖ, Tirol, Kärnten, Steiermark (Anrainer, Enteignung, Strafen), ganzer Beitrag

Datum: 24. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md`. Erst Normtexte und Signaturen, dann der Code, danach die
beiden Teilreviews. Nur gespeicherte Texte und Seiten, keine RIS-Abfrage, kein Lean-Lauf (Beispielwerte am Code abgelesen).

Klassen: 1 = falsches Ergebnis, 2 = Widerspruch oder unehrlicher Typ, 3 = fehlende Prüfung, 4 = Text.

## Funde

### 1. Steiermark, Pflügen jenseits von 4 m: Schweigen wird zu „zulässig“ (Klasse 1)
`StmkStrG/Anrainer.lean`, `pfluegen` (Z. 98), Beispiel Z. 172: `pfluegen ⟨2025,1,1⟩ 401 false false false .nein = some .zulaessig`.
§ 25 Abs 8 Satz 1 regelt nur „in einer Entfernung von 4 m von der Straßengrenze“. Über das Pflügen weiter weg sagt er nichts.
Für den gleich gebauten § 53 Abs 1 Ktn wurde das in Teil 1 (Fund 2, Klasse 1) behoben (`nichtErfasst`), hier nicht.
Vorschlag: eigener Ausgang `Pflug.nichtErfasst` für „über 400 cm, kein erzwungener Winkel“; Beispiel anpassen.

### 2. OÖ, Anschluss außerorts: aus „darf nur erteilt werden, wenn“ wird „ist zu erteilen“ (Klasse 2)
`OoeStrG/Anrainer.lean`, `anschlussZustimmung` (Z. 146), Beispiel Z. 193: `anschlussZustimmung false .nein .ja .nein = .zuErteilen`.
§ 20 Abs 2: „Außerhalb des Ortsgebiets darf die Zustimmung … nur erteilt werden, wenn überdies …“. Das sind notwendige Bedingungen.
Die Pflicht „Die Zustimmung ist zu erteilen“ steht in Abs 1, der mit „Innerhalb des Ortsgebiets“ beginnt. Ob sie außerorts mitgilt,
ist mindestens offen (AGENTS.md, Bedingungswörter: erfüllt ist noch nicht „ja“). Die Lesart steht auch nirgends als solche.
Vorschlag: außerorts bei erfüllten Voraussetzungen ein eigener Ausgang `darfErteiltWerden` (oder `.offen`), oder die Lesart im
Docstring und unter „Wortlautfragen“ ausweisen und die Gegenlesart zeigen.

### 3. Strafen: Vorrang der gerichtlichen Strafbarkeit (§ 22 Abs 1 VStG) fehlt (Klasse 2)
`OoeStrG/Strafen.lean` `rahmen`, `meldung_hilft_nur_bei_fahrlaessigkeit`; `StmkStrG/Strafen.lean` `strafbarkeit`;
`TirStrG/Strafen.lean` `hoechststrafeCent`; `KtnStrG/Strafen.lean` `hoechststrafeCent`.
§ 22 Abs 1 VStG (`NOR40147707`): „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung
nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“
Wer eine Straße oder Tafel vorsätzlich beschädigt, kann eine Sachbeschädigung (§ 125 StGB) begehen. Dann liefert das Modell trotzdem
`some ⟨220000, 7⟩` bzw. `.strafbar`. Die Kärntner Subsidiarität nennt nur „andere Verwaltungsstrafbestimmungen“. OÖ hatte den Satz
bis 2013 selbst im § 39 (Fassung 2005). Kein Modulkopf nennt das für das geltende Recht; das Prüfblatt führt § 22 VStG nur als Kumulation.
Das Repository führt es anderswo als Eingabe (`TRDG/Strafen.lean`).
Vorschlag: Eingabe „gerichtlich strafbar“ (`Wertung`) oder mindestens in allen vier Köpfen unter „Nicht modelliert“ und bei
`rahmen`/`strafbarkeit` als Annahme nennen.

### 4. Tirol, Pauschale ohne Vertretung oder Beratung (Klasse 3)
`TirStrG/Enteignung.lean`, `ersatz`, Kopf.
§ 74 Satz 1 gibt Anspruch auf Ersatz der „notwendigen Kosten ihrer rechtsfreundlichen Vertretung und sachverständigen Beratung“.
Kopf und Docstring nennen nur Satz 2 und 3; `ersatz false .nein v` liefert die Pauschale auch ohne jede Vertretung. Ob Satz 3 sie
voraussetzt, sagt der Wortlaut nicht (Ktn § 38 Abs 4 verlangt sie ausdrücklich und ist als Eingabe geführt).
Vorschlag: Lesart ausweisen (oder Eingabe `vertretenOderBeraten` mit `.offen`/`none` ohne sie).

### 5. OÖ, laufende Ausführungsfrist geht vor „verfrüht“ und „erloschen“ (Klasse 4)
`OoeStrG/Enteignung.lean`, `antrag` (Z. 116): `frist = .laeuft` ergibt auch vor Ablauf der sechs Jahre `ausgesetzt`, obwohl der
Antrag dann feststehend unzulässig ist. Vorschlag: sechs und zehn Jahre vor `.laeuft` prüfen (Antragstag ist `tag`), oder die
Annahme „Frist nur in einem rechtzeitigen Verfahren gesetzt“ nennen.

### 6. Frage sagt mehr als der Satz (Klasse 4)
`Fragen/StrassenNachtrag.lean`, `frage_ooe_rueckuebereignung_frueh`: „… und nach zehn Jahren erloschen“, der Satz zeigt nur
`verfrueht` und `zulaessig`. Vorschlag: dritte Konjunktion `antrag {} ⟨2025,3,10⟩ ⟨2035,3,13⟩ none true .keine = some .erloschen`.

### 7. Erledigungen aus Teil 1, die nicht (ganz) umgesetzt sind (Klasse 4)
* Fund 9: `keine_ersatzfreiheitsstrafe` (`rfl` auf eine Konstante) steht in `KtnStrG/Strafen.lean` (Z. 26) weiter als Schlüsselsatz
  in den `## Befunde`. Vorschlag: Satznamen dort streichen.
* Fund 13: „Lesart zum Gerichtsantrag genannt“: Weder `bisEnde` noch `gerichtlicheFestsetzungRechtzeitig` in
  `KtnStrG/Enteignung.lean` sagt, dass § 33 Abs 2 AVG für den Antrag beim Landesgericht nicht der Rahmen ist. Ein Satz genügt.
* Fund 13: Das Prüfblatt sagt zu Ktn § 1 noch „module accepts whole § 1“; `erfassteBestimmung` nimmt nur Abs 2.

## Teilreviews

Die übrigen als „behoben“ geführten Funde aus Teil 1 und Teil 2 sind im Code und in den Texten wiederzufinden (Tafel mit 14 Tagen,
Pflügen Ktn, § 20 Abs 2 bei Beeinträchtigung, `Ausfuehrungsfrist`, `fristgerechtBegonnen`, Wenderaum, Deckel-Funktion, Verschulden
bei § 55, `ordnungsgemaessAngezeigt`, `Option Bool` bei § 73 Abs 5, Samstag, je eine Wertung).

## Ohne Befund

* Zahlen und Grenzen gegen die Texte: 1 m und 3 m, 4 m Wald, 200 cm Stacheldraht, 400 cm Pflügen, 600 und 300 cm Räumung,
  Hecke 200 und 100 cm, 500 cm Tirol, 14 Tage Anzeige, 6, 1 und 10 Jahre OÖ, 5 Jahre Ktn, 2 und 10 Jahre Tirol, 1,5 vH mit
  365 bzw. 500 und 7 500 Euro, 500, 720, 2 180 und 2 200 Euro, 360 Euro, 6 Wochen, 2 plus 2 Jahre.
* Stmk § 55 setzt Vorsatz oder mangelnde Aufmerksamkeit voraus (Gesamtfassung im Zwischenspeicher): wie im Modell.

## Prüfblatt: Stichprobe „ohne Wirkung“

* **Tir §§ 77 bis 83** (Übergangsbestimmungen): zutreffend; Straßengruppen, bestehende Bewilligungen (§ 82) und Verfahren ändern
  keine modellierte Funktion.
* **Tir § 75a** (aufschiebende Wirkung): zutreffend.
* **Ktn § 46** (Vergütung für Leistungen): zutreffend; verweist auf § 38 nur für die eigene vorläufige Bestimmung der Vergütung.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | behoben: neuer Ausgang `Pflug.nichtErfasst` |
| 2 | behoben: außerhalb des Ortsgebiets bei erfüllten Voraussetzungen `offen` |
| 3 | Annahme zum Vorrang der Gerichte (§ 22 Abs 1 VStG) in allen vier Köpfen; keine eigene Eingabe |
| 4 | Lesart samt Gegenlesart im Docstring von `ersatz` |
| 5 | Lesart im Docstring von `antrag` |
| 6 | Frage belegt jetzt auch das Erlöschen (13. März 2035) |
| 7 | Befund als ausgewiesen umformuliert, Lesart zum Landesgericht ergänzt |
