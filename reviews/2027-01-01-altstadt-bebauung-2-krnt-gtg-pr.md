# Review K-GTG (Grundstücksteilung Kärnten), semantische Gegenprüfung

Nur gelesen (Normtext, LVwG-Volltext); nicht gebaut, kein RIS. Zählung: Klasse 1: 0, Klasse 2: 7, Klasse 3: 5, Klasse 4: 4.
M = AustrianLawLean/KrntGTG/Teilung.lean

## Klasse 1 (falsches Ergebnis)
Keine. Grenzen des § 3 Abs 3 bis 8, Ausnahme § 2 Z 2, § 4 und die Jahresfristen stimmen mit dem Text.

## Klasse 2 (falsche oder überzogene Prosa, Zitat)
1. M, Kopf „Geltungsbeginn“: „für ältere Fälle ist das Ergebnis `offen`“. Falsch: nur `fassungW` liefert offen; `erloschenW`, `rueckuebereignungW`, `versagung` geben für eine Rechtskraft 2005 ja/nein. `fassungW` nennt zudem nur den Stand des § 2 (2022), § 1 und § 3a gelten seit 2014. Vorschlag: Satz ersetzen durch „Die übrigen Funktionen prüfen den Stichtag nicht; für ältere Fälle sind ihre Ergebnisse nicht verwendbar“ (oder Stichtag prüfen).
2. M, `gtg_beispiel_abtretung_20_nein`: Docstring sagt, die Achse (10 m²) schließe 20 m² aus. Der Satz übergibt `aufschliessungFehlt = .nein`, also ist schon Abs 2 `nein`; die Lage wird nicht geprüft. Vorschlag: `.ja` übergeben, dazu je ein Satz `abtretungW … 10 true .ja = .ja` und `… 11 … = .nein`.
3. M, `## Befunde`: „jede Lage hat ein Beispiel an der Grenze“. Es gibt Beispiele nur für `neuMitVorteil` und `verbreiterungMitVorteil`. Vorschlag: Grenzpaare für `neuOhneVorteil`, `verbreiterungOhneVorteil`, `durchschneidet` ergänzen (oder Satz streichen).
4. M, `gtg_abtretung_hoechstens_zwanzig`: „bleibt unter zwanzig Prozent“; genau 20 % ist zulässig. Vorschlag: „höchstens zwanzig Prozent“.
5. Fragen/KrntGTG.lean, `gtg_frage_rueckuebereignung`: Frage „vor sechs Jahren genehmigt“, Beispiel Rechtskraft 1. 3. 2020, Abfrage 1. 6. 2025 (gut fünf Jahre). Vorschlag: „vor gut fünf Jahren“.
6. site/beitraege/fristen/KrntGTG.md, Eintrag § 3a: Fristbeginn fehlt („binnen fünf Jahren“ ab Rechtskraft der Genehmigung), ebenso § 3a Abs 3 (nur teilweise nicht verwendete Fläche: Begehrensfrist ab Fertigstellung, obwohl begonnen wurde). Vorschlag: „Wurde binnen fünf Jahren ab Rechtskraft der Teilungsgenehmigung (durch Bescheid um höchstens fünf verlängerbar) nicht begonnen, können Sie oder Ihre Rechtsnachfolger die Fläche in den folgenden fünf Jahren zurückverlangen. Wird nur ein Teil nicht gebraucht, läuft die Frist ab Fertigstellung.“ Prüfsumme in verify/beitraege/fristen/KrntGTG.json neu.
7. M, `## Rechtsprechung`: KLVwG-1335/8/2021 steht als Fallbezug „Zu § 2 Z 3 lit b“. Das LVwG zitiert lit b, begründet die Abweisung aber mit dem Widerspruch zum textlichen Bebauungsplan (§ 6: Erschließungsstraße 7 m, Ausnahme § 6 Abs 8 greift nicht), also Z 2. Vorschlag: „zu § 2 (Widerspruch zum Bebauungsplan wegen Straßenbreite; lit b nur wiedergegeben)“.

## Klasse 3 (fehlende Grenze, Lesart nicht ausgewiesen)
1. M, `sicherNach`/`sicherVor`: eigenes „E + 7 Tage“, gegen AGENTS.md 3.2 („Fristen nie von Hand rechnen“, Bausteine `Grundlagen/Fristende`). Ergebnis ist auch dort `offen`, wo keine Lesart verschiebt: Ende Mittwoch 1. 3. 2023, Durchführung 2. 3. = offen; in `gtg_beispiel_rueckuebereignung_verschiebung` ist der 4. 3. 2025 (Dienstag) nach dem spätesten möglichen Ende 3. 3., der Anspruch besteht nach beiden Lesarten (Docstring „liegt im Verschiebungsbereich“ trifft nicht zu). Vorschlag: beide Enden (rechnerisch, verschoben über `Grundlagen/Fristende`) rechnen, dazwischen offen; Beispiele an Ende, verschobenem Ende, Tag danach.
2. M, `rueckuebereignungsEnde`: Frühjahr 2020 nicht erwähnt. Bei Rechtskraft ab 2014 läuft das Begehrensfenster ab 2019 über den 22. 3. bis 30. 4. 2020; ob § 2 COVID-19-VwBG (Antragsfristen) das Ende (z. B. 1. 3. 2024) hinausschiebt, ist offen, das Modell sagt danach `nein`. Vorschlag: als Lesart ausweisen und den Zeitraum bis 40 Tage nach E `offen` lassen.
3. M, Nicht-Leerheit und Grenzen: kein Beispiel `abtretungW = .ja`, `versagung = .nein`, `erteilbar`, `erloschenW`, `erloeschenBescheinigungW`; keine Grenzsätze bei E des 10-Jahres-Fensters, bei Verlängerung > 5, bei § 1 Abs 6 am Tag E. Vorschlag: ergänzen.
4. M, `erloeschenGrundbuchW`: `durchgefuehrtAm = some d` mit d nach `heute` gibt `.ja`, obwohl die Frist noch laufen kann (heute 2021, d 2030). Vorschlag: für `heute.lt d` wie `none` werten.
5. site/beitraege/fristen, Eintrag § 1: zweiter Erlöschensgrund (keine Bescheinigung nach § 39 Abs 3 VermG) fehlt; wer nur auf das Grundbuch achtet, hat nicht alles. Vorschlag: „… ; ohne Bescheinigung des Vermessungsamts erlischt sie ebenfalls“.

## Klasse 4 (Stil)
1. M, `erteilbar`: Name sagt mehr als „kein Versagungsgrund nach § 2“ (Antragsberechtigung, Form, Auflage ungeprüft). Vorschlag: `keinVersagungsgrund`.
2. M, `brauchtGenehmigung`: Docstring „Umkehrung von `unterliegtGesetz`“, ist dieselbe Funktion.
3. M, Modultabelle nennt den bloß entfaltenden Satz `gtg_abtretung_hoechstens_zwanzig` als Schlüsselsatz; ersetzen (z. B. `gtg_z4_allein_versagt`).
4. M, Kopf: Abfragename „GrundstücksteilungG“ statt „GrundstücksteilungsG“; kein Rechtsprechungssatz und keine Überschrift `## Nicht modelliert` (AGENTS.md 2, Quelle B).

## Erledigung

* Klasse 2, 1 bis 7: behoben (Geltungsbeginn, Beispiel zur Abtretung an der Achse, Befund eingeschränkt, „höchstens“, Frage, Übersichtszeile, Rechtsprechung).
* Klasse 3, 1: Die eigene Rechnung mit sieben Tagen bleibt als ausgewiesene Lesart, weil das K-GTG keine Verschiebungsregel nennt; im Bereich ist das Ergebnis nur `offen`.
* Klasse 3, 2, 4, 5: behoben. 3: Beispiele ergänzt.
* Klasse 4, 1 bis 3: Docstrings und Modultabelle geändert. 4: Überschrift „Nicht modelliert“ ergänzt; die Schreibweise der Abfrage ist unverändert.
