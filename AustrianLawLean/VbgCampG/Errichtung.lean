import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VbgCampG.Bewilligung
import AustrianLawLean.VbgCampG.Verfahren

/-!
# Vorarlberger Campingplatzgesetz: Ausnahmen, Unterkünfte, Antrag, Bewilligung und Aufnahme des Betriebes (§§ 1 Abs 3 und 4, 2 Abs 6, 3, 4, 6 Campingplatzgesetz)

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 28. Dezember 2026, CC BY 4.0. Campingplatzgesetz (Gesetzesnummer `20000745`): § 1 (`LVB40045786`, ab 11. Juli 2026), § 2 (`LVB40045787`, ab 11. Juli 2026), § 9 (`LVB40045790`, ab 11. Juli 2026, gerechnet in `VbgCampG.Verfahren`), § 3 (`LVB40045788`), § 4 (`LVB40041564`, ab 1. Jänner 2021), § 6 (`LVB40033088`, ab 1. Jänner 2018), § 11 (`LVB40045792`, ab 11. Juli 2026).

Zitate:
* **§ 1 Abs 4 Campingplatzgesetz:** „Die Bestimmungen des § 2 Abs. 2 lit. c und § 11 gelten nicht für Campingplätze, die den gewerberechtlichen Vorschriften unterliegen.“
* **§ 2 Abs 6 Campingplatzgesetz:** „Sie dürfen nur an ständig wechselnde Gäste überlassen werden.“ Weiter: „Ansonsten dürfen auf Standplätzen keine anderen Unterkünfte als Zelte und Wohnwagen sowie Anlagen nach § 9 aufgestellt werden.“
* **§ 9 Abs 1 Campingplatzgesetz:** „dass sie jederzeit ortsveränderlich sind.“
* **§ 3 Abs 2 Campingplatzgesetz:** „die Zustimmung des Eigentümers, sofern die antragstellende Person nicht selbst Eigentümer des Baugrundstückes ist;“
* **§ 4 Abs 3 Campingplatzgesetz:** „hat jedenfalls die Anzahl der Standplätze festzulegen.“
* **§ 6 Abs 1 Campingplatzgesetz:** „Der Betrieb eines Campingplatzes darf erst aufgenommen werden, wenn“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gelesen sind die §§ 20 bis 25 (Übergang und Inkrafttreten). Gerechnet werden §§ 1 bis 3 und die Verweise in § 4 Abs 4 in der Fassung seit 11. Juli 2026, § 4 Abs 1 und 3 seit 1. Jänner 2021 (§ 24 Abs 1), § 6 seit 1. Jänner 2018 (§ 22 Abs 1). Jede Funktion nimmt einen Stichtag und gibt davor `none`.

## Rechtsprechung

Abfrage im RIS am 28. Dezember 2026. VwGH, Suche ‚Campingplatzgesetz Vorarlberg‘: ein Treffer (Ra 2024/06/0105 zu § 9 Abs 1); LVwG Vorarlberg: 12 Treffer, davon zwei gelesen (einer ohne Campingbezug), die übrigen nicht gelesen. Zu Versagung und Nachbarrechten nicht gesondert gesucht.

## Befunde

* **Gewerberechtliche Plätze sind von § 2 Abs 2 lit c und § 11 ausgenommen (`gewerbe_ausnahmen`).** Lit c ist nach dem geltenden Text der Naturschutz; siehe ‚Spannungen‘.
* **Zelt, Wohnwagen und Anlagen nach § 9 sind nur unter den Bedingungen des § 9 zulässig (`zelt_wohnwagen_anlage_bedingungen`).**
* **Die Bewilligung verlangt eine Wertung zu den öffentlichen Interessen (`bewilligung_offen`).**
* **Der Betrieb darf nur beginnen, wenn auch die Platzordnung vorliegt (`beginn_ohne_platzordnung`).**

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* LGBl.Nr. 34/2026 hat die alte lit b des § 2 Abs 2 (Störungen der Benützer durch die Nachbarschaft) gestrichen; die Nachbarregel ist von lit c auf lit b gerückt, der Naturschutz von lit d auf lit c. § 1 Abs 4, § 4 Abs 4 und § 11 verweisen weiter auf lit c; § 11 nennt dabei ausdrücklich die „Interessen der Nachbarn“. Vermutlich ein nicht angepasster Verweis. Das Modell führt beim Verweis auf lit c den Wortlaut und gibt für lit b `offen`.

## Nicht modelliert

* § 3 Abs 3 bis 5 und 7 (Einbringungswege, weitere Ausfertigungen, Verordnung), § 4 Abs 2 (Auflagen, Befristung: Ermessen) und Abs 5 (Zustellung).
* § 2 Abs 1 bis 5 (Widmung, Lage, Wasserversorgung, Gestaltung, Einrichtungen) geht als eine Wertung `entsprichtPar2` ein; § 2 Abs 6 vierter Satz und Abs 7 stehen in `VbgCampG.Bewilligung`, § 5 ebendort.
* § 20 (bestehende Plätze bei Inkrafttreten 1981: keine Versagung mangels Widmung) rechnet `VbgCampG.Bewilligung.widmungVersagt`; `zuErteilen` kennt diese Ausnahme nicht, die Widmung steckt dort in der Wertung `entsprichtPar2`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 3 und 4, 2 Abs 6, 3, 4, 6 Campingplatzgesetz Vorarlberg | `gewerbe_ausnahmen`, `bewilligung_offen`, `beginn_ohne_platzordnung`, `mobilheim_nur_inhaber`, `zelt_wohnwagen_anlage_bedingungen`

namespace AustrianLawLean.VbgCampG.Errichtung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- LGBl.Nr. 34/2026: seit 11. Juli 2026. -/
def seit2026 : Datum := ⟨2026, 7, 11⟩

/-- LGBl.Nr. 78/2017: seit 1. Jänner 2018. -/
def seit2018 : Datum := ⟨2018, 1, 1⟩

/-- LGBl.Nr. 24/2021: seit 1. Jänner 2021. -/
def seit2021 : Datum := ⟨2021, 1, 1⟩

/-! ## Ausnahmen (§ 1 Abs 3 und 4) -/

/-- Anlass einer Aufstellung. -/
inductive Anlass where
  | katastrophenhilfe
  | rettungsdienst
  | beauftragteRettung
  | bundesheer
  | sonst
  deriving DecidableEq, Repr

/-- § 1 Abs 3: Gilt das Gesetz für das Aufstellen beweglicher Unterkünfte bei diesem Anlass (Einsätze und Übungen)? `none` vor dem 11. Juli 2026. -/
def gesetzGilt (stichtag : Datum) (a : Anlass) (einsatzOderUebung : Bool) : Option Bool :=
  if Datum.lt stichtag seit2026 then none
  else some (match a with | .sonst => true | _ => !einsatzOderUebung)

theorem einsaetze_ausgenommen :
    gesetzGilt ⟨2026, 9, 1⟩ .bundesheer true = some false ∧ gesetzGilt ⟨2026, 9, 1⟩ .rettungsdienst true = some false ∧
      gesetzGilt ⟨2026, 9, 1⟩ .bundesheer false = some true ∧ gesetzGilt ⟨2026, 9, 1⟩ .sonst true = some true ∧
      gesetzGilt ⟨2026, 7, 10⟩ .bundesheer true = none := by
  decide

/-- Die Bestimmungen, nach denen § 1 Abs 4 gefragt werden kann. -/
inductive Regel where
  | par2Abs2LitA
  | par2Abs2LitB
  | par2Abs2LitC
  | par11
  | sonstige
  deriving DecidableEq, Repr

/-- § 1 Abs 4: Gilt die Regel für einen Platz? Ausgenommen sind für gewerberechtliche Plätze § 11 und, nach dem Wortlaut, § 2 Abs 2 lit c, seit LGBl.Nr. 34/2026 der Naturschutz. Bis zum 10. Juli 2026 war lit c die Nachbarregel, die jetzt lit b ist; ob die Ausnahme (auch) lit b meint, ist deshalb `offen`. `none` vor dem 11. Juli 2026. -/
def giltFuerPlatz (stichtag : Datum) (gewerblich : Bool) (r : Regel) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else some (if !gewerblich then .ja else
    match r with
    | .par2Abs2LitC | .par11 => .nein
    | .par2Abs2LitB => .offen
    | .par2Abs2LitA | .sonstige => .ja)

/-- **Satz:** Beim gewerberechtlichen Platz entfallen nach dem Wortlaut lit c und § 11; ob lit b gilt, bleibt offen. -/
theorem gewerbe_ausnahmen :
    giltFuerPlatz ⟨2026, 9, 1⟩ true .par2Abs2LitC = some .nein ∧ giltFuerPlatz ⟨2026, 9, 1⟩ true .par11 = some .nein ∧
      giltFuerPlatz ⟨2026, 9, 1⟩ true .par2Abs2LitB = some .offen ∧ giltFuerPlatz ⟨2026, 9, 1⟩ true .par2Abs2LitA = some .ja ∧
      giltFuerPlatz ⟨2026, 9, 1⟩ false .par2Abs2LitB = some .ja ∧ giltFuerPlatz ⟨2026, 9, 1⟩ false .par11 = some .ja ∧
      giltFuerPlatz ⟨2026, 7, 10⟩ true .par11 = none := by
  decide

/-! ## Unterkünfte auf Standplätzen (§ 2 Abs 6) -/

/-- Wie Zelt oder Wohnwagen auf dem Standplatz stehen. -/
structure Aufstellung where
  /-- § 9 Abs 1 Satz 1: jederzeit ortsveränderlich aufgestellt. (Wertung.) -/
  ortsveraenderlich : Wertung
  /-- Wie viele Tage aufgestellt (§ 9 Abs 2; kurze Unterbrechungen zählen mit). -/
  tage : Nat
  dauerstandplatz : Bool
  /-- § 2 Abs 6 vierter Satz: Ergebnis von `VbgCampG.Bewilligung.dauerAnteilOk` für den Platz; `none`, wenn nicht geprüft. Nur beim Dauerstandplatz erheblich. -/
  dauerAnteil : Option Bool
  deriving DecidableEq, Repr

/-- Eine Unterkunft auf einem Standplatz. -/
inductive Unterkunft where
  | zelt (a : Aufstellung)
  | wohnwagen (a : Aufstellung)
  | mobilheimOderBungalow
  | anlageNachPar9 (b : Verfahren.Bauteil)
  | andere
  deriving DecidableEq, Repr

/-- § 9 Abs 1 und 2 und § 2 Abs 6 vierter Satz für Zelt und Wohnwagen: `nein`, wenn länger als acht Wochen ohne Dauerstandplatz oder nicht ortsveränderlich. Ist beim Dauerstandplatz die Höchstzahl des Platzes nicht als gewahrt bekannt, `offen`: Die Grenze gilt für die Anzahl und sagt nicht, welcher Dauerstandplatz zu viel ist. -/
def zeltOderWohnwagen (stichtag : Datum) (a : Aufstellung) : Wertung :=
  if Verfahren.aufstelldauerZulaessig stichtag a.tage a.dauerstandplatz == some false then .nein
  else Wertung.und a.ortsveraenderlich (if !a.dauerstandplatz || a.dauerAnteil == some true then .ja else .offen)

/-- § 2 Abs 6 erster bis dritter Satz: Darf die Unterkunft auf dem Standplatz sein? Zelt und Wohnwagen nach `zeltOderWohnwagen`. Eine Anlage nach § 9 nur, soweit § 9 Abs 1 und 3 (`VbgCampG.Verfahren.bauteilZulaessig`) sie erlaubt; `uebrigeVoraussetzungen` steht bei ihr für die Vorgaben einer Verordnung nach § 2 Abs 8 lit c. Mobilheime und Bungalows nur, wenn der Inhaber sie aufstellt und sie nur an ständig wechselnde Gäste überlässt; `uebrigeVoraussetzungen` steht bei ihnen für Anteil (höchstens die Hälfte, `VbgCampG.Bewilligung`), Bewilligung (§ 3 Abs 1 lit b) und Größe (§ 2 Abs 7). `none` vor dem 11. Juli 2026. -/
def unterkunftZulaessig (stichtag : Datum) (u : Unterkunft) (aufgestelltVomInhaber nurWechselndeGaeste : Bool) (uebrigeVoraussetzungen : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else some (match u with
    | .zelt a | .wohnwagen a => zeltOderWohnwagen stichtag a
    | .anlageNachPar9 b => Wertung.und ((Verfahren.bauteilZulaessig stichtag b).getD .offen) uebrigeVoraussetzungen
    | .mobilheimOderBungalow => if aufgestelltVomInhaber && nurWechselndeGaeste then uebrigeVoraussetzungen else .nein
    | .andere => .nein)

/-- **Satz:** Ein Mobilheim eines Gastes oder für Dauergäste ist nicht zulässig; andere Unterkünfte gibt es nicht. -/
theorem mobilheim_nur_inhaber :
    unterkunftZulaessig ⟨2026, 9, 1⟩ .mobilheimOderBungalow true true .ja = some .ja ∧
      unterkunftZulaessig ⟨2026, 9, 1⟩ .mobilheimOderBungalow false true .ja = some .nein ∧
      unterkunftZulaessig ⟨2026, 9, 1⟩ .mobilheimOderBungalow true false .ja = some .nein ∧
      unterkunftZulaessig ⟨2026, 9, 1⟩ .andere true true .ja = some .nein ∧
      unterkunftZulaessig ⟨2026, 7, 11⟩ .andere true true .ja = some .nein ∧
      unterkunftZulaessig ⟨2026, 7, 10⟩ .andere true true .ja = none := by
  decide

/-- **Satz:** Zelt und Wohnwagen sind nicht in jedem Fall zulässig, und eine Anlage nach § 9 mit durchgehendem Fundament ist es nie. -/
theorem zelt_wohnwagen_anlage_bedingungen :
    let t : Datum := ⟨2026, 9, 1⟩
    unterkunftZulaessig t (.zelt ⟨.ja, 56, false, none⟩) false false .nein = some .ja ∧
      unterkunftZulaessig t (.wohnwagen ⟨.ja, 57, false, none⟩) false false .ja = some .nein ∧
      unterkunftZulaessig t (.wohnwagen ⟨.nein, 10, false, none⟩) false false .ja = some .nein ∧
      unterkunftZulaessig t (.wohnwagen ⟨.ja, 200, true, some true⟩) false false .ja = some .ja ∧
      unterkunftZulaessig t (.wohnwagen ⟨.ja, 200, true, some false⟩) false false .ja = some .offen ∧
      unterkunftZulaessig t (.wohnwagen ⟨.ja, 200, true, none⟩) false false .ja = some .offen ∧
      unterkunftZulaessig t (.anlageNachPar9 (.anbau false ⟨true, .nein, .ja, .ja⟩)) false false .ja = some .nein ∧
      unterkunftZulaessig t (.anlageNachPar9 (.anbau false Verfahren.musterBauweise)) false false .ja = some .ja ∧
      unterkunftZulaessig t (.anlageNachPar9 (.anbau false Verfahren.musterBauweise)) false false .offen = some .offen := by
  decide

/-! ## Bewilligungspflicht und Antrag (§ 3) -/

/-- Vorhaben. -/
inductive Vorhaben where
  | errichtung
  | erweiterung
  | mobilheimAufstellen
  | mobilheimAendern (vonEinflussAufZulaessigkeit : Bool)
  | sonstiges
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Braucht das Vorhaben eine Bewilligung? Eine Änderung eines Mobilheimes oder Bungalows nur, wenn sie wesentlich ist, also auf die Zulässigkeit Einfluss haben kann. `none` vor dem 11. Juli 2026. -/
def bewilligungspflichtig (stichtag : Datum) : Vorhaben → Option Bool := fun v =>
  if Datum.lt stichtag seit2026 then none
  else some (match v with
    | .errichtung | .erweiterung | .mobilheimAufstellen => true
    | .mobilheimAendern w => w
    | .sonstiges => false)

theorem bewilligung_noetig :
    bewilligungspflichtig ⟨2026, 9, 1⟩ .errichtung = some true ∧ bewilligungspflichtig ⟨2026, 9, 1⟩ .erweiterung = some true ∧
      bewilligungspflichtig ⟨2026, 9, 1⟩ (.mobilheimAendern true) = some true ∧
      bewilligungspflichtig ⟨2026, 9, 1⟩ (.mobilheimAendern false) = some false ∧
      bewilligungspflichtig ⟨2026, 9, 1⟩ .sonstiges = some false ∧ bewilligungspflichtig ⟨2026, 7, 10⟩ .errichtung = none := by
  decide

/-- § 3 Abs 2 Satz 3: Beilagen eines Antrags; die Zustimmung des Eigentümers nur, wenn die antragstellende Person nicht selbst Eigentümer ist. -/
inductive Beilage where
  | zustimmung
  | plaeneUndBeschreibungen
  deriving DecidableEq, Repr

def beilagen (stichtag : Datum) (selbstEigentuemer : Bool) : Option (List Beilage) :=
  if Datum.lt stichtag seit2026 then none
  else some ((if selbstEigentuemer then [] else [.zustimmung]) ++ [.plaeneUndBeschreibungen])

theorem beilagen_faelle :
    beilagen ⟨2026, 9, 1⟩ false = some [.zustimmung, .plaeneUndBeschreibungen] ∧ beilagen ⟨2026, 7, 11⟩ true = some [.plaeneUndBeschreibungen] ∧
      beilagen ⟨2026, 7, 10⟩ true = none := by
  decide

/-! ## Erteilung (§ 4) -/

/-- § 4 Abs 1: Die Bewilligung ist zu erteilen, wenn das Vorhaben § 2 und den Verordnungen entspricht und keine anderen öffentlichen Interessen entgegenstehen. `none` vor dem 1. Jänner 2021. -/
def zuErteilen (stichtag : Datum) (entsprichtPar2 keineAnderenInteressen : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2021 then none else some (Wertung.und entsprichtPar2 keineAnderenInteressen)

theorem bewilligung_offen :
    let t : Datum := ⟨2026, 9, 1⟩
    zuErteilen t .ja .offen = some .offen ∧ zuErteilen t .nein .offen = some .nein ∧ zuErteilen t .ja .ja = some .ja ∧
      zuErteilen t .offen .ja = some .offen ∧ zuErteilen ⟨2020, 12, 31⟩ .ja .ja = none := by
  decide

/-- Ist das Vorhaben eine Errichtung oder Erweiterung (§ 3 Abs 1 lit a)? -/
def istVorhabenLitA : Vorhaben → Bool
  | .errichtung | .erweiterung => true
  | _ => false

/-- § 4 Abs 3: Der Bewilligungsbescheid zur Errichtung oder Erweiterung (§ 3 Abs 1 lit a) hat die Zahl der Standplätze festzulegen. -/
def standplatzzahlImBescheid (stichtag : Datum) (v : Vorhaben) : Option Bool :=
  if Datum.lt stichtag seit2021 then none else some (istVorhabenLitA v)

theorem standplatzzahl_nur_errichtung :
    standplatzzahlImBescheid ⟨2026, 9, 1⟩ .errichtung = some true ∧ standplatzzahlImBescheid ⟨2021, 1, 1⟩ .erweiterung = some true ∧
      standplatzzahlImBescheid ⟨2026, 9, 1⟩ .mobilheimAufstellen = some false ∧ standplatzzahlImBescheid ⟨2020, 12, 31⟩ .errichtung = none := by
  decide

/-- Die Interessen des § 2 Abs 2: lit a Benützer, lit b Nachbarn, lit c Naturschutz und Landschaftsentwicklung. -/
inductive Interesse where
  | benuetzer
  | nachbarn
  | naturUndLandschaft
  deriving DecidableEq, Repr

/-- § 4 Abs 4: Hat ein Nachbar im Verfahren nach § 3 Abs 1 lit a (Errichtung, Erweiterung) einen Rechtsanspruch? `none` vor dem 11. Juli 2026. Der Wortlaut nennt § 2 Abs 2 lit c, seit LGBl.Nr. 34/2026 den Naturschutz; gemeint war bis dahin mit lit c die Nachbarregel, jetzt lit b. Deshalb: lit c `ja` (Wortlaut), lit b `offen`. Für gewerberechtliche Plätze nimmt § 1 Abs 4 die lit c aus (`nein` nach dem Wortlaut). Zu lit a und zu anderen Verfahren sagt der Absatz nichts (`offen`). -/
def nachbarRechtsanspruch (stichtag : Datum) (gewerblich istNachbar : Bool) (v : Vorhaben) (i : Interesse) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else some (
    if !istNachbar then .nein
    else if !istVorhabenLitA v then .offen
    else match i with | .naturUndLandschaft => (if gewerblich then .nein else .ja) | _ => .offen)

theorem nachbar_anspruch :
    let t : Datum := ⟨2026, 9, 1⟩
    nachbarRechtsanspruch t false true .erweiterung .naturUndLandschaft = some .ja ∧
      nachbarRechtsanspruch t false true .errichtung .nachbarn = some .offen ∧
      nachbarRechtsanspruch t false true .mobilheimAufstellen .naturUndLandschaft = some .offen ∧
      nachbarRechtsanspruch t false false .errichtung .nachbarn = some .nein ∧
      nachbarRechtsanspruch t true true .erweiterung .naturUndLandschaft = some .nein ∧
      nachbarRechtsanspruch ⟨2026, 7, 10⟩ false true .errichtung .nachbarn = none := by
  decide

/-! ## Aufnahme des Betriebes (§ 6) -/

/-- § 6 Abs 1: Darf der Betrieb aufgenommen werden? Der Platz entspricht den Bewilligungen (lit a), eine Platzordnung nach § 8 liegt vor (lit b), und die allenfalls nötigen Bewilligungen anderer Landesgesetze liegen vor (lit c, `andereVorliegen` ist `true`, wenn keine nötig sind). `none` vor dem 1. Jänner 2018. -/
def betriebDarfBeginnen (stichtag : Datum) (entsprichtBewilligung : Wertung) (platzordnung andereVorliegen : Bool) : Option Wertung :=
  if Datum.lt stichtag seit2018 then none
  else some (Wertung.und entsprichtBewilligung (if platzordnung && andereVorliegen then .ja else .nein))

theorem beginn_ohne_platzordnung :
    betriebDarfBeginnen ⟨2026, 9, 1⟩ .ja false true = some .nein ∧ betriebDarfBeginnen ⟨2026, 9, 1⟩ .ja true false = some .nein ∧
      betriebDarfBeginnen ⟨2026, 9, 1⟩ .ja true true = some .ja ∧ betriebDarfBeginnen ⟨2026, 9, 1⟩ .offen true true = some .offen ∧
      betriebDarfBeginnen ⟨2017, 12, 31⟩ .ja true true = none := by
  decide

/-- § 6 Abs 2: Wer den Betrieb aufnimmt oder als Inhaber übernimmt, zeigt es schriftlich an. -/
def anzeigePflichtig (stichtag : Datum) (aufnahme inhaberwechsel : Bool) : Option Bool :=
  if Datum.lt stichtag seit2018 then none else some (aufnahme || inhaberwechsel)

theorem anzeige_faelle_vbgcamp :
    anzeigePflichtig ⟨2026, 9, 1⟩ true false = some true ∧ anzeigePflichtig ⟨2018, 1, 1⟩ false true = some true ∧
      anzeigePflichtig ⟨2026, 9, 1⟩ false false = some false ∧ anzeigePflichtig ⟨2017, 12, 31⟩ true true = none := by
  decide

end AustrianLawLean.VbgCampG.Errichtung
