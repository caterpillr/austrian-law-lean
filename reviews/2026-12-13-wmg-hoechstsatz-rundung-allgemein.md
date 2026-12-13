Gemini nicht verfügbar (Quota), Review durch Claude-Subagent.

# Review: WMG/Zeitreihe.lean, Abschnitt "Höchstsatzvergleich für alle Beträge" und neuer Befund-Punkt

Geprüft: `ueberExakt_gdw`, `ueberGerundet_gdw`, `rund_hoechstens_ein_cent`, `ueberGerundet_impl_ueberExakt`, `ueber_mono`,
`rundungsfenster`, die zwei Beispiele, der Befund-Punkt im Dateikopf; Gegenstücke `paar_2024_2025_nur_rundung`, `grenze_2024`,
`grenze_2026`; `Mindeststandards.rund` (`(basis * promille + 500) / 1000`).

## Prüfergebnis

* Richtung der Ungleichungen: stimmt. `ueberExakt` ist `basis*promille < ms*1000`, also `basis*promille/1000 < ms` (Nat-Division
  abgerundet). `rund` liegt zwischen abgerundetem Anteil und diesem plus 1. Daher gerundet über ⇒ exakt über (nicht umgekehrt);
  "nachsichtiger, nie strenger" und "verschiebt die Grenze um höchstens einen Cent nach oben" stimmen mit den Sätzen überein.
* "höchstens ein Cent" / "nur ein einziger Betrag": `rundungsfenster` beweist, dass die Rechnungen genau für `ms = rund` und
  `rund = abgerundet + 1` auseinandergehen; das sind höchstens ein Betrag je Basiswert und Promillesatz. Prosa im Kopf und
  Docstring sagen nicht mehr. "ab einem halben Cent aufwärts" entspricht `+ 500` (Rest >= 500 von 1000).
* Zahlenbeispiele (Handrechnung): 115584*700 = 80 908 800, abgerundet 80908, `rund` = 80 909 300/1000 = 80909; 120901*700 =
  84 630 700, abgerundet 84630, `rund` = 84631; 122989*700 = 86 092 300, abgerundet 86092, `rund` = 86 092 800/1000 = 86092.
  Alle drei stimmen. Die Euro-Angaben in den Docstrings (809,08/809,09; 846,30/846,31; 860,92) stimmen.
* Annahme "kaufmännische Rundung ist Lesart": Der Kopf nennt sie ausdrücklich ("unter der Annahme 4"), Annahme (4) steht in der
  Annahmenliste ("weder WMG noch Verordnungen regeln die Rundung"). Die Sätze selbst sind in `rund` verankert.
* Passung zu `paar_2024_2025_nur_rundung`: Paarwerte 80909 (2024) und 84631 (2025) sind genau der Fall `ms = rund = abgerundet + 1`
  des Fensters; `grenze_2024` entspricht dem ersten Beispiel; `grenze_2026` (86092 nicht über, 86093 über, beidseitig) passt
  zum zweiten Beispiel (kein Fenster). Keine Widersprüche.

## Funde

* Klasse 4 (Prosa, `AustrianLawLean/WMG/Zeitreihe.lean`, Dateikopf-Befund "Rundung des Höchstsatzes ..." und Docstring des
  Beispiels 2026): "2026 gibt es das Fenster nicht" und "für jeden Betrag gleich" gelten nur für Basis 122989 bei 700 Promille
  (die Rechnung steht im Beispiel). Das Fenster ist eine Eigenschaft von Basiswert und Promillesatz, nicht des Jahres; ein
  Zusatz "bei 700 Promille" wäre genauer. Kein Fehler in einem Satz.

Sonst keine Funde. Nicht-Leerheit: `rundungsfenster` hat beide Ausgänge als Beispiele (2024/2025 mit Fenster, 2026 ohne).

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 4: "2026 gibt es das Fenster nicht" gilt nur für Basis 122989 bei 700 Promille | Befund im Dateikopf und Docstring des Beispiels nennen Basiswert und Promillesatz; das Fenster hängt nicht am Jahr. |
