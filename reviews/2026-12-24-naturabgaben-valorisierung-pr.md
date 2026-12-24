# Review (PR): Indexregeln der Naturschutzabgaben (Tirol § 19 Abs 5a, Vorarlberg § 13 Abs 4) und Tirol 2027

Gegenstand: `LandesAbg/NaturabgabenIndex.lean`, die Änderungen an `LandesAbg/Naturabgaben.lean`, `NaturabgabenAllaussagen.lean`,
`Fragen/Naturabgaben.lean`, `Faelle/Landesabgaben1.lean`, `site/` und `stand/`. Zuerst eigene Antworten aus den gespeicherten Gesetzes- und
Verordnungstexten, dann Vergleich. RIS nicht abgefragt, nicht neu gebaut; nur einzelne Werte von `valorisiert` ausgewertet.

**Ergebnis:** Kein Fund der Klasse 1. Die 18 Beträge der Verordnungen 2025 bis 2027 stimmen Ziffer für Ziffer; sie folgen mit 1,030, 1,033 und 1,032
aus dem gerundeten Vorjahresbetrag. Grenztage (14./15. 11. 2024, 31. 12./1. 1., Ende 2027) und die Vorarlberger Rechenfälle stimmen. Die
Wortlautzitate im neuen Modulkopf und die Trefferzahlen der Judikaturtabelle stimmen. Als wirkungslos für die Höhe nachgelesen: § 19 Abs 6, § 19
Abs 7 und Vorarlberg § 14; bestätigt.

## Funde

1. **Klasse 2, `LandesAbg/NaturabgabenIndex.lean`, Befund ‚Die Beträge können unter die des Gesetzes fallen‘.** ‚sinkt der Index, sinkt der Betrag‘
   gilt nicht allgemein und widerspricht dem Befund darüber (`abbau_bleibt_stehen`): `valorisiert 3000 990 1000 = some 3000`, der Index sinkt um
   1 v.H., der Betrag bleibt. `senkung_unter_gesetz` zeigt nur einzelne Fälle. Vorschlag: ‚Die Kappung gilt nur für Erhöhungen; eine Senkung des
   Index kann den Betrag unter den des Gesetzes drücken (bei 27,50 Cent und 2 v.H. auf 27 Cent)‘.
2. **Klasse 2, `Fragen/Naturabgaben.lean`, `frage_tirol_2027`.** ‚Gilt für den Abbau in Tirol im Jahr 2027 noch der Satz von 2026? Nein‘ knüpft an
   den Tag des Abbaus. Der Anspruch entsteht mit der Rechtskraft der Bewilligung (§ 19 Abs 4), und das Ausgangsmodul nimmt dieses Jahr als maßgebend
   (Annahme 5, Lesart). Gegenbeispiel: Bewilligung 2026 rechtskräftig, Abbau 2027: nach dieser Lesart 29 Cent, nicht 30. Vorschlag: ‚Gilt für einen
   Abgabenanspruch, der 2027 entsteht, noch der Satz von 2026?‘ und die Lesart nennen, wie in `fall_2027`.
3. **Klasse 4, `NaturabgabenIndex.valorisiert`, unveränderter Index.** Dass dann auch 27,50 Cent ungerundet bleiben, ist eine Wahl zwischen zwei
   Lesarten (Docstring nennt nur ‚zuerst die Grenze‘ als Lesart), und kein Satz zeigt den Zweig. Vorschlag: als Lesart nennen und
   `valorisiert 2750 100 100 = some 2750` neben `valorisiert 2750 999 1000 = some 2700` als Satz.
4. **Klasse 4, `Fragen/Naturabgaben.lean`, `frage_tirol_ueber_fuenf`.** Die Antwort ‚Aus 27,50 Cent würden 29 Cent‘ lässt die Voraussetzung weg.
   Vorschlag: ‚bei einem Indexanstieg von 10 v.H.‘ ergänzen.
5. **Klasse 4, Aktualisierung ohne Änderungstest.** `AustrianLawLean/Aenderungen.lean` hat keinen Vorher/Nachher-Satz zu LGBl. Nr. 106/2026
   (`AGENTS.md` Abschnitt 2 verlangt ihn bei jeder Aktualisierung). Vorschlag: 31. 12. 2026 29 Cent, 1. 1. 2027 30 Cent über `verlautbart`.
6. **Klasse 4, `site/steuern.md`, ‚Seilbahnen, Sportanlagen und Schneeanlagen (Tirol)‘.** Nennt nur die Beträge 2026; ab 1. 1. 2027 gelten 2,41
   Euro, 1,21 Euro (höchstens 48.313,66 Euro) und 36,23 Euro. Vorschlag: ergänzen.

## Erledigung

| Fund | Was getan |
|---|---|
| 1 | Befund in `LandesAbg/NaturabgabenIndex.lean` auf ‚kann den Betrag unter den des Gesetzes drücken‘ mit dem Zahlenfall beschränkt. |
| 2 | `frage_tirol_2027` fragt nach dem 2027 entstehenden Abgabenanspruch und nennt die Lesart (§ 19 Abs 4). |
| 3 | Lesart im Docstring von `valorisiert`; neuer Satz `ohne_aenderung`. |
| 4 | Indexanstieg von 10 v.H. in der Antwort von `frage_tirol_ueber_fuenf` ergänzt. |
| 5 | `test_tirol_naturschutzabgabe_2027` in `AustrianLawLean/Aenderungen.lean`. |
| 6 | Beträge 2027 in `site/steuern.md` ergänzt. |
