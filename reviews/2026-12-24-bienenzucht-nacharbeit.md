# Review: Nacharbeit Bienenzucht in sechs Ländern (24. 12. 2026)

Geprüft gegen die RIS-Texte (Fassung 24. 12. 2026) nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten aus den
Texten, dann `Grundlagen/Mindestabstand.lean`, die sechs `Bienenstand.lean`, `Fragen/Bienen.lean` und das Prüfblatt. Kein Code geändert,
kein Build. Klassen: 1 = falsches Ergebnis, 2 = Modell zu eng oder zu weit in Randfällen, 3 = Prosa, Annahmen oder Prüfblatt, 4 = Stil.

Kein Fund der Klasse 1. Alle zwölf Fragen gehen im Ergebnis (Ja, Nein, Offen) mit meinen eigenen Antworten zusammen, ebenso die Zahlen,
Stufengrenzen und Grenztage. Die wörtlichen Zitate in den Modulköpfen stehen so in den Texten.

## Funde

### N1 (Klasse 2) Oberösterreich: nur die der Flugfront gegenüberliegende Grenze

* **Ort:** `OoeBZG/Bienenstand.lean`, `Lage`, `heimRegel`, `wanderGrenzeRegel`, Abschnitt ‚Annahmen (Lesarten)‘.
* **Wortlaut:** § 3 Abs 1 und § 9: „von den Flugöffnungen bis zu den der Flugfront gegenüberliegenden Nachbargrundgrenzen“.
* **Befund:** Das Modell hat dafür weder eine Eingabe noch eine Annahme. Für eine Grenze hinter oder neben dem Stand ergibt
  `genuegt (heimRegel musterLage) 3 = some false`, obwohl § 3 Abs 1 dazu keine Zahl nennt. Vorarlberg hat `flugseite`, Burgenland und
  Steiermark `flugGegenFremd`, Kärnten die Annahme (2).
* **Fix:** Annahme in Kopf und Docstrings (‚die Grenze liegt der Flugfront gegenüber‘) oder ein Feld wie `flugGegenFremd`. § 3 Abs 4 nennt
  keine Richtung und bleibt davon ausgenommen.

### N2 (Klasse 2) ‚Offen‘ verschluckt Antworten, die in jeder Lesart feststehen

* **Ort:** `KtnBiWG/Bienenstand.lean` `heimRegel`, `wanderWanderRegel`; `TirBWG/Bienenstand.lean` `heimRegel`; `OoeBZG/Bienenstand.lean`
  `heimRegel` (Zweig ohne Aufstellung, sensibel); `Grundlagen/Mindestabstand.lean` `genuegt`.
* **Wortlaut:** K-BiWG § 4 Abs 2 erlaubt nur Verringerungen („dürfen … verringert werden“); TBWG § 3 Abs 2 reduziert nur.
* **Befund:** `genuegt (heimRegel ⟨.sonst, true, false, false, .offen⟩) 10 = none`, obwohl 10 m in jeder Lesart genügen; ebenso Kärnten
  sensibel bei 20 m, Tirol außerorts auf der Flugseite bei 7 m, Kärnten unter 20 Stöcken bei 200 m. Umgekehrt sind 3 m beim sonstigen
  Nachbarn in Kärnten in jeder Lesart zu wenig (ohne Zustimmung). AGENTS: feststehend schlägt offen.
* **Fix:** ein Konstruktor mit beiden Grenzen (etwa `offenZwischen unten oben`; `genuegt`: ab `oben` `some true`, unter `unten`
  `some false`, sonst `none`). Der Bescheid der Steiermark (§ 4 Abs 3) kann nach oben abweichen und bleibt `offen`.

### N3 (Klasse 3) ‚Genügend weiter Abstand‘ fehlt im Burgenland und in der Steiermark

* **Ort:** `BgldBZG/Bienenstand.lean` `wanderHausRegel`, Kopf und ‚Nicht modelliert‘; `StmkBZG/Bienenstand.lean` `wanderOrtRegel`, Kopf.
* **Wortlaut:** Bgld § 9 Abs 1 „Wandervölker sind jedoch in einem genügend weiten Abstand von besiedelten Hausbienenständen
  aufzustellen“, Abs 2 „mindestens 600 m“; § 19 Abs 1 stellt auch § 9 Abs 1 unter Strafe. Stmk § 12 Abs 1: „sind Wandervölker in einem
  genügend weiten Abstand von den besiedelten Ortsbienenständen aufzustellen“.
* **Befund:** Weder modelliert noch als Lesart oder Lücke genannt. Ob Abs 2 den Abs 1 abschließend ausfüllt, ist offen; liest man Abs 1
  selbständig (wie Vbg § 3 Abs 1 und OÖ § 8 Abs 1, dort modelliert), kann ein Stand mit 600 m bzw. 500 m noch zu nah sein. Das betrifft
  auch das ‚Ja‘ bzw. `some true` nach Vereinbarung.
* **Fix:** als Lesart nennen (‚Abs 2 füllt Abs 1 aus‘ und Gegenlesart) oder eine `Wertung` wie in Vorarlberg.

### N4 (Klasse 3) Steiermark: § 22 falsch bezeichnet

* **Ort:** `StmkBZG/Bienenstand.lean`, ‚Rechtsprechung‘: ‚§ 22 (Belegstellen und Schutzgebiete)‘.
* **Wortlaut:** § 22 „Bienenrassen“ (nur Carnica); Belegstellen und Schutzgebiet stehen in §§ 20 und 21. Die Wiederholung der Abfrage
  ‚BienenzuchtG Stmk 1998 §22‘ (Vwgh) zeigt Rechtssätze zur Rasse Carnica.
* **Fix:** ‚§ 22 (Bienenrassen)‘.

### N5 (Klasse 3) Kärnten, Frage zu 4 m: Annahme fehlt

* **Ort:** `Fragen/Bienen.lean` `frage_ktn_offen_belaestigung`.
* **Wortlaut:** § 4 Abs 1 lit c „sofern die Eigentümer und die sonstigen Nutzungsberechtigten nicht einem geringeren Abstand zustimmen“.
* **Befund:** ‚Offen‘ gilt nur ohne Zustimmung; mit Zustimmung sind 4 m zulässig. Die Antwort nennt das nicht (der Satz setzt
  `zustimmung := false`).
* **Fix:** ‚Annahme: keine Zustimmung der Eigentümer und Nutzungsberechtigten.‘

### N6 (Klasse 3) Prüfblatt nennt Deklarationen, die es nicht gibt

* **Ort:** `fleet/state/work/bienenzucht-nacharbeit/PRUEFBLATT.md`, Tabelle 1.
* **Befund:** `heimMindestabstand(Am)`, `wanderAbstandHaus(Am)`, `wanderZuHeim`, `wanderZuWanderFront`, `wanderZuWanderSonst`,
  `standAbstand(Am)`, `oeBescheidUntergrenze`, `wanderAbstandStand`, `wanderAbstandGrenze`, `wanderAbstandOrt(Am)` und die Eingabe
  `bestandsschutz` kommen im Code nicht vor. Heute: `heimRegel`, `wanderHausRegel`, `wanderHeimRegel`, `wanderWanderRegel`, `standRegel`,
  `wanderStandRegel`, `wanderGrenzeRegel`, `wanderOrtRegel`, `bestandVorInkrafttreten`.
* **Fix:** Namen nachziehen.

### N7 (Klasse 3) Module nicht eingebunden

* **Ort:** `AustrianLawLean.lean`, die sechs `Bienenstand.lean`.
* **Befund:** `python3 tools/module_erzeugen.py --pruefen` meldet FEHLER (fehlende Importe, es zeigt nur die ersten drei); in
  `AustrianLawLean.lean` steht kein Bienenmodul, `lake build AustrianLawLean` übersetzt sie also nicht. Keines hat eine Zeile
  `-- Modultabelle:`, `stand/` hat keine Einträge der sechs Gesetze.
* **Fix:** vor dem PR integrieren (AGENTS 3d), falls nicht ohnehin als nächster Schritt vorgesehen.

### N8 (Klasse 4) Vorarlberg, Befund zu den Zahlen

* **Ort:** `VbgBZG/Bienenstand.lean`, ‚Befunde‘: ‚Auf der Flugseite zählen 7 m, mit Flughindernis 5 m, sonst 2 m‘.
* **Befund:** ‚sonst‘ liest sich wie ‚auf der Flugseite sonst 2 m‘; gemeint sind die übrigen Seiten (§ 2 Abs 1 Satz 1).
* **Fix:** ‚auf den übrigen Seiten 2 m‘.

## Gegenfälle aus Phase 1

* Vbg (Schule trotz Zustimmung 7 m; Altbestand nur Heimstand), Bgld (Straße trotz Zustimmung; § 9 Abs 2 Satz 2), Ktn (§ 19 Abs 2 bis
  1. 7. 2008), Stmk (Bescheid; Altstand), Tirol (§ 14 Abs 6; sensibel trotz Zustimmung), OÖ (50 m trotz Hindernis): im Modell richtig.
* Abweichungen nur N1 (OÖ Grenze abseits der Flugfront) und N3 (Bgld, Stmk). Stmk § 4 Abs 4 (Verlegung eines Verkehrsweges, Altstände)
  steht ehrlich unter ‚Nicht modelliert‘.

## Prüfblatt und Rechtsprechung

* Nachgelesen: Tirol §§ 6 und 7 (keine Abstände, bestätigt), Kärnten § 7 (Abs 2 nimmt die Wanderung in der Heimatgemeinde nur vom
  III. Abschnitt aus, § 4 Abs 3 bleibt; bestätigt). Tirol § 8 Abs 3 (9 km) stimmt.
* Wiederholt (Vwgh): ‚BienenwirtschaftsG Krnt 2008 §4‘, ‚BienenzuchtG Stmk 1998 §4‘, ‚BienenzuchtG OÖ 1983 §8‘ je 0 Treffer;
  Suchwort ‚Wanderbienenstand‘ (Vwgh, Justiz) 0 Rechtssätze. Deckt sich mit Prüfblatt und Köpfen.
* Tirol Stichtag: RIS liefert zum 21. 11. 2025 `LTI40043518`, zum 22. 11. 2025 `LTI40053553`, wie im Modell.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| N1 | `OoeBZG/Bienenstand.lean`: Eingabe `gegenueberFlugfront` in `Lage` und `wanderGrenzeRegel`; sonst ‚gilt nicht‘, außer § 3 Abs 4. Satz in `ooe_sensibel_fuenfzig` und `ooe_wander_grenze`. |
| N2 | `Grundlagen/Mindestabstand.lean`: `offenZwischen unten oben`; unter `unten` steht ‚nein‘, ab `oben` ‚ja‘ fest. Verwendet in Kärnten, Tirol (außerorts) und Oberösterreich (bestehender Stand bei sensiblem Grundstück). |
| N3 | § 9 Abs 1 (Burgenland) und § 12 Abs 1 (Steiermark) unter ‚Nicht modelliert‘ als offene Frage genannt. |
| N4 | Steiermark: § 22 heißt ‚Bienenrassen‘. |
| N5 | Annahme ‚keine Zustimmung‘ in `frage_ktn_offen_belaestigung`. |
| N6 | Prüfblatt auf die heutigen Namen gebracht. |
| N7 | Integration (Stand, Modultabelle, Gesamtimport, Webseite) im eigenen Schritt nach diesem Review. |
| N8 | Vorarlberg: ‚auf den übrigen Seiten 2 m‘. |
