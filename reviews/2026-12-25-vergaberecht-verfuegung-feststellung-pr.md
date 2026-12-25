# Review vor dem PR: Landes-Vergaberechtsschutz (K, Sbg, Vbg, Bgld, Stmk), einstweilige Verfügung, Feststellung, Rechtsfolgen, COVID-19

Gegen die RIS-Volltexte (Fassung 23. 12. 2026). Keine Rechtsauskunft. Klasse 1 = falsches Ergebnis, 2 = irreführende Aussage oder still
entschiedene Lesart, 3 = fehlender oder überzogener Punkt, 4 = Unschärfe.

## Befunde

1. **Klasse 1, `LandesVergabe/Verfuegung.lean`, `innerhalbWerktage` (Vorarlberg, § 21 Abs 1).** Fällt der zehnte Werktag auf den
   Karfreitag oder den 24. Dezember, fehlt die Verschiebung nach § 33 Abs 2 AVG (über § 24a anwendbar).
   `entscheidungGewahrt .vorarlberg ⟨2026,1,5⟩ ⟨2026,3,20⟩ ⟨2026,4,7⟩ false` gibt `some .nein` (nachgerechnet): Der zehnte Werktag ist der
   3. April (Karfreitag), der 6. ist Ostermontag, die Absendung am 7. ist nach § 33 Abs 2 rechtzeitig. Vorschlag: Liegt das Ende auf einem
   der beiden Tage, bis zum nächsten Werktag mindestens `.offen`; ein Beispiel dazu.
2. **Klasse 1, `LandesVergabe/Rechtsfolgen.lean`, `geldbusseUnterHoechstgrenze`, `.vorarlberg` mit `oberschwelle = false`.** Gibt für
   100 000 Euro bei 1 Mio. Euro Auftragssumme `some .ja`, obwohl § 16 im Unterschwellenbereich keine Geldbuße vorsieht und
   `geldbusseVorarlberg` dort `none` gibt. Vorschlag: auch hier `none` (oder dieselbe Antwort wie `geldbusseVorarlberg`), Grenzfall als Satz.
3. **Klasse 2, `vertragsfolgeVorarlberg`, `VertragsfallVbg`.** Die Unwirksamerklärung setzt nach § 4 Abs 4 einen Antrag im
   Feststellungsantrag voraus (§ 8 Abs 3: nach sechs Monaten nicht mehr möglich). Die Struktur hat dafür weder Feld noch Annahme; ohne
   Antrag kommt `.nichtig` heraus. `widerrufUnwirksamVorarlberg` verlangt für dieselbe Konstruktion `beantragt`. Vorschlag: Feld
   `unwirksamkeitBeantragt`; ohne Antrag nicht `.nichtig` (mindestens `.offen`, weil § 14 Abs 1 selbst vom Antrag nichts sagt), und im Kopf
   nennen.
4. **Klasse 2, `verfuegungWirkt`, Kopf „Nicht modelliert“.** Die Verfügung tritt außer Kraft, wenn bis zum Fristende kein
   Nachprüfungsantrag gestellt oder er danach zurückgezogen wird (K § 22 Abs 4, S § 20 Abs 4, Bgld § 8 Abs 4, Stmk § 12 Abs 4, Vbg § 20
   Abs 2). Die Funktion sagt ohne Eingabe und ohne Annahme im Docstring `.ja`; der Kopf sagt, das Modell rechne „nur, ob die Verfügung noch
   wirkt“, lässt also gerade einen Endgrund weg. Vorschlag: Parameter (Nachprüfungsantrag fristgerecht gestellt und aufrecht) oder die
   Annahme ausdrücklich in Docstring und Kopf.
5. **Klasse 3, `antragsfristEndeNachVerfahrenshilfe`.** Abgewiesene Verfahrenshilfe fehlt. K § 13, S § 9 und Vbg § 4a verweisen auf § 8a
   VwGVG „sinngemäß mit folgenden Abweichungen“; nach § 8a Abs 7 Satz 2 beginnt die Frist bei Abweisung eines rechtzeitigen Antrags mit der
   Zustellung des abweisenden Beschlusses. Docstring und „Nicht modelliert“ nennen nur die Bestellung. Vorschlag: im Docstring sagen, dass
   `zustellung` in K, Sbg, Vbg auch die Zustellung der Abweisung ist (für Bgld und Stmk offen), oder unter „Nicht modelliert“ aufnehmen.
6. **Klasse 3, `LandesVergabe/Feststellung.lean`, „Nicht modelliert“.** (a) „Ob dem Antragsteller ein Schaden droht … (Eingaben)“: Für
   den Schaden (und das Interesse am Vertrag) gibt es keine Eingabe; `antragZulaessig` gibt `.ja`, ohne beides zu prüfen. Vorschlag: als
   vorausgesetzt nennen, auch im Docstring von `antragZulaessig`. (b) „die Fälle der §§ 23 Abs 3, 26 Abs 3 K-VergRG (unrichtig angegebene
   Kontrollbehörde)“: K § 23 Abs 3 betrifft die gelindeste Maßnahme. Gemeint sind K § 26 Abs 3, S § 24 Abs 3 (dazu Bgld § 14 Abs 2,
   Stmk § 18 Abs 8).
7. **Klasse 3, `LandesVergabe/Verfuegung.lean`.** Die Nichtigkeit bzw. Unwirksamkeit eines Zuschlags, Abschlusses oder Widerrufs gegen
   eine **erlassene** Verfügung (K § 23 Abs 2, S § 21 Abs 2, Bgld § 11 Abs 2, Stmk § 16 Abs 5; Vorarlberg nennt keine) ist weder modelliert
   noch unter „Nicht modelliert“ genannt, obwohl der Salzburger Befund darauf verweist. Vorschlag: kleine Funktion oder Zeile im Kopf.
8. **Klasse 3, `Fragen/LandesVergaberechtsschutz.lean`, `frage_vbg_geldbusse_offen`.** Gefragt ist, ob das Gesetz im
   Unterschwellenbereich eine Geldbuße anordnet. Die Antwort „Offen“ widerspricht ihrem eigenen zweiten Satz (es ordnet keine an).
   Vorschlag: Frage so stellen, dass „Offen“ passt („Ist damit gesagt, dass dort nie eine verhängt werden darf?“), oder „Nein, das Gesetz
   ordnet dort keine an“ mit passendem Satz.
9. **Klasse 3, `CORRECTIONS.md`.** Die Fristfunktionen der fünf veröffentlichten `Nachpruefung`-Module gaben für März und April 2020 ein
   Datum und geben jetzt `none`. Das ist eine Korrektur an veröffentlichten Modellen; eine Zeile fehlt (AGENTS.md, Korrekturenliste).
10. **Klasse 4, `Feststellung.lean`, Befunde.** Überschrift „Weiterführung nach einem Jahr Kenntnis“; Text und Satz haben Kenntnis neun
    Monate nach dem Zuschlag. Vorschlag: „Kenntnis erst neun Monate nach dem Zuschlag“.
11. **Klasse 4, `Feststellung.lean`, „Geltungsbeginn“.** K § 33 Abs 2 und S § 30 Abs 2 knüpfen nur für am Landesverwaltungsgericht
    anhängige Verfahren und für schon beendete Vergabeverfahren an die Einleitung an, nicht allgemein „auch für Feststellungsverfahren“.
    Vorschlag: so einschränken (das `none` selbst ist vorsichtig und bleibt).
12. **Klasse 4, `frage_covid_frist_offen`.** „das Modell rechnet dafür kein Datum“ ist keine Alltagssprache. Vorschlag: „ein genaues
    Datum lässt sich hier nicht angeben“.
13. **Klasse 4, `vergaberecht_ohne_zugang_keine_sperre`.** Der Docstring sagt „Ohne Antrag auf eine der vier Untersagungen oder ohne
    Zugang“; bewiesen ist nur der Fall ohne Zugang (`begehrt = []` nur als ein Beispiel für Kärnten). Vorschlag: Docstring kürzen oder
    zweiten Satz ergänzen.
14. **Klasse 4, Tage vor 2000.** `entscheidungGewahrt` (ohne Vorarlberg) und `entscheidungInnerhalb` nehmen als Absendungs- bzw.
    Entscheidungstag den 31. 12. 1999 an und geben `some .ja`; Vorarlberg gibt `some .offen` statt `none`. Vorschlag: dieselbe Schranke wie
    bei den Antragstagen.
15. **Klasse 4, `ausschreibungEnde` bzw. Ausschreibungsfrist der `Nachpruefung`-Module, COVID-19.** Das Fenster ist die Angebotsfrist, die
    Antragsfrist kann aber länger sein. Bekanntmachung 13. 3. 2020, Angebotsfrist bis 16. 3.: nicht „betroffen“, das Zehntageende liegt am
    23. 3. (nach dem Code, nicht ausgeführt). Praktisch selten. Vorschlag: als Länge mindestens die Frist des Abs 1 (15 Tage) nehmen.

## Geprüft und in Ordnung

Eigene Antworten vor dem Lesen der Modelle: 12. 3./17. 3. 2026 (10/15 Tage), 13. 4. (sechs Wochen), 1. 4. (30 Tage), 2. 9. (sechs Monate),
Weiterführung nach neun Monaten nur ohne Höchstrahmen; Länderunterschiede bei aufschiebender Wirkung (Sbg Rahmenvereinbarung, Vbg nur das
Beantragte), Absehen (Abs 5 in K und Sbg, Sbg Abs 6 ohne Überwiegen), Geldbuße (Stmk ohne Verspätungs- und Teilaufhebungssatz, Vbg nur
Oberschwelle und 10 %, Basis je Land), Widerruf, §§ 14, 15, 18 Vbg, Mutwillensstrafen. Alles Übrige wie im Modell.

Die nach dem ersten Review geänderten Stellen: Die elf Erledigungen stehen im Code. Die Gesetzesnummern in den Köpfen passen zu den
Ländern. Die Schranke für Tage vor 2000 hat die Lücken aus Befund 14. § 5 COVID-19 Begleitgesetz Vergabe (`NOR40222491`) stimmt mit
`folgeBeiNotvergabe` überein.

Erneut gelesen (im Prüfblatt ohne Wirkung): StVergRG §§ 24, 25, 29, 30; Vbg § 3; Bgld §§ 1, 2. Keine fehlende Rechtsfolge für das Paket.
Judikatur-Abfrage wiederholt („LVergRG Stmk 2012 §22“, VwGH): vier Treffer, X02 und X04 wie zitiert.

## Nicht geprüft

Kein Gesamtbau, keine Gate-Skripte, keine Entscheidungsvolltexte. Befunde 1, 2, 3, 4 und 14 mit `#eval` nachvollzogen, die übrigen an Text
und Code.

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| 1 | entscheidungGewahrt (Vorarlberg): endet der zehnte Werktag an Karfreitag, 24. Dezember oder Samstag, ist die Frist bis zum verschobenen Tag offen; Beispiel. |
| 2 | geldbusseUnterHoechstgrenze gibt in Vorarlberg im Unterschwellenbereich none; Beispiel. |
| 3 | VertragsfallVbg hat das Feld unwirksamkeitBeantragt; ohne Antrag offen statt nichtig; im Kopf und im Satz genannt. |
| 4 | verfuegungWirkt hat die Eingabe npEntfallen; Beispiele für ja und offen. |
| 5 | Docstring: die Abweisung der Verfahrenshilfe ist nicht modelliert; auch unter ‚Nicht modelliert‘. |
| 6 | Schaden und Interesse als vorausgesetzt genannt; Paragraphen zur Kontrollbehörde berichtigt. |
| 7 | Nichtigkeit bei Verstoß gegen eine erlassene Verfügung unter ‚Nicht modelliert‘. |
| 8 | Antwort jetzt ‚Nein‘, Satz heißt frage_vbg_geldbusse_nein. |
| 9 | Zeile in CORRECTIONS.md. |
| 10 | Überschrift berichtigt. |
| 11 | Geltungsbeginn für Kärnten und Salzburg eingeschränkt. |
| 12 | Antwort in Alltagssprache. |
| 13 | Docstring gekürzt auf den bewiesenen Fall ohne Zugang. |
| 14 | entscheidungGewahrt und entscheidungInnerhalb geben für Tage vor 2000 none; Beispiel. |
| 15 | COVID-Fenster der Ausschreibungsfrist in allen fünf Modulen mindestens 15 Tage. |

## Schlussprüfung

Beim Vergleich mit § 29 K-VergRG 2018 (`LKT40012411`) und § 27 S.VKG 2018 (`LSB40021367`) fiel ein weiterer Fehler auf:
`widerrufUnwirksam` sagte für einen rechtswidrigen Widerruf im Oberschwellenbereich immer „nein“. In Konzessionsvergabeverfahren nennen
beide Bestimmungen keine Beschränkung auf den Unterschwellenbereich. Behoben: Eingabe `konzession`; für die fehlende Mitteilung (Z 3), die
der Text bei Konzessionen nicht eigens nennt, ist das Ergebnis `offen`. Satz: `vergaberecht_widerruf_konzession`.
