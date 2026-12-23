import AustrianLawLean.BAO.Fristen
import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.StPO.Rechtsschutzbeauftragter

/-!
# Rechtsschutzbeauftragter im Finanzstrafverfahren (§§ 74a, 74b FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 74a `NOR40273569`, § 74b `NOR40273570`.

* **§ 74a Abs 2:** Erforderlich sind „besondere Kenntnisse und Erfahrungen auf dem Gebiet der Grund- und Freiheitsrechte“ und „mindestens fünf Jahre in einem Beruf“, „in dem der Abschluss des Studiums der Rechtswissenschaften Berufsvoraussetzung ist“. Bedienstete der Finanzverwaltung, aktive Richter und Staatsanwälte, eingetragene Rechtsanwälte und vom Schöffenamt Ausgeschlossene „dürfen nicht bestellt werden“.
* **§ 74a Abs 3 und 4:** Die Bestellung „erlischt bei Verzicht, im Todesfall oder mit Wirksamkeit der Neu- oder Wiederbestellung“; bestellt wird „auf die Dauer von fünf Jahren“.
* **§ 74b Abs 1:** Gegen die Anordnung nach § 99 Abs 3a steht ihm Beschwerde zu; „dieses Recht erlischt mit dem Ablauf der Beschwerdefrist des Beschuldigten“.
* **§ 74b Abs 2:** Bei aufgeschobener Zustellung (§ 99 Abs 6) gilt: „Die Beschwerdefrist (§ 150 Abs. 2) beginnt mit dem Einlangen der Mitteilung zu laufen.“
* **§ 74b Abs 3:** „insofern kann ihm gegenüber eine gesetzliche Pflicht zur Geheimhaltung nicht geltend gemacht werden“.
* **§ 74b Abs 4:** Bericht „jährlich bis spätestens 31. März des Folgejahres“.

Früher: § 74a `NOR40173956` (seit 2016, zwei Stellvertreter), `NOR40271137` (September bis Dezember 2025); § 74b `NOR40173957`, `NOR40271138`.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 74a (VfGH 0). Das Bundesfinanzgericht ist nicht durchsucht.

## Befunde

* **Strafrechtliche Erfahrung ist nicht verlangt** (`ohne_strafrechtserfahrung`), anders als beim Rechtsschutzbeauftragten nach § 47a StPO.
* **Ein Ende nach fünf Jahren ist nicht eindeutig geregelt** (`rsb_im_amt_beispiele`): Abs 4 nennt fünf Jahre, Abs 3 zählt deren Ablauf nicht als Erlöschensgrund auf. Bis zur Neubestellung ist das Ergebnis `offen`.

## Nicht modelliert

* Die Anordnungen selbst (§ 99, Paket 7), Entschädigung, Befangenheit (§ 74a Abs 3 Satz 2: Gründe wie in `Befangenheit`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 74a, 74b FinStrG (Rechtsschutzbeauftragter: Bestellung, Dauer, Beschwerde), Vergleich mit § 47a StPO | `ohne_strafrechtserfahrung`, `rsb_im_amt_beispiele`, `beschwerde_bis_beispiele`

namespace AustrianLawLean.FinStrG.Rechtsschutzbeauftragter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (plusJahre)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Bestellung und Amtsdauer (§ 74a) -/

/-- Gründe, die nach § 74a Abs 2 Satz 2 die Bestellung ausschließen. -/
inductive Hindernis where
  /-- Beamter des Dienststandes oder Vertragsbediensteter des Bundesministeriums für Finanzen oder seiner nachgeordneten Dienststellen. -/
  | finanzverwaltung
  /-- Richter oder Staatsanwalt des Dienststandes. -/
  | richterOderStaatsanwalt
  /-- In die Liste eingetragener Rechtsanwalt. -/
  | eingetragenerRechtsanwalt
  /-- Vom Amt eines Geschworenen oder Schöffen ausgeschlossen oder nicht zu berufen (§§ 2, 3 GSchG 1990). -/
  | schoeffenamt
  deriving DecidableEq, Repr

/-- § 74a Abs 2 (seit 2016): Kann die Person bestellt werden? `kenntnisse`: besondere Kenntnisse und Erfahrungen auf dem Gebiet der Grund- und Freiheitsrechte; `jahre`: Jahre in einem Beruf, für den das Studium der Rechtswissenschaften Voraussetzung ist. `none` vor 2016 (ältere Fassung nicht verglichen). -/
def bestellbar (tag : Datum) (kenntnisse : Wertung) (jahre : Nat) (hindernisse : List Hindernis) : Option Wertung :=
  if !seit .grobeFahrlaessigkeit2016 tag then none
  else some (if hindernisse.isEmpty then Wertung.und kenntnisse (Wertung.ofBool (decide (5 ≤ jahre))) else .nein)

/-- Beispiele zur Bestellbarkeit. -/
theorem finstrg_bestellbar_beispiele :
    let b := bestellbar ⟨2026, 3, 2⟩
    b .ja 5 [] = some .ja ∧ b .ja 4 [] = some .nein ∧ b .nein 9 [] = some .nein ∧ b .offen 9 [] = some .offen ∧ b .ja 9 [.finanzverwaltung] = some .nein ∧ b .ja 9 [.eingetragenerRechtsanwalt] = some .nein ∧
    b .ja 9 [.richterOderStaatsanwalt] = some .nein ∧ b .ja 9 [.schoeffenamt] = some .nein ∧ bestellbar ⟨2015, 12, 31⟩ .ja 9 [] = none ∧ bestellbar ⟨2016, 1, 1⟩ .ja 9 [] = some .ja := by
  decide +kernel

/-- **Befund (Vergleich mit § 47a StPO):** Wer nie mit Strafrecht zu tun hatte, kann nach dem FinStrG bestellt werden, nach der StPO nicht: Dort muss der Beruf Erfahrungen im Straf- und Strafverfahrensrecht mit sich gebracht haben. -/
theorem ohne_strafrechtserfahrung :
    bestellbar ⟨2026, 3, 2⟩ .ja 10 [] = some .ja ∧ StPO.Rechtsschutzbeauftragter.bestellbar (StPO.Rechtsschutzbeauftragter.bestellungsverbot false false false) (StPO.Rechtsschutzbeauftragter.erfordernisse .ja 10 false) = .ausgeschlossen := by
  decide

/-- § 74a Abs 3 und 4: Ist die Person am Tag `tag` noch Rechtsschutzbeauftragter? Bestellt wird auf fünf Jahre, erlöschen lässt die Bestellung nach Abs 3 aber nur Verzicht, Tod oder das Wirksamwerden der Neu- oder Wiederbestellung (`beendet`: Tag, ab dem eines davon wirkt).
    Nach fünf Jahren ohne Neubestellung ist das Ergebnis `offen`: Abs 3 zählt den Ablauf der Zeit nicht auf, Abs 4 begrenzt sie. `offen` ist auch eine Bestellung vor 2016 (ältere Fassung nicht modelliert). -/
def imAmt (bestellt : Datum) (beendet : Option Datum) (tag : Datum) : Wertung :=
  if Datum.lt tag bestellt then .nein
  else if (match beendet with | none => false | some b => !Datum.lt tag b) then .nein
  else if seit .grobeFahrlaessigkeit2016 bestellt && Datum.lt tag (plusJahre bestellt 5) then .ja else .offen

/-- Beispiele zur Amtsdauer. -/
theorem rsb_im_amt_beispiele :
    imAmt ⟨2021, 1, 1⟩ none ⟨2025, 12, 31⟩ = .ja ∧ imAmt ⟨2021, 1, 1⟩ none ⟨2026, 1, 1⟩ = .offen ∧ imAmt ⟨2021, 1, 1⟩ (some ⟨2026, 1, 1⟩) ⟨2026, 1, 1⟩ = .nein ∧ imAmt ⟨2021, 1, 1⟩ (some ⟨2024, 5, 2⟩) ⟨2024, 5, 1⟩ = .ja ∧
    imAmt ⟨2021, 1, 1⟩ (some ⟨2024, 5, 2⟩) ⟨2024, 5, 2⟩ = .nein ∧ imAmt ⟨2021, 1, 1⟩ none ⟨2020, 12, 31⟩ = .nein ∧ imAmt ⟨2015, 12, 31⟩ none ⟨2016, 6, 1⟩ = .offen ∧ imAmt ⟨2016, 1, 1⟩ none ⟨2016, 6, 1⟩ = .ja ∧ imAmt ⟨2021, 1, 1⟩ none ⟨2021, 1, 1⟩ = .ja := by
  decide +kernel

/-- Was § 74a Abs 1 zur Zahl der Stellvertreter sagt. -/
inductive Stellvertreter where
  /-- Genau so viele. -/
  | anzahl (n : Nat)
  /-- „mit der erforderlichen Anzahl an Stellvertretern“; das Gesetz nennt keine Zahl. -/
  | erforderlicheAnzahl
  /-- Fassung vor 2016, nicht verglichen. -/
  | nichtVerglichen
  deriving DecidableEq, Repr

/-- § 74a Abs 1: Zahl der Stellvertreter: von 2016 bis Ende 2025 zwei, seit 2026 so viele wie erforderlich. -/
def stellvertreter (tag : Datum) : Stellvertreter :=
  if !seit .grobeFahrlaessigkeit2016 tag then .nichtVerglichen else if seit .zuschlag2026 tag then .erforderlicheAnzahl else .anzahl 2

/-- Grenztage zur Zahl der Stellvertreter. -/
theorem stellvertreter_grenztage : stellvertreter ⟨2025, 12, 31⟩ = .anzahl 2 ∧ stellvertreter ⟨2026, 1, 1⟩ = .erforderlicheAnzahl ∧ stellvertreter ⟨2016, 1, 1⟩ = .anzahl 2 ∧ stellvertreter ⟨2015, 12, 31⟩ = .nichtVerglichen := by
  decide +kernel

/-! ## Kontrolle der Auskunftsverlangen (§ 74b) -/

/-- Welche Anordnung nach § 99 dem Rechtsschutzbeauftragten gemeldet wird. -/
inductive Anordnung where
  /-- Auskunftsverlangen nach § 99 Abs 3a (Abs 1); `fristBeschuldigter`: letzter Tag der Beschwerdefrist des Beschuldigten. -/
  | auskunft (fristBeschuldigter : Datum)
  /-- Auskunftsersuchen an eine Bank mit aufgeschobener Zustellung nach § 99 Abs 6 (Abs 2); `mitteilung`: Tag, an dem die Mitteilung beim Rechtsschutzbeauftragten einlangt. -/
  | aufgeschobeneZustellung (mitteilung : Datum)
  deriving DecidableEq, Repr

/-- § 74b Abs 1 und 2 mit § 150 Abs 2: letzter Tag seiner Beschwerde an das Bundesfinanzgericht: bei Abs 1 mit der Frist des Beschuldigten, bei Abs 2 ein Monat ab Einlangen der Mitteilung, nach § 108 BAO (§ 56 Abs 2; ein freier Tag am Ende verschiebt). -/
def beschwerdeBis (k : AVG.Fristen.Kalender) : Anordnung → Datum
  | .auskunft f => f
  | .aufgeschobeneZustellung m => Datum.ofTag (BAO.Fristen.fristEnde k (.monate 1) m)

/-- Beispiele zur Beschwerdefrist. Mitteilung am 4. März 2026: Der 4. April ist der Karsamstag, der 6. April der Ostermontag, die Frist endet am Dienstag, 7. April. Auch der Karfreitag (3. April) verschiebt. -/
theorem beschwerde_bis_beispiele :
    let b := beschwerdeBis AVG.Fristen.kalender2026
    b (.auskunft ⟨2026, 4, 2⟩) = ⟨2026, 4, 2⟩ ∧ b (.aufgeschobeneZustellung ⟨2026, 3, 2⟩) = ⟨2026, 4, 2⟩ ∧ b (.aufgeschobeneZustellung ⟨2026, 3, 3⟩) = ⟨2026, 4, 7⟩ ∧ b (.aufgeschobeneZustellung ⟨2026, 3, 4⟩) = ⟨2026, 4, 7⟩ ∧
    b (.aufgeschobeneZustellung ⟨2026, 1, 31⟩) = ⟨2026, 3, 2⟩ := by
  decide +kernel

/-- § 74b Abs 3: Kann dem Rechtsschutzbeauftragten eine gesetzliche Pflicht zur Geheimhaltung entgegengehalten werden? Nicht, soweit er Einblick, Abschriften oder Auskünfte verlangt, die für seine Aufgaben erforderlich sind („insofern“). Darüber hinaus sagt Abs 3 nichts. -/
def geheimhaltungEntgegenzuhalten (fuerAufgabenErforderlich : Wertung) : Wertung := match fuerAufgabenErforderlich with
  | .ja => .nein
  | .nein | .offen => .offen

/-- Ausgewiesen (alle Fälle, § 74b Abs 3). -/
theorem geheimhaltung_gegen_rsb_faelle : geheimhaltungEntgegenzuhalten .ja = .nein ∧ geheimhaltungEntgegenzuhalten .nein = .offen ∧ geheimhaltungEntgegenzuhalten .offen = .offen := by
  decide

/-- § 74b Abs 4: letzter Tag des Berichts über das Jahr `jahr`: „bis spätestens 31. März des Folgejahres“. -/
def berichtBis (jahr : Nat) : Datum := ⟨jahr + 1, 3, 31⟩

/-- Zahl zum Bericht. -/
theorem finstrg_bericht_beispiel : berichtBis 2026 = ⟨2027, 3, 31⟩ := by
  decide

end AustrianLawLean.FinStrG.Rechtsschutzbeauftragter
