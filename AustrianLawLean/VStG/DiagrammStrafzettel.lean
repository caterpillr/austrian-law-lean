import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.VStG.Strafverfahren

/-!
# Entscheidungsbaum ‚Strafzettel, Anonymverfügung, Strafverfügung: zahlen, Einspruch oder liegen lassen?‘

Der Baum folgt §§ 47, 49, 49a und 50 VStG (`NOR40280808`, `NOR40205647`, `NOR40280810`, `NOR40280811`) und § 31 VStG (`NOR40205633`), Stand 29. Dezember 2026.
Die erste Frage trennt die Schreiben. Höchstbeträge, Fristen und die Wirkung der Zahlung kommen aus `VStG.Strafverfahren`; die Vergleichssätze stehen unten.
Unbekanntes führt zu `nachfragen`; das steht in der Überschrift des Bildes.

## Befunde

* **Befund:** Gegen Organstrafverfügung und Anonymverfügung gibt es kein Rechtsmittel; wer sich wehren will, zahlt nicht und wehrt sich später (`strafzettel_kein_rechtsmittel`).
* **Befund:** Ist die Strafverfügung mehr als ein Jahr nach der Tat ausgestellt, ist die Verjährung offen: eine frühere Verfolgungshandlung wirkt auch ohne Ihr Wissen
  (`strafzettel_verjaehrung_offen`).

## Zweifel

* Die Höchstbeträge gelten nur, soweit die Verwaltungsvorschriften nicht anderes bestimmen (§ 50 Abs 1 Satz 2 VStG, § 134 Abs 3c KFG: 100 € beim Handy am Steuer).

* Ob die Zahlungsfrist von Organstraf- und Anonymverfügung auf den nächsten Werktag rückt, ist umstritten (`Strafverfahren`, Spannungen). Die Seite rät zum Zahlen vor dem freien Tag.
* Die Frage ‚mehr als ein Jahr‘ stellt auf das Ausstellen ab; die Verfolgungsverjährung hängt an jeder Verfolgungshandlung, nicht nur an der Strafverfügung.

## Nicht modelliert

* Ob eine verspätete Zahlung die Behörde noch vor ihren ersten Schritten erreicht, weiß niemand vorab.
* Lenkerauskunft (§ 103 Abs 2 KFG), Straferkenntnis-Beschwerde im Einzelnen, Ratenzahlung, Vollstreckung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Strafzettel, Anonymverfügung, Strafverfügung als Entscheidungsbaum | `strafzettel_strafverfuegung_wie_modell`, `strafzettel_anonym_wie_modell`, `strafzettel_organ_wie_modell`, `strafzettel_verjaehrung_offen`, `strafzettel_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.VStG.DiagrammStrafzettel

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AVG.Fristen
open Strafverfahren

/-- Welches Schreiben liegt vor? -/
inductive Schreiben where
  | organ
  | anonym
  | strafverfuegung
  | erkenntnis
  | unklar
  deriving DecidableEq, Repr

/-- Was man über den Fall weiß; alles darf unbekannt sein. -/
structure Lage where
  schreiben : Schreiben
  /-- Ist die Zahlungsfrist beziehungsweise die Frist für Einspruch oder Beschwerde vorbei? -/
  fristVorbei : Wertung
  /-- Halten Sie die Strafe für falsch? -/
  bestreiten : Wertung
  /-- Ist die Strafverfügung mehr als ein Jahr nach der Tat ausgestellt? -/
  jahrVorbei : Wertung
  /-- Geht es nur um die Höhe oder die Kosten? -/
  nurHoehe : Wertung

/-- Die Ergebnisse. -/
inductive Blatt where
  | organZahlen
  | organAnzeige
  | organSpaet
  | anonymZahlen
  | anonymWarten
  | anonymSpaet
  | svVorbei
  | svZahlen
  | svVerjaehrung
  | svHoehe
  | svGanz
  | ekBeschwerde
  | ekVorbei
  | zweitesBild
  | nachfragen
  deriving DecidableEq, Repr

def link (n : Lean.Name) : String := docs `AustrianLawLean.VStG.Strafverfahren (`AustrianLawLean.VStG.Strafverfahren ++ n)

def zettelArt : Frage Lage :=
  { id := "art", text := "Welches Schreiben haben Sie?", zahl := 4
    antwort := fun i => if i = 0 then "Strafzettel\nvom Organ" else if i = 1 then "Anonym-\nverfügung" else if i = 2 then "Strafver-\nfügung oder\n-erkenntnis" else "anderes"
    wert := fun l => match l.schreiben with | .organ => 0 | .anonym => 1 | .strafverfuegung => 2 | .erkenntnis => 2 | .unklar => 3
    nor := "NOR40280811", url := link `rechtsbehelf }

def verfuegungArt : Frage Lage :=
  { id := "art2", text := "Was haben Sie bekommen?", zahl := 3
    antwort := fun i => if i = 0 then "Straf-\nverfügung" else if i = 1 then "Straf-\nerkenntnis" else "anderes"
    wert := fun l => match l.schreiben with | .strafverfuegung => 0 | .erkenntnis => 1 | _ => 2
    nor := "NOR40205647", url := link `rechtsbehelf }

def zettelBaum : Baum Lage Blatt :=
  .frage zettelArt fun i =>
    match i with
    | ⟨0, _⟩ => .fragen2 "o-frist" "Sind die zwei Wochen zum\nZahlen schon vorbei?" Lage.fristVorbei "NOR40280811" (link `organZahlungsfristEnde) .nachfragen
        (.blatt .organSpaet)
        (.fragen2 "o-streit" "Halten Sie die Strafe\nfür falsch?" Lage.bestreiten "NOR40280811" (link `rechtsbehelf) .nachfragen
          (.blatt .organAnzeige) (.blatt .organZahlen))
    | ⟨1, _⟩ => .fragen2 "a-frist" "Sind seit dem Ausstellen schon\nvier Wochen vergangen?" Lage.fristVorbei "NOR40280810" (link `anonymStatus) .nachfragen
        (.blatt .anonymSpaet)
        (.fragen2 "a-streit" "Halten Sie die Strafe\nfür falsch?" Lage.bestreiten "NOR40280810" (link `rechtsbehelf) .nachfragen
          (.blatt .anonymWarten) (.blatt .anonymZahlen))
    | ⟨2, _⟩ => .blatt .zweitesBild
    | ⟨_, _⟩ => .blatt .nachfragen

def verfuegungBaum : Baum Lage Blatt :=
  .frage verfuegungArt fun i =>
    match i with
    | ⟨0, _⟩ => .fragen2 "s-frist" "Sind seit der Zustellung schon\nzwei Wochen vergangen?" Lage.fristVorbei "NOR40205647" (link `einspruchRechtzeitig) .nachfragen
        (.blatt .svVorbei)
        (.fragen2 "s-streit" "Wollen Sie sich gegen die\nStrafe wehren?" Lage.bestreiten "NOR40205647" (link `wirkung) .nachfragen
          (.fragen2 "s-jahr" "Wurde sie mehr als ein Jahr\nnach der Tat ausgestellt?" Lage.jahrVorbei "NOR40205633"
              (docs `AustrianLawLean.VStG.Verjaehrung `AustrianLawLean.VStG.Verjaehrung.pruefe) .nachfragen
            (.blatt .svVerjaehrung)
            (.fragen2 "s-hoehe" "Ist Ihnen nur die Höhe\noder die Kosten zu viel?" Lage.nurHoehe "NOR40205647" (link `wirkung) .nachfragen
              (.blatt .svHoehe) (.blatt .svGanz)))
          (.blatt .svZahlen))
    | ⟨1, _⟩ => .fragen2 "e-frist" "Sind seit Zustellung oder\nmündlicher Verkündung schon\nvier Wochen vergangen?" Lage.fristVorbei "NOR40235305" (link `rechtsbehelfsfristWochen) .nachfragen
        (.blatt .ekVorbei) (.blatt .ekBeschwerde)
    | ⟨_, _⟩ => .blatt .nachfragen

def Blatt.kasten : Blatt → Kasten
  | .organZahlen => ⟨"o-zahlen", "Binnen zwei Wochen überweisen, mit\nder richtigen Identifikationsnummer.\nMeist höchstens 90 €, manchmal mehr\n(Handy am Steuer: 100 €). Dann ist\ndie Sache erledigt.", .ende, "NOR40280811", link `organStatus⟩
  | .organAnzeige => ⟨"o-anzeige", "Nicht zahlen. Kein Rechtsmittel\nist möglich. Es folgt eine Anzeige,\nspäter meist eine Strafverfügung.\nDagegen können Sie Einspruch erheben.", .ende, "NOR40280811", link `organStatus⟩
  | .organSpaet => ⟨"o-spaet", "Offen. Zahlen Sie trotzdem gleich:\nHat die Behörde noch nichts getan,\nmuss sie die Sache fallen lassen.\nSonst wird angerechnet.", .ende, "NOR40280811", link `verfolgungUnterlassen⟩
  | .anonymZahlen => ⟨"a-zahlen", "Binnen vier Wochen ab dem Datum auf\ndem Schreiben muss das Geld am Konto\nsein, mit der Identifikationsnummer.\nHöchstens 365 €. Dann ist es erledigt.", .ende, "NOR40280810", link `anonymStatus⟩
  | .anonymWarten => ⟨"a-warten", "Nicht zahlen. Kein Rechtsmittel.\nDie Anonymverfügung verfällt, die\nBehörde sucht den Fahrer. Bei einem\nFahrzeug folgt oft die Lenkerauskunft.", .ende, "NOR40280810", link `nachforschungenEinzuleiten⟩
  | .anonymSpaet => ⟨"a-spaet", "Offen. Zahlen Sie trotzdem gleich:\nHat die Behörde noch nicht\nnachgeforscht, muss sie die Sache\nfallen lassen. Sonst wird angerechnet.", .ende, "NOR40280810", link `verfolgungUnterlassen⟩
  | .svVorbei => ⟨"s-vorbei", "Ein Einspruch kommt zu spät, die\nStrafe wird eingehoben. War die\nZustellung falsch oder waren Sie weg,\nfragen Sie sofort bei der Behörde.", .ende, "NOR40205647", link `wirkung⟩
  | .svZahlen => ⟨"s-zahlen", "Zahlen Sie wie im Schreiben steht.\nOhne Einspruch wird die Strafe\nvollstreckt. Höchstens 600 €.", .ende, "NOR40205647", link `wirkung⟩
  | .svVerjaehrung => ⟨"s-verj", "Offen: vielleicht verjährt. Erheben\nSie Einspruch binnen zwei Wochen und\nschreiben Sie, dass Sie Verjährung\neinwenden.", .ende, "NOR40205633", docs `AustrianLawLean.VStG.Verjaehrung `AustrianLawLean.VStG.Verjaehrung.pruefe⟩
  | .svHoehe => ⟨"s-hoehe-e", "Einspruch nur gegen die Höhe oder\ndie Kosten, ausdrücklich so. Dieselbe\nBehörde entscheidet darüber.", .ende, "NOR40205647", link `wirkung⟩
  | .svGanz => ⟨"s-ganz", "Einspruch binnen zwei Wochen. Die\nStrafe wird nicht höher. Bleibt es bei\neiner Strafe, kommen Verfahrenskosten\ndazu: 10 %, mindestens 10 €.", .ende, "NOR40205647", link `strafeNachEinspruch⟩
  | .ekBeschwerde => ⟨"e-beschwerde", "Beschwerde binnen vier Wochen bei der\nBehörde, die entschieden hat. Dann\nentscheidet das Verwaltungsgericht.", .ende, "NOR40235305", link `rechtsbehelf⟩
  | .ekVorbei => ⟨"e-vorbei", "Die Beschwerde kommt zu spät. War\ndie Zustellung falsch oder waren Sie\nweg, fragen Sie sofort bei der Behörde.", .ende, "NOR40235305", link `rechtsbehelf⟩
  | .zweitesBild => ⟨"zweites", "Siehe das zweite Bild:\nStrafverfügung und\nStraferkenntnis.", .ende, "NOR40205647", link `rechtsbehelf⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Lesen Sie die Belehrung am\nEnde des Schreibens und fragen Sie\nsofort bei der Behörde nach. Warten\nSie nicht, Fristen laufen.", .ende, "NOR40280811", link `rechtsbehelf⟩

def zettelDiagramm : Diagramm :=
  zeichnen "Strafzettel und Anonymverfügung: zahlen oder nicht?\nUnsicher bei einer Frage? Lesen Sie die Belehrung und handeln Sie sofort." Blatt.kasten zettelBaum

def verfuegungDiagramm : Diagramm :=
  zeichnen "Strafverfügung und Straferkenntnis: Wie wehre ich mich?\nUnsicher bei einer Frage? Lesen Sie die Belehrung und handeln Sie sofort." Blatt.kasten verfuegungBaum

/-! ## Vergleich mit dem Modell -/

/-- Lage zu einem Fall mit Strafverfügung. -/
def lageSV (fristVorbei bestreiten jahr nurHoehe : Bool) : Lage :=
  ⟨.strafverfuegung, .ofBool fristVorbei, .ofBool bestreiten, .ofBool jahr, .ofBool nurHoehe⟩

/-- **Satz:** Für jede Zustellung und jede Einbringung stimmt der Weg durch die Strafverfügung mit der Wirkung des Einspruchs (`Strafverfahren.wirkung`) überein. -/
theorem strafzettel_strafverfuegung_wie_modell (k : Kalender) (zugestellt eingebracht : Tag) (bestreiten nurHoehe : Bool) :
    auswerten (lageSV (!einspruchRechtzeitig k zugestellt eingebracht) bestreiten false nurHoehe) verfuegungBaum =
      (if !einspruchRechtzeitig k zugestellt eingebracht then .svVorbei
       else if !bestreiten then .svZahlen
       else if wirkung true false nurHoehe = .behoerdeEntscheidetAusmass then .svHoehe else .svGanz) ∧
    (einspruchRechtzeitig k zugestellt eingebracht = false → wirkung false false nurHoehe = .strafverfuegungVollstrecken) := by
  refine ⟨?_, fun _ => rfl⟩
  cases einspruchRechtzeitig k zugestellt eingebracht <;> cases bestreiten <;> cases nurHoehe <;> rfl

/-- **Satz:** Anonymverfügung, nach dem 30. April 2020 ausgefertigt: Das Blatt ‚zahlen‘ steht genau dann, wenn eine heute gutgeschriebene Zahlung nach `anonymStatus` noch gilt (bei Antwort ‚Frist vorbei‘ aus vier Wochen). -/
theorem strafzettel_anonym_wie_modell (k : Kalender) (ausfertigung heute : Tag) (hs : tagNr 2020 4 30 < ausfertigung) :
    auswerten ⟨.anonym, .ofBool (decide (fristEndeWochen k ausfertigung 4 < heute)), .nein, .nein, .nein⟩ zettelBaum = .anonymZahlen ↔
      anonymStatus k ausfertigung (some heute) = .bezahlt := by
  have e1 : tagNr 2020 3 22 ≤ tagNr 2020 4 30 := by decide
  have h1 : ¬ (ausfertigung < tagNr 2020 3 22) := fun h' => Nat.lt_irrefl ausfertigung (Nat.lt_trans (Nat.lt_of_lt_of_le h' e1) hs)
  have h2 : imFruehjahr2020 ausfertigung = false := by
    simp only [imFruehjahr2020, decide_eq_false_iff_not, not_and]
    exact fun _ h' => Nat.lt_irrefl ausfertigung (Nat.lt_of_le_of_lt h' hs)
  by_cases h : fristEndeWochen k ausfertigung 4 < heute
  · have h3 : ¬ heute ≤ fristEndeWochen k ausfertigung 4 := Nat.not_le.mpr h
    rw [decide_eq_true h]
    simp [anonymStatus, h1, h2, h3]
    decide +kernel
  · have h3 : heute ≤ fristEndeWochen k ausfertigung 4 := Nat.le_of_not_lt h
    rw [decide_eq_false h]
    simp [anonymStatus, h2, h3]
    decide +kernel

/-- **Satz:** Organstrafverfügung: Das Blatt ‚zahlen‘ steht genau dann, wenn eine heute gutgeschriebene Zahlung nach `organStatus` noch gilt. -/
theorem strafzettel_organ_wie_modell (k : Kalender) (uebergabe heute ende : Tag) (h : organZahlungsfristEnde k uebergabe = some ende) :
    auswerten ⟨.organ, .ofBool (decide (ende < heute)), .nein, .nein, .nein⟩ zettelBaum = .organZahlen ↔
      organStatus k uebergabe false (some heute) = .bezahlt := by
  by_cases h' : ende < heute
  · have h3 : ¬ heute ≤ ende := Nat.not_le.mpr h'
    rw [decide_eq_true h']
    simp [organStatus, h, h3]
    decide +kernel
  · have h3 : heute ≤ ende := Nat.le_of_not_lt h'
    rw [decide_eq_false h']
    simp [organStatus, h, h3]
    decide +kernel

/-- **Satz:** Die Zahlungsfrist beim Organmandat sind zwei Wochen, außer im Frühjahr 2020. -/
theorem strafzettel_organfrist (k : Kalender) (u : Tag) (h : tagNr 2020 4 30 < u) :
    organZahlungsfristEnde k u = some (fristEndeWochen k u 2) := by
  have e1 : tagNr 2020 3 22 ≤ tagNr 2020 4 30 := by decide
  have h1 : ¬ (u < tagNr 2020 3 22) := fun h' => Nat.lt_irrefl u (Nat.lt_trans (Nat.lt_of_lt_of_le h' e1) h)
  have h2 : imFruehjahr2020 u = false := by
    simp only [imFruehjahr2020, decide_eq_false_iff_not, not_and]
    exact fun _ h' => Nat.lt_irrefl u (Nat.lt_of_le_of_lt h' h)
  simp [organZahlungsfristEnde, h1, h2]

/-- **Befund:** Die Zahlen in den Kästen: 90, 365 und 600 Euro, zwei Wochen Einspruch, vier Wochen Beschwerde. -/
theorem strafzettel_zahlen :
    hoechstbetrag .organstrafverfuegung = some 90 ∧ hoechstbetrag .anonymverfuegung = some 365 ∧ hoechstbetrag .strafverfuegung = some 600 ∧
    rechtsbehelfsfristWochen .einspruch = some 2 ∧ rechtsbehelfsfristWochen .beschwerde = some 4 := by decide

/-- **Befund:** Gegen Organstraf- und Anonymverfügung gibt es kein Rechtsmittel. -/
theorem strafzettel_kein_rechtsmittel :
    rechtsbehelf .organstrafverfuegung = .keiner ∧ rechtsbehelf .anonymverfuegung = .keiner ∧ rechtsbehelf .strafverfuegung = .einspruch ∧
    rechtsbehelf .ordentlich = .beschwerde := by decide

/-- **Befund:** Ist die Strafverfügung mehr als ein Jahr nach der Tat ausgestellt, kann die Verfolgung verjährt sein oder nicht: ohne frühere Verfolgungshandlung ja, mit nicht. -/
theorem strafzettel_verjaehrung_offen :
    auswerten (lageSV false true true false) verfuegungBaum = .svVerjaehrung ∧
    Verjaehrung.pruefe (some kalender2026) Verjaehrung.tat20261204 0 [tagNr 2028 1 10] (tagNr 2028 1 10) = .verfolgungsverjaehrt ∧
    Verjaehrung.pruefe (some kalender2026) Verjaehrung.tat20261204 0 [tagNr 2027 1 10, tagNr 2028 1 10] (tagNr 2028 1 10) = .nichtVerjaehrt := by
  refine ⟨rfl, ?_, ?_⟩ <;> decide +kernel

/-- **Satz:** Jedes Ergebnis ist in einem der Bilder erreichbar. -/
theorem strafzettel_jedes_blatt :
    [(⟨.organ, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.organ, .nein, .ja, .nein, .nein⟩, ⟨.organ, .ja, .nein, .nein, .nein⟩,
      ⟨.anonym, .nein, .nein, .nein, .nein⟩, ⟨.anonym, .nein, .ja, .nein, .nein⟩, ⟨.anonym, .ja, .nein, .nein, .nein⟩,
      ⟨.strafverfuegung, .nein, .nein, .nein, .nein⟩, ⟨.unklar, .nein, .nein, .nein, .nein⟩].map (auswerten · zettelBaum) =
      [.organZahlen, .organAnzeige, .organSpaet, .anonymZahlen, .anonymWarten, .anonymSpaet, .zweitesBild, .nachfragen] ∧
    [lageSV true true false false, lageSV false false false false, lageSV false true true false, lageSV false true false true, lageSV false true false false,
      ⟨.erkenntnis, .nein, .nein, .nein, .nein⟩, ⟨.erkenntnis, .ja, .nein, .nein, .nein⟩, ⟨.organ, .nein, .nein, .nein, .nein⟩].map (auswerten · verfuegungBaum) =
      [.svVorbei, .svZahlen, .svVerjaehrung, .svHoehe, .svGanz, .ekBeschwerde, .ekVorbei, .nachfragen] := by
  decide +kernel

/-- **Satz:** Beide Zeichnungen beginnen bei der Frage nach dem Schreiben. -/
theorem strafzettel_anfang :
    (zettelDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["art"] ∧
    (verfuegungDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["art2"] := by decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in einem Bild. -/
theorem strafzettel_offen_sichtbar : offeneGezeichnet Blatt.kasten [zettelBaum, verfuegungBaum] = true := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem strafzettel_verlinkt : alleKnotenVerlinkt zettelDiagramm = true ∧ alleKnotenVerlinkt verfuegungDiagramm = true := by decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt. -/
theorem strafzettel_wohlgeformt : zettelDiagramm.Wohlgeformt ∧ verfuegungDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.VStG.DiagrammStrafzettel
