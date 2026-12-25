# Review: AStG Ablehnung, Stellen, Parteien und Fragen (zweiter Durchgang, 25. 12. 2026)

Geprüft: `AStG/Ablehnung.lean`, `AStG/Stellen.lean`, `AStG/Parteien.lean`, die Änderung in `AStG/Verfahren.lean`,
`Fragen/AStGStellen.lean`. Klassen: 1 falsches Ergebnis, 2 Wortlaut, Lesart oder Satz stimmt nicht, 3 Lücke, 4 Prosa.

## Ergebnis Schritt 1 (Gesetzestext und Fragen)

Eigene Antworten: genau 50 Euro: keine Ablehnung nach Z 3. Nicht geringfügiger Beitrag: ohne gesetzliche Regel nicht geschuldet.
Unternehmer steigt aus: Schließung. Rechtsanwalt: nicht nötig. Internet Ombudsmann (Z 6): § 15 Abs 3 nennt ihn nicht. Bestellung bis
30. 12. 2029: zu kurz. Alle sechs Antworten stimmen überein. Einschränkung: Die Antworttexte standen beim Lesen der Fragen mit im
Docstring, die Gegenprobe war dort nicht blind. Die Normzitate der Köpfe stimmen mit den gespeicherten Texten überein (Ausnahme
Fund 7).

## Funde

1. **Klasse 1**, `Parteien.stellungnahmeGedeckt`, `nicht_gedeckt_gdw`: Ein Eingang nach dem rechnerischen Fristende ist bei
   angemessener Frist feststehend `nein`, auch wenn die Frist an einem freien Tag endet. Ende Samstag 15. 1. 2028, Eingang Montag
   17. 1.: `some .nein`. Dieselbe Lage ist in `Ablehnung.versaeumt` (Z 4) und `Verfahren.verstaendigungRechtzeitig` (§ 6 Abs 7)
   ausdrücklich `offen`. Die Stellungnahme ist eine Handlung; der Text sagt zur Verschiebung nichts, die Lesart darf nicht fest
   verdrahtet sein. Vorschlag: über `Verfahren.fristende fristende` rechnen (dazwischen `offen`), den Satz auf das verschobene Ende
   beziehen, ein Grenzbeispiel Samstag/Montag ergänzen.
2. **Klasse 3**, `Parteien.verschwiegen`: Ein Parameter `stelle` steht zugleich für die Stelle, deren Schlichter gebunden sind, und
   für die Stelle, die die Information benötigt. § 15 Abs 3 knüpft an die Information an (»Informationen, die von den AS-Stellen
   gemäß § 4 Abs. 1 Z 1 bis 4 … benötigt werden«). Ob etwa die Schlichtung für Verbrauchergeschäfte schweigen muss, wenn die
   Energie-Control die Information für ihre Aufgaben benötigt, ist nach dem Wortlaut jedenfalls nicht mit `ja` entschieden; das
   Modell gibt `some .ja`. Vorschlag: die Lesart im Kopf und im Docstring nennen und diesen Fall als `offen` führen (eigener
   Parameter für die benötigende Stelle), oder `stelle` ausdrücklich als die eigene Stelle beschreiben und den Fremdbedarf unter
   „Nicht modelliert“ nennen. Der Befund „Nur vier Stellen dürfen die Verschwiegenheit für ihre Aufgaben durchbrechen“ ist
   entsprechend enger zu fassen („nach § 15 Abs 3“; Vereinbarungen und andere Gesetze bleiben außen).
3. **Klasse 3**, `Parteien.eingeleitet`: Eine am 1. 12. 2015 eingelangte Beschwerde gilt am 1. 1. 2027 als nach § 12 Abs 1
   eingeleitet (`some true`), während `Ablehnung.ablehnbar` für solche Beschwerden `none` liefert (§ 31 Abs 1). Vorschlag: auch hier
   `none`, wenn der Einlangenstag vor dem 9. 1. 2016 liegt (ebenso `benachrichtigungFaellig` für `vollstaendigSeit`), mit Beispiel.
4. **Klasse 3**, `Verfahren.ablehnbarWegenFrist` neben `Ablehnung.versaeumt`: Für denselben Fall (vorgebracht 15. 1. 2027,
   eingereicht 17. 1. 2028, zwölf Monate) gibt die ältere Funktion `true`, die neue `offen`. Vorschlag: im Docstring der älteren
   Funktion sagen, dass sie nur den rechnerischen Tag vergleicht, und auf `versaeumt` verweisen (oder sie darauf umstellen).
5. **Klasse 4**, `Verfahren`, „Nicht modelliert“: Der stehen gebliebene Punkt „Der Fristablauf an freien Tagen bei der
   Einreichfrist (§ 6 Abs 6 Z 4) … Dort rechnet das Modell nur den Kalendertag“ ist durch `Ablehnung.versaeumt` überholt.
   Vorschlag: auf `ablehnbarWegenFrist` und den Löschzeitraum beschränken.
6. **Klasse 4**, `Stellen.bestellung_grenze`: Das Beispiel legt für den Beginn am 29. Februar 2028 das Ende 27. 2. 2031 als
   genügend fest. Rechnet man mit dem Tag vor Beginn als Ereignistag (§ 902 Abs 2 ABGB), endet die Dreijahresfrist am 28. 2. 2031.
   Der Tag ist offen; die Lesart „erster und letzter Tag“ entscheidet ihn nicht. Vorschlag: die Schaltjahr-Beispiele streichen oder
   die Zählweise samt Gegenlesart im Kopf nennen.
7. **Klasse 4**, Kopf `Ablehnung`: „nachgeholt“ und in `Verlauf`-Prosa „zurückgezogen“ stehen in „…“, sind aber nicht Wortlaut
   (der Text sagt „nachholt“ und „zurückzieht“). Vorschlag: ‚…‘.
8. **Klasse 4**, Befunde und Modultabellen: `ausnahme_nur_z1_bis_z4`, `nicht_gedeckt_gdw`, `eingeleitet_gdw`, `vorgaben_gdw`,
   `abberufung_ohne_grund` und `website_vollstaendig_gdw` entfalten nur die Definition, sind aber nicht als „ausgewiesen“
   bezeichnet und stehen als Schlüsselsätze. Vorschlag: im Docstring kennzeichnen und aus Modultabelle und Befunden nehmen.
9. **Klasse 4**, `Stellen.website_vollstaendig_gdw`: „Die Website genügt genau dann“ sagt mehr als der Satz; § 7 Abs 1 (laufend
   aktualisiert, einfacher Zugang) und die Form nach Abs 2 sind nicht geprüft. Vorschlag: „Pflichtangaben und Bericht sind genau
   dann vollständig“.
10. **Klasse 4**, `Stellen`, „Nicht modelliert“: „jährlich“ (§ 9 Satz 1) fehlt. Vorschlag: ergänzen.
11. **Klasse 4**, `Ablehnung`, Befund zum Beitrag: Die Bedingung „bei Einleitung“ (§ 6 Abs 5) fehlt im Satz „nur dann Kosten,
    wenn …“. Vorschlag: ergänzen.

## Prüfblatt und Rechtsprechung

Neu gelesen: § 2, § 3, § 5, dazu § 25. § 2 (Vorrang des AStG), § 3 (Begriffe): keine Wirkung auf die Funktionen. § 5 Abs 3 (Zeichen
nur für AS-Stellen) und § 25 Abs 4 (Entzug der Befugnis) berühren nur die Eingabe `berechtigt` zu § 30.
`ris.py judikatur "AStG §15"` und `"AStG §17"` (Justiz, Rechtssätze) am 25. 12. 2026 wiederholt: je 0 Treffer.

Inoffiziell, keine Rechtsauskunft.

## Erledigung

| Fund | Was getan |
|---|---|
| 1 | `AStG.Parteien.stellungnahmeGedeckt` rechnet ein Fristende an einem freien Tag über `AStG.Verfahren.fristende` (dazwischen `offen`); Grenzbeispiel `stellungnahme_freier_tag`. |
| 2 | `verschwiegen` hat einen eigenen Parameter für die Stelle, die die Information braucht; fremder Bedarf einer Stelle der Z 1 bis 4 gibt `offen`, im Kopf genannt; Befund gestrichen. |
| 3 | `eingeleitet` und `benachrichtigungFaellig` geben für Vorgänge vor dem 9. Jänner 2016 `none`. |
| 4 | Docstring von `AStG.Verfahren.ablehnbarWegenFrist` nennt, dass nur der rechnerische Tag verglichen wird, und verweist auf `AStG.Ablehnung.versaeumt`. |
| 5 | „Nicht modelliert“ in `AStG.Verfahren` berichtigt. |
| 6 | Schaltjahrbeispiele in `bestellung_grenze` gestrichen. |
| 7 | Eigene Wörter in ‚…‘ gesetzt. |
| 8 | Entfaltungen als ausgewiesen bezeichnet und aus Befunden und Modultabellen genommen. |
| 9 | Docstring auf die Vollständigkeit von Angaben und Bericht beschränkt. |
| 10 | Jährlicher Bericht unter „Nicht modelliert“ ergänzt. |
| 11 | „bei Einleitung“ im Befund ergänzt. |
