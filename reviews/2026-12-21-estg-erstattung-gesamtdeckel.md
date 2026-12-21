# Review EStG § 33 Abs 8 Z 1, 2, 3, 5: Gesamtdeckel der Erstattung (zwei Lesarten)

Stand: Worktree `w1221-28`, Branch `fleet/estg-erstattung-gesamtdeckel`. Gegenstand: `AustrianLawLean/EStG/ErstattungGesamt.lean` und `AustrianLawLean/Fragen/ErstattungGesamt.lean`. Wortlaut gelesen aus `.ris-cache/NOR40279893.txt` (Fassung ab 30. 7. 2026), Ausgangsdefinitionen `avabErstattungCent`, `svRueckerstattungCent` in `EStG/Absetzbetraege.lean` (und `svRueckerstattung_schranken` in `EStG/AbsetzbetraegeAllaussagen.lean`). Nichts geändert außer diesem Bericht; kein Gate, kein Vollbau. Beide Module gebaut (`lake build AustrianLawLean.EStG.ErstattungGesamt AustrianLawLean.Fragen.ErstattungGesamt --wfail`): grün.

## Befunde

**Klasse 1 (falsches Recht)**

Keine. Die Zitate von Abs 8 Z 1 und Z 5 stimmen wörtlich mit dem Zwischenspeicher überein (Z 5 mit Auslassung „…“, zulässig). Die Paraphrase von Z 2 und Z 3 (55 % bzw. 80 % der Werbungskosten, Höchstbetrag, Zulagenkürzung in Z 3 Satz 2) stimmt mit dem Text.

**Klasse 2 (offene Lesart im Text entschieden, fehlender Erzeugerschritt)**

1. **Kopf, „Nicht modelliert“: Kindermehrbetrag „nicht unter Z 5“** (`ErstattungGesamt.lean`, Modulkopf). Der Satz „der nicht unter Z 5 fällt (Z 5 nennt ‚Erstattung‘ in Abs 8)“ entscheidet eine Lesart als Tatsache, mit einer Begründung, die nicht trägt: Abs 7 sagt selbst „als Kindermehrbetrag zu erstatten“, und Z 5 spricht nur von „der Erstattung“. Wahr ist: Abs 7 knüpft an die Einkommensteuer nach Abs 1 (unter 700 Euro, Ergebnis nie negativ), Z 5 begrenzt mit der Steuer unter null nach Abs 1 und 2; der Wortlaut sagt nicht, ob der Kindermehrbetrag in „die Erstattung“ der Z 5 eingerechnet wird. Die Antwort auf die Frage nach dem Gesamtdeckel hängt daran (Kindermehrbetrag plus AVAB plus SV-Rückerstattung; im Ausgangsbeispiel `beispiel_negativsteuer_2026` stehen 700 Euro Kindermehrbetrag neben 1 912 Euro). Richtig: als dritte Lesart oder als „nicht geregelt/offen“ führen (Kopf, Abschnitt „Lesarten“), nicht als Ausschluss. Dazu: `frage_doppelt` (`Fragen/ErstattungGesamt.lean`) spricht von „der Summe der beiden Erstattungen“; wer den Kindermehrbetrag hinzuzählt, liest „Nein“ falsch. Annahme in die Antwort.
2. **Erzeugte Dateien nicht nachgezogen.** Der Commit enthält weder `AustrianLawLean.lean` noch `site/module.md` (`grep ErstattungGesamt` in beiden: kein Treffer), obwohl das Modul eine `-- Modultabelle:`-Zeile trägt. `python3 tools/module_erzeugen.py --pruefen` meldet das als Fehler. Erneut erzeugen (`python3 tools/module_erzeugen.py`) und mitcommitten; sonst ist auch das Fragenmodul nicht in der Bibliothek importiert.

**Klasse 3 (überstarke Prosa, fehlender Beleg, fehlende Sätze)**

3. **Befund „scharf“ verweist auf den falschen Beleg** (`ErstattungGesamt.lean`, Kopf, Befund „Obergrenze der Einzelsumme“): „scharf (`einzeln_gegen_gesamt` mit AVAB und SV-Betrag je mindestens der negativen Steuer)“. In `einzeln_gegen_gesamt` ist der AVAB 612 Euro bei 1 000 Euro negativer Steuer, also kleiner als die negative Steuer; die Summe ist 1 612, nicht 2 000 Euro. Das Doppelte zeigt nur das unbenannte `example` mit Steuer −500 Euro. „Scharf“ für alle Eingaben (jede Eingabe mit AVAB und SV-Betrag ≥ negative Steuer ergibt genau das Doppelte) ist nicht als Satz bewiesen. Richtig: Befund auf das Beispiel (−500 Euro) beziehen und „im Beispiel“ schreiben, oder den Satz `erstattungEinzeln_gleich_doppelt` (Voraussetzung `-s ≤ a`, `-s ≤ min (p*sv/100) d`, `s < 0`) ergänzen; der Name des Docstring-Beispiels im Befund anpassen.
4. **Z 1 „insoweit“ fehlt in der Lesartenbegründung** (`ErstattungGesamt.lean`, Kopf „Lesarten“). Z 1 sagt „ist insoweit der Alleinverdienerabsetzbetrag oder der Alleinerzieherabsetzbetrag zu erstatten“, begrenzt den AVAB also schon aus eigenem Wortlaut auf die negative Steuer; nur für Z 2 und Z 3 steht die Begrenzung allein in Z 5. Das ist für die Lesart relevant (Z 5 wäre für Z 1 überflüssig, wenn es nur Einzelbegrenzung meint; spricht eher für Z 5 als Gesamtbegrenzung, ist aber ein Auslegungsargument, kein Beleg) und gehört, ausdrücklich als solches gekennzeichnet, in den Kopf. Außerdem: Z 2 und Z 3 schließen einander aus (Verkehrsabsetzbetrag nach Abs 5, Pensionistenabsetzbetrag nach Abs 6 nur, wenn Abs 5 nicht zusteht); es gibt also höchstens AVAB plus eine SV-Rückerstattung, das Modell trägt das nicht in einer Eingabe und der Kopf sagt es nicht.
5. **Keine Judikatur-Abfrage, kein Abschnitt `## Rechtsprechung`.** Der Kopf sagt ehrlich „keine Suche im RIS für dieses Modul“. Nach AGENTS 2.2 und `PAKET.md` braucht die Kernbestimmung eine Judikatur-Abfrage (`tools/ris.py judikatur "EStG § 33" --gericht Vwgh --text`), auch wenn sie ohne Treffer endet; erst dann darf „Wortlautfrage ohne eigenen Rechtssatz“ stehen. Offline nicht prüfbar, deshalb Hinweis, nicht Fehler. Ohne Abfrage steht die Frage `frage_avab_und_sv_zusammen` mit „Offen“ auf einer ungeprüften Annahme („keine Rechtsprechung dazu gelesen“ ist dort immerhin als Annahme genannt).
6. **Ausgangsmodul entscheidet Lesart A still weiter.** `svRueckerstattungCent` (Docstring: „stets begrenzt durch die negative Steuer nach Z 5“) und `avabErstattungCent` tragen weiter keinen Hinweis, dass die Lesart A eine von zwei ist; `AbsetzbetraegeAllaussagen.lean` sagt im Kopf, die Gesamtbegrenzung sei „nicht bewiesen“, ohne Verweis auf das neue Modul. Hausregel „Offene Lesarten nicht im Code entscheiden“: wenigstens im Doc-Kommentar von `avabErstattungCent`/`svRueckerstattungCent` und im Befund der Allaussagen auf `ErstattungGesamt` verweisen (Lesart A, Gesamtdeckel offen). Eine Änderung der Definitionen ist nicht nötig.

**Klasse 4 (Prosa, Namen, Kleinigkeiten)**

7. **„beweist für beide Lesarten die Schranken“** (Kopf, „Lesarten“): Für Lesart A beweist das Modul nur `erstattungEinzeln_le_doppelt`; die Einzelschranken sind aus dem Ausgangsmodul übernommen (`avab_erstattung_schranken`, `svRueckerstattung_schranken`). Formulierung anpassen.
8. **Befund 1** (Kopf): „612 Euro AVAB und 1 300 Euro SV-Deckel“ ergeben 1 612 Euro; tatsächlich erstattet Lesart A bei −1 000 Euro nur 1 000 Euro der SV (Z 5 je Einzelbegrenzung), weil min(1 300, 1 000) gilt; die SV-Beiträge (2 400 Euro, 55 % = 1 320 Euro) fehlen in der Prosa. Mit den Beträgen aus `einzeln_gegen_gesamt` nennen (Eingabe 240 000 Cent SV-Beiträge).
9. **Modultabelle** nennt „§ 33 Abs 8 Z 1, 2, 5“, das Modul behandelt (über `svRueckerstattungCent` mit Prozentsatz 80) auch Z 3; keine `@key`-Tags (Opt-in, daher kein Gate-Fehler). Z 3 in der Zeile ergänzen. Kopf nennt Z 2 „(Arbeitnehmer)“, der Text sagt „Steuerpflichtige, die Anspruch auf den Verkehrsabsetzbetrag haben“; „Arbeitnehmer“ ist eine Umschreibung und gehört in ‚…‘ oder weg.
10. **`erstattungGesamt_mono`:** Die Hypothese `hn : s < 0` wird nicht gebraucht (ist `s ≥ 0`, ist die linke Seite 0). Harmlos, aber der Docstring („bei größerer negativer Steuer nie weniger“) gilt ohne sie; Hypothese streichen oder den Grund nennen.
11. **Frage 1** (`frage_avab_und_sv_zusammen`): Antwort „Offen“ am Anfang ist richtig. Ergänzen, was in beiden Lesarten feststeht: mehr als 1 612 Euro gibt es in keiner (`erstattungEinzeln` ist das Maximum), und dass der Betrag von 1 000 Euro negativer Steuer nach Abs 1 und 2 schon die Absetzbeträge enthält (Annahme: im Beispiel ist die Steuer vor Absetzbeträgen 912 Euro; die Absetzbeträge nach Abs 2 sind im Eingang schon abgezogen). Dasselbe bei Frage 2: Annahme „ohne Kindermehrbetrag“ (siehe Befund 1).
12. **Abrufdatum:** Kopf nennt „abgerufen aus dem Zwischenspeicher“ ohne Datum. Das Datum der Abfrage ergänzen (die Zahl `03.09.2026` am Ende der Cache-Datei ist das Änderungsdatum, nicht das Abrufdatum).

## Geprüft und in Ordnung

* **Rechnungen der Grenzbeispiele** (nachgerechnet, im Build durch `decide` bestätigt): Steuer −1 000 Euro: AVAB min(612, 1 000) = 612, SV min(min(55·2 400/100 = 1 320, 1 300), 1 000) = 1 000, Summe 1 612; B = min(1 612, 1 000) = 1 000. Steuer −1 912: 612 + 1 300 = 1 912 = B. Steuer −1 911,99: A = 612 + 1 300 = 1 912, B = 1 911,99 (also „einen Cent weniger“ stimmt). Steuer −500: A = 500 + 500 = 1 000 (das Doppelte), B = 500. Steuer 0: beide 0.
* **`erstattungGesamt_le`, `erstattungEinzeln_le_doppelt`, `erstattungGesamt_eq_einzeln_gdw`:** Aussagen entsprechen den Docstrings; `_gdw` ist eine echte Äquivalenz mit Allquantor über alle Eingaben und der Voraussetzung `einzeln ≤ max 0 (-s)` offen in der Aussage. Der Befund „genau dann, wenn die Einzelsumme die negative Steuer nicht übersteigt“ stimmt.
* **Lesart B** (`erstattungGesamt`) ist gleich `min (a + sv) N` mit ungekappten Einzelposten (die Einzelkappen ändern das Minimum nicht); die Aussage im Kopf „Gesamtbetrag hängt von der Reihenfolge nicht ab, nur die Verteilung“ ist deshalb richtig, die Verteilung ist als nicht modelliert genannt.
* **Z 3 Zulagenkürzung** (Satz 2) und Z-3-Satz „80 % der Werbungskosten im Sinne des § 16 Abs. 1 Z 4, höchstens 723 Euro“ im Kopf richtig als nicht modelliert aufgeführt.
* **Lesart-Markierung:** Beide Lesarten sind als Lesart benannt, der Wortlaut „in der Einzahl“ ist richtig beobachtet, kein Ergebnis legt eine Lesart fest, die Frage 1 steht auf „Offen“. Namen `erstattungEinzeln`, `erstattungGesamt` sagen nicht mehr als sie tun; `_gdw` nur bei der Äquivalenz.
* Keine `sorry`, kein `axiom`, kein `-/` im Kommentarinneren; Satznamen im Projekt eindeutig (`grep`); keine Wertung als `Bool`.

## Zusammenfassung

Zitate, Rechnungen und Sätze stimmen. Zu beheben vor dem Merge: Befund 2 (erzeugte Dateien), Befund 1 (Kindermehrbetrag nicht als Tatsache ausschließen), Befund 3 (Beleg für „scharf“), Befund 5 (Judikatur-Abfrage nachholen, soweit Netz verfügbar).

## Erledigung

| Nr | Erledigung |
|----|------------|
| 1 | Kopf: Kindermehrbetrag als offene Lesart geführt, alle Sätze „ohne Kindermehrbetrag“; Annahme in beiden Fragen ergänzt. |
| 2 | `AustrianLawLean.lean` und `site/module.md` im Integrationscommit erzeugt. |
| 3 | Befund „scharf“ auf das Beispiel mit 500 Euro bezogen, „nicht als Satz bewiesen“ vermerkt. |
| 4 | „insoweit“ in Z 1 als Auslegungsargument, Ausschluss Z 2/Z 3 im Kopf ergänzt. |
| 5 | Nicht erledigt: RIS außerhalb der Abfragezeiten; im Kopf („Nicht modelliert“) und in `PR.md` als offen genannt. |
| 6 | Bewusst keine Änderung am Ausgangsmodul (Definitionen unberührt); Verweis steht in `PR.md` als Vorschlag. |
| 7–10, 12 | Prosa angepasst (Lesart A, Beträge, Z 3 in der Tabelle, Umschreibung entfernt, Hypothese `hn` gestrichen, Abrufdatum als nicht festgehalten vermerkt). |
| 11 | Annahmen und „in keiner Lesart mehr als 1 612 Euro“ in Frage 1 und 2 ergänzt. |
