import AustrianLawLean.StWG.Gesetze

/-!
# Starkstromwege: Erlöschen der Bewilligung (§ 10, Wien und Steiermark § 9)

FASSUNGEN

**Wortlaut** (Bund § 10 Abs 1): „Die Baubewilligung erlischt, wenn a) mit dem Bau nicht innerhalb von drei Jahren ab
Rechtskraft der Baubewilligung begonnen wird oder b) die Fertigstellungsanzeige (§ 9 Abs. 1) nicht innerhalb von fünf
Jahren ab Rechtskraft der Baubewilligung erfolgt.“ Abs 2 lit c: „der Betrieb der elektrischen Leitungsanlage nach
Feststellung der Behörde unbegründet durch mehr als drei Jahre unterbrochen wurde.“ Abs 3: „wenn die Planungs- oder
Bauarbeiten dies erfordern und darum vor Fristablauf angesucht wird.“ Steiermark § 9 Abs 3: „höchstens um ein Jahr
verlängert werden, wenn die Planungs- und Bauarbeiten oder energiewirtschaftliche Gründe dies erfordern“. Vorarlberg
§ 10 Abs 1 lit e: „der Betrieb der Leitungsanlage durch mehr als drei Jahre unterbrochen wurde.“ Abs 2: „Die Frist nach
Abs. 1 lit. e kann verlängert werden, wenn die Leitungsanlage betriebsbereit ist und energiewirtschaftliche Gründe für
ihren weiteren Bestand sprechen. Eine Fristverlängerung ist nur möglich, wenn vor Ablauf der Frist darum angesucht wird.“

## Rechtsprechung

Zum Erlöschen der Bewilligung selbst wurde keine Entscheidung gefunden (RIS-Suchen „Starkstromwegegesetz Erlöschen
Bewilligung“ bei OGH und VwGH, 28. Dezember 2026: fünf Treffer, keiner legt die Fristen aus).

## Befunde

* Die vier Fristen (Baubeginn drei, Fertigstellung fünf, Betrieb ein, Unterbrechung drei Jahre) sind in allen sechs
  Gesetzen gleich lang; verschieden sind die Verlängerung und die Unterbrechung.
* Nach allen Gesetzen außer Vorarlberg erlischt die Betriebsbewilligung wegen Unterbrechung nur, wenn die Behörde die
  Unterbrechung als unbegründet feststellt; in Vorarlberg genügt die Dauer (`unterbrechung_vbg_ohne_feststellung`).
* In der Steiermark kann die Frist höchstens um ein Jahr verlängert werden: Ist dieses Jahr vorbei, rettet ein
  offenes Ansuchen nicht mehr (`stmk_nach_einem_jahr_erloschen`).
* Ein Ansuchen nach Fristablauf verlängert nichts (`ansuchen_zu_spaet_erloschen`).

## Lesarten

Ob eine Frist, die auf einen Samstag, Sonntag oder Feiertag fällt, erst am nächsten Werktag endet, ist offen
(`fristOffen`). Ein Bescheid, mit dem eine Frist in der Steiermark um mehr als ein Jahr verlängert wird, ergibt `offen`.
Die Feststellung des Erlöschens durch Bescheid (Burgenland § 10 Abs 4, Vorarlberg § 10 Abs 3) wird als deklarativ
gelesen: Das Erlöschen tritt nach dem Wortlaut „erlischt, wenn“ von Gesetzes wegen ein.

Die Fristen sind materiellrechtlich (Baubeginn, Anzeige, Betrieb); die Unterbrechung der Verfahrensfristen im Frühjahr 2020
durch die COVID-19-Gesetze wird nicht eingerechnet.

## Geltungsbeginn

Vor dem Beginn der modellierten Fassung (`fassungAb`) antwortet jede Funktion mit `none`.

## Nicht modelliert

Die Ansprüche auf Wiederherstellung und die Schonung beim Abtragen; Übergangsrecht zu Bewilligungen aus früheren
Fassungen; die Vorhaben der Energiewende (Vbg § 10a ff).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 10 (Wien, Stmk § 9) Starkstromwegegesetze (Erlöschen, Fristen, Abtragung) | `ansuchen_zu_spaet_erloschen`, `stmk_nach_einem_jahr_erloschen`, `unterbrechung_vbg_ohne_feststellung`, `frist_eingehalten`

namespace AustrianLawLean.StWG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fristen ab Rechtskraft oder Anzeige. -/
inductive Frist where
  /-- Beginn des Baus ab Rechtskraft der Baubewilligung. -/
  | baubeginn
  /-- Fertigstellungsanzeige ab Rechtskraft der Baubewilligung. -/
  | fertigstellung
  /-- Aufnahme des regelmäßigen Betriebs ab Fertigstellungsanzeige oder Rechtskraft der Betriebsbewilligung. -/
  | betriebsaufnahme
  deriving DecidableEq, Repr

/-- Die Dauer der Fristen in Jahren (in allen sechs Gesetzen gleich). -/
def jahre : Frist → Nat
  | .baubeginn => 3
  | .fertigstellung => 5
  | .betriebsaufnahme => 1

/-- Wie eine Frist steht. -/
inductive Stand where
  /-- Die Handlung wurde in der Frist gesetzt. -/
  | eingehalten
  /-- Die Frist läuft noch. -/
  | laeuft
  /-- Die Bewilligung ist erloschen. -/
  | erloschen
  /-- Rechtzeitig angesucht, die Behörde hat noch nicht entschieden. -/
  | verlaengerungAnhaengig
  /-- Der Text lässt es offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Ein Ansuchen um Verlängerung. -/
structure Ansuchen where
  /-- Tag, an dem angesucht wurde. -/
  gestellt : Datum
  /-- Liegen die Gründe des Gesetzes vor (Planungs- oder Bauarbeiten, in Stmk und Vbg auch weitere)? -/
  gruende : Wertung
  /-- Neues Ende, wenn die Behörde verlängert hat. -/
  bewilligtBis : Option Datum

/-- Ist das Ansuchen vor Fristablauf gestellt und noch nicht abgelehnt? Ein Ansuchen ohne Gründe zählt nicht. -/
def anhaengig (ende : Datum) (a : Ansuchen) : Bool :=
  a.bewilligtBis.isNone && a.gruende != .nein && fristOffen ende a.gestellt != .nein

/-- Das maßgebliche Ende: bei bewilligter Verlängerung das neue. In der Steiermark ist eine Verlängerung um mehr als ein
    Jahr vom Text nicht gedeckt (`none`). Ein zu spät gestelltes oder grundloses Ansuchen verlängert nichts. -/
def massgeblichesEnde (g : Gesetz) (ende : Datum) (a : Option Ansuchen) : Option Datum :=
  match a with
  | none => some ende
  | some a =>
    match a.bewilligtBis with
    | none => some ende
    | some bis =>
      if fristOffen ende a.gestellt = .nein then some ende
      else if g = .stmk ∧ Datum.le bis (ende.plusJahre 1) = false then none
      else some bis

/-- Kann ein anhängiges Ansuchen am Tag `stichtag` noch etwas bewirken? In der Steiermark höchstens ein Jahr über das Ende. -/
def rettet (g : Gesetz) (ende stichtag : Datum) : Bool :=
  g != .stmk || Datum.le stichtag (ende.plusJahre 1)

/-- § 10 Abs 1 lit a und b, Abs 2 lit a: der Stand einer Frist ab `anker` am Tag `stichtag`. `ereignis` ist der Tag der
    Handlung (Baubeginn, Fertigstellungsanzeige, Betriebsaufnahme), falls gesetzt. -/
def fristStand (g : Gesetz) (f : Frist) (anker stichtag : Datum) (ereignis : Option Datum) (ansuchen : Option Ansuchen) :
    Option Stand :=
  if giltAm .erloeschen g stichtag = false then none
  else
    let ende := anker.plusJahre (jahre f)
    match massgeblichesEnde g ende ansuchen with
    | none => some .offen
    | some e =>
      let pruefTag := ereignis.getD stichtag
      match fristOffen e pruefTag with
      | .ja => some (if ereignis.isSome then .eingehalten else .laeuft)
      | .offen => some .offen
      | .nein =>
        match ansuchen with
        | some a =>
          if anhaengig ende a && rettet g ende pruefTag then some .verlaengerungAnhaengig else some .erloschen
        | none => some .erloschen

/-- § 10 Abs 2 lit c (Vbg § 10 Abs 1 lit e): Unterbrechung des Betriebs seit `beginn`. `wiederaufnahme` ist der Tag der
    Wiederaufnahme, falls erfolgt. Alle außer Vorarlberg verlangen die Feststellung der Behörde, dass die Unterbrechung
    unbegründet ist. -/
def unterbrechungErloschen (g : Gesetz) (beginn stichtag : Datum) (wiederaufnahme : Option Datum)
    (unbegruendetFestgestellt : Wertung) (verlaengert : Wertung) : Option Wertung :=
  if giltAm .erloeschen g stichtag = false then none
  else
    let bis := wiederaufnahme.getD stichtag
    let mehrAlsDrei := Wertung.nicht (fristOffen (beginn.plusJahre 3) bis)
    if g = .vbg then some (Wertung.und mehrAlsDrei (Wertung.nicht verlaengert))
    else some (Wertung.und mehrAlsDrei unbegruendetFestgestellt)

/-- § 10 Abs 2 lit b (Vbg § 10 Abs 1 lit d): Mit der Anzeige der dauernden Außerbetriebnahme erlischt die
    Betriebsbewilligung. -/
def ausserbetriebAnzeigeErloschen (g : Gesetz) (stichtag : Datum) (angezeigt : Bool) : Option Bool :=
  if giltAm .erloeschen g stichtag = false then none else some angezeigt

/-- Wien und Steiermark § 9, Bund, Oö § 10, Bgld § 10 Abs 5, Vbg § 10 Abs 3: Muss die Leitungsanlage nach dem Erlöschen
    abgetragen werden (Vbg: muss die Behörde die Beseitigung auftragen)? `interesseAmBestand` (Wien): öffentliches
    Interesse an der Versorgung am Weiterbestand, das die übrigen Interessen überwiegt. -/
def abtragungGeschuldet (g : Gesetz) (stichtag : Datum) (aufforderungEigentuemer vereinbartesBelassen erdkabel : Bool)
    (interesseAmBestand oeffentlichesInteresseAnBeseitigung : Wertung) : Option Wertung :=
  if giltAm .erloeschen g stichtag = false then none
  else match g with
    | .bund | .ooe | .bgld => some (Wertung.ofBool (aufforderungEigentuemer && !vereinbartesBelassen))
    | .stmk => some (Wertung.ofBool (!vereinbartesBelassen))
    | .wien => some (Wertung.nicht interesseAmBestand)
    | .vbg =>
      if erdkabel then some .nein
      else some (Wertung.oder oeffentlichesInteresseAnBeseitigung (Wertung.ofBool aufforderungEigentuemer))

/-- Bgld § 10 Abs 4 und Vbg § 10 Abs 3: Das Erlöschen ist mit Bescheid festzustellen. -/
def feststellungsbescheidVorgesehen : Gesetz → Bool
  | .bgld => true
  | .vbg => true
  | _ => false

/-- Wird die Handlung bis zum rechnerischen Ende gesetzt, ist die Frist ohne Verlängerung gewahrt. -/
theorem frist_eingehalten (g : Gesetz) (f : Frist) (anker stichtag e : Datum) (hs : giltAm .erloeschen g stichtag = true)
    (h : Datum.le e (anker.plusJahre (jahre f)) = true) :
    fristStand g f anker stichtag (some e) none = some .eingehalten := by
  simp [fristStand, hs, massgeblichesEnde, fristOffen_bis_ende _ _ h]

/-- Ein Ansuchen nach dem Fristende (samt möglicher Verschiebung) verlängert nichts: Die Bewilligung ist erloschen. -/
theorem ansuchen_zu_spaet_erloschen (g : Gesetz) (f : Frist) (anker stichtag : Datum) (a : Ansuchen)
    (hs : giltAm .erloeschen g stichtag = true) (hz : fristOffen (anker.plusJahre (jahre f)) a.gestellt = .nein)
    (hh : fristOffen (anker.plusJahre (jahre f)) stichtag = .nein) :
    fristStand g f anker stichtag none (some a) = some .erloschen := by
  have hm : massgeblichesEnde g (anker.plusJahre (jahre f)) (some a) = some (anker.plusJahre (jahre f)) := by
    cases hb : a.bewilligtBis <;> simp [massgeblichesEnde, hb, hz]
  simp [fristStand, hs, hm, hh, anhaengig, hz]

/-- Steiermark: Ist ein Jahr nach dem Fristende vorbei, rettet auch ein rechtzeitiges, unerledigtes Ansuchen nicht. -/
theorem stmk_nach_einem_jahr_erloschen (f : Frist) (anker stichtag : Datum) (a : Ansuchen)
    (hs : giltAm .erloeschen .stmk stichtag = true) (hb : a.bewilligtBis = none)
    (hh : fristOffen (anker.plusJahre (jahre f)) stichtag = .nein)
    (hj : Datum.le stichtag ((anker.plusJahre (jahre f)).plusJahre 1) = false) :
    fristStand .stmk f anker stichtag none (some a) = some .erloschen := by
  simp [fristStand, hs, massgeblichesEnde, hb, hh, rettet, hj]

/-- Vorarlberg: Eine Unterbrechung von mehr als drei Jahren ohne Verlängerung beendet die Bewilligung ohne Feststellung
    der Behörde. -/
theorem unterbrechung_vbg_ohne_feststellung (beginn stichtag : Datum) (feststellung : Wertung)
    (hs : giltAm .erloeschen .vbg stichtag = true) (hh : fristOffen (beginn.plusJahre 3) stichtag = .nein) :
    unterbrechungErloschen .vbg beginn stichtag none feststellung .nein = some .ja := by
  simp [unterbrechungErloschen, hs, hh, Wertung.nicht, Wertung.und]

/-- Baubewilligung rechtskräftig am Mittwoch, 10. Jänner 2024: Frist für den Baubeginn bis 10. Jänner 2027 (Sonntag),
    für den 11. Jänner offen, ab 12. Jänner erloschen. -/
def beispielAnker : Datum := ⟨2024, 1, 10⟩

example : fristStand .bund .baubeginn beispielAnker ⟨2027, 1, 8⟩ (some ⟨2027, 1, 8⟩) none = some .eingehalten := by decide
example : fristStand .bund .baubeginn beispielAnker ⟨2027, 1, 8⟩ none none = some .laeuft := by decide
example : fristStand .bund .baubeginn beispielAnker ⟨2027, 1, 11⟩ none none = some .offen := by decide
example : fristStand .bund .baubeginn beispielAnker ⟨2027, 1, 12⟩ none none = some .erloschen := by decide
example : fristStand .wien .baubeginn beispielAnker ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) none = some .erloschen := by decide
example : fristStand .bund .baubeginn beispielAnker ⟨2027, 3, 1⟩ none
    (some ⟨⟨2026, 12, 1⟩, .ja, none⟩) = some .verlaengerungAnhaengig := by decide
example : fristStand .bund .baubeginn beispielAnker ⟨2027, 3, 1⟩ none
    (some ⟨⟨2026, 12, 1⟩, .nein, none⟩) = some .erloschen := by decide
example : fristStand .bund .baubeginn beispielAnker ⟨2027, 3, 1⟩ none
    (some ⟨⟨2027, 2, 1⟩, .ja, none⟩) = some .erloschen := by decide
example : fristStand .bund .baubeginn beispielAnker ⟨2027, 3, 1⟩ none
    (some ⟨⟨2026, 12, 1⟩, .ja, some ⟨2029, 1, 10⟩⟩) = some .laeuft := by decide
example : fristStand .stmk .baubeginn beispielAnker ⟨2027, 3, 1⟩ none
    (some ⟨⟨2026, 12, 1⟩, .ja, some ⟨2029, 1, 10⟩⟩) = some .offen := by decide
example : fristStand .stmk .baubeginn beispielAnker ⟨2027, 3, 1⟩ none
    (some ⟨⟨2026, 12, 1⟩, .ja, some ⟨2028, 1, 10⟩⟩) = some .laeuft := by decide
example : fristStand .stmk .baubeginn beispielAnker ⟨2028, 3, 1⟩ none
    (some ⟨⟨2026, 12, 1⟩, .ja, none⟩) = some .erloschen := by decide
example : fristStand .bund .baubeginn beispielAnker ⟨2028, 3, 1⟩ none
    (some ⟨⟨2026, 12, 1⟩, .ja, none⟩) = some .verlaengerungAnhaengig := by decide
example : fristStand .bund .fertigstellung beispielAnker ⟨2029, 1, 10⟩ none none = some .laeuft := by decide
example : fristStand .bund .betriebsaufnahme beispielAnker ⟨2025, 1, 14⟩ none none = some .erloschen := by decide
example : fristStand .bund .baubeginn beispielAnker ⟨1960, 1, 1⟩ none none = none := by decide

/-- Unterbrechung ab 10. Jänner 2024: am 12. Jänner 2027 mehr als drei Jahre. -/
example : unterbrechungErloschen .bund beispielAnker ⟨2027, 1, 12⟩ none .ja .nein = some .ja := by decide
example : unterbrechungErloschen .bund beispielAnker ⟨2027, 1, 12⟩ none .offen .nein = some .offen := by decide
example : unterbrechungErloschen .bund beispielAnker ⟨2027, 1, 12⟩ none .nein .nein = some .nein := by decide
example : unterbrechungErloschen .bund beispielAnker ⟨2027, 1, 12⟩ (some ⟨2026, 1, 1⟩) .ja .nein = some .nein := by decide
example : unterbrechungErloschen .vbg beispielAnker ⟨2027, 1, 12⟩ none .nein .nein = some .ja := by decide
example : unterbrechungErloschen .vbg beispielAnker ⟨2027, 1, 12⟩ none .nein .ja = some .nein := by decide
example : unterbrechungErloschen .vbg beispielAnker ⟨2027, 1, 11⟩ none .nein .nein = some .offen := by decide
example : ausserbetriebAnzeigeErloschen .ooe ⟨2026, 1, 1⟩ true = some true := by decide
example : ausserbetriebAnzeigeErloschen .ooe ⟨2026, 1, 1⟩ false = some false := by decide
example : abtragungGeschuldet .bund ⟨2026, 1, 1⟩ false false false .offen .offen = some .nein := by decide
example : abtragungGeschuldet .bund ⟨2026, 1, 1⟩ true false false .offen .offen = some .ja := by decide
example : abtragungGeschuldet .stmk ⟨2026, 1, 1⟩ false false false .offen .offen = some .ja := by decide
example : abtragungGeschuldet .stmk ⟨2026, 1, 1⟩ true true false .offen .offen = some .nein := by decide
example : abtragungGeschuldet .wien ⟨2026, 1, 1⟩ true false false .offen .offen = some .offen := by decide
example : abtragungGeschuldet .wien ⟨2026, 1, 1⟩ false false false .nein .offen = some .ja := by decide
example : abtragungGeschuldet .vbg ⟨2026, 1, 1⟩ true false true .offen .ja = some .nein := by decide
example : abtragungGeschuldet .vbg ⟨2026, 1, 1⟩ true false false .offen .nein = some .ja := by decide
example : abtragungGeschuldet .vbg ⟨2026, 1, 1⟩ false false false .offen .offen = some .offen := by decide

end AustrianLawLean.StWG
