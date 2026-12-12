# Review: Baurechtsgesetz (BauRG §§ 1, 3, 4, 5, 7, 9, 13, 15 bis 18; § 1374 ABGB)

Datum: 13. 12. 2026. Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, unabhängig vom Autor.

Geprüft: `AustrianLawLean/BauRG/Bestellung.lean`, `AustrianLawLean/BauRG/Erloeschen.lean`,
`AustrianLawLean/BauRG/Wert.lean`, `AustrianLawLean/Fragen/Baurecht.lean`, dazu der neue Eintrag in `site/befunde.md`
und die Zeilen in `site/module.md`.

Quellen: Die abgelegten RIS-Ausgaben (Normtexte §§ 1 bis 21 BauRG, Fassung 13. 12. 2026; Rechtssätze zu `BauRG §4`,
`BauRG §3`, `BauRG §9`) habe ich gelesen. Über das Gate selbst nachgelesen: § 7 BauRG (geltend und Fassung vom
31. 12. 1977, `NOR40253589`: dort noch „§§ 230 und 1374 a. b. G. B.“), § 4 und § 5 BauRG in der Fassung vom 30. 6. 1990
(`NOR12023175`, `NOR12023176`: noch ohne Absatzgliederung), § 16 BauRG in der Fassung vom 1. 1. 1950 (gleichlautend),
§ 1374 ABGB (`NOR40013404`), die Judikatur `BauRG` (Justiz, alle 39 Treffer mit Normenliste), `BauRG §1 Abs3` (Justiz,
mit Text), `BauRG §16` (VwGH, 0 Treffer) und die Volltextsuche „Baurechtsgesetz Hundertstel“ (VwGH, 0 Treffer). Die
Module bauen mit `--wfail`.

## Ergebnis in Kürze

* Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung): **keine**. Nachgerechnet in beide Richtungen: § 3 Abs 1
  (zehn und hundert Jahre, `Datum.le` beidseitig inklusiv, passend zu „nicht weniger als“ / „nicht mehr als“), § 4 Abs 2
  (`2 ≤ n`), § 13 (drei Monate inklusiv, Klemmregel 30. 11. auf 28. 2. wie § 903 ABGB), § 7 (`2 · belastung ≤ wert` für
  „nicht … übersteigt“, `≤ 12` Monate), § 9 Abs 2 (`bauwert / 4` abgerundet, `4E ≤ B < 4E + 4`), § 16 (`(m + 6) / 12`:
  5 Monate 0, 6 Monate 1, 17 Monate 1, 18 Monate 2), § 17 (`< 120` für „weniger als zehn Jahren“, `≤ 540` für „höchstens
  fünfundvierzig“, darüber Fünfzehnfaches).
* Klasse 2: **keine**.
* Klasse 3: **drei** Funde.
* Klasse 4: **zwölf** Funde.

Die Normzitate in den Dateiköpfen sind wörtlich (das RIS-„aufeindanderfolgende“ in § 4 Abs 2 ist richtig übernommen,
Auslassungen in § 16 mit „[…]“). Die Inkrafttretensangaben (§§ 4, 5 seit 1. 7. 1990, § 7 seit 1978, § 13 seit
1. 5. 2012 nach § 21) passen zu den Altfassungen. Alle acht Rechtssätze (RS0052489, RS0118459, RS0118460, RS0052476,
RS0129004, RS0052450, RS0103290, RS0108048) sind mit Geschäftszahl und ECLI-Jahr richtig angegeben und, soweit wörtlich
zitiert, wortgetreu; die Paraphrase von RS0103290 lässt nur die Zustimmung der dinglich Berechtigten weg (steht unter
„Nicht modelliert“). Zur Zuordnung von RS0118459 in `Erloeschen` siehe 4.4.

---

## Klasse 3: überzogene Behauptungen, übersehene Teile

### 3.1 RS0118460 Satz 1: Eine weitere Kündigungsmöglichkeit hindert die Verbücherung schon, bevor ihr Gewicht feststeht

* **Datei:** `AustrianLawLean/BauRG/Bestellung.lean`, Feld `Bestellung.weitererBeendigungsgrund` (Z. 135 bis 138),
  `zulaessig` (Z. 197 bis 202), Kopf Z. 45 bis 50.
* **Behauptung:** Das Feld fragt, ob eine Kündigungs- oder Verwirkungsmöglichkeit über § 4 Abs 2 hinaus vereinbart ist,
  „die das Gewicht des § 4 Abs 2 nicht erreicht“; `offen` heißt „unentschieden“, und `zulaessig` liefert dann `offen`.
* **Beleg:** RS0118460 (5 Ob 152/03v, 5 Ob 174/25m) sagt zweierlei: „Jede in einem Baurechtsvertrag vereinbarte, über
  den Tatbestand des § 4 Abs 2 BauRG hinausgehende Kündigungsmöglichkeit ist zunächst einmal als unzulässig zu betrachten
  und verhindert damit die Verbücherung des Baurechts.“ und erst danach „Ob vereinbarte Kündigungsgründe das Gewicht …
  erreichen, kann jedoch nur vom Streitrichter beurteilt werden.“ Für die Bestellung, die nach § 5 Abs 1 erst mit der
  Eintragung entsteht, steht also schon aus der *Tatsache*, dass eine solche Klausel vereinbart ist, das
  Eintragungshindernis fest; offen bleibt nur die materielle Wirksamkeit im Streitverfahren. Das Modell vermischt beide
  Fragen in einer `Wertung` (Kernlogik-Regel „Tat- und Rechtsfrage getrennt“) und meldet `offen`, wo das
  Grundbuchsgericht nach dem Rechtssatz abweisen muss.
* **Gegenbeispiel:** `{ muster with weitererBeendigungsgrund := .offen }`: Vertrag mit Kündigungsrecht des
  Grundeigentümers bei vertragswidriger Nutzung, Gewicht ungeklärt. `zulaessig` = `offen`; nach RS0118460 Satz 1 ist das
  Baurecht so nicht zu verbüchern (nach RS0052489 Satz 3 wäre die Klausel überdies gerade nicht gültig: „Andere Interessen
  des Grundeigentümers, etwa die vertragsgemäße Errichtung und Nutzung des Gebäudes, können eine Verwirkungsklausel oder
  Kündigungsklausel nicht gültig machen.“).
* **Vorschlag:** Ein Tatsachenfeld `weitereKuendigungVereinbart : Bool` (feststehend, führt zu einem Mangel
  „nicht verbücherungsfähig“, RS0118460 Satz 1) und die `Wertung` „erreicht das Gewicht des § 4 Abs 2“ nur für die
  materielle Wirksamkeit (Streitrichter, RS0118460 Satz 3); im Docstring von `zulaessig` sagen, welche der beiden Fragen
  das Ergebnis beantwortet. Dazu RS0118461 (5 Ob 152/03v, 5 Ob 122/12w, 9 Ob 32/19z, 5 Ob 174/25m, liegt in der
  abgelegten Judikatur) in den Kopf: dieselbe Gewichtsschranke gilt auch für Kündigungsvereinbarungen „zugunsten des
  Baurechtsnehmers“, die das Feld bisher nicht erkennbar mitmeint.

### 3.2 § 7: „gleichmäßige“ Raten und die Annuitäten-Alternative fehlen, ohne dass das deklariert ist

* **Datei:** `AustrianLawLean/BauRG/Erloeschen.lean`, `pfandsicherheitErfuellt` (Z. 163 bis 169); „Nicht modelliert“
  Z. 55 bis 56.
* **Behauptung:** Docstring: (2) „die Raten in Zeitabschnitten von höchstens einem Jahr … fällig sind“; die Funktion
  beantworte, „ob sie [die Bedingungen] erfüllt sind“.
* **Tatsächlich:** § 7 verlangt „durch die vereinbarten Annuitäten oder durch **gleichmäßige** in Zeitabschnitten von
  höchstens einem Jahre fällige Ratenzahlungen“. Die Gleichmäßigkeit prüft das Modell nicht, und die Annuitäten-Variante
  ist weder Eingabe noch unter „Nicht modelliert“. `pfandsicherheitErfuellt .lax 10000000 20000000 12 …` liefert `true`
  auch für einen Tilgungsplan mit einer kleinen Monatsrate und einer großen Schlussrate, den § 7 nicht deckt; die Funktion
  meldet also „erfüllt“, wo eine Voraussetzung nicht geprüft ist (ehrliche Ergebnistypen).
* **Vorschlag:** Pflichtfeld `gleichmaessig : Bool` (bzw. Art der Tilgung `annuitaeten | gleichmaessigeRaten | sonstige`)
  in die Bedingung aufnehmen oder den Namen auf `…TeilbedingungenErfuellt` ändern und die fehlende Voraussetzung unter
  „Nicht modelliert“ nennen.

### 3.3 § 4 Abs 2: „aufeinanderfolgende“ Jahre gehen in der Eingabe verloren

* **Datei:** `AustrianLawLean/BauRG/Bestellung.lean`, Feld `verfallNachJahren` (Z. 125 bis 127), `verfallZulaessig`
  (Z. 155 bis 159); `AustrianLawLean/BauRG/Erloeschen.lean`, `verzugsfolge` (Z. 113 bis 121), Befund Z. 44 bis 46.
* **Behauptung:** Das Feld zählt, „wenn der Bauzins für mindestens so viele volle Jahre rückständig ist“; die *Lesart*
  nennt nur „in vollen Jahren“.
* **Tatsächlich:** § 4 Abs 2 verlangt einen Rückstand „für wenigstens zwei aufeindanderfolgende Jahre“ (RS0052489
  ebenso „aufeinanderfolgende“). Eine Klausel „Erlöschen, wenn insgesamt zwei Jahresbauzinse rückständig sind“ (über
  verschiedene, nicht aufeinanderfolgende Jahre) ist nach dem Feld-Docstring `some 2` und damit zulässig; ebenso zählt
  `verzugsfolge (some 2) 2` jeden Rückstand von zwei Jahren als Löschungstitel, auch wenn die Jahre nicht
  aufeinanderfolgen.
* **Vorschlag:** In beiden Docstrings „aufeinanderfolgende volle Jahre“ schreiben und eine Klausel, die nicht auf
  aufeinanderfolgende Jahre abstellt, als eigenen Fall (Mangel `verfallsklausel`) führen, etwa
  `verfallNachJahren : Option (Nat × Bool)` mit `aufeinanderfolgend`, oder ausdrücklich unter „Nicht modelliert“.

---

## Klasse 4: kleinere Unschärfen

### 4.1 Spannung zwischen § 4 Abs 2 („nur“) und RS0118460 / RS0118461 fehlt im Kopf

* **Datei:** `AustrianLawLean/BauRG/Bestellung.lean`, Kopf (kein Abschnitt `## Spannungen`).
* **Beleg:** Wortlaut § 4 Abs 2: „kann **nur** für den Fall vereinbart werden, daß der Bauzins für wenigstens zwei …
  Jahre rückständig bleibt“; RS0052489 (1993): „Daher ist dies auch der **einzige** Grund …“. Dagegen RS0118460 (2003,
  zuletzt 5 Ob 174/25m): „Damit ist aber nicht gesagt, dass nicht wichtige Auflösungsgründe die Bestandsgarantie des § 4
  BauRG beseitigen können“, und RS0118461: Auflösungsvereinbarungen sind vereinbar, „als die vereinbarten Gründe an Gewicht
  den in § 4 Abs 2 BauRG normierten Erlöschungsgrund erreichen“. Beide Linien werden in derselben Entscheidung von 2025
  fortgeschrieben.
* **Vorschlag:** Eintrag nach AGENTS.md Abschnitt 4 Punkt 8 (Art: Ergänzung bzw. Höchstgericht), Modell: das Feld
  `weitererBeendigungsgrund` folgt RS0118460 (siehe 3.1).

### 4.2 § 1 Abs 3 ohne die Rechtsprechung, die ihn auslegt (RS0134681)

* **Datei:** `AustrianLawLean/BauRG/Bestellung.lean`, Feld `nurTeilEinesGebaeudes` (Z. 128 bis 129), Kopf Z. 33 bis 34
  („Gelesen sind die Rechtssätze zu § 4 und § 3“).
* **Beleg:** RS0134681 (3 Ob 220/23h, 31. 1. 2024, über das Gate mit Text gelesen; ECLI beim Einpflegen aus dem RIS übernehmen):
  „Gemäß § 1 Abs 3 BauRG muss Gegenstand eines zulässigen Baurechts ein selbständiges Gebäude sein. Die Abgrenzung
  zwischen selbständigem Gebäude und bloßem Gebäudeteil ist von bautechnischen und nicht von wirtschaftlichen Umständen
  abhängig.“ Das Modell führt § 1 Abs 3 als feststehende Bool-Tatsache und fragt nur nach dem „Teil eines Gebäudes
  (Stockwerk)“.
* **Vorschlag:** RS0134681 in den Kopf; im Feld-Docstring sagen, dass die Eingabe das Ergebnis der bautechnischen
  Abgrenzung ist (oder eine `Wertung` daraus machen, falls die Abgrenzung offen sein kann).

### 4.3 „höchstens drei Cent darunter“ ist zu grob

* **Datei:** `AustrianLawLean/BauRG/Erloeschen.lean`, Befund Z. 40 bis 43, Docstring `entschaedigung_viertel` (Z. 78 bis 79).
* **Behauptung:** Die Entschädigung liege „nie über einem Viertel und höchstens drei Cent darunter“.
* **Tatsächlich:** Der Satz zeigt `4E ≤ B < 4E + 4`, also `B/4 − 1 < E ≤ B/4`: Die Entschädigung liegt **weniger als einen
  Cent** (höchstens drei Viertel Cent) unter dem Viertel; „drei“ ist der Rest `B − 4E`. Beispiel: Bauwert 7 Cent, Viertel
  1,75 Cent, Entschädigung 1 Cent, Abstand 0,75 Cent. Die Aussage ist wahr, aber so formuliert irreführend.
* **Vorschlag:** „weniger als einen Cent darunter (vier Entschädigungen bleiben höchstens drei Cent unter dem Bauwert)“.

### 4.4 Unzulässige Verfallsklausel: RS0118459 ist nicht die passende Stütze; Grammatik

* **Datei:** `AustrianLawLean/BauRG/Erloeschen.lean`, Befund Z. 46; Docstring `verzugsfolge` Z. 114.
* **Tatsächlich:** RS0118459 nennt auflösende Bedingung, unbestimmten Endtermin, Kündigungsmöglichkeiten und sanktionierte
  Veräußerungsbeschränkungen, nicht eine Verfallsklausel mit zu kurzem Rückstand. Diese widerspricht unmittelbar § 4 Abs 2
  (und RS0052489 Satz 1). „betrifft das „qualifizierte“ Zahlungsverzug“ ist ungrammatisch.
* **Vorschlag:** „(`klauselUnzulaessig`, § 4 Abs 2, RS0052489)“; „betrifft den qualifizierten Zahlungsverzug“.

### 4.5 Tagesgrenze von „Erlöschen“ nicht festgelegt: § 3 Abs 1 und § 7 hängen an verschiedenen Zählweisen

* **Datei:** `AustrianLawLean/BauRG/Bestellung.lean`, Feld `ende` (Z. 121 bis 122), Befund Z. 64 bis 66;
  `AustrianLawLean/BauRG/Erloeschen.lean`, `Lesart` (Z. 148 bis 154), `tilgungRechtzeitig`, `lesarten_unterscheiden_sich`.
* **Tatsächlich:** „Tag, an dem das Baurecht erlischt“ lässt offen, ob es mit Beginn oder mit Ablauf dieses Tages
  erlischt. `dauer_grenzen` ist mit beiden vereinbar (Ablauf und § 902 ABGB ohne den Anfangstag, oder Beginn mit
  mitgezähltem Anfangstag). Bei § 7 ist das nicht so: Erlischt das Baurecht mit **Beginn** des 1. 3. 2100, läuft das fünfte
  Jahr davor vom 1. 3. 2095 bis 29. 2. 2096; die `lax`-Lesart („spätestens am Ende des fünften Jahres“) nimmt aber eine
  letzte Rate am 1. 3. 2096 an (erster Tag des vierten Jahres). Erlischt es mit **Ablauf** des 1. 3. 2100, stimmt `lax`,
  aber `streng` („spätestens am Beginn des fünften Jahres“, fünftes Jahr ab 2. 3. 2095) weist eine Rate am 2. 3. 2095
  ab. Unter jeder Zählweise ist eine der beiden Lesarten an ihrer Grenze um einen Tag verschoben gegenüber ihrem Docstring.
* **Vorschlag:** Die Zählweise einmal festlegen (etwa „das Baurecht erlischt mit Ablauf des Tages `ende`“) und
  in `Erloeschen` die Lesarten danach formulieren (`streng`: „vor Beginn des fünften Jahres“ statt „am Beginn“). Für die
  unbelegte Lesart vor einem Issue die Websuche nach AGENTS.md Abschnitt 4 Punkt 7.

### 4.6 § 17: Restdauer in ganzen Monaten kippt die 45-Jahres-Schwelle

* **Datei:** `AustrianLawLean/BauRG/Wert.lean`, `bauzinsWertLang`, `bauzinsWert` (Z. 155 bis 164); „Nicht modelliert“
  Z. 72.
* **Tatsächlich:** § 17 Z 3 stellt auf „mehr als fünfundvierzig Jahre“ ab und kennt (anders als § 16) keine Rundung von
  Bruchteilen. Eine Restdauer von 45 Jahren und zehn Tagen ist mehr als 45 Jahre (Fünfzehnfaches); als ganze Monate
  eingegeben (540) liefert das Modell das Zehnfache. „Nicht modelliert“ sagt nur, dass die Restdauer in ganzen Monaten
  eingeht, nicht, wie ein angebrochener Monat zu behandeln ist und dass das an den Schwellen das Ergebnis ändert.
* **Vorschlag:** Für § 17 die Restdauer in Tagen oder als Datumspaar nehmen (mit `Datum.plusJahre` gegen 10 und 45 Jahre),
  oder im Docstring festhalten: „angebrochene Monate aufrunden; an den Schwellen 120 und 540 Monaten genügt ein
  angebrochener Monat für den nächsten Fall“.

### 4.7 `bauzins_sprung`: Docstring nennt einen Wert, den der Satz nicht zeigt; „9 Jahre“, „stetig“

* **Datei:** `AustrianLawLean/BauRG/Wert.lean`, `bauzins_sprung` (Z. 193 bis 198), Befund Z. 54 bis 57.
* **Tatsächlich:** Der Docstring sagt „bei 119 Monaten Restdauer die Summe (hier 11 900 000 Cent)“; der Satz zeigt nur
  `bauzinsKonstant 1200000 119 ≤ 12000000`. Der Befund spricht von „9 Jahre: Summe der Zinsen“, das Beispiel rechnet
  119 Monate (9 Jahre und 11 Monate). „Die Schwelle bei zehn Jahren ist stetig“ ist nicht bewiesen; gezeigt ist nur die
  Monotonie (`bauzins_konstant_mono`), und das nur unter der Lesart `z · monate / 12` für Z 1.
* **Vorschlag:** `= 11900000` statt `≤` beweisen, „9 Jahre und 11 Monate“ schreiben und „stetig“ durch „kein Sprung
  nach unten (bei gleichbleibendem Bauzins und der Lesart für Z 1)“ ersetzen.

### 4.8 `massgebendesEnde_hoechstes` entfaltet nur die Definition

* **Datei:** `AustrianLawLean/BauRG/Wert.lean`, Z. 219 bis 224; Befund Z. 60 bis 62.
* **Tatsächlich:** Der Beweis ist `h.2`, die letzte Konjunktion von `dauerZulaessig`. Nach dem Skill müssen solche Sätze
  als Entfaltung ausgewiesen sein. Außerdem prüft `massgebendesEnde` bei `.bedingt (some h)` nicht, ob die vertragliche
  Höchstdauer selbst innerhalb der hundert Jahre liegt.
* **Vorschlag:** Im Docstring „(entfaltet `dauerZulaessig`)“; optional ein Satz, dass bei zulässiger vertraglicher
  Höchstdauer `massgebendesEnde … (.bedingt (some h))` nicht nach `massgebendesEnde … (.bedingt none)` liegt.

### 4.9 Mangel `bauzins` wird in keinem Beispiel von `maengel` erreicht

* **Datei:** `AustrianLawLean/BauRG/Bestellung.lean`, `maengel_beispiele` (Z. 283 bis 287).
* **Tatsächlich:** Die Beispiele erreichen `dauer`, `verfallsklausel`, `gebaeudeteil`, `grundbuchskoerperteil`, nicht
  `Mangel.bauzins` (Nicht-Leerheit: jeden Ausgang erreichen). `bauzins_wertsicherung` prüft nur `bauzinsZulaessig`.
* **Vorschlag:** `maengel { muster with bauzins := some ⟨true, true, .wertGrundstueck⟩ } = [.bauzins]` ergänzen.

### 4.10 Grundlage für „kein Rechtssatz“ ist im Kopf zu schmal angegeben

* **Datei:** `AustrianLawLean/BauRG/Wert.lean`, Kopf Z. 41 bis 43; `AustrianLawLean/BauRG/Erloeschen.lean`, Kopf Z. 35 bis 36.
* **Tatsächlich:** Der Kopf nennt „„BauRG“ (39 Treffer, davon 10 angezeigt)“ und folgert „Kein Rechtssatz nennt die
  §§ 15 bis 18“. Aus zehn von 39 Treffern folgt das nicht („nicht gelesen“ ist nicht „gibt es nicht“). Die Aussage stimmt
  aber: Ich habe alle 39 Treffer (Justiz, `--anzahl 50`) mit Normenliste durchgesehen; keiner nennt §§ 7, 15, 16, 17 oder
  18, zu § 9 nur RS0108048. VwGH: `BauRG §16` 0 Treffer, Volltext „Baurechtsgesetz Hundertstel“ 0 Treffer.
* **Vorschlag:** „alle 39 Treffer durchgesehen“ und die VwGH-Abfragen mit Ergebnis in den Kopf.

### 4.11 § 16: Vorbehalt „soweit nicht das bedungene Entgelt die Grundlage … bildet“ weder modelliert noch deklariert

* **Datei:** `AustrianLawLean/BauRG/Wert.lean`, Kopf Z. 13 („[…] zunächst …“), `wertBaurecht`, „Nicht modelliert“
  Z. 66 bis 75; `AustrianLawLean/Fragen/Baurecht.lean`, `frage_wert`.
* **Tatsächlich:** § 16 Satz 1 beginnt: „soweit nicht das bedungene Entgelt die Grundlage der Gebührenbemessung bildet“.
  Das Zitat lässt den Halbsatz mit „[…]“ weg, und „Nicht modelliert“ nennt ihn nicht. Die Hundertstel-Regel gilt danach
  nur hilfsweise; `frage_wert` antwortet unbedingt „Nach § 16 BauRG sind es so viele Hundertstel“.
* **Vorschlag:** Den Vorbehalt unter „Nicht modelliert“ nennen und in der Antwort von `frage_wert` „wenn nicht das
  bedungene Entgelt die Grundlage bildet“ ergänzen.

### 4.12 Kleinigkeiten in Fragen und Befunden

* `AustrianLawLean/Fragen/Baurecht.lean`, `frage_entschaedigung`: Die Antwort sagt auch „das Haus fällt an den
  Grundeigentümer (§ 9 Abs 1)“. Das steht im Gesetz, ist aber nach `Erloeschen` „Nicht modelliert“ und vom Satz nicht
  gedeckt. Vorschlag: „(§ 9 Abs 1, im Modell nicht abgebildet)“ oder streichen.
* `AustrianLawLean/BauRG/Wert.lean`, Befund „Je länger, desto mehr“ (Z. 52 bis 53): Der Teil „der des Grundstücks nie zu“
  ist `wertGrundstueck_anti`, nicht `wertBaurecht_mono`; den Namen dazuschreiben.
* `AustrianLawLean/BauRG/Bestellung.lean`, Befund Z. 76 bis 78 zu `bescheinigung_spaeter_antrag`: „für jedes spätere
  Antragsdatum gilt: … war sie es auch bei jedem früheren Antrag“ ist verdreht formuliert, und der Satz gilt nur für
  gültige Kalendertage. Vorschlag: „Ist die Bescheinigung bei einem Antrag aktuell, war sie es bei jedem früheren Antrag
  ab ihrem Datum auch (gültige Kalendertage)“.

---

Nicht beanstandet (ausdrücklich geprüft): `zulaessig` folgt der Regel „feststehend schlägt offen“
(`mangel_schlaegt_offen` gilt bei jeder Wertung), `zulaessig_ja_gdw` und `zulaessig_monoton` sagen, was der Docstring
sagt; keine stillen Voreinstellungen in `Bestellung` und `Bauzins`; `verfallZulaessig` rundet durch die Eingabe in
vollen Jahren zugunsten der Unzulässigkeit (23 Monate ergeben `some 1`, unzulässig); `wert_summe`,
`wertBaurecht_le`, `durchschnitt_konstant` und `lesartStreng_impl_lax` beweisen, was die Befunde sagen; die Fragen
`frage_dauer`, `frage_bauzins_wertsicherung` und `frage_verzug` sind richtig beantwortet; der Eintrag in
`site/befunde.md` sagt nicht mehr als die Sätze.

Keine Rechtsauskunft. Siehe README.

---

## Erledigung

| Punkt | Was getan wurde |
|---|---|
| 3.1 | Nicht aufgespalten: RS0118460 Satz 1 ist mit „zunächst einmal“ eine Vermutung, Satz 3 überlässt das Gewicht dem Streitrichter; das Modell liest das als `Wertung` (Lesart, im Kopf unter „Spannungen“ ausgewiesen). RS0118461 in den Kopf aufgenommen, Feld meint auch Vereinbarungen zugunsten des Baurechtsnehmers. Aufspaltung unter „Nicht modelliert“. |
| 3.2 | `pfandsicherheitErfuellt` hat den Parameter `tilgungswieVorgeschrieben` (Annuitäten oder gleichmäßige Raten, Tatsache); Beispiel mit `false` ergänzt. |
| 3.3 | Docstrings auf „aufeinanderfolgende volle Jahre“; Eingabe ist, ob die Klausel das verlangt; Klauseln ohne dieses Merkmal unter „Nicht modelliert“. |
| 4.1 | Abschnitt `## Spannungen` im Kopf von `Bestellung.lean`. |
| 4.2 | RS0134681 in den Kopf (sinngemäß, nicht im Volltext gelesen). |
| 4.3, 4.4 | Texte berichtigt („weniger als einen Cent darunter“; Verweis auf § 4 Abs 2 und RS0052489; Grammatik). |
| 4.5 | Als Einschränkung unter „Nicht modelliert“ (Tagesgrenze des Erlöschens); nicht behoben. |
| 4.6 | Unter „Nicht modelliert“ ausgewiesen (Schwellen bei ganzen Monaten, § 17 rundet nicht). |
| 4.7 | `bauzins_sprung` beweist jetzt `= 11900000`; Befund ohne „stetig“. |
| 4.8 | Docstring weist die Entfaltung aus. |
| 4.9 | Beispiel für `Mangel.bauzins` in `maengel_beispiele`. |
| 4.10 | Grundlage der Aussage „kein Rechtssatz“ (alle 39 Treffer) in den Köpfen genannt. |
| § 16 Satz 1 | Vorbehalt „soweit nicht das bedungene Entgelt …“ unter „Nicht modelliert“. |
