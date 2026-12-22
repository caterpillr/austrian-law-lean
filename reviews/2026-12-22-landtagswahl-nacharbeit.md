# Semantische Prüfung: Landtagswahl Salzburg, Tirol, Kärnten (Nacharbeit)

Geprüft: `AustrianLawLean/LTWO/Ausschluss.lean`, `LTWO/Mandate.lean`, `SbgLTWO/Wahlrecht.lean`, `TirLTWO/Wahlrecht.lean`,
`KtnLWO/Wahlrecht.lean`, `Fragen/Landtagswahl.lean`, gegen die Gesetzestexte (Gesamtfassungen vom 21. 12. 2026, ergänzend die
RIS-Listen und Einzeldokumente). Kein Build, keine RIS-Abfragen. Keine Rechtsauskunft.

Ohne Befund: die wörtlichen Zitate (durch Lesen verglichen), die Dokumentnummern, die Grenzen „übersteigend“ (6 und 12 Monate),
„längstens zehn Jahre“, „mindestens 5 %“, beide Wahlzahlformeln samt Zahlenbeispielen (286, 334, 101, 100) und der Vorrang
feststehender Ausschlüsse vor offenen Wertungen.

## Klasse 1: verdrehte Aussage

1. `LTWO/Ausschluss.lean`, `unbedingt_mono`: Der Docstring „Länger schadet nie“ sagt das Gegenteil des Satzes. Bewiesen ist: Schließt
   eine Strafe von `m` Monaten aus, dann auch jede längere (eine längere Strafe *hilft* nie). Vorschlag: „Länger hilft nie“.

## Klasse 2: sachliche Widersprüche

2. `TirLTWO/Wahlrecht.lean` (`Person.urteile`, `waehlbar`) und `LTWO/Ausschluss.lean` (`wahlbarkeitsAusschluss`, Annahme 4):
   § 3 Satz 2 TLWO 2017 sagt: „Das Vorliegen dieser Voraussetzungen ist, abgesehen vom Wahlalter, nach dem Stichtag zu
   beurteilen.“ Zu diesen Voraussetzungen gehört „von der Wählbarkeit nicht ausgeschlossen“. Das Modell verlangt als Eingabe, ob der
   Ausschluss **am Tag der Wahl** noch läuft. Gegenbeispiel: Ausschluss läuft am Stichtag, die sechs Monate enden vor dem Wahltag.
   Nach der Felddoku ist `false` einzugeben, das Modell gibt `.ja`; nach § 3 ist die Person nicht wählbar. Umgekehrt ebenso
   (Rechtskraft erst nach dem Stichtag). Der Dateikopf zitiert den Satz selbst. Für Tirol muss das Feld den Stichtag nennen.
3. `LTWO/Mandate.lean`, Annahme 4: „keine gültigen Stimmen“ ergebe `none`. Das gilt nur für Tirol.
   `wahlzahlInJedemFall 0 3 = some 1` und `sitze 0 (…) = some 0`. Auch „Partei mit mehr Stimmen als gesamt“ prüft nur
   `huerdeErfuellt`; `sitze` kennt die Gesamtsumme nicht. `unmoegliche_eingaben` zeigt den Fall `S = 0` nur für Tirol.

## Klasse 3: überzogene Behauptungen, fehlende Voraussetzungen, unmarkierte Lesarten

4. `KtnLWO/Wahlrecht.lean`, Befund „Kein Auslandsfall in § 17“: Behauptet wird „wer am Stichtag keinen Hauptwohnsitz in Kärnten
   hat, ist nicht wahlberechtigt“. `ktn_ohne_hauptwohnsitz_kein_wahlrecht` setzt zusätzlich voraus, dass auch am Wahltag keiner
   besteht. Für das Wahlrecht braucht es einen eigenen Satz nur mit `h`.
5. `Ausschluss.lean` Annahme 4, `SbgLTWO` und `KtnLWO` (`Urteil.laeuft`): Salzburg § 37 und Kärnten § 39 nennen für den Ausschluss
   von der Wählbarkeit keinen Beurteilungstag. „Am Tag der Wahl“ ist fest verdrahtet und nicht als Lesart gegen den Stichtag
   benannt; kein Satz zeigt den Unterschied.
6. `LTWO/Ausschluss.lean`, Salzburg: „Der Ausschluss von der Wählbarkeit endet nach sechs Monaten“ steht in § 37 **Abs 1**; der Fall
   §§ 304 bis 307b StGB (Z 3) steht nur in **Abs 2**, ohne eigene Befristung. Dass die Frist auch dafür gilt, ist eine Lesart, die
   nirgends genannt ist (Tirol § 4 Abs 4 erfasst lit c ausdrücklich über „Abs. 3“; in Kärnten folgt der Fristsatz auf Z 3).
7. Alle drei Wahlrechtsmodule (`wahlrechtAusgeschlossen`): Salzburg § 22 Abs 2, Tirol § 4 Abs 2 und Kärnten § 18 Abs 2 erlauben
   die Aufnahme in das Wählerverzeichnis, wenn der Ausschluss vom Wahlrecht nach dem Stichtag endet. Diese Ausnahme von der
   Stichtagsregel fehlt, auch unter „Nicht modelliert“, und das Feld nennt keinen Beurteilungstag.
8. `Fragen/Landtagswahl.lean`, „Darf er/sie wählen?“ mit „Ja“ (`frage_sbg_wahlalter_am_wahltag`,
   `frage_tir_auslaender_wahlrecht_ohne_wahlbarkeit`): Bewiesen ist die Wahlberechtigung. An der Wahl nimmt nur teil, wer im
   abgeschlossenen Wählerverzeichnis steht (z. B. Salzburg § 21 Abs 1); Auslandswahlberechtigte werden auf Antrag erfasst
   (Tirol § 17 Abs 2). Antwort auf „wahlberechtigt“ einschränken. In der ersten Frage fehlt außerdem „nicht vom Wahlrecht
   ausgeschlossen“.
9. `Ausschluss.lean`, Widerruf der Nachsicht (Tirol § 4 Abs 4, Kärnten § 39 Abs 2): als nicht modelliert deklariert, aber
   `waehlbar` gibt für eine bedingte Strafe bis ein Jahr trotzdem festes `.ja`, ohne Eingabe oder Annahme „nicht widerrufen“ an der
   Stelle, an der das Ergebnis gelesen wird.

## Klasse 4: kleinere Unschärfen

10. Falsche Fundstellen unter „Nicht modelliert“:
    * `TirLTWO`: Die Wählerevidenz für Wahlberechtigte im Ausland ist § 17, nicht „§ 5 ff“ (§ 5: Wahlsprengel).
    * `SbgLTWO`: „Wählerevidenz (§§ 19 bis 30)“; § 19 regelt die Entschädigung der Wahlbehördenmitglieder, die Erfassung steht in
      §§ 22a bis 30.
    * `KtnLWO`: „§§ 19 ff“; §§ 19 und 20 sind entfallen, die Wählerevidenz beginnt bei § 21.
    * `LTWO/Mandate`: „Bewerberzuweisung (Salzburg § 94, Vorzugsstimmen)“; die Vorzugsstimmen wirken bei § 88, § 94 weist in der
      Reihenfolge des Landeswahlvorschlags zu.
11. Wahlalter: `…_wahlalter_am_wahltag` und `…_wahlalter_gegenlesart` (alle drei Länder) prüfen nur die Datumsfunktionen, nicht
    `wahlberechtigt`. Kein Satz zeigt, dass 15-Jährige nicht wahlberechtigt sind. In Kärnten fehlt auch für `waehlbar` der Grenzfall
    Tag vor dem 18. Geburtstag.
12. `frage_sbg_wahlalter_am_wahltag`: „Vollendung am Geburtstag, nicht am Tag davor“ ist missverständlich. Die Gegenlesart ist die
    Vollendung erst mit Ablauf des Geburtstags.
13. `frage_sbg_sechs_monate_und_ein_tag`: In der Frage fehlt „Eintritt der Rechtsfolgen nicht ausgeschlossen“ (§ 37 Abs 2 Satz 1
    nennt drei Fälle).
14. `TirLTWO`, Dateikopf: „Für § 2 Abs 2 und § 4 Abs 1 keine eigene Dokumentnummer geprüft“ ist unklar; beide stehen in den
    genannten Dokumenten zu § 2 und § 4.

## Erledigung

| Befund | Was getan wurde |
| --- | --- |
| 1 | Docstring von `LTWO.unbedingt_mono` berichtigt („hilft nie“). |
| 2 | Tirol: Der Ausschluss von der Wählbarkeit ist eine Tatsache zum Stichtag (§ 3 Satz 2 TLWO); Kopf von `TirLTWO` und Feld `Person.urteile` geändert. |
| 3 | Annahme zu den unmöglichen Eingaben in `LTWO/Mandate` auf das begrenzt, was die Funktionen tun. |
| 4 | `ktn_ohne_hauptwohnsitz_kein_wahlrecht` setzt nur noch den Stichtag voraus; die Wählbarkeit steht in `ktn_ohne_wohnsitz_nicht_waehlbar`. |
| 5 | Salzburg und Kärnten: Stichtag und Wahltag als zwei Lesarten (`LTWO.lesarten`, `ausschluss`), bei Abweichung `offen`; Sätze `sbg_ausschluss_endet_vor_wahl_offen`, `ktn_ausschluss_endet_vor_wahl_offen`. |
| 6 | Als Lesart im Kopf von `SbgLTWO/Wahlrecht` genannt (Annahme 6). |
| 7 | Begehren auf Aufnahme ins Wählerverzeichnis unter „Nicht modelliert“ (Sbg § 22 Abs 2, Tir § 4 Abs 2, Ktn § 18 Abs 2). |
| 8 | Fragen auf die Wahlberechtigung umgestellt; Wählerverzeichnis in der Antwort und „nicht ausgeschlossen“ in der ersten Frage. |
| 9 | „Nachsicht nicht widerrufen“ als Annahme 5 in `LTWO/Ausschluss` und am Feld der Urteile. |
| 10 | Fundstellen berichtigt (Tir § 17, Sbg §§ 22a bis 30, Ktn §§ 21 ff, Sbg § 88). |
| 11 | Sätze `sbg_wahlalter_entscheidung`, `tir_wahlalter_entscheidung`, `ktn_wahlalter_entscheidung` über die Entscheidungsfunktionen, beide Seiten von 16 und 18. |
| 12 | Antwort neu gefasst. |
| 13 | Voraussetzung in der Frage ergänzt. |
| 14 | Kopf von `TirLTWO` nennt die Dokumente. |

Diese Runde ersetzt die Angaben der früheren Erledigung im Bericht vom 21. Dezember 2026, wo sie vom Code abwichen
(Tage und teilbedingte Strafen sind jetzt Teil der Eingabe).
