import AustrianLawLean.KOVG.Fassungen
import AustrianLawLean.KOVG.Heilfuersorge

/-!
# Orthopädische Versorgung und Reisekosten (§§ 32 und 49 KOVG 1957)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 32 (`NOR12105996`),
§ 49 (`NOR12094340`).

## Geltungsbeginn

Die Regeln dieses Moduls sind die der heutigen Fassungen: § 32 seit 1. 3. 1992, § 49 seit 1. 7. 1980. Für einen Stichtag davor antworten
die Funktionen auf `…Am` mit `none` (`KOVG.Fassungen.gilt`); die übrigen Funktionen prüfen keinen Tag.

Zitate:
* **§ 32 Abs 1 Satz 2 KOVG:** „Erwerbsunfähige (§ 9 Abs. 2) haben Anspruch auf orthopädische Versorgung auch für
  Körperschäden, die mit der Dienstbeschädigung in keinem ursächlichen Zusammenhange stehen.“
* **§ 32 Abs 4 KOVG:** „Beschafft sich ein Beschädigter ein Körperersatzstück, ein orthopädisches oder anderes Hilfsmittel
  selbst, so sind ihm die Kosten zu ersetzen, die dem Bund erwachsen wären, wenn die orthopädische Versorgung durch diesen
  erfolgt wäre.“
* **§ 49 Abs 1 Satz 2 KOVG:** „Schnellzugzuschläge sind zu ersetzen, wenn die Benützung des Schnellzuges aus besonderen
  Gründen erforderlich war oder wenn der zurückgelegte Reiseweg mehr als 100 km beträgt.“
* **§ 49 Abs 1 Satz 4 KOVG:** „Kosten für die Benützung örtlicher Massenverkehrsmittel sind bei offensichtlicher
  Gebrechlichkeit oder schwerem Leiden zu ersetzen, sowie wenn die Entfernung zwischen der Wohnung und dem Bestimmungsort mehr
  als 2 km beträgt.“

## Lesarten

* **§ 32 Abs 4:** ersetzt werden die Kosten, die dem Bund erwachsen wären, aber nicht mehr als die eigenen.
* **§ 49 Abs 1:** Die Entfernungen sind in Metern eingegeben („mehr als“ 100 km und 2 km).

## Rechtsprechung

Abfrage Justiz, VwGH (je Paragraph) und VfGH (§§ 26, 28, 29) nach der Norm ‚KOVG‘, 28. 12. 2026, RIS-Webseite.

* **VwGH 21. 9. 2005, 2002/09/0077** (ECLI:AT:VWGH:2005:2002090077.X01): Ein Anspruch auf die gewünschte Ausführung (dort ein elektronisches Kniegelenk) kann nur bejaht werden, wenn die Gehfähigkeit gegenüber der bisherigen Versorgung tatsächlich verbessert wird. **Rechtsprechungssatz** `vwgh_2002_09_0077`; dass aus der Verbesserung allein noch kein Anspruch folgt, ist die Lesart des „nur dann“.

## Nicht modelliert

* @nicht-modelliert 10008166/p32/abs5: Ersatz der unvermeidlichen Reisekosten (Umfang: § 49).
* @nicht-modelliert 10008166/p49/abs1/satz6: Kosten der Beförderung notwendiger Hilfsmittel, in gleicher Weise zu ersetzen.
* @nicht-modelliert 10008166/p49/abs2: Mehraufwand und Zeitversäumnis wie für Zeugen nach dem Gebührenanspruchsgesetz 1975.
* @nicht-modelliert 10008166/p32/abs3: Verordnung über Art, Umfang, Gebrauchsdauer und Höhe (nicht gelesen).
* § 49 Abs 1: welcher Anlass die Reise ersatzfähig macht, ist vorausgesetzt.
* § 32 Abs 2 Satz 2: Ausführung nach dem Stand der Technik und Eigentumsvorbehalt („kann“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32, 49 KOVG, orthopädische Versorgung und Reisekosten | `kovg_fahrtklasse_monoton`, `kovg_reisekosten_grenzen`
namespace AustrianLawLean.KOVG.Orthopaedie

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KOVG.Heilfuersorge (Grad)

/-- § 32 Abs 1 KOVG: Anspruch auf orthopädische Versorgung. `dient`: sie dient der Erwerbsfähigkeit oder lindert die Folgen
der Dienstbeschädigung; `fremderSchaden`: ohne Zusammenhang mit ihr. Schwerbeschädigte mit Zusatzrente haben den Anspruch auch
für fremde Schäden, wenn weder Kranken- noch Unfallversicherung leisten.
@key 10008166/p32/abs1 -/
def anspruch (fremderSchaden dient : Bool) (grad : Grad) (zusatzrente krankenversichert unfallanspruch : Bool) : Bool :=
  if !fremderSchaden then dient
  else match grad with
    | .erwerbsunfaehig => true
    | .schwer => zusatzrente && !krankenversichert && !unfallanspruch
    | .gering => false

/-- § 32 Abs 1: Für Erwerbsunfähige zählt bei fremden Schäden weder Rente noch Versicherung. -/
theorem kovg_orthopaedie_erwerbsunfaehig (d z k u : Bool) : anspruch true d .erwerbsunfaehig z k u = true := rfl

example : anspruch true false .erwerbsunfaehig false true true = true := kovg_orthopaedie_erwerbsunfaehig _ _ _ _

/-- § 32 Abs 1: die Grenzfälle. -/
theorem kovg_orthopaedie_faelle :
    anspruch false true .gering false true true = true ∧ anspruch false false .erwerbsunfaehig true false false = false ∧
    anspruch true true .schwer true false false = true ∧ anspruch true true .schwer true false true = false ∧
    anspruch true true .gering true false false = false := by decide

/-- § 32 Abs 2 Z 1 bis 4: was die Versorgung umfasst. -/
inductive Leistung where
  /-- Z 1: Ausstattung, Wiederherstellung und Erneuerung von Körperersatzstücken und Hilfsmitteln (Sachleistung des Bundes). -/
  | hilfsmittel
  /-- Z 2: Kostenersatz für Änderungen an Gebrauchsgegenständen und behinderungsgerechte Sanitärausstattung. -/
  | aenderung
  /-- Z 3: Zuschüsse zur behinderungsgerechten Ausstattung mehrspuriger Kraftfahrzeuge. -/
  | kfzAusstattung
  /-- Z 4: Beihilfen zur Anschaffung mehrspuriger Kraftfahrzeuge. -/
  | kfzAnschaffung
  deriving DecidableEq, Repr

/-- § 32 Abs 2: Sachleistung, Kostenersatz oder Zuschuss.
@key 10008166/p32/abs2 -/
def sachleistung : Leistung → Bool
  | .hilfsmittel => true
  | _ => false

/-- § 32 Abs 4 KOVG: Wer sich das Hilfsmittel selbst beschafft, bekommt, was dem Bund erwachsen wäre, höchstens die eigenen
Kosten.
@key 10008166/p32/abs4 -/
def selbstbeschafftCent (kostenCent bundCent : Nat) : Nat := min kostenCent bundCent

/-- § 32 Abs 4: nie mehr als der Bund getragen hätte. -/
theorem kovg_selbstbeschafft (k b : Nat) : selbstbeschafftCent k b ≤ b ∧ selbstbeschafftCent k b ≤ k :=
  ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

example : selbstbeschafftCent 90000 60000 ≤ 60000 := (kovg_selbstbeschafft _ _).1

/-- § 32 Abs 2 Satz 2 KOVG nach VwGH 2002/09/0077 (ergangen zu einem elektronischen Kniegelenk; die Anwendung auf andere
Hilfsmittel ist eine Analogie): Besteht Anspruch auf eine gewünschte, bestimmte Ausführung eines
Hilfsmittels? Ohne tatsächliche Verbesserung gegenüber der bisherigen Versorgung nein; mit ihr ist es noch nicht entschieden. -/
def wunschausfuehrung (verbessert : Wertung) : Wertung :=
  match verbessert with
  | .nein => .nein
  | _ => .offen

/-- **Rechtsprechungssatz** (VwGH 2002/09/0077, ECLI:AT:VWGH:2005:2002090077.X01): Ohne tatsächliche Verbesserung kein Anspruch,
und das Modell sagt nie aus der Verbesserung allein „ja“. -/
theorem vwgh_2002_09_0077 (w : Wertung) : wunschausfuehrung .nein = .nein ∧ wunschausfuehrung w ≠ .ja := by
  cases w <;> decide

example : wunschausfuehrung .ja ≠ .ja := (vwgh_2002_09_0077 .ja).2

/-! ## Reisekosten (§ 49)

Alle Funktionen setzen voraus, dass eine Reise vorliegt, für die § 49 Abs 1 Kosten zu ersetzen sind; das prüfen sie nicht. -/

/-- § 49 Abs 1 Satz 1: 1. Klasse bei offensichtlicher Gebrechlichkeit oder schwerem Leiden, sonst 2. Klasse.
@key 10008166/p49/abs1/satz1 -/
def klasse (gebrechlichOderSchwerLeidend : Bool) : Nat := if gebrechlichOderSchwerLeidend then 1 else 2

/-- § 49 Abs 1 Satz 1: Wer gebrechlich ist, fährt nie in einer schlechteren Klasse. -/
theorem kovg_fahrtklasse_monoton (a b : Bool) (h : a = true → b = true) : klasse b ≤ klasse a := by
  cases a <;> cases b <;> simp_all [klasse]

example : klasse true ≤ klasse false := kovg_fahrtklasse_monoton false true (by intro h; cases h)

/-- § 49 Abs 1 Satz 2: Schnellzugzuschlag bei besonderen Gründen oder mehr als 100 km (Weg in Metern).
@key 10008166/p49/abs1/satz2 -/
def schnellzugzuschlag (besondereGruende : Bool) (wegMeter : Nat) : Bool := besondereGruende || decide (100000 < wegMeter)

/-- § 49 Abs 1 Satz 3: Ein anderes Verkehrsmittel wird ersetzt, wenn die Bahn nicht möglich oder untunlich war.
@key 10008166/p49/abs1/satz3 -/
def anderesVerkehrsmittel (bahnMoeglich : Bool) (untunlich : Wertung) : Wertung :=
  if !bahnMoeglich then .ja else untunlich

/-- § 49 Abs 1 Satz 4: Örtliche Massenverkehrsmittel bei Gebrechlichkeit oder schwerem Leiden oder ab mehr als 2 km.
@key 10008166/p49/abs1/satz4 -/
def nahverkehr (gebrechlichOderSchwerLeidend : Bool) (entfernungMeter : Nat) : Bool :=
  gebrechlichOderSchwerLeidend || decide (2000 < entfernungMeter)

/-- § 49 Abs 1: die Grenzen bei 100 km und 2 km. -/
theorem kovg_reisekosten_grenzen :
    schnellzugzuschlag false 100000 = false ∧ schnellzugzuschlag false 100001 = true ∧ schnellzugzuschlag true 1 = true ∧
    nahverkehr false 2000 = false ∧ nahverkehr false 2001 = true ∧ nahverkehr true 100 = true ∧
    anderesVerkehrsmittel false .nein = .ja ∧ anderesVerkehrsmittel true .nein = .nein ∧
    anderesVerkehrsmittel true .offen = .offen := by decide

/-- § 49 Abs 1 letzter Satz KOVG: Alle in Betracht kommenden Tarifermäßigungen sind in Anspruch zu nehmen: ersetzt wird
höchstens der ermäßigte Preis. Mit Begleitperson (nur wenn wegen des körperlichen Zustands notwendig) kommen deren Kosten im
selben Ausmaß dazu (Satz 5).
@key 10008166/p49/abs1/satz5
@key 10008166/p49/abs1/satz7 -/
def fahrtersatzCent (bezahltCent ermaessigtCent : Nat) (begleitungNotwendig : Bool) (begleitErmaessigtCent : Nat) : Nat :=
  min bezahltCent ermaessigtCent + (if begleitungNotwendig then begleitErmaessigtCent else 0)

/-- § 49 Abs 1: Ohne notwendige Begleitung zählt nur die eigene Fahrt. -/
theorem kovg_tarifermaessigung (b e x : Nat) : fahrtersatzCent b e false x ≤ e := by
  unfold fahrtersatzCent; simp; omega

example : fahrtersatzCent 5000 2500 false 5000 ≤ 2500 := kovg_tarifermaessigung _ _ _

/-! ## Zum Stichtag -/

/-- § 32 Abs 1: `anspruch` zum Stichtag (Tag, für den gefragt wird): `none` vor der heutigen Fassung. -/
def anspruchAm (stichtag : Grundlagen.Datum) (fremderSchaden dient : Bool) (grad : Grad) (zusatzrente krankenversichert unfallanspruch : Bool) : Option Bool :=
  Fassungen.gilt .p32 stichtag (anspruch fremderSchaden dient grad zusatzrente krankenversichert unfallanspruch)

/-- § 49 Abs 1: `klasse` zum Stichtag (Tag, für den gefragt wird): `none` vor der heutigen Fassung. -/
def klasseAm (stichtag : Grundlagen.Datum) (gebrechlichOderSchwerLeidend : Bool) : Option Nat :=
  Fassungen.gilt .p49 stichtag (klasse gebrechlichOderSchwerLeidend)

example : klasseAm ⟨1980, 6, 30⟩ true = none := by decide

end AustrianLawLean.KOVG.Orthopaedie
