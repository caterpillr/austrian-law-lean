import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vertragsbedienstete des Bundes: Kinderzuschuss, Anfall und Einstellung, Auszahlung, Verjährung (§§ 16, 17, 18, 18a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 16 (`NOR40133903`), § 17 (`NOR40133904`), § 18 (`NOR40206086`), § 18a (`NOR12113038`). Personenkreis: Vertragsbedienstete des Bundes (nicht
Beamte, nicht Landes- und Gemeindebedienstete). § 16 verweist auf § 4 GehG, dessen Rechnung `GehG.Bezuege` führt.

Zitate:
* **§ 16 VBG:** „Vertragsbedienstete haben Anspruch auf Kinderzuschuss, soweit ihnen nicht auf Grund eines öffentlich-rechtlichen Dienstverhältnisses gleichartige Zuschüsse gebühren.“ „§ 4 GehG ist sinngemäß anzuwenden.“
* **§ 17 Abs 1 bis 4 VBG:** „Der Anspruch auf das Monatsentgelt beginnt mit dem Tag des Dienstantrittes.“ „Der Anspruch auf das Monatsentgelt endet mit der Beendigung des Dienstverhältnisses.“ „Wenn jedoch den Dienstgeber ein Verschulden an dem vorzeitigen Austritt des Vertragsbediensteten trifft, so behält dieser seine vertragsmäßigen Ansprüche auf das Monatsentgelt für den Zeitraum, der bis zur Beendigung des Dienstverhältnisses durch Ablauf der bestimmten Vertragszeit oder durch ordnungsmäßige Kündigung durch den Dienstgeber hätte verstreichen müssen, unter Einrechnung dessen, was er durch anderweitige Verwendung erworben hat.“ „Für die ersten drei Monate dieses Zeitraumes hat die Einrechnung zu unterbleiben.“ „Gebührt das Monatsentgelt nur für einen Teil des Monates oder ändert sich im Laufe des Monates die Höhe des Monatsentgeltes, so entfällt auf jeden Kalendertag der verhältnismäßige Teil des entsprechenden Monatsentgeltes.“
* **§ 18 Abs 1 VBG:** „Das Monatsentgelt und der Kinderzuschuss sind für den Kalendermonat zu berechnen und am 15. jedes Monats oder, wenn dieser Tag kein Arbeitstag ist, am vorhergehenden Arbeitstag für den laufenden Kalendermonat, spätestens aber am Ende des Dienstverhältnisses auszuzahlen.“
* **§ 18 Abs 2 VBG:** „Die für das erste Kalendervierteljahr gebührende Sonderzahlung ist am 15. März, die für das zweite Kalendervierteljahr gebührende Sonderzahlung am 15. Juni, die für das dritte Kalendervierteljahr gebührende Sonderzahlung am 15. September und die für das vierte Kalendervierteljahr gebührende Sonderzahlung am 15. November auszuzahlen.“
* **§ 18a VBG:** „Der Anspruch auf Leistungen nach diesem Bundesgesetz verjährt, wenn er nicht innerhalb von drei Jahren geltend gemacht wird, nachdem die anspruchsbegründende Leistung erbracht worden oder der anspruchsbegründende Aufwand entstanden ist.“ „Das Recht auf Rückforderung zu Unrecht entrichteter Leistungen (Übergenüsse) verjährt nach drei Jahren ab ihrer Entrichtung.“ „Was trotz Verjährung geleistet worden ist, kann nicht zurückgefordert werden.“ „Die Bestimmungen des bürgerlichen Rechts über die Hemmung und Unterbrechung der Verjährung sind mit der Maßgabe anzuwenden, daß die schriftliche Geltendmachung eines noch nicht verjährten Anspruches durch den Vertragsbediensteten gegenüber dem Dienstgeber oder gegenüber der Finanzprokuratur die Verjährung unterbricht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: `ris.py judikatur "VBG §16"` (5, gelesen), `"VBG §17"` (6, gelesen), `"VBG §18"` (8, gelesen), `"VBG §18a"` (0 Treffer in den
Rechtssätzen), Gericht Justiz. VwGH und VfGH nicht abgefragt.
* **OGH RS0082045 (4 Ob 12/84, 8 ObA 29/20b, 8 ObA 71/23h), zu § 17:** »Die Bestimmungen des zweiten und dritten Satzes des § 17 VBG entsprechen inhaltlich den §§ 1162 a und 1162 b ABGB: auch § 1162 d ABGB ist anzuwenden.«
* **OGH RS0031364 (4 Ob 12/84), zu § 17 Abs 3 Satz 2:** die Ansprüche werden in dem Zeitpunkt fällig, in welchem sie bei aufrechtem Arbeitsverhältnis fällig geworden wären; die Frist des § 1162d ABGB läuft für jeden Teilanspruch gesondert. Sie ist hier als `verfallBis` gerechnet.
* **OGH RS0030744, RS0030749, RS0030712 (14 ObA 501/87), zu § 18 Abs 4:** die Geldschuld des Bundes ist eine Schickschuld und mit der Gutschrift getilgt; die Kosten des Gehaltskontos trägt die Bedienstete oder der Bedienstete (RS0030718, RS0030715, RS0082047).
* **OGH RS0033663, RS0059599, RS0059482, RS0082039 (zu § 16 in früherer Fassung, Haushaltszulage):** frühere Fassung; nicht angewandt.

## Spannungen

### § 17 Abs 3 VBG: Verfall nach § 1162d ABGB
**Art:** Ergänzung
**Wortlaut:** § 17 Abs 3 nennt keine Verfallfrist.
**Rechtsprechung:** RS0082045, RS0031364: § 1162d ABGB (sechs Monate) ist anzuwenden.
**Modell:** Eigene Funktion `verfallBis`, nicht in die Nachzahlung eingerechnet.

### § 17 Abs 5 VBG und § 4 GehG: Beginn des Kinderzuschusses
**Art:** Wortlaut
**Wortlaut:** § 17 Abs 5 wendet Abs 1 (Beginn mit Dienstantritt) auf den Kinderzuschuss an, § 16 verweist auf § 4 GehG, der nach Monaten und Meldefrist rechnet.
**Rechtsprechung:** keine gefunden.
**Modell:** Es gilt der spätere der beiden Tage (`kinderzuschussAb`).

## Annahmen

Der „verhältnismäßige Teil“ eines Kalendertags ist der Bruchteil nach den Kalendertagen des Monats (**Lesart**; eine Teilung durch 30 wäre die
Gegenlesart), kaufmännisch gerundet (§ 18 Abs 3). Ob ein Tag ein Arbeitstag ist, ist ein Parameter. Die Verjährungsfrist endet am Tag drei Jahre nach dem
maßgeblichen Tag; ob sie an einem freien Tag auf den nächsten Werktag rückt, ist offen. Die
Fristenunterbrechung im Frühjahr 2020 (COVID-19) ist nicht berücksichtigt; sie kann Fristen berühren, die damals liefen.

Mutation: Überlebende an der Suchtiefe von `vorherArbeitstag`, an `≤`/`<` bei gleichen Tagen (beide Zweige liefern denselben Tag) und an den
Daten von `geltendmachungMuster` sind gleichwertig.

## Nicht modelliert

@nicht-modelliert p18/abs4/satz1: Pflicht, für ein Gehaltskonto zu sorgen; ohne eigene Rechnung, und bei Aufnahme für vorübergehenden Bedarf entfällt sie
@nicht-modelliert p18/abs4/satz3: Ausnahme von der Kontopflicht bei vorübergehendem Bedarf; gehört zu Satz 1
@nicht-modelliert p18/abs4/satz2: Überweisung so, dass die Leistungen an den Auszahlungstagen zur Verfügung stehen; Pflicht des Dienstgebers ohne eigene Rechnung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17, 18, 18a VBG (Kinderzuschuss, Anfall und Einstellung, Auszahlung, Verjährung), OGH RS0082045, RS0031364 | `vbg_kinderzuschuss_nie_doppelt`, `vbg_sonderzahlung_viertes_quartal_november`, `vbg_uebergenuss_nach_drei_jahren`

namespace AustrianLawLean.VBG.Bezuege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GehG.Bezuege (rundeKaufm kinderzuschussBeginn vorherArbeitstag nachzahlungNachAufhebung werktag)

/-! ## Kinderzuschuss (§ 16) -/

/-- § 16 VBG: Der Kinderzuschuss in Cent je Monat: der Betrag nach § 4 GehG, soweit nicht aus einem öffentlich-rechtlichen Dienstverhältnis
    gleichartige Zuschüsse (`oeffentlichRechtlich`, Cent) gebühren. `bezugEntfaellt`: § 4 Abs 7 GehG. @key p16/t1/satz1 @key p16/t1/satz2 -/
def kinderzuschuss (kinder : Nat) (bezugEntfaellt : Bool) (oeffentlichRechtlich : Nat) : Nat :=
  AustrianLawLean.GehG.Bezuege.kinderzuschuss kinder bezugEntfaellt - oeffentlichRechtlich

/-- Befund: Vertragsbedienstete erhalten nie mehr als den Zuschuss des Gehaltsgesetzes abzüglich gleichartiger Zuschüsse. -/
theorem vbg_kinderzuschuss_nie_doppelt (k o : Nat) (b : Bool) :
    kinderzuschuss k b o + min o (AustrianLawLean.GehG.Bezuege.kinderzuschuss k b) = AustrianLawLean.GehG.Bezuege.kinderzuschuss k b := by
  unfold kinderzuschuss; omega

example : kinderzuschuss 3 false 0 = 4680 ∧ kinderzuschuss 3 false 1560 = 3120 ∧ kinderzuschuss 1 false 5000 = 0 ∧ kinderzuschuss 3 true 0 = 0 := by decide

/-- § 17 Abs 5 mit Abs 1 und § 4 Abs 5 und 6 GehG: Ab welchem Tag der Kinderzuschuss gebührt: nach § 4 GehG, aber nicht vor dem Dienstantritt
    (**Lesart**, siehe Spannungen). @key p17/abs5 -/
def kinderzuschussAb (antritt entstehung fristbeginn meldung : Datum) : Datum :=
  let g := kinderzuschussBeginn entstehung fristbeginn meldung
  if Datum.le antritt g then g else antritt

/-- Beispiele: Geburt nach Dienstantritt (Beginn nach dem Gehaltsgesetz) und vor dem Dienstantritt (erst mit dem Antritt). -/
example : kinderzuschussAb ⟨2027, 1, 11⟩ ⟨2027, 3, 20⟩ ⟨2027, 3, 20⟩ ⟨2027, 4, 15⟩ = ⟨2027, 3, 1⟩ ∧
    kinderzuschussAb ⟨2027, 3, 15⟩ ⟨2027, 3, 20⟩ ⟨2027, 3, 20⟩ ⟨2027, 3, 25⟩ = ⟨2027, 3, 15⟩ := by decide

/-- Beispiel: Wer erst am 10. April davon erfährt und am 20. Mai meldet, ist verspätet; Fristbeginn und Meldetag sind nicht austauschbar. -/
example : kinderzuschussAb ⟨2027, 1, 11⟩ ⟨2027, 3, 20⟩ ⟨2027, 4, 10⟩ ⟨2027, 5, 20⟩ = ⟨2027, 6, 1⟩ := by decide

/-! ## Anfall, Einstellung, Teile des Monats (§ 17) -/

/-- § 17 Abs 1 und 3 Satz 1 VBG: Besteht am `tag` Anspruch auf Monatsentgelt? Ab Dienstantritt, bis zur Beendigung (`ende`, einschließlich; `none`
    = aufrecht). @key p17/abs1 @key p17/abs3/satz1 -/
def entgeltAnspruchAm (antritt : Datum) (ende : Option Datum) (tag : Datum) : Bool :=
  Datum.le antritt tag && (match ende with | none => true | some e => Datum.le tag e)

example : entgeltAnspruchAm ⟨2027, 2, 15⟩ none ⟨2027, 2, 14⟩ = false ∧ entgeltAnspruchAm ⟨2027, 2, 15⟩ none ⟨2027, 2, 15⟩ = true ∧
    entgeltAnspruchAm ⟨2027, 2, 15⟩ (some ⟨2027, 6, 30⟩) ⟨2027, 6, 30⟩ = true ∧
    entgeltAnspruchAm ⟨2027, 2, 15⟩ (some ⟨2027, 6, 30⟩) ⟨2027, 7, 1⟩ = false := by decide

/-- § 17 Abs 2 VBG: Ab welchem Tag eine Änderung des Monatsentgelts wirkt: der festgelegte Tag, sonst der Tag des Wirksamwerdens der Maßnahme.
    @key p17/abs2 -/
def aenderungAb (festgelegt : Option Datum) (wirksamwerdenDerMassnahme : Datum) : Datum := festgelegt.getD wirksamwerdenDerMassnahme

example : aenderungAb none ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ aenderungAb (some ⟨2027, 1, 1⟩) ⟨2027, 3, 1⟩ = ⟨2027, 1, 1⟩ := by decide

/-- § 17 Abs 4 (und Abs 5 für den Kinderzuschuss): Der Teil des Monatsbetrags für `tage` Kalendertage von `monatstage`, kaufmännisch gerundet.
    @key p17/abs4 -/
def anteilNachKalendertagen (monatsbetrag tage monatstage : Nat) : Nat := rundeKaufm (monatsbetrag * tage) monatstage

example : anteilNachKalendertagen 300000 14 28 = 150000 ∧ anteilNachKalendertagen 300000 10 31 = 96774 ∧ anteilNachKalendertagen 300000 31 31 = 300000 := by
  decide

/-- § 17 Abs 3 Satz 2 und 3 VBG: Ansprüche nach vorzeitigem Austritt: nur bei Verschulden des Dienstgebers. `monate` die Monate bis zum
    ordnungsgemäßen Ende, `anderweitigJeMonat` das anderweitig Erworbene je Monat; die ersten drei Monate ohne Einrechnung.
    @key p17/abs3/satz2 @key p17/abs3/satz3 -/
def austrittEntgelt (dienstgeberVerschulden : Bool) (monatsentgelt monate anderweitigJeMonat : Nat) : Nat :=
  if dienstgeberVerschulden then nachzahlungNachAufhebung monatsentgelt monate anderweitigJeMonat else 0

example : austrittEntgelt false 300000 6 100000 = 0 ∧ austrittEntgelt true 300000 6 100000 = 1500000 ∧ austrittEntgelt true 300000 2 100000 = 600000 := by
  decide

/-- OGH RS0082045, RS0031364: Die sechs Monate des § 1162d ABGB ab der Fälligkeit jedes Teilanspruchs (Rechtsprechung, nicht Wortlaut des § 17). -/
def verfallBis (faellig : Datum) : Datum := Datum.plusMonate faellig 6

example : verfallBis ⟨2027, 3, 15⟩ = ⟨2027, 9, 15⟩ := by decide

/-! ## Auszahlung (§ 18) -/

/-- § 18 Abs 1 VBG: Auszahlungstag des Monatsentgelts und des Kinderzuschusses: der 15. oder der vorhergehende Arbeitstag, spätestens am Ende des
    Dienstverhältnisses. @key p18/abs1 -/
def auszahlungMonatsentgelt (arbeitstag : Datum → Bool) (jahr monat : Nat) (dienstende : Option Datum) : Datum :=
  let regel := vorherArbeitstag arbeitstag 10 ⟨jahr, monat, 15⟩
  match dienstende with
  | some e => if Datum.le regel e then regel else e
  | none => regel

/-- § 18 Abs 2 VBG: Auszahlungstag der Sonderzahlung für das Quartal 1 bis 4: 15. März, 15. Juni, 15. September, 15. November, sonst der
    vorhergehende Arbeitstag. Bestehen nicht für alle Monate des Vierteljahres Bezüge, mit dem letzten gebührenden Monatsentgelt (`mitLetztem`, dessen
    Auszahlungstag). @key p18/abs2/satz1 @key p18/abs2/satz2 @key p18/abs2/satz3 -/
def auszahlungSonderzahlung (arbeitstag : Datum → Bool) (jahr quartal : Nat) (mitLetztem : Option Datum) : Datum :=
  match mitLetztem with
  | some d => d
  | none => vorherArbeitstag arbeitstag 10 ⟨jahr, if quartal = 4 then 11 else 3 * quartal, 15⟩

/-- Befund: Die Sonderzahlung für das vierte Quartal wird schon im November ausgezahlt, nicht im Dezember wie beim Monatsentgelt des Dezember. -/
theorem vbg_sonderzahlung_viertes_quartal_november :
    auszahlungSonderzahlung werktag 2026 4 none = ⟨2026, 11, 13⟩ ∧ auszahlungSonderzahlung werktag 2027 4 none = ⟨2027, 11, 15⟩ := by decide

/-- Beispiele (alle Zweige): der 15. Mai 2027 ist ein Samstag, also der 14.; Dienstende vor dem 15. zieht vor; die Quartale; mit dem letzten Monatsentgelt. -/
example : auszahlungMonatsentgelt werktag 2027 5 none = ⟨2027, 5, 14⟩ ∧ auszahlungMonatsentgelt werktag 2027 4 (some ⟨2027, 4, 7⟩) = ⟨2027, 4, 7⟩ ∧
    auszahlungMonatsentgelt werktag 2027 4 (some ⟨2027, 4, 30⟩) = ⟨2027, 4, 15⟩ ∧ auszahlungSonderzahlung werktag 2027 1 none = ⟨2027, 3, 15⟩ ∧
    auszahlungSonderzahlung werktag 2027 2 none = ⟨2027, 6, 15⟩ ∧ auszahlungSonderzahlung werktag 2027 3 none = ⟨2027, 9, 15⟩ ∧
    auszahlungSonderzahlung werktag 2027 2 (some ⟨2027, 5, 14⟩) = ⟨2027, 5, 14⟩ := by decide

/-- § 18 Abs 3 VBG: Rundung eines Bruchs auf ganze Cent, kaufmännisch. @key p18/abs3 -/
def rundung (zaehler nenner : Nat) : Nat := rundeKaufm zaehler nenner

example : rundung 5 2 = 3 ∧ rundung 7 3 = 2 := by decide

/-! ## Verjährung (§ 18a) -/

/-- Stand der Verjährung eines Anspruchs. -/
inductive Verjaehrungsstand where
  | nichtVerjaehrt
  | verjaehrt
  | offen
  deriving DecidableEq, Repr

/-- Angaben zur Geltendmachung eines Anspruchs (§ 18a Abs 1, 4, 5). -/
structure Geltendmachung where
  /-- Tag, an dem die anspruchsbegründende Leistung erbracht wurde oder der Aufwand entstand. -/
  entstanden : Datum
  /-- Tag, an dem geprüft wird. -/
  tag : Datum
  /-- Klage oder Anerkenntnis nach bürgerlichem Recht innerhalb der Frist, gehörig fortgesetzt (Abs 4). -/
  buergerlichUnterbrochen : Bool
  /-- Schriftliche Geltendmachung beim Dienstgeber oder bei der Finanzprokuratur. -/
  schriftlich : Option Datum
  /-- Zugang der endgültigen abschlägigen Entscheidung. -/
  ablehnung : Option Datum
  /-- Tag der Klage, mit der die Unterbrechung durch das Schreiben gewahrt werden soll. -/
  klage : Option Datum

/-- § 18a Abs 5: Letzter Tag der Klagefrist nach schriftlicher Geltendmachung: drei Monate nach der endgültigen Ablehnung, wenn sie binnen zwölf
    Monaten kommt, sonst drei Monate nach Ablauf der zwölf Monate. @key p18a/abs5/satz1 @key p18a/abs5/z1 @key p18a/abs5/z2 @key p18a/abs5/s1 -/
def klagefristBis (schriftlich : Datum) (ablehnung : Option Datum) : Datum :=
  match ablehnung with
  | some a => if Datum.le a (Datum.plusMonate schriftlich 12) then Datum.plusMonate a 3 else Datum.plusMonate schriftlich 15
  | none => Datum.plusMonate schriftlich 15

/-- Ob ein Ereignis am `tag` in eine drei Jahre nach `beginn` endende Frist fällt (offen, wenn es nur mit Verschiebung vom freien Tag passt). -/
def inDreiJahren (beginn tag : Datum) : Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre beginn 3) tag

/-- Stand eines Anspruchs ohne wirksame Unterbrechung. -/
def ohneUnterbrechung (entstanden tag : Datum) : Verjaehrungsstand :=
  match inDreiJahren entstanden tag with
  | .ja => .nichtVerjaehrt
  | .nein => .verjaehrt
  | .offen => .offen

/-- § 18a Abs 1, 4 und 5 VBG: Verjährung eines Anspruchs auf Leistungen nach dem VBG. Die schriftliche Geltendmachung vor Ablauf unterbricht; ohne
    rechtzeitige Klage gilt die Unterbrechung nicht, läuft die Klagefrist noch, ist nicht verjährt. Eine Geltendmachung erst nach Ablauf ändert nichts.
    @key p18a/abs1 @key p18a/abs4 @key p18a/abs5/satz1 -/
def verjaehrung (g : Geltendmachung) : Verjaehrungsstand :=
  if g.buergerlichUnterbrochen then .nichtVerjaehrt
  else match g.schriftlich with
    | none => ohneUnterbrechung g.entstanden g.tag
    | some s =>
      match inDreiJahren g.entstanden s with
      | .nein => ohneUnterbrechung g.entstanden g.tag
      | w =>
        let bis := klagefristBis s g.ablehnung
        -- Endet die Klagefrist an einem freien Tag, bleibt bis zum nächsten Werktag offen.
        match ohneUnterbrechung g.entstanden g.tag, w.und (Fristende.rechtzeitigMitOderOhneVerschiebung bis (g.klage.getD g.tag)) with
        | .nichtVerjaehrt, _ | _, .ja => .nichtVerjaehrt
        | _, .offen => .offen
        | stand, .nein => stand

/-- Muster: Leistung am 10. 2. 2027, Prüfung am 1. 3. 2029, nichts geltend gemacht. -/
def geltendmachungMuster : Geltendmachung :=
  { entstanden := ⟨2027, 2, 10⟩, tag := ⟨2029, 3, 1⟩, buergerlichUnterbrochen := false, schriftlich := none, ablehnung := none, klage := none }

/-- Beispiele (alle Zweige, Grenzen beidseitig): am 11. 2. 2030 (Montag) noch offen, weil der 10. 2. 2030 ein Sonntag ist; ohne Geltendmachung am 12. 2. verjährt; schriftlich am
    9. 2. 2030, Klage binnen drei Monaten nach Ablehnung, sonst wie ohne. -/
example : verjaehrung geltendmachungMuster = .nichtVerjaehrt ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2030, 2, 10⟩ } = .nichtVerjaehrt ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2030, 2, 11⟩ } = .offen ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2030, 2, 12⟩ } = .verjaehrt ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2031, 1, 1⟩, buergerlichUnterbrochen := true } = .nichtVerjaehrt ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2030, 6, 1⟩, schriftlich := some ⟨2030, 2, 8⟩, ablehnung := some ⟨2030, 4, 1⟩ } = .nichtVerjaehrt ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2030, 7, 2⟩, schriftlich := some ⟨2030, 2, 8⟩, ablehnung := some ⟨2030, 4, 1⟩ } = .verjaehrt ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2031, 1, 1⟩, schriftlich := some ⟨2030, 2, 8⟩, ablehnung := some ⟨2030, 4, 1⟩, klage := some ⟨2030, 7, 1⟩ } = .nichtVerjaehrt ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2031, 1, 1⟩, schriftlich := some ⟨2030, 2, 8⟩, klage := some ⟨2031, 5, 8⟩ } = .nichtVerjaehrt ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2031, 6, 1⟩, schriftlich := some ⟨2030, 2, 8⟩, klage := some ⟨2031, 5, 9⟩ } = .verjaehrt ∧
    -- Ablehnung am 1. 3. 2030: Die drei Monate enden am Samstag, dem 1. 6. 2030.
    verjaehrung { geltendmachungMuster with tag := ⟨2031, 6, 1⟩, schriftlich := some ⟨2030, 2, 8⟩, ablehnung := some ⟨2030, 3, 1⟩, klage := some ⟨2030, 6, 1⟩ } = .nichtVerjaehrt ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2031, 6, 1⟩, schriftlich := some ⟨2030, 2, 8⟩, ablehnung := some ⟨2030, 3, 1⟩, klage := some ⟨2030, 6, 3⟩ } = .offen ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2031, 6, 1⟩, schriftlich := some ⟨2030, 2, 8⟩, ablehnung := some ⟨2030, 3, 1⟩, klage := some ⟨2030, 6, 4⟩ } = .verjaehrt ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2030, 3, 1⟩, schriftlich := some ⟨2030, 2, 11⟩ } = .offen ∧
    verjaehrung { geltendmachungMuster with tag := ⟨2030, 3, 1⟩, schriftlich := some ⟨2030, 2, 12⟩ } = .verjaehrt := by decide +kernel

example : klagefristBis ⟨2027, 1, 15⟩ (some ⟨2028, 1, 15⟩) = ⟨2028, 4, 15⟩ ∧ klagefristBis ⟨2027, 1, 15⟩ (some ⟨2028, 1, 16⟩) = ⟨2028, 4, 15⟩ ∧
    klagefristBis ⟨2027, 1, 15⟩ none = ⟨2028, 4, 15⟩ ∧ klagefristBis ⟨2027, 1, 15⟩ (some ⟨2027, 3, 1⟩) = ⟨2027, 6, 1⟩ ∧ klagefristBis ⟨2027, 1, 15⟩ (some ⟨2027, 12, 20⟩) = ⟨2028, 3, 20⟩ := by
  decide

/-- Beispiel: Am letzten Tag der Klagefrist ist noch nicht verjährt, auch ohne Klage. -/
example : verjaehrung { geltendmachungMuster with tag := ⟨2030, 7, 1⟩, schriftlich := some ⟨2030, 2, 8⟩, ablehnung := some ⟨2030, 4, 1⟩ } = .nichtVerjaehrt := by
  decide +kernel

/-- § 18a Abs 2 VBG: Verjährung des Rückforderungsrechts des Bundes: drei Jahre ab der Entrichtung; `gerichtlichUnterbrochen`: rechtzeitige
    Unterbrechung nach bürgerlichem Recht. @key p18a/abs2 -/
def rueckforderungVerjaehrung (entrichtet tag : Datum) (gerichtlichUnterbrochen : Bool) : Verjaehrungsstand :=
  if gerichtlichUnterbrochen then .nichtVerjaehrt else ohneUnterbrechung entrichtet tag

/-- Befund: Ohne Unterbrechung ist ein Übergenuss drei Jahre und einige Werktage später verjährt. -/
theorem vbg_uebergenuss_nach_drei_jahren :
    rueckforderungVerjaehrung ⟨2027, 2, 10⟩ ⟨2030, 2, 12⟩ false = .verjaehrt ∧
    rueckforderungVerjaehrung ⟨2027, 2, 10⟩ ⟨2030, 2, 8⟩ false = .nichtVerjaehrt := by decide +kernel

example : rueckforderungVerjaehrung ⟨2027, 2, 10⟩ ⟨2031, 1, 1⟩ true = .nichtVerjaehrt ∧
    rueckforderungVerjaehrung ⟨2027, 2, 10⟩ ⟨2030, 2, 11⟩ false = .offen := by decide +kernel

/-- § 18a Abs 3 VBG: Kann das trotz Verjährung Geleistete zurückgefordert werden? @key p18a/abs3 -/
def rueckforderbarTrotzVerjaehrung (geleistetNachVerjaehrung : Bool) (stand : Verjaehrungsstand) : Option Bool :=
  if !geleistetNachVerjaehrung then none
  else match stand with
    | .verjaehrt => some false
    | _ => none

example : rueckforderbarTrotzVerjaehrung true .verjaehrt = some false ∧ rueckforderbarTrotzVerjaehrung true .nichtVerjaehrt = none ∧
    rueckforderbarTrotzVerjaehrung false .verjaehrt = none := by decide

end AustrianLawLean.VBG.Bezuege
