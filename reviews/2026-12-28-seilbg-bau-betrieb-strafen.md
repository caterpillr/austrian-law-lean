# Semantische Prüfung: SeilbG 2003, Arten, Genehmigung, Betrieb, Strafen (28. 12. 2026)

Geprüft: `SeilbG/Anlage.lean`, `SeilbG/Genehmigung.lean`, `SeilbG/Betrieb.lean`, `SeilbG/Strafen.lean`, `Fragen/SeilbahnBetrieb.lean` und
die zwei Kopfzeilen in `SeilbG/Konzession.lean`. Zuerst blind gegen den Gesetzestext (Gesamtfassung, gelesene Altfassungen, SeilbÜV 2013,
BGBl. II Nr. 375/2013), dann gegen den Code. Nicht gebaut, das RIS nicht abgefragt. Rechtsprechung: Die vorliegenden Suchläufe enthalten
keine gelesenen Rechtssätze oder Entscheidungstexte; keine Lesart lässt sich daraus bestätigen oder widerlegen.
Die Zitate in „…“ stimmen mit dem Normtext überein.

## Klasse 1: falsches Ergebnis oder offene Frage still entschieden

### 1.1 Einstellen bei nicht öffentlichen Seilbahnen (`Strafen.einstellungStrafbar`, `einstellungStrafbarZum`, `einstellung_strafbar_gdw`)
§ 114 Abs 2 straft das Einstellen „ohne Genehmigung gemäß § 90“. § 90 gibt es nur für die „Einstellung einer öffentlichen Seilbahn“. Bei
nicht öffentlichen Seilbahnen „besteht keine Betriebspflicht“ (§ 6 Abs 1), und § 110 Abs 2 knüpft an eine Unterbrechung von mehr als fünf
Jahren nur das Erlöschen. Die Funktion hat keine Eingabe für die Art: Ein Schlepplift, der sieben Monate steht, ergibt `true`.
Vorschlag: Art und Verkehr als Eingabe; bei nicht öffentlichen Bahnen offen (oder nein), Lesart im Kopf nennen.

### 1.2 Fristgerechter Verlängerungsantrag fehlt (`Betrieb.pruefstand`)
§ 3 Abs 7 SeilbÜV 2013: Einzustellen ist, wenn innerhalb des halben Jahres keine Überprüfung erfolgt „und wird auch spätestens vier Wochen
vor Ablauf dieses halben Jahres kein Antrag auf Verlängerung der Frist gestellt“. Das Modell kennt nur `erstreckungBewilligt`. Bei
rechtzeitigem, noch nicht erledigtem Antrag liefert es nach sechs Monaten `.einstellung`, obwohl Abs 7 die Einstellung dann nicht anordnet.
Die Vierwochenfrist steht weder im Kopf noch unter „Nicht modelliert“. Auch „für höchstens ein weiteres halbes Jahr“ (Abs 8) heißt, dass
eine Erstreckung kürzer sein kann; die Funktion rechnet immer zwölf Monate.

### 1.3 § 19 fehlt beim Sicherheitsbauteil (`Genehmigung.sicherheitsbauteilFrei`)
§ 19: „Voraussetzung für die Genehmigungsfreiheit von Baumaßnahmen gemäß § 18 ist weiters“ (Regeln der Technik, Rechte Dritter,
Arbeitnehmerschutz). § 18 umfasst Abs 3. Die Funktion prüft keinen der drei Punkte: Eine Änderung, die Rechte Dritter berührt, ist im Modell
frei. Vorschlag: `p19` mitverlangen; wer Abs 3 ausnimmt, muss das als Lesart führen (dann offen).

### 1.4 Frage zur Hütte neben dem Seil (`Fragen.SeilbahnBetrieb.frage_bauen_neben_seil`)
Die Antwort „Nein“ auf „Brauche ich eine Bewilligung der Behörde?“ stützt sich nur auf § 54 Satz 2. § 56 Abs 1 verlangt im selben Gesetz
eine Bewilligung der Behörde für Bauwerke im Gefährdungsbereich, durch die der Seilbahnbetrieb „gefährdet werden könnte“; § 55 verbietet
gefährdende Bauwerke. Beides kann zehn Meter neben dem Seil zutreffen und entfällt durch die Einigung nicht. Der Vorbehalt nennt nur andere
Gesetze. Vorschlag: „Keine Ausnahmebewilligung vom Bauverbot; §§ 55 und 56 sind gesondert zu prüfen“, ebenso im Docstring von
`Bauverbot.ohneBewilligungZulaessig`.

### 1.5 Fristenden an freien Tagen (`Betrieb.pruefstand`, `faelligkeit`, `erloschenOhneBetrieb`, `erloschenDurchUnterbrechung`)
Keine Verschiebung, und kein Docstring oder Kopf sagt das (§ 33 AVG, § 903 ABGB, Samstag kommen in den vier Modulen nicht vor), anders als
`Konzession.lean`, Annahmen 3 und 4. `pruefstand_grenzen` rechnet das halbe Jahr ab 1. 6. 2029 bis zum 1. 12. 2029, einem Samstag, und legt
für Sonntag, den 2. 12., `.einstellung` fest. Am Ende hängt eine Handlung (Übergabe des Berichts, Betriebsaufnahme); nach den Projektregeln
bleibt das offen oder wird als Lesart mit Gegenlesart genannt. Ob verschoben wird, sagt der Text nicht.

### 1.6 § 113 Abs 2 von 2004 bis 2007 (`Strafen.rahmenAlt`, `Uebertretung.unternehmensPflicht`)
Die Fassung bis 13. 11. 2007 (`NOR40046241`) nennt die §§, „den Bestimmungen der Betriebsvorschrift“ und Anordnungen „auf Grund dieses
Bundesgesetzes“, aber nicht „den Bestimmungen der Verordnungen“; das kam mit `NOR40092171`. Die Kategorie schließt laut Docstring
Verordnungen ein, also gibt `strafrahmen` für einen Verordnungsverstoß 2005 einen Rahmen, wo kein Tatbestand genannt war.

## Klasse 2: überschießend oder irreführend

* `Genehmigung.erfuelltP20`: Ein Ziviltechniker erfüllt auch bei `bedenken = .ja` (`p20_grenzen` legt nur `.offen` fest, die Definition gilt
  für jeden Wert). § 20 Abs 2 sagt, er erfülle „die Voraussetzungen gemäß Abs. 1“; ob das den Vorbehalt „sofern hinsichtlich deren
  Verlässlichkeit und Eignung keine Bedenken bestehen“ umfasst, der vor den Ziffern steht, ist offen und nicht als Lesart genannt.
* `Genehmigung.baubeginnZulaessig`: `none` ergibt immer `false`. Für genehmigungsfreie Vorhaben (§§ 17, 18) braucht es keine
  Baugenehmigung. Die Annahme ‚genehmigungspflichtig‘ fehlt im Docstring.
* `Genehmigung.auflageAusreichend`: Sieben Tage genügen schon, wenn die Abkürzung „geboten“ ist. Nach § 38 „kann“ die Behörde abkürzen; hat
  sie es nicht getan, bleiben es zwei Wochen. Parameter als ‚abgekürzt (und geboten)‘ fassen.
* `Anlage.behoerde_uebrige`: „durchwegs der Bundesminister“. Für Abtragungen ist nach § 13 Abs 2 der Landeshauptmann zuständig, für alle
  Seilbahnen. `Sache` hat keine Abtragung, „Nicht modelliert“ nennt sie nicht.
* `Strafen.strafrahmen`, Docstring: „Die Pflicht zur Generalrevision (§ 49a) kam erst 2018“. § 49a Abs 1 bis 7 gilt erst ab 1. 11. 2024
  (§ 122 Abs 4 Z 2, SeilGV; so auch der Kopf von `Konzession.lean`).

## Klasse 3: Lücken

* `Genehmigung.erfuelltP20`, `praxisMonate`: Z 2 verlangt Erfahrung bei „Seilbahnen gemäß § 2 Abs. 2 Z 1 und 2“ (nicht Schlepplifte oder
  Kombilifte) „bei einem inländischen Unternehmen“ oder einem gleichgehaltenen aus EU, EWR oder Schweiz. Der Docstring nennt beides nicht;
  zwei Jahre an Schleppliften würden als erfüllt eingegeben.
* § 111: `Genehmigung.lean` erwähnt ihn nicht, obwohl Verordnungen § 53 (Abs 1) und für Schlepplifte die §§ 17, 18 (Abs 2) erleichtern
  können. Die Liste in `Betrieb.lean` lässt § 53 und § 49a aus.
* `Genehmigung.gefaehrdungsbereichZum` hat keine untere Grenze und rechnet auch für Tage vor dem 22. 11. 2003 (`mindestbestellungenZum`
  und `strafrahmen` haben eine).
* Die vier neuen Module haben keinen Abschnitt `## Rechtsprechung`, auch keinen Hinweis, was gesucht und nicht gelesen wurde.

## Klasse 4: Text und Ränder

* `Genehmigung.lean`, Geltungsbeginn: „Geltungsbeginn“ als Abschnittsverweis steht in Gesetzeszitat-Anführung, richtig ‚…‘.
* Ebendort: § 53 alt habe „denselben Abstand“. Richtig, aber die alte Fassung nannte nur „Anlagen“, nicht „Bauwerke oder Anlagen“.
* `bescheinigungAktuell`: Ein Antrag vor dem Ausstellungstag ergibt `true` (unmögliche Eingabe nicht abgefangen).

## Ohne Befund

`nichtOeffentlich`, `zulassung`, `ausgenommen` (Stichtag 21. 4. 2018), `neueZulassungNoetig`, `behoerde` für die fünf Sachen,
`bedenkenAusVerurteilung` (mehr als zwölf Monate), `konzessionZuErteilen`, `imBauverbotsbereich`, `bewilligungGefaehrdungsbereichNoetig`,
`prueferZulaessig`, `mindestbestellungen`, `unfallmeldepflicht`, die Höchstbeträge und die Stichtage 3. 5. 2004 und 1. 12. 2018.
Prüfblatt stichprobenweise (§§ 17, 48a, 111, 120): §§ 48a und 120 ohne weiteren Befund; § 111 siehe Klasse 3; § 17 ist nur als Ausnahme
geführt (siehe `baubeginnZulaessig`). Das Prüfblatt sagt, die offene Verschiebung nach § 903 ABGB/§ 33 AVG stehe im Docstring; dort steht sie
nicht (1.5).

## Erledigung

Alle Funde am Text nachgelesen; jede Änderung ist gebaut.

| Fund | Was geschehen ist |
|---|---|
| K1-1 § 114 Abs 2 auch für Schlepplifte | `einstellungStrafbarZum` hat die Eingabe `oeffentlich`; nicht öffentliche Anlagen: `none`. |
| K1-2 Prüfstand ohne Verlängerungsantrag | `pruefstand` nimmt Antragstag und bewilligtes Erstreckungsende (höchstens ein weiteres halbes Jahr); rechtzeitiger, unerledigter Antrag: `antragOhneErstreckung`. |
| K1-3 § 19 fehlt bei § 18 Abs 3 | `sicherheitsbauteilFrei` verlangt `p19Erfuellt`. |
| K1-4 Frage zum Bauen neben dem Seil | Frage und Ausgang auf die Ausnahme vom Bauverbot beschränkt; § 56 ausdrücklich offengelassen. |
| K1-5 Fristende an freien Tagen | `pruefstand` und `erloschen…` geben an freien Tagen `offen` (beide Lesarten); bei `Faelligkeit.am` steht der Vorbehalt im Docstring. |
| K1-6 Verordnungen in § 113 Abs 2 vor 2007 | eigener Tatbestand `verordnungsVerstoss`, bis 13. November 2007 `keinTatbestand`. |
| K2 Ziviltechniker trotz Bedenken | Bedenken zählen auch bei Ziviltechnikern; Lesart genannt. |
| K2 `baubeginnZulaessig` | Eingabe für genehmigungsfreie Vorhaben. |
| K2 Auflagefrist sieben Tage | nur, wenn die Behörde tatsächlich abgekürzt hat. |
| K2 `behoerde_uebrige` | Docstring auf die fünf Sachen beschränkt; Abtragung (§ 13 Abs 2) unter „Nicht modelliert“. |
| K2 § 49a „erst 2018“ | berichtigt: ab 1. November 2024. |
| K3 § 20 Abs 1 Z 2, § 111, § 56 ohne Untergrenze | Docstring ergänzt, § 111 in beiden Listen, `gefaehrdungsbereichZum` vor dem 22. November 2003 `none`. |
| K3 Rechtsprechung | Abschnitt in jedem Modul mit den Suchen. |
| K4 | Anführungszeichen, alter § 53, Bescheinigung nach dem Antrag. |
