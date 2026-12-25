# Review vor dem Pull Request: Enteignung und Rückübereignung, Straßengesetze NÖ, Burgenland, Salzburg, Vorarlberg (25. 12. 2026)

Geprüft gegen die Normtexte (§§ 11, 11a NÖ; §§ 28, 30, 31 Bgld; §§ 13, 15, 15a, 16, 47 Sbg; §§ 46 bis 49, 52, 64 Vbg; § 37 EisbEG) und die
Übergangsbestimmungen der Gesamtfassungen. Die Frage-Kommentare nennen die Antwort, die Prüfung der Fragen war deshalb nicht blind. Die acht
Fragen stimmen mit dem Text überein. Stichprobe Judikatur: VwGH Ra 2020/03/0037, Rechtssätze L01 bis L07; die Angaben in
`VbgStrG/Enteignung.lean` reichen so weit wie die Rechtssätze.

## Klasse 1 (falsches Rechtsergebnis)

1. **Salzburg, Vorarbeiten: Ansprüche aus der Zeit vor 2000 gelten als rechtzeitig.** `SbgStrG.Enteignung.vorarbeitenAnspruchRechtzeitig` und
   `vorarbeitenGerichtRechtzeitig` lassen Daten ab dem 12. 12. 1972 zu. Die gemeinsame Rechnung `KtnStrG.Enteignung.bisEnde` gibt für jeden `tag`
   vor 2000 `.ja` zurück, und `Datum.toTag` zählt erst ab 2000. Gegenbeispiele: Kenntnis 1. 1. 1973, `tag` 1. 1. 1999: `some .ja` (25 Jahre nach
   Ablauf der sechs Monate). Kenntnis 1. 6. 1999, `tag` 1. 6. 2000: Das Ende 1. 12. 1999 wird wie ein Tag Ende 2000 gezählt, wieder `.ja`.
   Vorschlag: Beide Funktionen geben für `kenntnis` bzw. `zustellung` vor dem 1. 1. 2000 `none` (wie `verstaendigungRechtzeitig`), mit Satz im
   Doc-Kommentar, `## Geltungsbeginn` und einem Beispiel.

## Klasse 2 (Widerspruch zum Text oder zur eigenen Angabe)

1. **Vbg § 52 Abs 5: „soweit“ bei der Zurückziehung bleibt Alles oder nichts.** `VbgStrG.Enteignung.kostenersatz` führt die teilweise Abweisung als
   `offen`, gibt aber für `.stattgegeben` mit `nichtNurGeringfuegig = .ja` und für `.teilweise` mit `.ja` den vollen Ersatz für alles. Der Text
   („voller Kostenersatz, soweit der Enteignungsantrag ab- oder zurückgewiesen oder in einem nicht nur geringfügigen Umfang zurückgezogen wird,
   in allen anderen Fällen … eine Pauschalvergütung“) setzt „soweit“ auch vor die Zurückziehung. Gegenbeispiel: Ein Zehntel wird zurückgezogen,
   dem Rest stattgegeben: Modell `.voll` für das ganze Verfahren. Vorschlag: eigene Erledigung „zur Gänze zurückgezogen“ (`.voll`); eine
   nicht nur geringfügige teilweise Zurückziehung ergibt `.offen`.
2. **Vbg § 52 Abs 3: `durchfuehrungsfristZulaessig` kennt keinen Geltungsbeginn.** Der Dateikopf sagt „§ 52 ab 1. 1. 2014 … davor `none`“, die
   Funktion liefert für eine Rechtskraft 2005 `.ja` oder `.nein`; auch § 64 Abs 8 (vor 2013 eingeleitete Verfahren) wirkt hier nicht.
   Vorschlag: `Option Wertung`, `none` bei `rechtskraft` vor `giltAb`, oder die Ausnahme im Doc-Kommentar und unter `## Geltungsbeginn` nennen.

## Klasse 3 (überzogen)

1. **Vbg `frist_stets_vor_zehn_jahren` beweist nur ganze Jahre.** Der Satz gilt für ein Fristende `rk.plusJahre n` mit `n ≤ 9`. Doc-Kommentar
   („Eine nach § 52 Abs 3 zulässige Frist“) und `## Befunde` („endet die Durchführungsfrist stets vor den zehn Jahren“) sprechen von jeder
   zulässigen Frist, etwa auch sechs Jahre und sechs Monate. Vorschlag: Satz für jedes `ende` mit `ende.le (rk.plusJahre 9)`, oder beide Texte
   auf „eine Frist von ganzen Jahren“ einschränken.
2. **Salzburg, Befund zum Altfall.** „Zehn Jahre nach diesem Tag ist der Anspruch erloschen (`alt_erloschen_2011`)“: Der Satz ist ein einziges
   Zahlenbeispiel. Vorschlag: „zum Beispiel“ ergänzen.

## Klasse 4 (Prosa und Kleinigkeiten)

1. `VbgStrG/Enteignung.lean`: „spätestens zehn Jahre“ und „angemessener Rückersatz“ stehen in „…“, der Text des § 37 EisbEG sagt „spätestens
   aber zehn Jahre“ und „einen angemessenen Rückersatz“.
2. `VbgStrG/Enteignung.lean`, `## Lesarten`: „Fristende an freien Tagen wie in `KtnStrG.Enteignung.bisEnde`“ gilt nicht für
   `verstaendigungRechtzeitig` (zurückberechnet, dazwischen `offen`). Beide Regeln nennen.
3. `verstaendigungRechtzeitig`: Die Ausnahme des § 47 Abs 2 („außerbücherlich Berechtigte aber nur, wenn sie dem Straßenerhalter bekannt sind“)
   ist weder Eingabe noch unter `## Nicht modelliert`.
4. `durchfuehrungsfristZulaessig` nimmt unmögliche Eingaben an (`verlaengertBis` vor `grundEnde`, `grundEnde` vor `rechtskraft`) und antwortet
   `.ja`.
5. `BgldStrG.Enteignung.ersatz_mindestens`, `ausfuehrungsfrist_hoechstens_ein_jahr` und `SbgStrG.Enteignung.unzulaessiger_aufwand_zaehlt_nicht`
   entfalten nur Definitionen und stehen in Modultabelle und Befunden. Die ersten beiden haben keinen Doc-Kommentar, der dritte sagt es nicht
   (zum Fund 4.9 des früheren Reviews).
6. `NOeStrG.Enteignung.erloschen_bleibt_nach_zehn` ist ein einzelnes Beispiel; der Name klingt allgemein, und mit Ausführungsfrist gilt die
   Aussage nicht.
7. `site/befunde.md` („Enteignet für eine Straße, die nie gebaut wurde“): „erlischt spätestens zehn Jahre nach der Enteignung“ gilt für vor dem
   1. 10. 2001 durchgeführte Salzburger Enteignungen nicht (§ 47 Abs 3: Fristbeginn 1. 10. 2001).

## Nachgeprüft ohne Fund

* Eigene Antworten und Grenztage: NÖ zehn Jahre mit und ohne Ausführungsfrist, Bgld höchstens ein Jahr, Sbg-Altfall (zu früh bis zum
  1. 10. 2004, erloschen 2012), sechs Monate, Pauschale 7 500 Euro, Vbg kein Antrag vor Ablauf der Durchführungsfrist.
* `verstaendigungRechtzeitig`: Beginn Montag 11. 5. 2026 (letzter Tag 4. 5.), Beginn Sonntag 17. 5. 2026 (9. 5. `ja`, 10. 5. `offen`,
  11. 5. `nein`); die zurückberechnete Frist rückt nie auf den nächsten Werktag.
* `durchfuehrungsfristZulaessig` an den Grenzen: sechs Jahre, ein Tag darüber, drei Jahre Verlängerung, ein Tag darüber, ohne Antrag, Wertung
  offen.
* „Erledigung“ des Reviews vom 24. 12. 2026: Die genannten Korrekturen stehen im Code. Unvollständig sind 2.6 (Klasse 2.1 oben) und 4.9
  (Klasse 4.5 oben).

## Erledigung

Jeder Fund wurde gegen Code und Gesetzestext geprüft.

| Fund | Erledigung |
|---|---|
| 1.1 | Behoben: `vorarbeitenAnspruchRechtzeitig` und `vorarbeitenGerichtRechtzeitig` geben vor dem 1. 1. 2000 `none`, Beispiele, Abschnitt ‚Geltungsbeginn‘. |
| 2.1 | Behoben: Erledigung `zurueckgezogen` (voller Ersatz); teilweise Zurückziehung in nicht sicher geringfügigem Umfang `offen`. |
| 2.2, 4.4 | Behoben: `durchfuehrungsfristZulaessig` gibt vor dem 1. 1. 2014 und bei unmöglichen Eingaben `none`. |
| 3.1 | Behoben: `frist_stets_vor_zehn_jahren` gilt für jedes Fristende bis neun Jahre nach Rechtskraft. |
| 3.2 | Befund als Beispiel formuliert. |
| 4.1 bis 4.3 | Zitate wörtlich, Lesart zur zurückberechneten Frist und § 47 Abs 2 ergänzt. |
| 4.5 bis 4.7 | Sätze als ausgewiesen gekennzeichnet, `erloschen_im_elften_jahr_2032` umbenannt, Befundliste um den Salzburger Altfall ergänzt. |
