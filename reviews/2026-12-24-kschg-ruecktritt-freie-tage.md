# Review KSchG §§ 3, 3a: Rücktrittsfristen an freien Tagen

**Nachtrag:** Nach dem Review der Maintainer gilt anderes als unten beschrieben: Die Monatsgrenze des § 3a rückt an freien Tagen, und
die Funktionen mit 30 Tagen sind entfernt. Maßgeblich ist `reviews/2026-12-24-pr-1338-maintainer.md`.

Geprüft wurden `KSchG/RuecktrittFristende.lean`, `Fragen/RuecktrittFreieTage.lean` und die Änderungen in `KSchG/Ruecktritt.lean`
und `KSchG/RuecktrittAblauf.lean`, gegen § 3 (`NOR40204682`) und § 3a (`NOR40204683`) KSchG, §§ 902 und 903 ABGB, Art 5 EuFrÜb
und § 41a KSchG (gespeicherte RIS-Seite). Die Antworten auf die Fragen und Grenztage wurden vor dem Lesen des Modells notiert.
Keine Rechtsauskunft.

**Urteil: nach kleinem Fix.** Kein Fund der Klasse 1. Die gerechneten Tage stimmen mit der eigenen Rechnung überein. Die zwei Funde
der Klasse 2 betreffen den Warenkauf, also den gewöhnlichen Fall an der Haustür.

## Befunde

1. **Klasse 2 – `frage_montag_nach_samstag`, `frage_einen_tag_zu_spaet`.** Die Antworten sagen ohne Vorbehalt, der Dienstag (27. Juli)
   sei zu spät. Sie rechnen mit `lieferung := none`; die Fragen sagen aber nicht, dass keine Ware gekauft wurde oder dass sie bei
   Übergabe der Urkunde schon da war. Nach § 3 Abs 1 Satz 3 beginnt die Frist bei Warenkäufen erst mit dem Besitz an der Ware.
   Gegenbeispiel (mit `#eval` geprüft): Vertrag und Belehrung am 12. Juli, Ware am 20. Juli, Absendung am 27. Juli ergibt `ja`.
   Richtig: in Frage oder Antwort annehmen, dass es keine Warenlieferung nach diesem Tag gibt (etwa Dienstleistung). Bei
   `frage_einen_tag_zu_spaet` fehlt außerdem die Annahme, dass ein Rücktrittsrecht besteht und die Urkunde vollständig ist.
2. **Klasse 2 – `rechtzeitig`: eine noch nicht gelieferte Ware lässt sich nicht ausdrücken.** `lieferung = none` heißt „kein
   Warenkauf“; dann läuft die Frist ab Vertragsabschluss. Wer für einen Warenkauf ohne bisherige Lieferung `none` einsetzt, bekommt
   `nein`, obwohl die Frist noch nicht begonnen hat (Vertrag und Urkunde am 1. Juli 2027, Absendung am 1. September: `nein`).
   Die Darstellung stammt aus `Ruecktritt.anker`; die neue öffentliche Funktion übernimmt sie ohne Hinweis. Richtig: eigene Eingabe
   (Warenkauf ja oder nein, Lieferung offen) oder mindestens im Docstring und unter „Nicht modelliert“ sagen.
3. **Klasse 3 – Regel fest verdrahtet.** `fristende`, `wochenfrist` und `monatsgrenze` rufen `Regel.zivilrecht` auf; nur der Kalender ist
   Parameter. `AGENTS.md` 3.2 („Fristen: Rahmen, Beginn, Richtung“): Der Rahmen der Verschiebung ist ein Parameter. Die Lesart § 903
   Satz 3 allein (Samstag rückt nicht) lässt sich so nicht rechnen.
4. **Klasse 3 – `frage_reihenfolge_schaltjahr` (`Fragen/Konsumentenschutz.lean`).** Die bestehende Frage sagt, die Frist ende am
   2. oder 3. März 2024, „egal“ sei die Reihenfolge nicht. Beide Tage sind Samstag und Sonntag; nach dem neuen Modul
   (`lesarten_im_wochenende_gleich`) ist in beiden Lesarten der 4. März der letzte Tag. Die Antwort braucht den Zusatz und den Verweis.
5. **Klasse 3 – `RuecktrittAblauf` widerspricht an freien Tagen.** Bei Urkunde am 10. Juli 2027 und `hinderung := nein` ist eine
   Absendung am 25. oder 26. Juli dort versäumt (`grenzen_beidseitig`), im neuen Modul `ja`. Der neue Satz unter „Nicht modelliert“
   erklärt das zu einer Annahme des Aufrufers (keine Hemmung heißt auch kein Rücken). Die Verschiebung ist aber keine Tatsache, die
   man mit der Hemmung mit ausschließt. Auch der Befund „am Tag danach ist die Frist (ohne Hinderungsgrund) versäumt“ gilt an diesen
   Tagen nicht. Richtig: beim Befund sagen, dass er nur das rechnerische Ende meint, oder das Ende aus dem neuen Modul nehmen.
6. **Klasse 4 – Befund „Wer bis zum rechnerischen Ende absendet, bleibt rechtzeitig“.** `rechnerisch_rechtzeitig` verlangt das Ende
   beider Lesarten. Am 1. März 2024 (Fristbeginn 15. Februar 2023) ist ein rechnerisches Ende eingehalten und das Ergebnis `offen`.
   Richtig: „bis zum früheren der beiden rechnerischen Enden“.
7. **Klasse 4 – `ohne_belehrung_ohne_erfuellung`.** Der Docstring sagt „vor vollständiger Erfüllung läuft keine Frist“. Bei
   Bankverträgen über ein Jahr läuft die Monatsgrenze schon ab dem Zustandekommen. Richtig: „solange die Monatsgrenze nicht läuft“.
8. **Klasse 4 – Hinweis in `KSchG/Ruecktritt.lean`.** Für `kannErklaeren` stimmt „ihr `false` kurz nach dem rechnerischen Ende heißt
   nur ‚nach dem rechnerischen Ende‘“ nicht ganz: Wegen `monatTage = 30` ist es auch vor dem Ende des Kalendermonats `false`
   (erfüllt am 1. Jänner 2027, Erklärung am 1. Februar: `false`; `rechtzeitig3a`: `ja`).
9. **Klasse 4 – zwei Höchstfristen, zwei Behandlungen.** Die Monatsgrenze des § 3a bleibt zwischen dem 28. Februar und dem 1. März
   `offen`; die ebenso abschließende Frist von zwölf Monaten und 14 Tagen rückt fest (`lange_frist_samstag`). Beides ist vertretbar
   (§ 3 Abs 4 verlangt eine Handlung innerhalb der Frist), der Grund des Unterschieds sollte im Kopf stehen. Ebenso sollte dort stehen,
   dass der Samstag auf Art 5 EuFrÜb ruht (§ 903 Satz 3 nennt ihn nicht; Annahme in `Grundlagen/Fristende.lean`).

## Geprüft ohne Fund

* **Grenztage:** Urkunde Sa 10.7.2027: 26.7. `ja`, 27.7. `nein`. Urkunde Mo 12.7.: letzter Tag 26.7. Urkunde 12.3.2027: 26.3.
  (Karfreitag) `ja`, 30.3. `offen`, 31.3. `nein`. Ohne Urkunde 11.3.2027: Sa 25.3.2028, gerückt auf 27.3. Ohne Urkunde 15.2.2023:
  29.2. oder 1.3.2024, am 1.3. `offen`; 17.2.2023: beide Lesarten 4.3.2024. § 3a Woche ab Sa 3.7.2027: 12.7. Monat ab 31.1.2027:
  So 28.2., am 1.3. `offen`. Vertrag 31.12.2018 `none`, 1.1.2019 gerechnet.
* **Sonderfälle:** Urkunde vor der Lieferung (Frist ab Lieferung), Urkunde nach zwölf Monaten (lange Frist bleibt), Nachholung innerhalb
  der zwölf Monate (14 Tage ab Erhalt), Erklärung vor dem Vertrag oder vor Fristbeginn (`ja`), fehlende Belehrung bei § 3a.
* **Zitate:** `tools/zitate.py` für das neue Modul ohne Fund; § 41a Abs 33 stimmt mit der gespeicherten Seite überein.
* **Kennzeichnung:** Die Verschiebung steht im Kopf des Moduls und der Fragen als Anwendung der Rechtsprechung, der Karfreitag als
  `offen`, die Reihenfolge der zwölf Monate und 14 Tage als zwei Lesarten.
* **Beispiele:** Die Sätze mit Voraussetzungen (`rechnerisch_rechtzeitig`, `ohne_belehrung_ohne_erfuellung`, `monatsgrenze_entscheidet`)
  haben nicht leere Beispiele.
* **Prüfblatt:** Die gespeicherten Trefferlisten zeigen für Norm ‚KSchG §3‘ mit ‚Sonntag‘ und ‚Samstag‘ und für ‚KSchG §3a‘ mit ‚Frist‘
  je 0 Treffer. RS0123038 (6 Ob 110/07f, 7.11.2007) sagt, was das Prüfblatt angibt (unbefristet ohne Belehrung, ältere Fassung).

## Nicht geprüft

* § 4 KSchG (als ohne Wirkung geführt) und § 2 des 1. COVID-19-JuBG wurden nicht nachgelesen.
* OGH 7 Ob 157/07z und 1 Ob 55/13i wurden nur nach `Grundlagen/Fristende.lean` gelesen, nicht im Volltext. Keine neue RIS-Abfrage.
* Gebaut wurde nur `Fragen.RuecktrittFreieTage` (mit Abhängigkeiten). Kein volles Gate, keine Mutation. `tools/module_erzeugen.py
  --pruefen` schlägt noch fehl, weil Import und Tabellenzeile des neuen Moduls fehlen (Integration steht aus).

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 Fragen ohne Vorbehalt Warenkauf | Fragen nennen Dienstleistung, vollständige Urkunde und Rücktrittsrecht; Lieferung ist Eingabe |
| 2 ausstehende Lieferung | neuer Typ `Lieferung` (`keineWare`, `erhalten`, `ausstehend`), Satz `ohne_lieferung_keine_frist` |
| 3 Regel fest verdrahtet | Parameter `r : Regel` (Voreinstellung `Regel.zivilrecht`) in `fristende`, `wochenfrist`, `monatsgrenze` und den Prüffunktionen |
| 4 `frage_reihenfolge_schaltjahr` | Antwort ergänzt: zum Absenden genügt der 4. März |
| 5 `RuecktrittAblauf`, Befund | Befund spricht von der rechnerischen Frist ohne Verschiebung; die Definitionen bleiben, „Nicht modelliert“ verweist auf das neue Modul |
| 6 Befund „rechnerisches Ende“ | „beider Lesarten“ |
| 7 Docstring ohne Bankverträge | ergänzt |
| 8 30 Tage in `kannErklaeren` | im Kopf von `KSchG/Ruecktritt.lean` genannt |
| 9 Begründung Monatsgrenze, Samstag | Befund im Kopf ergänzt |

`zitate.py` für die drei KSchG-Dateien: ohne Fund.
