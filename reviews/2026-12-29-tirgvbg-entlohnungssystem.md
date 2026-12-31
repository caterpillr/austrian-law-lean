# Semantisches Review: G-VBG 2012 Tirol, Entlohnungsschema Gesundheit und Sozialbetreuung und Zulagen der Kinderbetreuung

29. Dezember 2026. Geprüft: `AustrianLawLean/TirGVBG/{Erfahrungsanstieg,Stufenwechsel,Kinderbetreuungszulagen,Jahreszuwendung}.lean`
und `AustrianLawLean/Fragen/TirGVBGEntlohnungssystem.lean` gegen die §§ 45a, 107, 108, 115, 117, 121 bis 125, 127 bis 130a, 138,
139, 158, 159 G-VBG (zuerst ohne Code beantwortet). Keine Rechtsauskunft.

Die Antworten der neun Fragen, die Tabellenbeträge der §§ 107 und 108, die Stufenfolge des § 123 Abs 1, die Termine am 31. März
und 1. April, die Anteile des § 128 Abs 2 und 3, § 129 und die Frist des § 138 Abs 3 stimmen mit der eigenen Lesung überein.

## Klasse 1: falsches Ergebnis

### 1.1 `Erfahrungsanstieg.aufzahlungAb`: zehn oder mehr angerechnete Jahre

`TirGVBG/Erfahrungsanstieg.lean`, Zeile 167. Sind die zehn Jahre schon bei der Anstellung durch angerechnete Zeiten erreicht,
rechnet die Funktion den Monatsersten nach dem rechnerischen Jahrestag, auch wenn er vor der Anstellung liegt.
Nachgerechnet: `aufzahlungAb ⟨2026,3,15⟩ 144 = none` (richtig: Aufzahlung schon zu Beginn des Dienstverhältnisses, spätestens
ab 1. April 2026), `aufzahlungAb ⟨2040,1,1⟩ 240 = some ⟨2030,1,1⟩` (zehn Jahre vor der Anstellung).
§ 122 Abs 4 setzt ein Dienstverhältnis voraus; vor seinem Beginn gebührt nichts.

**Behebung:** den späteren von `naechsterMonatserste (beginn.plusJahre 10)` und `naechsterMonatserste anstellung` nehmen
(Anstellung an einem Ersten: dieser Tag; Lesart nennen), die 2026-Grenze auf das Ergebnis anwenden; je ein Beispiel mit 120 und
144 Monaten.

### 1.2 `Stufenwechsel.Gruende`: § 130 Abs 2 lit d ist mit „insbesondere“ offen

`TirGVBG/Stufenwechsel.lean`, Zeilen 237 bis 295. Lit d lautet „die Gründe für die Verwendungsänderung zu vertreten hat,
insbesondere wenn“ Z 1 oder Z 2. `vertreten` kennt nur Z 1 und Z 2. Hat die Person die Änderung aus einem anderen Grund zu
vertreten (etwa weil sie eine für die Stelle nötige Berufsberechtigung durch eigenes Verhalten verliert), gibt es kein Feld
dafür: `rueckstufungZulaessig` sagt `nein`, `entgeltNachRueckstufung` gibt `.bedingt` statt des neuen Entgelts und
`wahrungBleibt` `ja`.

**Behebung:** Pflichtfeld `sonstigerVertretbarerGrund : Wertung` in `Gruende`, in `vertreten` mit `Wertung.oder` verknüpft,
in `musterOhneGrund` auf `.nein`; ein Satz mit diesem Feld auf `.ja`.

## Klasse 2: irreführende Aussage

### 2.1 Befund „Die Höherstufung verschiebt den Stichtag nie nach vorne“

`TirGVBG/Stufenwechsel.lean`, Zeile 62, und Docstring-Kontext von `hoeherstufung_nie_frueher`. Der Satz gilt nur für
`verschobenerStichtag`. § 128 Abs 1 letzter Satz (`neuerStichtag`) kann den Stichtag nach vorne legen: alter Stichtag
1. März 2030 (Anstellung mit langer Erfahrungszeit), Höherstufung am 1. März 2026:
`neuerStichtag ⟨2026,3,1⟩ (verschobenerStichtag ⟨2030,3,1⟩ 0 0) = some ⟨2026,3,1⟩`, vier Jahre früher.

**Behebung:** Befund auf „Die Anrechnung nach § 128 Abs 1 lit a und b verschiebt den Stichtag nie nach vorne; die Sonderregel
für die Stufe 1 (letzter Satz) kann es“ ändern und das Beispiel als `example` aufnehmen.

### 2.2 Überführte und Wechsler nach § 45a: anderer Stichtag, andere Aufzahlungsregel

`TirGVBG/Erfahrungsanstieg.lean`, `stichtag` (Zeile 121) und `aufzahlungAb`. § 159 Abs 2 zieht „abweichend vom § 122 Abs. 4
und § 123 Abs. 2“ den bisherigen Vorrückungsstichtag heran, § 45a Abs 2 „abweichend von § 123 Abs. 2“ ebenso. Der Modulkopf
führt § 159 als Fassung und sagt, das Schema gelte für Übergeführte, erwähnt die Abweichung aber nirgends. Zu § 45a steht nur
der Hinweis zur Aufzahlung (§ 122 Abs 5). Wer `stichtag` oder `aufzahlungAb` für Übergeführte aufruft, bekommt ein Ergebnis
nach der falschen Regel.

**Behebung:** in beiden Docstrings „nicht für Übergeführte (§ 159 Abs 2)“, bei `stichtag` auch „nicht für Wechsler nach § 45a
Abs 2“; unter „Nicht modelliert“ Einträge für `p159/abs2` und § 45a Abs 2.

### 2.3 Teilzeit bei den Dienstzulagen: „das Gesetz sagt an dieser Stelle nichts“

`TirGVBG/Kinderbetreuungszulagen.lean`, Zeile 47. § 49 G-VBG gibt nicht Vollbeschäftigten den ihrer Wochendienstzeit
entsprechenden Teil des Monatsentgelts; § 37 nennt die Dienstzulagen nach §§ 107 und 108 als Zulagen und zählt sie dem
Monatsentgelt zu, soweit Ansprüche danach bemessen werden. Das Schweigen „an dieser Stelle“ führt in die Irre; § 49 fehlt auch
im Modulkopf.

**Behebung:** „Teilzeit: § 49 (entsprechender Teil des Monatsentgelts) mit § 37 ist nicht modelliert; die Beträge gelten für
Vollbeschäftigte.“ Dasselbe „bei Vollbeschäftigung“ in der Antwort von `frage_integrationszulage`.

### 2.4 Abschnitt „Rechtsprechung“ in allen vier Köpfen gleich

`TirGVBG/Jahreszuwendung.lean`, Zeile 22: Der Kopf nennt Abfragen zu §§ 107, 108, 122, 123, 128, 130; zu § 138 wurde nicht
gesucht. Ebenso sind §§ 117 und 129 (`Stufenwechsel`) sowie §§ 124 und 125 nicht eigens abgefragt.

**Behebung:** je Kopf die tatsächlich abgefragten Paragraphen nennen und „§ 138 (bzw. §§ 117, 129; §§ 124, 125) nicht eigens
abgefragt“ dazuschreiben.

## Klasse 3: kleiner

### 3.1 „In jeder Stufe“ nur für Stellvertreter bewiesen

`leitung_monoton_gruppe` und `ki1_mehr` setzen `s = 1 ∨ s = 11 ∨ s = 16`, `integration_ki1_mehr` `s = 1 ∨ s = 6 ∨ s = 12`;
Docstrings und Befund sagen „in jeder Stufe“. **Behebung:** Hypothese `1 ≤ s` und Beweis über die drei Fälle der Spalte.

### 3.2 `sonstigeMonate`: zwei Kinder

`erziehung` wird auf 24 Monate gedeckelt; § 125 lit c gilt je Kind. Mit zwei Kindern nacheinander ergibt
`sonstigeMonate 0 0 0 0 48 = 24` statt 48. „hier für ein Kind“ steht nur im Docstring. **Behebung:** `erziehung : List Nat`,
je Eintrag `min · 24` (Überschneidungen bleiben nach § 124 Abs 3 vorausgesetzt).

### 3.3 Grenzfall zu § 128 Abs 1 letzter Satz fehlt

`neuer_stichtag_grenze` prüft die Grenze nicht; das zweite Beispiel (Stichtag gleich Tag) unterscheidet die beiden Zweige
nicht. Das Prüfblatt nennt einen Grenzfall „genau zwei Jahre“, den kein Satz enthält. **Behebung:**
`neuerStichtag ⟨2026,1,1⟩ ⟨2026,3,31⟩ = some ⟨2026,3,31⟩` und `neuerStichtag ⟨2026,1,1⟩ ⟨2026,4,1⟩ = some ⟨2026,1,1⟩`.

## Klasse 4: Prosa

* `TirGVBG/Erfahrungsanstieg.lean`, „Geltungsbeginn“: „Funktionen mit Datum geben für Tage davor `none`“ trifft auf
  `stichtag`, `terminStufe` und `dienstzeitAb` nicht zu. **Behebung:** die Funktionen nennen (`stufeAm`, `fristenGewahrt`,
  `aufzahlungAb`).
* `Jahreszuwendung.anteilCent` gibt auch für 365 Tage `none`, obwohl dann Abs 1 die volle Zuwendung gibt. **Behebung:** im
  Docstring „nur für Jahre ohne durchgehenden Anspruch; sonst `zuwendungCent`“.

## Prüfblatt

Nachgelesen: § 116, § 130a, § 140 („kein Einfluss“ bzw. „nicht modelliert“): zutreffend. § 49 fehlt im Prüfblatt (2.3). Die
Abfrage „Norm G-VBG Tir 2012 § 130, Justiz: 0 Treffer“ ist durch die gespeicherte Trefferliste gedeckt, ebenso die 6 Treffer
der Wortsuche „Modellstelle Vertragsbedienstete“. Die ebenfalls gespeicherte LVwG-Wortsuche
„Gemeinde-Vertragsbedienstetengesetz“ (5 Treffer, laut Kurzinformation anderer Gegenstand; Entscheidungen nicht gelesen) steht
nicht im Prüfblatt.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1.1 Aufzahlung vor der Anstellung | `aufzahlungAb` nimmt den späteren von Zehnjahrestag und Monatsersten ab Anstellung; `aufzahlung_nicht_vor_anstellung` |
| 1.2 „insbesondere“ in § 130 Abs 2 lit d | Feld `Gruende.sonstigerVertretbarerGrund`; `anderer_vertretbarer_grund` |
| 2.1 Befund zur Höherstufung | Befund auf die Anrechnung beschränkt, Sonderregel für Stufe 1 genannt |
| 2.2 Übergeführte und Gewechselte | In Docstrings von `stichtag`, `aufzahlungAb` und unter „Nicht modelliert“ genannt |
| 2.3 Teilzeit bei Zulagen | „Nicht modelliert“ nennt §§ 37 und 49; die Frage sagt „voller Betrag“ |
| 2.4 Rechtsprechung je Modul | Je Kopf steht, was abgefragt wurde und was nicht |
| 3.1 nur Stichproben je Stufe | `leitung_monoton_gruppe`, `ki1_mehr`, `integration_ki1_mehr` für jede Stufe ab 1 |
| 3.2 zwei Kinder | `sonstigeMonate` nimmt je Kind einen Eintrag |
| 3.3 Zwei-Jahres-Grenze | `zwei_jahres_grenze` |
| 4.1 „geben none“ | Kopf nennt die Funktionen |
| 4.2 `anteilCent` | Docstring: nur für Jahre ohne durchgehenden Anspruch |
