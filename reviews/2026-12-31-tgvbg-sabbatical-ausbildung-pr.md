# Review: tgvbg-sabbatical-ausbildung (G-VBG 2012 Tirol, §§ 6a, 19, 21a, 36, 92a, 103, 104, 135)

Unabhängige Gegenprüfung gegen die zwischengespeicherten RIS-Texte (keine Abfragen, kein Bau; Aussagen über das Verhalten der
Funktionen stammen aus dem Lesen des Codes). Rechtsprechungsabfragen wurden nicht nachgeprüft.

## Ergebnis

Kein Fund der Klasse 1: Die Antworten der Fragen und die geprüften Grenzen (ein Viertel, dritter Antritt, drei und zwei Jahre,
14 Tage, 72 Monate, vier Jahre bis zum freien Jahr, Monatsfristen, Quartalsfrist) stimmen mit dem Text überein. Die Funde
betreffen Prosa, die weiter reicht als die Sätze, und zwei Randfälle.

## Klasse 2 (falsche oder überzogene Aussage)

1. **`TirGVBG/Wohnungsdienst.lean`, `tageweise_nur_form_frei`.** Der Docstring sagt, beim tageweisen Dienst entschieden ‚nur noch
   Datensicherheit und entgegenstehende Interessen‘. Auch `nurEinTeil` entscheidet noch (das eigene Beispiel darunter gibt mit
   `nurEinTeil = false` `.nein`). Richtig: Schriftform und Regelmäßigkeit ändern nichts. Der Befund im Kopf nennt außerdem für
   die Notwendigkeit von Datensicherheit und Interessen diesen Satz; er beweist nur die Unabhängigkeit von Schriftform und
   Regelmäßigkeit. Vorschlag: Sätze „ohne Zusage `.nein`“ und „Interessen `.ja` → `.nein`“ ergänzen.
2. **`TirGVBG/Grundausbildung.lean`, Befund zu `ein_viertel_genuegt`.** Der Befund sagt ‚wer höchstens ein Viertel versäumt‘. Der
   Satz beweist nur genau ein Viertel (`4v`, `v`) und eine Stunde mehr. Vorschlag: Allsatz `0 < s → v ≤ s → 4 * v ≤ s →
   alsAbsolviert t s v = some .ja`, oder die Prosa auf „genau ein Viertel“ kürzen.
3. **`TirGVBG/Ueberstundenpauschale.lean`, Kopf, Fassung § 115.** ‚Die Fassung 2021 bis 2025 verlangt in lit b dasselbe‘: Sie
   sagt „nach § 160 übergeführt“, die geltende „nach § 158 übergeführt“. In der Sache ist das die Folge der Umnummerierung
   (§ 160 Überführung alt, § 159 neu), aber nicht derselbe Wortlaut. Siehe Klasse 4, Punkt 1.

## Klasse 3

1. **`Fragen/TirGVBGDienst.lean`, `frage_sabbatical_bezuege`.** Die Antwort behauptet auch, Nebengebühren, Vergütungen und
   Kinderzulage würden in den Arbeitsjahren nicht gekürzt; der Satz beweist nur `bezugsanteil 12 60`.
   `Anfall.nebengebuehrenImSabbatical .dienstleistung = true` ließe sich anhängen (Kinderzulage steckt nur im Docstring dort).
   Außerdem gilt das „Ja“ nur, wenn das Sabbatical nicht vorzeitig endet (§ 92a Abs 2: Karenz u. a.; § 49b Abs 3: Neuberechnung).
   Die Frage sollte sagen „und es läuft bis zum Ende“.
2. **`Fragen`, `frage_leitung_vier_gruppen`, und `Paedagogik.aufteilung`.** § 152 Abs 2: Für Dienstverhältnisse von vor dem
   20. September 2006 gelten die §§ 21, 23, 29 alter Fassung weiter (nicht gelesen). `ausgleich` gibt dafür `none`, `aufteilung`
   und die Frage schließen den Fall nicht aus. Vorschlag: in der Frage ‚Dienstbeginn nach 2006‘ und im Kopf ein Satz dazu.
3. **`Sabbatical.lean`, Befund zu `ein_monat_beendet_nicht`.** Der Satz beweist einen einzigen Zeitraum (1. bis 31. März 2028),
   der Befund spricht allgemein von einem Monat. Als Beispiel formulieren.
4. **`Ueberstundenpauschale.ruht`, Monatsende.** Beginn 31. Jänner 2027: `plusMonate 1` kürzt auf den 28. Februar, der Vortag
   (27.) gilt als zweite Lesart, am 28. Februar kommt `offen`. Ohne gleichbezeichneten Tag endet die Frist nach § 902 Abs 2 ABGB
   am Monatsletzten, die Lesart ‚Vortag‘ gibt es dort nicht. Nur ein zu weites `offen`.

## Klasse 4

1. **Mutmaßlicher Verweisfehler, § 115 lit b G-VBG:** „nach § 158 übergeführt“, die Überführung steht seit 1. Jänner 2026 in
   § 159 (§ 158 ist das Optionsrecht; bis 2025 verwies lit b auf die damalige Überführung, § 160). Nach AGENTS.md 8a als Kandidat
   für die Seite „Fehler“ prüfen (Fassungsgeschichte, LGBl. Nr. 96/2025).
2. **`frage_pauschale_ruht`:** „weder Urlaub noch Dienstunfall“ sollte „Urlaub mit fortlaufendem Monatsentgelt“ heißen (§ 135
   Abs 5). `frage_tirgvbgdienst_pauschale`: „zwölfmal im Jahr“ steht in keinem Satz.
3. **`frage_homeoffice_tageweise`:** Der zweite Teil des Satzes zeigt die Datensicherheit, nicht die ebenfalls genannten
   entgegenstehenden Interessen.
4. **`Grundausbildung.alsAbsolviert`:** Der Docstring nennt die tatsächliche Absolvierung über einem Viertel eine Frage der
   Verordnung, das Ergebnis ist aber `.nein`. Entweder sagen, dass `.nein` sich auf § 36 Abs 6 bezieht, oder `.offen`.

## Geprüft ohne Fund

Wortlautzitate der fünf Köpfe gegen die neun genannten LTI-Texte (nur Großschreibung bzw. Auslassung ‚ist … zu gewähren‘ weicht
ab); Geltungsbeginn § 36 (Fassung davor: vorläufige Zulassung nach Zweckmäßigkeit) und § 135 (davor Rufbereitschaft).
Von den Zeilen „ohne Wirkung“ des Prüfblatts wurden §§ 150, 153 bis 155 nachgelesen und § 151 auf Abfertigung beschränkt
bestätigt; §§ 157, 158 nur nach Stichwörtern durchsucht; §§ 1 bis 5 und 5a nicht nachgeprüft.

## Erledigung

| Fund | Was geschah |
|---|---|
| Kl. 2, 1 | Docstring berichtigt; Sätze `ohne_datensicherheit_nein` und `interessen_entgegen_nein`. |
| Kl. 2, 2 | Allsatz `hoechstens_viertel_absolviert`. |
| Kl. 2, 3 und Kl. 4, 1 | Kopf berichtigt: alte Fassung nennt § 160; Überführung heute in § 159, der Verweis auf § 158 ist vermerkt. Keine Seite „Fehler“ in diesem Beitrag. |
| Kl. 3, 1 | Frage nennt „bis zum Ende“; Nebengebühren im Satz. |
| Kl. 3, 2 | Frage nennt Dienstbeginn nach 2006; Kopf schließt `aufteilung` für ältere Verhältnisse aus. |
| Kl. 3, 3 | Befund als Beispiel formuliert. |
| Kl. 3, 4 | `ruht`: ohne gleichbezeichneten Tag endet die Frist am Monatsletzten; Beispiele. |
| Kl. 4, 2 | „Urlaub mit fortlaufendem Monatsentgelt“; „zwölfmal im Jahr“ ist der Wortlaut des § 135 Abs 3 und bleibt in der Antwort. |
| Kl. 4, 3 | Interessen im Satz der Frage. |
| Kl. 4, 4 | Docstring sagt, worauf sich `nein` bezieht. |
