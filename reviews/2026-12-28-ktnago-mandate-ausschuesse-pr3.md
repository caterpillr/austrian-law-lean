Inoffiziell, keine Rechtsauskunft.

# Dritte Gegenprüfung: K-AGO Mandate, Ausschüsse, Fragestunde (Kärnten)

Geprüft gegen die gespeicherten RIS-Texte: zuerst eigene Antworten und Grenztage aus Wortlaut, Fragen und Signaturen, dann Vergleich mit dem Modell. Nicht gebaut.
Keine Klasse 1. Grenztage stimmen (§ 21: 28.3. ja, 29./30.3. offen, 31.3. nein; § 31; § 41a; § 43; § 29 Abs 11; § 26 Ende 28.2.2027).

## Klasse 2 (zu sicheres Ergebnis, Widerspruch)

1. `Fragen/KtnGemeindeorgane.lean`, `frage_ktn_fehlen`: Die Frage nennt keine Aufforderung nach § 27 Abs 3, die Antwort sagt „Der Grund … ist zwar gegeben“. Das Modell gibt ohne Aufforderung `offen`; `ja` kommt nur aus `musterFern.aufgefordert = true`.
   Fix: In die Frage „obwohl der Bürgermeister Sie schriftlich unter Hinweis auf die Folgen zum Erscheinen aufgefordert hat“ (oder Antwort „offen“). Der zweite Teil `mandatEndet false … = false` sagt über den Fall nichts.
2. `KtnAGO/Mandate.lean`, `zweiMonate`/`abwesend`: gemessen wird vom ersten bis zum letzten versäumten Sitzungstag, darunter folgt ein sicheres `nein`. § 31 Abs 1 lit c verlangt Fernbleiben „während eines ununterbrochenen Zeitraumes von zwei Monaten“. Beispiel: versäumt 15.1. und 1.3., nächste Teilnahme erst 1.5.: Modell `nein`, der Zeitraum ohne Teilnahme ist länger als zwei Monate.
   Fix: Eingabe „nächste besuchte Sitzung“; `nein` nur, wenn sie vor Ablauf der zwei Monate liegt, sonst `offen`. Zugleich im Feld `ferngeblieben` sagen, dass dazwischen keine Sitzung besucht wurde („ununterbrochen“ fehlt heute als Voraussetzung).
3. `Mandate.lean`, `einberufungRechtzeitig` und `ersteSitzungRechtzeitig`: bei nichtiger Wahl `nein` („verspätet“). § 21 Abs 1 sagt, dass von der Einberufung abzusehen ist; eine Frist ist dann nicht versäumt. Fix: `none` oder eigener Ausgang „nicht einzuberufen“.
4. `KtnAGO/Ausschuesse.lean`, `uebertragbar`: Die Geschäftsordnung darf die Grenze herabsetzen (§ 34 Abs 4 letzter Satz). Bei 3 % Grenze und 4 % Mittelverwendung gibt das Modell trotzdem `ja`. Unter „Nicht modelliert“ genannt, das Ergebnis bleibt aber sicher.
   Fix: Feld `obergrenzeGO : Option Nat` in `Aufgabe` (oder Wertung „innerhalb einer herabgesetzten Grenze“).

## Klasse 3 (fehlende Prüfung oder Voraussetzung)

5. `Ausschuesse.lean`, `weiteresKontrollmitglied` (§ 26 Abs 2): ohne Stichtag, obwohl gerade Abs 2 mit der nächsten Amtsperiode neu gefasst wird (LGBl. Nr. 104/2022). Ein Fall nach der Wahl 2027 bekommt die alte Antwort. Fix: Stichtag und `in26`.
6. `Fragerecht.lean`, `verlangenZulaessig` (§ 49 Abs 5): Die Voraussetzung „nicht innerhalb von vier Wochen nach ihrem Einlangen“ beantwortbar fehlt als Eingabe; `nichtAufgerufen = true` allein genügt. Auch der abwesende Fragesteller fällt darunter, für ihn gilt aber Abs 6. Fix: beide Eingaben ergänzen.
7. `Fragerecht.lean`, `sitzungsgeld` (§ 29 Abs 2): Sitzungsgeld gebührt nur für eine Sitzung, „an der sie als Mitglied (Ersatzmitglied) teilgenommen haben“; keine Eingabe. Fix: `teilgenommen : Bool`.
8. `Mandate.lean`, `aufloesungBeschlossen` (§ 20 Abs 2): „vor Ablauf des Wahlabschnittes“ fehlt als Eingabe, ebenso ein Stichtag. Fix: beides ergänzen oder als Annahme im Docstring nennen.
9. § 28 ist als „ohne Wirkung“ eingeordnet, enthält aber Regeln mit Ausnahmen (Zuhören in fremden Ausschüssen, nicht für Vorstandsmitglieder im Kontrollausschuss; Akteneinsicht ab Bekanntgabe der Tagesordnung, nicht bei Befangenheit). Als offene, modellierbare Stelle führen. §§ 105 und 107 sind zu Recht ohne Rechenregel; § 106 Abs 2 ist eine reine Zuständigkeitsregel.

## Klasse 4 (Text)

10. `site/befunde.md`, „Kärnten: Obmann des Kontrollausschusses“: Es fehlt, dass dies die Fassung vor der nächsten Amtsperiode betrifft (§ 26 im RIS bis 28.2.2027, Abs 5a wird geändert), und die Gegenlesart aus dem Modulkopf (ohne Empfänger bleibt das Recht bei der ersten Partei). Auch mehrere Parteien mit je einem Mandat lassen die Lücke offen, nicht nur „die einzige“.
    Fix: „In der noch bis zur nächsten Amtsperiode geltenden Fassung … Ob es dann bei dieser Partei bleibt, ist offen.“
11. `frage_ktn_obmann_kontrolle`: „Im Beispiel“, obwohl die Frage keines nennt, und es hat drei Parteien. Die allgemeine Antwort „Nein“ trägt `nie_buergermeisterpartei`, nicht der zitierte Satz. `frage_ktn_sitzungsgeld_obmann`: „auch wenn mehrere Obmannfunktionen“ ist im Satz keine Eingabe.
12. `Fragerecht.lean`, Beispiel zu `imRahmen` (17001 im Jahr 2026 `false`): rechnet mit unangepassten Stammbeträgen und liest sich als geltendes Ergebnis. Im Beispiel dazuschreiben „gegen die Stammbeträge“.
13. `ersteSitzungRechtzeitig`: § 21 Abs 1 verlangt, dass der Gemeinderat innerhalb von sechs Wochen zusammentreten „kann“; ein späterer Sitzungstag allein zeigt keine verspätete Einberufung. Im Docstring sagen oder `nein` zu `offen`.
14. `Partei.vorstandsanspruch`: Abs 5a meint den Vorschlag für ein Mitglied „(Ersatzmitglied)“; im Doc-Kommentar ergänzen. `aufrufbar` prüft nur die Zustellfrist (im Docstring gesagt), der Name sagt mehr.

## Nicht geprüft

VwGH Ro 2022/07/0006, VwGH Ra 2018/05/0218 und LVwG KLVwG-712/10/2021: Texte nicht gespeichert. Frühere Fassungen nicht verglichen.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | Schon durch die zweite Durchsicht behoben: Die Frage nennt die Aufforderung nach § 27 Abs 3. |
| 2 | Behoben: `zeitraumOhneTeilnahme` und Eingabe `naechsteTeilnahme`; `nein` nur bei Teilnahme vor Ablauf der zwei Monate (neben `dazwischenTeilgenommen`), sonst `offen`. |
| 3 | Schon behoben: Bei Nichtigerklärung geben beide Funktionen `offen`. |
| 4 | Behoben: Feld `grenzeGeschaeftsordnung`. |
| 5 | Behoben: `weiteresKontrollmitglied` mit Stichtag. |
| 6 | Schon behoben: `verlangenZulaessig` prüft Vier-Wochen-Frist und Abwesenheit. |
| 7 | Behoben: Eingabe `teilgenommen`. |
| 8 | Behoben: `aufloesungBeschlossen` mit Tag und Ende des Wahlabschnittes. |
| 9 | § 28 bleibt nicht modelliert; der Modulkopf nennt Regeln und Ausnahmen. |
| 10 | Behoben im Eintrag der Befunde (Fassung bis zur nächsten Amtsperiode). |
| 11 | Schon behoben: Die Obmann-Frage ist der allgemeine Satz. |
| 12 | Behoben: Kommentar zum Beispiel. |
| 13 | Behoben: Ein späterer Sitzungstag ergibt `offen`. |
| 14 | Behoben: Doc-Kommentar ergänzt; `aufrufbar` heißt schon `zustellungReicht`. |

Die im Bericht als nicht gespeichert genannten Entscheidungen wurden am 28. Dezember 2026 im RIS nachgelesen.
