# Review AlVG Art. 2 §§ 29, 30: Allaussagen zur Pflegekarenz-Versicherung (21. 12. 2026)

Geprüft: `AustrianLawLean/AlVG/PflegekarenzversicherungAllaussagen.lean` (neu), `AustrianLawLean/Fragen/PflegekarenzVersicherung.lean` (neu), im Vergleich das unveränderte Grundmodul `AustrianLawLean/AlVG/Pflegekarenzversicherung.lean`. Quelle der Zitate: `.ris-cache/NOR40254029.txt` und `NOR40254030.txt` (Fassung BGBl. I Nr. 109/2023; kein RIS-Abruf). `lake build AustrianLawLean.AlVG.PflegekarenzversicherungAllaussagen --wfail` läuft durch; alle Zahlenbeispiele sind durch `decide` bewiesen.

## Funde

**Klasse 1 (falsche Aussage, Beweis oder Zahl):** keine. Die drei Wortlautzitate (§ 29 Abs 2 Satz 1, § 29 Abs 4, § 30 Abs 1 Satz 2) stimmen Zeichen für Zeichen mit dem Zwischenspeicher überein. Das Rundungsbeispiel stimmt: 100 050 · 7 = 700 350 gibt 7 003 Cent, 40 050 · 7 = 280 350 gibt 2 803 Cent, Summe 9 806; zusammen 140 100 · 7 = 980 700 gibt 9 807.

**Klasse 2 (Aussage reicht weiter als der Beweis, falsche Sachangabe):**

1. `PflegekarenzversicherungAllaussagen.abrunden_summe_untergrenze`, `abrunden_summe_obergrenze`, `rundungsabstand_erreicht` und der Befund „Die Rundung ist offen“ (Dateikopf): Befund und Frage sprechen von der Summe der einzeln abgerundeten Beiträge „von Kranken- und Pensionsversicherung“. Die Sätze haben aber einen gemeinsamen Satz `s` für beide Grundlagen (`beitrag g₁ s`, `beitrag g₂ s`). `bundGesamt` und Annahme 3 führen dagegen getrennte Sätze `satzKV` und `satzPV` (tatsächlich verschieden). Für den Fall, den `bundGesamt` modelliert, ist die Aussage nicht bewiesen, und das Zahlenbeispiel „1 000,50 und 400,50 Euro bei 7 %“ (ein Satz für beide Zweige) bildet ihn nicht ab. Die Schranken gelten auch mit zwei Sätzen (`omega` genügt), sie sind dort aber nicht bewiesen. Der Satz „für Sätze mit Nachkommastellen gälte der Rundungsbefund mit feinerem Nenner“ (Annahme 1) ist ebenfalls nur behauptet. Behebung: die Sätze über `bundGesamt` mit `satzKV`, `satzPV` formulieren (Summe von `abrunden`-Werten der beiden Zähler gegen `abrunden` der Gesamtsumme) und das Beispiel mit zwei verschiedenen Sätzen wählen. Sonst im Befund, in den Docstrings und in `frage_rundung` „bei gleichem Satz für beide Zweige“ als Annahme nennen und den Widerspruch zu Annahme 3 auflösen.
2. `Fragen/PflegekarenzVersicherung.frage_ruhegenuss_14d`: Die Frage lautet „Beamter in Pflegekarenz nach § 14d AVRAG“. § 14d AVRAG ist die Pflegeteilzeit, die Pflegekarenz steht in § 14c AVRAG (so auch im Dateikopf des Grundmoduls und in anderen Modulen des Repos). Außerdem gilt das AVRAG für privatrechtliche Dienstverhältnisse; für Beamte käme nur eine „gleichartige Regelung“ in Betracht (§ 29 Abs 1). Frage und Antwort müssen sachlich stimmen: etwa „Dienstnehmer in Pflegeteilzeit nach § 14d AVRAG, dessen Dienstverhältnis nicht der Pensionsversicherung unterliegt“. Dass Satz 2 für Herabsetzungen der Normalarbeitszeit die §§ 14a bis 14c und 14e nennt und nicht § 14d, ist der eigentliche Reiz der Frage und gehört in die Antwort.

**Klasse 3 (Regelverstoß, versteckte Annahme, Lücke im Modell):**

3. `abs2_abs4_gleicher_bereich` (Docstring, Befund „Alles oder nichts“, Modultabelle): Der Satz betrifft auch `krankenversicherungUmfang` und `beitragszeitErworben` (§ 29 Abs 2 **Satz 2**). Satz 2 trägt aber nicht die Bedingung „nur auf Grund des Abs. 1“ aus Satz 1; der Wortlaut knüpft sie dort nicht ausdrücklich. Dass sie auch für Satz 2 gilt, ist eine Lesart des Grundmoduls (Docstring dort: „sonst sagt der Text nichts“), die offene-Lesarten-Regel verlangt, sie als Lesart zu nennen oder die Bedingung als Eingabe zu führen. Der Befund sagt „genau dann, wenn die Pflichtversicherung nur auf Grund des Abs 1 besteht; sonst sagt der Text nichts“ ohne diesen Vorbehalt. Behebung: im Docstring und im Befund die Lesart nennen (Satz 2 nach Satz 1 gelesen, am Wortlaut nicht ausdrücklich bedingt) und im Grundmodul oder hier ein Beispiel nennen. Der Beweis selbst ist nur ein Entfalten.
4. Frage 1 `frage_anderer_grund`: Die Antwort beginnt „Nein, das Gesetz sagt dazu nichts“. Als Antwort auf „Sagt das Gesetz, welche Beitragsgrundlage dann gilt …?“ ist „Nein“ formal richtig, wird aber leicht als „Nein, der Bund trägt nichts“ gelesen; das Grundmodul und die Regeln verlangen ein deutliches Ja/Nein/Offen. Zudem überzieht „das Gesetz sagt dazu nichts“: gemeint ist nur, dass § 29 Abs 2 und 4 AlVG dazu nichts anordnen; das ASVG und der Rest des AlVG bestimmen die Beiträge der anderen Pflichtversicherung durchaus. Vorschlag: Frage umdrehen („Gilt dann die Beitragsgrundlage nach § 29 Abs 2 und trägt der Bund die Beiträge?“) und mit „Offen. § 29 Abs 2 und 4 regeln diesen Fall nicht …“ beginnen, am Ende der Antwort die Annahme nennen (die Pflichtversicherung aus anderem Grund besteht). Die Formulierung „die Pflichtversicherung nur auf Grund des Abs. 1“ ist zitiert; die Frage selbst führt die Voraussetzung „aus einem anderen Grund pflichtversichert“ ohne Bezug auf dasselbe Dienstverhältnis (Abs 1 verweist auf die auf Grund dieses Dienstverhältnisses anzuwendenden Vorschriften), auch das sollte die Annahme nennen.
5. `PflegekarenzversicherungAllaussagen` (Modultabelle, Befunde): `abs2_abs4_gleicher_bereich` und `versorgung_gdw` sind im Docstring als „Ausgewiesen (Entfalten)“ gekennzeichnet, stehen aber als Schlüsselsatz in der Modultabelle (`abs2_abs4_gleicher_bereich`) und als Überschrift der Befunde. Nach AGENTS.md 3 gehören Entfaltungssätze weder in die Modultabelle noch in den Befund als Schlüsselsatz. `beitrag_mono` und `bundGesamt_mono` sind ebenfalls nur Monotonie der Multiplikation (`Nat.mul_le_mul`), aber nicht als ausgewiesen gekennzeichnet; `ruhegenussfaehig_nie_nein` fehlt die Kennzeichnung ebenfalls. Der inhaltliche Wert liegt in der Rundungsaussage (nach Behebung von Fund 1) und in `ruhegenussfaehig_nie_nein` (Umkehrschluss verhindert); die Tabelle und die Befunde sollten diese zeigen, die übrigen als ausgewiesen kennzeichnen.
6. `bundGesamt` (Anwendung, korrekt so gekennzeichnet): Die Definition ruft `beitragsgrundlagen` auf, aber nicht `bundTraegt`; die Zahl 100 ist ein zweites Mal fest eingetragen. `bundGesamt_summe` verbindet sie nur mit `beitrag`. Ändert sich `bundTraegt` (Abs 4), folgt `bundGesamt` nicht. Ein Satz `bundGesamt true r z k p` gleich Summe der Zähler von `bundTraegt true r k` und `bundTraegt true z p` (mit `Option`-Bindung) fehlt. Der Docstring von `bundGesamt_mono` nennt „Bundesbeiträge“; das stimmt nur über diese Gleichung. Die Anwendung selbst ist ausreichend gekennzeichnet (Kopf, Docstring, Annahme 3); Abs 4 spricht von den Beiträgen in der Mehrzahl, `bundGesamt` ist die eigene Summenbildung und nicht Gesetzesinhalt.
7. `ruhegenussfaehig` (Grundmodul) und `Fragen.frage_ruhegenuss_14d`: `ruhegenussfaehig` liest nur die Karenzart, nicht die Voraussetzung aus Satz 1 (Dienstverhältnis, das nicht der Pensionsversicherung unterliegt). Die Antwort „Für die anderen vier Karenzarten ist die Antwort Ja“ nennt diese Annahme nicht. Ebenfalls fehlt der Hinweis, dass Satz 2 „im Sinne der §§ … AVRAG“ spricht; ob das für Beamte auf Grund einer gleichartigen Regelung gilt, sagt der Text nicht (offene Lesart).
8. `bundGesamt_mono`-Docstring „sinkt nie, wenn … einer der beiden Sätze steigt“: bewiesen ist die Aussage nur für `nurAufGrundAbs1 = true`; der Docstring sagt das nicht, der Name `bundGesamt_mono` auch nicht. Bei `none` gibt es nichts zu vergleichen. Einen Halbsatz ergänzen.

**Klasse 4 (Form, Prosa):**

9. `AustrianLawLean.lean` und `site/module.md` sind nicht erzeugt: `python3 tools/module_erzeugen.py --pruefen` meldet fehlende Zeilen für beide neuen Module (Import `AustrianLawLean.Fragen.PflegekarenzVersicherung` und Tabellenzeile). Gate rot, bis `python3 tools/module_erzeugen.py` gelaufen ist.
10. Kopfzeile „Zitate am 21. Dezember 2026 erneut gegen die geltende Fassung geprüft“: Der Zwischenspeicher trägt die Fassung vom 24. 7. 2023; Zeitpunkt der Prüfung und Abruf des Zwischenspeichers sind nicht dasselbe. Entweder „gegen den Zwischenspeicher“ schreiben oder mit `tools/zitate.py` laufen lassen und das Ergebnis nennen.
11. Befund und Frage 3: „Das Gesetz nennt keine Rundung“ gilt für §§ 29 und 30 AlVG; ob eine Rundungsregel aus anderen Gesetzen (Beitragsrecht des ASVG) greift, ist nicht geprüft. Besser: „§§ 29 und 30 AlVG nennen keine Rundung“.
12. Der Dateikopf sagt „Die Definitionen des Moduls bleiben unverändert“, führt aber zwei neue Definitionen ein (`bundGesamt`, `abrunden`). Präzisieren: „Die Definitionen des Grundmoduls bleiben unverändert.“
13. `Fragen/PflegekarenzVersicherung.lean` hat keinen Schlusssatz je Antwort („im Modell“), nur im Dateikopf; für `frage_rundung` und `frage_anderer_grund` genügt das, sonst keine Beanstandung. Die Fragen enthalten kein Wort „immer“ ohne Satz: „nie“ in `frage_rundung` ist durch `abrunden_summe_untergrenze/obergrenze` gedeckt, aber nur für gleichen Satz (siehe Fund 1).

## Geprüft und in Ordnung

* Wortlaut aller drei Zitate des Kopfes (siehe oben).
* `ruhegenussfaehig_nie_nein` und `ruhegenussfaehig_offen_gdw`: Allquantor über alle fünf Karenzarten, keine versteckte Hypothese; `_gdw` ist eine echte Äquivalenz; die Lesart des Schweigens ist im Docstring genannt.
* `versorgung_gdw` ist eine echte Äquivalenz (`isSome` genau bei `dienstverhaeltnis && nichtPensionsversichert`), `abs2_abs4_gleicher_bereich` für Satz 1 und Abs 4 ebenfalls.
* `bundGesamt` ist als **Anwendung** gekennzeichnet (Kopf, Docstring, Annahme 3).
* Rechtsprechung: „Keine eigene Abfrage; Grundmodul 0 Treffer“ ist ehrlich und ohne Anspruch auf mehr.
* Keine Umkehrschlüsse im Ergebnistyp: `none` und `.offen` statt `false`/`.nein`.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Rundungssätze mit getrennten Sätzen `s₁`, `s₂` neu bewiesen (`abrunden_summe_untergrenze`, `abrunden_summe_obergrenze`, `bundGesamt_abrunden`); Beispiel `rundungsabstand_erreicht` und `frage_rundung` mit 7 % und 23 %; Nachkommastellen: als nicht bewiesen gekennzeichnet. |
| 2 | Frage auf Pflegeteilzeit nach § 14d AVRAG, Dienstverhältnis ohne Pensionsversicherung, umgestellt. |
| 3 | Lesart zu Abs 2 Satz 2 und Abs 4 in Docstring, Befund und Frage genannt. |
| 4 | Frage umgedreht, Antwort beginnt mit „Offen“, Annahme ergänzt. |
| 5 | Entfaltungs- und Monotoniesätze als ausgewiesen gekennzeichnet; Modultabelle nennt `ruhegenussfaehig_nie_nein`, `abrunden_summe_untergrenze`, `rundungsabstand_erreicht`. |
| 6 | Neuer Satz `bundGesamt_bundTraegt`. |
| 7 | Voraussetzung des Satzes 1 als nicht gelesen genannt (Docstring, Befund, Frage); Beamte/gleichartige Regelung nicht entschieden. |
| 8 | Docstring von `bundGesamt_mono` nennt `nurAufGrundAbs1 = true`. |
| 9 | `module_erzeugen.py` im Integrationscommit. |
| 10–12 | Kopfzeile, „§§ 29 und 30 AlVG nennen keine Rundung“, „Definitionen des Grundmoduls“ angepasst. |
| 13 | durch Fund 1 gedeckt. |
