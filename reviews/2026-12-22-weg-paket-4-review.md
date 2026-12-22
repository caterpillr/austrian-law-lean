# Review: WEG 2002 Paket 4 (§§ 58–59, Art. 10 § 2, Art. 39), Commit 7a85d3de

Pfade relativ zu `AustrianLawLean/WEG/`.

## Befunde

1. **Klasse 1. Art. 10 § 2 Abs 2 (`art10p2/abs2/satz1`, `satz2`)**, `UebergangArtikel2003und2010.lean:93` (`vertretung10`, Beispiele ab :97).
   Falsch: Die Funktion macht auch in erster Instanz die Antwort vom Datum der angefochtenen Entscheidung abhängig. Für `.erste` liefert sie bis 31. 12. 2004 `none` („bisherige Vorschriften gelten“) und danach ein Ergebnis aus Abs 2, obwohl Satz 1 nur die Vertretung „in zweiter und dritter Instanz“ nennt und es in erster Instanz keine angefochtene Entscheidung gibt.
   Richtig: Abs 2 nur auf `.zweite` und `.dritte` anwenden; für `.erste` das Ergebnis aus Abs 2 offen lassen oder auf Abs 1 (`anhaengigeVerfahren10`) stützen, und das Beispiel `.erste .andere false = none` anpassen.

2. **Klasse 1. § 58g Abs 5 Satz 1 (`p58g/abs5/satz1`)**, `UebergangNovelle2022.lean:165` (`hoechstNutzwert58g`), Kopf Zeile 45.
   Falsch: „Der höchste Nutzwert, den der Antrag nach Satz 1 begehren kann“ wird immer als 3 × Nutzfläche angegeben. Der Text verlangt, dass der „dafür jeweils maßgebliche Schwellenwert“ nicht mehr überschritten wird; beim Regelnutzwert ist das das Dreifache des Wohnungs-Regelnutzwerts, beim Jahresmietwert das Verhältnis zum Wohnungsdurchschnitt.
   Richtig: Funktion, Docstring, Befund-Zeile und Bericht auf den ersten Fall (Nutzwert gegen Nutzfläche) einschränken oder die Obergrenze je Fall rechnen (beim Jahresmietwert mit beiden Lesarten).

3. **Klasse 3. § 58g Abs 5 Satz 1**, `UebergangNovelle2022.lean:168` (`hoechstnutzwert_nie_ueber`).
   Falsch: Der Satz ist eine reine Ganzzahl-Divisions-Aussage über `3 * flaeche / 100`, steht in Modultabelle und Befunden und bindet weder `schwelle58g` noch den Antrag.
   Richtig: beweisen, dass der so begrenzte Nutzwert die Schwelle nicht mehr überschreitet und der nächste schon, etwa `schwelle58g (.weg1975 (hoechstNutzwert58g f) f none) = .nein` und mit `+ 1` `= .ja`.

4. **Klasse 3. § 58 Abs 6 Satz 2 (`p58/abs6/satz2`)**, `UebergangNovellen2006bis2012.lean:262` und :268.
   Falsch: Das Beispiel `⟨…, erlassen := true⟩ ⟨2000,1,1⟩ ⟨2006,10,1⟩ = some 0` rechnet einen Erlass, der erst Jahre nach dem Tod verfügt wird, was bei letztwilliger Verfügung oder Schenkung auf den Todesfall nicht vorkommt. Außerdem sagt der Docstring zu `none`, die neue Fassung sei nicht angeordnet, auch wenn bei altem Erlass und Tod nach dem 30. 9. 2006 die Abs 1 bis 3 nach Satz 1 sehr wohl gelten.
   Richtig: ein mögliches Datenpaar wählen (Erlass vor dem Tod) und den Docstring so fassen, dass bei `erlassen` nur die Anordnung zu Abs 4 fehlt.

5. **Klasse 4. Art. 10 § 2 / Art. 39, Abschnitt Rechtsprechung**, `UebergangArtikel2003und2010.lean:22`.
   Falsch: „Das RIS führt Rechtsprechung zu diesen Übergangsbestimmungen nicht unter der Norm …“ ist eine Aussage über den RIS-Bestand, obwohl laut demselben Absatz und dem Bericht nicht abgefragt wurde.
   Richtig: nur „Nicht abgefragt“ (mit Grund, falls gewünscht, als Vermutung gekennzeichnet).

6. **Klasse 4. § 58g Abs 1**, `UebergangNovelle2022.lean:76` bis :90.
   Falsch: § 58g wird als Paar `(58, "g Abs 5")` kodiert, also als Absatz eines § 58; wer `(58, "…")` für § 58 liest oder § 58g sucht, liegt daneben.
   Richtig: Paragraph als Zeichenkette (`"58g"`) oder eigener Typ für die Stelle.

## Zusatzfragen

1. **§ 58g Abs 5.**
   * Voraussetzungen und Verknüpfung stimmen: (Nutzwert > 3 × Nutzfläche **oder** Regelnutzwert Geschäftsraum > 3 × Regelnutzwert Wohnung) **oder** Jahresmietwert (1948); beide „höher/mehr als“ sind strikt.
   * Jahresmietwert: `≤ 3×` nein, `> 4×` ja, dazwischen offen. Vertretbar.
   * Antragsberechtigt: Wohnungseigentümer eines solchen Geschäftsraums. Richtig.
   * Frist: 1. 1. 2022 bis 31. 12. 2024, beide Tage eingeschlossen. Der 31. 12. 2024 ist ein Dienstag, eine Verschiebung stellt sich nicht.
   * 20 vH: relativ zum früheren Anteil, nach oben und unten, Grenze eingeschlossen. Passt zu „von ihrem früheren Anteil“; die Rechnung mit verschiedenen Summen stimmt.
   * Änderung ohne Zustimmung: richtig (ein Antrag genügt, das Ausmaß ist gleichgültig).
   * Fehlerhaft ist nur die Obergrenze (Befunde 2 und 3).
2. **§ 58g Abs 6.** Zeitraum 1. 3. 2020 bis 30. 6. 2021 (beide eingeschlossen), Nachholfrist 30. 6. 2022 und Verlängerung um ein Jahr bei Ende zwischen 1. 7. und 31. 12. 2021 stimmen; Satz 2 hat zu Recht keine Pandemie-Voraussetzung. Die Rückwirkung (Inkrafttreten 1. 1. 2022 für bereits abgelaufene Fristen) und die Folge für den nächsten Turnus nach § 25 Abs 1 sind nicht modelliert; der Text sagt zum Turnus nichts. Kein Befund.
3. **Stichtage.** Alle Verknüpfungen und Grenztage stimmen (`nach` exklusiv; § 58d „an oder nach“ inklusiv; `vor` exklusiv; § 58g Abs 6 „bis zum“ inklusiv). Inkrafttreten und Anwendungsbereich sind getrennt. Die Anknüpfungen (Antrag, Tod, Vereinbarung, Erlassung, Verfahrensende, Gutachten, Abfertigung, Anhängigkeit, Errichtung, Einleitung) passen je Absatz. Ausnahme: Befund 1.
4. **§ 58 Abs 3, 6, 7, 8 und § 58c.** „ungeachtet“, „auch unabhängig vom“, „weiter“ und die Rückwirkung sind richtig gerechnet; über nicht genannte frühere Fassungen wird nichts behauptet (`offen`, `nichtGeregelt`, `none`).
5. **Häufige Fehler.** Kein Umkehrschluss zu `nein` in den Übergangsfunktionen gefunden; Wertungsfragen sind `Wertung` oder `Option`. Die `false`-Ergebnisse von `ausgenommen58`, `beschluss58g`, `ladestation58g` und `anteilInnerhalb20` stammen aus den jeweiligen Sachnormen. Zwei Funktionen mit verschiedener Antwort: nicht gefunden. `KlageEinverleibung.urteilsumfang` und `paragraph3Abs2Hindert58` widersprechen einander nicht.

## Werkzeuge

* `stellen --streng`: „29/29 Absätze, 46/46 Sätze zugeordnet; 0 Fehler, 0 Warnungen“. Die vier `@nicht-modelliert`-Begründungen tragen (Vollziehungsklausel, drei RIS-Anmerkungen).
* `hinweise`: 0 Fehler, 0 Hinweise.
* `mutiere` (aus dem Bericht, nicht nachgerechnet): 423 Mutanten, 395 gültig, 395 getötet, 0 überlebt, 28 ungültig; keine unbehandelten Zeilen. `nutzwertFassung` ohne gültigen Mutanten, mit gezieltem Mutanten behandelt.

## Satz für Satz

| Paragraph | Ergebnis |
|---|---|
| § 58 Abs 1 bis 5, 7, 8 | in Ordnung |
| § 58 Abs 6 | Befund 4 |
| §§ 58a, 58b | in Ordnung |
| §§ 58c, 58d, 58e, 58f, 58h | in Ordnung |
| § 58g Abs 1 | Befund 6 (Listen vollständig) |
| § 58g Abs 2 bis 4, 6 | in Ordnung |
| § 58g Abs 5 | Befunde 2, 3 |
| § 59 | in Ordnung (nicht modelliert, begründet) |
| Art. 10 § 2 Abs 1 | in Ordnung |
| Art. 10 § 2 Abs 2 | Befunde 1, 5 |
| Art. 39 | in Ordnung (Befund 5 betrifft auch den Modulkopf) |

Schlusssatz „Keine Rechtsauskunft. Siehe README.“ steht in den gelesenen vier Modulen.

## Eigene Mutanten

* `anteilInnerhalb20` ohne die Differenz nach unten, `UebergangNovelle2022.lean` (20-vH-Deckel): getötet.
* Ende der Antragsfrist 2025 statt 2024, `UebergangNovelle2022.lean:206`: getötet.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Gate, Vollbau, `tools/mutiere.py` (nur Bericht gelesen), Webseite, Axiomlauf.
* RIS-Trefferzahlen der Rechtsprechung (keine Abfrage).
* Ob BGBl. I Nr. 81/2020 den Wortlaut von § 12 Abs 3 geändert hat. Falls ja, rechnet `grundbuch58d` für Todesfälle ab 17. 8. 2015 mit der späteren Fassung und ohne das Antragsdatum des § 58f.
* Module aus Paket 3 (laut Auftrag), Inhalte früherer Fassungen.

## Behebung

1. Behoben: `vertretung10` gibt für die erste Instanz `none` (`vertretung10_erste_instanz`); Beispiele für die zweite Instanz und den Interessenvertreter.
2. Behoben: Obergrenze je Fall (`hoechstNutzwert58g`, `hoechstRegelnutzwert58g`, `hoechstJahresmietwert58g` in beiden Lesarten); wie der Regelnutzwert auf den Nutzwert wirkt, bleibt offen.
3. Behoben: statt `hoechstnutzwert_nie_ueber` drei Sätze über `schwelle58g` (`schwelle58g_an_der_grenze_nutzwert`, `schwelle58g_ueber_dem_regelnutzwert`, `schwelle58g_an_den_grenzen_mietwert`).
4. Behoben: Beispiel mit Erlass vor dem Tod; Docstring unterscheidet `none` mit und ohne Erlass.
5. Behoben: nur „Nicht abgefragt“.
6. Behoben: Paragraph als Zeichenkette (`("58g", "5")`).

Zusatz (§ 58f und `grundbuch58d`): aus dem Text nicht zu klären; als Annahme im Modulkopf und im Paketbericht genannt.
