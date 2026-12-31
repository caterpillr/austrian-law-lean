# Review: Gemeinde-Personalvertretungsgesetz 1994 (Steiermark), Wahl und Fragen (zweite, unabhängige Prüfung)

Geprüft: `StmkGPVG/Wahl.lean` (W), `Fragen/PersonalvertretungGemeinde.lean` (F), PRUEFBLATT.md gegen den Gesetzestext (ganze Gesetzesfassung aus
dem Zwischenspeicher). Erst Text und Signaturen gelesen, dann das Modell. Kein Lean-Lauf; die Gegenbeispiele sind am Code nachgerechnet. Eine
Judikaturabfrage wiederholt (`GdPVG Stmk 1994`, Vwgh).

## Funde

- **Klasse 2** · W `mandate`, `istWahlzahl`, Kopf ‚Lesart Wahlzahl‘, Befund 4 · § 31 Abs 1 Z 3: „Die Wahlzahl ist auf zwei Dezimalen zu
  berechnen.“ Die Funktionen rechnen exakt und geben eine feste Zahl aus, obwohl die Rundungsart offen ist und das Ergebnis ändert. Stimmen 200
  und 50, drei Sitze: `istWahlzahl [200, 50] 3 200 3`, `mandate 200 200 3 = 3`; mit 66,67 (kaufmännisch oder aufgerundet) sind es 2. Der Satz im
  Kopf und im Befund „ob die Rundung eine Zuteilung ändert, ist offen“ ist daher falsch: Sie ändert sie, offen ist nur die Rundungsart.
  Behebung: etwa `mandateW v p q : Option Nat`, die `none` gibt, wenn exakt, abgerundete (`p*100/q`) und aufgerundete Hundertstel-Wahlzahl
  verschiedene Mandate ergeben (`v*100/h`); dazu ein Satz mit 200/50 und einer, in dem alle drei übereinstimmen (600/300/100). Kopf und Befund
  berichtigen.
- **Klasse 2** · W `mandate`, `gleichstand_beispiel` · § 31 Abs 2 Satz 2: „so … entscheidet das Los“. Bei Stimmen 400, 200, 200 und drei Sitzen
  sagt `mandate 200 200 1 = 1` für jede der beiden kleineren Gruppen, obwohl eine davon 0 erhält (Los). Ebenso bei einem Sitz und zwei Gruppen mit
  je 100: beide `1`. Dass das Los fehlt, steht im Kopf, das Ergebnis selbst ist aber zu sicher. Behebung: eine Sicht über alle Gruppen, die bei
  Summe > `n` für die am Gleichstand beteiligten Gruppen `none` gibt.
- **Klasse 2** · W `aktivesWahlrecht`, `passivesWahlrecht`, ‚Nicht modelliert‘; F `frage_stmk_wahlrecht_stichtag` · § 1 Abs 3 Z 2: „Dieses Gesetz
  findet keine Anwendung auf: … Bedienstete, mit denen ein Dienstverhältnis auf weniger als drei Monate eingegangen worden ist“ (ebenso Z 1
  Hausbesorger). Die Bedingung ist weder Eingabe noch Annahme; bei einem auf zwei Monate befristeten Dienstverhältnis gibt `aktivesWahlrecht` `ja`.
  Das Prüfblatt führt § 1 mit Wirkung, der Modulkopf nennt ihn nicht. Behebung: Eingabe (`Wertung`, erfasst nach § 1 Abs 2 und 3) oder wenigstens
  eine ausdrückliche Annahme im Kopf, in den Doc-Kommentaren und in der Antwort der Frage (dort ‚Darf ich mitstimmen?‘ auf die Dienstzeit
  einschränken).
- **Klasse 2** · W `dienstzeitEinMonat`, `dienstzeitSechsMonate`, ‚Lesart Monat und Jahr‘ · § 23 Abs 1: „am Stichtag seit mindestens einem Monat“.
  Dienstbeginn 1. 3., Stichtag 31. 3. ergibt `nein`, obwohl der ganze März im Dienst verbracht ist (wird der erste Diensttag mitgezählt, ist der
  Monat mit Ablauf des 31. 3. voll; zählt man nach § 902 Abs 2 ABGB, erst am 1. 4.). Der Text sagt nicht, wie zu zählen ist. Behebung: der Tag
  vor dem rechnerischen Tag `offen` (bei beiden Dienstzeiten, nicht beim Alter), oder die Gegenlesart im Kopf nennen und kein `nein` behaupten.
- **Klasse 3** · W `aktivesWahlrecht`, `wahlvorschlagSpaetestens`, `dienstzeitSechsMonate` · Kein Satz bindet diese Funktionen an eine Grenze
  (`dienstzeitSechsMonate` kommt nur mittelbar in `passiv_ausschluss_fest` vor, weit weg von der Grenze). Es überleben etwa: `Wertung.nicht`
  in `aktivesWahlrecht` entfernt, 6 → 5 Monate, `dreiWochen` 21 → 20, Fassungsdatum 2016 ± 1. Behebung: je ein Grenzpaar (Ausschluss `ja`/`nein`;
  sechs Monate am letzten `nein` und ersten `ja`; Wahlvorschlag am rechnerischen Tag, am Tag danach, an einem Sonntag, und Wahltag vor dem
  11. 8. 2016).
- **Klasse 4** · W `unterschriftenReichen` · § 28 Abs 1 spricht von Mitgliedern, die „in den jeweiligen Ausschuß zu wählen sind“. Beim
  Dienststellenpersonalvertreter (`k = 1`) gibt es keinen Ausschuss (§ 9 Abs 1); dass zwei Unterschriften auch dort verlangt werden, ist eine
  Lesart und gehört in den Kopf.
- **Klasse 4** · F `frage_stmk_ausschreibung_zu_spaet` · § 26 Abs 3 nennt „Maßnahmen nach dem Epidemiegesetz 1950 oder den COVID-19-Gesetzen“;
  die Antwort sagt nur ‚(COVID-19)‘, ebenso der Kopf unter ‚Nicht modelliert‘.
- **Klasse 4** · PRUEFBLATT Tabelle 1, § 7 · als ‚ohne Wirkung: Befugnisse der Versammlung‘ geführt; § 7 Abs 1 bestimmt aber, wer die
  Dienststellenversammlung bildet (auch gemeinsame und Teil-Versammlungen), also die Zahl `n` in § 9. Am Code ändert das nichts (`n` ist Eingabe).

## Geprüft ohne Befund

- § 9 Staffel samt Grenzen und angefangener Hundertschaft; unter fünf `none` (§ 1 Abs 4, § 5 Abs 6).
- § 26: Stichtag = Wahltag − 49; 6. 6. 2027 → Sonntag 18. 4. 2027; Ausschreibung am Sonntag `offen`, am Montag `nein`; Eingabe zu Abs 3.
- § 28 Abs 1: 21 Tage, doppelte Unterschriftenzahl, Unterschriften von Wahlwerbern zählen.
- § 31 Abs 1 Z 2: n-größte Teilzahl mit Vielfachheit; 600/300/100 bei drei Sitzen ergibt 2/1/0.
- § 23 Abs 2 und 4 als Eingaben; Klemmung am Monatsende `offen`.
- § 54: Die Novellen 2016 und 2020 änderten § 28 Abs 2 bis 4 bzw. § 26 Abs 3 und 4, nicht die gerechneten Sätze; das `offen` davor ist nur vorsichtig.
- Prüfblatt, als ‚ohne Wirkung‘ geführte §§ 19, 20 und 43 nachgelesen: keine Wirkung auf die modellierten Funktionen.
- Judikatur: 5 Treffer im Vwgh (2003/12/0206, 2004/09/0035 zweimal, 95/12/0207 zweimal), Normlisten § 38, § 40 und DGO Graz; keiner zu §§ 9, 23, 26,
  28, 31. Die Angabe des Moduls stimmt.

## Zahl der Funde

Klasse 1: 0 · Klasse 2: 4 · Klasse 3: 1 · Klasse 4: 3

## Erledigung

| Fund | Erledigung |
|---|---|
| Rundung der Wahlzahl (Klasse 2) | Behoben: `mandateW` gibt `none`, wenn exakte, abgerundete und aufgerundete Wahlzahl verschiedene Mandate ergeben; Satz mit 200/50; Kopf und Befund berichtigt. |
| Los bei Gleichstand (Klasse 2) | Behoben: `mandateAlle` gibt den beteiligten Gruppen `none`. |
| § 1 Abs 3 fehlt (Klasse 2) | Behoben: Eingabe `erfasst` in `aktivesWahlrecht`, Kopf, Frage und Prüfblatt; § 1 im Stand. |
| Zählweise der Dienstzeit (Klasse 2) | Behoben: der Tag vor dem rechnerischen Tag ist `offen` (nicht beim Alter); im Kopf genannt. |
| Fehlende Grenzsätze (Klasse 3) | Behoben: Sätze zu Ausschluss, sechs Monaten, Wahlvorschlag und Fassungsgrenzen. |
| Unterschriften beim Dienststellenpersonalvertreter (Klasse 4) | Als Lesart in den Kopf aufgenommen. |
| § 26 Abs 3 nur ‚COVID-19‘ (Klasse 4) | Behoben in Frage und Kopf (Epidemiegesetz 1950 oder COVID-19-Gesetze). |
| Prüfblatt § 7 (Klasse 4) | Berichtigt. |
