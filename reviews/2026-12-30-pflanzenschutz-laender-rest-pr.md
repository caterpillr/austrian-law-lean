# Review vor PR: Pflanzenschutzmittel in Salzburg, der Steiermark und Wien

Geprüft: `SbgPSMG/{Strafen,Verwendung}`, `StmkPSMG/{Ausbildung,Strafen}`, `WrPSMG/{Strafen,Verwendung}`, `Fragen/PflanzenschutzLaender`
(alle unter `AustrianLawLean/`) und der Befund `site/beitraege/befunde/Pflanzenschutz-Laender-Sbg-Stmk-Wr.md`. Gegen die
zwischengespeicherten RIS-Texte, ohne neue Abfrage und ohne Build. Erst eigene Antworten, dann Modell, dann das frühere Review.

Ohne Fund: Höchstbeträge und Gruppen (§ 26 Sbg., § 20 Stmk., § 11 Wien), Verdoppelung im Wiederholungsfall (nur Steiermark), Altersgrenze 14,
Ausnahmen § 3 Abs 1 Stmk. und § 6a Abs 3 Wien, Übergang § 12 Abs 3 Wien. Die früheren Funde 1 bis 3 sind behoben.

## Funde

1. **Klasse 1, Befund Wien zu weit.** Der Befund sagt, wer ein chemisch-synthetisches Mittel ohne Ausnahme nach § 6a Abs 3 auf einer
   Stadtfläche verwendet, verstößt gegen § 6a Abs 2. Abs 2 erlaubt Mittel mit geringem Risiko und für die biologische Produktion geeignete,
   ob chemisch-synthetisch oder nicht; das Modell sagt dort selbst `ja`.
   Fix: „… ein Mittel, das weder geringes Risiko hat noch für die biologische Produktion geeignet ist (und kein Grundstoff ist) …“.
   Im selben Text „Ausbildung ohne Notwendigkeit“ durch „Notwendigkeit nach den Ausbildungsvorschriften“ ersetzen. Im Befund von
   `WrPSMG/Verwendung` („nur risikoarme oder biologische Mittel“) die Grundstoffe nennen.

2. **Klasse 2, Steiermark „gilt seit dem 26. Februar 2020“** (Frage `frage_stmk_strafe_ausbildung`). Für Z 2 nannte schon die Vorfassung
   (`LST40004713`, ab 1. 1. 2014) 3.500 und 7.000 Euro; die Pflicht gilt seit 26. 11. 2015.
   Fix: „Das steht in der seit 26. Februar 2020 geltenden Fassung; die Beträge für Z 2 sind nicht neu.“

3. **Klasse 2, Salzburg „seit dem 1. Jänner 2026“** (Frage `frage_salzburg_strafe`, Befund). Die Vorfassung (`LSB40016466`, ab 26. 11. 2015)
   nannte denselben Höchstbetrag von 10.000 Euro. Fix: „in der seit 1. Jänner 2026 geltenden Fassung; die Vorfassung nannte denselben Betrag,
   das Modell rechnet mit ihr nicht.“ Denselben Satz in den Kopf von `SbgPSMG/Strafen`.

4. **Klasse 2, Verweisfehler Wien nur zur Hälfte benannt** (`WrPSMG/Strafen`). Der Verdacht trifft zu, und zwar für **lit c und lit d**:
   lit c zitiert „(§ 4 Abs. 2)“, das Vorweisen der Bescheinigung steht aber in § 4 Abs 3; lit d zitiert § 4 Abs 3, der Lichtbildausweis steht
   in Abs 4. Die Vorfassung (`LWI40010731`) zitierte Abs 3 und Abs 4. (Die Vorfassung des § 4 selbst lag nicht vor.)
   Fix: Befund auf beide Buchstaben erweitern, Vorfassung nennen, „offen, siehe PR-Text“ streichen, beim Konstruktor `bescheinigung1000`
   denselben Hinweis. Eine Seite unter `site/fehler/` samt Issue (AGENTS.md 8a) braucht die Freigabe des Eigentümers.

5. **Klasse 2, Lichtbild-Frage** (`frage_wien_lichtbild_strafe`). Die Antwort beginnt mit „Offen“, der Satz beweist 1.000 Euro, und das
   Modell hat hier keinen offenen Ausgang. Die Pflicht gilt nur bei einer **gleichwertigen** Bescheinigung ohne Lichtbild (§ 4 Abs 4).
   Fix: „Bis zu 1.000 Euro, wenn ich mit einer gleichwertigen Bescheinigung ohne Lichtbild arbeite (§ 4 Abs 4, § 11 Abs 1 Z 2 lit d). Die
   Strafbestimmung nennt dabei § 4 Abs 3; das sieht nach einem Verweisfehler aus.“

6. **Klasse 2, `verwaltungsuebertretung .nein = .ja`** (Salzburg und Wien). Jede nicht gerichtlich strafbare Tat, auch eine erlaubte, gilt
   als Verwaltungsübertretung; ein Tatbestand wird nicht geprüft (früherer Fund 9, dieser Teil ist offen).
   Fix: Eingabe `tatbestandErfuellt : Wertung`, Ergebnis `Wertung.und tatbestandErfuellt (Wertung.nicht gerichtlich)`; Sätze und Beispiele anpassen.

7. **Klasse 2, Salzburg, gleichgestellte Bescheinigungen** (`SbgPSMG/Verwendung`). Das Feld `bescheinigung` nennt nur die Ausbildungsbescheinigung;
   nach § 6 Abs 12 sind Bescheinigungen anderer Länder gleichwertig (§ 26 Abs 1 Z 13 nennt weitere). Wer `false` setzt, bekommt zu Unrecht `nein`.
   „Für Fälle, die dort liegen, gibt das Modell keine Antwort“ stimmt nicht: die Funktionen antworten immer.
   Fix: Feld-Kommentar „Ausbildungsbescheinigung oder gleichwertige bzw. gleichgestellte (§ 6 Abs 12, § 21 Abs 1 Z 6, § 9)“; den Satz ersetzen durch
   „solche Fälle darf der Aufrufer nicht eingeben“.

8. **Klasse 3, „ohne Ausbildungsbescheinigung“ fehlt** in `frage_stmk_garten_beruflich`, `frage_wien_garten_nur_beruflich` und im Befund
   „Nicht beruflich und ohne Ausnahme: nein“ (`StmkPSMG/Ausbildung`). Mit Bescheinigung sagt das Modell `ja`. Fix: die drei Wörter ergänzen.

9. **Klasse 3, `StmkPSMG/Ausbildung`, „Nicht modelliert“:** § 3 Abs 3 bis 17 „stehen in den Strafen als Punkte“. § 20 Abs 1 Z 3 bis 12
   reichen nur bis § 3 Abs 13; Abs 14 bis 17 haben dort keinen eigenen Punkt. Fix: „Abs 3 bis 13“, Abs 14 bis 17 ohne eigenen Strafpunkt nennen.

10. **Klasse 3, `WrPSMG/Verwendung`:** „Ob ein Mittel zugelassen ist … ist Eingabe“; `Fall` hat kein solches Feld. Fix: „wird vorausgesetzt“.

11. **Klasse 3, „Verkaufsberatung ist frei“** (`SbgPSMG/Verwendung`). § 6 Abs 3 nimmt sie aus, § 26 Abs 1 Z 13 nennt diese Ausnahme nicht.
    Fix: „wird von § 6 Abs 3 nicht erfasst“ und die Abweichung zu Z 13 nennen.

12. **Klasse 4:** Es fehlen Sätze am ersten Geltungstag (26. 11. 2015 in Salzburg und der Steiermark) und zu `zulaessigAm` am 31. 12. 2025.
    Die Modultabelle führt Sätze, die nur eine Definition entfalten (`nachrangig`, `selbst_ausschluss`), als Schlüsselsätze.
    Der Kommentar zu `.behoerdlich` lässt die internationalen Abkommen aus.

Gesamt: 12 Funde, davon 1 Klasse 1, 6 Klasse 2, 4 Klasse 3, 1 Klasse 4.

## Erledigung

| Nr. | Behandlung |
|---|---|
| 1 | Behoben im Befund (geringes Risiko, biologisch, Grundstoffe). |
| 2 | Behoben in der Frage. |
| 3 | Behoben in Frage, Befund und Modulkopf. |
| 4 | Behoben: Befund für lit c und lit d, Verweis auf den PR-Text gestrichen. Eine Fehlerseite wird nicht angelegt. |
| 5 | Anders behandelt: Antwort bleibt ‚Offen‘, nennt jetzt die Voraussetzung und den Höchstbetrag von 1.000 Euro, da die Strafnorm auf einen Absatz ohne diese Pflicht verweist. |
| 6 | Behoben: neue Eingabe `tatbestandErfuellt` in beiden Modulen. |
| 7 | Behoben. |
| 8 | Behoben. |
| 9 | Behoben. |
| 10 | Behoben. |
| 11 | Behoben (Prosa; der Satzname bleibt). |
| 12 | Behoben: Grenzbeispiele, Modultabellen, Ausnahme `.behoerdlich`. |
