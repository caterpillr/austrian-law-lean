# Review: Zusammenlegung, Waldzusammenlegung und Flurbereinigung, Kärnten und Burgenland, 28. 12. 2026

Geprüft: `Flurverfassung/Plan.lean`, `KtnFLG/Plan.lean`, `KtnFLG/Flurbereinigung.lean`, `BgldFLG/Plan.lean`, `BgldFLG/Flurbereinigung.lean`,
`Fragen/FlurbereinigungPlan.lean`. Zuerst wurden Gesetzestexte, Fragen und Signaturen für sich gelesen, dann die Modelle. Nicht mit Lean
nachgerechnet; die Ergebnisse folgen aus den Definitionen. Die Rechtsprechung zu § 23 Bgld. FLG und § 27 K-FLG ist noch in Arbeit (Platzhalter
in `BgldFLG/Plan.lean`) und nicht bewertet. Kein Mensch hat die rechtliche Richtigkeit geprüft.

Eigene Antworten vor dem Blick ins Modell: Alle neun Antworten in den Fragen stimmen damit im Ergebnis überein (Ja, Nein, Ja, Nein, Ja, Nein,
Nein, Nein, Ja). Die Grenztage 8. 9. 1979 und 27. 9. 2003 (§ 23 Bgld.), 8. 9. 1979 (§ 33 Abs 2), 8. 8. 1979 und 22. 10. 1970 passen zu den
gezeigten Fassungen, mit den Vorbehalten in Fund 5 und 9.

## Klasse 1: falsches Ergebnis

1. **`KtnFLG.Plan.wiederzuweisen` lässt den besonderen Wert weg.** § 26 Abs 1 gilt nur für „Grundflächen im Sinne des § 16 Abs. 6“, soweit sie
   land- und forstwirtschaftlich und keine Hofstellen sind. Die Funktion hat nur `landOderForst`, `hofstelle`, `vereinbar`. Gegenbeispiel: ein
   gewöhnlicher Acker, der unter keine lit. des § 16 Abs 6 fällt: `wiederzuweisen ⟨2026,12,28⟩ true false .ja = some .ja`, also wieder
   zuzuweisen. Richtig: § 26 Abs 1 sagt dazu nichts (`none`). Der Docstring nennt die Voraussetzung, der Code nicht.
   Vorschlag: Eingabe `besondererWert` (§ 16 Abs 6), sonst `none`; Beispiel und `hofstelle_nicht_erfasst` anpassen.
2. **`KtnFLG.Plan.wiederzuweisenZweitwohnsitz` lässt § 2 Abs 3 weg.** § 26 Abs 2 gilt nur für „Grundstücke und Grundstücksteile im Sinne des
   § 2 Abs. 3“ (nicht land- und forstwirtschaftliche Grundstücke und Hofstellen), „wenn sie der Zusammenlegung unterzogen werden“. Die Eingabe
   `einbezogen` ist etwas anderes: Einbezogen ist jedes Grundstück im Gebiet (§ 2 Abs 2), unterzogen werden diese Grundstücke nur mit
   Zustimmung (§ 2 Abs 3). Gegenbeispiel: ein einbezogener Acker ergibt `some vereinbar`; ein einbezogener, aber nicht unterzogener Hausgarten
   ebenso. Der Name ‚Zweitwohnsitz‘ kommt weder in § 26 noch in § 2 Abs 3 vor.
   Vorschlag: Eingaben `gehoertZuParagraph2Abs3` und `unterzogen`; umbenennen (etwa `wiederzuweisenParagraph2Abs3`).

## Klasse 2: zu fest

3. **`BgldFLG.Plan.bodenwertaenderung` und `geldfluss`: Ursache der Änderung fehlt.** § 23 Abs 1 erfasst nur Änderungen, „die durch gemeinsame
   Anlagen und Maßnahmen oder durch Änderungen der Weinbaufluren im Zuge eines Zusammenlegungsverfahrens“ bewirkt werden (1970: infolge
   gemeinsamer Maßnahmen und Anlagen). Die Funktionen nehmen jede Änderung. Gegenbeispiel: Wertsteigerung durch eine Umwidmung nach der
   Übernahme ergibt `some .inGeld` und `some .anGemeinschaft`; § 23 erfasst sie nicht (dafür gibt es den Wertausgleich der Gemeinde nach
   § 26 Abs 5). Kärnten hat die Einschränkung nicht. ‚Nicht modelliert‘ erwähnt die Ursache, aber mit falschem Satz (Fund 11).
   Vorschlag: Eingabe `ursacheAnlagenOderWeinbau`, sonst `none`; den Unterschied zu Kärnten als Befund.
4. **`KtnFLG.Flurbereinigung.grundbuchHandlung` und `BgldFLG.Flurbereinigung.grundbuchVeranlassen` unterscheiden Vertrag und Übereinkommen
   nicht.** Die Veranlassung von Amts wegen steht für „Flurbereinigungsübereinkommen“ (Niederschrift der Behörde), nicht für
   Flurbereinigungsverträge. Für einen Vertrag ohne Tausch mit nachgewiesener Einwilligung gibt Kärnten `.veranlassen`, das Burgenland immer
   `some true`; § 46 Abs 3 Satz 1 K-FLG bzw. § 45 Abs 2 Satz 2 Bgld. FLG ordnen das für Verträge nicht an.
   Vorschlag: `Einigung` als Eingabe (Vertrag ohne Tausch: nicht geregelt) oder die Annahme ‚Übereinkommen‘ in Name und Docstring.
5. **§ 27a Bgld. FLG: Geltungsbeginn nicht belegt.** `nachteilsausgleich` und `aufwandersatz` antworten ab 22. 10. 1970. Zu § 27a gibt es
   weder Dokumentnummer noch Einzelseite (Dateikopf: ‚nur über die Gesamtfassung gelesen‘), der Abschnitt ‚Geltungsbeginn‘ nennt ihn nicht, und
   die Nummer mit ‚a‘ spricht für eine spätere Einfügung. Vorschlag: Einzeldokument holen und den Beginn setzen; bis dahin für alte Stichtage
   `offen` oder die Lücke unter ‚Geltungsbeginn‘ nennen.
6. **`frage_ktn_tausch`: Voraussetzung fehlt in Frage und Antwort.** Die Ersetzung setzt ein Flurbereinigungsverfahren voraus, dem der Vertrag
   nach § 46 Abs 1 zugrunde liegt (Feststellung der Erforderlichkeit mit Bescheid). Ein beliebiger Tauschvertrag der Nachbarinnen genügt nicht.
   Vorschlag: in die Frage ‚den die Agrarbehörde mit Bescheid für die Flurbereinigung erforderlich erklärt hat‘.
7. **`KtnFLG.Plan.abloeseAuszahlbar`.** § 33 Abs 6 Satz 2: „nur mit Zustimmung“ an „den berechtigten Grundeigentümern“. Die Zustimmung ist
   notwendig; `some true` sagt ‚auszahlbar‘ ohne Berechtigung des Empfängers. Die Funktion ist außerdem die Identität. Vorschlag: Eingabe
   `berechtigt`, oder `some true` nicht als Ergebnis (offen).
8. **`BgldFLG.Plan.wertabschlag`, nur Größe.** `formBesondersUnguenstig := .nein` ergibt `.nein`, und `groesse_nur_in_kaernten` liest das als
   ‚kein Abschlag wegen der Größe‘. § 23 Abs 2 schweigt zur Größe; das `.nein` sagt nur ‚kein Abschlag nach § 23 Abs 2 wegen der Form‘.
   Vorschlag: so in den Docstring schreiben.

## Klasse 3: fehlende Prüfung oder Vollständigkeit

9. **Konstanten und ungelesene Parameter** (AGENTS 3.2, ‚Scheinparameter‘): `grundbuchVeranlassen` liest `_einwilligungNachgewiesen` nicht,
   `ausnahmeBewilligbar` (Bgld.) liest `_andererWichtigerGrund` nicht. Ein Satz `f … w₁ = f … w₂` fehlt für beide (`nur_forstschutz` deckt nur
   `forstschutz = .nein`, `grundbuch_ohne_nachweis` nur `false`). `landesgesetzlicheGenehmigungNoetig` (beide), `organe`,
   `gesonderteErlassungPflicht`, `gesonderteErlassungEntfallbar`, `ausschussWird` sind Konstanten hinter einer Datumsprüfung;
   `waldabschnittGilt`, `waldzusammenlegungGebiet`, `nichtigkeitsbedroht`, `planErlassenReihenfolge` sind Durchreichungen. Als ausgewiesen
   kennzeichnen oder streichen.
10. **Nicht ausgewiesene Auslassungen:** § 29 Abs 3 K-FLG und § 25 Abs 3 Bgld. FLG (Behelfe), § 30 Abs 2 Satz 2 K-FLG und § 27a Abs 2 Satz 2
    Bgld. FLG (Vergütung der Werterhöhung durch den neuen Übernehmer, eine eigene Rechtsfolge), § 33 Abs 1 Bgld. FLG, § 45 Z 1, 2 und 5 K-FLG
    sowie § 44 Z 1 bis 4 und 7 Bgld. FLG. Außerdem hat keines der Module einen Rechtsprechungssatz mit ECLI; die Entscheidungen stehen nur mit
    Geschäftszahl im Kopf.

## Klasse 4: Text

11. **Satzzählung § 23 Abs 1 Bgld. FLG falsch** (`BgldFLG/Plan.lean`, Zitate, Docstrings, ‚Nicht modelliert‘; `Flurverfassung/Plan.lean`,
    `nachbewertung`). „Soweit sie vor der Übernahme …“ ist Satz 3, nicht Satz 2; „Geldausgleiche bei …“ ist Satz 4, nicht Satz 3; die Ursache
    steht in Satz 2, nicht Satz 1.
12. **`tools/zitate.py` findet drei Zitate nicht:** `KtnFLG/Plan.lean`, ‚Lesarten‘: „ab dem Tag des Eintritts der Rechtskraft“ sind eigene Wörter
    und gehören in ‚…‘. `BgldFLG/Plan.lean` (§ 27a) und `BgldFLG/Flurbereinigung.lean` (§ 40 Abs 2): Der Wortlaut stimmt mit der Gesamtfassung
    überein, aber die Paragraphen fehlen in der Zeile ‚Fassung‘ bzw. im Zwischenspeicher.
13. **`BgldFLG/Plan.lean`, § 23 Abs 2, 1979 bis 2003:** `offen` ist vorsichtig. Die Anmerkung der geltenden Fassung nennt für die Novellen
    55/1979 und 61/2003 nur Abs 1; das spricht dafür, dass Abs 2 durchgehend galt. Diesen Hinweis in ‚Geltungsbeginn‘ aufnehmen oder die
    Kundmachung LGBl. 55/1979 lesen.
14. **`BgldFLG/Flurbereinigung.lean`, ‚Rechtsprechung‘:** ‚(Grunderwerbsteuer)‘ zu VwGH 92/07/0143 steht nicht im gespeicherten Rechtssatz (er
    nennt §§ 825, 841, 843 ABGB). Streichen oder am Entscheidungstext belegen.
15. **`KtnFLG/Plan.lean`, ‚Rechtsprechung‘:** VwGH 2011/07/0226 erwähnt die Nachbewertung nur als Ausnahme von der Bindung an rechtskräftige
    Bewertungen. ‚Das trägt `bodenwertaenderung`‘ sagt mehr; die Rechnung (vor oder nach der Übernahme) steht nicht darin.
16. **`flurbereinigungMoeglich`, `flurbereinigung`:** ‚an Stelle der Zusammenlegung‘ steht nur in Abs 1; Abs 2 („kann weiters durchgeführt
    werden“) sagt das nicht. Im Docstring trennen.
17. **Befund ‚Grundbuch ohne Nachweis‘:** ‚nach dem Wortlaut des FLG‘ ergänzen; die Aussage folgt aus dem Schweigen des § 45 Abs 2 und sagt
    nichts über das Grundbuchsrecht. Für Kärnten gilt das Nachweiserfordernis beim Tausch nicht ausnahmslos (Ersetzung durch Bescheid).
18. **`frage_ktn_kleines_grundstueck`:** Die Frage sagt ‚sehr klein‘, das Gesetz und die Eingabe verlangen eine besonders ungünstige Größe.
    In der Frage das Wort des Gesetzes verwenden.

## Prüfblatt, drei Zeilen ‚ohne Wirkung‘ nachgeprüft

* K § 102 (Abfindungswünsche begründen keinen Rechtsanspruch): bestätigt.
* K Art II LGBl 10/2003 und 10/2007 (betreffen §§ 20a, 20b): bestätigt.
* Bgld. Übergangs- und Inkrafttretensbestimmungen (§§ 108, 109; LGBl 79/2013, 25/2020, 83/2020): bestätigt; von den hier modellierten Stellen
  berührt nur der Entfall des § 30 Abs 2 den Abschnitt, Abs 3 ist in beiden Fassungen gleich.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | behoben: Eingabe `flaeche16Abs6` in `KtnFLG.Plan.wiederzuweisen`, Satz `ohne_besonderen_wert` |
| 2 | behoben: `KtnFLG.Plan.wiederzuweisenAbs2` mit Eingaben für § 2 Abs 3 und das Unterziehen |
| 3 | behoben: Eingabe `ursacheVerfahren` in `BgldFLG.Plan.bodenwertaenderung` und `geldfluss`, Befund |
| 4 | behoben: `Einigung` als Eingabe in `grundbuchHandlung` und `grundbuchVeranlassen` |
| 5 | behoben: Einzelseite gelesen (`LBG12001427`, gültig ab 8. September 1979); die Funktionen zu § 27a antworten davor `offen` |
| 6 | behoben: Frage nennt den Feststellungsbescheid |
| 7 | behoben: Funktion gestrichen, Abs 6 unter „Nicht modelliert“ |
| 8 | behoben: Docstring; der Vergleichssatz über die Größe ist gestrichen |
| 9 | behoben: Konstanten und Durchreichungen gestrichen und unter „Nicht modelliert“ genannt; `andere_gruende_unerheblich`, `nachweis_unerheblich` |
| 10 | behoben: Werterhöhung modelliert (`werterhoehungZuVergueten`), übrige Auslassungen genannt; Rechtsprechungssätze `entsprechen_notwendig_nicht_hinreichend` und `vorlaeufige_zaehlt` mit ECLI |
| 11 | behoben: Satzzählung |
| 12 | behoben: eigene Wörter in ‚…‘, Dokumente `LBG12001427` und `LBG12001439` geholt; `zitate.py` ohne Befund |
| 13 | für 1979 bis 2003 als offene Lesart geführt (`BgldFLG.Plan.abs2Belegt`), Gründe für beide Seiten im Modulkopf; die Kundmachungen LGBl 55/1979 und 61/2003 sind im RIS nicht abrufbar |
| 14 | behoben: Zusatz gestrichen |
| 15 | behoben: Satz abgeschwächt |
| 16 | behoben: Docstring trennt Abs 1 und Abs 2 |
| 17 | behoben: „nach dem Wortlaut“ |
| 18 | behoben: Frage nennt die besonders ungünstige Größe |

## Nachprüfung der späten Änderungen

Ein zweiter Durchgang prüfte § 23 Abs 2 Bgld. FLG, § 27a Bgld. FLG und die Rechtsprechung zu § 27 K-FLG.

| Fund | Was geschehen ist |
|---|---|
| Abs 2 für 1979 bis 2003 zu fest als geltend behandelt | behoben: `offen`, außer der Abschlag scheidet ohnehin aus |
| Wortlaut zu VwGH 88/07/0106 verkürzt | behoben: vollständig zitiert |
| § 27a ab 8. September 1979 | ohne Beanstandung |
| `massgeblicheUebernahme`: „sonst die spätere“ steht nicht im Rechtssatz | behoben: als Lesart gekennzeichnet, eigenes Beispiel |
