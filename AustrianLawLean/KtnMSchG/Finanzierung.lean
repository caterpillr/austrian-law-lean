import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Musikschulgesetz 2012: Aufnahme und Sachaufwand der Gemeinden (§§ 4 und 9 K-MSchG 2012)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert Kärnten (Gesetzesnummer `20000243`), Stand 26. Dezember 2026: § 4 (`LKT40007610`, seit
1. September 2012), § 9 (`LKT40010278`, seit 1. Juli 2015; bis dahin `LKT40007615`, dort ohne Abs 8 und ohne den Verweis auf ihn, Abs 3 bis 7
gleich). Quelle: Rechtsinformationssystem des Bundes (RIS), abgerufen am 26. Dezember 2026, CC BY 4.0.

Zitate:
* **§ 4 Abs 1 Satz 2 K-MSchG 2012:** „Kindern und Jugendlichen ist bei gleicher Eignung der Vorzug gegenüber Erwachsenen zu geben, wenn nur eine beschränkte Schülerzahl aufgenommen werden kann.“
* **§ 4 Abs 2 lit a K-MSchG 2012:** „die erforderliche Eignung des Schülers für die angestrebte musikalische Ausbildung,“
* **§ 4 Abs 2 lit b K-MSchG 2012:** „das Vorhandensein der entsprechenden räumlichen und personellen Ausstattung in der Schule und“
* **§ 4 Abs 2 lit c K-MSchG 2012:** „bei Schülern im Sinne des § 9 Abs. 6 und bei Schülern, die ihren Hauptwohnsitz in einer Gemeinde eines anderen Bundeslandes haben, die Leistung eines Beitrages zum Sachaufwand gemäß § 9 Abs. 7.“
* **§ 9 Abs 3 Satz 2 K-MSchG 2012:** „Wird in der Vereinbarung nichts Näheres bestimmt, so ist der Sachaufwand von den Gemeinden nach dem Verhältnis der aus den Gemeinden jeweils zu Beginn des Schuljahres angemeldeten Schüler zu tragen.“
* **§ 9 Abs 3 Satz 3 K-MSchG 2012:** „Jene Gemeinden, welche der Vereinbarung nicht beigetreten sind, haben sich am Sachaufwand der betreffenden Musikschule des Landes nach dem Verhältnis der aus diesen Gemeinden jeweils zu Beginn des Schuljahres angemeldeten Schüler, höchstens jedoch bis zu dem in Abs. 4 festgesetzten Ausmaß, zu beteiligen, wobei sie für den Sachaufwand für die Errichtung der Räumlichkeiten der Musikschulen des Landes und deren dauerhaften oder vorübergehenden weiteren Standorte (§ 5 Abs. 2) nichts beizutragen haben.“
* **§ 9 Abs 5 K-MSchG 2012:** „Die Gemeinde, in welcher sich der Sitz der Musikschule des Landes befindet, hat den zur Beitragsleistung zum Sachaufwand verpflichteten Gemeinden spätestens bis zum Ende des nächstfolgenden Schuljahres Rechnung über den Sachaufwand des jeweiligen Schuljahres zu legen.“
* **§ 9 Abs 6 K-MSchG 2012:** „Die Beitragspflicht der Gemeinden nach Abs. 3 letzter Satz besteht nicht für Schüler, die über steuerpflichtige eigene Einkünfte gemäß § 2 Abs. 3 des Einkommensteuergesetzes 1988, BGBl. Nr. 400, verfügen, welche das Anfangsgehalt der Verwendungsgruppe C nach dem Kärntner Dienstrechtsgesetz 1994, LGBl. Nr. 71, monatlich übersteigen.“

Lesarten (der Wortlaut entscheidet sie nicht):
* **Anteil nach Schülerzahl:** Anteil = Sachaufwand mal Schüler der Gemeinde durch alle angemeldeten Schüler. Das Gesetz rundet nicht; das
  Modell rechnet in Brüchen (`Rat`). Der Höchstsatz gilt je Schüler und Schuljahr (§ 9 Abs 4 Satz 1).
* **„übersteigen“:** Einkünfte genau in Höhe des Anfangsgehalts befreien nicht.
* **Beitragsschüler und Vorzug:** § 4 Abs 2 lit c macht die Leistung des Beitrags zur Voraussetzung der Aufnahme der dort genannten
  Schüler; für alle anderen spielt sie keine Rolle.

Ermäßigung, Erlass und Rückerstattung des Beitrags (§ 9 Abs 7 mit § 12 Abs 3) stehen als `beitragErmaessigung` in `KtnMSchG/Schulgeld.lean`.

Nicht modelliert: Die Vereinbarung selbst (Abs 2, Abs 8), die Festsetzung und Verlautbarung der Höchstsätze (Abs 4; ihre Valorisierung als
Rechnung in `valorisiert`), § 10, § 11 (Begriffe), § 5a.

## Geltungsbeginn

§§ 4 und 9 Abs 3 bis 7 gelten seit dem 1. September 2012 (§ 16 Abs 1; § 9 Abs 8 erst seit 1. Juli 2015). Vor dem 1. September 2012 geben die
Funktionen mit Stichtag `none`. Gelesen: § 16 (Inkrafttreten, Übergang: alte Verträge nach Abs 5).

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Justiz, Vwgh, Vfgh, Lvwg; Norm ‚Kärntner Musikschulgesetz 2012‘ und ‚K-MSchG 2012‘): keine Treffer
(Vermerk in `KtnMSchG/Schulgeld.lean`).

## Befunde

* **Nicht beigetretene Gemeinden zahlen je Schüler nie mehr als den Höchstsatz (`nichtBeigetreten_hoechstens`); die Rechnung nimmt den
  Sachaufwand ohne Errichtung als Eingabe.**
* **Für Schüler mit eigenen Einkünften über dem Anfangsgehalt C zahlen nicht beigetretene Gemeinden nichts; die Sitzgemeinde hebt den
  Beitrag bei ihnen selbst ein (`ueber_grenze_befreit`, `beitrag_von_beiden_gruppen`).**
-/

-- Modultabelle: §§ 4 und 9 K-MSchG 2012 (Aufnahme, Vorzug, Sachaufwand der Gemeinden, Beitragsschüler) | `nichtBeigetreten_hoechstens`, `ueber_grenze_befreit`

namespace AustrianLawLean.KtnMSchG.Finanzierung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Das Gesetz gilt seit dem 1. September 2012. -/
def inKraft (stichtag : Datum) : Bool := Datum.le ⟨2012, 9, 1⟩ stichtag

/-- Was § 4 Abs 2 über eine Aufnahme ergibt: Er nennt die Voraussetzungen; bei beschränkter Schülerzahl (Abs 1) ist damit noch
    nicht gesagt, wer aufgenommen wird. -/
inductive Aufnahme where
  | ausgeschlossen
  | nichtAusgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 2: die Aufnahme verlangt Eignung (Wertung), Ausstattung und bei Beitragsschülern (`beitragsschueler`) die Leistung des Beitrags;
    ein nach § 9 Abs 7 mit § 12 Abs 3 erlassener Beitrag (`beitragErlassen`, Entscheidung wie in `KtnMSchG.Schulgeld`) ist nicht zu leisten.
    Vor dem Inkrafttreten `none`. -/
def aufnahme (stichtag : Datum) (eignung : Wertung) (ausstattung beitragsschueler beitragGeleistet beitragErlassen : Bool) :
    Option Aufnahme :=
  if inKraft stichtag then
    some (if ausstattung && (!beitragsschueler || beitragGeleistet || beitragErlassen) then
        (match eignung with
          | .ja => .nichtAusgeschlossen
          | .nein => .ausgeschlossen
          | .offen => .offen)
      else .ausgeschlossen)
  else none

/-- Ohne Beitrag und ohne Erlass ist die Aufnahme eines Beitragsschülers ausgeschlossen. -/
theorem ohne_beitrag_nein (t : Datum) (h : inKraft t = true) (e : Wertung) (a : Bool) :
    aufnahme t e a true false false = some .ausgeschlossen := by
  simp [aufnahme, h]

/-- Für andere Schüler spielt der Beitrag keine Rolle. -/
theorem andere_ohne_beitrag (t : Datum) (e : Wertung) (a g w : Bool) : aufnahme t e a false g w = aufnahme t e a false true true := by
  simp [aufnahme]

example : aufnahme ⟨2012, 8, 31⟩ .ja true false false false = none
    ∧ aufnahme ⟨2012, 9, 1⟩ .ja true false false false = some .nichtAusgeschlossen
    ∧ aufnahme ⟨2026, 12, 26⟩ .offen true true true false = some .offen
    ∧ aufnahme ⟨2026, 12, 26⟩ .ja false false false false = some .ausgeschlossen
    ∧ aufnahme ⟨2026, 12, 26⟩ .nein true false false false = some .ausgeschlossen
    ∧ aufnahme ⟨2026, 12, 26⟩ .ja true true false true = some .nichtAusgeschlossen := by
  decide +kernel

/-- § 4 Abs 1 Satz 2: Bei beschränkter Schülerzahl hat bei gleicher Eignung ein Kind oder Jugendlicher den Vorzug vor einem Erwachsenen;
    sonst gibt der Satz keinen Vorzug (`none`). `a` und `b` sagen, ob Bewerber A und B Kind oder Jugendlicher sind; das Ergebnis ist `true`,
    wenn A vorgeht. -/
def vorzugA (beschraenkt gleicheEignung aKind bKind : Bool) : Option Bool :=
  if beschraenkt && gleicheEignung then
    if aKind && !bKind then some true
    else if bKind && !aKind then some false
    else none
  else none

theorem vorzug_nur_bei_beschraenkung (g a b : Bool) : vorzugA false g a b = none := by
  simp [vorzugA]

example : vorzugA true true true false = some true ∧ vorzugA true true false true = some false
    ∧ vorzugA true true true true = none ∧ vorzugA true false true false = none := by decide

/-! ## Sachaufwand der Gemeinden (§ 9 Abs 3 bis 7) -/

/-- § 9 Abs 3 Satz 2: Anteil einer Gemeinde nach dem Verhältnis der Schüler; `none`, wenn niemand angemeldet ist oder mehr Schüler der Gemeinde
    angegeben sind als insgesamt. -/
def anteilCent (sachaufwandCent schuelerGemeinde schuelerGesamt : Nat) : Option Rat :=
  if schuelerGesamt = 0 ∨ schuelerGesamt < schuelerGemeinde then none else some ((sachaufwandCent : Rat) * schuelerGemeinde / schuelerGesamt)

/-- § 9 Abs 3 Satz 3: nicht beigetretene Gemeinden tragen den Anteil am Sachaufwand ohne Errichtung, höchstens den Höchstsatz je Schüler
    (`hoechstsatzCent`). Schüler über der Einkünftegrenze (Abs 6) zählen die Gemeinden nicht mit (`schuelerZahlend`). -/
def beitragNichtBeigetretenCent (sachaufwandOhneErrichtungCent schuelerZahlend schuelerGesamt hoechstsatzCent : Nat) : Option Rat :=
  (anteilCent sachaufwandOhneErrichtungCent schuelerZahlend schuelerGesamt).map fun a => min a ((hoechstsatzCent : Rat) * (schuelerZahlend : Rat))

/-- Nie mehr als der Höchstsatz mal die Zahl der zahlenden Schüler. -/
theorem nichtBeigetreten_hoechstens (s z g h : Nat) (b : Rat) (hb : beitragNichtBeigetretenCent s z g h = some b) :
    b ≤ (h : Rat) * (z : Rat) := by
  unfold beitragNichtBeigetretenCent at hb
  cases ha : anteilCent s z g with
  | none => simp [ha] at hb
  | some a =>
    simp [ha] at hb
    rw [← hb]
    show (if a ≤ _ then a else _) ≤ _
    split
    · assumption
    · exact Rat.le_refl (a := _)

example : anteilCent 1000000 3 10 = some 300000 ∧ anteilCent 1000000 3 0 = none
    ∧ beitragNichtBeigetretenCent 1000000 3 10 50000 = some 150000
    ∧ beitragNichtBeigetretenCent 1000000 3 10 200000 = some 300000 := by decide +kernel

/-- § 9 Abs 6: Die Beitragspflicht der nicht beigetretenen Gemeinden entfällt für Schüler, deren eigene steuerpflichtige Einkünfte das
    Anfangsgehalt der Verwendungsgruppe C monatlich übersteigen. -/
def befreitNachAbs6 (einkuenfteCent anfangsgehaltCCent : Nat) : Bool := anfangsgehaltCCent < einkuenfteCent

theorem ueber_grenze_befreit (e c : Nat) (h : c < e) : befreitNachAbs6 e c = true := by
  simp [befreitNachAbs6, h]

theorem genau_grenze_nicht_befreit (c : Nat) : befreitNachAbs6 c c = false := by
  simp [befreitNachAbs6]

/-- § 9 Abs 7: Die Sitzgemeinde hebt den Beitrag zum Sachaufwand (ohne Errichtung) von Schülern über der Grenze des Abs 6 und von Schülern mit
    Hauptwohnsitz in einem anderen Bundesland ein, einheitlich und bis zum Höchstsatz. -/
def beitragsschueler (ueberGrenze anderesBundesland : Bool) : Bool := ueberGrenze || anderesBundesland

theorem beitrag_von_beiden_gruppen (u a : Bool) : beitragsschueler u a = false ↔ u = false ∧ a = false := by
  cases u <;> cases a <;> simp [beitragsschueler]

/-- § 9 Abs 7 Satz 1: Der Beitrag ist einheitlich einzuheben, angemessen und höchstens der Höchstsatz. Ob er angemessen ist, ist eine
    Wertung; ein Betrag über dem Höchstsatz oder ein uneinheitlicher Beitrag ist unzulässig. -/
def beitragZulaessig (beitragCent hoechstsatzCent : Nat) (einheitlich : Bool) (angemessen : Wertung) : Wertung :=
  if hoechstsatzCent < beitragCent || !einheitlich then .nein else angemessen

example : beitragZulaessig 500 500 true .ja = .ja ∧ beitragZulaessig 501 500 true .ja = .nein
    ∧ beitragZulaessig 500 500 false .ja = .nein ∧ beitragZulaessig 500 500 true .offen = .offen
    ∧ beitragZulaessig 500 500 true .nein = .nein := by decide

/-- § 9 Abs 7 Satz 2: Der Beitrag ist für jedes vom Schüler begonnene Schuljahr zu berechnen. -/
def beitragFuerBegonneneSchuljahre (beitragCent begonneneSchuljahre : Nat) : Nat := beitragCent * begonneneSchuljahre

example : beitragFuerBegonneneSchuljahre 500 3 = 1500 := rfl

/-- § 9 Abs 4: Die Höchstsätze sind nach dem Verbraucherpreisindex zu valorisieren: Satz mal neuer Index durch alten Index; `none` ohne
    alten Index. Die Frist (31. August) und die Kundmachung sind nicht Teil der Rechnung. -/
def valorisiert (satzCent indexAlt indexNeu : Nat) : Option Rat :=
  if indexAlt = 0 then none else some ((satzCent : Rat) * indexNeu / indexAlt)

example : valorisiert 10000 100 105 = some 10500 ∧ valorisiert 10000 0 105 = none := by decide +kernel

/-- § 9 Abs 5: Die Sitzgemeinde legt die Rechnung bis zum Ende des nächstfolgenden Schuljahres (Eingabe als Datum). -/
def rechnungRechtzeitig (gelegtAm endeNaechstesSchuljahr : Datum) : Bool := Datum.le gelegtAm endeNaechstesSchuljahr

example : rechnungRechtzeitig ⟨2028, 7, 7⟩ ⟨2028, 7, 7⟩ = true ∧ rechnungRechtzeitig ⟨2028, 7, 8⟩ ⟨2028, 7, 7⟩ = false := by decide

end AustrianLawLean.KtnMSchG.Finanzierung
