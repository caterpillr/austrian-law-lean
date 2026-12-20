import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UStG.Anlagen
import AustrianLawLean.UStG.OrtSonstigeLeistung
import AustrianLawLean.UStG.Vorsteuer

/-! # Rechnungsmerkmale und Steuersatzwechsel

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 10 (NOR40278068).

§ 10 Abs 1a Satz 1 (Auszug): „Die Steuer ermäßigt sich auf 4,9% für die Lieferungen und die Einfuhr der in Anlage 3 aufgezählten Gegenstände.“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* UStG 1994 § 3a (NOR40263525)
* UStG 1994 § 11 (NOR40273699)
* UStG 1994 § 12 (NOR40263528)
* UStG 1994 § 19 (NOR40273700)
* UStG 1994 § 26a (NOR40278069)
* UStG 1994 § 28 (NOR40279898)

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10004873/p10/abs1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z1/lita: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z1/litb: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z1/s1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z3/lita: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z3/litb: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z3/litc: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z3/litd: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z4/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z4/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z4/lita: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z4/litb: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z4/litc: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z4/litd: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z5: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z6/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z6/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z7: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z8: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z9: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs2/z10: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z1/lita: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z1/litb: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z1/litc/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z1/litc/strich1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z1/litc/strich2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z2/lita: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z2/litb: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z4: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z5: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z6/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z6/lita/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z6/lita/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z6/litb/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z6/litb/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z6/litc: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z7: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z8: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z9/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z9/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z10: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z11/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z11/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z11/satz3: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs3/z12: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs4/satz1: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs4/satz2: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.
@nicht-modelliert 10004873/p10/abs4/satz3: Nur der Vorrang der Anlage 3. Der anderweitig anwendbare Steuersatz ist Eingabe.

## Befunde

* **Annahme** (`pruefung`) — UStG § 11 Abs. 6 und § 19. Bezug zu #1045. Die Vollprüfung trennt den Ausschluss von der EU-Eigenschaft. Die bisherigen Rechnungspfade bleiben bestehen. Die Sachverhaltsmerkmale sind vorab zu belegen.
* **Modellabweichung** (`vorrang`) — UStG § 10 Abs. 1a und Anlage 3. Der bisherige pauschale Vorrang der Anlage 3 wird auf bestätigte Ausschließlichkeit begrenzt. Bei .nein kommt nur ein gesondert bestimmter Alternativsatz in Betracht. Bei .offen bleibt der Satz offen.

## Nicht modelliert

* Umstellung aller bestehenden Aufrufer, vollständige Kleinunternehmerprüfung und automatische Warenklassifikation.
-/
-- Modultabelle: Rechnungsmerkmale und Steuersatzwechsel | `Fall.auslandErforderlich`, `pruefung`, `widerspruchOhneErgebnis`

/- UStG §§ 11 Abs. 1 Z 2a, Abs. 6, 19 Abs. 1 Satz 2 und 1c, 3a Abs. 5.
   Stand 2026 nach § 28 Abs. 64. Österreichische Rechnungspflicht vorab
   geklärt, einschließlich Gutschrift. Keine Binnenmarktfälle nach Art. 11.
   Für die Leistung nach § 19 Abs. 1 Satz 2 sind die gesetzlichen Ausnahmen
   vorgelagert zu prüfen. Abs. 1c setzt die dort genannten Energielieferungen,
   § 3 Abs. 13 oder 14 und die inländische USt-Erfassung des Empfängers voraus.
   In beiden Fällen bleibt eine inländische, aber nicht beteiligte
   Betriebsstätte der gesonderten Prüfung vorbehalten. -/
namespace AustrianLawLean.UStG.Rechnungsfall
open AustrianLawLean.UStG.Rechnung
open AustrianLawLean.UStG.Vorsteuer
open AustrianLawLean.UStG.OrtSonstigeLeistung

inductive Fall where
  | inland | uebrigeEuRechnungspflicht
  | paragraph19Abs1Satz2 | paragraph19Abs1c | einfuhrVersand | sonstigerUebergang
  deriving DecidableEq, Repr

/-- Nur die fachlichen Eingaben. Die bisherigen beiden RC-Schalter werden
    daraus abgeleitet. reverseChargeEu bezeichnet nur den EU-Auslandsfall. Die weiteren
    Ausschlüsse verwenden die Vollprüfung. -/
structure Kontext where
  fall : Fall
  leistenderInland : Bool -- Sitz oder Betriebsstätte gemäß Rechnungsmodell
  anUnternehmer : Bool
  abzugsrechtLeistender : Bool
  kleinunternehmer : Bool
  deriving DecidableEq, Repr

def Fall.auslandErforderlich : Fall → Bool
  | .paragraph19Abs1Satz2 | .paragraph19Abs1c => true
  | _ => false

private def umstaende (k : Kontext) : Umstaende :=
  let rc := match k.fall with
    | .inland | .einfuhrVersand => false
    | _ => true
  { leistenderInland := k.leistenderInland, anUnternehmer := k.anUnternehmer,
    vorsteuerabzugsrecht := k.abzugsrechtLeistender, kleinunternehmer := k.kleinunternehmer,
    reverseCharge := rc, reverseChargeEu := k.fall == .uebrigeEuRechnungspflicht }

/-- § 11 Abs. 1 Z 2 und Abs. 1a: EU-Auslandsfall nur mit Übergang.
    § 12 Abs. 1: Unternehmenseigenschaft des Empfängers für den Abzug
    separat von der Schuldnerschaft prüfen. Bei unvereinbaren Angaben oder
    Kleinunternehmerbefreiung keine Freigabe und gesonderte Prüfung (none).
    Die Mängelliste deckt nur die Merkmale des Grundmodells ab.

    Annahme — UStG § 11 Abs. 6 und § 19. Bezug zu #1045. Die Vollprüfung trennt den Ausschluss von der EU-Eigenschaft. Die bisherigen Rechnungspfade bleiben bestehen. Die Sachverhaltsmerkmale sind vorab zu belegen. -/
def pruefung (k : Kontext) (b : Bezug) : Option (List Mangel × Ergebnis) :=
  if k.kleinunternehmer || (k.fall == .uebrigeEuRechnungspflicht && !k.leistenderInland) || (k.fall.auslandErforderlich && k.leistenderInland) then none
  else
    let u := umstaende k
    let voll := k.fall.auslandErforderlich || k.fall == .einfuhrVersand
    let fehler := if voll then mangelVoll u b.rechnung else mangel u b.rechnung
    let abzugAT : Ergebnis :=
      if k.fall == .uebrigeEuRechnungspflicht then .nichtAbziehbar .nichtImInland
      else if !k.anUnternehmer then .nichtAbziehbar .nichtFuerUnternehmen
      else
        -- Die Vollprüfung ersetzt nur die Rechnungsstufe in Vorsteuer.abzug.
        match abzug { b with umstaende := u } with
        | .abziehbar x =>
          if voll && !u.reverseCharge && !fehler.isEmpty then .nichtAbziehbar .rechnungMangelhaft
          else .abziehbar x
        | .nichtAbziehbar .zahlungFehlt =>
          if voll && !u.reverseCharge && !fehler.isEmpty then .nichtAbziehbar .rechnungMangelhaft
          else .nichtAbziehbar .zahlungFehlt
        | e => e
    some (fehler, abzugAT)

theorem widerspruchOhneErgebnis (k : Kontext) (b : Bezug)
    (h : k.fall.auslandErforderlich = true) (hi : k.leistenderInland = true) :
    pruefung k b = none := by simp [pruefung, h, hi]

theorem keinAbzugAusland (k : Kontext) (b : Bezug) (h : k.fall = .uebrigeEuRechnungspflicht)
    (hk : k.kleinunternehmer = false) (hi : k.leistenderInland = true) :
    (pruefung k b).map Prod.snd = some (.nichtAbziehbar .nichtImInland) := by
  simp [pruefung, h, hk, hi, Fall.auslandErforderlich]

/-- Nur § 19 Abs. 1 Satz 2. Unternehmerstatus nach § 3a Abs. 5 und
    öffentlich-rechtliche Eigenschaft dienen ausschließlich der Ermittlung
    des Schuldners. Sie begründen keinen Vorsteuerabzug. -/
def schuldnerAusland (art : Option Empfaenger) (jpoer : Bool) : Option Schuldner :=
  let kreis := if jpoer then some true else art.map (· == .unternehmer)
  kreis.map fun erfasst => steuerschuldner
    { sonstigeOderWerk := true, leistenderAusland := true, empfaengerUnternehmer := erfasst }

theorem keineVereinfachung (k : Kontext) (r : Rechnung) (h : k.fall = .paragraph19Abs1c) :
    (pruefung k { rechnung := r, steuer := 0, umstaende := {} }).map Prod.fst =
      (pruefung k { rechnung := r, steuer := 0, umstaende := {} }).map (fun _ => mangelVoll (umstaende k) r) := by
  simp [pruefung,h,Fall.auslandErforderlich]; split <;> simp

private def muster (f : Fall) : Kontext := ⟨f,!f.auslandErforderlich,true,!f.auslandErforderlich,false⟩
private def beleg : Bezug :=
  { rechnung := { gesamtbetrag := 30000, nummer := false }, steuer := 5000, umstaende := {} }

example : (pruefung (muster .uebrigeEuRechnungspflicht) beleg).map Prod.snd = some (.nichtAbziehbar .nichtImInland) ∧
    (pruefung ⟨.paragraph19Abs1Satz2,false,false,false,false⟩ beleg).map Prod.snd =
      some (.nichtAbziehbar .nichtFuerUnternehmen) ∧
    (pruefung ⟨.paragraph19Abs1Satz2,true,true,true,false⟩ beleg) = none ∧
    pruefung ⟨.paragraph19Abs1c,true,true,true,false⟩ beleg = none ∧
    (pruefung (muster .paragraph19Abs1c) beleg).map Prod.snd = some (.abziehbar 5000) ∧
    (pruefung ⟨.inland,true,true,false,true⟩ beleg) = none := by decide

example :
    (pruefung (muster .einfuhrVersand) {beleg with imInland := false}).map Prod.snd =
      some (.nichtAbziehbar .nichtImInland) ∧
    (pruefung (muster .einfuhrVersand) {beleg with fahrzeug := .pkw}).map Prod.snd =
      some (.nichtAbziehbar .personenkraftwagen) ∧
    (pruefung (muster .einfuhrVersand) beleg).map Prod.snd =
      some (.nichtAbziehbar .rechnungMangelhaft) := by decide

example : schuldnerAusland (empfaengerart .nein false) true = some .empfaenger ∧
    schuldnerAusland (empfaengerart .nein false) false = some .leistender ∧
    schuldnerAusland (empfaengerart .nein true) false = some .empfaenger ∧
    schuldnerAusland none false = none ∧
    kleinbetrag (umstaende (muster .inland)) { gesamtbetrag := 40000 } = true ∧
    kleinbetrag (umstaende (muster .inland)) { gesamtbetrag := 40001 } = false ∧
    (pruefung (muster .inland) beleg).map Prod.snd = some (.abziehbar 5000) ∧
    (pruefung (muster .einfuhrVersand) beleg).map Prod.snd = some (.nichtAbziehbar .rechnungMangelhaft) ∧
    (pruefung (muster .paragraph19Abs1Satz2) beleg).map (fun p => p.1.contains .nummerFehlt) = some true ∧
    (pruefung (muster .paragraph19Abs1Satz2) beleg).map Prod.snd = some (.abziehbar 5000) := by decide
end AustrianLawLean.UStG.Rechnungsfall

/- UStG § 10 Abs. 1a, § 28 Abs. 69 und Anlage 3 (BGBl. I Nr. 37/2026). Stand ab 2026. Nur steuerpflichtige
   Lieferungen und Einfuhren außerhalb § 26a Abs. 4. Ereignisdatum,
   nicht Rechnungsdatum. Warenklassifikation vorab geprüft. -/
namespace AustrianLawLean.UStG.Anlagen
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.UStG.Steuersatz

inductive SonstigerSatz where
  | normal | zehn | dreizehn
  deriving DecidableEq, Repr

def SonstigerSatz.satz : SonstigerSatz → Satz
  | .normal => .normal
  | .zehn => .zehn
  | .dreizehn => .dreizehn

/-- Keine Zuordnung zur Anlage 3 wird ausdrücklich von fehlenden Angaben
    unterschieden. Eine ungültige Ziffer führt zu keinem Ergebnis. -/
inductive Zuordnung where
  | keine | offen | position (z : Nat) (ausschliesslich : Wertung)
  deriving DecidableEq, Repr

def Zuordnung.gueltig : Zuordnung → Bool
  | .position z _ => Anlage.drei.hatZiffer z
  | _ => true

/-- Sondergebiet § 10 Abs. 4 außerhalb des Modells. sonst = none bedeutet
    unbekannter Alternativsatz, bei sicherem Vorrang unerheblich.

    Modellabweichung — UStG § 10 Abs. 1a und Anlage 3. Der bisherige pauschale Vorrang der Anlage 3 wird auf bestätigte Ausschließlichkeit begrenzt. Bei .nein kommt nur ein gesondert bestimmter Alternativsatz in Betracht. Bei .offen bleibt der Satz offen.
    @key 10004873/p10/abs1a/satz1, 10004873/p10/abs1a/satz2 -/
def vorrang (tag : Datum) (ware : Zuordnung) (sonst : Option SonstigerSatz) : Option Satz :=
  if !tag.gueltig || tag.jahr < 2026 || !ware.gueltig then none
  else if tag.lt ⟨2026,7,1⟩ then sonst.map SonstigerSatz.satz
  else match ware with
    | .offen => none
    | .keine => sonst.map SonstigerSatz.satz
    | .position _ w =>
      match w with
        | .offen => none
        | .nein => sonst.map SonstigerSatz.satz
        | .ja => satzEinfuhr .drei .ja

theorem vorher (d : Datum) (w : Zuordnung) (s : Option SonstigerSatz)
    (hw : w.gueltig = true) (hj : ¬ d.jahr < 2026)
    (hg : d.gueltig = true) (h : d.lt ⟨2026,7,1⟩ = true) :
    vorrang d w s = s.map SonstigerSatz.satz := by simp [vorrang, hg, hj, hw, h]

theorem beideVorgaenge (z : Nat) (h : Anlage.drei.hatZiffer z = true) :
    vorrang ⟨2026,7,1⟩ (.position z .ja) none = satzLieferung .drei z false .ja ∧
    vorrang ⟨2026,7,1⟩ (.position z .ja) none = satzEinfuhr .drei .ja := by
  have g : Datum.gueltig ⟨2026,7,1⟩ = true := by decide
  have l : Datum.lt ⟨2026,7,1⟩ ⟨2026,7,1⟩ = false := by decide
  simp [vorrang, Zuordnung.gueltig, g, l, h, satzLieferung, satzEinfuhr]

example : satzEinfuhr .drei .nein = none ∧ satzEinfuhr .drei .offen = none ∧
    satzLieferung .drei 1 false .nein = none ∧ satzLieferung .drei 1 false .offen = none ∧
    vorrang ⟨2026,7,1⟩ (.position 1 .offen) (some .zehn) = none ∧
    vorrang ⟨2026,7,1⟩ (.position 1 .nein) (some .zehn) = some .zehn := by decide

example : vorrang ⟨2026,6,30⟩ (.position 99 .ja) (some .zehn) = none ∧
    vorrang ⟨1990,1,1⟩ .keine (some .normal) = none := by decide

example : vorrang ⟨2026,6,30⟩ (.position 1 .ja) (some .zehn) = some .zehn ∧
    vorrang ⟨2026,7,1⟩ (.position 1 .ja) (some .zehn) = some .viereinhalbNeun ∧
    vorrang ⟨2026,7,1⟩ .keine (some .normal) = some .normal ∧
    vorrang ⟨2026,7,1⟩ (.position 13 .ja) (some .zehn) = none ∧
    vorrang ⟨2026,7,1⟩ (.position 1 .offen) (some .zehn) = none := by decide
end AustrianLawLean.UStG.Anlagen
