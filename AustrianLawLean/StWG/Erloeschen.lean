import AustrianLawLean.StWG.Gesetze

/-!
# Starkstromwege: Erlöschen der Bewilligung (§ 10, Wien und Steiermark § 9)

**Fassungen** (RIS, abgerufen am 28. und 29. Dezember 2026; wo keine Dokumentnummer steht, nach der Gesamtfassung):

* Bund: § 9 `NOR12069360`, § 10 `NOR12069361` (ab 1. März 1968). Wien: § 9 `LWI40001647` (ab 2014).
* Oö: § 10 `LOO12001050`. Stmk: § 9 `LST40005890`. Bgld: § 10 `LBG40022440` (ab 1. Jänner 2022; außer Kraft getretene
  Fassungen `LBG40022356` und `LBG40023135`). Vbg: § 9 `LVB40033066` (ab 2018), § 10 `LVB40008751` (ab 1978).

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

Zum Erlöschen der Bewilligung selbst wurde keine Entscheidung gefunden (RIS-Suchen ‚Starkstromwegegesetz Erlöschen
Bewilligung‘ bei OGH und VwGH, 28. Dezember 2026: fünf Treffer, keiner legt die Fristen aus).

## Befunde

* Die vier Fristen (Baubeginn drei, Fertigstellung fünf, Betrieb ein, Unterbrechung drei Jahre) sind in allen sechs
  Gesetzen gleich lang; verschieden sind die Verlängerung und die Unterbrechung.
* Nach allen Gesetzen außer Vorarlberg erlischt die Betriebsbewilligung wegen Unterbrechung nur, wenn die Behörde die
  Unterbrechung als unbegründet feststellt; in Vorarlberg genügt die Dauer (`unterbrechung_vbg_ohne_feststellung`).
* In der Steiermark kann die Frist höchstens um ein Jahr verlängert werden: Ist dieses Jahr vorbei, rettet ein
  offenes Ansuchen nicht mehr (`stmk_nach_einem_jahr_erloschen`).
* Burgenland: Fristen, die durch das Frühjahr 2020 oder 2021 liefen, können um die Hemmung nach dem befristeten § 10
  Abs 6 später geendet haben; kurz nach dem rechnerischen Ende antwortet das Modell `offen` (`bgld_hemmung_offen`).
* Ein Ansuchen nach Fristablauf ohne Bescheid verlängert nichts (`ansuchen_zu_spaet_erloschen`).

## Lesarten

Ob eine Frist, die auf einen Samstag, Sonntag oder Feiertag fällt, erst am nächsten Werktag endet, ist offen
(`fristOffen`). Ein Bescheid, mit dem eine Frist in der Steiermark um mehr als ein Jahr verlängert wird, ergibt `offen`.
Die Feststellung des Erlöschens durch Bescheid (Burgenland § 10 Abs 4, Vorarlberg § 10 Abs 3) wird als deklarativ
gelesen: Das Erlöschen tritt nach dem Wortlaut „erlischt, wenn“ von Gesetzes wegen ein.

Die Fristen sind materiellrechtlich (Baubeginn, Anzeige, Betrieb); die Unterbrechung der Verfahrensfristen im Frühjahr 2020
durch die COVID-19-Gesetze des Bundes wird nicht eingerechnet.

Burgenland hatte in § 10 Abs 6 eine eigene Hemmung (LGBl 25/2020, `LBG40022356`: „In anhängigen behördlichen Verfahren wird
der Fortlauf aller materiell-rechtlichen Fristen“; verlängert durch LGBl 83/2020, `LBG40023135`). Ob Baubeginn, Anzeige und
Betrieb Fristen „in anhängigen behördlichen Verfahren“ sind, ist offen; deshalb nie `erloschen`, solange die Hemmung den
Ausgang ändern könnte. Die Verordnungsermächtigung nach Abs 7 ist nicht geprüft.

## Geltungsbeginn

Vor dem Beginn der modellierten Fassung (`fassungAb`) antwortet jede Funktion mit `none`.

## Nicht modelliert

Die Ansprüche auf Wiederherstellung und die Schonung beim Abtragen; Übergangsrecht zu Bewilligungen aus früheren
Fassungen; die Vorhaben der Energiewende (Vbg § 10a ff);
eine zweite Verlängerung derselben Frist (dargestellt ist nur ein Ansuchen).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 10 (Wien, Stmk § 9) Starkstromwegegesetze (Erlöschen, Fristen, Abtragung) | `ansuchen_zu_spaet_erloschen`, `stmk_nach_einem_jahr_erloschen`, `unterbrechung_vbg_ohne_feststellung`, `frist_eingehalten`, `bgld_hemmung_offen`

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
  /-- Neues Ende, wenn die Behörde verlängert hat. Ein abgelehntes Ansuchen wird nicht übergeben (`ansuchen := none`):
  `none` in diesem Feld heißt noch nicht entschieden. -/
  bewilligtBis : Option Datum

/-- Ist das Ansuchen vor Fristablauf gestellt und noch nicht abgelehnt? Ein Ansuchen ohne Gründe zählt nicht. -/
def anhaengig (ende : Datum) (a : Ansuchen) : Bool :=
  a.bewilligtBis.isNone && a.gruende != .nein && fristOffen ende a.gestellt != .nein

/-- Das maßgebliche Ende: bei bewilligter Verlängerung das neue. In der Steiermark ist eine Verlängerung um mehr als ein
    Jahr vom Text nicht gedeckt (`none`). Ein ohne Bescheid gebliebenes Ansuchen verschiebt das Ende nicht. Ob ein
    Bescheid wirkt, dem kein sicher rechtzeitiges Ansuchen vorausging, sagt der Text nicht (`none`). -/
def massgeblichesEnde (g : Gesetz) (ende : Datum) (a : Option Ansuchen) : Option Datum :=
  match a with
  | none => some ende
  | some a =>
    match a.bewilligtBis with
    | none => some ende
    | some bis =>
      if fristOffen ende a.gestellt != .ja then none
      else if g = .stmk ∧ Datum.le bis (ende.plusJahre 1) = false then none
      else some bis

/-- Kann ein anhängiges Ansuchen am Tag `stichtag` noch etwas bewirken? In der Steiermark höchstens ein Jahr über das Ende. -/
def rettet (g : Gesetz) (ende stichtag : Datum) : Bool :=
  g != .stmk || fristOffen (ende.plusJahre 1) stichtag != .nein

/-- Berührt eine Frist von `von` bis `bis` den Zeitraum von `ab` bis `zum`? -/
def beruehrt (von bis ab zum : Datum) : Bool := Datum.le von zum && Datum.le ab bis

/-- Bgld § 10 Abs 6 in den Fassungen LGBl 25/2020 und 83/2020 (außer Kraft): In anhängigen behördlichen Verfahren war der
    Fortlauf materiellrechtlicher Fristen vom 17. April bis 31. Mai 2020 (45 Tage) und vom 1. Jänner bis 31. Mai 2021
    (151 Tage) gehemmt. Ergebnis: um wie viele Tage sich ein Fristende höchstens verschoben hat. Ob die Fristen des § 10
    in einem anhängigen Verfahren laufen, sagt der Text nicht. -/
def bgldHemmungHoechstens (anker ende : Datum) : Nat :=
  let erste := if beruehrt anker ende ⟨2020, 4, 17⟩ ⟨2020, 5, 31⟩ then 45 else 0
  let zweite := if beruehrt anker (ende.plusTage erste) ⟨2021, 1, 1⟩ ⟨2021, 5, 31⟩ then 151 else 0
  erste + zweite

/-- Im Burgenland kann die Hemmung 2020 und 2021 das Fristende hinausgeschoben haben: Liegt `tag` höchstens so weit nach
    dem Ende, steht der Ablauf nicht fest. -/
def vielleichtGehemmt (g : Gesetz) (anker ende tag : Datum) : Bool :=
  g = .bgld && bgldHemmungHoechstens anker ende != 0 &&
    fristOffen (ende.plusTage (bgldHemmungHoechstens anker ende)) tag != .nein

/-- § 10 Abs 1 lit a und b, Abs 2 lit a: der Stand einer Frist ab `anker` am Tag `stichtag`. `ereignis` ist der Tag der
    Handlung (Baubeginn, Fertigstellungsanzeige, Betriebsaufnahme), falls gesetzt; ein Tag nach dem `stichtag` ist eine
    unmögliche Eingabe (`none`). -/
def fristStand (g : Gesetz) (f : Frist) (anker stichtag : Datum) (ereignis : Option Datum) (ansuchen : Option Ansuchen) :
    Option Stand :=
  if giltAm .erloeschen g stichtag = false then none
  else if ereignis.any (fun e => Datum.lt stichtag e) then none
  else
    let ende := anker.plusJahre (jahre f)
    if fristOffen ende (ereignis.getD stichtag) = .ja then
      some (if ereignis.isSome then .eingehalten else .laeuft)
    else match massgeblichesEnde g ende ansuchen with
    | none =>
      let pruefTag := ereignis.getD stichtag
      match ansuchen.bind (·.bewilligtBis) with
      | some bis =>
        if fristOffen ende pruefTag = .nein ∧ fristOffen bis pruefTag = .nein ∧
            vielleichtGehemmt g anker ende pruefTag = false ∧ vielleichtGehemmt g anker bis pruefTag = false then
          some .erloschen
        else some .offen
      | none => some .offen
    | some e =>
      let pruefTag := ereignis.getD stichtag
      match fristOffen e pruefTag with
      | .ja => some (if ereignis.isSome then .eingehalten else .laeuft)
      | .offen => some .offen
      | .nein =>
        if vielleichtGehemmt g anker e pruefTag then some .offen else
        match ansuchen with
        | some a =>
          if a.gruende != .nein && a.bewilligtBis.isNone && rettet g ende pruefTag &&
              (fristOffen ende a.gestellt == .offen ||
                (fristOffen ende a.gestellt == .nein && vielleichtGehemmt g anker ende a.gestellt)) then some .offen
          else if anhaengig ende a && rettet g ende pruefTag then some .verlaengerungAnhaengig else some .erloschen
        | none => some .erloschen

/-- § 10 Abs 2 lit c (Vbg § 10 Abs 1 lit e): Unterbrechung des Betriebs seit `beginn`. `wiederaufnahme` ist der Tag der
    Wiederaufnahme, falls erfolgt. `verlaengertBis` ist das neue Ende einer in Vorarlberg verlängerten Frist
    (§ 10 Abs 2); sie verkürzt die drei Jahre nicht. `ansuchenOffen`: Wurde in Vorarlberg vor Fristablauf um Verlängerung
    angesucht und noch nicht entschieden? Dann ist das Erlöschen offen. Alle außer Vorarlberg verlangen die Feststellung der Behörde, dass die Unterbrechung
    unbegründet ist. -/
def unterbrechungErloschen (g : Gesetz) (beginn stichtag : Datum) (wiederaufnahme : Option Datum)
    (unbegruendetFestgestellt : Wertung) (verlaengertBis : Option Datum) (ansuchenOffen : Wertung) :
    Option Wertung :=
  if giltAm .erloeschen g stichtag = false || wiederaufnahme.any (fun w => Datum.lt stichtag w) then none
  else
    let bis := wiederaufnahme.getD stichtag
    let drei := beginn.plusJahre 3
    let ende := match verlaengertBis with
      | some v => if g = .vbg && Datum.lt drei v then v else drei
      | none => drei
    let mehrAlsDrei := Wertung.nicht (fristOffen ende bis)
    let ergebnis :=
      if g = .vbg then Wertung.und mehrAlsDrei (if ansuchenOffen = .nein then .ja else .offen)
      else Wertung.und mehrAlsDrei unbegruendetFestgestellt
    if ergebnis == .ja && vielleichtGehemmt g beginn (beginn.plusJahre 3) bis then some .offen else some ergebnis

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
    (h : Datum.le e (anker.plusJahre (jahre f)) = true) (hv : Datum.lt stichtag e = false) :
    fristStand g f anker stichtag (some e) none = some .eingehalten := by
  simp [fristStand, hs, hv, fristOffen_bis_ende _ _ h]

/-- Ein Ansuchen nach dem Fristende (samt möglicher Verschiebung) ohne Bescheid verlängert nichts: Die Bewilligung ist erloschen. Nicht
    für das Burgenland, wo die Hemmung 2020 und 2021 das Ende verschoben haben kann. -/
theorem ansuchen_zu_spaet_erloschen (g : Gesetz) (f : Frist) (anker stichtag : Datum) (a : Ansuchen) (hg : g ≠ .bgld)
    (hb : a.bewilligtBis = none) (hs : giltAm .erloeschen g stichtag = true) (hz : fristOffen (anker.plusJahre (jahre f)) a.gestellt = .nein)
    (hh : fristOffen (anker.plusJahre (jahre f)) stichtag = .nein) :
    fristStand g f anker stichtag none (some a) = some .erloschen := by
  simp [fristStand, hs, massgeblichesEnde, hb, hh, anhaengig, hz, vielleichtGehemmt, hg]

/-- Steiermark: Ist ein Jahr nach dem Fristende vorbei, rettet auch ein rechtzeitiges, unerledigtes Ansuchen nicht. -/
theorem stmk_nach_einem_jahr_erloschen (f : Frist) (anker stichtag : Datum) (a : Ansuchen)
    (hs : giltAm .erloeschen .stmk stichtag = true) (hb : a.bewilligtBis = none)
    (hz : fristOffen (anker.plusJahre (jahre f)) a.gestellt = .ja)
    (hh : fristOffen (anker.plusJahre (jahre f)) stichtag = .nein)
    (hj : fristOffen ((anker.plusJahre (jahre f)).plusJahre 1) stichtag = .nein) :
    fristStand .stmk f anker stichtag none (some a) = some .erloschen := by
  simp [fristStand, hs, massgeblichesEnde, hb, hz, hh, rettet, hj, vielleichtGehemmt]

/-- Vorarlberg: Eine Unterbrechung von mehr als drei Jahren ohne Verlängerung beendet die Bewilligung ohne Feststellung
    der Behörde. -/
theorem unterbrechung_vbg_ohne_feststellung (beginn stichtag : Datum) (feststellung : Wertung)
    (hs : giltAm .erloeschen .vbg stichtag = true) (hh : fristOffen (beginn.plusJahre 3) stichtag = .nein) :
    unterbrechungErloschen .vbg beginn stichtag none feststellung none .nein = some .ja := by
  simp [unterbrechungErloschen, hs, hh, vielleichtGehemmt, Wertung.nicht, Wertung.und]

/-- Burgenland: Baubewilligung am 1. März 2019, Dreijahresfrist bis 1. März 2022. Beide Hemmungen (45 und 151 Tage) fielen
    in den Lauf; am 2. Mai 2022 ist offen, was nach dem Bundesgesetz erloschen wäre. -/
theorem bgld_hemmung_offen :
    fristStand .bgld .baubeginn ⟨2019, 3, 1⟩ ⟨2022, 5, 2⟩ none none = some .offen ∧
      fristStand .bund .baubeginn ⟨2019, 3, 1⟩ ⟨2022, 5, 2⟩ none none = some .erloschen := by
  decide +kernel

/-- 196 Tage nach dem Ende ist auch mit Hemmung Schluss. -/
example : fristStand .bgld .baubeginn ⟨2019, 3, 1⟩ ⟨2022, 9, 13⟩ none none = some .offen := by decide +kernel
example : fristStand .bgld .baubeginn ⟨2019, 3, 1⟩ ⟨2022, 9, 14⟩ none none = some .erloschen := by decide +kernel
/-- Eine Frist, die erst nach dem 31. Mai 2021 begann, war nicht gehemmt. -/
example : bgldHemmungHoechstens ⟨2021, 6, 1⟩ ⟨2024, 6, 1⟩ = 0 := by decide +kernel

/-- Burgenland: Endet die Frist samt der höchstmöglichen Hemmung an einem Samstag, steht der Ablauf auch am folgenden
    Montag noch nicht fest. -/
example : fristStand .bgld .baubeginn ⟨2019, 3, 5⟩ ⟨2022, 9, 19⟩ none none = some .offen := by decide
example : unterbrechungErloschen .bund ⟨2024, 1, 10⟩ ⟨2027, 1, 12⟩ (some ⟨2027, 2, 1⟩) .ja none .nein = none := by decide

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
example : unterbrechungErloschen .bund beispielAnker ⟨2027, 1, 12⟩ none .ja none .nein = some .ja := by decide
example : unterbrechungErloschen .bund beispielAnker ⟨2027, 1, 12⟩ none .offen none .nein = some .offen := by decide
example : unterbrechungErloschen .bund beispielAnker ⟨2027, 1, 12⟩ none .nein none .nein = some .nein := by decide
example : unterbrechungErloschen .bund beispielAnker ⟨2027, 1, 12⟩ (some ⟨2026, 1, 1⟩) .ja none .nein = some .nein := by decide
example : unterbrechungErloschen .vbg beispielAnker ⟨2027, 1, 12⟩ none .nein none .nein = some .ja := by decide
example : unterbrechungErloschen .vbg beispielAnker ⟨2027, 1, 12⟩ none .nein (some ⟨2028, 1, 10⟩) .nein = some .nein := by decide
example : unterbrechungErloschen .vbg beispielAnker ⟨2027, 1, 11⟩ none .nein none .nein = some .offen := by decide
/-- Rechtzeitig angesucht und noch nicht entschieden: offen. -/
example : unterbrechungErloschen .vbg beispielAnker ⟨2027, 3, 1⟩ none .nein none .ja = some .offen := by decide
/-- Ein sicher rechtzeitiges Ansuchen bleibt im Burgenland auch nach der längsten Hemmung anhängig. -/
example : fristStand .bgld .baubeginn ⟨2019, 3, 1⟩ ⟨2023, 1, 1⟩ none (some ⟨⟨2022, 2, 1⟩, .ja, none⟩)
    = some .verlaengerungAnhaengig := by decide +kernel
/-- Steiermark: Nach dem Höchstjahr rettet auch ein Ansuchen am offenen Tag nicht. -/
example : fristStand .stmk .baubeginn ⟨2024, 1, 10⟩ ⟨2030, 1, 1⟩ none (some ⟨⟨2027, 1, 11⟩, .ja, none⟩)
    = some .erloschen := by decide +kernel
/-- Ist auch das bewilligte Ende vorbei, kommt es auf die Wirkung des Bescheides nicht an. -/
example : fristStand .bund .baubeginn ⟨2024, 1, 10⟩ ⟨2035, 1, 1⟩ none
    (some ⟨⟨2027, 2, 1⟩, .ja, some ⟨2029, 1, 10⟩⟩) = some .erloschen := by decide +kernel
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
