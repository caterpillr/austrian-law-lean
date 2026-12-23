import AustrianLawLean.Grundlagen.Bauen

/-!
# Steiermärkisches Baugesetz (Querschnitt: Gartenhaus, Schwimmbecken, Photovoltaik, Carport, Einfriedung)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, Gesetzesnummer `20000070`. § 4 (`LST40035829`), § 19: LST40035774, § 20: LST40035775,
§ 21: LST40035841, § 41 (`LST40025397`). § 33 wurde in der RIS-Gesamtfassung gelesen. (Querschnitt: die übrigen Bestimmungen sind in `stand.json` als `offen` vermerkt.)

§ 4 Z 47 Stmk BauG: „Nebengebäude: eingeschoßige, ebenerdige, unbewohnbare Bauten von untergeordneter
Bedeutung mit einer Geschoßhöhe bis 3,0 m, einer Firsthöhe bis 5,0 m und bis zu einer bebauten Fläche von“
40 m².

§ 19 Stmk BauG: „Folgende Vorhaben sind baubewilligungspflichtig, sofern sich aus den §§ 20 und 21
nichts anderes ergibt: 1. Neu-, Zu- oder Umbauten von baulichen Anlagen sowie größere Renovierungen
(§ 4 Z 34a); […] 5. Photovoltaikanlagen auf Freiflächen mit einer installierten elektrischen
Engpassleistung von mehr als 500 kW p […]“

§ 20 Z 2 Stmk BauG (vereinfachtes Verfahren): „die Errichtung, Änderung oder Erweiterung von […]
c) Schutzdächern (Flugdächern) mit einer überdeckten Fläche von mehr als 40 m², auch wenn diese als
Zubau zu einem Gebäude ausgeführt werden; d) Nebengebäuden; […] g) Einfriedungen mit einer Höhe von
mehr als 1,5 m […] k) Photovoltaikanlagen auf Freiflächen mit einer installierten elektrischen
Engpassleistung von mehr als 100 kW p […] l) Photovoltaikanlagen und solarthermische Anlagen mit einer
Höhe von mehr als 3,50 m;“

§ 21 Abs 1 Z 2 Stmk BauG (meldepflichtig): „Zu den meldepflichtigen Vorhaben gehört die Errichtung,
Änderung oder Erweiterung von: […] 2. kleineren baulichen Anlagen, wie insbesondere […] b) […]
Schutzdächer (Flugdächer) mit einer überdeckten Fläche von insgesamt höchstens 40 m², auch wenn diese
als Zubau zu einem Gebäude ausgeführt werden […] d) Wasserbecken bis zu insgesamt 100 m³ Rauminhalt,
[…] g) Nebengebäude im Bauland bis zu einer Gesamtfläche von insgesamt 40 m²; […] n) Einfriedungen
bis zu einer Höhe von 1,5 m jeweils über dem angrenzenden natürlichen Gelände; o) Photovoltaikanlagen
und solarthermische Anlagen, die auf Dach- oder Fassadenflächen oder vorspringenden Bauteilen von
baulichen Anlagen angebracht oder in diese integriert werden, sowie Photovoltaikanlagen auf
Freiflächen mit einer installierten elektrischen Engpassleistung bis zu 100 kW p und solarthermische
Anlagen auf Freiflächen bis zu einer Brutto-Fläche von insgesamt nicht mehr als 600 m²; dabei dürfen
Anlagen und ihre Teile eine Höhe von 3,50 m nicht überschreiten;“

§ 21 Abs 3 und 4 Stmk BauG: „Meldepflichtige Vorhaben sind vor ihrer Ausführung der Gemeinde schriftlich
mitzuteilen. […] (4) Durch meldepflichtige Vorhaben dürfen Bau- und Raumordnungsvorschriften, wie
insbesondere festgelegte Bauflucht-, Baugrenz- und Straßenfluchtlinien, sowie die Vorschriften über
Abstände nicht verletzt werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Rechtssatz Ra 2016/06/0149 (ECLI:AT:VWGH:2017:RA2016060149.L01, zu § 21 Abs 1 Z 2 lit g und h in der damaligen Fassung): »Eine bauliche Anlage, die ihrer Zweckbestimmung nach auch dem Aufenthalt von
Personen dient und die über eine Abortanlage verfügt, ist nicht als Gerätehütte oder Gewächshaus im Sinn
des § 21 Abs. 1 Z 2 lit. g und h Stmk BauG 1995 zu betrachten […]«. Im selben Verfahren (Rechtssatz L02,
ECLI:AT:VWGH:2017:RA2016060149.L02): Eine Anlage mit rund 54 m² übersteigt die Größe, von der der
Landesgesetzgeber bei bewilligungsfreien (Neben-)Gebäuden (Flächenbegrenzung von 40 m²) ausgeht. Das
Modell nimmt wie das Gesetz die 40-m²-Grenze; die Annahme, ein Gartenhaus sei ein Nebengebäude, gilt nur
für Hütten ohne Aufenthaltsfunktion (Anwendung dieses Rechtssatzes, nicht dessen Wortlaut).

VwGH 21. 2. 2007, 2003/06/0064, ECLI:AT:VWGH:2007:2003060064.X00 (Entscheidungstext, zum damaligen § 21
über ‚bewilligungsfreie Vorhaben‘; Gerätehütte 1 m von der Grenze): »Auch bewilligungsfreie Vorhaben wie die Errichtung von Nebengebäuden dürfen die Vorschriften über Abstände nicht verletzen, widrigenfalls eine vorschriftswidrige bauliche Anlage vorliegt, hinsichtlich der die Behörde im Sinne des § 41 leg. cit. vorzugehen hat.« Die Anwendung auf die heutigen meldepflichtigen Vorhaben (Abs 4) ist eine
Anwendung, nicht Gegenstand der Entscheidung.

## Befunde

* **Meldung statt Bewilligung bis 40 m² (`gartenhaus_randfaelle`):** Ein Gartenhaus (Nebengebäude) im
  Bauland ist bis einschließlich 40 m² und 5,0 m Firsthöhe nur meldepflichtig. Darüber ist es kein
  Nebengebäude mehr (§ 4 Z 47), § 20 Z 2 lit d greift nicht, und es braucht die Baubewilligung im
  ordentlichen Verfahren (§ 19 Z 1; Anwendung der Begriffsbestimmung). Außerhalb des Baulands gibt das Modell
  für ein Nebengebäude das vereinfachte Verfahren (ohne die Meldefälle der Land- und Forstwirtschaft, § 21
  Abs 1 Z 1, und der Kleingärten, § 21 Abs 1 Z 2 lit m). Frei ist in der Steiermark kein Gartenhaus.
  Geschoßhöhe und die Gesamtfläche mehrerer Nebengebäude prüft das Modell nicht; das vereinfachte Verfahren setzt die
  Zustimmungen der Nachbarn voraus (§ 33 Abs 2 Z 1 und Abs 5).
* **Pool bis 100 m³ (`pool_randfaelle`):** Bis einschließlich 100 m³ Rauminhalt meldepflichtig, darüber
  baubewilligungspflichtig.
* **Photovoltaik in drei Stufen (`pv_randfaelle`):** Auf dem Dach oder an der Fassade meldepflichtig,
  solange die Anlage höchstens 3,50 m hoch ist; auf Freiflächen bis einschließlich 100 kW p
  meldepflichtig, darüber bis einschließlich 500 kW p im vereinfachten Verfahren, darüber
  baubewilligungspflichtig. Genau 100 kW und genau 500 kW gehören zur jeweils milderen Stufe.
* **Carport und Einfriedung (`carport_einfriedung_randfaelle`):** Schutzdach bis einschließlich 40 m²
  meldepflichtig, Einfriedung bis einschließlich 1,5 m meldepflichtig; jeweils darüber vereinfachtes
  Verfahren.
* **Meldung und Abstände (`melden_nur_mit_abstaenden`, `verfahren_none_gdw`):** Werden die
  Abstandsvorschriften nicht eingehalten, ist die Meldung kein zulässiger Weg (Abs 4); das Modell
  antwortet dann `none`. Außerhalb der Schutzzonen sind das die einzigen Lücken dieses Querschnitts. Die
  bloß gemeldete Anlage ist dann vorschriftswidrig (`meldungVerletztAbstandFestgestellt`,
  `gartenhaus_ohne_abstand_vorschriftswidrig`; Anwendung von VwGH 2003/06/0064).

## Annahme zum vereinfachten Verfahren

`bewilligungVereinfacht` setzt voraus, dass die Zustimmungen der Nachbarn nach § 33 Abs 2 Z 1 vorliegen. Diese Bestimmung
verlangt sie für Vorhaben nach § 20 Z 1, 1a, 2 lit a bis d und Z 3, hier also für das Nebengebäude und für das Schutzdach über
40 m². Fehlt eine Zustimmung, leitet die Behörde das ordentliche Bewilligungsverfahren ein (§ 33 Abs 5). Das Modell fragt die
Zustimmungen nicht ab.

## Nicht modelliert

* Schutzzonen und Ortsbild (das Gesetz nennt sie bei diesen Vorhaben nicht; `schutzzone = true` ergibt
  `none`), Kleingartenanlagen (§ 21 Abs 1 Z 2 lit m), Gewächshäuser, Pergolen.
* Welches Verfahren gilt, wenn die Abstandsvorschriften verletzt werden (`none`): Die Behörde kann für
  Nebengebäude geringere Abstände zulassen (§ 13 Abs 8), mit Zustimmung des Nachbarn an der Grundgrenze
  (§ 13 Abs 10); eine solche Zulassung, ihr Verfahren und der Beseitigungsauftrag (§ 41 Abs 3) sind
  nicht modelliert. Ist ein geringerer Abstand zugelassen, gilt er als eingehalten.
* Die Geschoßhöhe (bis 3,0 m), die Zahl der Geschoße und die Frage der Bewohnbarkeit: Das Modell liest
  `hoehe` als Firsthöhe und nimmt die übrigen Merkmale des § 4 Z 47 als erfüllt an. Die `grundflaeche`
  steht für die bebaute Fläche.
* Ob eine größere oder höhere Hütte doch eine vergleichbare kleinere bauliche Anlage im Sinn der
  Auffangregel des § 21 Abs 1 Z 3 sein kann; das Modell liest die Schwellen des § 4 Z 47 als abschließend.
* Bestehende Anlagen aus früherem Recht (rechtmäßiger Bestand, Übergangsbestimmungen).
* „Gesamtfläche von insgesamt“: die Summe mehrerer Nebengebäude. Das Modell prüft das einzelne Gartenhaus.
* Die Einordnung einer Hütte als Nebengebäude (Aufenthaltsfunktion, siehe Rechtsprechung).
* Nebengebäude „im Rahmen der Land- und Forstwirtschaft“ bis 40 m² Gesamtfläche (§ 21 Abs 1 Z 1, auch
  im Freiland, ohne Beschränkung auf Bauland): Das Modell nimmt ein Gartenhaus an, also kein
  land- oder forstwirtschaftliches Gebäude; im Grünland antwortet es daher mit dem vereinfachten
  Verfahren, was für ein solches Gebäude nicht stimmen müsste.
* Kleinhäuser (§ 20 Z 1), Garagen, Zufahrten, Batteriespeicher.
* Engpassleistung gegenüber kW p: beide werden als `leistung` in Watt gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 20, 21 Stmk. BauG, VwGH Ra 2016/06/0149 | `pv_randfaelle`, `melden_nur_mit_abstaenden`, `gartenhaus_randfaelle`

namespace AustrianLawLean.StmkBauG

open Grundlagen.Bauen

/-- § 21 Abs 4: Eine Meldung ist nur möglich, wenn die Abstandsvorschriften nicht verletzt werden;
    sonst weiß das Modell das Verfahren nicht (`none`). -/
def meldung (l : Lage) : Option Verfahren :=
  if l.abstandsflaechenEingehalten then some .mitteilung else none

/-- Was verlangt das Steiermärkische Baugesetz für das Vorhaben? -/
def verfahren (v : Vorhaben) (l : Lage) : Option Verfahren :=
  if l.schutzzone then none else
  match v with
  | .gartenhaus f h _ _ =>
      if f ≤ qm 40 && h ≤ 500 then
        (if l.widmung.istBauland then meldung l else some .bewilligungVereinfacht)
      else some .bewilligung
  | .schwimmbecken vol _ _ _ => if vol ≤ kubikmeter 100 then meldung l else some .bewilligung
  | .photovoltaik p =>
      if p.aufBauwerk then
        (if p.hoehe ≤ 350 then meldung l else some .bewilligungVereinfacht)
      else if kilowatt 500 < p.leistung then some .bewilligung
      else if kilowatt 100 < p.leistung || 350 < p.hoehe then some .bewilligungVereinfacht
      else meldung l
  | .carport f _ => if f ≤ qm 40 then meldung l else some .bewilligungVereinfacht
  | .einfriedung h _ _ => if h ≤ 150 then meldung l else some .bewilligungVereinfacht

/-- Randfälle beim Gartenhaus im Hausgarten (§ 4 Z 47, § 19 Z 1, § 20 Z 2 lit d, § 21 Abs 1 Z 2 lit g):
    40 m² und 5,00 m meldepflichtig; 1 dm² oder 1 cm mehr ist kein Nebengebäude mehr und braucht das
    ordentliche Verfahren; im Grünland schon das kleine Häuschen im vereinfachten Verfahren (angenommen, die Zustimmungen nach
    § 33 Abs 2 Z 1 liegen vor). -/
theorem gartenhaus_randfaelle :
    verfahren (.gartenhaus (qm 40) 300 800 true) Lage.hausgarten = some .mitteilung ∧
    verfahren (.gartenhaus (qm 40 + 1) 300 800 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 10) 500 400 true) Lage.hausgarten = some .mitteilung ∧
    verfahren (.gartenhaus (qm 10) 501 400 true) Lage.hausgarten = some .bewilligung ∧
    verfahren (.gartenhaus (qm 10) 250 400 true) { Lage.hausgarten with widmung := .gruenland }
      = some .bewilligungVereinfacht := by
  decide

/-- Randfälle beim Schwimmbecken: 100 m³ meldepflichtig, 1 Liter mehr baubewilligungspflichtig. -/
theorem pool_randfaelle :
    verfahren (.schwimmbecken (kubikmeter 100) (qm 40) 150 0) Lage.hausgarten = some .mitteilung ∧
    verfahren (.schwimmbecken (kubikmeter 100 + 1) (qm 40) 150 0) Lage.hausgarten
      = some .bewilligung ∧
    verfahren (.schwimmbecken (kubikmeter 40) (qm 20) 150 0) Lage.hausgarten = some .mitteilung := by
  decide

/-- Die Stufen bei Photovoltaik: Dach bis 3,50 m Meldung, darüber vereinfachtes Verfahren; Freifläche
    bis 100 kW p Meldung, über 100 bis 500 kW p vereinfachtes Verfahren, über 500 kW p
    Baubewilligung. -/
theorem pv_randfaelle :
    verfahren (.photovoltaik ⟨kilowatt 15, true, 350, true⟩) Lage.hausgarten = some .mitteilung ∧
    verfahren (.photovoltaik ⟨kilowatt 15, true, 351, true⟩) Lage.hausgarten
      = some .bewilligungVereinfacht ∧
    verfahren (.photovoltaik ⟨kilowatt 100, false, 300, false⟩) Lage.hausgarten = some .mitteilung ∧
    verfahren (.photovoltaik ⟨kilowatt 100 + 1, false, 300, false⟩) Lage.hausgarten
      = some .bewilligungVereinfacht ∧
    verfahren (.photovoltaik ⟨kilowatt 500, false, 300, false⟩) Lage.hausgarten
      = some .bewilligungVereinfacht ∧
    verfahren (.photovoltaik ⟨kilowatt 500 + 1, false, 300, false⟩) Lage.hausgarten
      = some .bewilligung := by
  decide

/-- Randfälle bei Carport (Schutzdach) und Einfriedung: 40 m² bzw. 1,5 m meldepflichtig, 1 dm² bzw.
    1 cm mehr vereinfachtes Verfahren. -/
theorem carport_einfriedung_randfaelle :
    verfahren (.carport (qm 40) 250) Lage.hausgarten = some .mitteilung ∧
    verfahren (.carport (qm 40 + 1) 250) Lage.hausgarten = some .bewilligungVereinfacht ∧
    verfahren (.einfriedung 150 30 false) Lage.hausgarten = some .mitteilung ∧
    verfahren (.einfriedung 151 30 false) Lage.hausgarten = some .bewilligungVereinfacht := by
  decide

/-- Eine Meldung (`mitteilung`) setzt voraus, dass die Abstandsvorschriften eingehalten werden
    (§ 21 Abs 4). -/
theorem melden_nur_mit_abstaenden (v : Vorhaben) (l : Lage)
    (h : verfahren v l = some .mitteilung) : l.abstandsflaechenEingehalten = true := by
  cases hc : l.abstandsflaechenEingehalten
  · unfold verfahren at h
    cases v <;> simp [meldung, hc] at h <;> split at h <;> simp_all <;> split at h <;> simp_all
  · rfl

/-- Ohne eingehaltene Abstände ist die Meldung gesperrt: das Modell antwortet `none`. -/
theorem keine_meldung_ohne_abstaende :
    verfahren (.einfriedung 100 30 false)
      { Lage.hausgarten with abstandsflaechenEingehalten := false } = none ∧
    verfahren (.einfriedung 100 30 false) { Lage.hausgarten with schutzzone := true } = none := by
  decide

/-- VwGH 2003/06/0064 (zu § 21 Abs 4 in der damaligen Fassung, ‚bewilligungsfreie Vorhaben‘), auf den
    heutigen Abs 4 angewendet: Ein Vorhaben, das seiner Art und Größe nach nur zu melden wäre, aber die
    Vorschriften über Abstände verletzt, ist vorschriftswidrig; die Behörde hat nach § 41 vorzugehen.
    `true` heißt: Dieser Fall steht im Modell fest. `false` heißt nicht, dass das Vorhaben rechtmäßig ist
    (Fluchtlinien, Widmung und die übrigen Vorschriften prüft das Modell nicht).
 -/
def meldungVerletztAbstandFestgestellt (v : Vorhaben) (l : Lage) : Bool :=
  !l.abstandsflaechenEingehalten &&
    decide (verfahren v { l with abstandsflaechenEingehalten := true } = some .mitteilung)

/-- Die Lücken des Modells außerhalb der Schutzzonen sind genau die vorschriftswidrigen Fälle: Für jedes
    Vorhaben und jede Lage hat `verfahren` genau dann keine Antwort, wenn die Lage eine Schutzzone ist
    oder `meldungVerletztAbstandFestgestellt` feststeht. -/
theorem verfahren_none_gdw (v : Vorhaben) (l : Lage) :
    verfahren v l = none ↔ l.schutzzone = true ∨ meldungVerletztAbstandFestgestellt v l = true := by
  cases h : l.abstandsflaechenEingehalten <;> cases hs : l.schutzzone <;> cases v <;>
    simp only [verfahren, meldungVerletztAbstandFestgestellt, meldung, h, hs] <;>
    (repeat' split) <;> simp_all

/-- Gartenhaus im Bauland ohne Schutzzone und ohne gewahrte Abstände: Für jede Grundfläche bis 40 m² und
    jede Höhe bis 5 m ist die bloß gemeldete Hütte vorschriftswidrig. -/
theorem gartenhaus_ohne_abstand_vorschriftswidrig (f h s : Nat) (d : Bool) (l : Lage)
    (hf : f ≤ qm 40) (hh : h ≤ 500) (hb : l.widmung.istBauland = true) (hs : l.schutzzone = false)
    (ha : l.abstandsflaechenEingehalten = false) :
    meldungVerletztAbstandFestgestellt (.gartenhaus f h s d) l = true := by
  simp [meldungVerletztAbstandFestgestellt, verfahren, meldung, hf, hh, hb, hs, ha]

/-- Anwendung der beiden allgemeinen Sätze auf die 22-m²-Hütte ohne gewahrte Abstände: vorschriftswidrig, und `verfahren` hat
    deshalb keine Antwort. -/
example : verfahren (.gartenhaus (qm 22) 300 1100 true) { Lage.hausgarten with abstandsflaechenEingehalten := false } = none :=
  (verfahren_none_gdw _ _).2 (Or.inr (gartenhaus_ohne_abstand_vorschriftswidrig _ _ _ _ _ (by decide) (by decide) rfl rfl rfl))

/-- Beispiel (nach dem Sachverhalt von VwGH 2003/06/0064, dort 22 m² und 1 m von der Grenze): Die Hütte
    ist vorschriftswidrig; mit gewahrten Abständen nicht; 41 m² sind gar nicht meldepflichtig. -/
example :
    meldungVerletztAbstandFestgestellt (.gartenhaus (qm 22) 300 1100 true)
      { Lage.hausgarten with nachbarabstand := meter 1, abstandsflaechenEingehalten := false } = true ∧
    meldungVerletztAbstandFestgestellt (.gartenhaus (qm 22) 300 1100 true) Lage.hausgarten = false ∧
    meldungVerletztAbstandFestgestellt (.gartenhaus (qm 41) 300 1100 true)
      { Lage.hausgarten with abstandsflaechenEingehalten := false } = false := by
  decide

end AustrianLawLean.StmkBauG
