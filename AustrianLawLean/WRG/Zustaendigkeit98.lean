import AustrianLawLean.Grundlagen.Wertung

/-!
# Welche Wasserrechtsbehörde entscheidet? (§§ 98, 99, 100, 101 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 98 (`NOR40151473`), § 99 (`NOR40152040`), § 100 (`NOR40191817`), § 101 (`NOR40151474`); § 131 Abs 1 ist nur zitiert (nicht Teil dieses Pakets).

Zitate:
* **§ 98 WRG:**
  * § 98 Abs 1 Satz 1: „Wasserrechtsbehörden sind, unbeschadet der in den einzelnen Bestimmungen dieses Bundesgesetzes festgelegten Zuständigkeit des Bürgermeisters, die Bezirksverwaltungsbehörde, der Landeshauptmann und der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft.“
  * § 98 Abs 1 Satz 2: „Sofern in diesem Bundesgesetze keine anderweitigen Bestimmungen getroffen sind, ist die Bezirksverwaltungsbehörde zuständig.“
  * § 98 Abs 2: „Die Wasserrechtsbehörden haben insbesondere auch darüber zu entscheiden, ob ein Gewässer ein öffentliches oder ein Privatgewässer ist, jedoch mit Ausnahme des Falles, in dem ein Privatrechtstitel (§ 2 Abs. 2) in Frage kommt.“
  * § 98 Abs 3: „Die Zuständigkeit der Wasserrechtsbehörde ist unbeschadet der Zuständigkeit der Bergbehörde auch bei Bergbaubetrieben gegeben, wenn auf die Beschaffenheit fremder Gewässer oder die Wasserführung öffentlicher Gewässer eingewirkt wird oder wenn es sich außerhalb des Werksbereiches um Wasseranlagen oder um erhebliche Veränderungen des Grundwasserstandes handelt.“
  * § 98 Abs 4 Satz 1: „Die Zuständigkeit der Eisenbahnbehörde in Wasserrechtssachen richtet sich nach den Bestimmungen des § 127.“
* **§ 99 WRG:**
  * § 99 Abs 1 Satz 1: „Der Landeshauptmann ist, sofern nicht § 100 Anwendung findet, zuständig“
  * § 99 Abs 1 lit a: „für Angelegenheiten, die ihm durch besondere Bestimmungen dieses Bundesgesetzes zugewiesen sind, sowie für Grenzgewässer gegen das Ausland;“
  * § 99 Abs 1 lit b: „für Wasserkraftanlagen mit mehr als 500 kW Höchstleistung;“
  * § 99 Abs 1 lit c: „für Wasserversorgungsanlagen ausgenommen Bewässerungsanlagen, wenn die höchstmögliche Wasserentnahme aus Grundwasser oder Quellen 300 l/min, oder aus anderen Gewässern 1 000 l/min übersteigt, sowie für Angelegenheiten der Wasserversorgung eines Versorgungsgebietes von mehr als 15 000 Einwohnern;“
  * § 99 Abs 1 lit d: „für die Einleitung von Abwässern aus Siedlungsgebieten einschließlich der durch die Kanalisation miterfaßten gewerblich-industriellen und sonstigen Abwässer, wenn der Bemessungswert der zugehörigen Abwasserreinigungsanlage größer ist als 20 000“ EW60;
  * § 99 Abs 1 lit e: „für die Angelegenheiten der Wasserverbände und der Zwangsgenossenschaften, in beiden Fällen jedoch ausschließlich der Anlagen.“
  * § 99 Abs 2 Satz 1: „Die Bestimmung des Abs. 1 lit. a schließt nicht aus, daß Verfügungen, nach den §§ 8 Abs. 4, 15, Abs. 2 bis 8, 47, 48 und 49 von der Bezirksverwaltungsbehörde insoweit getroffen werden, als der Landeshauptmann keine Anordnung erlassen hat.“
* **§ 100 WRG:**
  * § 100 Abs 1 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft ist mit Ausnahme der Gewässeraufsicht zuständig“
  * § 100 Abs 1 lit a: „für Angelegenheiten, die ihm durch besondere Bestimmungen dieses Bundesgesetzes zugewiesen sind;“
  * § 100 Abs 1 lit b: „für Anlagen zur Ausnützung der Wasserkräfte der Donau;“
  * § 100 Abs 1 lit c: „für Anlagen zur Ausnützung der Wasserkräfte, die gemäß § 4 Abs. 5 des 2. Verstaatlichungsgesetzes, BGBl. Nr. 81/1947, in der Fassung des Bundesverfassungsgesetzes, BGBl. Nr. 321/1987 als Großkraftwerk erklärt wurden;“
  * § 100 Abs 1 lit d: „für Sperrenbauwerke, deren Höhe über Gründungssohle 30 Meter übersteigt oder durch die eine Wassermenge von mehr als 5 Millionen Kubikmeter zurückgehalten wird, einschließlich der mit diesen zusammenhängenden Wasserbenutzungen;“
  * § 100 Abs 1 lit e: „für Maßnahmen mit erheblichen Auswirkungen auf Gewässer anderer Staaten;“
  * § 100 Abs 1 lit f: „für Wasserversorgungsanlagen eines Versorgungsgebietes von mehr als 1 000 000 Einwohnern, jedoch ausschließlich der Verteilungsanlagen;“
  * § 100 Abs 1 lit g: „für großräumig wirksame Maßnahmen zur Verbesserung des Wasserhaushaltes, die sich über zwei oder mehrere Länder erstrecken;“
  * § 100 Abs 1 lit h: „für die Bildung von Zwangsverbänden (§ 88), die sich über zwei oder mehrere Länder erstrecken.“
  * § 100 Abs 2: „Für Vorhaben, die nach den bis 1. Juli 1990 geltenden Bestimmungen dieses Bundesgesetzes als bevorzugte Wasserbauten erklärt und als solche bewilligt wurden, bleibt der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft bis zur Rechtskraft des Überprüfungsbescheides zuständig, wenn mit dem Bau vor dem 1. Juli 1990 begonnen wurde.“
  * § 100 Abs 3 Satz 1: „Für die fachliche Begutachtung der auf Staubeckenanlagen und Talsperren sich beziehenden technischen Fragen im Zug oder außerhalb eines wasserrechtlichen Verfahrens wird beim Bundesministerium für Land- und Forstwirtschaft eine Kommission gebildet, deren Zusammensetzung, Bestellung und Tätigkeit durch Verordnung näher zu regeln ist.“
  * § 100 Abs 3 Satz 2: „Im Fall der Beiziehung der Staubeckenkommission gemäß § 104 Abs. 3 gebührt den für die Kommission tätig werdenden (nichtamtlichen) Mitgliedern und herangezogenen Sachverständigen ein in Bezug auf die Mühewaltung und den Zeitaufwand angemessenes Honorar, welches der Antragsteller des Verfahrens zu tragen hat.“
  * § 100 Abs 3 Satz 3: „Auf diese Honorare findet § 76 AVG Anwendung.“
  * § 100 Abs 3 Satz 4: „Die Behörde kann dem Antragsteller durch Bescheid auftragen, diese Kosten nach Prüfung der sachlichen und rechnerischen Richtigkeit durch die Behörde direkt zu bezahlen.“
* **§ 101 WRG:**
  * § 101 Abs 1: „Erstrecken sich bestehende oder angestrebte Wasserbenutzungsrechte sowie bestehende oder geplante Anlagen, Wassergenossenschaften oder Wasserverbände über den örtlichen Wirkungsbereich mehrerer Behörden und einigen sich diese nicht ohne Zeitaufschub, so hat die gemeinsame Oberbehörde zu bestimmen, welche Behörde im Einvernehmen mit den sonst beteiligten Behörden das Verfahren durchzuführen und die Entscheidung zu fällen hat.“
  * § 101 Abs 2 Satz 1: „Bezieht sich ein Verfahren auf mehrere Wasserbenutzungen einschließlich widerstreitender Bewerbungen (§ 17), Anlagen, Wassergenossenschaften oder Wasserverbände, für die sachlich verschiedene Behörden zuständig wären, so ist unbeschadet der Bestimmung des Abs. 1 die übergeordnete Behörde (§§ 99, 100) zuständig.“
  * § 101 Abs 2 Satz 2: „Dasselbe gilt in den Fällen, in denen eine Erweiterung über die Grenze der bisherigen Zuständigkeit stattfindet.“
  * § 101 Abs 3 Satz 1: „Ist in einer Sache der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft oder der Landeshauptmann zuständig, so können sie zur Durchführung des Verfahrens einschließlich der Erlassung des Bescheides die nachgeordnete Behörde ermächtigen, sofern dies im Interesse der Zweckmäßigkeit, Raschheit, Einfachheit und Kostenersparnis gelegen ist.“
  * § 101 Abs 3 Satz 2: „Gesetzliche Mitwirkungs- und Anhörungsrechte werden hiedurch nicht berührt.“
  * § 101 Abs 4: „Auf mit der Errichtung, dem Betrieb oder der Änderung einer gewerblichen Betriebsanlage (§ 74 GewO 1994) in einem sachlichen Zusammenhang stehende wasserrechtliche Tatbestände (§§ 98, 99, 100), die gemäß § 39 Abs. 2a AVG verbunden oder koordiniert werden, finden die Abs. 1 und 2 keine Anwendung.“
  * § 101 Abs 5: „Fällt eine Angelegenheit in den örtlichen Wirkungsbereich mehrerer Verwaltungsgerichte und einigen sich diese nicht ohne Zeitaufschub, ist jenes Verwaltungsgericht zuständig, in dessen Sprengel der qualitativ und quantitativ größere Anteil der Wassernutzung oder Einwirkung stattfindet; bei Wasserbauten richtet sich die Zuständigkeit nach der Lage des durch Baumaßnahmen in Anspruch genommenen größeren Flächenanteils.“
* **§ 131 WRG** (`NOR40044161`; Gewässeraufsicht; der ganze Abschnitt ist ein eigenes Paket):
  * § 131 Abs 1 Satz 1: „Zuständig für die Gewässeraufsicht ist hinsichtlich der in den §§ 99 und 100 angeführten Gewässer und Anlagen der Landeshauptmann, sonst die Bezirksverwaltungsbehörde; in den Fällen des § 95 ist jedoch für die ihm übertragenen Aufsichtsaufgaben der Wasserverband zuständig.“
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 im RIS (Justiz und VwGH, Normsuche). Die ganze Liste wurde nicht gelesen; die folgenden Sätze wurden gelesen:
* VwGH Ra 2020/07/0102 (`ECLI:AT:VWGH:2022:RA2020070102.L01`): zum Verhältnis von § 101 Abs 1 (örtlich) und Abs 2 (mehrere Wasserbenutzungen).
* VwGH 2008/07/0049 (`ECLI:AT:VWGH:2010:2008070049.X03`): Der nach § 99 Abs 1 lit c zuständige Landeshauptmann kann die Bezirkshauptmannschaft nach § 101 Abs 3 betrauen; die Betrauung mit der Bewilligung umfasst nicht schon die Überprüfung.
* VwGH zu § 99 Abs 1 lit e (Wasserverbände): Suche nach »ausschließlich der Anlagen« und »Wasserverbände« am 26. Dezember 2026, auch in Entscheidungstexten: 0 Treffer. Die Treffer zur Norm »§ 99 Abs 1 lit e« betreffen die frühere lit e (Heilquellen; die Buchstaben wurden durch BGBl I 98/2013 neu bezeichnet) und sind nicht anzuwenden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz:**
* § 99 Abs 1 lit e: »in beiden Fällen jedoch ausschließlich der Anlagen«. Gemeint sein dürfte: Für Angelegenheiten der Verbände und Zwangsgenossenschaften ist der Landeshauptmann zuständig, nicht für ihre Anlagen. Ein Rechtssatz dazu wurde nicht gefunden (siehe oben).
* § 99 Abs 1 lit c: Die Ausnahme der Bewässerungsanlagen steht nur im ersten Halbsatz (Wasserversorgungsanlagen), nicht beim Versorgungsgebiet.
* § 131 Abs 1 Satz 1 spricht von den »in den §§ 99 und 100 angeführten Gewässer und Anlagen«. Lesart des Modells: Fälle, die ein Gewässer oder eine Anlage nennen (Kraftwerke, Sperren, Versorgungs- und Kläranlagen, Grenzgewässer), fallen an den Landeshauptmann; bei bloßen Angelegenheiten, Maßnahmen, besonderen Zuweisungen und Zwangsverbänden bleibt die Antwort offen.
* § 100 Abs 2 (Altfälle) lässt den Bundesminister »zuständig« bleiben, ohne die Gewässeraufsicht zu nennen, § 131 nennt ihn für die Aufsicht nicht. Lesart: offen (`WRG.Zustaendigkeit98.aufsichtsstelle`).
* § 101 Abs 2 gilt nach dem Wortlaut auch für Widerstreit (§ 17); Abs 4 nimmt die Fälle der Verbindung nach § 39 Abs 2a AVG aus den Abs 1 und 2 aus.

## Annahmen

* Die Merkmale (an der Donau, erklärtes Großkraftwerk, erhebliche Auswirkungen auf andere Staaten, großräumig) gibt der Aufrufer als Wertung an.
* Mengen sind ganze Zahlen: Höhe über Gründungssohle in Zentimetern, Wassermengen in Liter je Minute und Kubikmetern.
* Ein Merkmal, das das Vorhaben nicht hat, ist mit 0 oder `nein` anzugeben; `Sache.leer` ist dieser Ausgangsfall für die Beispiele.

## Befunde

* **Befund in Alltagssprache (`wrg_behoerde_reihenfolge`):** Außer bei der Gewässeraufsicht gilt: Zuerst kommt der Bundesminister (§ 100), dann der Landeshauptmann (§ 99), sonst die Bezirksverwaltungsbehörde; die Zuständigkeit des Bürgermeisters bleibt unberührt.
* **Befund in Alltagssprache (`wrg_kraftwerk_schwelle`):** Ein Wasserkraftwerk mit genau 500 kW fällt nicht unter § 99, eines mit 501 kW schon.
* **Befund in Alltagssprache (`wrg_versorgung_grundwasser_schwelle`):** Bei Wasserversorgung aus Grundwasser oder Quellen ist erst mehr als 300 Liter je Minute die Schwelle, bei anderen Gewässern mehr als 1 000 Liter je Minute.
* **Befund in Alltagssprache (`wrg_bewaesserung_nur_litc`):** Die Ausnahme für Bewässerungsanlagen wirkt nur gegen die Literwerte, nicht gegen die Grenze von 15 000 Einwohnern.
* **Befund in Alltagssprache (`wrg_aufsicht_nie_minister`):** Für die Überwachung der Gewässer (Gewässeraufsicht) ist nie der Bundesminister zuständig: Bei den großen Anlagen ist es der Landeshauptmann, sonst die Bezirksverwaltungsbehörde, bei übertragenen Aufgaben ein Wasserverband.

## Nicht modelliert

Der Bürgermeister (§ 98 Abs 1) und die Eisenbahnbehörde (§ 127, siehe dort) werden nur genannt. Aufgehobene Absätze stehen als Anmerkung im Text.

@nicht-modelliert 10010290/p98/abs4/satz1: Verweis auf § 127 (Eisenbahn)
@nicht-modelliert 10010290/p98/abs4/satz2: Aufhebungsanmerkungen
@nicht-modelliert 10010290/p99/abs2/satz2: Aufhebungsanmerkung
@nicht-modelliert 10010290/p100/abs3/satz1: Organisation der Staubeckenkommission, Verordnungsermächtigung
@nicht-modelliert 10010290/p100/abs3/satz2: Honorar der Kommission, reine Kostentragung
@nicht-modelliert 10010290/p100/abs3/satz3: Verweis auf § 76 AVG
@nicht-modelliert 10010290/p100/abs3/satz4: Auftrag zur Direktzahlung, reines Ermessen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 98 bis 101 WRG: zuständige Behörde | `wrg_behoerde_reihenfolge`, `wrg_kraftwerk_schwelle`, `wrg_mehrere_hoehere`

set_option autoImplicit false

namespace AustrianLawLean.WRG.Zustaendigkeit98

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- Die Behörden des § 98 Abs 1 Satz 1. -/
inductive Behoerde where
  | bvb
  | landeshauptmann
  | bundesminister
  deriving DecidableEq, Repr

/-- Rang: Die höhere Zahl ist die übergeordnete Behörde. -/
def Behoerde.rang : Behoerde → Nat
  | .bvb => 0
  | .landeshauptmann => 1
  | .bundesminister => 2

/-- Die Merkmale einer Sache, soweit §§ 99 und 100 nach ihnen fragen. -/
structure Sache where
  /-- § 100 Abs 1 lit a: durch besondere Bestimmungen dem Bundesminister zugewiesen. -/
  zugewiesenBM : Wertung
  /-- § 100 Abs 1 lit b: Anlage zur Ausnützung der Wasserkräfte der Donau. -/
  donau : Wertung
  /-- § 100 Abs 1 lit c: nach § 4 Abs 5 des 2. Verstaatlichungsgesetzes als Großkraftwerk erklärt. -/
  grosskraftwerk : Wertung
  /-- § 100 Abs 1 lit d: Höhe einer Sperre über Gründungssohle in Zentimetern. -/
  sperreHoeheCm : Nat
  /-- § 100 Abs 1 lit d: zurückgehaltene Wassermenge in Kubikmetern. -/
  rueckhaltM3 : Nat
  /-- § 100 Abs 1 lit e. -/
  auswirkungAndereStaaten : Wertung
  /-- Wasserversorgungsanlage (§ 99 lit c, § 100 lit f). -/
  wasserversorgung : Wertung
  /-- Einwohner des Versorgungsgebietes. -/
  einwohner : Nat
  /-- § 100 Abs 1 lit f: nur Verteilungsanlagen. -/
  nurVerteilung : Wertung
  /-- § 99 Abs 1 lit c: Bewässerungsanlage. -/
  bewaesserung : Wertung
  /-- Höchstmögliche Entnahme aus Grundwasser oder Quellen in Liter je Minute. -/
  entnahmeGrundLmin : Nat
  /-- Höchstmögliche Entnahme aus anderen Gewässern in Liter je Minute. -/
  entnahmeAndereLmin : Nat
  /-- § 100 Abs 1 lit g: großräumig wirksam, über zwei oder mehr Länder. -/
  grossraeumigZweiLaender : Wertung
  /-- § 100 Abs 1 lit h: Bildung von Zwangsverbänden über zwei oder mehr Länder. -/
  zwangsverbandZweiLaender : Wertung
  /-- § 100 Abs 2: vor dem 1. Juli 1990 erklärter und bewilligter bevorzugter Wasserbau, Baubeginn davor, Überprüfungsbescheid noch nicht rechtskräftig. -/
  bevorzugterAltfall : Wertung
  /-- § 100 Abs 1 Satz 1: Angelegenheit der Gewässeraufsicht. -/
  gewaesseraufsicht : Wertung
  /-- § 99 Abs 1 lit a: dem Landeshauptmann zugewiesen oder Grenzgewässer gegen das Ausland. -/
  zugewiesenLH : Wertung
  /-- § 99 Abs 1 lit b: Höchstleistung einer Wasserkraftanlage in kW. -/
  wasserkraftKw : Nat
  /-- § 99 Abs 1 lit d: Bemessungswert der Kläranlage in EW60 (Einleitung aus Siedlungsgebieten). -/
  abwasserEw60 : Nat
  /-- § 99 Abs 1 lit e: Angelegenheit eines Wasserverbandes oder einer Zwangsgenossenschaft. -/
  verbandAngelegenheit : Wertung
  /-- § 99 Abs 1 lit e: betrifft Anlagen dieser Körperschaft (ausgenommen). -/
  verbandAnlage : Wertung
  /-- § 131 Abs 1 Satz 1 mit § 95: Die Aufsichtsaufgabe ist einem Wasserverband übertragen. -/
  aufgabeAnVerband95 : Wertung

/-- Eine Sache ohne jedes Merkmal, als Ausgangsfall der Beispiele. -/
def Sache.leer : Sache :=
  { zugewiesenBM := .nein, donau := .nein, grosskraftwerk := .nein, sperreHoeheCm := 0, rueckhaltM3 := 0, auswirkungAndereStaaten := .nein,
    wasserversorgung := .nein, einwohner := 0, nurVerteilung := .nein, bewaesserung := .nein, entnahmeGrundLmin := 0, entnahmeAndereLmin := 0,
    grossraeumigZweiLaender := .nein, zwangsverbandZweiLaender := .nein, bevorzugterAltfall := .nein, gewaesseraufsicht := .nein,
    zugewiesenLH := .nein, wasserkraftKw := 0, abwasserEw60 := 0, verbandAngelegenheit := .nein, verbandAnlage := .nein, aufgabeAnVerband95 := .nein }

/-- § 100 Abs 1 lit b bis d: die Kraftwerks- und Sperrenfälle. Die Schwellen sind „übersteigt“ und „mehr als“.
    @key p100/abs1/litb
    @key p100/abs1/litc
    @key p100/abs1/litd -/
def bmWerke (s : Sache) : Wertung :=
  oder s.donau (oder s.grosskraftwerk (ofBool (decide (3000 < s.sperreHoeheCm) || decide (5000000 < s.rueckhaltM3))))

/-- § 100 Abs 1 lit f: Versorgungsgebiet von mehr als 1 000 000 Einwohnern, ausgenommen die Verteilungsanlagen.
    @key p100/abs1/litf -/
def bmVersorgung (s : Sache) : Wertung :=
  und s.wasserversorgung (und (ofBool (decide (1000000 < s.einwohner))) (nicht s.nurVerteilung))

/-- § 100 Abs 1 lit e, g, h: andere Staaten, zwei oder mehr Länder.
    @key p100/abs1/lite
    @key p100/abs1/litg
    @key p100/abs1/lith -/
def bmRaum (s : Sache) : Wertung :=
  oder s.auswirkungAndereStaaten (oder s.grossraeumigZweiLaender s.zwangsverbandZweiLaender)

/-- § 100 Abs 1 Satz 1 und lit a bis h: die Liste, ohne die Ausnahme der Gewässeraufsicht.
    @key p100/abs1/satz1
    @key p100/abs1/lita -/
def bmListe (s : Sache) : Wertung :=
  oder s.zugewiesenBM (oder (bmWerke s) (oder (bmVersorgung s) (bmRaum s)))

/-- § 100 Abs 1 und 2: Ist der Bundesminister zuständig? Die Liste des Abs 1 gilt nicht für die Gewässeraufsicht. Die Altfälle des Abs 2 bei Angelegenheiten
    der Gewässeraufsicht sind `offen` (Lesart, siehe Kopf).
    @key p100/abs2 -/
def bmZustaendig (s : Sache) : Wertung :=
  oder (und (nicht s.gewaesseraufsicht) (oder (bmListe s) s.bevorzugterAltfall))
    (und s.gewaesseraufsicht (und s.bevorzugterAltfall .offen))

/-- § 99 Abs 1 lit c: Wasserversorgung. Die Bewässerungsausnahme steht nur bei den Literwerten.
    @key p99/abs1/litc -/
def lhVersorgung (s : Sache) : Wertung :=
  und s.wasserversorgung
    (oder (und (nicht s.bewaesserung) (ofBool (decide (300 < s.entnahmeGrundLmin) || decide (1000 < s.entnahmeAndereLmin))))
      (ofBool (decide (15000 < s.einwohner))))

/-- § 99 Abs 1: Liste der Fälle des Landeshauptmannes (ohne den Vorrang des § 100).
    @key p99/abs1/satz1
    @key p99/abs1/lita
    @key p99/abs1/litb
    @key p99/abs1/litd
    @key p99/abs1/lite -/
def lhListe (s : Sache) : Wertung :=
  oder s.zugewiesenLH (oder (ofBool (decide (500 < s.wasserkraftKw)))
    (oder (lhVersorgung s) (oder (ofBool (decide (20000 < s.abwasserEw60)))
      (und s.verbandAngelegenheit (nicht s.verbandAnlage)))))

/-- § 131 Abs 1 Satz 1: Anlagen und Gewässer, die die §§ 99 und 100 nennen (Kraftwerke, Sperren, Versorgungs- und Kläranlagen).
    Lesart, siehe Kopf. -/
def aufsichtAnlage (s : Sache) : Wertung :=
  oder (bmWerke s) (oder (und s.wasserversorgung (ofBool (decide (1000000 < s.einwohner))))
    (oder (ofBool (decide (500 < s.wasserkraftKw))) (oder (lhVersorgung s) (ofBool (decide (20000 < s.abwasserEw60))))))

/-- Die übrigen Fälle der §§ 99 und 100: besondere Zuweisungen, Grenzgewässer (in `zugewiesenLH` mit den Zuweisungen zusammengefasst),
    Maßnahmen, Zwangsverbände und Angelegenheiten der Verbände. Ob sie ‚Gewässer und Anlagen‘ sind, ist nicht entschieden. -/
def aufsichtNurAngelegenheit (s : Sache) : Wertung :=
  oder s.zugewiesenBM (oder s.zugewiesenLH (oder (bmRaum s) (und s.verbandAngelegenheit (nicht s.verbandAnlage))))

/-- Wer die Gewässeraufsicht führt. -/
inductive Aufsichtsstelle where
  | landeshauptmann
  | bvb
  | wasserverband
  deriving DecidableEq, Repr

/-- **§ 131 Abs 1 Satz 1: Gewässeraufsicht.** Übertragene Aufgaben (§ 95) beim Wasserverband; Anlagen und Gewässer der §§ 99 und 100 beim
    Landeshauptmann; sonst die Bezirksverwaltungsbehörde. Der Bundesminister kommt nicht vor. `none`: offen (Altfall nach § 100 Abs 2, oder ein Fall,
    von dem unklar ist, ob er ein Gewässer oder eine Anlage ist). -/
def aufsichtsstelle (s : Sache) : Option Aufsichtsstelle :=
  match s.aufgabeAnVerband95 with
  | .ja => some .wasserverband
  | .offen => none
  | .nein =>
    match s.bevorzugterAltfall with
    | .ja => none
    | .offen => none
    | .nein =>
      match aufsichtAnlage s with
      | .ja => some .landeshauptmann
      | .offen => none
      | .nein =>
        match aufsichtNurAngelegenheit s with
        | .nein => some .bvb
        | _ => none

/-- **§§ 98 bis 100 und § 131: zuständige Behörde.** Zuerst § 100, dann § 99, sonst die Bezirksverwaltungsbehörde (§ 98 Abs 1 Satz 2). Bei der
    Gewässeraufsicht gilt § 131 Abs 1 Satz 1 (`aufsichtsstelle`); ein Wasserverband ist keine Behörde des § 98 (`none`). `none` heißt sonst: Eine
    Angabe ist offen und das Ergebnis hängt von ihr ab. Die Zuständigkeit des Bürgermeisters bleibt unberührt.
    @key p98/abs1/satz1
    @key p98/abs1/satz2 -/
def behoerde (s : Sache) : Option Behoerde :=
  match s.gewaesseraufsicht with
  | .offen => none
  | .ja =>
    match aufsichtsstelle s with
    | some .landeshauptmann => some .landeshauptmann
    | some .bvb => some .bvb
    | _ => none
  | .nein =>
    match bmZustaendig s with
    | .ja => some .bundesminister
    | .offen => none
    | .nein =>
      match lhListe s with
      | .ja => some .landeshauptmann
      | .offen => none
      | .nein => some .bvb

/-- **Satz (Reihenfolge):** Außerhalb der Gewässeraufsicht: Trifft § 100 zu, entscheidet der Bundesminister, auch wenn zugleich § 99 erfüllt wäre;
    trifft weder § 100 noch § 99 zu, die Bezirksverwaltungsbehörde. -/
theorem wrg_behoerde_reihenfolge (s : Sache) (ha : s.gewaesseraufsicht = .nein) :
    (bmZustaendig s = .ja → behoerde s = some .bundesminister) ∧
    (bmZustaendig s = .nein → lhListe s = .ja → behoerde s = some .landeshauptmann) ∧
    (bmZustaendig s = .nein → lhListe s = .nein → behoerde s = some .bvb) := by
  refine ⟨fun h => by simp [behoerde, ha, h], fun h l => by simp [behoerde, ha, h, l], fun h l => by simp [behoerde, ha, h, l]⟩

/-- **Satz (Schwellen Kraftwerk):** 500 kW genügt nicht, 501 kW schon. -/
theorem wrg_kraftwerk_schwelle :
    behoerde { Sache.leer with wasserkraftKw := 500 } = some .bvb ∧
    behoerde { Sache.leer with wasserkraftKw := 501 } = some .landeshauptmann := by decide

/-- **Satz (Schwellen Wasserversorgung aus Grundwasser):** 300 l/min genügt nicht, 301 schon. -/
theorem wrg_versorgung_grundwasser_schwelle :
    behoerde { Sache.leer with wasserversorgung := .ja, entnahmeGrundLmin := 300 } = some .bvb ∧
    behoerde { Sache.leer with wasserversorgung := .ja, entnahmeGrundLmin := 301 } = some .landeshauptmann ∧
    behoerde { Sache.leer with wasserversorgung := .ja, entnahmeAndereLmin := 1000 } = some .bvb ∧
    behoerde { Sache.leer with wasserversorgung := .ja, entnahmeAndereLmin := 1001 } = some .landeshauptmann := by decide

/-- **Satz (Bewässerung):** Bei Bewässerungsanlagen zählen die Literwerte nicht, die Einwohnergrenze aber schon. -/
theorem wrg_bewaesserung_nur_litc :
    behoerde { Sache.leer with wasserversorgung := .ja, bewaesserung := .ja, entnahmeGrundLmin := 5000 } = some .bvb ∧
    behoerde { Sache.leer with wasserversorgung := .ja, bewaesserung := .ja, einwohner := 15001 } = some .landeshauptmann := by decide

/-- **Satz (Schwellen Einwohner, Kläranlage, Sperre, Versorgung):** Alle Grenzen beidseitig. -/
theorem wrg_weitere_schwellen :
    behoerde { Sache.leer with wasserversorgung := .ja, einwohner := 15000 } = some .bvb ∧
    behoerde { Sache.leer with wasserversorgung := .ja, einwohner := 1000000 } = some .landeshauptmann ∧
    behoerde { Sache.leer with wasserversorgung := .ja, einwohner := 1000001 } = some .bundesminister ∧
    behoerde { Sache.leer with abwasserEw60 := 20000 } = some .bvb ∧
    behoerde { Sache.leer with abwasserEw60 := 20001 } = some .landeshauptmann ∧
    behoerde { Sache.leer with sperreHoeheCm := 3000 } = some .bvb ∧
    behoerde { Sache.leer with sperreHoeheCm := 3001 } = some .bundesminister ∧
    behoerde { Sache.leer with rueckhaltM3 := 5000000 } = some .bvb ∧
    behoerde { Sache.leer with rueckhaltM3 := 5000001 } = some .bundesminister := by decide

/-- **Satz (Aufsicht):** Bei der Gewässeraufsicht kommt der Bundesminister nie vor. -/
theorem wrg_aufsicht_nie_minister (s : Sache) (ha : s.gewaesseraufsicht = .ja) : behoerde s ≠ some .bundesminister := by
  cases h : aufsichtsstelle s with
  | none => simp [behoerde, ha, h]
  | some a => cases a <;> simp [behoerde, ha, h]

/-- **Satz (Aufsicht, Beispiele):** Donaukraftwerk, Sperre über 30 m und große Versorgung: Landeshauptmann (bei der Bewilligung wäre es der Minister);
    ohne Merkmal die Bezirksverwaltungsbehörde; übertragene Aufgaben beim Wasserverband; Altfälle und bloße Angelegenheiten bleiben offen. -/
theorem wrg_aufsicht_stellen :
    behoerde { Sache.leer with donau := .ja, gewaesseraufsicht := .ja } = some .landeshauptmann ∧
    behoerde { Sache.leer with donau := .ja } = some .bundesminister ∧
    behoerde { Sache.leer with sperreHoeheCm := 3100, gewaesseraufsicht := .ja } = some .landeshauptmann ∧
    behoerde { Sache.leer with wasserversorgung := .ja, einwohner := 2000000, nurVerteilung := .ja, gewaesseraufsicht := .ja } = some .landeshauptmann ∧
    behoerde { Sache.leer with wasserkraftKw := 501, gewaesseraufsicht := .ja } = some .landeshauptmann ∧
    behoerde { Sache.leer with abwasserEw60 := 20001, gewaesseraufsicht := .ja } = some .landeshauptmann ∧
    behoerde { Sache.leer with wasserversorgung := .ja, entnahmeGrundLmin := 301, gewaesseraufsicht := .ja } = some .landeshauptmann ∧
    behoerde { Sache.leer with gewaesseraufsicht := .ja } = some .bvb ∧
    behoerde { Sache.leer with bevorzugterAltfall := .ja, gewaesseraufsicht := .ja } = none ∧
    behoerde { Sache.leer with bevorzugterAltfall := .ja } = some .bundesminister ∧
    behoerde { Sache.leer with zwangsverbandZweiLaender := .ja, gewaesseraufsicht := .ja } = none ∧
    behoerde { Sache.leer with zugewiesenLH := .ja, gewaesseraufsicht := .ja } = none ∧
    behoerde { Sache.leer with gewaesseraufsicht := .offen } = none ∧
    aufsichtsstelle { Sache.leer with donau := .ja, aufgabeAnVerband95 := .ja } = some .wasserverband ∧
    behoerde { Sache.leer with aufgabeAnVerband95 := .ja, gewaesseraufsicht := .ja } = none ∧
    aufsichtsstelle { Sache.leer with aufgabeAnVerband95 := .offen } = none ∧
    behoerde { Sache.leer with wasserkraftKw := 500, gewaesseraufsicht := .ja } = some .bvb ∧
    behoerde { Sache.leer with abwasserEw60 := 20000, gewaesseraufsicht := .ja } = some .bvb ∧
    behoerde { Sache.leer with wasserversorgung := .ja, einwohner := 100, gewaesseraufsicht := .ja } = some .bvb ∧
    behoerde { Sache.leer with verbandAngelegenheit := .ja, gewaesseraufsicht := .ja } = none ∧
    bmZustaendig { Sache.leer with gewaesseraufsicht := .ja } = .nein ∧
    bmZustaendig { Sache.leer with bevorzugterAltfall := .ja, gewaesseraufsicht := .ja } = .offen := by decide

/-- **Satz (Ausnahmen):** Die bloßen Verteilungsanlagen eines großen Versorgungsgebietes bleiben beim Landeshauptmann; bei Verbandsanlagen gilt lit e
    nicht. -/
theorem wrg_ausnahmen_behoerde :
    behoerde { Sache.leer with wasserversorgung := .ja, einwohner := 2000000, nurVerteilung := .ja } = some .landeshauptmann ∧
    behoerde { Sache.leer with verbandAngelegenheit := .ja, verbandAnlage := .ja } = some .bvb ∧
    behoerde { Sache.leer with verbandAngelegenheit := .ja } = some .landeshauptmann := by decide

/-- **§ 98 Abs 2:** Die Wasserrechtsbehörde entscheidet, ob ein Gewässer öffentlich oder privat ist, außer wenn ein Privatrechtstitel (§ 2 Abs 2) in Frage kommt.
    @key p98/abs2 -/
def oeffentlichOderPrivatDurchBehoerde (privatrechtstitelInFrage : Wertung) : Wertung := nicht privatrechtstitelInFrage

/-- **§ 98 Abs 3:** Bei Bergbaubetrieben ist die Wasserrechtsbehörde zuständig (neben der Bergbehörde), wenn auf fremde Gewässer oder die Wasserführung
    öffentlicher eingewirkt wird oder es sich außerhalb des Werksbereiches um Wasseranlagen oder erhebliche Grundwasserstandsänderungen handelt.
    `nein` heißt nur: nicht nach diesem Absatz.
    @key p98/abs3 -/
def zustaendigBeiBergbau (beschaffenheitFremd wasserfuehrungOeffentlich ausserhalbWerk wasseranlage grundwasserstandErheblich : Wertung) : Wertung :=
  oder beschaffenheitFremd (oder wasserfuehrungOeffentlich (und ausserhalbWerk (oder wasseranlage grundwasserstandErheblich)))

/-- **Satz (Bergbau):** Innerhalb des Werksbereichs zählen Wasseranlagen allein nicht. -/
theorem wrg_bergbau :
    zustaendigBeiBergbau .nein .nein .nein .ja .ja = .nein ∧ zustaendigBeiBergbau .nein .nein .ja .ja .nein = .ja ∧
    zustaendigBeiBergbau .ja .nein .nein .nein .nein = .ja := by decide

/-- Die Verfügungen, die § 99 Abs 2 Satz 1 aufzählt; `andere` sind alle übrigen. -/
inductive Verfuegung99 where
  | p8Abs4
  | p15Abs2Bis8
  | p47
  | p48
  | p49
  | andere
  deriving DecidableEq, Repr

/-- **§ 99 Abs 2 Satz 1:** Neben der Zuständigkeit des Landeshauptmannes nach lit a kann die Bezirksverwaltungsbehörde Verfügungen nach §§ 8 Abs 4,
    15 Abs 2 bis 8, 47, 48 und 49 treffen, soweit der Landeshauptmann keine Anordnung erlassen hat. Zu anderen Verfügungen sagt der Satz nichts
    (`offen`).
    @key p99/abs2/satz1 -/
def bvbDarfVerfuegen (v : Verfuegung99) (landeshauptmannHatAngeordnet : Wertung) : Wertung :=
  match v with
  | .andere => .offen
  | _ => nicht landeshauptmannHatAngeordnet

/-- **§ 101 Abs 2 und 4: mehrere Nutzungen mit sachlich verschiedenen Behörden.** Dann ist die übergeordnete Behörde zuständig, auch bei Widerstreit (§ 17)
    und bei Erweiterungen über die Grenze der Zuständigkeit (Satz 2). Bei Verbindung mit einer gewerblichen Betriebsanlage nach § 39 Abs 2a AVG (Abs 4)
    gilt dies nicht. `none`: nicht nach Abs 2 bestimmbar.
    @key p101/abs2/satz1
    @key p101/abs2/satz2
    @key p101/abs4 -/
def zustaendigBeiMehreren (gewerbeVerbunden : Wertung) (erste : Behoerde) (weitere : List Behoerde) : Option Behoerde :=
  match gewerbeVerbunden with
  | .nein => some (weitere.foldl (fun m b => if m.rang < b.rang then b else m) erste)
  | .ja => none
  | .offen => if weitere.all (· == erste) then some erste else none

/-- **Satz (höhere Behörde):** Unter Bezirksverwaltungsbehörde, Landeshauptmann und Bundesminister entscheidet der höchste Rang. -/
theorem wrg_mehrere_hoehere :
    zustaendigBeiMehreren .nein .bvb [.landeshauptmann] = some .landeshauptmann ∧
    zustaendigBeiMehreren .nein .bundesminister [.bvb, .landeshauptmann] = some .bundesminister ∧
    zustaendigBeiMehreren .ja .bvb [.landeshauptmann] = none ∧
    zustaendigBeiMehreren .offen .bvb [.bvb] = some .bvb ∧
    zustaendigBeiMehreren .offen .bvb [.landeshauptmann] = none := by decide

/-- Wer bestimmt die Behörde bei mehreren örtlichen Sprengeln (§ 101 Abs 1)? -/
inductive OertlicheBestimmung where
  /-- Die gemeinsame Oberbehörde bestimmt die federführende Behörde. -/
  | oberbehoerdeBestimmt
  /-- § 101 Abs 1 greift nicht. -/
  | nichtNach101Abs1
  | offen
  deriving DecidableEq, Repr

/-- **§ 101 Abs 1 und 4:** Erstreckt sich die Sache über mehrere Sprengel und einigen sich die Behörden nicht ohne Zeitaufschub, bestimmt die gemeinsame
    Oberbehörde; nicht bei Verbindung nach § 39 Abs 2a AVG.
    @key p101/abs1
    @key p101/abs4 -/
def oertlich (mehrereSprengel einigenSichRasch gewerbeVerbunden : Wertung) : OertlicheBestimmung :=
  match und mehrereSprengel (und (nicht einigenSichRasch) (nicht gewerbeVerbunden)) with
  | .ja => .oberbehoerdeBestimmt
  | .nein => .nichtNach101Abs1
  | .offen => .offen

/-- **Satz (Einigung):** Wer sich rasch einigt, braucht die Oberbehörde nicht. -/
theorem wrg_oertlich :
    oertlich .ja .nein .nein = .oberbehoerdeBestimmt ∧ oertlich .ja .ja .nein = .nichtNach101Abs1 ∧
    oertlich .ja .nein .ja = .nichtNach101Abs1 ∧ oertlich .ja .offen .nein = .offen := by decide

/-- **§ 101 Abs 3 Satz 1:** Nur der Bundesminister und der Landeshauptmann können die nachgeordnete Behörde ermächtigen, wenn es zweckmäßig, rascher,
    einfacher und kostensparender ist. Mitwirkungs- und Anhörungsrechte bleiben unberührt (Satz 2).
    @key p101/abs3/satz1
    @key p101/abs3/satz2 -/
def ermaechtigungMoeglich (zustaendig : Behoerde) (imInteresseDerZweckmaessigkeit : Wertung) : Wertung :=
  match zustaendig with
  | .bvb => .nein
  | _ => imInteresseDerZweckmaessigkeit

/-- **Satz (Ermächtigung):** Die Bezirksverwaltungsbehörde kann nicht weiterdelegieren. -/
theorem wrg_ermaechtigung :
    ermaechtigungMoeglich .bvb .ja = .nein ∧ ermaechtigungMoeglich .landeshauptmann .ja = .ja ∧
    ermaechtigungMoeglich .bundesminister .offen = .offen := by decide

/-- Welches Verwaltungsgericht (§ 101 Abs 5), wenn die Sache zwei Sprengel `a` und `b` berührt. -/
inductive Sprengel where
  | a
  | b
  deriving DecidableEq, Repr

/-- **§ 101 Abs 5:** Einigen sich die Verwaltungsgerichte nicht rasch: bei Nutzung oder Einwirkung der Sprengel mit dem qualitativ und quantitativ größeren
    Anteil (`anteil`, `none`, wenn beides nicht in dieselbe Richtung weist), bei Wasserbauten nach dem größeren Flächenanteil.
    @key p101/abs5 -/
def verwaltungsgericht (einigenSichRasch : Wertung) (wasserbau : Bool) (anteil : Option Sprengel) (flaecheA flaecheB : Nat) : Option Sprengel :=
  match einigenSichRasch with
  | .nein =>
    if wasserbau then
      if flaecheB < flaecheA then some .a else if flaecheA < flaecheB then some .b else none
    else anteil
  | _ => none

/-- **Satz (Verwaltungsgericht):** Gleiche Flächen lösen nichts; bei Wasserbauten zählt die Fläche, nicht der Anteil an der Nutzung. -/
theorem wrg_verwaltungsgericht :
    verwaltungsgericht .nein true (some .b) 100 40 = some .a ∧ verwaltungsgericht .nein true (some .b) 40 40 = none ∧
    verwaltungsgericht .nein false (some .b) 100 40 = some .b ∧ verwaltungsgericht .ja false (some .b) 1 2 = none := by decide

/-- **Satz (Einzelmerkmale):** Jedes Merkmal des § 100 Abs 1 lit e, g, h allein genügt; öffentlich oder privat entscheidet die Behörde nicht bei einem
    Privatrechtstitel; die Verfügungen der Bezirksverwaltungsbehörde entfallen bei einer Anordnung des Landeshauptmannes. -/
theorem wrg_einzelmerkmale :
    behoerde { Sache.leer with auswirkungAndereStaaten := .ja } = some .bundesminister ∧
    behoerde { Sache.leer with grossraeumigZweiLaender := .ja } = some .bundesminister ∧
    behoerde { Sache.leer with zwangsverbandZweiLaender := .ja } = some .bundesminister ∧
    oeffentlichOderPrivatDurchBehoerde .ja = .nein ∧ oeffentlichOderPrivatDurchBehoerde .nein = .ja ∧
    bvbDarfVerfuegen .p8Abs4 .ja = .nein ∧ bvbDarfVerfuegen .p15Abs2Bis8 .nein = .ja ∧ bvbDarfVerfuegen .p47 .nein = .ja ∧
    bvbDarfVerfuegen .p48 .nein = .ja ∧ bvbDarfVerfuegen .p49 .offen = .offen ∧ bvbDarfVerfuegen .andere .nein = .offen ∧
    zustaendigBeiMehreren .nein .landeshauptmann [.bundesminister] = some .bundesminister ∧
    verwaltungsgericht .nein true none 40 100 = some .b := by decide

end AustrianLawLean.WRG.Zustaendigkeit98
