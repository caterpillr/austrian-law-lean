import AustrianLawLean.NAG.Titel
import AustrianLawLean.NAG.Voraussetzungen

/-!
# Daueraufenthalt EU und Familienzusammenführung (§§ 45, 46 NAG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. NAG § 45 (`NOR40277996`), § 46
(`NOR40277997`).

Zitate:
* **§ 45 Abs 1 NAG:** „Drittstaatsangehörigen, die in den letzten fünf Jahren ununterbrochen tatsächlich
  niedergelassen waren, kann ein Aufenthaltstitel „Daueraufenthalt – EU“ erteilt werden, wenn sie 1. die
  Voraussetzungen des 1. Teiles erfüllen und 2. das Modul 2 der Integrationsvereinbarung (§ 10 IntG)
  erfüllt haben.“
* **§ 45 Abs 2 NAG:** „Zur Niederlassung berechtigten Drittstaatsangehörigen ist die Zeit eines
  unmittelbar vorangehenden rechtmäßigen Aufenthalts im Bundesgebiet auf Grund einer Aufenthaltsbewilligung
  (§ 8 Abs. 1 Z 12) oder eines Aufenthaltstitels „Aufenthaltsberechtigung besonderer Schutz“ (§ 57 AsylG
  2005) zur Hälfte auf die Fünfjahresfrist gemäß Abs. 1 anzurechnen. Zur Niederlassung berechtigten
  Drittstaatsangehörigen ist die Zeit eines unmittelbar vorangehenden rechtmäßigen Aufenthaltes im
  Bundesgebiet aufgrund einer „Aufenthaltsberechtigung plus“ (§ 54 Abs. 1 Z 1 AsylG 2005) oder einer
  „Aufenthaltsberechtigung“ (§ 54 Abs. 1 Z 2 AsylG 2005) zur Gänze auf die Fünfjahresfrist anzurechnen.“
* **§ 45 Abs 4 NAG:** „Die Fünfjahresfrist gemäß Abs. 1 wird durchbrochen, wenn sich der
  Drittstaatsangehörige innerhalb dieser Frist insgesamt länger als zehn Monate oder durchgehend mehr als
  sechs Monate außerhalb des Bundesgebietes aufgehalten hat. In diesen Fällen beginnt die Frist ab der
  letzten rechtmäßigen Einreise neuerlich zu laufen.“
* **§ 45 Abs 5 NAG:** „Abweichend von Abs. 4 wird bei Inhabern eines Aufenthaltstitels „Blaue Karte EU“
  die Fünfjahresfrist gemäß Abs. 1 erst durchbrochen, wenn sich der Drittstaatsangehörige innerhalb
  dieser Frist insgesamt länger als 18 Monate oder durchgehend mehr als zwölf Monate außerhalb des
  EWR-Gebietes aufgehalten hat.“
* **§ 45 Abs 6 NAG:** „Aus besonders berücksichtigungswürdigen Gründen, wie einer schwerwiegenden
  Erkrankung, der Erfüllung einer sozialen Verpflichtung oder der Leistung eines der allgemeinen
  Wehrpflicht vergleichbaren Dienstes, kann sich der Drittstaatsangehörige innerhalb der Fünfjahresfrist
  bis zu 24 Monate außerhalb des Bundesgebietes aufhalten, ohne sie zu unterbrechen, wenn er dies der
  Behörde nachweislich mitgeteilt hat.“
* **§ 45 Abs 7 NAG:** „Weiters wird die Fünfjahresfrist nicht unterbrochen, wenn sich der
  Drittstaatsangehörige im Rahmen seiner beruflichen Tätigkeit, insbesondere zur grenzüberschreitenden
  Erbringung von Dienstleistungen, außerhalb des Bundesgebietes aufhält.“
* **§ 45 Abs 9 NAG:** „Liegt ein Fall des § 41a Abs. 6 vor, verkürzt sich die Fünfjahresfrist gemäß
  Abs. 1 auf 30 Monate.“
* **§ 46 Abs 1 NAG** (Z 1 und Z 2 lit a, b, c, d und e im Auszug): „Familienangehörigen von
  Drittstaatsangehörigen ist ein Aufenthaltstitel „Rot-Weiß-Rot – Karte plus“ zu erteilen, wenn sie die
  Voraussetzungen des 1. Teiles erfüllen, und 1. der Zusammenführende einen Aufenthaltstitel
  „Rot-Weiß-Rot – Karte“ gemäß § 41, einen Aufenthaltstitel „Rot-Weiß-Rot – Karte plus“ gemäß § 41a
  Abs. 1, 4, 7a oder 7b, eine Niederlassungsbewilligung gemäß § 43 Abs. 1, eine „Niederlassungsbewilligung
  – Sonderfälle unselbständiger Erwerbstätigkeit“, sofern dieser Niederlassungsbewilligung eine Tätigkeit
  gemäß § 1 Abs. 2 lit. f und i AuslBG zu Grunde liegt, oder eine „Niederlassungsbewilligung – Forscher“
  gemäß § 43c innehat, 1a. der Zusammenführende als nunmehriger Inhaber eines Aufenthaltstitels
  „Daueraufenthalt – EU“ ursprünglich einen Aufenthaltstitel nach Z 1 innehatte, 2. ein Quotenplatz
  vorhanden ist und der Zusammenführende a) einen Aufenthaltstitel „Daueraufenthalt – EU“ innehat, b)
  einen Aufenthaltstitel „Rot-Weiß-Rot – Karte plus“, ausgenommen einen solchen gemäß § 41a Abs. 1, 4, 7a
  oder 7b innehat, c) ein Fremder, dem die Flüchtlingseigenschaft zuerkannt wurde, ist und der
  Antragsteller kein Familienangehöriger nach § 46a Abs. 5 ist, d) als unionsrechtlich aufenthaltsberechtigter
  Drittstaatsangehöriger über eine Aufenthaltskarte gemäß § 54 oder eine Daueraufenthaltskarte gemäß § 54a
  verfügt oder e) einen Aufenthaltstitel „Artikel 50 EUV“ innehat.“
* **§ 46 Abs 1a NAG:** „Bei Familienangehörigen von Inhabern eines Aufenthaltstitels „Rot-Weiß-Rot –
  Karte“ gemäß § 41 richtet sich die Geltungsdauer des Aufenthaltstitels „Rot-Weiß-Rot – Karte plus“ nach
  der Geltungsdauer des Aufenthaltstitels des Zusammenführenden. Der Aufenthaltstitel „Rot-Weiß-Rot –
  Karte plus“ an Familienangehörige von Inhabern eines Aufenthaltstitels „Rot-Weiß-Rot – Karte plus“
  gemäß § 41a Abs. 1 oder 7a ist für die Dauer von zwei Jahren auszustellen.“
* **§ 46 Abs 3 Satz 1 NAG:** „Familienangehörigen von Inhabern eines Aufenthaltstitels „Blaue Karte EU“
  kann ein Aufenthaltstitel „Rot-Weiß-Rot – Karte plus“ ausgestellt werden, wenn sie die Voraussetzungen
  des 1. Teiles erfüllen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene Abfrage zu §§ 45 und 46 (die Kernbestimmung des Pakets ist § 11, siehe
`NAG/Voraussetzungen.lean`); keine Rechtsprechung zitiert.

## Befunde

* **Nach drei Titeln ohne Quote (`quote_nur_wo_verlangt`):** Die Familie eines Inhabers der
  „Rot-Weiß-Rot – Karte“, der Karte plus nach § 41a Abs 1, 4, 7a oder 7b, einer Niederlassungsbewilligung
  nach § 43 Abs 1, der beschränkten Sonderfälle oder der Forscher-Niederlassungsbewilligung (und der
  Inhaber eines Daueraufenthalts, der ursprünglich so einen Titel hatte) bekommt die Karte plus ohne
  Quotenplatz; bei Daueraufenthalt, sonstiger Karte plus, Flüchtlingen, unionsrechtlich Aufenthaltsberechtigten
  und Titel nach Art 50 EUV nur mit Quotenplatz.
* **Ein Quotenplatz schadet nie (`quotenplatz_nie_schlechter`):** Ist die Karte plus ohne Quotenplatz
  erteilbar, dann auch mit einem.
* **Fünf Jahre, aber Auslandszeiten brechen sie (`abwesenheit_nie_besser_dauer`):** Mehr Auslandsaufenthalt
  macht ein Durchbrechen der Frist nie unwahrscheinlicher; zehn Monate insgesamt oder sechs Monate am Stück
  sind gerade noch erlaubt, mit Blauer Karte EU 18 beziehungsweise zwölf Monate.
* **Anrechnung hilft (`anrechnung_hilft`):** Mehr anrechenbare Zeiten einer Aufenthaltsbewilligung machen
  die Fristerfüllung nie schwerer; Zeiten einer Aufenthaltsbewilligung zählen aber nur zur Hälfte.

**Annahmen:** (1) Zeiten sind ganze Monate; die Fünfjahresfrist hat 60 Monate (30 nach Abs 9). Die
Rechenregel (Niederlassungsmonate plus die Hälfte der Monate der Aufenthaltsbewilligung, abgerundet, plus
die Monate der Aufenthaltsberechtigung, mindestens 60) ist eine Lesart des Abs 2 („zur Hälfte … anzurechnen“,
„zur Gänze“): Das Gesetz sagt nicht, wie ein halber Monat gerundet wird. (2) Die Auslandsmonate sind ohne die
Zeiten nach Abs 7 (berufliche Tätigkeit) gezählt; Abs 6 (bis 24 Monate, wenn mitgeteilt) ist Parameter.
(3) Wer „ununterbrochen tatsächlich niedergelassen“ war, ist eine Eingabe.

## Nicht modelliert

* Abs 3 (Anrechnung von Zeiten in anderen Mitgliedstaaten bei Blauer Karte EU), Abs 4a (Familienangehörige
  im Auslandsdienst), Abs 10 bis 13 und die Fälle der §§ 46a, 47.
* Von § 46: Abs 2 (Vorfrage zu § 11 Abs 3), Abs 4 und 5 (Niederlassungsbewilligung für Angehörige von
  Niederlassungsbewilligten), Abs 6 bis 8 (Fristen).
* Wer „Familienangehöriger“ ist (§ 2 Abs 1 Z 9 NAG; hier Parameter), die Quote selbst (Niederlassungsverordnung).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NAG.DauerFamilie

open Voraussetzungen

/-- Auslandsaufenthalte innerhalb der Fünfjahresfrist (§ 45 Abs 4 bis 7). -/
structure Abwesenheit where
  /-- Insgesamt außerhalb des Bundesgebiets (Blaue Karte EU: des EWR-Gebiets), in Monaten, ohne
      Zeiten beruflicher Tätigkeit nach Abs 7. -/
  gesamtMonate : Nat
  /-- Die längste durchgehende Abwesenheit, in Monaten (ebenfalls ohne Abs 7). -/
  laengsteMonate : Nat
  /-- Inhaber eines Aufenthaltstitels „Blaue Karte EU“ (Abs 5). -/
  blaueKarte : Bool := false
  /-- Besonders berücksichtigungswürdige Gründe, der Behörde nachweislich mitgeteilt (Abs 6). -/
  grundMitgeteilt : Bool := false
  deriving DecidableEq, Repr

/-- § 45 Abs 4 bis 6: Wird die Fünfjahresfrist durchbrochen? Grenzen: zehn Monate insgesamt oder sechs
    durchgehend; bei Blauer Karte EU 18 und zwölf; mit mitgeteiltem Grund bis zu 24 Monate unschädlich. -/
def durchbrochen (a : Abwesenheit) : Bool :=
  if a.grundMitgeteilt && decide (a.gesamtMonate ≤ 24) then false
  else if a.blaueKarte then decide (18 < a.gesamtMonate) || decide (12 < a.laengsteMonate)
  else decide (10 < a.gesamtMonate) || decide (6 < a.laengsteMonate)

/-- Befund: Mehr Abwesenheit (insgesamt oder am Stück) macht ein Durchbrechen nie unwahrscheinlicher. -/
theorem abwesenheit_nie_besser_dauer (g g' l l' : Nat) (blau grund : Bool) (hg : g ≤ g')
    (hl : l ≤ l')
    (h : durchbrochen { gesamtMonate := g, laengsteMonate := l, blaueKarte := blau,
                        grundMitgeteilt := grund } = true) :
    durchbrochen { gesamtMonate := g', laengsteMonate := l', blaueKarte := blau,
                   grundMitgeteilt := grund } = true := by
  unfold durchbrochen at *
  cases blau <;> cases grund <;> simp at * <;> omega

/-- Beispiele: zehn Monate insgesamt und sechs am Stück sind gerade noch nicht schädlich; elf
    beziehungsweise sieben sind es; Blaue Karte 18 und zwölf; mitgeteilter Grund bis 24 Monate. -/
example :
    durchbrochen { gesamtMonate := 10, laengsteMonate := 6 } = false ∧
    durchbrochen { gesamtMonate := 11, laengsteMonate := 6 } = true ∧
    durchbrochen { gesamtMonate := 10, laengsteMonate := 7 } = true ∧
    durchbrochen { gesamtMonate := 18, laengsteMonate := 12, blaueKarte := true } = false ∧
    durchbrochen { gesamtMonate := 19, laengsteMonate := 3, blaueKarte := true } = true ∧
    durchbrochen { gesamtMonate := 24, laengsteMonate := 24, grundMitgeteilt := true } = false ∧
    durchbrochen { gesamtMonate := 25, laengsteMonate := 25, grundMitgeteilt := true } = true := by
  decide

/-- Zeiten, die auf die Fünfjahresfrist zählen (§ 45 Abs 1 und 2), in Monaten. -/
structure Zeiten where
  /-- Zeit der tatsächlichen Niederlassung. -/
  niederlassung : Nat
  /-- Unmittelbar vorangehender rechtmäßiger Aufenthalt auf Grund einer Aufenthaltsbewilligung
      (§ 8 Abs 1 Z 12) oder einer „Aufenthaltsberechtigung besonderer Schutz“: zur Hälfte. -/
  aufenthaltsbewilligung : Nat := 0
  /-- Unmittelbar vorangehender rechtmäßiger Aufenthalt auf Grund einer „Aufenthaltsberechtigung plus“
      oder „Aufenthaltsberechtigung“ (AsylG 2005): zur Gänze. -/
  aufenthaltsberechtigung : Nat := 0
  deriving DecidableEq, Repr

/-- § 45 Abs 2: anrechenbare Monate (Hälfte der Aufenthaltsbewilligung, abgerundet). -/
def Zeiten.angerechnet (z : Zeiten) : Nat :=
  z.niederlassung + z.aufenthaltsbewilligung / 2 + z.aufenthaltsberechtigung

/-- § 45 Abs 1 und 9: erforderliche Monate, 60 (fünf Jahre), 30 im Fall des § 41a Abs 6. -/
def fristMonate (nachAbs9 : Bool) : Nat := if nachAbs9 then 30 else 60

/-- Befund: Mehr anrechenbare Zeit einer Aufenthaltsbewilligung macht die Fristerfüllung nie
    schwerer. -/
theorem anrechnung_hilft (n b b' r : Nat) (a9 : Bool) (hb : b ≤ b')
    (h : fristMonate a9 ≤ Zeiten.angerechnet ⟨n, b, r⟩) :
    fristMonate a9 ≤ Zeiten.angerechnet ⟨n, b', r⟩ := by
  simp only [Zeiten.angerechnet] at *
  omega

/-- Ergebnis eines Antrags auf „Daueraufenthalt – EU“. -/
inductive Ergebnis where
  /-- Die Voraussetzungen des 1. Teiles (§ 11) sind nicht erfüllt. -/
  | allgemeinNein
  /-- Die Frist wurde durchbrochen (Abs 4 bis 6); sie beginnt neu zu laufen. -/
  | fristDurchbrochen
  /-- Die erforderliche Zeit ist (auch mit Anrechnung) nicht erreicht. -/
  | zeitFehlt
  /-- Das Modul 2 der Integrationsvereinbarung fehlt. -/
  | modul2Fehlt
  /-- Der Titel kann erteilt werden. -/
  | kannErteilt
  deriving DecidableEq, Repr

/-- § 45 Abs 1, 2, 4 bis 6 und 9: Prüfung des Antrags auf „Daueraufenthalt – EU“. `teil1` ist das
    Ergebnis der allgemeinen Voraussetzungen nach § 11. -/
def daueraufenthaltPruefen (teil1 : Voraussetzungen.Ergebnis) (a : Abwesenheit) (z : Zeiten)
    (modul2 nachAbs9 : Bool) : Ergebnis :=
  if !(teil1 == .erteilbar || teil1 == .erteilbarWegenArt8) then .allgemeinNein
  else if durchbrochen a then .fristDurchbrochen
  else if z.angerechnet < fristMonate nachAbs9 then .zeitFehlt
  else if !modul2 then .modul2Fehlt
  else .kannErteilt

/-- Befund: Ohne Modul 2 der Integrationsvereinbarung gibt es keinen Daueraufenthalt. -/
theorem daueraufenthalt_braucht_modul2 (t : Voraussetzungen.Ergebnis) (a : Abwesenheit) (z : Zeiten)
    (n : Bool) (h : daueraufenthaltPruefen t a z false n = .kannErteilt) : False := by
  unfold daueraufenthaltPruefen at h
  split at h <;> simp_all
  split at h <;> simp_all
  split at h <;> simp_all

/-- Beispiele für alle fünf Ausgänge von `daueraufenthaltPruefen`. -/
example :
    daueraufenthaltPruefen .erteilbar { gesamtMonate := 2, laengsteMonate := 2 }
      { niederlassung := 60 } true false = .kannErteilt ∧
    daueraufenthaltPruefen .erteilbar { gesamtMonate := 2, laengsteMonate := 2 }
      { niederlassung := 40, aufenthaltsbewilligung := 40 } true false = .kannErteilt ∧
    daueraufenthaltPruefen .erteilbar { gesamtMonate := 2, laengsteMonate := 2 }
      { niederlassung := 40, aufenthaltsbewilligung := 30 } true false = .zeitFehlt ∧
    daueraufenthaltPruefen .erteilbar { gesamtMonate := 2, laengsteMonate := 2 }
      { niederlassung := 30 } true true = .kannErteilt ∧
    daueraufenthaltPruefen .erteilbar { gesamtMonate := 12, laengsteMonate := 7 }
      { niederlassung := 60 } true false = .fristDurchbrochen ∧
    daueraufenthaltPruefen .erteilbar { gesamtMonate := 2, laengsteMonate := 2 }
      { niederlassung := 60 } false false = .modul2Fehlt ∧
    daueraufenthaltPruefen .voraussetzungFehlt { gesamtMonate := 2, laengsteMonate := 2 }
      { niederlassung := 60 } true false = .allgemeinNein := by
  decide

/-- Der Zusammenführende nach § 46 (Titel oder Status, soweit modelliert). -/
inductive Zusammenfuehrender where
  /-- „Rot-Weiß-Rot – Karte“ gemäß § 41 (Abs 1 Z 1). -/
  | rwrKarte
  /-- „Rot-Weiß-Rot – Karte plus“ gemäß § 41a Abs 1 (Abs 1 Z 1). -/
  | rwrPlusAbs1
  /-- „Rot-Weiß-Rot – Karte plus“ gemäß § 41a Abs 7a (Abs 1 Z 1). -/
  | rwrPlusAbs7a
  /-- „Rot-Weiß-Rot – Karte plus“ gemäß § 41a Abs 4 oder 7b (Abs 1 Z 1). -/
  | rwrPlusAbs4oder7b
  /-- Niederlassungsbewilligung gemäß § 43 Abs 1 (Abs 1 Z 1). -/
  | niederlassungsbewilligung43
  /-- „Niederlassungsbewilligung – Sonderfälle unselbständiger Erwerbstätigkeit“ mit Tätigkeit nach
      § 1 Abs 2 lit f und i AuslBG (Abs 1 Z 1). -/
  | sonderfaelleFI
  /-- „Niederlassungsbewilligung – Forscher“ gemäß § 43c (Abs 1 Z 1). -/
  | forscher
  /-- Inhaber von „Daueraufenthalt – EU“, der ursprünglich einen Titel nach Abs 1 Z 1 innehatte
      (Abs 1 Z 1a). -/
  | daueraufenthaltUrspruenglichZ1
  /-- Inhaber von „Daueraufenthalt – EU“ (Abs 1 Z 2 lit a). -/
  | daueraufenthalt
  /-- „Rot-Weiß-Rot – Karte plus“ außer gemäß § 41a Abs 1, 4, 7a, 7b (Abs 1 Z 2 lit b). -/
  | rwrPlusSonstige
  /-- Flüchtling (Abs 1 Z 2 lit c). -/
  | fluechtling
  /-- Unionsrechtlich aufenthaltsberechtigter Drittstaatsangehöriger mit Aufenthalts- oder
      Daueraufenthaltskarte (Abs 1 Z 2 lit d). -/
  | unionsrechtlichAufenthaltsberechtigt
  /-- Aufenthaltstitel „Artikel 50 EUV“ (Abs 1 Z 2 lit e). -/
  | artikel50
  /-- Inhaber einer „Blauen Karte EU“ (Abs 3: „kann“). -/
  | blaueKarteEU
  /-- Anderer Zusammenführender: nicht von § 46 Abs 1 oder 3 erfasst. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Zugang des Familienangehörigen zur „Rot-Weiß-Rot – Karte plus“ nach § 46. -/
inductive Zugang where
  /-- Abs 1 Z 1 und 1a: ohne Quotenplatz („ist zu erteilen“). -/
  | ohneQuote
  /-- Abs 1 Z 2: nur wenn ein Quotenplatz vorhanden ist („ist zu erteilen“). -/
  | mitQuotenplatz
  /-- Abs 3: „kann“ ausgestellt werden (Blaue Karte EU), ohne Quote. -/
  | ermessenAbs3
  /-- § 46 Abs 1 und 3 geben keine Karte plus. -/
  | keinZugang
  deriving DecidableEq, Repr

/-- § 46 Abs 1 und 3: Zugang nach dem Titel des Zusammenführenden. -/
def zugang : Zusammenfuehrender → Zugang
  | .rwrKarte | .rwrPlusAbs1 | .rwrPlusAbs7a | .rwrPlusAbs4oder7b | .niederlassungsbewilligung43
  | .sonderfaelleFI | .forscher | .daueraufenthaltUrspruenglichZ1 => .ohneQuote
  | .daueraufenthalt | .rwrPlusSonstige | .fluechtling | .unionsrechtlichAufenthaltsberechtigt
  | .artikel50 => .mitQuotenplatz
  | .blaueKarteEU => .ermessenAbs3
  | .sonstiger => .keinZugang

/-- Ergebnis des Antrags eines Familienangehörigen auf die „Rot-Weiß-Rot – Karte plus“. -/
inductive FamErgebnis where
  /-- Die Voraussetzungen des 1. Teiles (§ 11) sind nicht erfüllt. -/
  | allgemeinNein
  /-- § 46 Abs 1 und 3 geben keine Karte plus. -/
  | keinZugang
  /-- Der Quotenplatz fehlt. -/
  | quotenplatzFehlt
  /-- Die Karte plus ist zu erteilen (Abs 1). -/
  | istZuErteilen
  /-- Die Karte plus kann erteilt werden (Abs 3, Ermessen). -/
  | kannErteilt
  deriving DecidableEq, Repr

/-- § 46 Abs 1 und 3: Prüfung. `teil1` ist das Ergebnis nach § 11; `istFamilienangehoeriger` ist
    Parameter (§ 2 Abs 1 Z 9 NAG). -/
def familiePruefen (z : Zusammenfuehrender) (istFamilienangehoeriger quotenplatz : Bool)
    (teil1 : Voraussetzungen.Ergebnis) : FamErgebnis :=
  if !istFamilienangehoeriger then .keinZugang
  else if !(teil1 == .erteilbar || teil1 == .erteilbarWegenArt8) then .allgemeinNein
  else match zugang z with
    | .ohneQuote => .istZuErteilen
    | .mitQuotenplatz => if quotenplatz then .istZuErteilen else .quotenplatzFehlt
    | .ermessenAbs3 => .kannErteilt
    | .keinZugang => .keinZugang

/-- Befund: Ein Quotenplatz schadet nie: Was ohne ihn zu erteilen ist, ist es auch mit ihm. -/
theorem quotenplatz_nie_schlechter (z : Zusammenfuehrender) (f : Bool) (t : Voraussetzungen.Ergebnis)
    (h : familiePruefen z f false t = .istZuErteilen) : familiePruefen z f true t = .istZuErteilen := by
  unfold familiePruefen at *
  cases f <;> simp at * <;> split at h <;> simp_all <;> split at h <;> simp_all

/-- Befund: Einen Quotenplatz braucht nur, wer von einem Zusammenführenden nach Abs 1 Z 2 kommt. -/
theorem quote_nur_wo_verlangt (z : Zusammenfuehrender) (t : Voraussetzungen.Ergebnis)
    (h : familiePruefen z true false t = .quotenplatzFehlt) : zugang z = .mitQuotenplatz := by
  unfold familiePruefen at h
  simp at h
  split at h <;> simp_all
  split at h <;> simp_all

/-- Beispiele für alle fünf Ausgänge von `familiePruefen`. -/
example :
    familiePruefen .rwrKarte true false .erteilbar = .istZuErteilen ∧
    familiePruefen .daueraufenthalt true false .erteilbar = .quotenplatzFehlt ∧
    familiePruefen .daueraufenthalt true true .erteilbar = .istZuErteilen ∧
    familiePruefen .blaueKarteEU true false .erteilbar = .kannErteilt ∧
    familiePruefen .sonstiger true true .erteilbar = .keinZugang ∧
    familiePruefen .rwrKarte true false .voraussetzungFehlt = .allgemeinNein ∧
    familiePruefen .rwrKarte false false .erteilbar = .keinZugang := by
  decide

/-- § 46 Abs 1a: Geltungsdauer der Karte plus für Familienangehörige. -/
inductive Geltung where
  /-- Richtet sich nach der Geltungsdauer des Titels des Zusammenführenden. -/
  | wieZusammenfuehrender
  /-- Zwei Jahre. -/
  | zweiJahre
  /-- Von Abs 1a nicht geregelt (Regeldauer nach § 20, nicht modelliert). -/
  | nichtGeregeltInAbs1a
  deriving DecidableEq, Repr

/-- § 46 Abs 1a. -/
def geltung : Zusammenfuehrender → Geltung
  | .rwrKarte => .wieZusammenfuehrender
  | .rwrPlusAbs1 | .rwrPlusAbs7a => .zweiJahre
  | _ => .nichtGeregeltInAbs1a

example : geltung .rwrKarte = .wieZusammenfuehrender ∧ geltung .rwrPlusAbs1 = .zweiJahre ∧
    geltung .forscher = .nichtGeregeltInAbs1a := by decide

end AustrianLawLean.NAG.DauerFamilie
