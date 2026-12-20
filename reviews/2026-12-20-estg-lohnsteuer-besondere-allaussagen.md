# Review EStG Lohnsteuer in besonderen Fällen, Allaussagen (§§ 69, 70, 71, 75, 20. 12. 2026)

Geprüft: `AustrianLawLean/EStG/LohnsteuerBesondereAllaussagen.lean` und `AustrianLawLean/Fragen/LohnsteuerBesondereAllaussagen.lean` gegen `AustrianLawLean/EStG/LohnsteuerBesondere.lean` (Wortlaut im Kopf, Fassung 15. 12. 2026). Der Wortlaut wurde nur aus dem Modulkopf gelesen, das RIS nicht erneut abgefragt.

Build: `lake build AustrianLawLean.Fragen.LohnsteuerBesondereAllaussagen --wfail` grün. Kein `sorry`, kein `axiom`. Alle im `## Befunde` genannten Satznamen gibt es. Alle `_gdw`-Sätze sind echte Äquivalenzen. Alle Zahlenbeispiele nachgerechnet und richtig:
* 20 % von 30 000 Euro = 6 000 Euro;
* 20 000 Euro mal 20 % plus 9 900 Euro mal 25 % = 6 475 Euro;
* 5 Tage, 1 000 Euro: Kranken 170 Euro, Heeres A 180 Euro;
* 6 % von 850 Cent = 51 Cent;
* die Grenzfälle der Abrundung (`steuerZ2MitWK_nicht_monoton_bisher`, `steuerZ2MitWK_unter_20_gegenbeispiel`).

Klassen: 1 = Modell falsch gegen den Wortlaut; 2 = Aussage in Befund oder Antwort geht über das hinaus, was bewiesen oder im Text gedeckt ist; 3 = Verstoß gegen eine Regel aus AGENTS.md 3 (Lesart, Schweigen, Ausweisung); 4 = Prosa, Name, Stil.

## Befunde

### Klasse 1

Keine.

### Klasse 2

**2.1 `werbungskosten_nachteil` und der Befund „Werbungskosten können die Steuer erhöhen“ umfassen den Fall ohne Werbungskosten.**
Der Satz gilt für alle `w`, auch `w = 0` (`b ≥ 2000016`). Dann wäre „Abzug von null Euro“ teurer als Satz 1: 25 % auf alles über 20 000 Euro gegen 20 %. Das Modell wendet `steuerZ2MitWerbungskostenCent` also auch ohne jeden Abzug an. Der Text (§ 70 Abs 2 Z 2 Satz 3) beginnt aber „Zieht der Arbeitgeber diese Werbungskosten ab“; ohne Werbungskosten gibt es nichts abzuziehen, und es gilt Satz 1. Der Vergleich ist nur für `w > 0` aussagekräftig. Der Befund nennt die Lesart (Abzug gegen Zustand nach Satz 1), aber nicht diese Lücke. Vorschlag: Hypothese `0 < w` in `werbungskosten_nachteil` (der Beweis trägt sie mit, `omega`), im Befund sagen, dass der Satz bei `w = 0` nur die Unstetigkeit des Modells zeigt. Der Frage-Satz `frage_werbungskosten_beschraenkt` entsprechend.

**2.2 Antwort `frage_werbungskosten_beschraenkt`: „lohnt sich der Abzug erst, wenn die Werbungskosten mindestens ein Fünftel der Bezüge minus 4 000 Euro erreichen (hier 2 000 Euro)“.**
* Bei genau 2 000 Euro ist die Steuer gleich (6 000 gegen 6 000 Euro; das zeigt `werbungskosten_nachteil_beispiel` selbst). Es „lohnt“ sich dort nicht, `werbungskosten_vorteil` beweist nur „nie höher“ (`≤`). „Erst“ und „mindestens“ passen nicht zu `≤`. Die Schwelle, ab der die Steuer **niedriger** wird, wäre eine andere (Werbungskosten über 2 000 Euro; mit Abrunden geringfügig darüber).
* „darunter ist die Steuer mit Abzug höher“ ist nur bewiesen, wenn die Bezüge `5·w + 20 000 Euro` um mehr als 15 Cent übersteigen. Dazwischen (Überschreitung 1 bis 15 Cent) ist sie je nach Rundung höher oder gleich. Das nennt der Befund („mehr als 15 Cent“), die Antwort nicht.
* Die Frage nimmt „ausländischer Staatsbürger“ und „beschränkt steuerpflichtig“ an; Satz 2 verlangt aber Ansässigkeit in einem EU- oder EWR-Staat (nicht Staatsbürgerschaft) und eine Tätigkeit im Sinne des § 99 Abs 1 Z 1, Z 2 Satz 1 nur dann. Beides steht weder in der Frage noch in der Antwort. Ohne EU/EWR-Ansässigkeit ist der Abzug nach dem Wortlaut nicht möglich (`werbungskostenAbziehbar`).
* Satz 3 setzt „Zieht der Arbeitgeber diese Werbungskosten ab“ voraus; die Antwort sagt „Nein“, als folge der Abzug aus der Mitteilung. Die Klammer sagt nur „ob der Arbeitgeber ablehnen darf“; dann gilt „Nein“ nur für den Fall, dass er abzieht. Das gehört in den ersten Satz der Antwort.
* Die Zahlen setzen eine einzige Auszahlung im Jahr mit Vorbezügen null voraus (Eingabe `bisherCent = 0`). Bei laufender Auszahlung rechnet das Modell mit Vorbezügen, das Beispiel sagt es nicht.

**2.3 Befund „Nichtvorlage der Lohnsteuerkarte“: Ein Betrag und `offen` genau bei …**
Der Befund lautet: „`offen` genau bei offenem Verschulden oder anderem Zeitraum“. Das stimmt so nicht: `hinzurechnung_offen_gdw` verlangt zusätzlich `a = false` (nicht ausgenommen), und „anderer Zeitraum“ gibt nur bei bejahtem Verschulden `offen`; bei verneintem Verschulden ist es `nichtAnzuwenden`. Ebenso fehlt beim Betrag die Bedingung „nicht ausgenommen“ (`hinzurechnung_schilling_gdw`: `a = false`). Die Docstrings der Sätze sind richtig, nur die Zusammenfassung im Befund ist zu knapp. Ersetzen durch die Formulierung aus `hinzurechnung_offen_gdw`.

**2.4 Befund „Stichtage“ nennt Tage, die `stichtagQuartal_monat` nicht beweist.**
Der Befund schreibt „30. April, 31. Juli, 31. Oktober oder 31. Jänner des Folgejahres“. Der Satz beweist nur Monat und Jahr, nicht den Tag. Der Tag steht in `monatsende` und `Datum.tageImMonat` (nachgerechnet: stimmt). Entweder den Tag in den Satz aufnehmen (`.tag = 30/31`) oder im Befund nur den Monat nennen. Außerdem: Der Befund nennt als Ausnahme „Insolvenz-Entgelt für ein abgelaufenes Kalenderjahr“, der Konstruktor `Auszahlung.insolvenzEntgelt` steht aber auch für die quotale Auszahlung durch den Insolvenzverwalter (Abs 6 Schlussteil „Z 1 oder 2“); das gehört in den Satztext, sonst liest man die Ausnahme zu eng.

### Klasse 3

**3.1 `lohnzettelUnterbleibt_nie_nein`: „Schweigen“ trifft für Abs 6 Z 2 nicht zu (Schweigen ist nicht „nein“ gegen feststehend schlägt offen).**
Der Satz und der Befund führen `lohnzettelUnterbleibt` als Beispiel für Schweigen: „Abs 6 Z 2 Satz 2 sagt nur, wann der Lohnzettel unterbleibt“. Bei quotaler Auszahlung durch den Insolvenzverwalter mit Bezügen über 100 Euro (`q = true`, `b > 10000`) schweigt der Text aber nicht: Satz 1 ordnet den Lohnzettel an („hat … auszustellen“), Satz 2 nimmt nur Bezüge bis 100 Euro aus. Hier steht also fest, dass der Lohnzettel nicht unterbleibt; das Ergebnis `offen` des Ausgangsmoduls ist die mildere Lesart, `nein` wäre nach „feststehend schlägt offen“ die praktische Antwort. Der neue Satz macht aus dieser Stelle eine Bestätigung („nie nein“) und schreibt den Befund des Ausgangsmoduls fest. Vorschlag: Eingabe `q` unterscheiden (Z 2 gegeben oder nicht); bei Z 2 über 100 Euro `nein`, sonst `offen`; der Satz sagt dann das Gegenteil von `nie_nein` für diesen Zweig. Mindestens: den Satz nicht als Schweigen ausgeben und im Befund die Anordnung in Satz 1 nennen. Ob die Änderung in das Ausgangsmodul gehört (Korrektur, `CORRECTIONS.md`), entscheidet das Paket; hier ist es eine Rückmeldung zum Ausgangsmodul.

**3.2 Sieben Tage für „eine Woche“ steht in den Sätzen ohne Lesart-Vermerk.**
`pauschbetrag_ab_acht_tage_nein` (Docstring: „Dauert die Beschäftigung länger als sieben Tage, kann die Gestattung nicht auf Abs 1 gestützt werden“) und `pauschbetrag_offen_gdw` (`t ≤ 7`) geben die Lesart als Tatsache aus. Der Befund nennt die Annahme, die Sätze selbst nicht. Der Wortlaut „ununterbrochen nicht länger als eine Woche“ kann auch eine Kalenderwoche meinen; das Ausgangsmodul führt sie als offene Wortlautfrage. Docstrings der beiden Sätze und von `pauschbetrag_weniger_tage` um „Lesart: eine Woche sind sieben Tage“ ergänzen (Regel „Offene Lesarten nicht im Code entscheiden“: zulässig, wenn die Lesart genannt wird und ein Beispiel den Unterschied zeigt; ein Beispiel mit einer Kalenderwoche fehlt, bleibt im Ausgangsmodul).

**3.3 Sätze, die nur Definitionen entfalten, sind nicht als „ausgewiesen“ gekennzeichnet** (der Kopf sagt, dass sie es sind; nur `sechsProzent_gleich` und `stichtag_insolvenz_abgelaufen` tragen den Vermerk):
* `siebentel_nur_vier_faelle` (liest die Fallunterscheidung der Definition `siebentelAusweisen` zurück);
* `stichtag_jaenner_immer` (Entfaltung von `stichtagAuszahlung` mit dem Ausnahmefall);
* `winterfeiertag_mono` zweites Konjunkt `≤ b / 5` und `steuerZ2_mono` zweites Konjunkt (`b * 20 / 100 = b / 5`, also Gleichheit, keine Schranke);
* `winterfeiertag_null_gdw`, `steuerZ2_mono` drittes Konjunkt (Umformung der Definition);
* `berechnungsart_nichtGeregelt_gdw`, `berechnungsart_47_gdw`, `hinzurechnung_schilling_gdw`, `hinzurechnung_offen_gdw` (Wiedergabe der Verzweigungen der Definition als Aussage; nützlich als Schutz gegen Mutanten, aber ohne neue Einsicht).
Nützlich bleiben sie; sie sind kein „Befund“ und gehören nicht in die Aufzählung, in der sie als Ergebnis stehen. Vorschlag: im Docstring „(ausgewiesen: folgt aus der Definition)“, im Befund nur als Rückgrat nennen.

**3.4 `hinzurechnung_vielfache` ist kein Satz über das Modell.**
`1110 = 6 * 185 ∧ 4810 = 26 * 185 ∧ …` ist eine Aussage über Zahlenliterale und liest weder `hinzurechnung` noch `Zeitraum`. Ändert jemand `.schilling 1110`, bricht der Satz nicht (Konstante, keine Mutante tötet ihn; Regel „Ein Satz, der nur Zahlen zählt, ist kein Rechtssatz“). Besser: `hinzurechnung false .ja .woche = .schilling (6 * 185)` usw. mit `rfl`/`decide`, oder weglassen und die Rechnung als Hinweis in den Kopf. Der Hinweis „der Text sagt nicht, dass diese Zahl von Tagen gemeint ist“ ist richtig.

**3.5 Bool-Parameter `wendetAbs47Abs4An` / „soweit“.**
`berechnungsart_47_gdw` bewiesen für `wendetAbs47Abs4An : Bool`. Der Text sagt „soweit nicht § 47 Abs. 4 angewendet wird“, also teilweise (Bezugsgröße). Das Modell kennt nur ganz oder gar nicht. Das ist ein Mangel des Ausgangsmoduls, durch die Allaussage wird er nicht sichtbarer; im Docstring „Annahme: § 47 Abs 4 wird ganz oder gar nicht angewendet“ nachtragen.

**3.6 Rundung je Teil, Kosten gleichen Anteils: „Abzug nach Satz 2 und 3“.**
Dass das Modell `Einkünfte = Bezüge minus Werbungskosten` (Nat-Subtraktion, bei `w > b` null) rechnet, steht weder in einem Satzvermerk noch im Befund. Der Wortlaut „Einkünfte“ in Satz 3 deckt es plausibel, die Klammung bei `w > b` (Werbungskosten über Bezügen: Einkünfte null, kein Verlustvortrag) wäre als Lesart zu nennen. Hinweis, kein Fehler.

### Klasse 4

**4.1 Hausstil der Anführungen.** „…“ steht nur für den Wortlaut einer Norm. Eigene Wörter stehen in ‚…‘. Betroffen im Modul: „ausgewiesen“ (Kopf), „nein“ (Befund „Schweigen ist nicht „nein““ und Docstring von `vorlaeufigerAbzug_nie_nein`, `abzugVom13Oder14_nie_nein`), „Nicht modelliert“ (Kopf, `## Nicht modelliert`-Verweis), „vorübergehende Dauer“ im Befund Schiffsausnahme (das ist Wortlaut, `nur vorübergehender Dauer`; aber ohne den Text zu treffen: „vorübergehende“ steht nicht im Wortlaut, nur „vorübergehender“). Der Kopf sagt „Neue wörtliche Zitate enthält dieses Modul nicht“, dann dürfen die Zitate „ununterbrochen nicht länger als eine Woche“ und „vorübergehende Dauer“ so nicht stehen; entweder als Wortlaut aus dem Ausgangsmodul (`‚…‘` bei eigener Fassung) oder in ‚…‘.

**4.2 Namen und Docstrings sagen mehr als bewiesen.**
* `stichtag_jaenner_immer`: Der Name sagt „immer“, der Satz hat die Hypothese `¬(a = insolvenzEntgelt ∧ f = true)`; `…_ausser_insolvenz_abgelaufen` ist ehrlicher.
* `hoechstPauschbetrag_unter_sechstel`: Der Satz beweist `≤ b / 6`, Befund und Name sagen „unter“. Bei `b = 0` gleich; „höchstens ein Sechstel“.
* `hoechstPauschbetrag_koerperlich_halb`: Docstring „…verdoppelt nie höher als der für die anderen Gruppen“, bewiesen ist das Verdoppelte nur gegen `.kuenstler` (nicht `.statistischeErhebungen`; der Fall folgt aus der Gleichheit beider Sätze im Modell, ist aber nicht Teil des Satzes). Ein `∀ g ≠ .koerperlich` wäre genau.
* Befund Prozentsätze: „unter einem Fünftel (20 %) bzw. einem Zehntel (6 %)“. Das Modell beweist `≤`; bei 20 % ist es Gleichheit (`b * 20 / 100 = b / 5`), bei 6 % `≤ b / 10` mit Gleichheit bei `b = 0`.
* `heeresA_null_gdw`: Docstring spricht von „Bemessung nach Lesart A“; der Satz handelt vom Einbehalt (`heeresEinbehaltLesartA`; die Bemessung wäre bei `b ≤ 2000 * t` null).
* `heeresB_hoechstens_heeresA`: Der Satz folgt aus der Monotonie von „20 %“; die Hypothese `tarif ≤ heeresBemessungCent b t` ist nicht aus dem Gesetz ableitbar (nur „Annahme: Tarifsteuer höchstens Bemessung“, die der Docstring selbst nennt). Befund sollte „Lesart B (20 % einer beliebigen Zahl höchstens Bemessung) ist nie höher“ sagen; der Satz sagt über die Wahl der Lesart nichts.
* `heeresA_genau_zwei_euro_je_tag_mehr` vergleicht Beträge **verschiedener** Rechtsfolgen (Kranken- und Unfallversorgung gegen Heeresgebührengesetz) bei gleichen Bezügen und Tagen. Das ist eine Rechenfolge beider Grenzen (20 und 30 Euro), kein Befund über das Gesetz; im Befund und im Commit-Text steht es unter „Befunde“. Als Hinweis auf den Abstand der Grenzen belassen, nicht als Rechtsaussage.
* `lohnzettelUnterbleibt_nie_nein`, `abzugVom13Oder14_nie_nein`: der zweite steht in keinem Befund; aufnehmen oder als Zusatz kennzeichnen.
* `hinzurechnung_kein_verschulden`: Das Ergebnis `.nichtAnzuwenden` heißt im Ausgangsmodul „Abs 1 ist nach Abs 2 nicht anzuwenden“; bei verneintem Verschulden greift Satz 1 nur nicht (Tatbestand nicht erfüllt). Docstring „Abs 1 Satz 1 nicht anzuwenden“ ist knapp; besser „Abs 1 Satz 1 ordnet nichts an (nicht Abs 2)“.

**4.3 Docstring `example` Kranken/Heeres:** „Kranken 200 Euro über 150 Euro = 850 Euro mal 20 % = 170 Euro“: gemeint ist „Bezüge 1 000 Euro, Grenze 150 Euro, Überschuss 850 Euro“; die „200 Euro“ sind ein Tippfehler.

**4.4 Rechtsprechung.** Der Kopf des neuen Moduls verweist auf das Ausgangsmodul (Justiz, 15. 12. 2026, je 0 Treffer; VwGH und VfGH dort nicht abgefragt). Für `werbungskosten_nachteil` (Wertungsfrage Satz 3) und die Wortlautfrage zu § 69 Abs 1 wäre eine VwGH-Abfrage zu § 70 Abs 2 Z 2 und zu § 75 sinnvoll (Alarm „Rechtsprechung: keine“); dieses Review hat sie nicht nachgeholt.

**4.4a Fragen: § 75 und Lohnsteuerkarte.** `frage_hinzurechnung_ausgenommen` behandelt die Lohnsteuerkarte als geltende Praxis; das Ausgangsmodul sagt in `## Spannungen`, dass offen ist, ob und wie § 75 (Schillingbeträge, Karte) heute angewendet wird. Die Antwort sollte den Satz „Im Modell; ob § 75 heute angewandt wird, sagt der Text nicht“ tragen. Die Prämisse der Frage („für beschränkt Steuerpflichtige nach § 70 sind keine Lohnsteuerkarten auszuschreiben“) steht nicht im zitierten Wortlaut von § 70, sondern wird von der Frage gesetzt.

**4.5 Frage `frage_krankengeld_einbehalt`.** Die Antwort nimmt gleichmäßige Verteilung der Bezüge auf die Tage an (Ausgangsmodul, Wortlautfrage zu „täglich“); „bleibt es bis zu 300,04 Euro“ gilt unter dieser Annahme; erwähnen. „Das gilt für jede Zahl von Tagen“ ist durch `∀ t` gedeckt, aber nur für genau `3000 * t` Cent.

## Positiv

* Die Sätze zu Gestattung (`pauschbetrag_nie_ja`, `pauschbetrag_offen_gdw`), zu den Einbehalten (`einbehaltKranken_null_gdw`: Abrunden auf vier Cent richtig), zum Siebentel (`siebentel_nah`), zur Hinzurechnung (`hinzurechnung_ausgenommen` mit Offen-Ausgang) und zur Schiffsausnahme (`schiffsausnahme_nein`: feststehendes Fehlen schlägt offene Dauer) sind richtig bewiesen und halten, was Docstring und Befund sagen.
* Die Rundungsgrenze der Teilsteuer (`steuerZ2MitWK_fast_mono_bisher`, `_nicht_monoton_bisher`) ist ein echter Befund des Modells und als solcher an Beispielen belegt; die Annahme „Abrunden je Teil“ ist genannt.
* Das Schweigen-Muster `vorlaeufigerAbzug_nie_nein` trifft: der Text ordnet nur das Unterbleiben an.

## Zusammenfassung der Klassen

* Klasse 1: keine.
* Klasse 2: 2.1 (Werbungskosten-Nachteil schließt `w = 0` ein), 2.2 (Antwort der Frage: „erst/mindestens“, Voraussetzungen EU/EWR, Satz 3 „Zieht der Arbeitgeber ab“), 2.3 (Befund Hinzurechnung zu knapp), 2.4 (Befund Stichtage: Tage nicht bewiesen; quotale Auszahlung).
* Klasse 3: 3.1 (`lohnzettelUnterbleibt_nie_nein` gegen Abs 6 Z 2 Satz 1), 3.2 (sieben Tage ohne Lesart-Vermerk), 3.3 (Entfaltungssätze nicht „ausgewiesen“), 3.4 (`hinzurechnung_vielfache` ist kein Modellsatz), 3.5, 3.6.
* Klasse 4: 4.1 bis 4.5.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | `werbungskosten_nachteil` verlangt `0 < w`; Befund nennt die Voraussetzungen und Annahmen. |
| 2.2 | `frage_werbungskosten_beschraenkt` neu gefasst (Gleichheit bei 2 000 Euro, 15-Cent-Band, Voraussetzungen EU/EWR, Z 1 § 99, einzige Auszahlung, Lesart des Vergleichs); Satz um das Gleichheitsbeispiel ergänzt. |
| 2.3 | Befund zur Hinzurechnung: nur für nicht Ausgenommene, „offen“ bei anderem Zeitraum nur bei bejahtem Verschulden. |
| 2.4 | Befund zu Stichtagen nennt nur Monat und Jahr als bewiesen und die Reichweite von `insolvenzEntgelt` (auch quotale Auszahlung). |
| 3.1 | Satz `lohnzettelUnterbleibt_nie_nein` entfernt; als offener Punkt am Ausgangsmodul im Befund vermerkt (keine Änderung an dessen Definition). |
| 3.2 | Lesart „eine Woche = sieben Tage“ in den drei Docstrings. |
| 3.3 | „Ausgewiesen“ an den Entfaltungssätzen ergänzt. |
| 3.4 | `hinzurechnung_vielfache` liest jetzt `hinzurechnung`. |
| 3.5, 3.6 | Annahmen im Docstring (`berechnungsart_47_gdw`, `werbungskosten_nachteil`). |
| 4.1 bis 4.5 | Prosa korrigiert („höchstens“ statt „unter“, Einbehalt statt Bemessung, Rechenweg im Beispiel, Annahmen in den Fragen); `…_nie_nein` für 13./14. Bezug steht im Befund. Nicht geändert: keine VwGH-Abfrage (das Ausgangsmodul nennt keine). |
