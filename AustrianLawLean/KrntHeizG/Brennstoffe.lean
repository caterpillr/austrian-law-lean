import AustrianLawLean.KrntHeizG.Verordnung

/-!
# Kärntner Heizungsanlagenverordnung (K-HeizVO): Zulässige Brennstoffe und Lagerung (§§ 12 und 13)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Heizungsanlagenverordnung – K-HeizVO (Gesetzesnummer 20000402), Fassung vom
2. Jänner 2027: § 12 (`LKT40016448`), seit 1. Dezember 2019; § 13 (`LKT40016412`), seit 1. April 2015. Abgerufen am 2. Jänner 2027.

Zitate (wörtlich, Auszug):
* § 12 Abs 1: „Brenn- bzw. Kraftstoffe dürfen in Feuerungsanlagen bzw. Blockheizkraftwerken nur verfeuert werden, wenn sie folgende Anforderungen erfüllen“
* § 12 Abs 1, Heizöl leicht: „Zulässig nur in neu errichteten Feuerungsanlagen > 400 kW Nennwärmeleistung und bis 1. 1. 2018 in bestehenden Anlagen > 70 kW Nennwärmeleistung.“
* § 12 Abs 2: „Das Verbrennen von Stoffen, die für die Heizungsanlage nicht bestimmt sind, insbesondere von Abfällen jeglicher Art, ist verboten.“
* § 12 Abs 3: „und zumindest bis zum vollständigen Verbrauch aufzubewahren“
* § 13 Z 3: „Holz- und Rindenpellets: Eine Lagerung ist nur in eigens für diesen Brennstoff hergestellten Behältern oder nur innerhalb von trockenen Räumen zulässig.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 12 gilt in der gelesenen Fassung seit 1. Dezember 2019 (davor `LKT40016411` mit anderen Anforderungen): davor antwortet das Modell
`none`. § 13 gilt seit 1. April 2015. Nach § 23 Abs 4 gelten beide für die ab Inkrafttreten der Verordnung neu angelieferten oder
eingelagerten Brennstoffe.

## Betriebsvorschriften des Bundes

§ 5a nimmt Anlagen unter Gewerbe-, Abfallwirtschafts- und Elektrizitätsrecht des Bundes aus, § 2 Abs 3 K-HeizG für seinen
6. Abschnitt auch solche unter Kesselrecht. Die Eingabe `bundesrecht` erfasst alle vier.

## Kundmachung nach dem gelesenen Text

LGBl Nr. 72/2026 (19. November 2026) ändert unter anderem das Kärntner Heizungsanlagengesetz, nach seinem Titel nicht die K-HeizVO. Sein
Text wurde nicht gelesen. Die am 2. Jänner 2027 abgerufene konsolidierte Fassung des Gesetzes weist noch keine Fassung daraus aus.

## Lesarten

* **Heizöl leicht:** Die Übergangsfrist für bestehende Anlagen über 70 kW ist am 1. Jänner 2018 abgelaufen, also vor dem Beginn der
  gelesenen Fassung; seither bleibt nur die neu errichtete Anlage über 400 kW.
* **Schwefel** wird in Millionstel (ppm, Massenanteil) gerechnet: 0,0010 % sind 10, 0,20 % sind 2000. Bei festen fossilen Brennstoffen
  in Milligramm je Megajoule (0,30 g/MJ sind 300).
* **Abs 4 (Chlorgehalt):** Mit Abgasreinigung, die 30 mg/Nm³ Chlorwasserstoff gewährleistet, oder in einer Versuchsanlage entfällt nur
  die Chlorgrenze; die Anforderung an die Materialien bleibt.

## Rechtsprechung

Keine Entscheidung gefunden (abgefragt am 2. Jänner 2027): Die Suchen nach ‚K-HeizVO‘ und ‚Heizungsanlagenverordnung‘ in den Rechtssätzen
und Entscheidungstexten von VwGH, LVwG und VfGH ergaben nichts; beim OGH wurden nur die Rechtssätze abgefragt, ebenfalls ohne Treffer.

## Befunde

* **Kein neu geliefertes Heizöl leicht in bestehenden Kesseln** (`heizoel_leicht_nur_neu`): Im geprüften Beispiel (500 kW, Fassung seit
  1. Dezember 2019) darf in einer bestehenden Anlage kein ab dem 1. April 2015 geliefertes Heizöl leicht mehr verfeuert werden; ältere Bestände erfasst § 12
  nicht (`altbestand_nicht_erfasst`).

## Nicht modelliert

* Die ÖNORMen und ÖVGW-Richtlinie, auf die die Tabelle für Beschaffenheit und Qualitätsklassen verweist; ob ein Brennstoff sie erfüllt,
  ist Eingabe (`norm`).
* Welche Brennstoffe der Hersteller nennt (Abs 2) ist Tatsache und Eingabe.
* § 13 verlangt neben Lagerart auch Vorkehrungen gegen Feuchtigkeit; ob sie getroffen sind, ist Eingabe.
-/

-- Modultabelle: §§ 12 und 13 K-HeizVO (zulässige Brennstoffe, Schwefel und Chlor, Nachweisbelege, Lagerung von Holz, Kohle und Pellets) | `heizoel_leicht_nur_neu`, `chlor_grenze`, `lager_beispiele`

namespace AustrianLawLean.KrntHeizG.Brennstoffe

open AustrianLawLean.Grundlagen

/-- Brennstoffe des § 12 Abs 1. -/
inductive Brennstoff where
  | erdgas
  | fluessiggas
  | heizoelExtraLeicht
  | heizoelExtraLeichtBiogen
  | heizoelLeicht
  | heizoelMittel
  | heizoelSchwer
  | diesel
  | biogenerKraftstoff
  /-- Braun- und Steinkohle, Briketts, Torf, Koks (ohne Petrolkoks). -/
  | fossilFest
  | petrolkoks
  | stueckholz
  | holzhackgut
  | pellets
  /-- Sonstige und nicht standardisierte biogene Brennstoffe (Stroh, Ölsaaten, Holzwerkstoffreste, Pflanzenöl, Biogas usw). -/
  | sonstigeBiogen
  deriving DecidableEq, Repr

/-- Eigenschaften der Lieferung und der Anlage. Alle Felder sind Tatsachen. -/
structure Lieferung where
  stoff : Brennstoff
  /-- Die in der Tabelle genannte Norm oder Beschaffenheit ist erfüllt (bei biogenen Kraftstoffen auch die Herkunft). -/
  norm : Bool
  /-- Schwefel in ppm (flüssig) oder mg/MJ (fest fossil). -/
  schwefel : Nat
  /-- Wassergehalt in Zehntelprozent (Stückholz). -/
  wasser : Nat
  /-- Kann nach Holzschutz oder Beschichtung halogenorganische Verbindungen oder Schwermetalle enthalten (sonstige). -/
  belastet : Bool
  /-- Gesamtchlorgehalt in mg/kg Trockensubstanz (sonstige). -/
  chlor : Nat
  /-- Nennwärmeleistung der Anlage in kW. -/
  nennwaerme : Nat
  /-- Brennstoffwärmeleistung der Anlage in kW. -/
  brennstoffwaerme : Nat
  /-- Neu errichtete Feuerungsanlage. -/
  neuErrichtet : Bool
  /-- Abgasreinigung, die 30 mg/Nm³ Chlorwasserstoff gewährleistet, oder Versuchsanlage (Abs 4). -/
  chlorAusnahme : Bool
  /-- Tag der Anlieferung (§ 23 Abs 4). -/
  geliefert : Datum
  deriving DecidableEq, Repr

/-- Die Anforderung der Tabelle je Brennstoff (ohne die Fassungs- und Geltungsfragen), mit der Ausnahme von
der Chlorgrenze nach Abs 4.
@key 20000402/p12/abs1
@key 20000402/p12/abs4 -/
def erfuellt (l : Lieferung) : Bool :=
  match l.stoff with
  | .erdgas => l.norm
  | .fluessiggas => l.norm
  | .heizoelExtraLeicht => l.norm && decide (l.schwefel ≤ 10)
  | .heizoelExtraLeichtBiogen => l.norm && decide (l.schwefel ≤ 10)
  | .heizoelLeicht => l.norm && decide (l.schwefel ≤ 2000) && l.neuErrichtet && decide (400 < l.nennwaerme)
  | .heizoelMittel => l.norm && decide (l.schwefel ≤ 4000) && decide (5000 < l.brennstoffwaerme)
  | .heizoelSchwer => l.norm && decide (l.schwefel ≤ 10000) && decide (10000 < l.brennstoffwaerme)
  | .diesel => l.norm
  | .biogenerKraftstoff => l.norm
  | .fossilFest => decide (l.schwefel ≤ (if 400 < l.nennwaerme then 200 else 300))
  | .petrolkoks => false
  | .stueckholz => l.norm && decide (l.wasser ≤ 200)
  | .holzhackgut => l.norm
  | .pellets => l.norm
  | .sonstigeBiogen => !l.belastet && (decide (l.chlor ≤ 1500) || l.chlorAusnahme)

/-- § 12 Abs 1 mit §§ 5a und 23 Abs 4: Darf der Brennstoff am Tag `tag` verfeuert werden? `none`: vor dem 1. Dezember 2019, bei
Betriebsvorschriften des Bundes (der Abschnitt gilt dann nicht), bei Anlieferung vor dem 1. April 2015 (§ 12 gilt für diesen
Brennstoff nicht, § 23 Abs 4) oder nach dem Tag `tag`.
@key 20000402/p12/abs1 -/
def zulaessig (tag : Datum) (bundesrecht : Bool) (l : Lieferung) : Option Bool :=
  if Datum.lt tag Verordnung.giltAb || bundesrecht || Datum.lt l.geliefert ⟨2015, 4, 1⟩ || Datum.lt tag l.geliefert then none
  else some (erfuellt l)

/-- Was außer der Beschaffenheit nach Abs 2 verboten ist. -/
inductive Verbrannt where
  /-- Ein vom Hersteller genannter Brennstoff; `zulaessig`: Er ist auch zulässig (Abs 1, oder wegen § 23 Abs 4 davon nicht erfasst). -/
  | herstellerBrennstoff (zulaessig : Bool)
  /-- Nicht vom Hersteller genannt. -/
  | andererBrennstoff
  /-- Papier, Kartonagen oder handelsübliche Anzündhilfe, nur zum Anfeuern im dafür notwendigen Ausmaß. -/
  | anzuendhilfeZumAnfeuern
  /-- Papier, Kartonagen oder Anzündhilfe darüber hinaus. -/
  | anzuendhilfeAlsBrennstoff
  | abfall
  deriving DecidableEq, Repr

/-- § 12 Abs 2: Darf das am Tag `tag` in der Feuerungsanlage oder Feuerstätte verbrannt werden? `none`: vor dem 1. Dezember 2019
oder bei Betriebsvorschriften des Bundes (§ 5a).
@key 20000402/p12/abs2 -/
def verbrennenErlaubt (tag : Datum) (bundesrecht : Bool) (v : Verbrannt) : Option Bool :=
  if Datum.lt tag Verordnung.giltAb || bundesrecht then none else
  some (match v with
    | .herstellerBrennstoff z => z
    | .anzuendhilfeZumAnfeuern => true
    | _ => false)

/-- § 12 Abs 3: Muss ein Beleg noch aufbewahrt werden? Wer den Brennstoff von Dritten erworben hat, bewahrt den Beleg zumindest bis zum
vollständigen Verbrauch auf; `verbraucht`: vollständig verbraucht. Danach sagt Abs 3 nichts. `none`: vor dem 1. Dezember 2019, bei
Betriebsvorschriften des Bundes (§ 5a) oder Anlieferung vor dem 1. April 2015 (§ 23 Abs 4).
@key 20000402/p12/abs3 -/
def belegNoetig (tag geliefert : Datum) (bundesrecht vonDrittenErworben verbraucht : Bool) : Option Bool :=
  if Datum.lt tag Verordnung.giltAb || bundesrecht || Datum.lt geliefert ⟨2015, 4, 1⟩ then none
  else some (vonDrittenErworben && !verbraucht)

/-! ## Lagerung (§ 13) -/

/-- Fester Brennstoff nach § 13. -/
inductive Lagergut where
  | stueckholz
  /-- Hackgut, Kohle, Kohlenbriketts. -/
  | hackgutKohle
  | pellets
  /-- Holz- und Rindenbriketts. -/
  | holzbriketts
  deriving DecidableEq, Repr

/-- Tatsachen zum Lager. -/
structure Lager where
  innerhalbGebaeude : Bool
  /-- An einer luftigen Stelle. -/
  luftig : Bool
  gutGelueftet : Bool
  /-- Gegen Eindringen von Bodenfeuchtigkeit geschützt. -/
  bodenfeuchteSchutz : Bool
  /-- Gegen Eindringen von Regen und Schnee geschützt. -/
  regenSchutz : Bool
  trockenerRaum : Bool
  /-- Eigens für Pellets hergestellter Behälter. -/
  pelletBehaelter : Bool
  /-- Vorkehrungen gegen Feuchtigkeit und Kondenswasser. -/
  feuchteVorkehrung : Bool
  /-- Das Holz ist vorgetrocknet (Stückholz). -/
  vorgetrocknet : Bool
  /-- Tag der Einlagerung (§ 23 Abs 4). -/
  eingelagert : Datum
  deriving DecidableEq, Repr

/-- § 13: Genügt das Lager? `none` vor dem 1. April 2015 (Inkrafttreten der Verordnung), bei Betriebsvorschriften des Bundes (§ 5a),
bei Einlagerung vor dem 1. April 2015 (§ 23 Abs 4) oder nach dem Tag `tag`.
@key 20000402/p13/t1
@key 20000402/p13/z1
@key 20000402/p13/z2
@key 20000402/p13/z3
@key 20000402/p13/z4 -/
def lagerZulaessig (tag : Datum) (bundesrecht : Bool) (g : Lagergut) (l : Lager) : Option Bool :=
  if bundesrecht || Datum.lt tag ⟨2015, 4, 1⟩ || Datum.lt l.eingelagert ⟨2015, 4, 1⟩ || Datum.lt tag l.eingelagert then none else
  some (match g with
    | .stueckholz =>
      l.luftig && l.bodenfeuchteSchutz && l.regenSchutz &&
        (!l.innerhalbGebaeude || (l.gutGelueftet && l.vorgetrocknet))
    | .hackgutKohle => (l.innerhalbGebaeude && l.gutGelueftet) || (l.luftig && l.regenSchutz)
    | .pellets => (l.pelletBehaelter || l.trockenerRaum) && l.feuchteVorkehrung
    | .holzbriketts => l.trockenerRaum && l.feuchteVorkehrung)

/-! ## Sätze -/

/-- Muster: Stückholz mit 20 % Wasser in einer 30-kW-Anlage. -/
def musterLieferung : Lieferung :=
  { stoff := .stueckholz, norm := true, schwefel := 0, wasser := 200, belastet := false, chlor := 0, nennwaerme := 30
    brennstoffwaerme := 33, neuErrichtet := false, chlorAusnahme := false, geliefert := ⟨2026, 9, 1⟩ }

/-- Holz bis 20 % Wasser zulässig, 20,1 % nicht; Heizöl extra leicht bis 10 ppm Schwefel; Petrolkoks nie. -/
theorem wasser_schwefel_grenzen :
    zulaessig ⟨2027, 1, 2⟩ false musterLieferung = some true ∧
      zulaessig ⟨2027, 1, 2⟩ false { musterLieferung with wasser := 201 } = some false ∧
      zulaessig ⟨2027, 1, 2⟩ false { musterLieferung with stoff := .heizoelExtraLeicht, schwefel := 10 } = some true ∧
      zulaessig ⟨2027, 1, 2⟩ false { musterLieferung with stoff := .heizoelExtraLeicht, schwefel := 11 } = some false ∧
      zulaessig ⟨2027, 1, 2⟩ false { musterLieferung with stoff := .petrolkoks } = some false ∧
      zulaessig ⟨2027, 1, 2⟩ true musterLieferung = none ∧
      zulaessig ⟨2019, 11, 30⟩ false musterLieferung = none := by
  decide +kernel

/-- Heizöl leicht nur in neu errichteten Anlagen über 400 kW: eine bestehende Anlage mit 500 kW nicht, eine neue mit 400 kW nicht,
mit 401 kW schon. -/
theorem heizoel_leicht_nur_neu :
    zulaessig ⟨2027, 1, 2⟩ false { musterLieferung with stoff := .heizoelLeicht, schwefel := 2000, nennwaerme := 500 }
        = some false ∧
      zulaessig ⟨2027, 1, 2⟩ false { musterLieferung with stoff := .heizoelLeicht, schwefel := 2000, nennwaerme := 400, neuErrichtet := true } = some false ∧
      zulaessig ⟨2027, 1, 2⟩ false { musterLieferung with stoff := .heizoelLeicht, schwefel := 2000, nennwaerme := 401, neuErrichtet := true } = some true := by
  decide +kernel

/-- Mittleres Heizöl erst über 5 MW, schweres erst über 10 MW; Kohle bis 0,30 g/MJ, über 400 kW bis 0,20 g/MJ. -/
theorem schweres_heizoel_kohle :
    erfuellt { musterLieferung with stoff := .heizoelMittel, schwefel := 4000, brennstoffwaerme := 5000 } = false ∧
      erfuellt { musterLieferung with stoff := .heizoelMittel, schwefel := 4000, brennstoffwaerme := 5001 } = true ∧
      erfuellt { musterLieferung with stoff := .heizoelSchwer, schwefel := 10000, brennstoffwaerme := 10000 } = false ∧
      erfuellt { musterLieferung with stoff := .heizoelSchwer, schwefel := 10000, brennstoffwaerme := 10001 } = true ∧
      erfuellt { musterLieferung with stoff := .fossilFest, schwefel := 300, nennwaerme := 400 } = true ∧
      erfuellt { musterLieferung with stoff := .fossilFest, schwefel := 301, nennwaerme := 400 } = false ∧
      erfuellt { musterLieferung with stoff := .fossilFest, schwefel := 201, nennwaerme := 401 } = false := by
  decide

/-- Chlorgrenze 1500 mg/kg; mit gewährleisteter Abgasreinigung darf mehr verbrannt werden, behandeltes Holz nicht. -/
theorem chlor_grenze :
    erfuellt { musterLieferung with stoff := .sonstigeBiogen, chlor := 1500 } = true ∧
      erfuellt { musterLieferung with stoff := .sonstigeBiogen, chlor := 1501 } = false ∧
      erfuellt { musterLieferung with stoff := .sonstigeBiogen, chlor := 3000, chlorAusnahme := true } = true ∧
      erfuellt { musterLieferung with stoff := .sonstigeBiogen, belastet := true, chlorAusnahme := true } = false := by
  decide

/-- Abfall ist verboten, Papier nur zum Anfeuern, ein genannter Brennstoff nur, wenn er auch zulässig ist; der Beleg ist bis zum
vollständigen Verbrauch aufzubewahren. -/
theorem verbrennen_beleg :
    verbrennenErlaubt ⟨2027, 1, 2⟩ false .abfall = some false ∧
      verbrennenErlaubt ⟨2027, 1, 2⟩ false .anzuendhilfeZumAnfeuern = some true ∧
      verbrennenErlaubt ⟨2027, 1, 2⟩ false .anzuendhilfeAlsBrennstoff = some false ∧
      verbrennenErlaubt ⟨2027, 1, 2⟩ false .andererBrennstoff = some false ∧
      verbrennenErlaubt ⟨2027, 1, 2⟩ false (.herstellerBrennstoff true) = some true ∧
      verbrennenErlaubt ⟨2027, 1, 2⟩ false (.herstellerBrennstoff false) = some false ∧
      verbrennenErlaubt ⟨2027, 1, 2⟩ true .abfall = none ∧ verbrennenErlaubt ⟨2019, 11, 30⟩ false .abfall = none ∧
      belegNoetig ⟨2027, 1, 2⟩ ⟨2026, 9, 1⟩ false true false = some true ∧
      belegNoetig ⟨2027, 1, 2⟩ ⟨2026, 9, 1⟩ false true true = some false ∧
      belegNoetig ⟨2027, 1, 2⟩ ⟨2026, 9, 1⟩ false false false = some false ∧
      belegNoetig ⟨2027, 1, 2⟩ ⟨2026, 9, 1⟩ true true false = none ∧
      belegNoetig ⟨2027, 1, 2⟩ ⟨2015, 3, 31⟩ false true false = none := by
  decide +kernel

/-- § 23 Abs 4: Vor dem 1. April 2015 geliefertes Heizöl leicht und damals eingelagerte Bestände erfassen §§ 12 und 13 nicht. -/
theorem altbestand_nicht_erfasst :
    zulaessig ⟨2027, 1, 2⟩ false { musterLieferung with stoff := .heizoelLeicht, geliefert := ⟨2015, 3, 31⟩ } = none ∧
      zulaessig ⟨2027, 1, 2⟩ false { musterLieferung with stoff := .heizoelLeicht, geliefert := ⟨2015, 4, 1⟩ } = some false ∧
      lagerZulaessig ⟨2027, 1, 2⟩ false .holzbriketts
        { innerhalbGebaeude := false, luftig := true, gutGelueftet := false, bodenfeuchteSchutz := true, regenSchutz := true
          trockenerRaum := false, pelletBehaelter := false, feuchteVorkehrung := false, vorgetrocknet := false
          eingelagert := ⟨2015, 3, 31⟩ } = none := by
  decide +kernel

/-- Muster: offener, luftiger Holzstoß mit Dach und Unterlage. -/
def musterLager : Lager :=
  { innerhalbGebaeude := false, luftig := true, gutGelueftet := false, bodenfeuchteSchutz := true, regenSchutz := true
    trockenerRaum := false, pelletBehaelter := false, feuchteVorkehrung := false, vorgetrocknet := false, eingelagert := ⟨2026, 9, 1⟩ }

/-- Holzstoß im Freien zulässig; im Keller nur gut gelüftet und mit vorgetrocknetem Holz; Pellets im Silo mit Vorkehrung oder im
trockenen Raum; Holzbriketts nicht im Freien. -/
theorem lager_beispiele :
    lagerZulaessig ⟨2027, 1, 2⟩ false .stueckholz musterLager = some true ∧
      lagerZulaessig ⟨2027, 1, 2⟩ false .stueckholz { musterLager with innerhalbGebaeude := true, gutGelueftet := true }
        = some false ∧
      lagerZulaessig ⟨2027, 1, 2⟩ false .stueckholz { musterLager with innerhalbGebaeude := true, gutGelueftet := true, vorgetrocknet := true } = some true ∧
      lagerZulaessig ⟨2027, 1, 2⟩ false .hackgutKohle musterLager = some true ∧
      lagerZulaessig ⟨2027, 1, 2⟩ false .pellets { musterLager with pelletBehaelter := true, feuchteVorkehrung := true } = some true ∧
      lagerZulaessig ⟨2027, 1, 2⟩ false .pellets { musterLager with trockenerRaum := true } = some false ∧
      lagerZulaessig ⟨2027, 1, 2⟩ false .holzbriketts musterLager = some false ∧
      lagerZulaessig ⟨2015, 3, 31⟩ false .stueckholz musterLager = none ∧
      lagerZulaessig ⟨2027, 1, 2⟩ true .stueckholz musterLager = none := by
  decide +kernel

end AustrianLawLean.KrntHeizG.Brennstoffe
