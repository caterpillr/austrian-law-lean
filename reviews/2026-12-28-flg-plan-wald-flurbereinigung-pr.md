# Unabhängiges Review: Zusammenlegungsplan, Wald und Flurbereinigung, Kärnten und Burgenland, 28. 12. 2026

Geprüft: `Flurverfassung/Plan.lean`, `KtnFLG/Plan.lean`, `KtnFLG/Flurbereinigung.lean`, `BgldFLG/Plan.lean`, `BgldFLG/Flurbereinigung.lean`,
`Fragen/FlurbereinigungPlan.lean`, der Eintrag in `site/befunde.md`. Zuerst eigene Antworten aus den gespeicherten RIS-Texten, Fragen und
Signaturen, dann die Modelle, danach das frühere Review und das Prüfblatt. Ohne neue RIS-Abfragen und ohne Lean-Lauf; die Ergebnisse
folgen aus den Definitionen. Keine Rechtsauskunft.

## Ergebnis

Kein Fund der Klasse 1. Zwei Funde der Klasse 2, sieben der Klasse 3, sechs der Klasse 4.

Bestätigt:

* Die Antworten der neun Fragen stimmen im Ergebnis (Vorbehalte in Fund 1 und 3).
* Die Grenztage 22. 10. 1970, 8. 8. 1979, 8. 9. 1979 (§ 23 Abs 1 Satz 4, § 27a, § 33 Abs 2) und 27. 9. 2003 (§ 23 Abs 2) passen zu den
  gezeigten Fassungen. Genau die Hälfte des Wirtschaftswaldes braucht keine Zustimmung; der Tag der Übernahme selbst ist offen.
* Die behaupteten Unterschiede der Länder (Größe beim Wertabschlag, Antrag beim Nachteilsausgleich, Forstschutz, Nachweis im Grundbuch,
  Ursache der Bodenwertänderung, Kataster beim Abschluss) stehen so in beiden Texten.
* Die Trefferzahlen der VwGH-Abfragen stimmen mit den gespeicherten Listen überein. Geschäftszahlen, Daten, ECLI und wörtliche Zitate
  stimmen mit den gespeicherten Rechtssätzen überein (Ausnahme der Wiedergabe: Fund 12).

## Klasse 1: falsches Ergebnis

Kein Fund.

## Klasse 2: fehlende Voraussetzung, zu fest

1. **`KtnFLG.Flurbereinigung.flurbereinigung` und `frage_ktn_zwischenloesung`: die Ziele des § 1 fehlen.** § 44 Abs 1 K-FLG: „An Stelle
   eines Zusammenlegungsverfahrens kann ein Flurbereinigungsverfahren durchgeführt werden, wenn dadurch …“. VwGH 2006/07/0063,
   27. 11. 2008 (derselbe Stammrechtssatz wie das im Modul angeführte 2009/07/0062): »Dies bedeutet, dass bei den im § 44 Krnt FlVfLG 1979
   genannten Voraussetzungen für ein Flurbereinigungsverfahren stets auch die im § 1 legcit verankerten Ziele mit zu berücksichtigen
   sind.« Die Funktion gibt für eine bloße Zwischenlösung `ja`, die Antwort sagt „genügt“. Dazu kommt VwGH 2010/07/0165 (Mangel in der
   Agrarstruktur): Das Modul nennt ihn unter „Rechtsprechung“ als nicht abgebildet, unter „Nicht modelliert“ steht nichts.
   Vorschlag: eine Eingabe `zieleBeruecksichtigt : Wertung` (bei `nein` kein `ja`) oder beides unter „Nicht modelliert“ und im Docstring
   nennen und die Antwort auf „kommt in Betracht; die Ziele des § 1 sind mit zu berücksichtigen“ ändern.
2. **`KtnFLG.Flurbereinigung.ausnahmeBewilligbar` und `BgldFLG.Flurbereinigung.ausnahmeBewilligbar`: `ja` aus einer nur notwendigen
   Bedingung.** § 41 Satz 2 K-FLG: „dürfen nur aus wichtigen Gründen, insbesondere aus Gründen des Forstschutzes, bewilligt werden“;
   § 38 Satz 2 Bgld. FLG: „können nur aus wichtigen Gründen des Forstschutzes bewilligt werden“. Liegt der Grund nicht vor, ist `nein`
   richtig. Liegt er vor, sagt der Satz nicht, dass zu bewilligen ist; nach der Regel des Projekts zu „nur … wenn“ wäre das offen. Docstring
   und Satz `ausnahme_aus_anderem_grund` sagen „genügt“.
   Vorschlag: bei vorliegendem Grund `offen`; oder `ja` im Docstring ausdrücklich als „die Bewilligung ist nicht durch diesen Satz
   ausgeschlossen“ festlegen und „genügt“ durch „kommt in Betracht“ ersetzen.

## Klasse 3: kleiner

3. **`frage_ktn_tausch` sagt mehr als der Satz.** Belegt ist, dass die Behörde nach § 46 Abs 3 Satz 2 K-FLG die fehlende Einwilligung
   ersetzt. Die Frage „Scheitert der Tausch im Grundbuch?“ mit „Nein“ behauptet, dass er durchgeht. Für einen Flurbereinigungsvertrag
   ordnet Satz 1 keine Veranlassung von Amts wegen an.
   Vorschlag: „Scheitert er an der fehlenden Zustimmung der Bank?“
4. **`grundbuchHandlung`, `grundbuchVeranlassen`: der Feststellungsbescheid ist keine Eingabe und keine genannte Annahme.** `veranlassen`
   bzw. `some true` entsteht für jedes Übereinkommen, auch wenn die Behörde nie nach § 46 Abs 1 K-FLG bzw. § 45 Abs 1 Bgld. FLG
   festgestellt hat, dass es erforderlich ist. Der Satz über das Grundbuch nennt den Bescheid nicht; dass er vorausgesetzt ist, ist eine
   Lesart.
   Vorschlag: unter „Lesarten“ nennen oder `erforderlichFestgestellt` als Eingabe führen.
5. **`Flurverfassung.Plan.zustimmung_grenze` ist enger als sein Docstring.** „Für jede alte Fläche … jeder Quadratmeter darüber hinaus
   braucht sie“: Der Satz gilt nur für gerade Flächen `2 * k` und vier Werte von `neu`.
   Vorschlag: `zustimmungNoetig alt neu = some true ↔ 0 < alt ∧ (2 * neu < alt ∨ 3 * alt < 2 * neu)` beweisen oder den Docstring auf
   „für jede gerade Fläche, an den vier Grenzpunkten“ kürzen.
6. **`KtnFLG.Plan.vorlaeufige_zaehlt` ist enger als sein Docstring.** Behauptet wird „Eine Änderung nach der vorläufigen Übernahme ist in
   Geld auszugleichen, auch wenn sie vor der endgültigen liegt“; bewiesen sind drei feste Tage.
   Vorschlag: für alle `a`, `v`, `s` mit `v` vor `a` beweisen.
7. **`BgldFLG.Plan.bodenwertaenderung`, Fassung bis 7. 9. 1979.** § 23 Abs 1 nannte nur Änderungen „infolge gemeinsamer Maßnahmen und
   Anlagen“, die Weinbaufluren nicht. Mit `ursacheVerfahren = true` wegen geänderter Weinbaufluren und einem Stichtag 1975 kommt ein
   Ergebnis; der Docstring überlässt das dem Aufrufer.
   Vorschlag: zwei Eingaben (Anlagen und Maßnahmen; Weinbaufluren) und die zweite erst ab 8. 9. 1979 zählen.
8. **`BgldFLG.Flurbereinigung.rebersatz` und `ausserhalbEinbeziehbar`: zwei Lesarten sind nicht genannt.** § 35 Abs 1 Satz 2 und 3:
   „soweit dies tunlich und mit den Zielen des Verfahrens vereinbar ist, ansonsten durch Geldausgleichung“: Der Ersatz kann sich teilen,
   der Ergebnistyp kennt nur Reben oder Geld. § 33 Abs 2: „zweckmäßigen Flureinteilung und zur Herstellung gemeinsamer Anlagen“ wird als
   „oder“ geführt.
   Vorschlag: beides unter „Lesarten“; bei `rebersatz` im Docstring „je Teil, für den die Frage gestellt wird“.
9. **§ 46 Abs 1 Satz 2 K-FLG und § 45 Abs 1 Satz 2 Bgld. FLG fehlen.** „In einem solchen Falle kann von der Erlassung der im
   Flurbereinigungsverfahren sonst vorgesehenen Bescheide Abstand genommen werden.“ Weder modelliert noch unter „Nicht modelliert“.
   Vorschlag: dort nennen.

## Klasse 4: Text

10. **`BgldFLG/Flurbereinigung.lean`, „Geltungsbeginn“:** „die hier modellierten Regeln standen auch damals (dort Z 6 und Z 7)“. Aus § 44
    ist nichts mehr modelliert, und in der Fassung bis 7. 9. 1979 stehen die entsprechenden Ziffern als Z 7 und Z 8.
    Vorschlag: den Halbsatz streichen.
11. **Modultabellen und „Fassung“ nennen nicht Modelliertes als Inhalt.** „43 bis 45 Bgld. FLG“ (§ 44 steht ganz unter „Nicht
    modelliert“, ebenso § 37 und § 40), „§§ 38 bis 46 K-FLG“ (§ 38 und § 45 ganz nicht modelliert).
    Vorschlag: die Tabellenzeilen auf §§ 33, 35, 38, 41, 42 Abs 2, 43, 45 bzw. §§ 39, 41 bis 44, 46 beschränken und neu erzeugen.
12. **`BgldFLG/Plan.lean`, „Rechtsprechung“, VwGH 94/07/0145:** Der Rechtssatz verlangt darzulegen, ob und bei welchen Altgrundstücken die
    Ungünstigkeit der Form in den Auswirkungen auf die Bewirtschaftung der neuen so entspricht, dass ein Abschlag ausscheidet. Die
    Wiedergabe lässt den Vergleich mit den Altgrundstücken weg.
    Vorschlag: „Ob eine vergleichbar ungünstige Form eines Altgrundstücks (gemessen an der Bewirtschaftung) dem Abschlag entgegensteht,
    ist bei entsprechendem Vorbringen im Bescheid näher darzulegen.“
13. **`BgldFLG/Flurbereinigung.lean`, VwGH 92/07/0143:** Die zweite Zeile beginnt mit „ ; die Regeln dieses Moduls …“ (Rest einer
    Streichung). Vorschlag: Zeilen zusammenziehen.
14. **`KtnFLG/Plan.lean`, „Nicht modelliert“:** „§ 31 Abs 2 bis 4 und § 32: § 32 in `KtnFLG.Abfindung`“ lässt offen, wo § 31 Abs 2 bis 4
    steht (nirgends). Vorschlag: „§ 31 Abs 2 bis 4: nicht modelliert; § 32: `KtnFLG.Abfindung`.“ In `BgldFLG/Plan.lean` fehlt dort auch
    § 27a Abs 1 Satz 2 (übliche Ausstattung eines vergleichbaren Betriebs).
15. **`Flurverfassung.Plan.waldaenderungZulaessig`:** „mit Zustimmung immer“; ohne alten Wirtschaftswald kommt auch mit Zustimmung `none`.
    Vorschlag: „bei vorhandenem Wirtschaftswald mit Zustimmung immer“.

## Prüfblatt, drei Zeilen „ohne Wirkung“ nachgelesen

* K § 102: bestätigt (die Abfindungswünsche „begründen aber keinen Rechtsanspruch“).
* K Art II LGBl 10/2003 und 10/2007: bestätigt (§§ 20a, 20b).
* K Art II LGBl 60/2013 und Art CXV LGBl 85/2013: bestätigt (Satzungen der Agrargemeinschaften; Inkrafttreten 1. 1. 2014).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Eingabe `zieleBeruecksichtigt`; Mangel in der Agrarstruktur unter ‚Nicht modelliert‘; Antwort abgeschwächt. |
| 2 | Beide `ausnahmeBewilligbar`: bei vorliegendem Grund `offen`. |
| 3 | Frage enger gefasst. |
| 4 | Feststellungsbescheid als Lesart genannt. |
| 5, 6 | Docstrings auf das Bewiesene gekürzt. |
| 7 | Zwei Eingaben; Weinbaufluren zählen erst seit 8. September 1979, mit Beispielen an den Grenztagen. |
| 8 | Zwei Lesarten genannt. |
| 9 bis 15 | Text, ‚Nicht modelliert‘ und Modultabellen berichtigt. |
