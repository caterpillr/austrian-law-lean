# Review C: EStG- und UStG-Allaussagen, Lesung ohne Vorwissen (2026-12-22)

Inoffiziell, keine Rechtsauskunft.

Gelesen wurden die Module, Fragen und die beiden Basismodule `EStG.Jahresausgleich` und `EStG.LohnsteuerBesondere` gegen den Gesetzestext, ohne die
früheren Reviews. Nicht gebaut. Kein Fund der Klasse 1 (verkehrte Ungleichung oder Rundung).

## Klasse 2 (Modell oder Antwort widerspricht dem Wortlaut) und Erledigung

1. `unterschiedsbetrag` zieht die Posten beider Listen des § 73 Abs 2 zusammen ab; `frage_wer_kuerzt` sagte, es mache keinen Unterschied, wer kürzt.
   **Erledigt:** Frage gestrichen, Befund und Docstrings nennen die Grenze. Die Funktion des Ausgangsmoduls ist unverändert.
2. `arbeitgeberZustaendig` bejaht bei Krankheit oder Karenz auch neben gleichzeitigen Bezügen. 3. `zustaendigkeit` stellt den Arbeitgeber auch vor die
   Gründe nach § 72 Abs 2 und 3. **Erledigt:** `zustaendigkeit_arbeitgeber_gdw` gestrichen; der Vorrang steht als Lesart des Ausgangsmoduls mit Grenze im
   Befund. Die Funktionen sind unverändert.
4. `aufrollung` begrenzt den Betrag nach § 77 Abs 4a Z 2 nicht auf die nach § 67 Abs 10 versteuerten Bezüge. **Erledigt:** Satz
   `aufrollung_abs1_ergibt_kontrollsechstel` gestrichen, Grenze in Befund und Docstring, Beispiel geändert. Die Funktion ist unverändert.
5. Dass eine neue Erklärung nach § 129 Abs 6 Z 5 die Sperre aufhebt, sagt der Text nicht ausdrücklich. **Erledigt:** als Lesart des Ausgangsmoduls
   gekennzeichnet.
6. `vorlageRechtzeitig` zählt die Vorlage am Tag der ersten Auszahlung als ‚vor‘. **Offen** (Ausgangsmodul, kein Satz behauptet dort `ja`).
7. § 82a: Die Begründung ‚der Text sagt nicht, dass die Haftung bleibt‘ war falsch; Abs 1 ordnet die Haftung an. **Erledigt:** Begründung berichtigt; die
   Antwort bleibt `offen`, weil Abs 3 die nicht gelesenen beiden letzten Sätze des § 67a Abs 3 ASVG für anwendbar erklärt.
8. `lohnzettelUnterbleibt` gibt über 100 Euro `offen`, der Wortlaut spricht für `nein`. **Offen** (Ausgangsmodul, im Modul schon offengelegt).

## Klasse 3 (überzogen oder Lesart nicht gekennzeichnet) und Erledigung

9. Die erfolglose Erinnerung (§ 79 Abs 3) wird auf beide Fälle bezogen: als Lesart gekennzeichnet.
10. `neuberechnungAbs4_some_gdw` prüft die Sperre bei Krankengeld nicht: im Docstring und Befund genannt.
11. Die Restzahlung der KESt wurde aus der geschätzten statt aus der tatsächlichen Steuer gerechnet: Sätze zur Restzahlung und `frage_rest_bleibt`
    gestrichen, dafür `vorauszahlung_mono`.
12. `haftung_umfasst_abwaerts` versprach ‚genau dann‘ und war als Lesart nicht gekennzeichnet: berichtigt.
13. `gesperrt_gdw` hat keine Untergrenze: im Docstring genannt.
14. Änderung des Ortes (§ 25a Abs 9) war zu weit beschrieben: eingeschränkt.
15. Für die Fristverschiebung waren die falschen Vorschriften genannt: jetzt § 108 Abs 3 BAO oder § 903 ABGB.
