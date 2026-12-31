# Semantische Prüfung: Bauprodukte, Verwendung, Bereitstellung, Zulassung (fünf Länder), Zweitlesung

Geprüft: Diff von `BauprodukteLaender/Zulassung`, den fünf `…BauprodG/Zulassung` und `Fragen/BauprodukteZulassung`
gegen die Gesetzestexte von Burgenland, Niederösterreich, Steiermark, Vorarlberg und Wien (Stand 30. 12. 2026).
Nicht geprüft: Lean-Build, Fassungsdaten und Rechtsprechung im RIS (kein Abruf).

## Klasse 1 (verdrehte Ungleichung, Richtung)

Keine.

## Klasse 2 (Prosa widerspricht Satz)

1. `StmkBauprodG/Zulassung.lean`, Docstring `stmk_registrierungsfrist`: „Am 4. Mai läuft die Frist noch (der 2. Mai ist
   ein Samstag)“. Der Satz beweist für den 4. Mai 2026 `some .offen`, nicht `some .ja`; der zweite Halbsatz desselben
   Docstrings sagt selbst „offen“. Vorschlag: ersten Halbsatz streichen.
2. `Fragen/BauprodukteZulassung.lean`, `frage_stmk_registrierung_frist`: „spätestens am Montag, 4. Mai, ist die Frist
   vorbei“. Am 4. Mai ist im Modell offen, ob die Frist noch läuft; sicher vorbei ist sie erst ab 5. Mai. Vorschlag:
   „sie endet spätestens mit Ablauf des Montags, 4. Mai“.

## Klasse 3 (fehlende Fälle und Voraussetzungen)

3. „Jedenfalls bereitstellen“ für Produkte außerhalb der Listen fehlt in vier Ländern. Bgld § 2a Abs 3, Stmk § 3 Abs 3,
   Vlbg § 3 Abs 3 und Wien Art. 1 § 16 Abs 3 gelten für alle Bauprodukte mit Bautechnischer Zulassung. Modelliert ist
   der Satz nur innerhalb der ÖA- und ÖE-Funktionen; `@key …/abs3` behauptet ihn ganz. Nur NÖ hat `bereitstellungAndere`,
   obwohl NÖ § 4 Abs 3 die engere Regel („Andere Bauprodukte“) ist.
4. Schriftform nur in NÖ und Steiermark: NÖ § 12 Abs 1 und 3, Stmk § 12 Abs 1 und 4 verlangen den Zulassungsantrag und
   den Verlängerungsantrag „schriftlich“. `antragVoraussetzungen` und `verlaengerungRechtzeitig` haben dafür weder
   Eingabe noch Annahme; ein mündlicher Antrag ergibt `erfuellt` bzw. `.ja`. Bgld, Vlbg und Wien sagen nichts dazu.
5. `zeichenAnbringen` (alle fünf): Berechtigt ist nach dem Text nur der Hersteller bzw. die Herstellerin (Bgld § 11
   Abs 1, NÖ § 9 Abs 1, Stmk § 9 Abs 1, Vlbg § 10 Abs 2, Wien § 10 Abs 1). Die Funktion hat keine solche Eingabe; ein
   Händler mit registriertem Produkt erhält `erfuellt`. Eingabe ergänzen oder die Annahme im Docstring nennen.

## Klasse 4 (Unschärfen)

6. Die Köpfe der Ländermodule sagen „Jede Funktion hat einen `stichtag`“. `zulassungBefristung`,
   `verlaengerungRechtzeitig`, `altzulassungGilt` und `registrierungsfristLaeuft` haben keinen.
7. Wien: Die Beispiele `antragVoraussetzungen … false false true true` und `… true false true true` nehmen Sitz in der
   EU, aber nicht im EWR an. Das ist unmöglich und wird nicht abgefangen; `sitzEu := false` verwenden.
8. Die Zählweise der fünf Jahre (Erteilung 1. 3. 2026, Ende 1. 3. 2031 zulässig) steht in keinem Kopf als Annahme.
9. `frage_bgld_eu_ware` setzt Serienherstellung voraus (`serie := true`), die Frage sagt das nicht (§ 5 Bgld).
10. Vlbg § 14 Abs 1 nennt „Bevollmächtigte“, § 2 Abs 2 verweist auf die Begriffe der VO 305/2011. Ob daraus wie in
    Wien ein schriftlicher Auftrag und ein Sitz in der Union folgen, ist im Modul nicht erwähnt (die VO nicht gelesen).

## Ohne Befund

Zeichenregel je Land gegen den Satzbau (Bgld § 6 in Z 2, NÖ § 4 Abs 1 im Satz, sonst Schlussteil); „nicht
widersprechen“ und „entsprechen“; Serienbeschränkung; Registrierung samt Bgld § 8 Abs 5; Zurückweisung wegen
Unterlagen (nur Bgld, Vlbg, Wien); Anbringungsverbot (nur NÖ, Stmk); Vorarlberg § 36 Abs 1 lit i ohne Vorbehalt;
Altzulassungen (nur NÖ, Stmk); Entscheidungsfrist nur in der Steiermark.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| Klasse 2.1, 2.2 | Docstring und Antwort zur steirischen Frist berichtigt. |
| Klasse 3.3 | Als nicht gerechnet unter ‚Nicht modelliert‘ genannt. |
| Klasse 3.4, 3.5 | Als Annahme unter ‚Nicht modelliert‘ genannt (Schriftform in NÖ und Steiermark, Hersteller beim Einbauzeichen). |
| Klasse 4 | Kopfsatz zum Stichtag, Wiener Beispiele, Zählweise der fünf Jahre, Frage zum Burgenland und Vorarlberger Bevollmächtigte berichtigt bzw. genannt. |
