# Review: Salzburger Schischul- und Snowboardschulgesetz (Befugnis, Betrieb, Erlöschen, Begleiter, Strafen)

Datum: 25. Dezember 2026. Gegenstand: `AustrianLawLean/SbgSSchG/{Befugnis,Betrieb,Erloeschen,Schibegleiter,Strafen}.lean`,
`AustrianLawLean/Fragen/SchischulenBetrieb.lean` (Salzburger Teil), Salzburger Teil des Prüfblatts.

Vorgehen: Zuerst wurden eigene Antworten und Grenzfälle allein aus der geltenden Gesamtfassung und den Signaturen notiert,
dann das Modell gelesen. Die unten mit Eingabe und Ausgabe genannten Gegenbeispiele zu 1 bis 6 und 9 wurden mit `#eval`
nachgerechnet. Kärnten ist nicht Gegenstand. Keine Rechtsauskunft.

Klassen: 1 falsches Ergebnis, 2 falsche oder zu weite Aussage, 3 Lücke, 4 Prosa.

## Klasse 1: falsche Ergebnisse

### 1. Jugendorganisation: die Altersgrenze wird auf die unterrichtende Person angewandt
`Fragen/SchischulenBetrieb.lean`, `frage_salzburg_jugend`.
§ 3 Abs 2 lit d: „durch österreichische Jugendorganisationen … für deren Mitglieder bis zum vollendeten 19. Lebensjahr“.
Die Grenze gilt für die Mitglieder, **für die** unterrichtet wird, nicht für die Person, die unterrichtet.
Die Frage lässt ein Mitglied, das 19 wird, andere Mitglieder unterrichten; die Antwort „Nein“ setzt dessen Geburtsdatum in
`.jugendorganisation true ⟨2007, 12, 25⟩` ein. Richtig ist: Das Alter der unterrichtenden Person ist unerheblich, es kommt
auf das Alter der Unterrichteten an (das Entgelt schließt lit d, anders als lit e, nicht aus).
Behebung: Frage und Antwort umstellen; am Konstruktor `Ausnahme.jugendorganisation` (`Befugnis.lean`) festhalten, dass
`mitglied` und `geburt` die unterrichtete Person meinen.

### 2. Schischulbewilligung deckt Snowboardunterricht ohne die Bedingung des § 6 Abs 2
`Befugnis.lean`, `befugnis`.
§ 6 Abs 2: Die Schischulbewilligung schließt Snowboardunterricht nur ein, „wenn der Inhaber der Schischulbewilligung oder
eine in der Schischule beschäftigte Lehrkraft befugt ist, Snowboardunterricht zu erteilen (§ 12 Abs. 1 Z 2)“.
`befugnis ⟨2026,1,1⟩ .snowboard true false .schischulbewilligung = some ja`, ohne jede Angabe dazu. Für den umgekehrten Fall
(§ 15a Abs 1) gibt das Modell richtig `offen`; hier fehlt das.

### 3. Ausbildungs-Lehrkräfte in der Snowboardschule
`Betrieb.lean`, `lehrkraft` (keine Eingabe zur Art der Schule).
§ 15b Abs 2: „Als Lehrkräfte dürfen nur die im § 12 Abs. 1 Z 2 angeführten Personen herangezogen werden.“ Der Ersatz durch
Personen in Ausbildung steht im Schlusssatz des § 12 Abs 1, nicht in Z 2, und gilt in der Snowboardschule nicht.
`lehrkraft ⟨2026,1,1⟩ .snowboard .inAusbildung false false true ja = some ja`; für eine Snowboardschule richtig `nein`.

### 4. Schiführerprüfung erlaubt nach dem Modell Schitouren
`Schibegleiter.lean`, `gebietErlaubt`, `sbg_alpinlehrgang_reichweite`.
§ 24 Abs 1 Satz 2: „Die Befugnis zur Durchführung darüber hinausgehender Schitouren richtet sich nach § 3 des Salzburger
Bergsportführergesetz.“ Das gilt für alle Begleiter. Dass die Schiführerprüfung allein Touren erlaubt, sagt das SSchG
nirgends; das Bergsportführergesetz ist nicht gelesen.
`gebietErlaubt ⟨2026,1,1⟩ true .tour = some true`, richtig `none`. Der Doc-Kommentar „Mit Schiführerprüfung überall“ ist
entsprechend zu ändern.

### 5. „Eine Bewilligung genügt überall“
`Befugnis.lean`, `begleiterBefugnis`, Doc-Kommentar und vierter Teil von `sbg_begleiter_ausserhalb_piste`.
`begleiterBefugnis … (bewilligung := true) … (nahePiste := false) … = some ja`. § 24 Abs 1 beschränkt aber gerade
Bewilligungsinhaber, die nur den Alpinlehrgang haben, auf die Piste und den Nahebereich bei der Bergstation, und verweist für
Touren auf das Bergsportführergesetz. Die Funktion hat dafür keine Eingabe und widerspricht
`Schibegleiter.gebietErlaubt … false .tour = some false`.

### 6. Schischul- und Snowboardschulbewilligung als Grundlage für Begleiter fehlen
`Befugnis.lean`, `begleiterBefugnis`.
§ 6 Abs 2 schließt in die Schischulbewilligung „die Befugnis zur Tätigkeit als Schibegleiter ein“, § 15a Abs 1 in die
Snowboardschulbewilligung die Tätigkeit als Snowboardbegleiter (ob auch dafür die Schibefugnis des Inhabers nötig ist, lässt
der Satzbau offen).
`begleiterBefugnis ⟨2026,1,1⟩ true false false false none true nein = some nein` auch für einen Schischulleiter; der
Doc-Kommentar nennt als Bewilligung nur §§ 22 und 26a. Zugleich unterscheidet die Funktion nicht zwischen Schi und Snowboard.

## Klasse 2: falsche oder zu weite Aussagen

### 7. Anzeige als Voraussetzung der Ausnahme lit f
`Befugnis.lean`, `ausnahmeErfuellt` (Zweig `.dienstleister`), `sbg_ausnahme_beispiele`.
§ 3 Abs 2 lit f nennt drei Voraussetzungen (Z 1 bis 3); die Anzeige ist eine eigene Pflicht (Abs 3). § 33 Abs 1 trennt: ohne
Anzeige ist Z 3 (bis 5.000 Euro), ohne Bewilligung Z 1 (bis 10.000 Euro). Das Modell gibt bei fehlender Anzeige
„Ausnahme nicht erfüllt“ und damit `befugnis = some nein` wie bei `.keine`. Entweder trennen (Ausnahme erfüllt, Anzeigepflicht
verletzt) oder die Lesart im Doc-Kommentar nennen und begründen.

### 8. Fortbetrieb ohne Stellvertreter führt über `erlischt` zum Erlöschen
`Erloeschen.lean`, `fortbetriebZulaessig`, `erlischt`.
§ 15 Abs 2 Satz 1 knüpft das Nicht-Erlöschen an die Weiterführung durch den genannten Personenkreis. Der Stellvertreter „ist
zu bestellen“; dass ohne ihn (etwa unmittelbar nach dem Tod, vor der Bestellung nach § 11) die Bewilligung erlischt, steht
nicht da. `fortbetriebZulaessig … true false 0 0 = some false` und damit `erlischt false false true false = true`.
Das ist eine Lesart und weder markiert noch belegt.

### 9. Begleitergruppe auf Tour: feststehender Ausschluss geht verloren
`Schibegleiter.lean`, `gruppeZulaessig`.
§ 24 Abs 3 Satz 1 verbietet die Übernahme ungeeigneter oder unzureichend ausgerüsteter Gäste „für die beabsichtigte
Schiabfahrt“, ohne Gebietseinschränkung. `gruppeZulaessig ⟨2026,1,1⟩ .tour 4 nein ja ja ja = none`, richtig `some nein`
(`none` nur für die Zahl).

### 10. Betriebspflicht: Kopf und Code widersprechen einander
`Betrieb.lean`, Befund „Die Betriebspflicht hat unscharfe Ränder“: „24. bis 26. Dezember und die zweite Woche nach Ostern
sind `offen`“. Der Code gibt für **beide** Wochen nach Ostern `offen` (1. April 2027, vier Tage nach Ostersonntag:
`some offen`); so steht es auch im Doc-Kommentar von `betriebspflicht`. Kopf berichtigen (oder die erste Woche nach Ostern
auf `ja` setzen, wenn das gemeint ist).

### 11. Befund zu § 13 Abs 2 und der Strafliste gilt nur für Schischulen
`Strafen.lean`, Befund „Drei Pflichten des Abschnitts stehen nicht in der Strafliste“.
§ 15b steht ganz in Z 4, und § 15b Abs 3 erklärt die §§ 13 und 14 für Snowboardschulen für sinngemäß anwendbar. Für eine
Snowboardschule ist ein Verstoß gegen die Betriebspflicht also über `⟨15, true, 3⟩` erfasst. Der Befund braucht den Zusatz
„für Schischulen“.

## Klasse 3: Lücken

- **12.** `ausnahmeErfuellt`, lit d und lit f: Es fehlen Eingaben für die Herkunft der Jugendorganisation (Österreich, EU,
  EWR, Schweiz) und für den Personenkreis der lit f (Staatsangehörige, Schischulen anderer Länder, ausländische Schischulen).
  `.dienstleister true true ja ja` ist auch für eine Person aus einem Drittstaat `ja`; nicht unter „Nicht modelliert“ genannt.
- **13.** `anzeigeRechtzeitig` gilt nur für die erstmalige Anzeige. Die weiteren jährlichen Anzeigen (nur „vor seiner
  Vornahme“) haben keine Funktion und stehen nicht unter „Nicht modelliert“. Die Funktion hat auch keine Stichtagsgrenze
  (1. 1. 2017 als Anzeigetag liefert `ja`, obwohl § 3 Abs 3 erst ab 1. 12. 2018 gelesen ist).
- **14.** `untersagungMoeglich` prüft nur die Frist, nicht die Voraussetzung des § 10 Abs 3 (Beeinträchtigung des
  öffentlichen Interesses). Name, Doc-Kommentar („Kann die Behörde … noch untersagen“) und `sbg_untersagung_grenze`
  („sicher möglich“) sagen mehr.
- **15.** `verbotAuszusprechen` und der Kopf von `Strafen.lean`: § 33 Abs 2 betrifft nur die Tätigkeit „als Lehrkraft bzw.
  als Schibegleiter oder Snowboardbegleiter“ (nicht den Schulleiter) und nur „neben der Verhängung einer Geldstrafe“. Beides
  ist weder Eingabe noch Annahme.
- **16.** `Betrieb.lean`, `Schibegleiter.lean` und `Strafen.lean` haben keinen Abschnitt `## Rechtsprechung`.
- **17.** Prüfblatt, „ohne Wirkung“ (nachgelesen: §§ 5, 14, 27, 32). § 5 und § 14 sind vertretbar. **§ 27** ist es nicht:
  Abs 1 regelt, wer die Berufsbezeichnungen führen darf (Prüfung oder Anerkennung). Auch ist die Begründung „Straftatbestand
  über § 33“ für Abs 1 falsch: Die unbefugte Führung ahndet nach § 33 Abs 4 das Salzburger Landes-Polizeistrafgesetz; in Z 4
  stehen nur § 27 Abs 2, 3 und 5. **§ 32** ist es auch nicht: Abs 4 Z 3 bis 5 regelt Einstellung der Tätigkeit, vorläufige
  Sicherheit, Beschlagnahme, Verfall (zwölf Monate) und Festnahme mit Voraussetzungen, Abs 5 eine strafbewehrte Pflicht.
  Das ist Regelungsgehalt und als „nicht modelliert“ zu führen.
- **18.** Prüfblatt, Rechtsprechung: Die Norm-Abfragen mit 0 Treffern verwenden den Langtitel. Das RIS führt das Gesetz als
  `SchischulG Slbg` bzw. `SchischulG Slbg 1989` (so bei LVwG 405-6/215/1/5-2021 und 405-6/178/1/2-2020). Die 0 Treffer
  besagen daher nichts; die Abfrage ist mit diesem Kürzel zu wiederholen, auch beim OGH (Justiz fehlt in der Tabelle, etwa
  für wettbewerbsrechtliche Entscheidungen). Entsprechend ist „Normsuche zu § 3 … keine Entscheidung“ im Kopf von
  `Befugnis.lean` nicht belegt. Nachgeprüft: LVwG mit Norm `Salzburger Schischulgesetz` 0 Treffer; Suchwort
  `Schischulgesetz` 35, `Snowboardschulgesetz` 3 Treffer, wie angegeben. Die Abfrage mit dem RIS-Kürzel wurde in diesem
  Review nicht mehr ausgeführt.

## Klasse 4: Prosa und Kleines

- **19.** `ausnahmeErfuellt`: `qualifikation` ist nur als Niveau des staatlich geprüften Schilehrers beschrieben; für
  Snowboard (§ 3a Abs 4, „sinngemäß“) fehlt ein Satz dazu.
- **20.** `inZ4` und das Zitat nennen § 27 Abs 3 und 5; Abs 3 bis 5 sind mit LGBl 76/2018 entfallen. Ein Hinweis fehlt.
- **21.** `Betrieb.fortbildungErfuellt`: Die Drei-Jahres-Pflicht trifft nur Lehrer, die dem Verband angehören (§ 21 Abs 1,
  § 28 Abs 1); die Annahme steht nicht da.

## Hinweis

`AustrianLawLean.lean` importiert die neuen Module noch nicht, `stand/` und `site/module.md` sind unverändert. Vor dem
Zusammenführen ist die Integration nötig.

## Ohne Befund

Die Liste in `inZ4` stimmt mit § 33 Abs 1 Z 4 überein; die Strafrahmen, die Gruppengrößen der Schischule, die Aufsichtsquote
(offene Lesart markiert), die Drei-Monats-Fiktion mit Wochenende und COVID-Zeitraum, die Saisonzählung des Fortbetriebs, die
Entziehungsgründe des § 15 Abs 3 und § 26 Abs 2, die Altersgrenze 65 und die Drei-Monats-Grenze der Unterlagen entsprechen
dem Wortlaut.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Alter und Mitgliedschaft betreffen jetzt die Unterrichteten; Frage neu gefasst |
| 2 | `Grundlage` trägt die Befugnis für die zweite Sportart; Snowboard mit Schischulbewilligung nur damit |
| 3 | `lehrkraft` kennt die Snowboardschule (§ 15b Abs 2); Schiunterricht dort `offen` |
| 4 | Touren: `gebietErlaubt` gibt `none` |
| 5, 6 | `begleiterBefugnis` neu: Grundlagen getrennt, Sportart, Grenze außerhalb der Piste; Schischulbewilligung als Grundlage |
| 7 | Anzeige getrennt von den Voraussetzungen der Ausnahme (`anzeigeErfuellt`), in `befugnis` verlangt |
| 8 | Fehlender Stellvertreter: `offen` |
| 9 | Ungeeignete Personen auch auf Touren `nein` |
| 10 | Woche nach Ostern (ein Zeitraum von sieben Tagen) `offen`; Text und Beispiele angeglichen |
| 11 | Befund auf Schischulen eingeschränkt |
| 12 | Eingaben für Herkunft der Jugendorganisation und Personenkreis lit f |
| 13 | Folgeanzeigen unter „Nicht modelliert“; `anzeigeRechtzeitig` mit Stichtag |
| 14 | `untersagungMoeglich` verlangt die Beeinträchtigung |
| 15 | `verbotAuszusprechen` mit Tätigkeit und Geldstrafe |
| 16 | Abschnitte „Rechtsprechung“ ergänzt |
| 17 | Prüfblatt und „Nicht modelliert“ berichtigt |
| 18 | Abfragen mit „SchischulG Slbg“ wiederholt (29 VwGH-Einträge gesichtet), Aussagen ersetzt |
| 19, 21 | Docstring bzw. „Nicht modelliert“ ergänzt |
| 20 | Unter „Nicht modelliert“ vermerkt |

Nachtrag: Die Funde 4 bis 6, 9 und die weiteren Teile zu Schi- und Snowboardbegleitern (§§ 4, 4a, 22 bis 26b) sind durch
Auslassen erledigt: Das Modul `SbgSSchG/Schibegleiter` und `begleiterBefugnis` sind nicht Teil dieses Pakets. Die Angaben dazu
in der Tabelle oben beschreiben den Zwischenstand.
