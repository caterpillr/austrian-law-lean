import AustrianLawLean.PSG.Stiftungsvorstand
import AustrianLawLean.UGB.AbschlusspruefungPflichtBestellung

/-!
# Stiftungsprüfer und Gründungsprüfer: Wer sie bestellt und wer es sein darf (§ 20 und § 11 Abs 2 PSG)

Fassung: RIS, Privatstiftungsgesetz (Gesetzesnummer `10003154`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 20 (`NOR12037026`), § 11 (`NOR12037017`).

* **Jede Privatstiftung hat einen Prüfer.** Er kontrolliert den Vorstand, denn Eigentümer, die das tun könnten, gibt es nicht.
* **Das Gericht bestellt ihn,** und wenn es einen Aufsichtsrat gibt, dieser. Der Stifter kann nur jemanden vorschlagen.
* **Er muss vom Fach und unabhängig sein.** Wer in den letzten drei Jahren begünstigt war, dort gearbeitet hat oder in einem anderen Organ saß, scheidet aus.
* **Für den Gründungsprüfer** gelten dieselben Regeln. Ihn bestellt immer das Gericht.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 11 und 20 (Justiz). 6 Ob 239/08b ist in den hier wichtigen Teilen im Volltext gelesen, die übrigen als Rechtssätze.

* **OGH RS0117218:** »Die Stiftungserklärung kann kein anderes Organ wirksam mit seiner Bestellung betrauen.« Vorschläge sind möglich, binden das Gericht aber nicht.
* **OGH 6 Ob 239/08b:** Der Stiftungsprüfer prüft auch den Konzernabschluss. Gehören Aktiengesellschaften zum Konzern, muss er Wirtschaftsprüfer sein.
* **OGH RS0130073:** Eine Höchstdauer gibt es nicht.
* **OGH RS0130075:** Wem die Bescheinigung nach § 15 A-QSG fehlt, der kann nicht bestellt werden. An die Stelle des A-QSG ist 2016 das APAG getreten. Ob der Satz dafür ebenso gilt, ist nicht entschieden; die Bescheinigung ist hier eine Wertung.

**Materialien** (Auslegungshilfe): ErläutRV 1132 BlgNR XVIII. GP zu §§ 11 und 20.

## Befunde

* **Drei Jahre auf den Tag genau: offen** (`psg_pruefer_drei_jahre`). Das Gesetz sagt nicht, ob der letzte Tag der alten Stellung noch mitzählt.
* **Verschwägerte sind nicht ausgeschlossen** (`psg_pruefer_unabhaengig`): § 15 Abs 2 nennt nur Ehegatten, Lebensgefährten und Verwandte. Schwager und Schwiegervater können Prüfer sein, wenn sonst nichts dagegen spricht.

## Auslegung

* **§ 20 Abs 2** nennt die Berufe mit ihren Namen von 1993. Wirtschaftsprüfer und ihre Gesellschaften sind hier auch dann erfasst, wenn sie nicht zugleich Steuerberater sind; so versteht es auch 6 Ob 239/08b.
* **§ 20 Abs 2, Bescheinigung:** Das Gesetz nennt sie nicht. Hat jemand heute keine Bescheinigung nach dem APAG, ist `offen` einzugeben: RS0130075 betrifft nur das frühere A-QSG.
* **§ 20 Abs 3:** Ob die Privatstiftung auf ein Unternehmen „maßgeblichen Einfluß“ hat, ist eine Wertung.
* **§ 20 Abs 4** verweist noch auf das HGB. Gemeint ist § 270 Abs 5 UGB. Er spricht nur vom gerichtlich bestellten Prüfer. Was für einen Prüfer gilt, den der Aufsichtsrat bestellt, sagt er nicht (`none`).

## Zeitlicher Bereich

§§ 11 und 20 gelten unverändert seit 1. September 1993. Wer naher Angehöriger ist, richtet sich nach der Fassung des § 15 am jeweiligen Tag.

## Nicht modelliert

* Die Prüfung selbst (§ 21 PSG) und die Abberufung (`PSG.Organe`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 und § 11 Abs 2 PSG, OGH 6 Ob 239/08b, RS0117218, RS0130075 (Bestellung, Beruf und Unabhängigkeit des Stiftungsprüfers und des Gründungsprüfers, Vergütung) | `psg_pruefer_bestellung`, `psg_pruefer_beruf`, `psg_pruefer_drei_jahre`, `psg_pruefer_unabhaengig`

namespace AustrianLawLean.PSG.Stiftungspruefer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.PSG.Stiftungsvorstand (Naehe)

/-! ## Bestellung (§ 20 Abs 1 und 4, § 11 Abs 2) -/

/-- Die zwei Prüfer. -/
inductive Amt where
  | stiftungspruefer
  | gruendungspruefer
  deriving DecidableEq, Repr

/-- Wer bestellt. -/
inductive Besteller where
  | gericht
  | aufsichtsrat
  deriving DecidableEq, Repr

/-- **§ 20 Abs 1, § 11 Abs 2 Satz 1:** Wer bestellt den Prüfer? Eine andere Stelle kann es nicht sein (OGH RS0117218).
    * @key p20/abs1
    * @key p11/abs2/satz1 -/
def Amt.besteller (a : Amt) (hatAufsichtsrat : Bool) : Besteller :=
  match a with
  | .stiftungspruefer => if hatAufsichtsrat then .aufsichtsrat else .gericht
  | .gruendungspruefer => .gericht

/-- **§ 20 Abs 4 mit § 270 Abs 5 UGB:** Hat der Stiftungsprüfer Anspruch auf Auslagen und angemessene Entlohnung? `none`: Dazu sagt das Gesetz nichts.
    * @key p20/abs4 -/
def verguetungsanspruch (hatAufsichtsrat : Bool) : Option Bool :=
  UGB.AbschlusspruefungPflichtBestellung.anspruchAufErsatzUndEntlohnung (Amt.stiftungspruefer.besteller hatAufsichtsrat = .gericht)

/-! ## Beruf (§ 20 Abs 2) -/

/-- Der Beruf. -/
inductive Beruf where
  | wirtschaftspruefer
  | wirtschaftspruefungsgesellschaft
  | buchpruefer
  | buchpruefungsgesellschaft
  /-- Etwa nur Steuerberaterin oder Rechtsanwalt. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 20 Abs 2 mit OGH 6 Ob 239/08b:** Passt der Beruf? `konzernMitAktiengesellschaft`: Der Prüfer muss einen Konzernabschluss prüfen, in dem eine
    Aktiengesellschaft steckt.
    * @key p20/abs2
    * @key p11/abs2/satz2 -/
def Beruf.passt (b : Beruf) (konzernMitAktiengesellschaft : Bool) : Bool :=
  match b with
  | .wirtschaftspruefer | .wirtschaftspruefungsgesellschaft => true
  | .buchpruefer | .buchpruefungsgesellschaft => !konzernMitAktiengesellschaft
  | .andere => false

/-! ## Unabhängigkeit (§ 20 Abs 3) -/

/-- Eine Stellung, die mit dem Amt nicht vereinbar ist. -/
inductive Stellung where
  | begunstigter
  | mitgliedEinesAnderenOrgans
  | arbeitnehmerDerPrivatstiftung
  /-- Beschäftigt in einem Unternehmen; `massgeblicherEinfluss`: Kann die Privatstiftung darauf maßgeblich Einfluss nehmen? -/
  | beschaeftigtImUnternehmen (massgeblicherEinfluss : Wertung)
  deriving DecidableEq, Repr

/-- Schließt die Stellung an sich aus? -/
def Stellung.unvereinbar : Stellung → Wertung
  | .beschaeftigtImUnternehmen w => w
  | _ => .ja

/-- **§ 20 Abs 3 (drei Jahre):** Sperrt die Stellung am Tag der Bestellung? `endete`: der letzte Tag, `none`: Sie dauert an. Genau drei Jahre danach ist es offen.
    * @key p20/abs3 -/
def Stellung.sperrt (s : Stellung) (endete : Option KalenderTag) (bestellung : KalenderTag) : Wertung :=
  und s.unvereinbar (match endete with
    | none => .ja
    | some e =>
      let ende := e.1.plusMonate 36
      if Datum.lt bestellung.1 ende then .ja else if bestellung.1 = ende then .offen else .nein)

/-- Jemand, der Prüfer werden soll. -/
structure Kandidat where
  beruf : Beruf
  /-- Erfüllt er, was die Regeln der Qualitätssicherung für die Bestellung verlangen? Ob dafür nach dem APAG eine Bescheinigung nötig ist, ist offen. -/
  bescheinigung : Wertung
  /-- Heutige und frühere Stellungen mit ihrem letzten Tag. -/
  stellungen : List (Stellung × Option KalenderTag)
  /-- Übt er seinen Beruf zusammen mit einer ausgeschlossenen Person aus? -/
  berufMitAusgeschlossenem : Bool
  /-- Nähe zu einer ausgeschlossenen Person (§ 15 Abs 2). -/
  naeheZuAusgeschlossenem : Naehe
  deriving DecidableEq, Repr

/-- **§ 20 Abs 3:** Ist er ausgeschlossen?
    * @key p20/abs3
    * @key p11/abs2/satz2 -/
def Kandidat.ausgeschlossen (k : Kandidat) (bestellung : KalenderTag) : Wertung :=
  oder (ofBool (k.berufMitAusgeschlossenem || k.naeheZuAusgeschlossenem.schliesstAus .begunstigter bestellung))
    (k.stellungen.foldl (fun w s => oder w (s.1.sperrt s.2 bestellung)) .nein)

/-- **§ 20 Abs 2 und 3, § 11 Abs 2 Satz 2:** Kann er bestellt werden? Vor dem 1. September 1993 `none`.
    * @key p20/abs2
    * @key p20/abs3 -/
def Kandidat.bestellbar (k : Kandidat) (konzernMitAktiengesellschaft : Bool) (bestellung : KalenderTag) : Option Wertung :=
  if Datum.lt bestellung.1 ⟨1993, 9, 1⟩ then none
  else some (und (und (ofBool (k.beruf.passt konzernMitAktiengesellschaft)) k.bescheinigung) (nicht (k.ausgeschlossen bestellung)))

/-! ## Sätze und Beispiele -/

/-- Eine unabhängige Wirtschaftsprüferin. -/
def unabhaengig : Kandidat := ⟨.wirtschaftspruefer, .ja, [], false, .keine⟩

/-- **§ 20 Abs 1 und 4, § 11 Abs 2:** Den Stiftungsprüfer bestellt der Aufsichtsrat, wenn es einen gibt; den Gründungsprüfer immer das Gericht. -/
theorem psg_pruefer_bestellung :
    Amt.stiftungspruefer.besteller false = .gericht ∧ Amt.stiftungspruefer.besteller true = .aufsichtsrat ∧
    (∀ a, Amt.gruendungspruefer.besteller a = .gericht) ∧ verguetungsanspruch false = some true ∧ verguetungsanspruch true = none := by
  decide

/-- **§ 20 Abs 2:** Wer nur Steuerberaterin ist, kann nicht prüfen. Ein Buchprüfer kann es, außer im Konzern steckt eine Aktiengesellschaft. Ist
    unklar, ob eine Bescheinigung nötig ist, ist auch das Ergebnis offen. -/
theorem psg_pruefer_beruf :
    unabhaengig.bestellbar true (kt 2026 3 2) = some .ja ∧ { unabhaengig with beruf := .andere }.bestellbar false (kt 2026 3 2) = some .nein ∧
    { unabhaengig with beruf := .buchpruefer }.bestellbar false (kt 2026 3 2) = some .ja ∧ { unabhaengig with beruf := .buchpruefer }.bestellbar true (kt 2026 3 2) = some .nein ∧
    { unabhaengig with beruf := .buchpruefungsgesellschaft }.bestellbar true (kt 2026 3 2) = some .nein ∧
    { unabhaengig with beruf := .wirtschaftspruefungsgesellschaft }.bestellbar true (kt 2026 3 2) = some .ja ∧
    { unabhaengig with bescheinigung := .nein }.bestellbar false (kt 2026 3 2) = some .nein ∧
    { unabhaengig with bescheinigung := .offen }.bestellbar false (kt 2026 3 2) = some .offen ∧
    unabhaengig.bestellbar false (kt 1993 9 1) = some .ja ∧ unabhaengig.bestellbar false (kt 1993 8 31) = none := by
  decide

/-- **§ 20 Abs 3:** Wer bis 2. März 2023 im Vorstand war, ist bis 1. März 2026 gesperrt. Am 2. März 2026 ist es offen, am 3. März kann er bestellt werden. -/
theorem psg_pruefer_drei_jahre :
    let k : Kandidat := { unabhaengig with stellungen := [(.mitgliedEinesAnderenOrgans, some (kt 2023 3 2))] }
    k.bestellbar false (kt 2026 3 1) = some .nein ∧ k.bestellbar false (kt 2026 3 2) = some .offen ∧ k.bestellbar false (kt 2026 3 3) = some .ja := by
  decide

/-- **§ 20 Abs 3:** Begünstigte, Angestellte und wer in einem abhängigen Unternehmen arbeitet, scheiden aus, ebenso ihre Kinder und Kanzleipartner. Ein Cousin nicht. -/
theorem psg_pruefer_unabhaengig :
    { unabhaengig with stellungen := [(.begunstigter, none)] }.bestellbar false (kt 2026 3 2) = some .nein ∧
    { unabhaengig with stellungen := [(.arbeitnehmerDerPrivatstiftung, none)] }.bestellbar false (kt 2026 3 2) = some .nein ∧
    { unabhaengig with stellungen := [(.beschaeftigtImUnternehmen .ja, none)] }.bestellbar false (kt 2026 3 2) = some .nein ∧
    { unabhaengig with stellungen := [(.beschaeftigtImUnternehmen .nein, none)] }.bestellbar false (kt 2026 3 2) = some .ja ∧
    { unabhaengig with stellungen := [(.beschaeftigtImUnternehmen .offen, none)] }.bestellbar false (kt 2026 3 2) = some .offen ∧
    { unabhaengig with stellungen := [(.beschaeftigtImUnternehmen .nein, none), (.begunstigter, none)] }.bestellbar false (kt 2026 3 2) = some .nein ∧
    { unabhaengig with stellungen := [(.begunstigter, none), (.beschaeftigtImUnternehmen .nein, none)] }.bestellbar false (kt 2026 3 2) = some .nein ∧
    { unabhaengig with berufMitAusgeschlossenem := true }.bestellbar false (kt 2026 3 2) = some .nein ∧
    { unabhaengig with naeheZuAusgeschlossenem := .geradeLinie }.bestellbar false (kt 2026 3 2) = some .nein ∧
    { unabhaengig with naeheZuAusgeschlossenem := .seitenlinie 4 }.bestellbar false (kt 2026 3 2) = some .ja := by
  decide

end AustrianLawLean.PSG.Stiftungspruefer
