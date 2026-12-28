import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

import AustrianLawLean.Grundlagen.Fristende

/-!
# Kraftfahrlinien: Zulassung zum Beruf, Zuverlässigkeit, Verkehrsleiter, Befreiung (§§ 8, 9, 10a, 12 KflG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Kraftfahrliniengesetz (KflG), Gesetzesnummer 20000098: § 8 (`NOR40147464`, ab 14. Februar 2013), § 9 (`NOR40147465`, ab 14. Februar 2013), § 10a (`NOR40147485`, ab 14. Februar 2013),
§ 12 (`NOR40000909`, ab 1. Jänner 2000).

Zitate:
* **§ 8 Abs 1 bis 3 KflG:** „der Zuverlässigkeit,“ „der finanziellen Leistungsfähigkeit,“ „der fachlichen Eignung und“ „der tatsächlichen und dauerhaften Niederlassung im Inland,“ „müssen während der gesamten Dauer der
  Berechtigung vorliegen und sind von der Aufsichtsbehörde zumindest alle fünf Jahre zu überprüfen“ „trotz angemessener Fristsetzungen für die Behebung dieses vorschriftswidrigen Zustandes nicht mehr erfüllt, so hat sie die
  gemäß Abs. 1 erteilte Genehmigung zu entziehen und die Berechtigung zum Betrieb einer Kraftfahrlinie zu widerrufen (§ 25).“
* **§ 9 Abs 2 KflG:** „er von einem Gericht zu einer drei Monate übersteigenden Freiheitsstrafe oder zu einer Geldstrafe von mehr als 180 Tagessätzen verurteilt wurde, solange die Verurteilung weder getilgt ist noch der
  Beschränkung der Auskunft aus dem Strafregister unterliegt“ „ihm auf Grund der geltenden Vorschriften die Berechtigung für den Beruf des Personenkraftverkehrsunternehmers rechtskräftig entzogen wurde;“
  „rechtskräftig bestraft wurde.“
* **§ 10a Abs 1 und 3 KflG:** „wenn er als natürliche Person die Voraussetzungen der fachlichen Eignung nicht erfüllt, oder wenn er keine natürliche Person ist. Dieser hat die Voraussetzungen der Zuverlässigkeit und der
  fachlichen Eignung zu erfüllen, den Kraftfahrlinienbetrieb ständig und tatsächlich zu leiten und bedarf der Genehmigung durch die Aufsichtsbehörde.“ „Bestellt ein Unternehmen mehr als einen Verkehrsleiter, so ist der
  Zuständigkeitsbereich für jeden Verkehrsleiter gesondert festzulegen.“
* **§ 12 KflG:** „Die Aufsichtsbehörde kann von den Erfordernissen des § 7 Abs. 1 Z 2 erster Satz aus Gründen des öffentlichen Interesses befreien. Staatsangehörige einer Nichtvertragspartei des Europäischen
  Wirtschaftsraumes sind gegen Nachweis der formellen Reziprozität seitens der zuständigen Behörden ihres Heimatstaates in bezug auf die Einrichtung und den Betrieb eines Kraftfahrlinienunternehmens Inländern
  gleichgestellt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit dem Namensende `Am` und jene mit Datum geben vor dem Beginn der modellierten Fassung `none`; frühere Fassungen sind nicht modelliert. Die Funktionen ohne Datum bilden den Wortlaut der am 28. Dezember 2026
geltenden Fassung ab. Die Übergangsbestimmungen (§§ 52 und 53: alte Konzessionen und Anträge) sind nicht modelliert.

## Rechtsprechung

* VwGH 17. 12. 2008, 2006/03/0014 (RS JWR_2006030014_20081217X04, ECLI:AT:VWGH:2008:2006030014.X04): »Die in § 9 Abs 2 KflG 1999 demonstrativ angeführten "Ausschlussgründe" stellen Umstände dar, bei deren Vorliegen die erforderliche Zuverlässigkeit nicht mehr gegeben wäre.« Bei der erstmaligen Konzession ist eine
  Prognoseentscheidung nach § 9 Abs 1 zu treffen. Dazu `abs2_stellt_nie_fest`: Aus dem Fehlen eines Grundes folgt die Zuverlässigkeit nicht.
* Für §§ 8, 10a und 12 fand die Normsuche (`KflG 1999 §8`, `§10a`; VwGH, 28. 12. 2026) keinen Rechtssatz.

## Annahmen (Lesart)

* **„insbesondere“ (§ 9 Abs 2):** Die Aufzählung ist nicht abschließend. Liegt keiner der Fälle vor, folgt daraus nicht, dass die Person zuverlässig ist: Das Ergebnis ist `offen` (§ 9 Abs 1).
* **Drei Monate (§ 9 Abs 2 Z 1):** Die Freiheitsstrafe übersteigt drei Monate, wenn sie mehr als drei Monate, auch um einen Tag, beträgt.
* **Alle fünf Jahre (§ 8 Abs 2):** gerechnet von der letzten Überprüfung bis zum fünften Jahrestag ohne Verschiebung (es geht um eine Pflicht der Behörde).

## Befunde

* **Genau drei Monate Freiheitsstrafe und genau 180 Tagessätze schaden nicht nach Z 1 (`zuverlaessigkeit_strafe_grenzen`).**
* **Ein Verkehrsleiter ist für jedes Unternehmen nötig, das keine natürliche Person ist (`verkehrsleiter_juristische_person`).**

## Nicht modelliert

* § 10a Abs 2.
* § 8a (Gemeinschaftslizenz: Muster und Seriennummern), § 10 (Prüfung zur fachlichen Eignung), § 11 (finanzielle Leistungsfähigkeit nach Art 7 VO (EG) Nr. 1071/2009; hier Eingabe), § 9 Abs 3 (Meldestellen).
* Die Berufszulassung nach der VO (EG) Nr. 1071/2009 selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9, 10a und 12 KflG (Zulassung zum Beruf des Personenkraftverkehrsunternehmers, Zuverlässigkeit, Verkehrsleiter, Befreiung von Staatsbürgerschaft und Inlandssitz) | `zuverlaessigkeit_strafe_grenzen`, `verkehrsleiter_juristische_person`, `zulassung_braucht_alle_vier`

namespace AustrianLawLean.KflG.Berufszugang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- § 8 in der Fassung BGBl. I Nr. 32/2013 gilt ab dem 14. Februar 2013. -/
def fassungAb : Datum := ⟨2013, 2, 14⟩

/-! ## Zulassung zum Beruf (§ 8) -/

/-- Die vier Voraussetzungen des § 8 Abs 1. -/
structure Voraussetzungen where
  zuverlaessigkeit : Wertung
  finanzielleLeistungsfaehigkeit : Wertung
  fachlicheEignung : Wertung
  niederlassungImInland : Wertung

/-- § 8 Abs 1 KflG: Liegen die Voraussetzungen vor? -/
def liegenVor (stichtag : Datum) (v : Voraussetzungen) : Option Wertung :=
  if !(Datum.le fassungAb stichtag) then none
  else some (Wertung.und v.zuverlaessigkeit (Wertung.und v.finanzielleLeistungsfaehigkeit (Wertung.und v.fachlicheEignung v.niederlassungImInland)))

/-- § 8 Abs 3 KflG: Muss die Behörde die Genehmigung entziehen und die Berechtigung widerrufen? `fristenFruchtlosAbgelaufen`: Angemessene Fristen zur Behebung wurden gesetzt, sind abgelaufen, und der Zustand besteht weiter. -/
def zuEntziehen (stichtag : Datum) (v : Voraussetzungen) (fristenFruchtlosAbgelaufen : Bool) : Option Wertung :=
  (liegenVor stichtag v).map fun w => Wertung.und w.nicht (Wertung.ofBool fristenFruchtlosAbgelaufen)

/-- § 8 Abs 2 KflG: Ist am Tag `tag` die nächste Überprüfung schon überfällig? Eine Überprüfung im Rahmen der Gemeinschaftslizenz zählt. Endet
    die Fünfjahresfrist an einem freien Tag, ist die Verschiebung offen. -/
def ueberpruefungUeberfaellig (letzteUeberpruefung tag : Datum) : Option Wertung :=
  if !(Datum.le fassungAb tag) || Datum.lt letzteUeberpruefung ⟨2000, 1, 1⟩ then none
  else
    let t := Datum.toTag (letzteUeberpruefung.plusJahre 5)
    some ((Ende.aus t (Regel.zivilrecht.ende argKalender t).spaet).rechtzeitig (Datum.toTag tag)).nicht

/-- Ohne eine der vier Voraussetzungen gibt es kein „ja“. -/
theorem zulassung_braucht_alle_vier (t : Datum) (v : Voraussetzungen) (h : liegenVor t v = some .ja) :
    v.zuverlaessigkeit = .ja ∧ v.finanzielleLeistungsfaehigkeit = .ja ∧ v.fachlicheEignung = .ja ∧ v.niederlassungImInland = .ja := by
  unfold liegenVor at h
  split at h
  · contradiction
  · injection h with h
    obtain ⟨a, b, c, d⟩ := v
    cases a <;> cases b <;> cases c <;> cases d <;> first | exact ⟨rfl, rfl, rfl, rfl⟩ | (revert h; decide)

/-- Muster: alle Voraussetzungen liegen vor. -/
def musterVoraussetzungen : Voraussetzungen := ⟨.ja, .ja, .ja, .ja⟩

example : liegenVor ⟨2026, 3, 1⟩ musterVoraussetzungen = some .ja ∧ liegenVor ⟨2026, 3, 1⟩ { musterVoraussetzungen with fachlicheEignung := .offen } = some .offen ∧
    liegenVor ⟨2013, 2, 13⟩ musterVoraussetzungen = none := by decide
example : zuEntziehen ⟨2026, 3, 1⟩ { musterVoraussetzungen with finanzielleLeistungsfaehigkeit := .nein } true = some .ja ∧
    zuEntziehen ⟨2026, 3, 1⟩ { musterVoraussetzungen with finanzielleLeistungsfaehigkeit := .nein } false = some .nein ∧
    zuEntziehen ⟨2026, 3, 1⟩ musterVoraussetzungen true = some .nein := by decide
example : ueberpruefungUeberfaellig ⟨2021, 3, 10⟩ ⟨2026, 3, 10⟩ = some .nein ∧ ueberpruefungUeberfaellig ⟨2021, 3, 10⟩ ⟨2026, 3, 11⟩ = some .ja ∧
    ueberpruefungUeberfaellig ⟨2021, 3, 14⟩ ⟨2026, 3, 16⟩ = some .offen := by decide +kernel

/-! ## Zuverlässigkeit (§ 9 Abs 2) -/

/-- Die Tatsachen, die § 9 Abs 2 nennt. -/
structure Vorgeschichte where
  freiheitsstrafeMonate : Nat
  /-- Tage über die vollen Monate hinaus, höchstens 30. -/
  freiheitsstrafeRestTage : Nat
  tagessaetze : Nat
  getilgt : Bool
  auskunftBeschraenkt : Bool
  berechtigungRechtskraeftigEntzogen : Bool
  /-- Z 3: wegen schwerwiegender Verstöße rechtskräftig bestraft. -/
  schwerwiegendBestraft : Wertung

/-- § 9 Abs 2 Z 1: eine noch zählende Verurteilung über drei Monate oder über 180 Tagessätze. -/
def strafeZaehlt (v : Vorgeschichte) : Bool :=
  (decide (3 < v.freiheitsstrafeMonate) || (decide (v.freiheitsstrafeMonate = 3) && decide (0 < v.freiheitsstrafeRestTage)) || decide (180 < v.tagessaetze))
    && !v.getilgt && !v.auskunftBeschraenkt

/-- § 9 Abs 2 KflG: Ist die Person zuverlässig? `nein`, wenn ein Fall des Abs 2 vorliegt; sonst `offen` (Abs 1 und „insbesondere“). -/
def zuverlaessig (v : Vorgeschichte) : Wertung :=
  if strafeZaehlt v || v.berechtigungRechtskraeftigEntzogen then .nein
  else match v.schwerwiegendBestraft with
    | .ja => .nein
    | _ => .offen

/-- § 9 Abs 2 kann nur verneinen: Die Zuverlässigkeit stellt er nie fest. -/
theorem abs2_stellt_nie_fest (v : Vorgeschichte) : zuverlaessig v ≠ .ja := by
  unfold zuverlaessig
  split
  · decide
  · split <;> decide

/-- Muster: unbescholten. -/
def musterUnbescholten : Vorgeschichte := ⟨0, 0, 0, false, false, false, .nein⟩

/-- Die Grenzen: genau drei Monate und genau 180 Tagessätze zählen nicht, ein Tag oder Tagessatz mehr schon; getilgt oder auskunftsbeschränkt zählt nicht. -/
theorem zuverlaessigkeit_strafe_grenzen :
    strafeZaehlt { musterUnbescholten with freiheitsstrafeMonate := 3 } = false ∧ strafeZaehlt { musterUnbescholten with freiheitsstrafeMonate := 3, freiheitsstrafeRestTage := 1 } = true ∧
    strafeZaehlt { musterUnbescholten with tagessaetze := 180 } = false ∧ strafeZaehlt { musterUnbescholten with tagessaetze := 181 } = true ∧
    strafeZaehlt { musterUnbescholten with tagessaetze := 200, getilgt := true } = false ∧ strafeZaehlt { musterUnbescholten with tagessaetze := 200, auskunftBeschraenkt := true } = false := by decide

example : zuverlaessig musterUnbescholten = .offen ∧ zuverlaessig { musterUnbescholten with berechtigungRechtskraeftigEntzogen := true } = .nein ∧
    zuverlaessig { musterUnbescholten with schwerwiegendBestraft := .ja } = .nein ∧ zuverlaessig { musterUnbescholten with tagessaetze := 181 } = .nein := by decide

/-! ## Verkehrsleiter (§ 10a) -/

/-- § 10a Abs 1 Satz 1 KflG: Muss ein Verkehrsleiter benannt werden? -/
def verkehrsleiterNoetig (natuerlichePerson selbstFachlichGeeignet : Bool) : Bool :=
  !natuerlichePerson || !selbstFachlichGeeignet

/-- § 10a Abs 1 Satz 2 KflG: Erfüllt die benannte Person die dort genannten Anforderungen? Die Genehmigung der Behörde ist damit nicht erteilt. -/
def verkehrsleiterAnforderungen (zuverlaessigkeit fachlicheEignung leitetStaendigUndTatsaechlich : Wertung) : Wertung :=
  Wertung.und zuverlaessigkeit (Wertung.und fachlicheEignung leitetStaendigUndTatsaechlich)

/-- § 10a Abs 3 KflG: Müssen die Zuständigkeitsbereiche gesondert festgelegt werden? -/
def bereicheGesondertFestzulegen (anzahl : Nat) : Bool := decide (1 < anzahl)

/-- Eine juristische Person braucht immer einen Verkehrsleiter. -/
theorem verkehrsleiter_juristische_person (e : Bool) : verkehrsleiterNoetig false e = true := by cases e <;> decide

example : verkehrsleiterNoetig true true = false ∧ verkehrsleiterNoetig true false = true := by decide
example : verkehrsleiterAnforderungen .ja .ja .ja = .ja ∧ verkehrsleiterAnforderungen .ja .nein .offen = .nein ∧ verkehrsleiterAnforderungen .ja .ja .offen = .offen := by decide
example : bereicheGesondertFestzulegen 1 = false ∧ bereicheGesondertFestzulegen 2 = true := by decide

/-! ## Befreiung und Gleichstellung (§ 12) -/

/-- Was § 12 Satz 1 der Behörde erlaubt. Einen Anspruch auf Befreiung gibt der Satz nicht. -/
inductive Befreiung where
  /-- Die Behörde kann befreien (Ermessen). -/
  | imErmessen
  /-- Ohne Gründe des öffentlichen Interesses keine Befreiung. -/
  | nichtZulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 12 Satz 1 KflG: Befreiung von den Erfordernissen des § 7 Abs 1 Z 2 erster Satz (österreichische Staatsbürgerschaft und Sitz im Inland). -/
def befreiung : Wertung → Befreiung
  | .ja => .imErmessen
  | .nein => .nichtZulaessig
  | .offen => .offen

/-- § 12 Satz 2 KflG: Ist eine Person, die nicht Staatsangehörige einer EWR-Vertragspartei ist, Inländern gleichgestellt? Nur gegen Nachweis der formellen Reziprozität; `none` für EWR-Staatsangehörige (nicht Gegenstand des Satzes). `false` heißt nur: nicht nach § 12. -/
def gleichgestellt (ewrStaatsangehoerig reziprozitaetNachgewiesen : Bool) : Option Bool :=
  if ewrStaatsangehoerig then none else some reziprozitaetNachgewiesen

example : befreiung .ja = .imErmessen ∧ befreiung .nein = .nichtZulaessig ∧ befreiung .offen = .offen := by decide
example : gleichgestellt false true = some true ∧ gleichgestellt false false = some false ∧ gleichgestellt true true = none := by decide

/-! ## Stichtag für §§ 9 und 10a

Beide Bestimmungen gelten in dieser Fassung seit 14. Februar 2013 (`fassungAb`). -/

/-- Ein Ergebnis gilt nur ab dem Beginn der modellierten Fassung; für frühere Tage `none`. -/
def seit {α : Type} (beginn stichtag : Datum) (ergebnis : α) : Option α :=
  if Datum.le beginn stichtag then some ergebnis else none

/-- § 9 Abs 2 KflG am Stichtag. `none` auch bei mehr als 30 Resttagen: Die Strafe ist dann in Monaten und Tagen anzugeben. -/
def zuverlaessigAm (stichtag : Datum) (v : Vorgeschichte) : Option Wertung :=
  if decide (30 < v.freiheitsstrafeRestTage) then none else seit fassungAb stichtag (zuverlaessig v)

/-- § 10a Abs 1 Satz 1 KflG am Stichtag. -/
def verkehrsleiterNoetigAm (stichtag : Datum) (natuerlichePerson selbstFachlichGeeignet : Bool) : Option Bool :=
  seit fassungAb stichtag (verkehrsleiterNoetig natuerlichePerson selbstFachlichGeeignet)

example : zuverlaessigAm ⟨2013, 2, 13⟩ musterUnbescholten = none ∧ zuverlaessigAm ⟨2013, 2, 14⟩ musterUnbescholten = some .offen := by decide
example : zuverlaessigAm ⟨2026, 3, 1⟩ { musterUnbescholten with freiheitsstrafeRestTage := 100 } = none := by decide
example : verkehrsleiterNoetigAm ⟨2013, 2, 13⟩ false true = none ∧ verkehrsleiterNoetigAm ⟨2013, 2, 14⟩ false true = some true := by decide

/- Anwendungen der allgemeinen Sätze. -/
example : musterVoraussetzungen.zuverlaessigkeit = .ja := (zulassung_braucht_alle_vier ⟨2026, 3, 1⟩ musterVoraussetzungen (by decide)).1
example : zuverlaessig musterUnbescholten ≠ .ja := abs2_stellt_nie_fest musterUnbescholten
example : verkehrsleiterNoetig false true = true := verkehrsleiter_juristische_person true

end AustrianLawLean.KflG.Berufszugang
