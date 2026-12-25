# Review: AStG Ablehnung, Stellen, Parteien (25. 12. 2026)

Geprüft: `AStG/Ablehnung.lean`, `AStG/Stellen.lean`, `AStG/Parteien.lean`, `Fragen/AStGStellen.lean`, Prüfblatt. Klassen: 1 falsches
Ergebnis, 2 Wortlaut/Lesart/Satz stimmt nicht, 3 Lücke, 4 Prosa.

## Ergebnis Schritt 1 (nur Gesetzestext)

Eigene Antworten: 50 Euro genau: keine Ablehnung nach Z 3. Nicht geringfügiger Beitrag: nicht geschuldet (ohne gesetzliche Regel).
Unternehmer steigt aus: Schließung. Rechtsanwalt: nicht nötig. Internet Ombudsmann (Z 6): § 15 Abs 3 gilt nicht. Bestellung bis
30. 12. 2029: zu kurz. Grenztage 8./9. 1. 2016 wie im Modell. Alle sechs Fragenantworten stimmen überein. Abweichungen zeigten sich an
den Gegenfällen (Funde 1 bis 5). Zitate: `tools/zitate.py` OK. Funde 1 bis 4 mit `#eval` nachgestellt.

## Funde

1. **Klasse 1**, `Stellen.pflicht`: § 7 Abs 2 Z 10 lautet „Vorbedingungen, die die Parteien gegebenenfalls erfüllen müssen“. Das Modell
   verlangt die Angabe immer (Kopf und Docstring nennen nur Z 4, 12, 14). Stelle ohne Vorbedingungen, sonst alles da:
   `websiteVollstaendig = some false`. Vorschlag: Feld `vorbedingungen` in `Zutreffend`; `website_beispiele` (dann elf), Kopf anpassen.
2. **Klasse 1**, `Ablehnung.ohneVersuch` / `tatbestand` Z 6: Z 6 verlangt eine von der Stelle gesetzte, angemessene Frist, die ohne
   Nachholung verstrichen ist. `versuchNachgeholt = false` deckt auch „noch keine Frist gesetzt“, „Frist läuft“, „Frist unangemessen“.
   `alleVorgesehen { muster with versuchGlaubhaft := .nein }` gibt `some .ja`, damit auch `zuSchliessen` Z 4. Vorschlag: eigene Eingabe
   für die Frist (gesetzt, abgelaufen, angemessen als `Wertung`); läuft sie oder fehlt sie, nicht `ja`.
3. **Klasse 1**, `Ablehnung.tatbestand` Z 4 (über `Verfahren.ablehnbarWegenFrist`): Die neue Funktion gibt am freien Fristende ein
   feststehendes `ja`. Vorgebracht 15. 1. 2027, zwölf Monate, Ende Samstag 15. 1. 2028, eingereicht Montag 17. 1.: `some .ja`. Ob das
   Ende auf Montag rückt, ist nach dem eigenen Maßstab des Pakets (§§ 6 Abs 7, 14) offen. Die Einschränkung steht nur in `Verfahren`.
   Vorschlag: `Wertung.nicht ((Verfahren.fristende (plusMonate …)).rechtzeitig …)`, Zulässigkeit (12 Monate) davor; Grenzbeispiel.
4. **Klasse 1**, `Ablehnung.beendet`: § 17 Abs 2 sagt nur, wann das Verfahren als beendet gilt. Ohne Mitteilung (oder davor) folgt nicht
   „nicht beendet“ (Rückzug, Unzuständigkeit, Schließung nach Abs 1): `some false` ist ein Umkehrschluss. Vorschlag: `Option Wertung`
   mit `.ja` oder `.offen`.
5. **Klasse 1**, `Parteien.stellungnahmeInFrist`: Docstring fragt, ob die Stellungnahme „zu berücksichtigen“ ist; `.nein` bei Verspätung.
   § 12 Abs 6 gibt nur ein Recht innerhalb der Frist und verbietet die Berücksichtigung später Eingaben nicht (vgl. § 6 Abs 2).
   Vorschlag: als „besteht das Recht aus Abs 6 für diesen Eingang“ fassen (Docstring, Name des Satzes), sonst `.offen`.
6. **Klasse 2**, `Parteien.verschwiegen`: Parameter „Die Parteien haben anderes vereinbart“ gibt immer `.nein`, auch bei einer
   strengeren Vereinbarung. Der Kopf sagt „aufgehoben“, Signatur und Docstring nicht. Vorschlag: `vereinbartAufgehoben`.
7. **Klasse 2**, `Ablehnung.schliessung_bei_ablehnung`: `hv` setzt den Ablehnungsgrund selbst auf `.ja`; `hb` liefert nur das Datum. Die
   behauptete Verbindung `ablehnbar` zu § 17 ist nicht bewiesen. Vorschlag: `v.ablehnungsgrund` im Satz aus `ablehnbar d b` bilden.
8. **Klasse 2**, `Parteien.vorschlagMoeglich`: „Nur, wenn die Lösung auf andere Weise nicht erreicht wird“; der Text sagt „Wird …
   nicht erreicht, so kann“, ohne „nur“. Das `.nein` ist vertretbar, aber eine nicht ausgewiesene Lesart. Vorschlag: im Kopf nennen.
9. **Klasse 3**, `Ablehnung.kostenpflichtig`: § 6 Abs 5 erlaubt den Beitrag nur „bei Einleitung eines Verfahrens“. Das ist weder
   Eingabe noch Annahme; ein geringer Beitrag am Ende ergäbe `.ja`. Vorschlag: in Parameter und Docstring aufnehmen.
10. **Klasse 3**, alle drei Module: `stichtag` ist der Fragetag. Eine am 1. 12. 2015 eingelangte Beschwerde gilt mit Stichtag 2016 als
    eingeleitet, § 6 Abs 6 wird auf sie angewandt. Übergang ist nicht geregelt und nicht als Annahme genannt. Vorschlag: Kopf ergänzen.
11. **Klasse 3**, `Stellen.paritaetisch`: 0 und 0 Vertreter gilt als paritätisch (`some true`). Vorschlag: `none` oder `false`.
12. **Klasse 4**, Befunde/Modultabellen: `vertretung_nie_pflicht` (selbst „ausgewiesen“) und `kein_vorschlag_bei_loesung` sind bloße
    Entfaltungen und stehen als Schlüsselsätze (AGENTS.md: nicht zulässig). `kein_vorschlag_bei_loesung` sagt „zu unterbreiten“ (Text: „kann“).
13. **Klasse 4**, `frage_streitwert_an_der_grenze`: „Die Grenze wird nur abgelehnt“ (gemeint: die Beschwerde); der Zusatz zum Zugang ist
    durch keinen Satz der Frage gedeckt (nur `zugang_sperrt` für alle Ziffern).
14. **Klasse 4**, `Parteien` „Nicht modelliert“: „§ 15 Abs 1 Folgen eines Verstoßes gegen die Verschwiegenheit“ ist vermengt (Abs 1
    betrifft Nichtöffentlichkeit).

## Prüfblatt

Neu gelesen: § 2, § 3, §§ 20 bis 28. § 2: Die Zeile „Vorrang sektorspezifisch“ ist verkehrt, das AStG geht den sektorspezifischen
Umsetzungsbestimmungen vor (**Klasse 4**, Fund 15; „keine Wirkung“ trifft zu). § 3: Begriffe, zutreffend. §§ 20 bis 28: keine Wirkung auf
die Funktionen; § 25 Abs 4 (Entzug der Befugnis) berührt nur die Eingabe `berechtigt` in § 30.
Rechtsprechung: `ris.py judikatur "AStG §17" --gericht Justiz` am 25. 12. 2026 wiederholt: 0 Treffer, wie angegeben.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `Zutreffend.vorbedingungen` ergänzt, Z 10 nur bei Vorbedingungen Pflicht; Beispiele und Kopf angepasst. |
| 2 | Eingabe `nachfristAbgelaufen`; Z 6 liegt erst nach Ablauf der angemessenen Frist vor. |
| 3 | `versaeumt` rechnet Z 4 über `AStG.Verfahren.fristende`; Beispiel `versaeumt_freier_tag`. |
| 4 | `beendet` liefert ohne Mitteilung `offen`. |
| 5 | Umbenannt in `stellungnahmeGedeckt` und `nicht_gedeckt_gdw`; Docstring sagt, dass `nein` nur das Recht verneint. |
| 6 | Umbenannt in `vereinbartAufgehoben`; strengere Vereinbarungen sind `false`. |
| 7 | `zuSchliessenNach` ermittelt den Grund aus `ablehnbar`; `schliessung_bei_ablehnung` beweist die Verbindung. |
| 8 | Docstring nennt Befugnis und Lesart, mit § 17 Abs 1 Z 5. |
| 9 | Eingabe `beiEinleitung`. |
| 10 | Annahme zum `stichtag` in allen drei Köpfen; `ablehnbar` gibt für vor dem 9. 1. 2016 eingelangte Beschwerden `none`. |
| 11 | `paritaetisch` gibt ohne Interessenvertreter `none`. |
| 12 | Entfaltungen aus Befunden und Modultabelle genommen, Docstring berichtigt. |
| 13 | Antwort der Frage umformuliert. |
| 14 | Satz zu § 15 berichtigt. |
| 15 | Prüfblatt zu § 2 berichtigt. |
