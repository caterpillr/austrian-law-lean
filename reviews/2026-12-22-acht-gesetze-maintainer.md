# Review-Commit: acht Gesetze (PR #1254)

Zum Bericht `reviews/2026-12-22-acht-gesetze-review.md`. Jeder Befund wurde an Normtext und Fundstelle geprüft.

## Erledigung je Befund

1. **Kärnten, Stichtag: trägt.** § 1 Abs 2 K-LTWO: Wahlrecht und Wählbarkeit nach dem Stichtag, Alter am Wahltag. Hauptwohnsitz und
   Ausschluss nach dem Stichtag, Feld für den Wohnsitz am Wahltag entfernt, Frage mit „Nein“, § 1 im Stand. Salzburg: ‚am Stichtag‘ auch für
   den Hauptwohnsitz gelesen (§ 37 Abs 1 Satz 1, Art 6 Abs 3 L-VG, § 20 Abs 2), Feld für den Wohnsitz am Wahltag entfernt; der
   Zeitpunkt des Ausschlusses bleibt in zwei Lesarten. Tirol nennt den Stichtag bereits.
2. **Ausschluss vom Wahlrecht: trägt.** Salzburg (Art 6 Abs 3 L-VG) und Tirol (Art 17 Abs 3 Landesordnung): notwendige Bedingung der
   Wählbarkeit. Kärnten: weder § 39 noch Art 9 K-LVG nennen sie; aus Art 95 Abs 2 mit Art 26 Abs 4 B-VG folgt mindestens, dass kein
   sicheres Ja stehen darf, deshalb `offen`. Sätze für alle drei: wählbar `ja` setzt voraus, dass nicht vom Wahlrecht ausgeschlossen; die
   Alters- und Wohnsitzvoraussetzungen sind mitgeprüft.
3. **Alte Fassung § 39: trägt.** Gerechnet (mehr als ein Jahr unbedingt, bedingte Nachsicht schließt nicht aus, teilbedingt über einem
   Jahr offen), Übergang nach Art XV Abs 2 LGBl 25/2017, Stichtag der Tat 1. 7. 2017, alte Nummer unter `historisch`.
4. **IntG-Beispiel 2005: trägt.** Vor dem 11. 6. 2022 gibt `deutschkurs`, `wertekurs`, `mitwirkungspflicht` `offen` (`fassungGilt`,
   `vor_fassung_offen`); Beispiele in die Geltungszeit gelegt.
5. **TÄG, Wertung im Bool: trägt.** Neue Eingabe `verurteilungUnschaedlich : Wertung` ohne Voreinstellung.
6. **NAG § 81: trägt.** Eingabe für Abs 36 (Modul 1 nach altem § 14a erfüllt oder ausgenommen); Abs 37 und 43 unter ‚Nicht modelliert‘
   mit Folge; kein falsches `nein` für Altfälle mit dieser Eingabe.
7. **Stand: trägt.** IntG § 16c, § 27, NAG § 81, HG § 80, K-LTWO § 1, § 39 (alt) und Anlage 6, TÄG §§ 42, 43, Salzburg § 22,
   Tirol § 17, dazu Dateiverweise bei B-VG, L-VG, Landesordnung und FPG; mit Hash (die Anlage hat keinen Normtext-Hash). Stmk. FischG
   § 9 (historisch) stand schon. Stellen-Tags nicht gesetzt: Keines dieser Module nutzt sie, mit dem ersten Tag würde die ganze
   Satzabdeckung der Paragraphen verlangt.
8. **HG, Stichtag und Semester: trägt.** Stichtag aus Zulassungssemester und Beurlaubungen abgeleitet (`nachfristSemester`). Das
   UG-Modul hat die Kopplung nicht (es nimmt Semesterzahl und ECTS ohne Datum); keine Änderung.
9. **TÄG § 43: trägt.** Im Kopf und am Satz genannt, mit Inkrafttreten 1. 6. 2021.
10. **ZTG Kurzarbeit: trägt.** Feld `kurzarbeit`, verhältnismäßig ohne Untergrenze (Annahme 10 mit Gegenlesart).
11. **Gesetzesseiten: trägt.** HG, IntG, TÄG, ZTG 2019, K-LTWO, LTWO 1998, TLWO 2017 und die Steiermärkische Schonzeiten-Verordnung;
    Zwischentitel auf `g1min`.
12. **Thema: trägt.** `KtnLWO`, `LTWO`, `SbgLTWO`, `TirLTWO` in Thema 7.
13. **Wahlzahl: trägt.** `NRWO.Mandatsverteilung.wahlzahl` und `regionalMandate` wiederverwendet (Annahme 1a).
14. **Tirol, Ausland: trägt.** Antwort nennt den Antrag auf Eintragung (§ 17 Abs 2).
15. **Folgen der Nichterfüllung: trägt.** Satz in beiden Antworten (§ 52 Abs 4 Z 5 FPG am Text geprüft).
16. **Fall Person B: trägt.** Satz zur B1-Prüfung (§ 16c Abs 1).
17. **Sätze: trägt.** Beide umformuliert; Zertifikatsantwort mit Schulabschlüssen nach § 9 Abs 4 Z 3 und 4 und Vorbehalt zu § 81 NAG.
18. **Rechtsprechung ZTG: trägt nur teilweise.** 1158/75, 2851/51 und 96/16/0176 betreffen das Zolltarifgesetz, nicht das
    Ziviltechnikergesetz. Der Kopf sagt das; es wird keine Rechtsprechung zu § 6 zitiert.

Zusätzlich die zwei Hinweise aus Prüfpunkt 12: `GeltendeFassung` entfernt, `zwei_urteile_nicht_zusammen` heißt
`zwei_urteile_je_fuer_sich`.

`CORRECTIONS.md`: unverändert, die Module sind noch nicht veröffentlicht.

## Prüfungen

Geänderte Module samt Aufrufern mit `--wfail` gebaut. `check_sources.sh --ohne-tests`, `module_erzeugen.py --pruefen`,
`test_ris.py`, `test_gesetze.py` mit OK; `zitate_gate.py`, `hinweise.py --nur-fehler` (0 Fehler), `stellen.py --streng`,
`kernlogik.py` (0 harte Verstöße) und `hash_gate.py` mit Ausgang 0. Kein Gate und kein Vollbau (Vorgabe).

## Mutation

`tools/mutiere.py -j 1` über die geänderten Module und die im Bericht genannten Definitionen (in `IntG`, `ZTG`, `TAeG` und
`StmkFischG` nur diese). Nach den ergänzten Grenzfall-Sätzen (Zulassung ab WS 2022/23 und verschobene Nachfrist in `HG`,
Praktikum ohne Antrag, altes nicht laufendes Urteil in Kärnten, zwei Lesarten, Sperrklausel bei 999 von 20 000 Stimmen,
Anteil über 100 Prozent, eintägige Schonzeit) bleiben als Überlebende nur gleichwertige Mutationen:

* `HG.erloeschenStichtag`: 4 statt 5 Semester bei `erloeschenMindest 4` (die Bedingung ist ‚mindestens vier‘); Tausch im Zweig,
  in dem beide Summen dasselbe Ergebnis geben.
* `mustPerson` (Salzburg, Tirol): Auslandsfelder ohne Wirkung bei Hauptwohnsitz im Land.

## Gate

Volles Gate am 22. 12. 2026 auf cd7b48fd (main bis f3ad859b eingemischt): alle 18 Prüfungen grün, samt Negativkontrollen.
