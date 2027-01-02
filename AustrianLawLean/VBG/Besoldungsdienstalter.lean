import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragsbedienstete des Bundes: Besoldungsdienstalter und Anrechnung von Vordienstzeiten (§ 26 VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 26 (`NOR40265662`). Personenkreis: Vertragsbedienstete des Bundes (nicht Beamte, nicht Landes- und Gemeindebedienstete).

Zitate:
* **§ 26 Abs 3 Satz 1 VBG:** „Über die in Abs. 2 angeführten Zeiten hinaus sind Zeiten der Ausübung einer nützlichen Berufstätigkeit oder eines nützlichen Verwaltungspraktikums bis zum Ausmaß von insgesamt höchstens zehn Jahren als Vordienstzeiten anrechenbar.“
* **§ 26 Abs 6 Satz 1 VBG:** „Teilt die oder der Vertragsbedienstete eine Vordienstzeit nicht innerhalb von drei Monaten nach dem Tag der in Abs. 5 genannten Belehrung mit, ist ein späterer Antrag auf Anrechnung dieser Vordienstzeit unzulässig.“
* **§ 26 Abs 6 Satz 2 VBG:** „Der Nachweis über eine Vordienstzeit ist spätestens bis zum Ablauf eines Jahres nach dem Tag der Belehrung zu erbringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: `ris.py judikatur "VBG §26" --gericht Justiz --text` (19 Treffer, die ersten zehn gelesen). VwGH und VfGH nicht abgefragt.
* **OGH RS0134861 (9 ObA 110/23a):** »Bei Verwendung als Vertragslehrperson sind die für das Besoldungsdienstalter anrechenbaren Vordienstzeiten nach § 26 Abs 2 Z 1a lit b VBG zu ermitteln. § 26 Abs 2 Z 1a lit c VBG sieht keine kumulative und zeitlich unbeschränkte Anrechnung von Lehrtätigkeiten, die nicht an einer öffentlichen Schule oder an einer Privatschule mit Öffentlichkeitsrecht ausgeübt wurden, als gleichwertige Tätigkeiten vor.«
* **OGH RS0133363 (9 ObA 30/20g u. a.):** »§ 26 Abs 5 und Abs 6 VBG 1948 ist so zu verstehen, dass mit „Dienstantritt“ der Beginn der Vereinbarung zwischen Arbeitnehmer und Arbeitgeber gemeint ist, für die nach ihrem Inhalt der Vorrückungsstichtag bzw das Besoldungsdienstalter erstmals von Relevanz ist.«
* **OGH RS0134316 (8 ObA 10/23p), zu § 26 Abs 6a:** »Für die Einhaltung der in § 26 Abs 6a VBG vorgesehenen Fristen reicht es aus, dass innerhalb von sechs Monaten nach dem Tag der Mitteilung über die Feststellung der anrechenbaren Vordienstzeiten eine Klage eingebracht wird, ohne dass eine zusätzliche außergerichtliche Geltendmachung beim Dienstgeber erforderlich wäre.«

## Spannungen

### § 26 Abs 6a VBG: Klage ohne vorherige Geltendmachung beim Dienstgeber
**Art:** Höchstgericht
**Wortlaut:** Eine Nichtanrechnung ist binnen sechs Monaten beim Dienstgeber schriftlich (Z 1) „und“ binnen sechs Monaten nach der Geltendmachung gerichtlich (Z 2) geltend zu machen.
**Rechtsprechung:** RS0134316: Eine Klage binnen sechs Monaten nach der Mitteilung genügt; die außergerichtliche Geltendmachung ist nicht zusätzlich nötig.
**Modell:** `fristGewahrtNachHinweis` folgt der Rechtsprechung (Klage binnen sechs Monaten genügt) und dem Wortlaut für den Weg über den Dienstgeber.

## Annahmen

Zeiten in ganzen Monaten. Die Fristen von drei und sechs Monaten und einem Jahr sind Handlungsfristen mit der zivilrechtlichen Verschiebung
(`Grundlagen.Fristende.Regel.zivilrecht`, Samstag, Sonntag, Feiertag).

## Nicht modelliert

* Welcher Arbeitsplatz der ersten sechs Monate der Vergleichsarbeitsplatz ist (Abs 2 Z 1a Schlussteil, Abs 3 Schlussteil): der Aufrufer prüft daran.
* Das Übergangsrecht zu Abs 3, 5 und 6 aus den Dienstrechts-Novellen 2020 und 2024 (§ 100): gerechnet wird nur die geltende Fassung. Die Antragsfrist
  bis 31. Dezember 2026 zu Abs 7 Satz 1 für bereits Bedienstete ist abgelaufen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 VBG (Besoldungsdienstalter, Vordienstzeiten, Fristen), OGH RS0134861, RS0133363, RS0134316 | `vbg_nuetzlich_hoechstens_zehn_jahre`

namespace AustrianLawLean.VBG.Besoldungsdienstalter

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 26 Abs 1 VBG: Besoldungsdienstalter in Monaten: die vorrückungswirksamen Zeiten im Dienstverhältnis und die anrechenbaren Vordienstzeiten, soweit ihre
    Summe den Vorbildungsausgleich übersteigt.
    @key p26/abs1 -/
def besoldungsdienstalter (dienstzeiten vordienstzeiten vorbildungsausgleich : Nat) : Nat :=
  dienstzeiten + vordienstzeiten - vorbildungsausgleich

example : besoldungsdienstalter 24 36 12 = 48 ∧ besoldungsdienstalter 6 0 24 = 0 ∧ besoldungsdienstalter 0 30 7 = 23 := by decide

/-! ## Welche Zeiten (Abs 2) -/

/-- Die Zeiten, die jedenfalls anzurechnen sind (Abs 2 Z 1, 2 bis 4). -/
inductive Zeitart where
  /-- Z 1: Dienstverhältnis zu einer Gebietskörperschaft oder einem Gemeindeverband im EWR, in der Türkei oder der Schweiz. -/
  | gebietskoerperschaft
  /-- Z 2: Dienstverhältnis zu einer EU-Einrichtung oder zwischenstaatlichen Einrichtung, der Österreich angehört. -/
  | unionOderZwischenstaatlich
  /-- Z 3: Anspruch auf eine Beschädigten- oder Versehrtenrente nach dem Heeresversorgungs- oder Heeresentschädigungsgesetz (Minderung ab 90 %). -/
  | heeresRente (minderungProzent : Nat)
  /-- Z 4 lit a: Präsenz-, Ausbildungs- oder Zivildienst, Ersatz nach § 12c Abs 2 ZDG oder Entwicklungshilfe. -/
  | wehrZivilOderEntwicklung
  /-- Z 4 lit b: vergleichbarer Militär- oder Zivilpflichtdienst in EWR, Türkei oder Schweiz. -/
  | vergleichbarAusland
  | andere
  deriving DecidableEq, Repr

/-- § 26 Abs 2 Z 1, 2, 3 und 4 VBG: Ist die Zeit für sich (ohne Gleichwertigkeit oder Nützlichkeit) anzurechnen?
    @key p26/abs2/satz1 @key p26/abs2/z1 @key p26/abs2/z2 @key p26/abs2/z3 @key p26/abs2/z4 @key p26/abs2/lita @key p26/abs2/litb -/
def anzurechnen : Zeitart → Bool
  | .gebietskoerperschaft | .unionOderZwischenstaatlich | .wehrZivilOderEntwicklung | .vergleichbarAusland => true
  | .heeresRente p => decide (90 ≤ p)
  | .andere => false

example : anzurechnen .gebietskoerperschaft = true ∧ anzurechnen .unionOderZwischenstaatlich = true ∧ anzurechnen (.heeresRente 90) = true ∧
    anzurechnen (.heeresRente 89) = false ∧ anzurechnen .wehrZivilOderEntwicklung = true ∧ anzurechnen .vergleichbarAusland = true ∧
    anzurechnen .andere = false := by decide

/-- Die Merkmale einer Vortätigkeit für die Gleichwertigkeit. -/
structure Vortaetigkeit where
  /-- Der neue Arbeitsplatz verlangt außerhalb des öffentlichen Dienstes eine im Inland geschützte Berufsbezeichnung. -/
  geschuetzteBezeichnung : Bool
  /-- Die Tätigkeit wurde rechtmäßig unter dieser Bezeichnung ausgeübt oder wäre es worden. -/
  unterBezeichnung : Bool
  /-- Verwendung als Vertragslehrperson. -/
  vertragslehrperson : Bool
  /-- Lehrkraft an einer öffentlichen Schule oder Privatschule mit Öffentlichkeitsrecht. -/
  lehrkraftOeffentlichOderMitOeffentlichkeitsrecht : Bool
  /-- Lehrtätigkeit an einer anderen Schule. -/
  andereLehrtaetigkeit : Bool
  /-- Anteil der früheren Aufgaben an den neuen in Prozent. -/
  aufgabenProzent : Nat
  /-- Für die entsprechenden Aufgaben ist eine Ausbildung gleicher fachlicher Ebene erforderlich. -/
  gleicheAusbildungsebene : Bool

/-- § 26 Abs 2 Z 1a VBG: Ist die Berufstätigkeit oder das Verwaltungspraktikum gleichwertig? Lit a, b oder c; Lehrtätigkeit an anderen Schulen zählt für
    Vertragslehrpersonen nicht nach lit c (OGH RS0134861).
    @key p26/abs2/z1a/satz1 @key p26/abs2/z1a/lita @key p26/abs2/z1a/litb @key p26/abs2/z1a/litc/satz1 @key p26/abs2/z1a/litc/litaa @key p26/abs2/z1a/litc/litbb -/
def gleichwertig (v : Vortaetigkeit) : Bool :=
  (v.geschuetzteBezeichnung && v.unterBezeichnung) ||
  (v.vertragslehrperson && v.lehrkraftOeffentlichOderMitOeffentlichkeitsrecht) ||
  (decide (75 ≤ v.aufgabenProzent) && v.gleicheAusbildungsebene && !(v.vertragslehrperson && v.andereLehrtaetigkeit))

def musterVortaetigkeit : Vortaetigkeit :=
  { geschuetzteBezeichnung := false, unterBezeichnung := false, vertragslehrperson := false, lehrkraftOeffentlichOderMitOeffentlichkeitsrecht := false,
    andereLehrtaetigkeit := false, aufgabenProzent := 75, gleicheAusbildungsebene := true }

example : gleichwertig musterVortaetigkeit = true ∧ gleichwertig { musterVortaetigkeit with aufgabenProzent := 74 } = false ∧
    gleichwertig { musterVortaetigkeit with gleicheAusbildungsebene := false } = false ∧
    gleichwertig { musterVortaetigkeit with aufgabenProzent := 0, geschuetzteBezeichnung := true, unterBezeichnung := true } = true ∧
    gleichwertig { musterVortaetigkeit with aufgabenProzent := 0, geschuetzteBezeichnung := true } = false ∧
    gleichwertig { musterVortaetigkeit with aufgabenProzent := 0, unterBezeichnung := true } = false ∧
    gleichwertig { musterVortaetigkeit with aufgabenProzent := 0, vertragslehrperson := true, lehrkraftOeffentlichOderMitOeffentlichkeitsrecht := true } = true ∧
    gleichwertig { musterVortaetigkeit with aufgabenProzent := 0, lehrkraftOeffentlichOderMitOeffentlichkeitsrecht := true } = false ∧
    gleichwertig { musterVortaetigkeit with vertragslehrperson := true, andereLehrtaetigkeit := true } = false ∧
    gleichwertig { musterVortaetigkeit with andereLehrtaetigkeit := true } = true := by decide

/-- § 26 Abs 3 Satz 2 VBG: Nützlich, wenn die Einarbeitung überwiegend unterbleiben kann oder ein erheblich höherer Arbeitserfolg zu erwarten ist.
    @key p26/abs3/satz2 @key p26/abs3/z1 @key p26/abs3/z2 -/
def nuetzlich (einarbeitungUnterbleibt erheblichHoehererErfolg : Wertung) : Wertung := einarbeitungUnterbleibt.oder erheblichHoehererErfolg

example : nuetzlich .ja .nein = .ja ∧ nuetzlich .nein .ja = .ja ∧ nuetzlich .nein .nein = .nein ∧ nuetzlich .offen .nein = .offen := by decide

/-- § 26 Abs 3 Satz 1 VBG: die zusätzlich anrechenbaren nützlichen Monate: insgesamt höchstens zehn Jahre.
    @key p26/abs3/satz1 -/
def nuetzlicheMonate (bereits neu : Nat) : Nat := min neu (120 - bereits)

example : nuetzlicheMonate 0 130 = 120 ∧ nuetzlicheMonate 100 30 = 20 ∧ nuetzlicheMonate 120 12 = 0 ∧ nuetzlicheMonate 30 12 = 12 := by decide

/-- Befund: Mehr als zehn Jahre nützliche Zeiten werden nicht angerechnet. -/
theorem vbg_nuetzlich_hoechstens_zehn_jahre (b n : Nat) (h : b ≤ 120) : b + nuetzlicheMonate b n ≤ 120 := by
  unfold nuetzlicheMonate
  omega

/-! ## Ausschlüsse (Abs 4) -/

/-- Eine Zeit, deren Anrechnung Abs 4 ausschließen kann. -/
structure Ausschlusspruefung where
  /-- Die Zeit ist nach Abs 2 Z 1 oder 2 zu berücksichtigen. -/
  z1oder2 : Bool
  /-- Aus dieser Beschäftigung wird ein Ruhegenuss bezogen. -/
  ruhegenuss : Bool
  /-- Der Ruhegenuss ruht wegen des Vertragsdienstverhältnisses zur Gänze oder würde ruhen. -/
  ruhtGanz : Bool
  /-- Nach den damals geltenden Vorschriften für die Vorrückung nicht wirksam. -/
  nichtVorrueckungswirksam : Bool
  /-- Nur deshalb nicht voll wirksam, weil unter der halben Vollbeschäftigung. -/
  nurWegenUnterHaelfte : Bool
  /-- Im Zustand der Ämterunfähigkeit zurückgelegt. -/
  aemterunfaehig : Bool

/-- § 26 Abs 4 VBG: Ist die Zeit von der Anrechnung ausgeschlossen?
    @key p26/abs4/satz1 @key p26/abs4/z1 @key p26/abs4/z2 @key p26/abs4/z3 @key p26/abs4/s1/satz1 @key p26/abs4/s1/satz2 -/
def ausgeschlossen (z : Ausschlusspruefung) : Bool :=
  (z.z1oder2 && z.ruhegenuss && !z.ruhtGanz) || (z.z1oder2 && z.nichtVorrueckungswirksam && !z.nurWegenUnterHaelfte) || z.aemterunfaehig

def musterAusschluss : Ausschlusspruefung :=
  { z1oder2 := true, ruhegenuss := false, ruhtGanz := false, nichtVorrueckungswirksam := false, nurWegenUnterHaelfte := false, aemterunfaehig := false }

example : ausgeschlossen musterAusschluss = false ∧ ausgeschlossen { musterAusschluss with ruhegenuss := true } = true ∧
    ausgeschlossen { musterAusschluss with ruhegenuss := true, ruhtGanz := true } = false ∧
    ausgeschlossen { musterAusschluss with ruhegenuss := true, z1oder2 := false } = false ∧
    ausgeschlossen { musterAusschluss with nichtVorrueckungswirksam := true } = true ∧
    ausgeschlossen { musterAusschluss with nichtVorrueckungswirksam := true, nurWegenUnterHaelfte := true } = false ∧
    ausgeschlossen { musterAusschluss with nichtVorrueckungswirksam := true, z1oder2 := false } = false ∧
    ausgeschlossen { musterAusschluss with aemterunfaehig := true, z1oder2 := false } = true := by decide

/-! ## Fristen (Abs 6 und 6a) -/

/-- Das zivilrechtliche Fristende am rechnerischen Tag `d`, verglichen mit dem Tag der Handlung. -/
def rechtzeitig (d tag : Datum) : Wertung := (Regel.zivilrecht.ende argKalender (toTag d)).rechtzeitig (toTag tag)

/-- § 26 Abs 5 und 6 VBG: Ist die Vordienstzeit nach Mitteilung und Nachweis anrechenbar? Mitteilung binnen drei Monaten, Nachweis binnen einem Jahr nach der
    Belehrung; ohne Belehrung läuft keine Frist, dann keine Antwort.
    @key p26/abs6/satz1 @key p26/abs6/satz2 @key p26/abs6/satz3 -/
def vordienstzeitAnrechenbar (belehrung : Option Datum) (mitteilung nachweis : Datum) : Wertung :=
  match belehrung with
  | none => .offen
  | some b => (rechtzeitig (plusMonate b 3) mitteilung).und (rechtzeitig (plusJahre b 1) nachweis)

example : vordienstzeitAnrechenbar (some ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧
    vordienstzeitAnrechenbar (some ⟨2027, 3, 1⟩) ⟨2027, 6, 2⟩ ⟨2028, 3, 1⟩ = .nein ∧
    vordienstzeitAnrechenbar (some ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ ⟨2028, 3, 2⟩ = .nein ∧
    vordienstzeitAnrechenbar (some ⟨2027, 2, 28⟩) ⟨2027, 5, 28⟩ ⟨2027, 6, 1⟩ = .ja ∧
    vordienstzeitAnrechenbar none ⟨2027, 6, 1⟩ ⟨2028, 3, 1⟩ = .offen := by decide +kernel

/-- § 26 Abs 6a Satz 1, 2 und Z 1, 2 VBG: Ist die Frist gegen eine unrichtige Nichtanrechnung gewahrt? Erst nach schriftlicher Mitteilung mit Hinweis
    (`hinweis`); sechs Monate ab der Mitteilung schriftlich beim Dienstgeber und sechs Monate ab dieser Geltendmachung gerichtlich, oder
    unmittelbar Klage binnen sechs Monaten (OGH RS0134316). `klage` ist der Tag der Klage.
    @key p26/abs6a/satz1 @key p26/abs6a/satz2 @key p26/abs6a/z1 @key p26/abs6a/z2 @key p26/abs6a/s1/satz1 -/
def fristGewahrtNachHinweis (hinweis : Bool) (mitteilung : Datum) (schriftlich : Option Datum) (klage : Datum) : Wertung :=
  if !hinweis then .offen
  else
    let direkt := rechtzeitig (plusMonate mitteilung 6) klage
    match schriftlich with
    | none => direkt
    | some s => direkt.oder ((rechtzeitig (plusMonate mitteilung 6) s).und (rechtzeitig (plusMonate s 6) klage))

example : fristGewahrtNachHinweis true ⟨2027, 3, 1⟩ none ⟨2027, 9, 1⟩ = .ja ∧ fristGewahrtNachHinweis true ⟨2027, 3, 1⟩ none ⟨2027, 9, 2⟩ = .nein ∧
    fristGewahrtNachHinweis true ⟨2027, 3, 1⟩ (some ⟨2027, 9, 1⟩) ⟨2028, 3, 1⟩ = .ja ∧
    fristGewahrtNachHinweis true ⟨2027, 3, 1⟩ (some ⟨2027, 9, 2⟩) ⟨2028, 3, 1⟩ = .nein ∧
    fristGewahrtNachHinweis true ⟨2027, 3, 1⟩ (some ⟨2027, 9, 1⟩) ⟨2028, 3, 3⟩ = .nein ∧
    fristGewahrtNachHinweis false ⟨2027, 3, 1⟩ none ⟨2027, 4, 1⟩ = .offen := by decide +kernel

/-- § 26 Abs 6a Schlussteil Satz 2 und 3 VBG: Darf der Dienstgeber eine unrichtige Anrechnung berichtigen? Bis zum Ablauf der Frist nach Z 1 mit neuer Mitteilung
    und Hinweis; offenkundige Schreib- und Rechenfehler immer.
    @key p26/abs6a/s1/satz2 @key p26/abs6a/s1/satz3 -/
def berichtigungDurchDienstgeber (schreibfehler : Bool) (mitteilung tag : Datum) (neueMitteilungMitHinweis : Bool) : Wertung :=
  if schreibfehler then .ja
  else (rechtzeitig (plusMonate mitteilung 6) tag).und (Wertung.ofBool neueMitteilungMitHinweis)

example : berichtigungDurchDienstgeber false ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ true = .ja ∧ berichtigungDurchDienstgeber false ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ true = .nein ∧
    berichtigungDurchDienstgeber false ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ false = .nein ∧ berichtigungDurchDienstgeber true ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ false = .ja := by
  decide +kernel

/-! ## Vorangegangene Bundes- und Landesdienste, Doppelanrechnung (Abs 7, 8) -/

/-- § 26 Abs 7 Satz 1 VBG: Jedenfalls anzurechnen nach Abs 2 Z 1a oder Abs 3, was im unmittelbar vorangegangenen Bundes- oder Landesdienstverhältnis so
    angerechnet wurde.
    @key p26/abs7/satz1 -/
def uebernahmeAusVorDienst (unmittelbarVorangegangen dortAngerechnet : Bool) : Wertung :=
  if unmittelbarVorangegangen && dortAngerechnet then .ja else .offen

/-- § 26 Abs 7 Satz 2 VBG: Wurde im unmittelbar vorangegangenen Bundesdienstverhältnis das Besoldungsdienstalter wegen Überleitung nach § 94a pauschal bemessen,
    unterbleibt die Ermittlung; Einstufung nach dem bisherigen Wert.
    @key p26/abs7/satz2 -/
def pauschalUebernommen (bund pauschal94a : Bool) (bisher : Nat) : Option Nat := if bund && pauschal94a then some bisher else none

example : uebernahmeAusVorDienst true true = .ja ∧ uebernahmeAusVorDienst true false = .offen ∧ uebernahmeAusVorDienst false true = .offen ∧
    pauschalUebernommen true true 60 = some 60 ∧ pauschalUebernommen false true 60 = none ∧ pauschalUebernommen true false 60 = none := by decide

/-- § 26 Abs 8 VBG: Ein Zeitraum zählt nur einmal: Monate der Vereinigung der Zeiträume (je von inklusive bis exklusive).
    @key p26/abs8 -/
def monateOhneDoppel (zeiten : List (Nat × Nat)) : Nat :=
  ((zeiten.flatMap fun z => (List.range (z.2 - z.1)).map (z.1 + ·)).eraseDups).length

example : monateOhneDoppel [(0, 12), (6, 18)] = 18 ∧ monateOhneDoppel [(0, 12), (12, 24)] = 24 ∧ monateOhneDoppel [(5, 5)] = 0 ∧
    monateOhneDoppel [(3, 9), (3, 9)] = 6 := by decide +kernel

/-! ## Nicht gerechnet

@nicht-modelliert p26/abs2/z1a/s1: Vergleichsarbeitsplatz der ersten sechs Monate; der Aufrufer prüft die Aufgaben daran (`Vortaetigkeit.aufgabenProzent`)
@nicht-modelliert p26/abs3/s1: Vergleichsarbeitsplatz der ersten sechs Monate für die Nützlichkeit; der Aufrufer prüft daran
@nicht-modelliert p26/abs5/satz1: Belehrungspflicht der Personalstelle; wirkt über die Eingabe `belehrung`
@nicht-modelliert p26/abs5/satz2: Mitteilungspflicht; ihre Folge ist in `vordienstzeitAnrechenbar`
@nicht-modelliert p26/abs5/satz3: Feststellung der Dauer durch die Personalstelle; das Ergebnis rechnet `besoldungsdienstalter`
-/

end AustrianLawLean.VBG.Besoldungsdienstalter
