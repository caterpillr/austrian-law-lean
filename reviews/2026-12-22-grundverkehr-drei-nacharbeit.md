# Semantische Gegenprüfung: Grundverkehr Salzburg, Steiermark, Vorarlberg

Geprüft: `AustrianLawLean/SbgGVG/Genehmigung.lean`, `AustrianLawLean/StmkGVG/Genehmigung.lean`,
`AustrianLawLean/VGVG/Genehmigung.lean`, `AustrianLawLean/Fragen/GrundverkehrDrei.lean` gegen die Normtexte im
RIS-Zwischenspeicher (auch die dort liegenden Gesamtfassungen, für VGVG §§ 3 und 9 und StGVG § 4). Ohne neue RIS-Abfrage
und ohne Build; die Gegenbeispiele folgen unmittelbar aus den Definitionen.

## Klasse 1: falsche rechtliche Aussage

### 1.1 VGVG § 9 (Ausnahmen) fehlt ganz

`VGVG/Genehmigung.lean`, `genehmigungspflicht4`, `auslaenderPflicht`; `Fragen/GrundverkehrDrei.lean`, `frage_vbg_nachbar`.

§ 9 Abs 1: „Der grundverkehrsbehördlichen Genehmigung oder einer Erklärung bedürfen nicht Rechtserwerbe“ u. a.
a) zwischen Verwandten oder Verschwägerten in gerader Linie und Geschwistern (samt Ehegatten), Onkel/Tante und
Neffe/Nichte (wenn gesetzlicher Erbe), b) zwischen Ehegatten bzw. eingetragenen Partnern, c) von Todes wegen durch nächste
Angehörige, e) bestimmte Ferien-Bestandverträge bis drei Jahre, f bis k) öffentliche Anlagen, Bodenreform, Bergbau,
Liegenschaftsteilungsgesetz, l) Eigentum an unbebauten land- oder forstwirtschaftlichen Grundstücken bis höchstens 300 m²
(bei bewilligter Teilung).

Gegenbeispiele: `genehmigungspflicht4 true true false .eigentum = true` auch für die Übergabe des Ackers an das eigene Kind
oder den Ehegatten; `auslaenderPflicht` mit `.eigentum` = `ja` für den ausländischen Ehegatten. Beides ist nach § 9 Abs 1
falsch. § 9 steht weder in den Dokumentnummern noch unter „Nicht modelliert“. `frage_vbg_nachbar` antwortet unbedingt „Ja“
(falsch etwa bei 300 m² nach lit l).

Behebung: § 9 mit Dokumentnummer und Zitat aufnehmen; die aus Tatsachen entscheidbaren Fälle (Verhältnis, 300 m²) als
Eingaben, den Rest als `ausnahme9 : Wertung` in beide Pflichtfunktionen (Ergebnistyp von `genehmigungspflicht4` dann
`Wertung`). § 9 Abs 2 nennen. Die Frage um die Annahme „keine Ausnahme des § 9“ ergänzen.

### 1.2 VGVG § 3 (Gleichbehandlung mit Inländern) fehlt ganz

`auslaenderPflicht`, `auslaender8`, `frage_vbg_pfand`.

§ 3 Abs 1 und 2: Die Regeln über den Ausländergrunderwerb gelten nicht für Personen und Gesellschaften in Ausübung der
Unionsfreiheiten (lit a bis e, Kapitalverkehr: im EU/EWR-Raum ansässig) und nicht bei staatsvertraglicher
Gleichstellung. Das Modul setzt nur „Ausländer im Sinne des § 2“ voraus; das sind auch alle Unionsbürger.

Gegenbeispiele: Eine Deutsche, die in Ausübung der Niederlassungsfreiheit ein Haus kauft: Modell `ja`, Gesetz keine
Genehmigung nach § 7. `frage_vbg_pfand`: Eine Bank mit Sitz in Deutschland ist nach § 2 Ausländerin und nach § 3 Abs 1
lit e ausgenommen; die Antwort ist dann „Nein“, nicht „Offen“.

Behebung: Eingabe `gleichgestellt : Wertung` (§ 3) in `auslaenderPflicht` und `auslaender8`; in den Fragen die Annahme
„keine Gleichstellung nach § 3 (Drittstaat)“ ausdrücklich nennen. § 8 Abs 2 ersetzt § 3 nicht (dort geht es nur um die
Voraussetzungen).

## Klasse 2: Modell weicht ab oder führt irre

### 2.1 VGVG § 4 Abs 1 lit d: „landwirtschaftlichen Betrieben“

`genehmigungspflicht4`, Zweig `_ => landForstlich`. Gegenbeispiel: `genehmigungspflicht4 true false false .pachtBetrieb =
true` (Pacht eines rein forstwirtschaftlichen Betriebs). Das Gesetz nennt nur „das Pachtrecht an landwirtschaftlichen
Betrieben“. Behebung: eigener Zweig `.pachtBetrieb => landForstlich && landwirtschaftlich`, mit Beispiel.

### 2.2 StGVG § 8 Abs 4: nur „landwirtschaftliche Grundstücke“

`StmkGVG/Genehmigung.lean`, `Pruefung`, `pachtfall`, `pachtfall_traegt`. Der Text verlangt „die landwirtschaftlichen
Grundstücke … im Rahmen desselben landwirtschaftlichen Betriebes“. Eine Eingabe dafür fehlt. Gegenbeispiel: seit zehn
Jahren gepachteter Wald, alle übrigen Merkmale erfüllt: `genehmigung = some ja`. Behebung: Pflichtfeld oder Wertung
`landwirtschaftlich` in `pachtfall`; Docstring von `zehnJahrePacht` ergänzen.

### 2.3 „Unter Lebenden“ fehlt (S.GVG § 7 Abs 1, StGVG § 2)

`zustimmungspflicht`, `wirksamkeitGehemmt` (Salzburg) und `genehmigungspflicht` (Steiermark) haben keine Eingabe dafür und
keine ausgewiesene Annahme. Gegenbeispiel: ein Vermächtnis eines Ackers gibt als `.eigentum` `ja`; § 7 gilt nur für „Unter
Lebenden abgeschlossene Rechtsgeschäfte“ (Erwerb von Todes wegen: eigene Regeln, S.GVG §§ 38 ff, StGVG §§ 38 ff).
Behebung: Feld `unterLebenden : Bool` (oder ausdrückliche Annahme im Kopf und im Docstring von `Geschaeft`, samt „Nicht
modelliert“).

## Klasse 3: Prosa sagt mehr, oder Eingaben fehlen

### 3.1 StGVG § 4 (persönlicher Geltungsbereich) nicht genannt

Der Abschnitt gilt für Inländer und gleichgestellte EU/EWR-Ausländer (§ 4). Weder Kopf noch „Nicht modelliert“ nennen das;
`imGeltungsbereich` nennt nur § 3. Für eine Drittstaatsangehörige als Erwerberin wendet das Modell §§ 5 bis 8 an.
Behebung: § 4 im Docstring von `imGeltungsbereich` und im Kopf nennen; in `frage_stmk_pacht` und `frage_stmk_antrag` als
Annahme.

### 3.2 StGVG § 7 Abs 1: Postlauf

`antragsfrist vertrag eingang`, `beispiel_antrag_zu_spaet`. Nach § 33 Abs 3 AVG wird der Postlauf nicht in die Frist
eingerechnet. Ein am 9. April 2027 zur Post gegebener, am 13. April eingelangter Antrag wäre rechtzeitig, das Modell sagt
bei `eingang` = 13. April `nein`. Behebung: Parameter als Tag der Einbringung (bei Postsendung: Aufgabe) benennen und unter
„Lesarten“ oder „Nicht modelliert“ festhalten.

## Klasse 4: Kleines

* `StmkGVG`, `Geschaeft.landForstlich` und „Nicht modelliert“: Die Begriffsbestimmung steht in § 4a, nicht in § 2 (§ 2 ist
  der sachliche Geltungsbereich).
* `StmkGVG`, `Pachtdauer.befristet`: `tage` ist nicht begrenzt; `befristet 19 500` gibt `nein`, obwohl mehr als 20 Jahre.
  Außerdem fehlt unter „Lesarten“, dass die unbefristete Pacht `offen` bleibt.
* `StmkGVG`, `wesentlich`: Dieselbe Fläche dient für „mindestens 2 ha“ und das Drittel; dass beim Drittel Almflächen auch
  beim Pachtgrundstück nicht zählen, steht nicht am Feld `pachtflaecheM2`.
* `SbgGVG`, `Pruefung.landwirtBereit`: § 9 Abs 1 Z 8 lit b nennt „Land- oder Forstwirt“, der Docstring nur den Landwirt.
* `VGVG`, `grundVoraussetzung`: Im nicht modellierten Fall des § 6 Abs 1 lit c zweiter Teil (Gemeinde, sieben Jahre) kann
  `nein` herauskommen. Besser ein Hinweis am Docstring oder eine Eingabe, die dort die Abwägung ausschaltet.
* Fehlende Beispiele: S.GVG `gebaeude = true` bei kleiner Fläche (§ 7 Abs 1 Z 4 lit b); StGVG Genehmigung allein über
  `abs1Z2`, Art `.sonstige`, § 6 Abs 1 Z 1, 2, 4; VGVG `ja` allein über § 6 Abs 1 lit c.
* Rechtsprechung: OGH und VfGH wurden in keinem der drei Module abgefragt, in der Steiermark blieb ein LVwG-Treffer
  ungelesen. Die Köpfe sagen das teilweise; „Keine Entscheidung gefunden“ trägt nur für die genannten Abfragen.

## Ohne Befund

Flächen- und Fristgrenzen (0,5 ha, 0,1 ha, 2 ha und 20 Jahre, 3 000 m², 2 ha und ein Drittel, 10 Jahre, weniger als fünf
Jahre), die Liste des § 9 Abs 2 S.GVG, die beiden Lesarten zu VGVG § 6 Abs 1 lit a und § 7 Abs 1 lit f sowie zu StGVG § 8
Abs 1 Z 1, `none` in `genehmigung`. Die Antworten der Fragen zu Salzburg und zur steirischen Pacht folgen aus Modell und
Gesetz (vorbehaltlich 3.1); alle Antworten beginnen mit Ja, Nein oder Offen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1.1 VGVG § 9 | `Ausnahme`, `ausnahme9` (lit a, b, l aus Tatsachen, lit c bis k als Wertung) in `genehmigungspflicht4` und `auslaenderPflicht`; `beispiel_ausnahme9`; § 9 Abs 2 unter „Nicht modelliert“; Frage mit Annahme. |
| 1.2 VGVG § 3 | Feld `gleichgestellt` in `auslaenderPflicht` und `auslaender8`, Satz `gleichgestellt_frei`; Frage zum Pfandrecht nennt Drittstaat. |
| § 4 Abs 1 lit d | nur landwirtschaftliche Betriebe (`beispiel_pflicht4`). |
| § 8 Abs 4 StGVG | Tatsache `landwirtschaftlicheGrundstuecke`, `beispiel_wald`. |
| unter Lebenden | als Annahme an `Geschaeft` (S.GVG, StGVG) und unter „Nicht modelliert“. |
| § 4 StGVG | Feld `inlaenderOderGleichgestellt`; außerhalb des Geltungsbereichs gibt `genehmigungspflicht` `none`. |
| Postlauf | Parameter `einbringung` mit Hinweis auf § 33 Abs 3 AVG. |
| Klasse 4 | § 4a statt § 2, Pachtdauer und unbefristete Pacht, Almflächen, Land- oder Forstwirt, Gemeinde-Fall der lit c, fehlende Beispiele, OGH und VfGH als nicht abgefragt genannt. |
