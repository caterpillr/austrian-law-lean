# Review (zweiter Durchgang): Campingplatzgesetze Salzburg, Vorarlberg, Tirol (Betrieb, Bewilligung, Übergang), 28. 12. 2026

Geprüft: `SbgCampG/{Uebergang,Bewilligung,Betrieb,Wohnmobil}.lean`, `VbgCampG/{Errichtung,Betrieb}.lean`, `TirCampG/Betrieb.lean`, `Fragen/CampingplatzBetrieb.lean` und die geänderten Dateiköpfe gegen die drei Gesamtfassungen. Zuerst Gesetzestext, Fragen, Signaturen und Grenztage für sich gelesen, dann die Modelle, zuletzt das erste Review. Nicht mit Lean nachgerechnet, keine neuen RIS-Abfragen. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Klasse 1: falsches Ergebnis

Kein Fund.

## Klasse 2: fehlende Voraussetzung oder zu fest

1. **`VbgCampG.Errichtung.nachbarRechtsanspruch`** (`VbgCampG/Errichtung.lean`). § 1 Abs 4: „Die Bestimmungen des § 2 Abs. 2 lit. c und § 11 gelten nicht für Campingplätze, die den gewerberechtlichen Vorschriften unterliegen.“ § 4 Abs 4 knüpft den Rechtsanspruch an eben diese lit c. Die Funktion hat keine Eingabe `gewerblich` und gibt auch für einen gewerberechtlichen Platz `some .ja`, obwohl `giltFuerPlatz … true .par2Abs2LitC` im selben Modul `.nein` sagt. Vorschlag: Eingabe `gewerblich`; dann `.nein` oder, wegen des nicht angepassten Verweises, `.offen`; Satz mit beiden Fällen.

2. **`SbgCampG.Uebergang.anteil`, Ausgang `.erhoeht`** (`SbgCampG/Uebergang.lean`). § 15 Abs 1 Z 2: „die bereits bestehende Überschreitung der 30 %-Grenze für Mobilheime auf dem Campingplatz gemäß § 7c Abs 1 weiter erhöht“. Das Modell misst nur die Zahl der Mobilheime und kennt die frühere Stellplatzzahl nicht. Bei 40 von 100 und danach 41 von 120 sinkt die Überschreitung (10 auf 5 über der Grenze), das Modell meldet aber `.erhoeht`, also einen Straftatbestand. Die Lesart steht im Docstring, ist aber fest verdrahtet und durch keinen Satz von der Gegenlesart unterschieden. Vorschlag: frühere Stellplatzzahl als Eingabe; wo Anzahl und Überschreitung der Grenze auseinandergehen, `.offen`.

3. **`SbgCampG.Wohnmobil.istWohnmobilPlatz`** (`SbgCampG/Wohnmobil.lean`). § 2 Z 2a: „Campingplatz im Sinn der Z 2, bei dem abweichend von Z 2 erster Satz bereits befestigte Flächen …“. Die übrigen Merkmale der Z 2 (länger als eine Woche, mindestens zehn Gäste, mindestens sechs Stellplätze) werden nicht geprüft: ein Platz mit einem Stellplatz ergibt `some true`. Der Docstring weist darauf hin, das Ergebnis bleibt aber ein „ja“ aus nur notwendigen Merkmalen. Vorschlag: Z-2-Merkmale als Wertung oder über `SbgCampG.Begriff` hereinnehmen, sonst die Funktion `merkmaleZ2aErfuellt` nennen.

4. **`VbgCampG.Errichtung.unterkunftZulaessig`** (`VbgCampG/Errichtung.lean`). § 2 Abs 6: „nur vom Inhaber (§ 6 Abs. 2) und auf höchstens 50 % der Anzahl aller Standplätze“; dazu Bewilligung (§ 3 Abs 1 lit b) und Größe (§ 2 Abs 7). `.mobilheimOderBungalow true true` ergibt `some true` auf die Frage „Darf die Unterkunft auf dem Standplatz sein?“, ohne Anteil, Bewilligung und Größe. Der Docstring nennt nur den Anteil als anderswo gerechnet. Vorschlag: dreiwertig mit Anteil und Bewilligung als Eingaben, oder Name und Docstring auf die zwei geprüften Sätze beschränken und bei Mobilheimen `.offen` statt `true`.

5. **`TirCampG.Betrieb.zutrittZulaessig`** (`TirCampG/Betrieb.lean`). § 7 Abs 1: „zur Kontrolle der Einhaltung des § 5 Abs. 2 und des § 6 im erforderlichen Ausmaß während der Betriebszeiten“. „Im erforderlichen Ausmaß“ fehlt: Betriebszeit und Kontrollzweck ergeben immer `.ja`. Vorschlag: Wertung `erforderlich`.

6. **`TirCampG.Betrieb.massnahme`** (`TirCampG/Betrieb.lean`). § 8 Abs 3: „Besteht eine unmittelbare Gefahr …, so hat die Behörde … die zur Beseitigung der Gefährdung sofort notwendigen Maßnahmen ohne weiteres Verfahren aufzutragen.“ Der erste Zweig `behoben` verdeckt die Gefahr: `massnahme true true true true = .keine` (in `maengel_auftrag` festgeschrieben), obwohl der Docstring sagt, Abs 3 knüpfe nur an die Gefahr. Vorschlag: Gefahr vor `behoben` prüfen; wird die Kombination als unmöglich angesehen, `.offen` bzw. ein eigener Ausgang.

7. **`VbgCampG.Betrieb.zwangsgewaltZulaessig`, Befundsatz `zwang_nur_bei_gefahr`** (`VbgCampG/Betrieb.lean`). § 18 steht unter „Zwangsbefugnisse ohne vorausgegangenes Verfahren“ und sagt „ist zulässig, wenn …“. Docstring und Name lassen „ohne vorausgegangenes Verfahren“ weg; `.nein` liest sich so, als wäre auch die Vollstreckung eines Bescheids unzulässig, wozu § 18 nichts sagt. Vorschlag: Docstring und Name auf „ohne vorausgegangenes Verfahren“ einschränken.

## Klasse 3: klein

8. **`SbgCampG/Betrieb.lean`, erster Befund.** „Verkauf oder Dauerrecht an einem Stellplatz ist nichtig, außer der Eigentümer hat höchstens fünf (`eigentum_bis_fuenf`).“ Ein Dauerbestandrecht zu touristischen Zwecken ist zulässig; Rechtsgeschäfte von Todes wegen sind ausgenommen (§ 8a Abs 1 dritter Satz); bei höchstens fünf ist die Nichtigkeit im Modell `.offen` (so der nächste Befund); der genannte Satz betrifft die Zulässigkeit, nicht die Nichtigkeit. Vorschlag: „Ein anderes Recht als ein touristisches Bestandrecht darf, außer von Todes wegen, nicht eingeräumt werden, wenn der Eigentümer mehr als fünf Stellplätze hat.“

9. **`SbgCampG.Bewilligung.belegungZulaessig`.** § 7a Z 5 „ein Kraftfahrzeug“: Wenn offen ist, ob das Wohnmobil auch unter Z 5 fallen kann, ist auch Wohnwagen samt Wohnmobil (ohne Auto) nach dieser Lesart möglich; das Modell sagt fest `.nein`. Vorschlag: `.offen` oder die Frage enger fassen (Wohnmobil unter Z 1 verbraucht zusätzlich den Platz der Z 5, ja oder nein).

10. **Funktionen aus §§ 5, 7, 7a und 8 ohne Wohnmobil-Campingplatz** (`belegungZulaessig`, `bewilligungZuErteilen`, `betriebDarfBeginnen` in Salzburg). § 12a Abs 1 nimmt diese Bestimmungen aus, § 12a Abs 4 verbietet Zelte: `belegungZulaessig … ⟨0, 0, 0, 2, 0⟩ = some .ja`. Vorschlag: in den Docstrings „nicht für Wohnmobil-Campingplätze“.

11. **`SbgCampG.Uebergang.verzeichnisGenuegt`.** § 7c Abs 1a verlangt auch Gesamtzahl und Zahl der Mobilheime. `.ja` sagt nur „rechtzeitig und frisch“. Vorschlag: Name oder Docstring so fassen.

12. **`SbgCampG.Bewilligung.ausfertigungen` und Abschnitt „Geltungsbeginn“.** „§ 4 Abs 1 seit 1. März 2024 … diese Funktionen nehmen einen Stichtag“: `ausfertigungen` (§ 4 Abs 1) hat keinen. Vorschlag: Stichtag ergänzen oder die Ausnahme nennen.

13. **„Geltungsbeginn“ in `SbgCampG/Betrieb.lean` und `Bewilligung.lean`.** Für die Funktionen ohne Stichtag wird „ab 1. Juli 2013“ als Untergrenze genannt. § 11 und § 4 haben mehrere Fassungen; ob § 11 Abs 5 und 6 und § 4 Abs 4 schon in der ersten so lauteten, ist in den verglichenen Texten nur bis zur Fassung vom 31. Juli 2026 belegt. Vorschlag: „Stand der heutigen Fassung; ältere nicht verglichen“, oder die Fassung 2013 nachlesen.

14. **`SbgCampG.Betrieb.zutrittVerbieten`.** § 9 Abs 4 gibt nur eine Befugnis („ist befugt“). `.nein` heißt „nicht nach § 9 Abs 4“, nicht, dass ein Verbot sonst unzulässig wäre. Vorschlag: im Docstring sagen.

## Klasse 4: Prosa

15. `Fragen`, `frage_salzburg_wohnmobil_bewilligung` und `SbgCampG.Wohnmobil.Platz.nurWohnmobileMitFestenTanks`: § 2 Z 2a verlangt „bereits befestigte Flächen“ (neu befestigen genügt dem Wortlaut nicht) und lässt neben festen Tanks auch Kassettentoiletten zu; Antwort und Docstring sollten beides sagen.
16. `SbgCampG.Uebergang.Objekt.zubehoer`: § 16 Abs 7 meint nur das Zubehör von Wohnmobilen und Wohnwagen („sowie deren Zubehör“), nicht das von Zelten; im Docstring sagen.
17. `SbgCampG/Uebergang.lean`, „Rechtsprechung“: In der Suche zum Salzburger Gesetz steht unter den gelesenen LVwG-Treffern eine Vorarlberger Entscheidung; die Trefferzahlen weichen von „acht“ in `Bewilligung.lean` ohne Erklärung ab.
18. `VbgCampG/Betrieb.lean`, „Nicht modelliert“: die Auskunftspflicht in § 17 („die erforderlichen Auskünfte zu erteilen“) fehlt dort.

## Ohne Fund

Geltungsbeginn 1. Oktober 2022, 1. März 2024, 1. August 2026 (Salzburg), 11. Juli 2026, 1. Jänner 2018, 2021 und 2014 (Vorarlberg), 26. März 2021 (Tirol). Grenztage 30. 9., 1. 10. und 2. 10. 2032. 50 Meter, fünf und zwölf Stellplätze, 30 Prozent, Monatsfrist, Untersagungsgründe und Ausnahmenliste des § 12a, §§ 3, 4 und 6 Vorarlberg, §§ 6 Abs 3 und 7 Abs 4 lit b Tirol, die übrigen Fragen. § 16 Abs 12 Salzburg ist in `SbgCampG.Verfahren` gerechnet. Von den im Prüfblatt als „ohne Wirkung“ geführten Stellen nachgelesen: Salzburg § 3 (Bewilligungsvorbehalt, nur über die Strafen erfasst), § 6 (geht als Eingabe in `bewilligungZuErteilen` ein) und Tirol § 10 (Pflicht der Gäste ohne eigene Strafe in § 16); keine falsche Rechtsfolge daraus.

Die Punkte des ersten Reviews wurden an den berührten Stellen nicht erneut beanstandet, außer den Resten in Nr. 1, 4 und 6.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Eingabe `gewerblich`; bei lit c für gewerbliche Plätze `nein` nach dem Wortlaut, lit b bleibt `offen`. |
| 2 | Frühere Stellplatzzahl ist Eingabe; wo Zahl und Überschreitung auseinandergehen, `offen`, mit zwei Beispielen. |
| 3 | `istWohnmobilPlatz` nimmt die Merkmale der Z 2 als Wertung; Frage und Antwort angepasst. |
| 4 | `unterkunftZulaessig` ist dreiwertig; Anteil, Bewilligung und Größe sind Eingabe. |
| 5 | Wertung `erforderlich` ergänzt. |
| 6 | Unmittelbare Gefahr wird vor `behoben` geprüft. |
| 7, 14, 16, 18 | Docstrings bzw. ‚Nicht modelliert‘ ergänzt. |
| 8, 10, 11, 12, 13, 15 | Befund, Docstrings, Geltungsbeginn und Antwort geändert. |
| 9 | Wohnmobil und Wohnwagen ohne weiteres Kraftfahrzeug sind `offen`. |
| 17 | Nicht geändert: die Trefferzahlen stammen aus verschiedenen Abfragen; keine Entscheidung wird als Beleg verwendet. |
