import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Feldschutzgesetz 2000 (Ausschnitt: Waldbewuchs an der Grenze, Beseitigungsauftrag, Strafen)

Quelle: RIS, Gesamttext in Kraft am 29. Dezember 2026, Lizenz CC BY 4.0. Dokumentnummern der
zitierten Bestimmungen: § 6 `LTI40035642` (seit 1. 1. 2014), § 7 `LTI40007983` (seit 13. 9. 2000),
§ 10 `LTI40039722` (seit 1. 5. 2017). Frühere Fassungen von § 6 (bis 31. 12. 2013) und § 10 (bis
30. 4. 2017) sind nicht gelesen. Die Funktionen geben die Rechtslage ab diesen
Daten wieder; für früher begangene Fälle sind sie nicht beurteilt.

## Geltungsbeginn

§ 13 (`LTI40039547`) Abs 1: das Gesetz tritt „mit dem Ablauf des Tages der Kundmachung“ in Kraft (in der Fassung ab 13. 9.
2000; § 13 Abs 2 hebt das Tiroler Feldschutzgesetz, LGBl. Nr. 8/1989, auf). Übergangsregeln für Fälle davor
gibt es im Gesetz nicht. Die Pflicht des § 6 gilt in der Fassung ab 1. 1. 2014, die Strafdrohung des § 10 in
der Fassung ab 1. 5. 2017. Die Funktionen nehmen den maßgeblichen Tag als Datum und geben davor `none`: § 6 vor dem
1. 1. 2014, § 7 Abs 4 vor dem 13. 9. 2000, § 10 vor dem 1. 5. 2017.

§ 6 Abs 1: „Grundflächen, die bisher nicht Wald waren, sind bei der Umwandlung in Wald […] entlang der
Grenze zu fremden landwirtschaftlichen Grundflächen in einer Breite von zehn Metern von forstlichem
Bewuchs freizuhalten.“

§ 6 Abs 2: „Die Verpflichtung nach Abs. 1 besteht nicht, wenn die Aufforstung in Erfüllung einer durch
Gesetz oder Verordnung oder in einer Entscheidung festgelegten Verpflichtung, ausgenommen die
Verpflichtung zur Ersatzaufforstung nach § 18 Abs. 1 lit. c und Abs. 2 des Forstgesetzes 1975, erfolgt.“

§ 7 Abs 4: „Ein Auftrag nach Abs. 1 darf nicht mehr erteilt werden, wenn a) seit der Aufforstung
mindestens fünf Jahre verstrichen sind, b) Grundflächen nach § 4 Abs. 2 und 3 des Forstgesetzes 1975 als
Wald gelten, ab diesem Zeitpunkt oder c) im Falle der Naturverjüngung ein Überschirmungsgrad von fünf
Zehnteln der Grundfläche erreicht wurde.“

§ 10 Abs 1: „Wer a) einen Feldfrevel nach § 2 Abs. 1 und 2 begeht, b) einer Erhaltungspflicht nach § 4
Abs. 1 nicht nachkommt, c) der Verpflichtung nach § 6 Abs. 1 nicht nachkommt, solange ein
Beseitigungsauftrag nach § 7 Abs. 1 erteilt werden darf, begeht eine Verwaltungsübertretung und ist von
der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 2.200,– Euro zu bestrafen.“

§ 10 Abs 2: „… mit einer Geldstrafe bis zu 3.500,– Euro zu bestrafen.“ Die Tatbestände: Nichtbefolgung
eines Entfernungsauftrags nach § 9 und Verstoß gegen die Duldungspflicht nach § 11 Abs 3.

§ 10 Abs 3: „Wer Klärschlamm oder ein Produkt, das Klärschlamm enthält, auf landwirtschaftliche
Grundflächen ausbringt oder eine solche Ausbringung duldet, begeht eine Verwaltungsübertretung und ist
von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 7.000,– Euro zu bestrafen.“

## Rechtsprechung

Wortsuche im RIS am 29. Dezember 2026 (‚Feldschutzgesetz‘; VwGH, VfGH, OGH; Landesverwaltungsgerichte nicht abgefragt). Von den
VwGH-Treffern zum Tiroler Gesetz sind die neuesten gelesen: Ra 2018/06/0065 (ECLI:AT:VWGH:2020:RA2018060065.L00),
Ra 2017/06/0101 (ECLI:AT:VWGH:2018:RA2017060101.L00), Ra 2017/06/0109 (ECLI:AT:VWGH:2018:RA2017060109.L00),
Ra 2015/07/0124 (ECLI:AT:VWGH:2015:RA2015070124.L00) und Ra 2015/07/0047 (ECLI:AT:VWGH:2017:RA2015070047.L00). Keine davon
entscheidet zu § 6, § 7 Abs 4 oder § 10 Abs 1 lit c. Ältere Treffer sind nicht gelesen. Das Modell stützt sich auf keine
Entscheidung.

## Befunde

* `mindestabstand_grenze`: Bei 999 cm Abstand verletzt die Aufforstung § 6 Abs 1, bei 1000 cm nicht
  (Lesart: die zehn Meter sind frei, wenn der Bewuchs mindestens zehn Meter von der Grenze steht).
* `pflicht_ausgenommen`: Eine Aufforstung nach Gesetz, Verordnung oder Bescheid fällt aus § 6 Abs 1
  heraus, eine Ersatzaufforstung nach § 18 Forstgesetz dagegen nicht (`pflicht_ausgenommen`,
  `ersatz_nicht_ausgenommen`).
* `auftrag_fuenf_jahre`: Ein Beseitigungsauftrag ist nach 59 vollendeten Monaten noch zulässig, nach 60
  nicht mehr; bei Naturverjüngung entscheidet der Überschirmungsgrad von 5/10 (`auftrag_ueberschirmung`).
* `auftrag_ausschluss_bleibt`: Für lit a: Sind 60 Monate verstrichen, bleibt der Auftrag bei jeder längeren
  Dauer ausgeschlossen.
* `c_strafbar_beispiele`: Ein Verstoß gegen § 6 Abs 1 ist nach § 10 Abs 1 lit c bei 59 Monaten strafbar, bei
  60 Monaten nicht mehr (Wortlaut „solange“).
* `strafe_klaerschlamm_hoechst`: Die Höchststrafe für das Ausbringen von Klärschlamm (7.000 Euro, § 10
  Abs 3) ist die höchste der drei Stufen.

## Nicht modelliert

* § 2 Abs 1 bis 5 (Feldfrevel, Begriff des unbefugten Handelns, Liste der Handlungen): Die Übertretung des
  § 10 Abs 1 lit a ist nur als Fall geführt, ohne ihre Tatbestandsmerkmale.
* § 7 Abs 2 und 3.
* § 1 (Feldgut), § 3 (Viehweide), § 4 (Erhaltung von Einfriedungen: Erhaltungspflicht, Wiederherstellung und
  die 30-jährige Übung nach § 4 Abs 3). Die Erhaltungspflicht ist nur als Tatbestand in § 10 Abs 1 lit b
  erwähnt, nicht als Rechenregel.
* § 5 (Verfahren: wer den Antrag stellen darf, Parteistellung, Rechtsnachfolge) und die Frist des
  Beseitigungsauftrags nach § 7 Abs 1 („innerhalb einer angemessen festzusetzenden Frist“): Tatfrage, nicht modelliert.
* § 6 und § 10 in ihren früheren Fassungen (vor 1. 1. 2014 und vor 1. 5. 2017): nicht gelesen.
* § 8 (Klärschlamm-Verbot) und § 9 (Entfernungsauftrag mit einer von der Behörde angemessen festzusetzenden Frist).
* § 10 Abs 4 (Versuch ist strafbar) und Abs 5 (die Geldstrafe fließt der Gemeinde zu), § 11 (Betreten),
  § 12 (Gemeinde, eigener Wirkungsbereich), § 12a (Umsetzung der Richtlinie 86/278/EWG), § 13 (Inkrafttreten,
  Außerkrafttreten des Feldschutzgesetzes 1989).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 10 Tiroler Feldschutzgesetz 2000 | `mindestabstand_grenze`, `auftrag_fuenf_jahre`, `c_strafbar_beispiele`

namespace AustrianLawLean.TirFeldSchG.Feldschutz

open AustrianLawLean.Grundlagen (Datum)

/-- Ab diesem Tag gilt die gelesene Fassung des § 6. -/
def beginn6 : Datum := ⟨2014, 1, 1⟩

/-- Ab diesem Tag gilt die gelesene Fassung des § 7 (Kundmachung des Gesetzes). -/
def beginn7 : Datum := ⟨2000, 9, 13⟩

/-- Ab diesem Tag gilt die gelesene Fassung des § 10. -/
def beginn10 : Datum := ⟨2017, 5, 1⟩

/-! ## Mindestabstand zum Wald (§ 6) -/

/-- § 6 Abs 1: die freizuhaltende Breite von zehn Metern, in Zentimetern gezählt. -/
def freihaltebreiteCm : Nat := 1000

/-- Sachverhalt einer Grundfläche an der Grenze zu fremdem landwirtschaftlichem Grund. Alle Felder
sind Pflichtangaben; eine Voreinstellung gibt es nur im Muster unten. -/
structure Grundflaeche where
  /-- § 6 Abs 1: die Grundfläche war bisher nicht Wald. -/
  bisherKeinWald : Bool
  /-- § 6 Abs 1: die Umwandlung in Wald erfolgt durch Aufforstung oder Naturverjüngung. -/
  umwandlungDurchBewuchs : Bool
  /-- § 6 Abs 1: Abstand des forstlichen Bewuchses zur Grenze, in Zentimetern. -/
  abstandCm : Nat
  /-- § 6 Abs 1: die Grenze verläuft zu fremden landwirtschaftlichen Grundflächen. -/
  grenzeZuFremderLandwirtschaft : Bool
  /-- § 6 Abs 3: Aufforstung (Säen oder Pflanzen) im Unterschied zur Naturverjüngung. -/
  aufforstung : Bool
  /-- § 6 Abs 2: Verpflichtung durch Gesetz, Verordnung oder Entscheidung. -/
  pflichtDurchGesetzOderBescheid : Bool
  /-- § 6 Abs 2: die Aufforstung ist eine Ersatzaufforstung nach § 18 Forstgesetz 1975. -/
  ersatzaufforstung : Bool

/-- Muster für Beispiele: eine Grundfläche, die bisher kein Wald war, zehn Meter von der Grenze entfernt
aufgeforstet, ohne Pflichtaufforstung. -/
def musterGrundflaeche : Grundflaeche :=
  { bisherKeinWald := true
    umwandlungDurchBewuchs := true
    grenzeZuFremderLandwirtschaft := true
    aufforstung := true
    abstandCm := 1000
    pflichtDurchGesetzOderBescheid := false
    ersatzaufforstung := false }

/-- § 6 Abs 1 und 2: die Verpflichtung zur Freihaltung trifft eine bisher nicht bewaldete Grundfläche an
fremdem landwirtschaftlichem Grund, die durch Aufforstung oder Naturverjüngung umgewandelt wird. Die
Ausnahme des Abs 2 gilt nur für eine Aufforstung in Erfüllung einer Pflicht, die keine Ersatzaufforstung
ist; die Naturverjüngung ist nicht befreit. `none` vor dem 1. Jänner 2014. -/
def verpflichtetNach6 (stichtag : Datum) (g : Grundflaeche) : Option Bool :=
  if Datum.lt stichtag beginn6 then none
  else some (g.bisherKeinWald && g.umwandlungDurchBewuchs && g.grenzeZuFremderLandwirtschaft &&
    !(g.aufforstung && g.pflichtDurchGesetzOderBescheid && !g.ersatzaufforstung))

/-- § 6 Abs 1: die Verpflichtung besteht und der Bewuchs steht näher als zehn Meter an der Grenze. -/
def mindestabstandVerletzt (stichtag : Datum) (g : Grundflaeche) : Option Bool :=
  (verpflichtetNach6 stichtag g).map fun p => p && decide (g.abstandCm < freihaltebreiteCm)

/-- Lesart (zehn Meter sind frei): bei 999 cm verletzt, bei 1000 cm nicht. -/
theorem mindestabstand_grenze :
    mindestabstandVerletzt ⟨2026, 1, 1⟩ { musterGrundflaeche with abstandCm := 999 } = some true ∧
      mindestabstandVerletzt ⟨2026, 1, 1⟩ { musterGrundflaeche with abstandCm := 1000 } = some false := by
  decide

/-- § 6 Abs 2: eine Pflichtaufforstung ist ausgenommen, eine Ersatzaufforstung nicht, eine
Naturverjüngung in Erfüllung einer Pflicht ebenfalls nicht (Abs 2 nennt nur die Aufforstung). -/
theorem pflicht_ausgenommen :
    verpflichtetNach6 ⟨2026, 1, 1⟩ { musterGrundflaeche with pflichtDurchGesetzOderBescheid := true, abstandCm := 500 }
      = some false := by
  decide

theorem naturverjuengung_nicht_ausgenommen :
    verpflichtetNach6 ⟨2026, 1, 1⟩
      { musterGrundflaeche with
        pflichtDurchGesetzOderBescheid := true
        aufforstung := false
        abstandCm := 500 } = some true := by
  decide

theorem nicht_fremde_grenze_frei :
    mindestabstandVerletzt ⟨2026, 1, 1⟩
      { musterGrundflaeche with
        grenzeZuFremderLandwirtschaft := false
        abstandCm := 500 } = some false := by
  decide

theorem ersatz_nicht_ausgenommen :
    verpflichtetNach6 ⟨2026, 1, 1⟩
      { musterGrundflaeche with
        pflichtDurchGesetzOderBescheid := true
        ersatzaufforstung := true
        abstandCm := 500 } = some true := by
  decide

/-- Wenn der Bewuchs unter zehn Metern steht und die Pflicht gilt, ist der Abstand verletzt. Nicht die
Aufforstung allein, sondern das Zusammentreffen beider Voraussetzungen bewirkt das. -/
theorem verletzt_unter_grenze (stichtag : Datum) (g : Grundflaeche) (hp : verpflichtetNach6 stichtag g = some true)
    (ha : g.abstandCm < freihaltebreiteCm) : mindestabstandVerletzt stichtag g = some true := by
  simp [mindestabstandVerletzt, hp, ha]

/-! ## Beseitigungsauftrag und Ausschluss (§ 7 Abs 4) -/

/-- Sachverhalt für § 7 Abs 4. -/
structure Bewuchsstand where
  /-- Vollendete Monate seit der Aufforstung (Lesart: Monate, damit die Grenze nach 60 Monaten liegt);
  `none` bei Naturverjüngung ohne Aufforstung. -/
  aufforstungMonate : Option Nat
  /-- Naturverjüngung: Bewuchs ist nicht angepflanzt, sondern aufgekommen. -/
  naturverjuengung : Bool
  /-- Höchster bisher erreichter Überschirmungsgrad in Zehnteln („erreicht wurde“: einmal erreicht,
  bleibt er erreicht, auch wenn der Bewuchs später lichter wird). -/
  ueberschirmungZehntel : Nat
  /-- § 7 Abs 4 lit b: die Grundfläche gilt nach § 4 Abs 2 und 3 Forstgesetz als Wald. -/
  alsWaldGilt : Bool

/-- Muster: weder Aufforstungsdauer noch Naturverjüngung angegeben, Überschirmung null. -/
def musterBewuchsstand : Bewuchsstand :=
  { aufforstungMonate := none
    naturverjuengung := false
    ueberschirmungZehntel := 0
    alsWaldGilt := false }

/-- § 7 Abs 4: der Auftrag darf nicht mehr erteilt werden, wenn eine der drei Bedingungen erfüllt ist. `none` vor dem
13. September 2000. -/
def auftragAusgeschlossen (stichtag : Datum) (b : Bewuchsstand) : Option Bool :=
  if Datum.lt stichtag beginn7 then none
  else some ((match b.aufforstungMonate with
    | some m => decide (60 ≤ m)
    | none => false) ||
  b.alsWaldGilt ||
  (b.naturverjuengung && decide (5 ≤ b.ueberschirmungZehntel)))

theorem auftrag_fuenf_jahre :
    auftragAusgeschlossen ⟨2026, 1, 1⟩ { musterBewuchsstand with aufforstungMonate := some 59 } = some false ∧
      auftragAusgeschlossen ⟨2026, 1, 1⟩ { musterBewuchsstand with aufforstungMonate := some 60 } = some true := by
  decide

theorem auftrag_ueberschirmung :
    auftragAusgeschlossen ⟨2026, 1, 1⟩
        { musterBewuchsstand with naturverjuengung := true, ueberschirmungZehntel := 4 } = some false ∧
      auftragAusgeschlossen ⟨2026, 1, 1⟩
        { musterBewuchsstand with naturverjuengung := true, ueberschirmungZehntel := 5 } = some true := by
  decide

/-- Für lit a: der Ausschluss bleibt bei jeder späteren Frist bestehen; ist die Frist von fünf Jahren
erreicht, bleibt der Auftrag ausgeschlossen, wie lang der Zeitraum auch wird. -/
theorem auftrag_ausschluss_bleibt (stichtag : Datum) (hs : Datum.lt stichtag beginn7 = false) (m : Nat) (h : 60 ≤ m) :
    auftragAusgeschlossen stichtag { musterBewuchsstand with aufforstungMonate := some m } = some true := by
  simp [auftragAusgeschlossen, musterBewuchsstand, hs, h]

/-! ## Verwaltungsübertretungen und Strafrahmen (§ 10) -/

/-- Die Tatbestände des § 10, nach Abs und Litera des Gesetzes geordnet. -/
inductive Tat where
  /-- § 10 Abs 1 lit a: Feldfrevel nach § 2 Abs 1 und 2. -/
  | feldfrevel
  /-- § 10 Abs 1 lit b: Nichterhaltung einer Einfriedung nach § 4 Abs 1. -/
  | einfriedung
  /-- § 10 Abs 1 lit c: Verstoß gegen die Freihaltung nach § 6 Abs 1. -/
  | mindestabstand
  /-- § 10 Abs 2 lit a: Entfernungsauftrag nach § 9 nicht befolgt. -/
  | nichtEntfernt
  /-- § 10 Abs 2 lit b: Duldungspflicht nach § 11 Abs 3 nicht erfüllt. -/
  | duldungNach11
  /-- § 10 Abs 3: Klärschlamm oder Produkt mit Klärschlamm ausgebracht oder die Ausbringung geduldet. -/
  | klaerschlammAusbringen

/-- Höchstbetrag der Geldstrafe in Cent (Abs 1: 2.200 Euro, Abs 2: 3.500 Euro, Abs 3: 7.000 Euro). -/
def hoechstCent : Tat → Nat
  | .feldfrevel => 220000
  | .einfriedung => 220000
  | .mindestabstand => 220000
  | .nichtEntfernt => 350000
  | .duldungNach11 => 350000
  | .klaerschlammAusbringen => 700000

/-- Die Höchststrafe gilt nur für Taten nach der Fassung ab 1. 5. 2017; für frühere Taten gibt das Modell
kein Ergebnis (`none`), weil die frühere Fassung nicht gelesen ist. -/
def hoechstCentAb (tattag : Datum) (t : Tat) : Option Nat :=
  if Datum.lt tattag beginn10 then none else some (hoechstCent t)

theorem hoechst_stichtag :
    hoechstCentAb ⟨2017, 5, 1⟩ Tat.feldfrevel = some 220000 ∧ hoechstCentAb ⟨2017, 4, 30⟩ Tat.feldfrevel = none := by
  decide

/-- § 10 Abs 1 lit c: strafbar ist der Verstoß gegen die Freihaltung nach § 6 Abs 1, und zwar nur, solange
ein Beseitigungsauftrag nach § 7 Abs 1 erteilt werden darf (Eingaben: Verstoß und „nicht ausgeschlossen“). `none` vor
dem 1. Mai 2017. -/
def strafbarLitC (tattag : Datum) (verstossGegen6 : Bool) (auftragNochMoeglich : Bool) : Option Bool :=
  if Datum.lt tattag beginn10 then none else some (verstossGegen6 && auftragNochMoeglich)

/-- Die Strafbarkeit nach lit c verlangt den Verstoß und, dass der Auftrag noch möglich ist (ausgewiesen: entfaltet die Definition). -/
theorem c_strafbar_nur_solange (tattag : Datum) (hs : Datum.lt tattag beginn10 = false) (v a : Bool) :
    strafbarLitC tattag v (!a) = some true ↔ (v = true ∧ a = false) := by
  cases v <;> cases a <;> simp [strafbarLitC, hs]

theorem c_strafbar_beispiele :
    strafbarLitC ⟨2026, 1, 1⟩ true true = some true ∧ strafbarLitC ⟨2026, 1, 1⟩ true false = some false ∧
      strafbarLitC ⟨2026, 1, 1⟩ false true = some false ∧ strafbarLitC ⟨2017, 4, 30⟩ true true = none ∧
      strafbarLitC ⟨2017, 5, 1⟩ true true = some true ∧
      mindestabstandVerletzt ⟨2026, 1, 1⟩ { musterGrundflaeche with abstandCm := 500 } = some true ∧
      auftragAusgeschlossen ⟨2026, 1, 1⟩ { musterBewuchsstand with aufforstungMonate := some 59 } = some false := by
  decide

theorem strafe_klaerschlamm_hoechst :
    hoechstCent Tat.klaerschlammAusbringen > hoechstCent Tat.feldfrevel ∧
      hoechstCent Tat.klaerschlammAusbringen > hoechstCent Tat.nichtEntfernt := by
  decide

/-- Die drei Stufen: 2.200 Euro (Abs 1), 3.500 Euro (Abs 2), 7.000 Euro (Abs 3). -/
theorem hoechst_stufen :
    hoechstCent Tat.mindestabstand = 220000 ∧ hoechstCent Tat.nichtEntfernt = 350000 ∧
      hoechstCent Tat.duldungNach11 = 350000 ∧ hoechstCent Tat.klaerschlammAusbringen = 700000 := by
  decide

/-- § 7 Abs 4 lit b: Gilt die Fläche als Wald, ist der Auftrag ausgeschlossen. -/
example : auftragAusgeschlossen ⟨2000, 9, 13⟩ { musterBewuchsstand with alsWaldGilt := true } = some true ∧
    auftragAusgeschlossen ⟨2000, 9, 12⟩ { musterBewuchsstand with alsWaldGilt := true } = none ∧
    verpflichtetNach6 ⟨2013, 12, 31⟩ musterGrundflaeche = none ∧
    verpflichtetNach6 ⟨2014, 1, 1⟩ musterGrundflaeche = some true := by decide

/-- § 6 Abs 1: War die Fläche schon Wald oder entsteht kein Bewuchs, besteht die Pflicht nicht. -/
example : verpflichtetNach6 ⟨2026, 1, 1⟩ { musterGrundflaeche with bisherKeinWald := false } = some false ∧
    verpflichtetNach6 ⟨2026, 1, 1⟩ { musterGrundflaeche with umwandlungDurchBewuchs := false } = some false := by decide

/-- § 7 Abs 4 lit c: Ohne Naturverjüngung schließt die Überschirmung allein nicht aus. -/
example : auftragAusgeschlossen ⟨2026, 1, 1⟩ { musterBewuchsstand with ueberschirmungZehntel := 5 } = some false := by decide

end AustrianLawLean.TirFeldSchG.Feldschutz
