# Semantische Prüfung: BTVG § 5 mit Kalender; Verwaltungsabgaben, Befreiung bei Geburt

Stand: 24. Dezember 2026. Gegengelesen wurden die beiden Änderungen (`BTVG/Ruecktritt.lean`, `BTVG/Uebergang.lean`, `Faelle/Neubauwohnung.lean`,
`Fragen/Bautraeger.lean`; `LandesAbg/Verwaltungsabgaben.lean`, `…Allaussagen.lean`, `Fragen/Verwaltungsabgaben.lean`) gegen die
zwischengespeicherten Texte (`NOR40097180`, `NOR40204682`, `NOR12018626`, `LKT40016143`, `LOO40021239`, `LBG40022449`, `LST40036614`,
`LSB40024865`). Ohne RIS-Abruf und ohne `lake build`; ob die Beweise durchgehen, wurde nicht geprüft. Die Wochentage der Beispiele wurden
nachgerechnet und stimmen.

## Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung)

Kein Fund. Die neuen Sätze `nie_nach_sechs_wochen`, `nach_dem_ende_verspaetet`, `foerderung_nie_nach_sechs_wochen`,
`geburt_verleihung_ausgenommen`, `erstreckung_nie_befreit` und `nachweis_zur_verleihung_nur_steiermark_land` sagen, was ihr Docstring sagt;
keine Hypothese ist unerfüllbar.

## Klasse 2 (direkter Widerspruch)

**2.1 `Faelle/Neubauwohnung.lean`, Kopf: zwei Kaufjahre.** Der Sachverhalt sagt, die Käuferin ‚kauft 2026‘ (Zeile 9). Der neue Absatz zum
Rücktritt, `kaeuferin_ruecktritt` und die Zeile in `CORRECTIONS.md` nehmen den Vertragsschluss am Montag, 5. Juli 2027 an. Beides kann nicht
zugleich gelten, und am angenommenen Datum hängt die Antwort für Tag 35 und 36. Vorschlag: den Sachverhalt auf 2027 ändern oder ein Datum
2026 wählen und die Tage neu rechnen.

## Klasse 3 (mehr behauptet als gedeckt)

**3.1 `BTVG/Ruecktritt.lean`, Erlöschen nach sechs Wochen.** Die Lesart ist offengelegt, also nicht still: Der Kopf nennt die Gegenlesart
(Höchstfrist wird nicht verschoben), `hoechstfrist_gegenlesart` zeigt den Unterschied, die Frage nennt ‚Lesart‘. Nicht ausdrücklich genug ist
die Begründung. AGENTS.md verlangt bei Höchstfristen: ohne Anordnung durch Text oder Rechtssatz beide Enden und dazwischen `offen`.
`pruefen` gibt dagegen für Tag 43 und 44 (Vertragsschluss 10. 7. 2027) sicher `rechtzeitig`, und der Kopf nennt nur ‚Folgerung‘ und ‚Das Modell
verschiebt auch dieses Ende‘. Als Anordnung kommt der Wortlaut von Art 5 EuFrÜb in Betracht (Frist, vor deren Ablauf eine Handlung
vorzunehmen ist; Zitat in `Grundlagen/Fristende.lean`); das ist im Kopf nicht als Grund gegen die Höchstfrist-Lesart gesagt. Zum
Erlöschen liegt kein Rechtssatz vor; OGH 5 Ob 147/98y (Präklusivfrist) spricht laut `Grundlagen/Fristende.lean` weder für noch gegen die
Verschiebung nach Art 5. Vorschlag: entweder diesen Grund samt der allgemeinen Belege zu Art 5 aus `Grundlagen.Fristende` in die Lesart
schreiben und sagen, dass darin die Anordnung gesehen wird, oder zwischen Tag 42 und dem verschobenen Ende `offen` geben
(`rechtzeitigMitOderOhneVerschiebung` in `Grundlagen.Fristende` tut das).

**Vergleich mit dem KSchG** (berichtigt nach dem Review zu PR #1341). Auch die Fristen des § 3a KSchG werden verschoben:
`KSchG/RuecktrittFristende.lean` rechnet die Höchstfrist von einem Monat mit Kalender (`monatsgrenze_am_wochenende`: Endet der
Monat am Sonntag, 28. Februar 2027, genügt der Montag). `offen` ist dort nur die Nachholung ‚innerhalb von zwölf Monaten‘.
`KSchG/Ruecktritt.lean` allein rechnet ohne Kalender. Zwischen den Modulen zu BTVG und KSchG besteht kein Widerspruch.

## Klasse 4 (kleinere Unschärfen)

**4.1 `geburt_zusammenhang_nachweis`.** Der Docstring sagt, bei zugleich unmittelbarer Veranlassung befreiten ‚auch Kärnten und
Oberösterreich‘. Für Oberösterreich beweist der Satz nur den Fall mit 25 Monaten (`nichtBefreit`), keine Befreiung. Ein Konjunkt
`geburtBefreit .oberoesterreich .land .veranlassteAmtshandlungZumNachweis 24 = .befreit` fehlt.

**4.2 Zwei Jahre in ganzen Monaten (vorbestehend).** `frage_kaernten_nachweis_zwei_jahre` und Annahme 5 lesen ‚bis einschließlich 24 ganze
Monate‘. Bei vollendeten Monaten wäre ein Kind von 24 Monaten und drei Wochen noch `befreit`, obwohl die zwei Jahre abgelaufen sind. Die
Frage sagt, die Tagesgrenze sei nicht modelliert; richtig wäre ‚bis zur Vollendung des 24. Monats‘ als Bedeutung der Eingabe oder eine
Eingabe in Tagen. Auch ein letzter Tag am Wochenende ist nicht behandelt.

**4.3 Nicht nachprüfbare Angaben.** Die Aussagen unter ‚Geltungsbeginn‘ (Oberösterreich seit 1. 5. 2008, Art II; Kärnten bis 22. 12. 2021 in
§ 1 Abs 4 lit g), die Judikatursuche und die Burgenländische Gemeindeverordnung lassen sich mit den vorgelegten Texten nicht prüfen. Belegt
ist davon nur der burgenländische Vermerk ‚zu Abs. 4: LGBl. Nr. 74/2008‘. Dokumentnummern der älteren Fassungen im Kopf wären hilfreich.

## Zitate

Die neu hinzugekommenen Zitate in „…“ stehen in den genannten Texten; das Kärntner Zitat ist jetzt bis zum Ende der Ausnahme vollständig.

## Grenzfälle, vor dem Lesen der Änderung notiert, und Ergebnis

* Letzter Tag, Tag danach, Samstag, Karfreitag nach § 5: stimmt mit dem Modell überein; beim Ende der Sechs-Wochen-Frist an einem freien Tag
  hatte ich `offen` erwartet (3.1).
* Befreiung mit 24 und 25 Monaten, Verleihung, Erstreckung, Nachweis dazu, Anzeige nach §§ 57, 58c, 59 StbG (unter ‚Nicht modelliert‘
  ausgewiesen), Beschränkung auf Landesabgaben in Burgenland und Steiermark: stimmt überein.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigt durch |
| --- | --- |
| 2.1 | Sachverhalt in `Faelle/Neubauwohnung.lean` auf 2027 gestellt, passend zum angenommenen Vertragsschluss. |
| 3.1 | Kopf von `BTVG/Ruecktritt.lean` nennt jetzt die Anordnung: Wortlaut des Art 5 (Frist, vor deren Ablauf eine Handlung vorzunehmen ist) und OGH 1 Ob 55/13i; die Gegenlesart bleibt mit `hoechstfrist_gegenlesart` gezeigt. Das entspricht der bisherigen Kalenderfassung, auf die #933 umstellen will. |
| 3.1 (KSchG § 3a Abs 3) | Kein Widerspruch: `KSchG/RuecktrittFristende.lean` verschiebt auch diese Frist (siehe den berichtigten Absatz oben). |
| 4.1 | Konjunkt für Oberösterreich bei 24 Monaten ergänzt. |
| 4.2 | Damals nicht geändert; im Review zu PR #1341 auf den Tag genau umgestellt (`reviews/2026-12-24-pr-1341-maintainer.md`). |
| 4.3 | Nachweise im Lesebericht vom 24. 12. 2026 (RIS-Fassungen); Grenzen der Suche im Modulkopf. |
