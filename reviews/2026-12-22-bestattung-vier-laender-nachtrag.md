# Review: Bestattungsgesetze Steiermark, Oberösterreich, Kärnten, Burgenland (Nachtrag zum Wortlaut)

Stand: Diff des Nachtrags gegen `main`. Umfang: `StmkLBG/`, `OoeLBG/`, `KtnBStG/`, `BgldLBG/` und `Fragen/BestattungLaender.lean`,
gelesen gegen § 23 und § 17 StLBG, § 15 OöLBG, § 14 K-BStG, § 19 BgldLBG und §§ 902, 903 ABGB, dazu die Fristbausteine in
`Grundlagen/Fristende.lean`. Kein Lean-Build und kein voller Gate-Lauf; die Gegenbeispiele folgen aus den Definitionen.

## Befunde

### Klasse 1 (verdrehte Ungleichungen, Rundung)

Keine. Die Grenzen 7/8 (Burgenland), 9/10 (Oberösterreich) und 14 (Steiermark) sowie die Daten der Beispiele (13. 12. 2026
Sonntag, 17. 12. 2026 Donnerstag, 27. 12. 2026 Sonntag) stimmen mit den Definitionen und Docstrings überein.

### Klasse 2 (sachliche Widersprüche)

1. **Steiermark, der 14. Tag: offene Lesart als `ja`.** `StmkLBG.Fristen.rechtzeitigW`
   (`AustrianLawLean/StmkLBG/Fristen.lean`, Z. 80–81). § 23 sagt „vor Ablauf von 14 Tagen nach dem Eintritt des Todes“, § 15
   Abs 1 OöLBG wortgleich gebaut „vor Ablauf von zehn Tagen nach Eintritt des Todes“. Für Oberösterreich (und das Burgenland)
   ist der letzte Kalendertag `offen`, weil auch die Stundenlesart möglich ist. Für die Steiermark gibt die `W`-Sicht am
   14. Tag `ja`, obwohl der Kopf (Z. 22–23) sagt, der Wortlaut entscheide das nicht. Beispiel: Tod um 8 Uhr, Bestattung am
   14. Tag um 10 Uhr ist nach 336 Stunden verspätet, das Modell sagt `ja`. Richtig wäre: `ja` bis zum 13. Tag, `offen` ab dem
   14. (`hoechstfristW … (tod.toTag + 13) (tod.toTag + 14)`), mit Nachziehen von `rechtzeitigW_keine`, Kopf und der Frage
   `frage_stmk_vierzehnter_tag`; oder eine Begründung, warum hier anders als in Oberösterreich nur Tage zählen.

2. **Kärnten, Frage zum minderjährigen Kind: Feststehendes als offen.** `frage_ktn_minderjaehriges_kind`
   (`Fragen/BestattungLaender.lean`, Z. 80–86). Gefragt ist, ob die Bestattung der Lebensgefährtin obliegt. Die Begründung
   selbst sagt: Das Kind ist Angehöriger, und der Haushalt kommt nur „in Ermangelung solcher“ zum Zug (§ 14 Abs 2). Damit
   steht das Nein fest; offen ist nur, wer stattdessen sorgt. Richtig wäre: „**Antwort:** Nein … Wer für das Kind sorgt, ist
   nicht geregelt“, oder die Frage lautet „Wem obliegt die Bestattung?“.

3. **Fristende am Samstag: Art 5 EuFrÜb fehlt.** Kopf von `StmkLBG/Fristen.lean` (Z. 24–28), ebenso die Absätze zu den
   Kalendertagen in `OoeLBG/Fristen.lean` und `BgldLBG/Fristen.lean`. Als Verschiebung wird nur § 903 Satz 3 ABGB (Sonntag,
   Feiertag) genannt und in Beispielen und Frage gerechnet. Art 5 EuFrÜb erfasst nach Art 1 auch Fristen des
   Verwaltungsrechts, vor deren Ablauf eine Handlung vorzunehmen ist, und nennt den Samstag; im Projekt ist er als
   `Regel.zivilrecht` die Voreinstellung. Gegenbeispiel: Tod Samstag, 5. 12. 2026, 14. Tag Samstag, 19. 12.;
   `rechtzeitigW … .abgb903` gibt für Montag, 21. 12., `nein`, mit `.art5` `offen`. Richtig wäre: Art 5 als zweite in Betracht
   kommende Regel nennen und am Samstagsfall zeigen (oder begründen, warum er hier nicht gilt).

### Klasse 3 (überzogene Behauptungen)

4. **Steiermark, `erlaubt` und `false`.** `StmkLBG/Fristen.lean`, Z. 35: „`false` und `nein` heißen hier deshalb nur ‚nicht
   nach Satz 1‘.“ `erlaubt true ⟨2026,12,13⟩ ⟨2026,12,28⟩ = false`, während `sonntag_offen` und
   `frage_stmk_fuenfzehnter_tag` denselben Tag als `offen` nach Satz 1 führen. Für `false` stimmt der Satz also nicht. Richtig
   wäre: „`false` (`rechtzeitig`, `erlaubt`) rechnet ohne Verschiebung“, im Docstring von `erlaubt` ebenso.

5. **Steiermark, Befund „genau dann rechtzeitig“.** `StmkLBG/Fristen.lean`, Z. 43–44: Eine Bestattung am Tag `Tod + n` sei
   „genau dann rechtzeitig, wenn `n ≤ 14`“. Das gilt nur für `rechtzeitig` ohne Verschiebung; zwei Punkte weiter ist `n = 15`
   `offen`. Richtig wäre: „ohne Verschiebung (`rechtzeitig`)“.

### Klasse 4 (kleinere Unschärfen)

6. `KtnBStG/Angehoerige.lean`, Z. 52: Die Übergabe an das anatomische Institut steht in § 14 Abs 4 **Satz 3**, nicht Satz 4
   (Satz 4 ist der Vorbehalt zum Pflege- und Betreuungsgesetz). Im selben Kopf (Z. 32, schon vorher) stehen Hauptwohnsitz und
   Sterbeort in den Sätzen 1 und 2, nicht „2 bis 3“.
7. `site/module.md` ist nicht neu erzeugt (`python3 tools/module_erzeugen.py --pruefen` meldet Abweichungen; die Zeile zu
   `KtnBStG/Angehoerige.lean` nennt noch `haushalt_nur_ohne_angehoerige`, das es nicht mehr gibt).
8. `stand/ABGB-10001622.json`: Beim Eintrag § 903 fehlt `StmkLBG/Fristen.lean` (neu wörtlich zitiert). `OoeLBG/Fristen.lean`
   und `BgldLBG/Fristen.lean` stützen sich jetzt auf §§ 902, 903 und stehen bei beiden Einträgen nicht.
9. `KtnBStG/Fristen.lean`, Z. 28: Zum Vergleich wird für Oberösterreich nur „96 Stunden“ genannt; mit Kühlmöglichkeit sind es
   zehn Tage.

## Ohne Befund

`KtnBStG.Angehoerige.obsorge` und `haushalt_gdw` (Reihung, Minderjährige, Haushalt, Gemeinde), `keine_obergrenze` samt Befund,
`StmkLBG.Angehoerige` (Einigung nur über die Art) und die Frage `frage_stmk_kinder_vor_eltern`, `hoechstfristW`,
`obergrenzeAchtTageW`, `obergrenzeMitKuehlungW` mit ihren Sätzen, die Fragen zu Oberösterreich und zum Burgenland.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (14. Tag `ja`) | Beibehalten: § 23 StLBG bestimmt die Frist nur in Tagen, gerechnet nach § 902 Abs 1 ABGB (ausgewiesene Lesart). Die Abweichung zu Oberösterreich und Burgenland ist im Kopf von `StmkLBG/Fristen.lean` begründet. |
| 2 (`frage_ktn_minderjaehriges_kind`) | Antwort jetzt „Nein“; offen ist nur, wer sorgt. |
| 3 (Art 5 EuFrÜb) | Im Kopf genannt, Beispiel mit Ende am Samstag zeigt den Unterschied zwischen `Regel.abgb903` und `Regel.art5`; die Regel bleibt Parameter. |
| 4, 5 (Prosa `false`/`nein`, „genau dann“) | Kopf von `StmkLBG/Fristen.lean` berichtigt. |
| 6 (Satznummern § 14 Abs 4) | Berichtigt. |
| 7, 8 (Modultabelle, `stand/`) | Im Integrationsschritt nachgezogen. |
| 9 (Vergleich in `KtnBStG/Fristen.lean`) | Zehn Tage ergänzt. |
