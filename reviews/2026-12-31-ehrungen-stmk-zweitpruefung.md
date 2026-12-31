# Review: Steiermark, Sportehrenzeichen-Verordnung und Ehrenzeichengesetz

## Prüfumfang

`StmkSportEhrenzV/Auszeichnungen.lean`, `StmkEhrenzG/Ehrenzeichen.lean`, `Fragen/EhrungenStmk.lean` gegen beide Gesamtfassungen (31. 12. 2026).
Kein `lake build`, Rechtsprechungsabfrage nicht wiederholt. Gegengelesen im Prüfblatt: VO §§ 1, 8, 12, Gesetz §§ 4, 4c.

## Schritt 1 (eigene Antworten; die Beispiele im Diff waren dabei schon sichtbar)

* § 4 Abs 2: 12 Jahre nur im Verein reichen nicht (15 nötig); es gibt nichts zum Zusammenzählen. § 5 Abs 1 nimmt Silber nicht aus.
* § 4a Abs 1 Z 1: Unter den Grenzen (etwa 2 Monate) greift Z 1 bei keiner Deliktsmischung. § 4b Abs 1 Z 1 hat denselben Maßstab wie § 4a.
* § 7 Abs 2: 26. 2. 2026 minus 56 Tage ist der 1. 1. 2026 (Feiertag). Die Grundmengen der Tabellen (§ 3) und Grenzen stimmen.
* § 8 Abs 4 enthält ebenfalls eine Einladungsfrist von acht Wochen.

## Befunde

### Klasse 1

Keine.

### Klasse 2

1. `verdienstSilber` (Auszeichnungen): `⟨144,0,0⟩`, auch `⟨179,0,0⟩`, gibt `offen`, obwohl außer der Vereinszeit nichts da ist. Richtig ist `nein`.
   Abhilfe: `else if 0 < verbandLand + bundIntl && 120 ≤ Summe then .offen else .nein`; Beispiel, `frage_stmk_sport_verdienst`
   (Satz und Antwort „Silber: nein“) und Kopf-Lesart anpassen.
2. `widerrufAusFreiheit` (Ehrenzeichen): Bei gemischten Delikten `offen` auch dann, wenn die Strafe keine Grenze erreicht (2 Monate unbedingt,
   9 Monate bedingt). Feststehend schlägt offen: `offen` nur, wenn die Dauer Z 1 erfüllen kann (unbedingt oder teilbedingt > 6, sonst > 12 Monate).
3. `aberkennungAuslaendisch` benutzt `ausloeser` (Bool) und widerspricht `widerruf`: teilbedingt 9 Monate ergibt `nein` statt `offen`, gemischte
   Delikte ergeben bei `.ja .ja` `ja` statt `offen`. Abhilfe: dreiwertig aus `z234Erfuellt` bzw. `widerrufAusFreiheit` und mit den zwei Wertungen
   durch `Wertung.und` verknüpfen.
4. `frage_stmk_sport_einladung`: Die Antwort lässt die Verschiebung offen und sagt zugleich, der 2. 1. 2026 sei „jedenfalls zu spät“. Der 2. 1. 2026
   ist ein Freitag, also gerade der nächste Werktag; bei einer Verschiebung nach vorne wäre er rechtzeitig. Abhilfe: „jedenfalls“ streichen und
   „nach Kalendertagen zu spät“ schreiben (auch Frage und Satz als Kalenderrechnung kennzeichnen).
5. Kopf Auszeichnungen, „Nicht modelliert“: „§ 8 (… eine Kategorie, keine Frist)“ ist falsch. § 8 Abs 4 verlangt die Einladung mindestens acht
   Wochen vor dem Termin, Abs 6 begrenzt die Zahl der Auszeichnungen. Text berichtigen (ebenso Prüfblatt, § 8 „no effect“).
6. Kopf Ehrenzeichen, Lesarten: „[Schlussteil zu allen Punkten davor]“ steht in „…“, ist aber kein Wortlaut des Gesetzes (Anmerkung des
   Werkzeugs). Streichen; der Wortlaut ist „rechtskräftig verurteilt, gilt das Ehrenzeichen …“.

### Klasse 3

7. § 10 VO (früher verliehene gleichrangige Auszeichnungen zählen, für § 4 Abs 3 Z 3 und § 5 Abs 3) fehlt im Modulkopf und in den Docstrings von
   `verdienstGold` und `neuVerleihungZulaessig`.
8. § 7 Abs 1 Satz 3 (Vorschlag des Landessportrates, beim Ehrenring einstimmig) ist eine Voraussetzung; der Kopf nennt bei Abs 1 nur den
   „jährlichen Termin“. Unter „Nicht modelliert“ ausdrücklich nennen, auch beim Ring.
9. `frage_stmk_sport_olympia`: „Ein siebter Platz reicht nicht“ ohne § 5 Abs 1 (Ausnahme auch ohne Voraussetzungen). Außerdem nennt die Antwort
   vom Kreis des § 5 Abs 2 nur den Fachverband, nicht die Tätigkeit im Verein.
10. § 4a Abs 1 und § 4b Abs 1 gelten für „nach diesem Landesgesetz Ausgezeichnete“. Das ist weder Eingabe noch Annahme; ebenso offen bleibt eine
    Verurteilung vor der Verleihung. Als Annahme nennen.
11. Befund 1 (Ehrenzeichen) sagt „mit einem Ausloeser“ und nennt `stmkEhrenzG_einzelner_ausloeser_reicht`; der Satz deckt nur Z 2 bis 4.

### Klasse 4

12. `stmkSportVO_einladung_grenze_genau` beweist nur den 1. 3. 2026 und nur die eine Seite; Docstring entsprechend einschränken.
13. „Für die Ehrengabe … (§ 5 Abs 3 Satz 2)“: Abs 3 besteht aus einem Satz.
14. „`inFassung` und die `…Am`-Funktionen geben vor diesem Tag `none`“: `inFassung` ist `Bool`; die übrigen Funktionen haben keinen Stichtag.
15. „Kein Bewerb verlangt einen Platz unter 1“ beschreibt den Satz schief (bewiesen: Platz 0 reicht nie).
16. § 4d: Die Tatbestände (Tragen, Nichtzurückstellen, Herstellen) und die Subsidiarität fehlen unter „Nicht modelliert“. Prüfblatt § 4 „no effect“:
    das Trage- und Übergabeverbot ist über § 4d strafbewehrt.
17. `frage_stmk_ehrenzeichen_widerruf` nennt kein Datum der Rechtskraft; vor dem 29. 3. 2024 gibt das Modell `offen`.

## Erledigung

* Klasse 2, 1 bis 6 behoben: Silber nur mit Vereinszeit ist `nein`; `offen` bei der Freiheitsstrafe nur, wenn die Dauer Z 1 erfüllen kann; `aberkennungAuslaendisch` dreiwertig; Fragen und Köpfe berichtigt; das eigene Markierungswort aus dem Zitat gestrichen.
* Klasse 3: 8, 9, 10, 16 im Kopf bzw. in den Antworten ergänzt, § 10 VO (7) unter ‚Nicht modelliert‘. 11 und Klasse 4 offen gelassen: keine Wirkung auf Ergebnisse.
