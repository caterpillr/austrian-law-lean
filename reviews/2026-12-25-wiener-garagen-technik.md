# Semantische Prüfung: Wiener Garagengesetz 2008 (Lage, Parkeinrichtungen, Ausgleichsabgabe)

Datum: 25. 12. 2026. Umfang: `AustrianLawLean/WrGarG/Lage.lean`, `Parkeinrichtungen.lean`, `AbgabeVerfahren.lean` und ihre
sechs Fragen in `AustrianLawLean/Fragen/GaragenTechnik.lean` (die Fragen zu Lagerung und Tankstellen sind nicht Teil dieser
Prüfung). Methode: zuerst eigene Antworten aus Normtext und Signaturen, dann Vergleich mit den Modellen. Inoffiziell, keine
Rechtsauskunft.

Geprüft ohne Befund: Die Zitate der drei Köpfe stehen wortgleich im gespeicherten RIS-Text. Die Abfrage `GaragenG Wr 2008 §4
Abs3` (VwGH, drei Treffer: Ra 2024/05/0083, Ra 2021/05/0097, 2012/05/0192) bestätigt Zitat und Einordnung. Die sechs Fragen
kommen auf dieselben Ergebnisse wie die eigene Lösung (zur Begründung bei `frage_bauteiltausch` siehe Fund 4). Grenzwerte
(25/50 m², 3.500 kg, 350/400 cm, 10/11 Stellplätze, 180 Monate, zwei Drittel, 10 vH, 1.600 m², 21.000 €, 42 Tage,
24. 12. auf 28. 12., 31. 12. 2028/2029) stimmen.

## Klasse 1: falsches Ergebnis

### 1. `Lage.erdgeschossZulaessig` ist in der Richtung verkehrt
§ 4 Abs 10 Satz 2: „Im Erdgeschoß ist die Errichtung solcher Anlagen unzulässig.“ ‚Solche Anlagen‘ sind nach dem Satzbau die
Anlagen aus Satz 1 (im Zusammenhang mit einem Einkaufszentrum). Das Modell gibt `nein` nur für Stellplätze im Freien und
`offen` für die Garage im Erdgeschoß. Stellplätze im Freien liegen aber in keinem Erdgeschoß, und Satz 1 erlaubt bis zu ein
Drittel im Freien. Die Begründung ‚jedenfalls erfasst (im Freien)‘ trägt nicht.
Vorschlag: Anlage in einem Gebäude: `nein` (Lesart benennen); `imFreien`: `offen`. `einkaufszentrum_drittel` anpassen.

### 2. `AbgabeVerfahren.erstattungsgrund` erstattet auch bei einer Erhöhung der Bemessungsgrundlage
§ 56 Abs 4: Änderung des Bescheides und „gegebenenfalls“ Erstattung „auf Antrag“. `erstattungsgrund true .vorhabenGeaendert =
true` gilt auch, wenn das geänderte Vorhaben mehr fehlende Stellplätze hat; dann ist nichts zu erstatten.
Vorschlag: eigene Eingabe ‚geänderte Abgabe liegt unter der entrichteten‘ (etwa im Konstruktor `vorhabenGeaendert`), Satz für
beide Richtungen.

## Klasse 2: fehlende Voraussetzung oder nicht gekennzeichnete Lesart

### 3. `Lage.versickerungPflicht`: Gewässerschutz hebt auch Satz 2 auf
„sofern aus Gründen des Gewässerschutzes nichts dagegen spricht“ steht nur in § 4 Abs 8 Satz 1 (Befestigung). Satz 2
(Niederschlagswässer auf dem Bauplatz versickern) hat den Vorbehalt nicht. Das Modell gibt bei `gewaesserschutzDagegen`
`some false` für beides.
Vorschlag: zwei Ergebnisse; Satz 2 bei Gewässerschutz `offen`, oder die Erstreckung ausdrücklich als Lesart nennen.

### 4. § 13 Abs 3 Z 2 (Austausch gleichartiger Bauteile) ist nicht modelliert
`Parkeinrichtungen.schritte` hat dafür keine Eingabe, obwohl der Docstring den Austausch nennt. Z 2 steht neben Z 1 und
befreit selbständig; `frage_bauteiltausch` beantwortet dagegen nur Z 1 (‚Nein, sofern es keine wesentliche Änderung ist‘) und
fügt damit eine Bedingung hinzu, die Z 2 nicht nennt. Außerdem messen die 10 vH an den Angaben bei der Errichtung, was die
Antwort nicht sagt.
Vorschlag: Eingabe `nurGleichartigeBauteile` (Anzeige `false`), Frage darauf stützen; oder den Konflikt mit § 9 Abs 4 offen
lassen und so nennen.

### 5. `Parkeinrichtungen.betriebZulaessig` antwortet mehr, als § 14 sagt
`some false` für eine vor 2009 rechtskräftig bewilligte Anlage ohne Anzeige widerspricht § 62 Abs 4 (Bewilligungen für den
Betrieb bleiben unberührt). `some true` gilt auch bei Sperre (§ 24), fehlender Betriebssicherheit (§ 24 Abs 1) oder
Untersagung (§ 18). Der Kopf nennt § 62 allgemein als nicht modelliert, die Funktion und ihr Name nicht.
Vorschlag: Eingabe `altbewilligung` (dann `none`) und im Docstring ‚Voraussetzung nach § 14, §§ 18 und 24 nicht geprüft‘.

### 6. `Parkeinrichtungen.ueberpruefungRechtzeitig` hat keine untere Grenze
Mit `bezug` 15. 3. 2025, `n = 3`, `tag` 1. 4. 2025 ist das Ergebnis `some .ja`: Eine fast drei Jahre alte Überprüfung zählt
für den dritten Stichtag. Auch `n = 0` ist möglich.
Vorschlag: Docstring ‚prüft nur die Obergrenze‘ samt Namen (`…NichtVerspaetet`), oder vor dem vorigen Stichtag `offen`.

### 7. `Lage.tankstelleStandort` liefert `ja` aus einer „nur“-Bedingung
§ 27 Abs 1 („nur … zulässig“) ist notwendig, nicht hinreichend (AGENTS.md, ‚Bedingungswörter‘). Die vier Widmungen geben
`ja`, ohne weitere Voraussetzungen.
Vorschlag: Docstring ‚Standort nach § 27 zulässig, sonstige Voraussetzungen nicht geprüft‘ (Name `…StandortNachParagraph27`)
oder Eingabe für die übrigen Voraussetzungen.

### 8. `AbgabeVerfahren.geltendMachungRechtzeitig`: Stichtag zu Abs 4 nicht eindeutig
„ab Rechtskraft des Bemessungsbescheides“ kann den ursprünglichen oder den nach Abs 4 geänderten Bescheid meinen; der
Docstring von `ereignis` entscheidet das nicht und nennt die Frage nicht.
Vorschlag: im Kopf als offene Lesart nennen.

## Klasse 3: Wortlaut und Benennung

9. `Lage.tankstelle_nur_in_drei_gebieten`: § 27 Abs 1 nennt vier (Betriebsbaugebiet, Industriegebiet, Sondergebiete,
   Verkehrsbänder), dazu Abs 2. Auch die Modultabelle nennt den Namen. Der Satz prüft für „nur“ allein `.anderes`.
   Vorschlag: umbenennen (`tankstelle_nur_in_genannten_gebieten`).
10. Köpfe zum Geltungsbeginn sagen mehr als der Code: `Lage` (‚jede Funktion `none`‘ vor 2014; § 4 Abs 3 bis 10 ‚verlangen
    einen `stichtag`‘) trifft auf `grundsatz`, `ausnahme`, `hoehenEingehalten`, `errichtungZulaessig`, `tankstelleStandort`
    nicht zu. `Parkeinrichtungen` (§§ 9 bis 24 `none`) gilt nur für `betriebZulaessig`, `ueberpruefungRechtzeitig` und
    `lagerungsverbotVor2023`, nicht für `wesentlich`, `schritte`, `sperre`, `darfPruefen` usw.
11. `Lage`, ‚Abs 10 wird nur in der geltenden Fassung modelliert‘: `LWI40001274` endet mit Abs 6; Abs 7 bis 10 gab es nicht.
12. `Parkeinrichtungen.stichtag_bleibt` ist `rfl`, steht aber als Schlüsselsatz in Modultabelle und `## Befunde` (AGENTS.md
    verbietet das). Der Befundtext (‚auch wer … erst im 15. Monat‘) wird von ihm nicht bewiesen; `stichtag` hat keine Eingabe
    für den Zeitpunkt der Überprüfung. Vorschlag: aus Tabelle nehmen, `ueberpruefung_grenze` nennen.
13. `AbgabeVerfahren.immer_jemand` (‚Mindestens eine Person ist immer berechtigt‘): gilt nur, wenn ein Anspruch besteht;
    `berechtigte` kennt weder `entrichtet` noch `Grund`. Docstring ergänzen.
14. `AbgabeVerfahren.beratenStattStrafen`: `true` heißt nur ‚§ 33a VStG kann anwendbar sein‘; dessen Voraussetzungen sind
    nicht geprüft. Name/Docstring anpassen.

## Klasse 4: kleiner

15. `batterieLadenZulaessig` (Identität) und `nachUnfall` (dreimal die Eingabe) sind nach AGENTS.md kein Modell; `nachUnfall`
    hat zudem keinen Satz.
16. `untersagt`: `false` bei Antrag und genügenden Vorkehrungen heißt ‚ist aufzuheben‘, nicht schon aufgehoben.
17. `Parkeinrichtungen`, ‚Nicht modelliert‘ fehlt: § 20 Abs 1 (Motorlaufen) und Abs 3, § 19 Verbot selbst, § 23 Abs 3,
    § 13 Abs 2. § 21 (Betreten nur durch Wartungspersonal) steht dort; er wäre modellierbar, ebenso § 25 Abs 1 Satz 2.
18. `Lage.flugdachNichtAnzurechnen`: Der Docstring-Absatz zu Abs 9 Satz 3 beschreibt nichts, was die Funktion tut
    (der Kopf führt Satz 3 als nicht modelliert).

## Gegengeprüft, kein Fund

`faellig` (31. 1. 2027 auf 1. 3.), § 56 Abs 5 (der 31. 12. 2028 ist ein Sonntag; die Verschiebung liegt im Bereich, der
ohnehin `offen` ist), `berechtigte` Z 1 bis 4, `darfPruefen`, `beanspruchungErhoeht`, `belegeVollstaendig`,
`mindestStellplaetze`, `einkaufszentrumAufteilung`, § 4 Abs 3 samt alter Fassung.

## Zweiter Teil: Lagerung und Tankstellen (zweiter Reviewer)

### Review: Wiener Garagengesetz 2008, Lagerung und Tankstellen (§§ 26, 30 bis 38, 40 bis 47)

Geprüft: `AustrianLawLean/WrGarG/Lagerung.lean`, `AustrianLawLean/WrGarG/Tankstellen.lean`, die Fragen `frage_kanister_keller` und
`frage_motor_beim_tanken` in `AustrianLawLean/Fragen/GaragenTechnik.lean`. Grundlage: Normtext (Fassung 25. 12. 2026), zuerst
eigene Antworten und Grenzfälle aus Text, Fragen und Signaturen, dann Vergleich mit dem Code.
Nicht geprüft: die Angaben unter „Rechtsprechung“ (keine RIS-Abfrage), kein Lean-Lauf.

Die 16 „…“-Zitate der beiden Dateiköpfe stehen wörtlich im Normtext. Zahlen und Richtung der Grenzen stimmen (300 / 100.000 /
200.000 Liter; 60/20 und 500 Liter; 1.000 und 20.000 Liter Nenninhalt; „mehr als 50%“; 6 und 12 Jahre; 3 Monate).

### Klasse 1: falsches Ergebnis

### 1.1 `mindestAbstandCm`: bei mehr als 200.000 Litern überall 25 m (Lagerung.lean, Z. 165 bis 175)
§ 33 Abs 1 Z 3 verlangt eine Schutzzone von 25 m, in der brennbare Stoffe nicht gelagert und Gebäude nicht errichtet werden
dürfen, „die Aufenthaltsräume enthalten, der Lagerung brennbarer Stoffe dienen oder deren Außenwände in nicht
brandabschnittsbildender Ausführung hergestellt sind“. „Darüber hinaus gelten jedenfalls die Mindestabstände der Z 2 lit. a und
b“, also 5 m und 10 m. Ein Gebäude mit brandabschnittsbildenden Außenwänden, ohne Aufenthaltsräume und ohne brennbare
Lagerung, darf daher in der Zone stehen (5 m zur öffnungslosen Wand, 10 m zu deren Öffnungen).
Gegenbeispiel: `mindestAbstandCm 300000 .oeffnungsloseBrandwand = 2500`, nach dem Gesetz genügen für ein solches Gebäude 500.
Der Doc-Kommentar („also überall 25 m“) macht den Schlusssatz der Z 3 gegenstandslos.
Vorschlag: `.z3, .oeffnungsloseBrandwand => 500`, `.z3, .oeffnungInBrandwand => 1000` als Abstände der Z 2 lit a und b und die
Schutzzone als eigene Funktion (Gebäude mit den drei Merkmalen, brennbare Gegenstände), oder ein Eingabefeld für die Merkmale.

### 1.2 `umkreisErfuellt`: Öffnungen nach § 38 Abs 7 fehlen (Z. 331)
Abs 7 verbietet im Umkreis von 5 m neben ortsfesten Zündquellen auch „Öffnungen zu Räumen mit Zündquellen oder zu tiefer
gelegenen Räumen, Kellern, Gruben, Schächten und Kanälen“. Ein Kellerfenster 1 m neben der Zapfsäule (Klasse I) ergibt
`umkreisErfuellt .eins 800 500 = true`. Vorschlag: eigener Abstand zur nächsten solchen Öffnung als Pflichtparameter.

### 1.3 `umkreisErfuellt`: Bedingung des § 38 Abs 6 fehlt (Z. 331)
Kanaleinläufe ohne Abscheider sind nur ausgeschlossen, „sofern brennbare Flüssigkeiten in die Kanaleinläufe eindringen
können“. `umkreisErfuellt .drei 799 500 = false` auch dann, wenn nichts eindringen kann. Vorschlag: Parameter
`eindringenMoeglich`, Satz für beide Seiten.

### Klasse 2: fehlende Voraussetzung oder Ausnahme, nicht gekennzeichnete Lesart

### 2.1 `zapfsaeuleAbstaende` / `zapfsaeuleAm`: Schutzwände (§ 38 Abs 2)
Abs 2 erlaubt, die Abstände an zwei zusammenhängenden Seiten durch gleichwertige Schutzwände zu ersetzen. Die Funktion gibt
dann trotzdem `false` („nicht zulässig“). Der Kopf nennt das als nicht modelliert, der Doc-Kommentar nicht. Vorschlag:
Parameter `schutzwandErsetzt : Wertung` (Voreinstellung `.offen`), Ergebnis `Wertung`, oder mindestens Umbenennung in
`zapfsaeuleMindestabstaende` mit Hinweis im Doc-Kommentar.

### 2.2 `mindestAbstandCm` unter 300 Litern: Schweigen als 0 (Z. 167)
§ 33 Abs 1 und 2 nennen unter 300 Litern keine Abstände; das Modell liefert die Zahl 0 („kein Abstand“). AGENTS.md: „nicht
angegeben“ ist `none`. § 33 Abs 3 (keine Gefährdung durch Einwirkungen) gilt dort weiter. Vorschlag: `Option Nat`.

### 2.3 `befuellungZulaessig`: § 46 Abs 1 und 3 fehlen (Tankstellen.lean, Z. 205)
„Zulässig“ ist auch ein Befüllen aus einem nicht zugelassenen Tankfahrzeug (Abs 1) oder ohne die Steuereinrichtung des
Fahrzeugs, von der die Überfüllsicherung abhängt (Abs 3 Satz 2). Beides sind harte Bedingungen. „Nicht modelliert“ nennt sie
als „Tankfahrzeuge, Druck“, der Name behauptet dennoch Zulässigkeit. Vorschlag: zwei Parameter ergänzen.

### 2.4 `rechtzeitigGeprueft` kennt die Ausnahme des § 42 Abs 1 Satz 2 nicht
Für einen ausgenommenen Behälter liefert die Funktion `some .nein`. `ausgenommen` ist nicht angebunden. Vorschlag: Parameter
und Ausgang „keine regelmäßige Überprüfung“, oder Hinweis im Doc-Kommentar.

### 2.5 `innenZulaessig`: ortsveränderliche Behälter in der 500-Liter-Ausnahme (Z. 108)
§ 32 Z 1 spricht von „ortsveränderlichen Behältern“, Z 2 von „Lagerbehältern“. Das Modell lässt Z 2 auch für Fässer und
Kanister zu (`⟨500, false, true, 200, true⟩ = true`). Ob Fässer in der Wanne Lagerbehälter im Sinn der Z 2 sind, sagt der Text
nicht ausdrücklich. Vorschlag: als Lesart nennen und mit Beispiel zeigen, oder `Wertung`.

### 2.6 `erstpruefungRechtzeitig`: Prüfung am selben Tag (Z. 88)
§ 41 verlangt „vor“. Bei Tagesgenauigkeit kann eine Prüfung am Vormittag vor der Inbetriebnahme am Nachmittag liegen. Das
Modell sagt „zu spät“; die Lesart ist genannt, müsste aber nach AGENTS.md `.offen` sein. Vorschlag: `Wertung`.

### 2.7 `abschriftZuUebermitteln`: außerordentliche Überprüfung (Z. 152)
§ 44 nennt nur die erstmalige und die regelmäßige Überprüfung. `abschriftZuUebermitteln false true false false = true` gilt
auch für eine außerordentliche (§ 42 Abs 4), zu der § 44 Z 1 und 2 nichts sagen. Vorschlag: Art der Überprüfung als Eingabe,
außerordentlich `none`.

### Klasse 3: Wortlaut und Benennung

* Befund „Die Abstände zur Nachbargrenze sind strenger als die zur Gebäudewand“ (`nachbar_strenger`): Der Satz beweist nur `≤`
  gegenüber der öffnungslosen brandabschnittsbildenden Wand. Gegenüber sonstigen Wänden sind die Werte gleich (12 m, 25 m).
  Vorschlag: „Zur Nachbargrenze nie weniger als zur öffnungslosen Brandwand“.
* Befund „Bei ortsveränderlichen Behältern genügt die Hälfte nie allein“ ist falsch: Bei 1.000 Litern und größtem Behälter 200
  genügt die Hälfte (`wanne_raum`). Gemeint: „Die Hälfte genügt nicht, wenn der größte Behälter mehr fasst“.
* „Nicht modelliert“ in `Lagerung.lean` führt § 38 Abs 5 (keine Aufstellung in allseits vertieften Räumen oder
  Obergeschoßen) als „Werkstoffe, Bauweise und Zweckbegriffe ohne eigene Zahl“. Das ist ein klares Verbot mit
  Tatsacheneingaben; modellieren oder die Begründung berichtigen. § 33 Abs 3 und 4 fehlen in der Liste ganz.
* `behaelterNachUndichtheit` ist die Identität; AGENTS.md: „eine Identität [ist] kein Modell“. Streichen oder mit Entleerung
  als echte Regel fassen.
* `frage_motor_beim_tanken` beweist nur den Motor; die Antwort nennt auch die Fremdheizung. Konjunktion mit
  `betankungZulaessig true false = false`.
* `untersagt`: Widerspruch zu § 29 und ausreichende Vorkehrungen sind Wertungen, stehen aber als `Bool` (AGENTS.md: `Wertung`).
* `innenZulaessig`: „Die Menge ist die Gesamtmenge der jeweiligen Lagerung“ lässt offen, ob je Gebäude, Raum oder Lagerung
  gezählt wird; als Lesart kennzeichnen.

### Klasse 4: Kleinigkeiten

* `stichtag` und `rechtzeitigGeprueft` nehmen `n = 0` an (oberirdisch 12 Jahre, unterirdisch 0 Jahre); `n ≥ 1` nennen.
* `ueberschreitung_drei_monate` hat keinen Grenzfall mit freiem Tag (Ausgang `.offen`).
* `Gegenueber.sonstigeWandOderLagerung` fasst Z 1 lit c („sonstigen Wänden“) und Z 2 lit c („Wänden von Gebäuden in nicht
  brandabschnittsbildender Ausführung“) zusammen; den Unterschied im Doc-Kommentar nennen.
* `bewilligungspflichtig`: § 26 Abs 1 Z 2 nennt auch „ebensolche Abweichungen von Bauplänen“; im Doc-Kommentar erwähnen.

### Ohne Befund

Nachgelesen unter „Nicht modelliert“: § 36 Abs 10 (unter Putz), § 37 Abs 3 und 5, § 38 Abs 5 (siehe Klasse 3).
`frage_kanister_keller` stimmt (§ 32 Z 1). `wesentlich`, `ausgenommen`, `pruefberechtigt`, `behaelterUnzulaessig`,
`lagerraumAbstaende`, `lagerraumAbmessungen`, `fuellausstattungErfuellt`, `wanneFreiL`, `wanneRaumL`, `stufe` entsprechen dem
Text.

## Erledigung

Reihenfolge wie in den beiden Teilen (Klasse, Nummer).

| Fund | Was getan wurde |
|---|---|
| Teil 1, 1 (`erdgeschossZulaessig` verkehrt) | Gebäude `nein` als gekennzeichnete Lesart, Freifläche `offen`. |
| 1, 2 (`erstattungsgrund` bei höherer Abgabe) | `Grund.vorhabenGeaendert` trägt `abgabeSinkt`. |
| 1, 3 (Gewässerschutz-Vorbehalt) | In `befestigungPflicht` (Satz 1) und `niederschlagPflicht` (Satz 2, mit Vorbehalt `offen`) getrennt. |
| 1, 4 (§ 13 Abs 3 Z 2) | Eingabe `gleichartigerAustausch` in `schritte`. |
| 1, 5 (`betriebZulaessig`) | Eingabe `altbewilligung` (§ 62 Abs 4, `none`); §§ 18 und 24 im Docstring genannt. |
| 1, 6 (Untergrenze § 23) | Docstring: prüft nur „nicht zu spät“. |
| 1, 7 (§ 27 „nur“) | Umbenannt in `tankstelleStandortNichtAusgeschlossen`, Bedeutung von `ja` genannt. |
| 1, 8 (Rechtskraft) | Im Docstring von `geltendMachungRechtzeitig` als offen genannt. |
| 1, 9 bis 11 | Satz in `tankstelle_nur_in_vier_gebieten` umbenannt; Köpfe zu `stichtag` und zur früheren Fassung berichtigt. |
| 1, 12 bis 14 | `stichtag_bleibt` entfernt, Befund und Modultabelle nennen `ueberpruefung_grenze`; Docstrings zu `immer_jemand` und `beratenStattStrafen` eingeschränkt. |
| 1, 15 bis 18 | Identitätsfunktionen (`batterieLadenZulaessig`, `nachUnfall`) entfernt; „Nicht modelliert“ ergänzt; gegenstandsloser Satz zu § 4 Abs 9 entfernt. |
| Teil 2, K1.1 (Z 3 überall 25 m) | Zur Brandwand und ihren Öffnungen Abstände der Z 2; neue `schutzzoneEingehalten`. |
| 2, K1.2 und K1.3 (§ 38 Abs 6 und 7) | `umkreisErfuellt` mit `eindringenMoeglich` und Abstand zu Zündquellen oder Öffnungen. |
| 2, K2.1 bis K2.3 | Schutzwände als `Wertung` (§ 38 Abs 2); unter 300 l `none`; `Befuellung` mit zugelassenem Tankfahrzeug und Steuereinrichtung. |
| 2, K2.4 bis K2.7 | Ausgenommene Behälter `none`; Kanister in Wanne bis 500 l `offen`; Prüfung am selben Tag `offen`; Prüfungsart in `abschriftZuUebermitteln`. |
| 2, K3 | Befunde umformuliert; `aufstellortErfuellt` (§ 38 Abs 5) neu; § 33 Abs 3 und 4 unter „Nicht modelliert“; Identität entfernt; Frage zum Tanken prüft auch die Fremdheizung; `untersagt` mit Wertungen (auch § 18); Gesamtmenge als Lesart; § 26 Abs 1 Z 2 genannt. |
| 2, K4 | `n = 0` und lit c im Docstring genannt; Grenzfall mit Sonntag ergänzt. |
