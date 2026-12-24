# Review vor dem PR: TSchischG, Ausflugsverkehr, Fortbildung, Verband, Disziplin, Aufsicht (24. 12. 2026)

Gegenstand: `AustrianLawLean/TSchischG/{Ausflugsverkehr,Fortbildung,Verband,Disziplin,Aufsicht}.lean`, `Fragen/SchischulVerband.lean`.
Grundlage: gespeicherte Gesamtfassung, Fassung vom 31. 12. 2025, gespeicherte LVwG-Erkenntnisse; kein RIS-Abruf, kein Build. Zuerst eigene
Antworten aus dem Gesetzestext, dann Vergleich.

Klasse 1: kein Fund.

## Klasse 2

1. `Aufsicht.ohneFruehereBewilligung`, `frage_aufsichtsorgan_karenz`: „in dem der Bestellung unmittelbar vorangegangenen Jahr“ kann auch das
   Kalenderjahr sein. Dann ist bei Bewilligung bis 4. 1. 2026 auch am 5. 1. 2027 keine Bestellung möglich. Die Frage sagt ohne Vorbehalt, dann
   „wäre es möglich“; die Funktion gibt `.ja`. Der Docstring nennt die Lesart, aber kein Satz zeigt den Unterschied, Befunde und Frage schweigen.
   Vorschlag: am 5. 1. 2027 `offen` (beide Lesarten rechnen), Frage und Beispiele anpassen.
2. `Ausflugsverkehr.inVorbehalt`: setzt nur `Einsatz.zulaessig` (§ 4a) ein. Eine Lehrkraft ohne Diplomniveau und ohne Aufsicht
   (`Lehrkraft.darfAusueben = .nein`, § 4b Abs 4 „dürfen … nur ausüben, wenn“) kommt damit in `Vorbehalt.einordnung` auf
   `befugtOhneSchischule`, obwohl § 51a die Berechtigung „nach den §§ 4a und 4b“ verlangt.
   Vorschlag: `Lehrkraft` mit `Wertung.und` einbeziehen, oder Docstring und `Vorbehalt`-Kopf nennen § 4b Abs 4 ausdrücklich als nicht geprüft.
3. `Fortbildung.naechsteVeranstaltungGeschuldet`: § 40 Abs 3 nennt Schischulinhaber und geprüfte Lehrkräfte, nicht die Anwärter. Anwärter sind
   aber „verpflichtet“ (`pflicht .anwaerter true = some …`), und die Funktion gibt dann `some .ja`. Vorschlag: `Gruppe` als Eingabe, `none` für
   Anwärter.

## Klasse 3

4. `Verband.beitragCent`: Bei freiwilligen Mitgliedern ohne Einkommen aus der Tätigkeit ergibt die Funktion 0, obwohl § 41 Abs 7 für sie einen
   eigenen Beitrag festsetzen lässt. Ob der 5-v.-H.-Deckel für sie gilt, ist offen und nirgends genannt.
5. `Disziplin.Verfahren.mitglied`: Wer nach der Tat ausscheidet, ergibt `.nein`. § 50 Abs 1 sagt nicht, zu welchem Zeitpunkt die Mitgliedschaft
   bestehen muss. Lesart nennen oder `offen`.
6. `Ausflugsverkehr.naechsteMeldung`: „jährlich“ wird fest als zwölf Monate gerechnet; die im Docstring genannte Gegenlesart (Kalenderjahr)
   kommt weder als `offen` noch als Satz vor.
7. `Aufsicht.aufhebungPflicht` ist die Identität (`widerspricht ↦ widerspricht`), also kein Modell. Streichen oder unter Nicht modelliert führen.
8. `Verband`, Befunde, und `site/befunde.md`: Für „dieselben Stimmen, anderes Ergebnis“ wird `umlauf_nur_strenger` angeführt. Der Satz beweist
   nur, dass im Umlauf Angenommenes auch in der Sitzung angenommen ist. Den Unterschied zeigen nur zwei `example`; als Satz beweisen und nennen.
9. Schlüsselsätze der Modultabellen und Befunde entfalten nur die Definition (`uebersenden_gdw_ausschluss`, `altes_mitglied_bleibt`,
   `nach_halber_stunde`, `antrag_ohne_parteistellung`, `dauerNachweis_gdw`, `ohne_taetigkeit_keine_pflicht`); nicht als ausgewiesen gekennzeichnet.
10. `Ausflugsverkehr`, Befunde: „Die Meldung ist keine Voraussetzung der Zulässigkeit“ steht als Tatsache; im Docstring von
    `Einsatz.zulaessig` ist es eine Lesart. Im Befund so benennen.

## Klasse 4

11. Fristen: `Disziplin.verjaehrt` lässt eine Höchstfrist ohne genannte Lesart unverschoben; `Aufsicht.amtswegigZulaessig` begründet das mit
    „keine Handlung der Partei“, es hängt aber eine Handlung der Behörde daran. `Verband.widerrufRechtzeitig` rechnet `plusTage 7` ohne
    Verschiebung an freien Tagen und ohne Hinweis darauf.
12. `Verband.imAmt`: Am fünften Jahrestag schon nicht mehr im Amt; nach § 902 Abs 2 ABGB gehört der Tag eher noch zur Amtsdauer.
13. `Verband.angenommenImUmlauf`: Dass der Präsident nicht mitstimmt (nur „übrige“), ist eine nicht genannte Lesart.
14. „…“ für Nicht-Wortlaut der geltenden Fassung: „alle `n` Jahre“, „Alle drei Jahre“ (`Fortbildung`), „zumindest zwei Jahre“ (alte Fassung,
    `Ausflugsverkehr`); nach Hausstil ‚…‘.
15. Arbeitsdatei PRUEFBLATT Abschnitt 4: „3.1.2027 (So) ja“ zu § 58 Abs 3; Code und Beispiel geben `offen`.

## Geprüft ohne Befund

Wortlautzitate der geltenden Fassung; Grenzen 5 v. H., 1 000 Euro, 60 Monate, drei Jahre; Meldung 19. 12. 2026, Jahresmeldung 2027/2028,
§ 58 Abs 3, § 55 Abs 5; Beschlussfähigkeit §§ 44, 45. LVwG-2024/24/2763-1 ist mit beiden Sätzen wiedergegeben; die gelesenen LVwG-Erkenntnisse
zum alten Recht widersprechen Modulen und Fragen nicht. PRUEFBLATT „no effect“, nachgelesen: § 42 (Aufgaben; Abs 1 lit i nennt nur die
Entgegennahme der Meldungen), § 56a (Datenverarbeitung), § 58 Abs 1 und 2: bestätigt.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Zwölfmonats- und Kalenderjahr-Lesart werden beide gerechnet, bei Abweichung `offen`; Beispiele, Frage und Befund nachgezogen. |
| 2 | `inVorbehalt` nimmt die Lehrkraft nach § 4b Abs 4 dazu. |
| 3 | `naechsteVeranstaltungGeschuldet` nimmt die Gruppe; Anwärter `none`. |
| 4, 5, 12, 13 | Lesart bzw. offener Punkt an der Stelle genannt. |
| 6 | Die Kalenderjahr-Lesart steht im Docstring; nicht gerechnet, offen. |
| 7 | `aufhebungPflicht` entfernt, unter „Nicht modelliert“ genannt. |
| 8 | Neuer Satz `umlauf_kann_abweichen`; Befund und Seite verweisen darauf. |
| 9 | Als ausgewiesen gekennzeichnet, aus der Modultabelle genommen. |
| 10 | Als Lesart gekennzeichnet. |
| 11, 14 | Fristlesarten genannt; Umschreibungen in ‚…‘. |
| 15 | Prüfblatt berichtigt. |
