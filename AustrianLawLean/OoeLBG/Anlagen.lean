import AustrianLawLean.OoeLBG.Grab
import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Leichenbestattungsgesetz 1985: Friedhöfe, Urnenstätten und Krematorien

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Leichenbestattungsgesetz 1985, Gesetzesnummer 10000224, Fassung vom 27. Dezember 2026, CC BY 4.0. §§ 31,
32, 33 (`LOO40024886`, `LOO40024887`, `LOO40024888`, in Kraft seit 19. April 2024); §§ 30, 34, 36 (`LOO40010397`,
`LOO40010401`, `LOO40010402`, seit 1. Mai 2010); § 35 (`LOO40003431`, seit 1. August 2002); § 38 (`LOO12002833`, seit
20. April 1985).

**§ 31 Abs 6 Satz 2:** „Wenn diese nicht binnen einer Frist von drei Monaten, insbesondere auf Grund von in der Person der
neuen Eigentümerin bzw. des neuen Eigentümers gelegenen Gründen, die zur Vermutung Anlass geben, dass die Voraussetzungen
des Abs. 3 Z 3 und 4 nicht erfüllt sein könnten, einen anderslautenden Bescheid erlässt, gilt die Weiterführung des Betriebs
der Bestattungsanlage durch die neue Eigentümerin oder den neuen Eigentümer als genehmigt.“

**§ 33 Abs 3 Satz 2:** „Die Beerdigung bzw. Einäscherung solcher Teile darf der Inhaber eines Friedhofes bzw. einer
Einäscherungsanlage nicht verweigern.“

## Geltungsbeginn

Jede Funktion gibt vor dem Inkrafttreten der genannten Fassung `none`.

## Rechnung (Lesarten)

* **§ 31 Abs 6:** Die drei Monate laufen ab der Anzeige. Ob sich das Ende auf einem Wochenende oder Feiertag nach § 33 Abs 2
  AVG verschiebt (Frist, in der die Behörde handelt), sagt der Text nicht: Zwischen dem rechnerischen und dem verschobenen Tag
  ist das Ergebnis `offen`.
* **§ 31 Abs 3** nennt für die Bewilligung die Ziffern 1 bis 9; welche Ziffern nach ihrem Wortlaut auf welche Anlage zutreffen,
  steht in `zifferZutreffend`.

## Rechtsprechung

VwGH 22. 9. 1995, 95/11/0278 (ECLI:AT:VWGH:1995:1995110278.X01), zu § 31 in einer früheren Fassung: »Die Bestimmungen des
LeichenbestattungsG OÖ 1985 über das Verfahren betreffend Errichtung oder Erweiterung einer Bestattungsanlage sehen eine Parteistellung von Nachbarn einer solchen Anlage nicht ausdrücklich vor.« Der Rechtssatz nennt als Umstände des Abs 3 den Bedarf und den klaglosen und pietätvollen Betrieb; die heutige Fassung zählt die Ziffern 1 bis 9 auf. Die Parteistellung ist nicht modelliert.

Abfragen am 27. Dezember 2026: Suchworte ‚Leichenbestattungsgesetz‘ und ‚Bestattungswesengesetz Burgenland‘ bei Vwgh, Justiz und
Vfgh (Rechtssätze; die Treffer des Vfgh betreffen die Steiermark, Wien und das B-VG) und beim Lvwg (Entscheidungstexte: zwei zu
Tirol, eine zu § 33 Bgld. LBwG, siehe `BgldLBG.Anlagen`); nach Norm bei Vwgh und Lvwg zu §§ 10, 15 und 31 Oö. und §§ 11 und
19 Bgld. (ein Treffer, zu § 31 Oö., siehe `OoeLBG.Anlagen`).

## Nicht modelliert

* § 30 Abs 3 (Umfang des privaten Betriebs), § 31 Abs 2 (Unterlagen), Abs 4 (Siedlungsgebiet), Abs 7 (dingliche Wirkung),
  Abs 8 (Aufsicht).
* § 32 Abs 1 Satz 2 Z 1 bis 4 nur als eine Wertung je Ziffer; § 34 Abs 2 (Inhalt der Friedhofsordnung), Abs 3 (Rechtsweg).
* § 36 Abs 2 (Auflagen), § 37, § 38a, § 38b (eigener Wirkungsbereich).
* Was ein dauernder und pietätvoller Betrieb ist: Wertungen.
-/

-- Modultabelle: §§ 30 bis 36 Oö. Leichenbestattungsgesetz 1985 | `fiktion_drei_monate`, `aufnahmepflicht_siedlungsgebiet`, `teile_nie_verweigern`

namespace AustrianLawLean.OoeLBG.Anlagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.OoeLBG.Grab (ab inKraft)

/-- Inkrafttreten der Fassung der §§ 30, 34 und 36. -/
def inKraft30 : Datum := ⟨2010, 5, 1⟩

/-- Inkrafttreten der Fassung des § 35. -/
def inKraft35 : Datum := ⟨2002, 8, 1⟩

/-- Die Bestattungsanlagen (§ 30 Abs 1). -/
inductive Anlage where
  | friedhof
  | urnenstaette
  | feuerbestattung
  deriving DecidableEq, Repr

/-- Wer betreiben darf (§ 30 Abs 2). -/
inductive Betreiber where
  | kommunal
  | konfessionell
  | privat
  /-- Andere. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 30 Abs 2: Kommt der Rechtsträger in Betracht? -/
def betreiberZulaessig (stichtag : Datum) (b : Betreiber) : Option Bool :=
  ab inKraft30 stichtag <|
    match b with
    | .sonst => false
    | _ => true

/-- § 30 Abs 4: Die Gemeinde muss Friedhof und Leichenhalle errichten, wenn nicht schon Friedhof und Halle eines anderen
Rechtsträgers mit ausreichender Vorsorge zur Verfügung stehen. -/
def gemeindeMussErrichten (stichtag : Datum) (andererFriedhofUndHalle ausreichend : Bool) : Option Bool :=
  ab inKraft30 stichtag (!(andererFriedhofUndHalle && ausreichend))

/-- Die Maßnahme an einer Anlage. -/
inductive Massnahme where
  | errichtung
  | wesentlicheAenderung
  | unwesentlicheAenderung
  /-- Ganz oder teilweise. -/
  | auflassung
  deriving DecidableEq, Repr

/-- § 31 Abs 1: Bewilligungspflicht. -/
def bewilligungspflichtig (stichtag : Datum) (m : Massnahme) : Option Bool :=
  ab inKraft stichtag <|
    match m with
    | .unwesentlicheAenderung => false
    | _ => true

/-- § 31 Abs 3: Welche Ziffer trifft nach ihrem Wortlaut auf die Anlage zu? Z 1 bis 3, 5 und 9 allgemein; Z 4 Friedhof und
Urnenstätte; Z 6 Friedhöfe; Z 7 Friedhöfe und Feuerbestattungsanlagen; Z 8 Feuerbestattungsanlagen. -/
def zifferZutreffend (a : Anlage) (z : Nat) : Bool :=
  match z with
  | 1 | 2 | 3 | 5 | 9 => true
  | 4 => a == .friedhof || a == .urnenstaette
  | 6 => a == .friedhof
  | 7 => a == .friedhof || a == .feuerbestattung
  | 8 => a == .feuerbestattung
  | _ => false

/-- § 31 Abs 3: Ist die Bewilligung zur Errichtung oder wesentlichen Änderung zu erteilen? `erfuellt z` ist die Wertung zur
Ziffer `z`; verlangt werden alle zutreffenden. -/
def bewilligungZuErteilen (stichtag : Datum) (a : Anlage) (erfuellt : Nat → Wertung) : Option Wertung :=
  ab inKraft stichtag <|
    ([1, 2, 3, 4, 5, 6, 7, 8, 9].filter (zifferZutreffend a)).foldl (fun w z => Wertung.und w (erfuellt z)) .ja

/-- § 31 Abs 5: Die Auflassung ist zu bewilligen, wenn die Anlage einem klaglosen und pietätvollen Betrieb nicht mehr
entspricht. Zur Auflassung in anderen Fällen sagt der Satz nichts (`offen`). -/
def auflassungZuBewilligen (stichtag : Datum) (nichtMehrEntsprechend : Wertung) : Option Wertung :=
  ab inKraft stichtag <|
    match nichtMehrEntsprechend with
    | .ja => .ja
    | _ => .offen

/-- § 31 Abs 4a: Aufzeichnungen über die Emissionsüberwachung fünf Jahre aufbewahren. `jahre` seit der Aufzeichnung. -/
def aufzeichnungAufbewahrenGenuegt (stichtag : Datum) (jahre : Nat) : Option Bool :=
  ab inKraft stichtag (decide (5 ≤ jahre))

/-- § 31 Abs 6: Gilt die Weiterführung nach Eigentumsübergang als genehmigt? `anzeige`: Tag der Anzeige; `untersagt`: Tag
eines anderslautenden Bescheids, `none` wenn keiner erging; `heute`: Tag der Frage. Liegt `heute` vor der Anzeige, ist die
Eingabe widersprüchlich (`offen`). -/
def weiterfuehrungGenehmigt (anzeige heute : Datum) (untersagt : Option Datum) : Option Wertung :=
  ab inKraft anzeige <|
    if Datum.lt heute anzeige then .offen else
    let rechnerisch := anzeige.plusMonate 3
    let verschoben := (Regel.avg33.ende (argKalender .offen) rechnerisch.toTag).spaet
    let nachRechnerisch := Datum.lt rechnerisch heute
    let nachVerschoben := decide (verschoben < heute.toTag)
    match untersagt with
    | some b =>
      if Datum.le b rechnerisch then .nein
      else if decide (b.toTag ≤ verschoben) then .offen
      else if nachVerschoben then .ja else .offen
    | none =>
      if nachVerschoben then .ja
      else if nachRechnerisch then .offen
      else .nein

/-- § 32 Abs 1: Bewilligung der Leichenhalle: Pietät, keine Bedenken, ausreichende Größe, Nahebereich. -/
def leichenhalleZuBewilligen (stichtag : Datum) (pietaet keineBedenken gross nahe : Wertung) : Option Wertung :=
  ab inKraft stichtag (Wertung.und (Wertung.und pietaet keineBedenken) (Wertung.und gross nahe))

/-- § 32 Abs 2: Der Rechtsträger des Friedhofs oder Krematoriums muss eine Halle errichten, außer es besteht in der Nähe eine
entsprechende Halle und ihre Nutzung ist vertraglich sichergestellt. -/
def traegerMussHalleErrichten (stichtag : Datum) (nachbarhalle vertraglichGesichert : Bool) : Option Bool :=
  ab inKraft stichtag (!(nachbarhalle && vertraglichGesichert))

/-- § 33 Abs 1: Darf die Bestattung verweigert werden? Für kommunale und private Träger bei Verstorbenen aus dem
Siedlungsgebiet nur, wenn gesetzliche Vorschriften entgegenstehen. `none`: Absatz 1 gibt dazu nichts her. -/
def verweigerungUnzulaessig (stichtag : Datum) (b : Betreiber) (ausSiedlungsgebiet gesetzSteht : Bool) : Option (Option Bool) :=
  ab inKraft stichtag <|
    match b with
    | .kommunal | .privat => if ausSiedlungsgebiet then some (!gesetzSteht) else none
    | _ => none

/-- § 33 Abs 2: Eine Religionsgemeinde darf die anständige Beerdigung eines Nichtangehörigen nicht verweigern bei einem
Familiengrab oder wenn im Umkreis der Ortsgemeinde des Sterbe- oder Fundorts kein Friedhof seiner Kirche ist. Sonst
sagt der Absatz nichts (`none`). -/
def religionsfriedhofPflicht (stichtag : Datum) (familiengrab eigenerFriedhofImUmkreis : Bool) : Option (Option Bool) :=
  ab inKraft stichtag (if familiengrab || !eigenerFriedhofImUmkreis then some true else none)

/-- § 33 Abs 3: Leichenteile und abgetrennte Körperteile zu beerdigen oder einzuäschern darf der Inhaber nicht verweigern. -/
def teilVerweigerungErlaubt (stichtag : Datum) : Option Bool :=
  ab inKraft stichtag false

/-- Was der Inhaber eines Friedhofs führen und erstellen muss (§§ 34 und 35). -/
inductive Unterlage where
  | friedhofsordnung
  | graeberbuch
  | uebersichtsplan
  deriving DecidableEq, Repr

/-- § 34 Abs 1 und § 35; § 38: sinngemäß auch für andere bewilligungsbedürftige Anlagen. -/
def unterlagen (stichtag : Datum) : Option (List Unterlage) :=
  ab inKraft30 stichtag [.friedhofsordnung, .graeberbuch, .uebersichtsplan]

/-- § 36 Abs 1: Sperre oder Schließung, wenn die Voraussetzungen des § 31 Abs 3 nicht mehr vorliegen; vorher Anhörung. -/
inductive Sperre where
  | sperrenOderSchliessen
  | nachAnhoerung
  | keine
  deriving DecidableEq, Repr

/-- § 36 Abs 1. -/
def sperre (stichtag : Datum) (voraussetzungenFallenWeg angehoert : Bool) : Option Sperre :=
  ab inKraft30 stichtag <|
    if !voraussetzungenFallenWeg then .keine
    else if angehoert then .sperrenOderSchliessen
    else .nachAnhoerung

/-! ## Sätze -/

/-- § 31 Abs 6: Ohne Bescheid ist am rechnerischen Ende der drei Monate noch nichts fingiert; am nächsten Werktag `offen`,
danach genehmigt. Anzeige am 30. September 2026: drei Monate später ist Mittwoch, der 30. Dezember 2026. -/
theorem fiktion_drei_monate :
    weiterfuehrungGenehmigt ⟨2026, 9, 30⟩ ⟨2026, 12, 30⟩ none = some .nein ∧
    weiterfuehrungGenehmigt ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ none = some .ja ∧
    weiterfuehrungGenehmigt ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ (some ⟨2026, 12, 30⟩) = some .nein ∧
    weiterfuehrungGenehmigt ⟨2026, 9, 30⟩ ⟨2027, 1, 5⟩ (some ⟨2027, 1, 4⟩) = some .ja ∧
    weiterfuehrungGenehmigt ⟨2024, 4, 18⟩ ⟨2026, 1, 1⟩ none = none := by decide +kernel

/-- Das Ende fällt auf Samstag, den 3. Oktober 2026: dazwischen `offen`, nach dem verschobenen Montag genehmigt. -/
theorem fiktion_am_wochenende :
    weiterfuehrungGenehmigt ⟨2026, 7, 3⟩ ⟨2026, 10, 3⟩ none = some .nein ∧
    weiterfuehrungGenehmigt ⟨2026, 7, 3⟩ ⟨2026, 10, 4⟩ none = some .offen ∧
    weiterfuehrungGenehmigt ⟨2026, 7, 3⟩ ⟨2026, 10, 5⟩ none = some .offen ∧
    weiterfuehrungGenehmigt ⟨2026, 7, 3⟩ ⟨2026, 10, 6⟩ none = some .ja ∧
    weiterfuehrungGenehmigt ⟨2026, 7, 3⟩ ⟨2026, 10, 6⟩ (some ⟨2026, 10, 5⟩) = some .offen := by decide +kernel

/-- § 33 Abs 1: Aus dem Siedlungsgebiet dürfen kommunale und private Träger nur verweigern, wenn ein Gesetz entgegensteht. -/
theorem aufnahmepflicht_siedlungsgebiet (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (b : Betreiber)
    (hb : b = .kommunal ∨ b = .privat) :
    verweigerungUnzulaessig stichtag b true false = some (some true) ∧
    verweigerungUnzulaessig stichtag b true true = some (some false) ∧
    verweigerungUnzulaessig stichtag b false false = some none := by
  rcases hb with rfl | rfl <;> simp [verweigerungUnzulaessig, ab, h]

example : verweigerungUnzulaessig ⟨2026, 1, 1⟩ .privat true false = some (some true) :=
  (aufnahmepflicht_siedlungsgebiet _ (by decide) _ (Or.inr rfl)).1

theorem verweigerung_faelle :
    verweigerungUnzulaessig ⟨2026, 1, 1⟩ .konfessionell true false = some none ∧
    religionsfriedhofPflicht ⟨2026, 1, 1⟩ true true = some (some true) ∧
    religionsfriedhofPflicht ⟨2026, 1, 1⟩ false false = some (some true) ∧
    religionsfriedhofPflicht ⟨2026, 1, 1⟩ false true = some none := by decide

/-- § 33 Abs 3: nie verweigern, für jeden Tag seit der Fassung. -/
theorem teile_nie_verweigern (stichtag : Datum) (h : Datum.le inKraft stichtag = true) :
    teilVerweigerungErlaubt stichtag = some false := by
  simp [teilVerweigerungErlaubt, ab, h]

example : teilVerweigerungErlaubt ⟨2030, 5, 5⟩ = some false := teile_nie_verweigern _ (by decide)

/-- § 31 Abs 3 nach Anlagen: Ein Mangel in einer zutreffenden Ziffer versagt, einer in einer unzutreffenden nicht. -/
theorem bewilligung_nach_anlage :
    bewilligungZuErteilen ⟨2026, 1, 1⟩ .feuerbestattung (fun z => if z == 6 || z == 4 then .nein else .ja) = some .ja ∧
    bewilligungZuErteilen ⟨2026, 1, 1⟩ .friedhof (fun z => if z == 6 then .nein else .ja) = some .nein ∧
    bewilligungZuErteilen ⟨2026, 1, 1⟩ .friedhof (fun z => if z == 8 then .nein else .ja) = some .ja ∧
    bewilligungZuErteilen ⟨2026, 1, 1⟩ .urnenstaette (fun z => if z == 7 || z == 6 || z == 8 then .nein else .ja) = some .ja ∧
    bewilligungZuErteilen ⟨2026, 1, 1⟩ .urnenstaette (fun z => if z == 4 then .nein else .ja) = some .nein ∧
    bewilligungZuErteilen ⟨2026, 1, 1⟩ .feuerbestattung (fun z => if z == 7 then .offen else .ja) = some .offen ∧
    bewilligungZuErteilen ⟨2026, 1, 1⟩ .feuerbestattung (fun z => if z == 9 then .nein else .ja) = some .nein := by decide

theorem anlagen_faelle :
    betreiberZulaessig ⟨2026, 1, 1⟩ .privat = some true ∧ betreiberZulaessig ⟨2026, 1, 1⟩ .sonst = some false ∧
    gemeindeMussErrichten ⟨2026, 1, 1⟩ true true = some false ∧ gemeindeMussErrichten ⟨2026, 1, 1⟩ true false = some true ∧
    gemeindeMussErrichten ⟨2026, 1, 1⟩ false true = some true ∧
    bewilligungspflichtig ⟨2026, 1, 1⟩ .errichtung = some true ∧
    bewilligungspflichtig ⟨2026, 1, 1⟩ .unwesentlicheAenderung = some false ∧
    bewilligungspflichtig ⟨2026, 1, 1⟩ .auflassung = some true ∧
    auflassungZuBewilligen ⟨2026, 1, 1⟩ .ja = some .ja ∧ auflassungZuBewilligen ⟨2026, 1, 1⟩ .nein = some .offen ∧
    aufzeichnungAufbewahrenGenuegt ⟨2026, 1, 1⟩ 4 = some false ∧ aufzeichnungAufbewahrenGenuegt ⟨2026, 1, 1⟩ 5 = some true ∧
    leichenhalleZuBewilligen ⟨2026, 1, 1⟩ .ja .ja .ja .ja = some .ja ∧
    leichenhalleZuBewilligen ⟨2026, 1, 1⟩ .ja .ja .nein .offen = some .nein ∧
    traegerMussHalleErrichten ⟨2026, 1, 1⟩ true true = some false ∧ traegerMussHalleErrichten ⟨2026, 1, 1⟩ true false = some true ∧
    unterlagen ⟨2026, 1, 1⟩ = some [.friedhofsordnung, .graeberbuch, .uebersichtsplan] ∧
    sperre ⟨2026, 1, 1⟩ true true = some .sperrenOderSchliessen ∧ sperre ⟨2026, 1, 1⟩ true false = some .nachAnhoerung ∧
    sperre ⟨2026, 1, 1⟩ false true = some .keine ∧ teilVerweigerungErlaubt ⟨2024, 4, 18⟩ = none := by decide

end AustrianLawLean.OoeLBG.Anlagen
