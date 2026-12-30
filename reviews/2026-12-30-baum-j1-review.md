# Review Thema J, Teil 1: Entscheidungsbäume Baubewilligung

Stand: Branch `baum-j`, Commit `41262cb48`, gegen `origin/main`. Geprüft am 30. Dezember 2026, Fassungen vom 30.12.2026.

Gelesen: die 38 Bilder `site/dot/bau-*.dot`, die Seiten `site/bauen-*-diagramm.md`, `Bauordnung/Baubeginn.lean`, die Querschnitte der neun Länder und `Bauordnung/DiagrammSteiermark.lean` als Muster. Die tragenden Paragraphen der neun Bauordnungen im Volltext. Vom Elektrizitätsrecht: WElWG §§ 5, 6, 6a und NÖ ElWG § 5.

Nichts geändert, nichts gebaut, kein Lean-Lauf. Judikatur zu den Bauordnungen nur kurz in Rechtssätzen gesucht (siehe unten).

**Ergebnis: 8 × K1, 7 × K2, 6 × K3.**

K1 = falsche Aussage oder falscher Schluss. K2 = zu weit, nicht belegt oder irreführend. K3 = klein.

## K1

### 1. Wien, Solaranlage: „Frei: sofort beginnen“, obwohl das Elektrizitätsrecht eine Anzeige oder Genehmigung verlangt

Datei: `site/dot/bau-wien-pv.dot`, Fragen `pv3`, `pv5` (auch `pv4`), Kasten `pv-frei`.

Das Bild fragt: „Braucht die Anlage nach dem Elektrizitätsrecht eine Anzeige oder Bewilligung?“ Antwort „ja“ führt zu „Frei: ohne Antrag sofort beginnen“.

Es gilt:
* WElWG 2005 § 6a Abs 5 (`LWI40017150`, Anzeigeverfahren bis 50 kW): „Nach Vorlage der vollständigen Unterlagen darf mit der Errichtung der Anlage begonnen werden“. Die Behörde kann binnen acht Wochen untersagen.
* WElWG 2005 § 5 (`LWI40018281`): „Die Errichtung, wesentliche Änderung und der Betrieb einer örtlich gebundenen Erzeugungsanlage bedürfen soweit nicht § 6a … einer elektrizitätsrechtlichen Genehmigung“. PV bis 15 kW ist ausgenommen (§ 6 Abs 1 Z 5).

Wer schadet sich: Wer eine Anlage mit 30 oder 80 kW baut. Die Person liest „ja, Anzeige nötig“, landet bei „sofort beginnen“ und baut ohne Anzeige oder Genehmigung.

Vorschlag: eigener Kasten `pv-elektro`: „Keine Baubewilligung. Aber zuerst Elektrizitätsrecht: anzeigen (bis 50 kW) oder genehmigen lassen. Netzbetreiber fragen.“ Bei `pv4` (Gewerbe- oder Abfallrecht) ebenso: „Keine Baubewilligung. Erst die Anlagengenehmigung.“

Die anderen Länder: In Oberösterreich führt die Frage richtig auf „Offen“. In Niederösterreich braucht PV bis 1 MWp von befugten Unternehmen keine Anlagengenehmigung (NÖ ElWG 2005 § 5 Abs 2, `LNO40061571`), dort kein K1.

### 2. Kärnten: Baubeginn erst ab Rechtskraft, Kasten sagt „am besten“

Dateien: alle `bau-ktn-*.dot`, Kästen `*-bew`; `Bauordnung/Baubeginn.lean` (`start`, Kärnten → `mitBewilligung`); Seite Kärnten.

Kasten: „Erst beginnen, wenn sie da ist, am besten rechtskräftig.“

K-BO 1996 § 20 Abs 1 (`LKT40015783`): „Mit der Ausführung eines Vorhabens nach § 6 darf erst mit dem Eintritt der Rechtskraft der Baubewilligung (Abänderung der Baubewilligung) begonnen werden.“

Der Autor hat § 7 Abs 4 und § 31 zitiert, § 20 aber übersehen.

Wer schadet sich: Wer mit dem frischen Bescheid beginnt. Er baut unerlaubt.

Vorschlag: „Erst beginnen, wenn sie rechtskräftig ist. Beginn binnen einer Woche melden.“ Im Modell Kärnten → `nachRechtskraft`.

### 3. Vorarlberg: Baubeginn vor Rechtskraft ist nicht erlaubt

Dateien: `bau-vbg-*.dot`, Kästen `*-bew`; `Baubeginn.lean` (`mitBewilligung`).

Kasten: „Erst beginnen, wenn sie da ist, am besten rechtskräftig.“

* Vbg BauG § 50b (`LVB40045024`) schließt die aufschiebende Wirkung nur für Bescheide nach den §§ 39 und 40 aus. Für die Baubewilligung gilt das nicht.
* VwGVG § 13 Abs 1 (`NOR40235307`): „Eine rechtzeitig eingebrachte und zulässige Beschwerde … hat aufschiebende Wirkung.“
* Folge: Solange die Beschwerdefrist läuft oder eine Beschwerde offen ist, gibt es keine ausübbare Bewilligung. Die Behörde kann die Wirkung ausschließen (§ 13 Abs 2), das ist die Ausnahme. Das ist eine Folgerung aus den beiden Sätzen; eine Entscheidung dazu habe ich nicht gesucht.

Wer schadet sich: Wer gleich nach Zustellung beginnt. Ein Nachbar erhebt Beschwerde, der Bau war unerlaubt.

Vorschlag: „Erst beginnen, wenn sie rechtskräftig ist.“ Im Modell Vorarlberg → `nachRechtskraft`.

### 4. Gartenhaus: die Nutzung wird nie gefragt

Dateien: `bau-{wien,noe,ooe,sbg,stmk,tirol,vbg,bgld}-gh.dot`.

Kein Bild fragt, ob jemand darin wohnt, schläft, arbeitet oder eine Sauna oder einen Ofen einbaut. Die Freistellung und die Anzeige gelten aber meist nur für Nebengebäude.

| Land | Wortlaut der Norm | Kasten heute | wo |
|---|---|---|---|
| Wien | „Gartenhäuschen, Lauben, Saletteln, Geräte- und Werkzeughütten und dergleichen“ (§ 62a Abs 1 Z 5, `LWI40018196`) | Frei | `gh3` → `gh-frei` |
| NÖ | „einer Gartenhütte“ (§ 17 Z 8, `LNO40085455`) | Frei | `gh5` → `gh-frei` |
| OÖ | „nicht Wohnzwecken dienende ebenerdige, eingeschossige und freistehende Gebäude“ (§ 26 Z 11, `LOO40025040`; Anzeige § 25 Abs 1 Z 9 ebenso) | Frei oder Anzeige | ganzer Baum |
| Salzburg | „eingeschoßige Nebenanlagen zu Wohnbauten“ (§ 2 Abs 2 Z 1, `LSB40029650`) | Frei | `gh4` |
| Steiermark | „Nebengebäude“ (§ 21 Abs 1 Z 2 lit g, `LST40035841`); nach § 4 Z 47 „unbewohnbare Bauten von untergeordneter Bedeutung“ | **Mitteilung, keine Wartefrist** | `gh4` → `gh-mit` |
| Tirol | „Geräteschuppen, Holzschuppen und dergleichen“ (§ 28 Abs 3 lit f, `LTI40055071`) | Frei | `gh3` |
| Vorarlberg | „Nebengebäuden zu Wohngebäuden“ (§ 19 lit a, `LVB40009319`); § 2: „nicht für Wohnzwecke bestimmt“ | Anzeige | `gh4` |
| Burgenland | „freistehende Bauten und Gebäude“ (§ 16 Abs 3 Z 3, `LBG40020734`), keine Nutzungsgrenze im Wortlaut | Mitteilung | kein Fund |

Kärnten: § 7 Abs 1 lit a Z 1 nennt keine Nutzung (`LKT40020954`); dort kein Fund.

Wer schadet sich: Wer ein Häuschen zum Wohnen oder Übernachten aufstellt und „frei“ oder „Mitteilung“ liest. Das ist in diesen Ländern ein Neubau eines Gebäudes.

Vorschlag: eine Frage vor der ersten Größenfrage: „Nur für Geräte, Holz oder Sitzen im Garten (nicht zum Wohnen oder Schlafen)?“, „nein oder weiß nicht“ → Bewilligung (OÖ: Bewilligung). Sauna und Ofen als „Offen“.

### 5. Gartenhaus: Wohnhaus auf dem Grundstück wird vorausgesetzt, aber nicht gefragt

Dateien: `bau-{noe,sbg,vbg}-gh.dot`.

* NÖ § 17 Z 8: „bei Wohngebäuden pro Wohnung mit zugeordneter Gartenfläche“. Das Bild fragt nur „erste Gartenhütte zu dieser Wohnung?“.
* Salzburg § 2 Abs 2 Z 1: „Nebenanlagen zu Wohnbauten“.
* Vorarlberg § 19 lit a: „Nebengebäuden zu Wohngebäuden“. Der Kopf von `VbgBauG/Querschnitt.lean` nennt den Fall selbst als „nicht modelliert“, das Bild fragt ihn nicht.

Wer schadet sich: Wer auf einem unbebauten Grundstück oder einer Freizeitfläche eine Hütte stellt.

Vorschlag: Frage „Steht auf dem Grundstück schon Ihr Wohnhaus?“, nein → Bewilligung (NÖ: vereinfacht).

### 6. „Grundfläche“ statt überbauter Fläche mit Dachvorsprung

Dateien: `bau-{noe,sbg,tirol,vbg}-gh.dot`, die Fragen nach der Grundfläche.

| Land | Norm misst |
|---|---|
| NÖ | „überbauten Fläche von jeweils nicht mehr als 10 m²“; § 4 NÖ BauO: „überdeckte Fläche des Baugrundstücks einschließlich untergeordneter Bauteile (z. B. Vordächer)“ |
| Salzburg | „deren überdachte Fläche 12 m²“ |
| Tirol | „überdeckten Fläche von 15 m²“ |
| Vorarlberg | „überbaute Fläche von höchstens 25 m²“ |

Wer schadet sich: Eine Hütte mit 9,5 m² Grundfläche und 13 m² Dach ist in NÖ nicht frei. Das Bild sagt „frei“.

Vorschlag: „Überdachte Fläche samt Dachvorsprung höchstens … m²?“ Die Carport-Fragen in Tirol machen das schon richtig.

### 7. Steiermark: die 40 m² und 100 m³ gelten zusammen, nicht je Stück

Dateien: `bau-stmk-{gh,cp,pool}.dot`.

§ 21 Abs 1 Z 2 (`LST40035841`): „Nebengebäude im Bauland bis zu einer Gesamtfläche von insgesamt 40 m²“; „Schutzdächer (Flugdächer) mit einer überdeckten Fläche von insgesamt höchstens 40 m²“; „Wasserbecken bis zu insgesamt 100 m³ Rauminhalt“.

Das Bild fragt nur das neue Stück. Der Kopf des Modells sagt, es prüft das einzelne Gartenhaus; die Seite sagt es nicht.

Wer schadet sich: Wer schon eine Hütte mit 30 m² hat und eine mit 20 m² dazustellt. Das Bild sagt „Mitteilung“, nötig ist das vereinfachte Verfahren.

Vorschlag: „Mit allen schon vorhandenen zusammen höchstens 40 m²?“

### 8. Stützmauern laufen unter „Zaun oder Mauer“ falsch

Dateien: `bau-{stmk,tirol,wien,vbg}-zn.dot`. Die Bilder heißen „Zaun oder Mauer“ und fragen nie, ob die Mauer Erdreich stützt.

| Land | Norm für die Stützmauer | Bild sagt | richtig |
|---|---|---|---|
| Stmk | § 20 Z 2 lit g: „Stützmauern mit einer Ansichtshöhe von mehr als 0,5 m“ → vereinfachtes Verfahren (`LST40035775`) | bis 1,50 m: Mitteilung | ab 0,5 m vereinfacht |
| Tirol | § 28 Abs 3 lit c frei nur „von Stützmauern bis zu einer Höhe von 1 m“; Abs 2 lit b Anzeige bis 2 m | bis 1,50 m nicht zur Straße: Frei | über 1 m Anzeige |
| Wien | § 62a Z 21 nennt nur Einfriedungen; Z 23 nur Trockenstein-Stützmauern bis 1 m mit 1,5 m Abstand; Z 18 meint Aufschließungsbauwerke | bis 2,50 m nicht zur Straße: Frei | Betonstützmauer ist nicht in Z 21 bis 23 |
| Vbg | keine Einfriedung; § 19 lit e „Bauwerken, die keine Gebäude sind“ → Anzeige | bis 1,80 m über dem Nachbargrund: Frei | Anzeige |

Niederösterreich (K2 im selben Punkt): Eine Stützmauer ist keine Einfriedung nach § 15 Z 10. Eine Mauer mit mehr als 10 m² überbauter Fläche fällt nicht unter § 15 Z 9. Das Bild sagt bis 3 m „vereinfacht“. Folgerung aus dem Wortlaut, nicht durch Judikatur belegt.

Burgenland: § 16 Abs 3 Z 4 nennt „Sockel bis 1 m sowie Einfriedungen bis 2 m Höhe“. Eine Stützmauer steht dort nicht.

Wer schadet sich: Wer am Hang eine Mauer baut, ohne Verfahren oder zu früh. Das trifft auch Nachbarn.

Vorschlag: erste Frage in allen Zaunbildern: „Hält die Mauer keine Erde zurück?“, „nein oder weiß nicht“ → Offen. Oder eigene Äste für Stmk und Tirol.

## K2

### 9. Carport und Garage: Wände werden nicht gefragt

`bau-{wien,ooe,stmk}-cp.dot`. Wien § 62a Z 13 gilt nur für „Flugdächer“; ein an den Seiten geschlossener Bau ist ein Gebäude (§ 60 Abs 1 lit a, Raum mehr als zur Hälfte umschlossen) und nicht frei. OÖ: die Grenzen 15 m² und 50 m² gelten für Schutzdächer (§ 25 Abs 1 Z 9b, § 26 Z 11); ein geschlossenes Gebäude ist nur bis 35 m² anzeigepflichtig (§ 25 Abs 1 Z 9), darüber braucht es die Bewilligung. Das Bild sagt für 35 bis 50 m² „Anzeige“. Stmk: Flugdach (Meldung) und Garage (Meldung nur mit Planverfasser, § 21 Abs 3 Z 2) sind nicht dasselbe.
Vorschlag: Frage „Offen an den Seiten (nur Dach und Stützen)?“, nein → Bewilligung oder Offen.

### 10. Kleinigkeiten werden ins Verfahren geschickt

`bau-wien-zn` und `-pool`, `bau-vbg-pool`, `bau-ktn-zn`/`-pool`. Wien § 60 Abs 1 lit b verlangt ein „wesentliches Maß bautechnischer Kenntnisse“ und eine „kraftschlüssige Verbindung“; alles außerhalb der §§ 60 bis 62 ist frei (§ 62a Abs 1 Z 1). Vbg § 2: „Bauwerk: eine Anlage, zu deren fachgerechter Herstellung bautechnische Kenntnisse erforderlich sind“. Ein Maschendrahtzaun zur Straße, eine Hecke oder ein Planschbecken bekommen heute „Baubewilligung nötig“ oder „Bauanzeige“.
Vorschlag: Vorfrage „Feste Konstruktion (nicht nur Maschendraht, Hecke, Planschbecken zum Abbauen)?“, nein → „Offen: meist kein Verfahren, Bauamt fragen“.

### 11. Wien: „Erst beginnen, wenn sie rechtskräftig ist“ ist zu streng

§ 70a Abs 6 (`LWI40016447`): „Erfolgt keine Mitteilung gemäß Abs. 2, darf mit der Bauführung begonnen werden.“ § 70b Abs 3 erlaubt für bestimmte Kleinbauten den Beginn nach vollständigen Unterlagen und Baubeginnanzeige. Das Bild und `start` kennen nur den Normalfall (§ 72 Abs 1).
Vorschlag: auf die Seite: „Im vereinfachten Verfahren darf oft früher begonnen werden (§§ 70a, 70b).“

### 12. Salzburg, Solaranlage: Erhaltungsgebot fehlt

`bau-sbg-pv`, `pv2` → Frei. § 2 Abs 4 letzter Satz (`LSB40029650`): „Die Bewilligungsfreistellung gemäß der Z 1 gilt weiter nicht bei Bauten, für die ein Erhaltungsgebot gemäß § 59 ROG 2009 gilt.“ `pv1` fragt Schutzzone und Ortsbild, nicht das Erhaltungsgebot.
Vorschlag: „Sicher keine Schutzzone, kein geschütztes Ortsbild, kein erhaltungswürdiges Haus?“

### 13. Anzeigekästen: „vollständig“ und Auflagen fehlen

`bau-ooe-*` (`*-anz`), `bau-tirol-*`, `bau-vbg-*`. Die Frist läuft erst ab der vollständigen Anzeige (Tirol § 37 Abs 2: „nach Vorliegen der vollständigen Bauanzeige“; Vbg § 34 Abs 2, `LVB40042508`: „nach Einlangen der vollständigen Bauanzeige“; OÖ § 25a ebenso). Die Seiten sagen es teils, der Kasten nicht. In Vorarlberg verschiebt auch eine „Mitteilung nach § 33 Abs 3“ den Beginn; in OÖ ein Bescheid mit Auflagen.
Vorschlag: „8 Wochen ab der vollständigen Anzeige warten …“.

### 14. Burgenland, Solaranlage: „offen“, obwohl das Gesetz die übliche Dachanlage ausnimmt

Seite Burgenland: „Offen bleiben Solaranlagen“. BgldBauG § 1 Abs 2 Z 7 (`LBG40027879`): „… Photovoltaikanlagen bis 20 kW peak, die bei Gebäuden der Gebäudeklasse 1, 2 und 3 parallel zu Dach- oder Wandflächen auf diesen aufliegen oder in diese eingefügt sind oder bis zu einem maximalen Winkel von 15 Grad aufgeständert werden …“ fallen nicht unter das Gesetz.
Vorschlag: eigenes Bild oder Satz auf der Seite. Ein Kasten „Kein Bauverfahren. Elektrizitätsrecht prüfen.“

### 15. Stmk „Mitteilung … Keine Wartefrist“: Inhalt der Mitteilung fehlt

§ 21 Abs 3 verlangt Grundstücksnummer, Lage und Beschreibung; bei Abs 2 Z 1 und 3 auch Lageplan, Grundrisse und Bestätigung eines Planverfassers. Abs 4: „Durch meldepflichtige Vorhaben dürfen Bau- und Raumordnungsvorschriften … nicht verletzt werden.“ Ein Prüfverfahren mit Frist habe ich in § 21 nicht gefunden; „Keine Wartefrist“ stimmt.
Vorschlag: „Schriftlich mitteilen (mit Lage und Beschreibung), dann beginnen. Abstände gelten trotzdem.“

## K3

16. **Tirol Bewilligung:** Box und Modell passen zum Normalfall. Bei zuerkannter aufschiebender Wirkung darf erst ab Rechtskraft begonnen werden (§ 37 Abs 1, § 65 Abs 2). Ein Halbsatz genügt.
17. **NÖ, Zweifel im Modell:** NÖ BauO § 5 Abs 3 (`LNO40085488`): „… hat die Beschwerde an das Landesverwaltungsgericht keine aufschiebende Wirkung.“ Die Behörde kann sie auf Antrag zuerkennen. Der Zweifel „§ 13 VwGVG nicht geprüft“ ist damit für NÖ erledigt. `mitBewilligung` ist richtig.
18. **Kopf der Diagramm-Module:** „kein Kasten ‚Frei‘ liegt hinter einem solchen Weg“ stimmt nicht: in `noe-pv`, `ooe-zn`, `sbg-zn`, `wien-pv` führt „nein oder weiß nicht“ über eine weitere Frage zu „Frei“. Inhaltlich kein Fehler, weil die spätere Frage allein genügt. Außerdem setzen die 187 Sätze `_wegN` bei „nein“ die Tatsache als falsch voraus; „weiß nicht“ bei wahrer Tatsache ist nicht bewiesen (z. B. Stmk `gh3`: „weiß nicht“ → vereinfacht, wahr wäre Mitteilung; die Abweichung ist die strengere). Vorschlag: Satz im Kopf berichtigen.
19. **NÖ Carport:** Die Frage ist beantwortbar. § 15 Z 10: „oberirdischen baulichen Anlage, deren Verwendung der eines Gebäudes gleicht, mit einer überbauten Fläche von jeweils nicht mehr als 50 m²“ und höchstens 3 m → vereinfacht.
20. **Burgenland Mitteilung:** Der Kasten sagt „Nur wenn Nachbarn und öffentliche Interessen nicht wesentlich betroffen sind“. Das Gesetz sagt „baupolizeiliche Interessen (§ 3)“ (§ 16 Abs 1). Nach § 16 Abs 2 kann die Behörde oder eine Partei bis 4 Wochen nach Baubeginn eine Feststellung verlangen; das gehört auf die Seite.
21. **Wien Bewilligung:** Der Kasten nennt weder Bauführer noch Baubeginnanzeige (§ 124). Die Seite tut es.

## Antworten auf die Fragen des Auftrags

* **Nutzung des Gartenhauses:** bestätigt, Fund 4.
* **„Frei“ trotz anderer Gesetze:** bestätigt für Wien (Fund 1). Für NÖ verneint. Für OÖ richtig gelöst. Vorarlberg, Kärnten und Salzburg: Elektrizitätsrecht nicht geprüft.
* **Stmk/Ktn „keine Wartefrist“:** Stmk bestätigt (Fund 15). Ktn: § 7 Abs 3 verlangt Widmung und Abstände; Freiflächen-PV ist zusätzlich raumordnungsrechtlich begrenzt (§§ 7b, 7c K-ROG, nicht geprüft).
* **Schutzzone nur „Offen“:** kein Fund; „Offen“ ist die vorsichtige Seite.
* **Ausweg bei Überschreiten einer Grenze:** kein Fund, das Bild sagt nichts Falsches.
* **Planschbecken, Maschendraht, Hecke:** Fund 10.
* **Zubau, mehrere Vorhaben, Messpunkt der Höhe:** Fund 7 (Summen). Messpunkt nur in OÖ (tiefer gelegenes Gelände) und Stmk (natürliches Gelände) im Gesetz; das Bild nennt ihn nicht (nicht als eigener Fund gezählt).
* **Wien Bausperre, Gartenhaus und Becken:** kein Fund; § 8 betrifft bewilligungsfreie Vorhaben nur, wo die Ziffer es sagt. „Bauland“ für Badehütten und Sportplätze führt auf „Offen“, das ist vorsichtig.
* **Zaun in der NÖ:** jeder Zaun bis 3 m vereinfacht entspricht § 15 Z 10; die Schwelle zum „Bauwerk“ (§ 4: bautechnische Kenntnisse) wird nicht gefragt (Fund 10).
* **OÖ:** die freie Grenze 15 m² verlangt Bauland, freistehend, eingeschossig, ebenerdig und nicht Wohnzwecke; die Stützmauer mit Einfriedung über 2,50 m Gesamthöhe (§ 25 Abs 1 Z 14) wird im Zaunbild erfasst, wenn die Person die Mauer angibt (kein Fund).
* **Salzburg, Schutzzone bei PV:** Dach „Offen“, Boden „Bewilligung“; am Boden gilt die Freistellung im Schutzgebiet nicht (§ 2 Abs 4). Kein Fund.
* **Salzburg, kleine Bauten im vereinfachten Verfahren:** nicht geprüft.
* **Stmk Gartenhaus außerhalb des Baulands:** „vereinfacht“ (Höhe bis 5 m) bzw. „Bewilligung“ (höher) passt zu § 20 Z 2 lit d und § 19.
* **Tirol „drei Seiten“:** entspricht wörtlich § 28 Abs 3 lit f.
* **Tirol Pool und PV ohne Bild:** teilweise beantwortbar (§ 28 Abs 2: mindestens Anzeige). Die Seite sagt schon „nicht ohne Meldung“. Kein Fund.
* **Kärnten § 7 Abs 1 lit a Z 1:** kein Nutzungsvorbehalt im Wortlaut; Abs 3 und §§ 2, 6c bleiben.
* **Burgenland Grenzen:** 20 m², 50 m², 1,8 m, Sockel 1 m und Einfriedung 2 m stehen im Gesetz selbst (§ 16 Abs 3), „insbesondere“. Darüber § 17 Abs 1: Bewilligung; „Offen“ ist vorsichtig, „in der Regel Baubewilligung“ wäre auch richtig.
* **Baubeginn, Rechtsmittel:** NÖ ja (Fund 17), Tirol ja außer bei zuerkannter Wirkung, Vbg nein (Fund 3), Ktn nein (Fund 2). NÖ § 23 war nicht nötig.
* **„Ab vollständiger Anzeige“ nur auf der Seite:** Fund 13.
* **Beweise:** 187 Sätze = 187 Blätter. Sie sind allgemein über die Zahlen (Grenzwerte eingeschlossen), nicht Einzelbeispiele. Das Ergebnis steckt nicht in den Voraussetzungen: diese beschreiben die Antworten, das Verfahren rechnet das Modell. Grenze: Fund 18.

## Richtig befunden

* Zahlen und Verfahren in den Gartenhaus-, Becken-, Carport- und Zaunbildern stimmen mit den Normtexten für die im Modell beschriebenen Fälle überein, außer in den Funden oben.
* Die Stmk-Äste (§§ 19 bis 21), Vbg-Zaun (§ 19 lit f), Tirol-Gerätehütte, Ktn-Schwellen.
* Fristen: OÖ 8 Wochen, Tirol 2 Monate, Vbg 6 Wochen, Bgld 14 Tage, NÖ und Salzburg wie im Bild.

## Nicht geprüft

* Elektrizitätsrecht außer Wien und NÖ; K-ROG §§ 7b, 7c; Sbg BauTG und ROG-Grünlandregeln.
* Die Diagramm-Module außer Steiermark nur über die Bilder und die Satzzahl.
* Judikatur: nur Rechtssätze beim VwGH. „Einfriedung Maschendraht Bauordnung“, „Baubewilligung aufschiebende Wirkung Ausführung vor Rechtskraft“, „Gartenhaus Gebäude Aufenthaltsraum“ und „Gartenhaus Nebengebäude Wohnzwecke“ ergaben 0 Treffer; „Maschendrahtzaun“ 13 Treffer, nicht geöffnet. Entscheidungstexte nicht durchsucht.
* Die Änderungen für 2027 (NÖ, Vbg) nur bei NÖ § 5: dort bleibt die aufschiebende Wirkung gleich.
