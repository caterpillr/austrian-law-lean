# Gegenprüfung Flurverfassung (Kärnten, Oberösterreich, Burgenland): Wirkungen, Agrargemeinschaften, Fristen, Strafen

Ein frischer Claude-Prüfer. Erst eigene Antworten aus Gesetzestext, Fragen und Signaturen, dann Vergleich mit dem Modell. Inoffiziell, keine Rechtsauskunft.

Gegenstand: `KtnFLG/Wirkungen.lean`, `OoeFLG/Wirkungen.lean`, `BgldFLG/Wirkungen.lean`, `Flurverfassung/Belastungen.lean`,
`Fragen/FlurverfassungWirkungen.lean`. Gesamtfassungen vom 26. 12. 2026. Nichts gebaut.

Ergebnis: Klasse 1: 0. Klasse 2: 0. Klasse 3: 2. Klasse 4: 8.

## Was geprüft wurde (und stimmt)

* Eigene Antworten zu allen Fragen decken sich mit den Modellantworten.
* Grenzen: K § 50 Abs 1 (2000 m², nur unbebaute Veräußerung), Oö § 36 Abs 1 (2000 m²), Bgld § 55 Abs 1 (1000 m²), Mehrheiten K § 66, Oö § 42 und
  § 68, Bgld § 62, Strafrahmen K § 117, Oö § 105, Bgld § 106.
* Fristenden: K § 108 und Bgld § 98 (30 Tage, Zivilrecht), K § 116 und Bgld § 105 (§ 33 Abs 2 AVG), Bgld § 57 (13. 11. plus 42 Tage ist der 25. 12., Ende 28. 12.).
* Strafen: § 22 Abs 1 VStG gilt in Oö und bei Bgld § 106 Abs 2; K § 117 und Bgld § 106 Abs 1 haben eigene Regeln. § 31 VStG ist als nicht modelliert genannt.
* Übergangsrecht gelesen: Oö § 107, Art II (Nov 85/1997), Art IV (Nov 86/2001); K Art II (10/2003, 10/2007, 60/2013), XXXIII, CXV, §§ 118, 119;
  Bgld §§ 108, 109. Kein Einfluss auf die heutigen Ergebnisse.
* Nachgelesen, „ohne Wirkung“ laut Prüfblatt: K § 1, K § 46 (Abs 4 befreit nur von Genehmigungen auf „anderen“ Landesgesetzen, also nicht von § 50 K-FLG),
  Oö §§ 29, 30 (keine Befreiung von Genehmigungen). Bestätigt.
* Rechtsprechung: Abfrage Bgld § 57 (VwGH) wiederholt, 7 Treffer wie im Kopf; das Zitat zu 2009/07/0040 ist wörtlich. Die Zitate zu 82/07/0179, 89/07/0072
  und 2009/07/0200 stimmen mit den gespeicherten Rechtssätzen.

## Funde

### Klasse 3

1. **`BgldFLG.Wirkungen.versagungWegenErwerbPreis`: notwendige Bedingung als `true`.** § 57 Abs 2 sagt „kann … nur dann versagt werden, wenn“ der Preis
   mindestens so hoch ist. Ist das erfüllt, folgt daraus noch nicht, dass versagt werden darf (die Agrargemeinschaft muss etwa ihr Vorkaufsrecht wirksam ausgeübt
   haben). `some true` liest sich aber als „darf versagt werden“; der Docstring erklärt nur `false`. Behebung: `Option Wertung`, Gebot höher als Preis `.nein`,
   sonst `.offen`; Beispiele und Docstring anpassen.
2. **Spannung zu § 57 Abs 1 Bgld. FLG nicht geführt.** Nach dem Wortlaut genügt die Erklärung, „das Anteilsrecht selbst erwerben zu wollen“, damit die
   Übertragung nicht durchgeführt werden kann. VwGH 2009/07/0040 verlangt zusätzlich ein Zahlungsangebot. Das Modell folgt dem Gericht (`vorkaufAusgeuebt`),
   das Modul hat aber keinen Abschnitt `## Spannungen`. Behebung: Eintrag (Art: Ergänzung) mit Wortlaut, Rechtssatz und
   `erklaerung_ohne_angebot_genuegt_nicht`, mit dem Hinweis, dass die Entscheidung zur damaligen Fassung erging.

### Klasse 4

3. **`OoeFLG.Wirkungen.bewilligungNoetig`:** § 6 Abs 1 letzter Satz nimmt Bergbauberechtigungen aus; die Funktion antwortet etwa bei `.bodenentfernung`
   trotzdem `true`. Steht unter „Nicht modelliert“, nicht im Docstring. Behebung: Eingabe `bergbau` wie im Burgenland oder die Annahme im Docstring nennen.
4. **Sonderteilung (`sonderteilungZustimmung`, Kopf „Zweidrittel (§ 62)“):** Das Gesetz rechnet an anderer Stelle ausdrücklich „nach Anteilen“ (Beschlüsse der
   Vollversammlung, einfache und Zweidrittelmehrheit). Dieses Argument für die Lesart „Anteile“ fehlt im Kopf; `.offen` bleibt vertretbar.
5. **Entfaltende Sätze als Schlüsselsätze:** `bgld_gericht_bleibt_uebertretung` (reines `rfl`, in Modultabelle und Befund), `ohne_schmaelerung_nie_versagen`
   (Modultabelle und Befund), `ausgedinge_bleibt` und `auszahlung_direkt_gdw` (Befunde in `Belastungen`), `ktn_rahmen_gleich`, `ooe_rahmen_gleich`,
   `zustimmung_schliesst_versagung_aus`. Behebung: im Docstring als ausgewiesen kennzeichnen oder in Tabelle und Befund durch Grenzfallsätze ersetzen.
6. **`Flurverfassung.Belastungen`, `bestehtNachPlan`:** VwGH 89/07/0072 erging zum Oö. Recht; für Kärnten und Burgenland ist das als Analogie zu kennzeichnen.
7. **`KtnFLG.Wirkungen.einstellungPflicht`:** Der Docstring sagt „`true` heißt“, der Typ ist `Wertung` (`ja`).
8. **`frage_bgld_gericht`:** „Ja“ folgt aus § 106 Abs 1 Bgld. FLG. Das Doppelbestrafungsverbot (Art 4 7. ZPEMRK) ist nicht geprüft; das gehört als Annahme in den
   Kopf oder in die Antwort („nach diesem Gesetz“).
9. **`frage_bgld_gericht`, Wortlaut:** „Und im Burgenland?“ ist ohne die vorige Frage nicht verständlich. Die Frage ausschreiben.
10. **`frage_ooe_strafe`:** Die Antwort beginnt nicht mit Ja, Nein oder Offen. Als Ja/Nein-Frage stellen („Kann die Geldstrafe mehr als 1 000 Euro betragen?“ Nein).

## Fazit

Zahlen, Grenzen, Fristenden und Strafrahmen stimmen mit dem Text überein. Vor der Endprüfung sollten die Funde 1 und 2 behoben werden.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `versagungWegenErwerbPreis` gibt `Option Wertung`: höheres Gebot `nein`, sonst `offen`. |
| 2 | Abschnitt `## Spannungen` in `BgldFLG/Wirkungen.lean` ergänzt. |
| 3 | Annahme (Bergbau) im Docstring von `OoeFLG.Wirkungen.bewilligungNoetig` genannt. |
| 4 | Argument für die Lesart nach Anteilen im Kopf ergänzt; bleibt `offen`. |
| 5 | Sätze als ausgewiesen gekennzeichnet; `bgld_gericht_bleibt_uebertretung` und `ohne_schmaelerung_nie_versagen` aus der Modultabelle genommen. |
| 6 | Analogie für Kärnten und Burgenland gekennzeichnet. |
| 7 | Docstring auf `ja` geändert. |
| 8 | Antwort nennt „nach diesem Gesetz“ und das nicht geprüfte Doppelbestrafungsverbot. |
| 9 | Frage ausgeschrieben. |
| 10 | Als Ja/Nein-Frage gestellt. |
