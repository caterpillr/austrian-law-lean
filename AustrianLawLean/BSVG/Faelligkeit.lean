import AustrianLawLean.GSVG.Mehrfachversicherung
import AustrianLawLean.GSVG.BeitraegeWeitere

/-!
# BSVG: Beitragsdauer, Vorschreibung, Fälligkeit, Differenzbeiträge und Erstattung (§§ 32 bis 33d)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 32 (`NOR40006047`), § 33
(`NOR40217520`), § 33a (`NOR40252092`), § 33b (`NOR40211468`), § 33c (`NOR40264414`), § 33d (`NOR40050045`).

Zitate:
* **§ 32 Abs 1 Satz 2 BSVG:** „Für den Kalendermonat, in dem die Pflichtversicherung bis einschließlich 15. dieses Monates
  beginnt oder nach dem 15. endet, ist der volle Beitrag zu leisten.“
* **§ 33 Abs 1 BSVG:** „vierteljährlich im nachhinein vorzuschreiben (Vorschreibezeitraum). Sie sind mit dem Ablauf des
  Monates fällig, das dem Ende des Vorschreibezeitraumes folgt.“
* **§ 33 Abs 2 Satz 4 BSVG:** „Teilzahlungen werden anteilsmäßig und bei Beitragsrückständen auf den jeweils ältesten
  Rückstand angerechnet.“
* **§ 33c Abs 3 BSVG:** „die Beitragserstattung bis zum 30. Juni des Kalenderjahres, das dem Jahr der gänzlichen
  Entrichtung der Beiträge zur Krankenversicherung für ein Kalenderjahr folgt, durchzuführen“.
* **§ 33d Abs 1 Satz 2 BSVG:** „innerhalb eines Jahres nach Eintritt der Rechtskraft der Entscheidung über die Zuerkennung
  der Leistung zu erfolgen.“

## Rechtsprechung

VwGH-Rechtssätze abgefragt am 31. Dezember 2026 für „BSVG §33“ (9 Treffer, alle gelesen). VwGH 2009, 2008/08/0271
(`ECLI:AT:VWGH:2009:2008080271.X01`): Die Fälligkeit hängt, außer bei nachträglicher Feststellung und Nebentätigkeit, nicht
von der Vorschreibung ab. VwGH Ra 2017/08/0084 (`ECLI:AT:VWGH:2019:RA2017080084.L03`) betrifft die Nebentätigkeit.
VwGH 2007/08/0275 betrifft die Satzungsermächtigung des § 33 Abs 1 Satz 3. Justiz, VfGH, BVwG nicht abgefragt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Verzugszinsen und Stundung:** §§ 32 bis 40 BSVG enthalten keine eigene Regel über Verzugszinsen oder über eine Stundung
auf Antrag wie §§ 35 Abs 3 und 40 GSVG. Verzugszinsen kommen nur als Mindestmaß des Beitragszuschlags nach § 34 vor
(`BSVG.Eintreibung`). Ob anderswo (§ 182 BSVG iVm ASVG) etwas gilt, ist hier nicht geprüft.

## Befunde

* **Die Quartale sind anders als im GSVG (`quartals_termine`):** Fällig ist mit Ablauf des Monats nach dem Quartal (30. April,
  31. Juli, 31. Oktober, 31. Jänner).
* **Mit Versäumnis der Abmeldung läuft die Beitragspflicht weiter, höchstens drei Monate (`abmeldung_hoechstens_drei`).**

## Annahmen

(1) „Ablauf des Monates“ ist der letzte Kalendertag. (2) „Bis zum Ende des dritten Kalendermonates nach dem Ende der
Versicherung“ zählt ab dem Monat, in dem die Versicherung endet. (3) Die monatlichen Höchstbeitragsgrundlagen (§ 23 Abs 9
lit a BSVG und § 48 GSVG) sind Eingaben.

Mutationstest: 117 Mutanten, 109 gültig, 106 getötet. Die drei Überlebenden vertauschen die Seiten einer Konjunktion, einer
Mengenvereinigung oder eines Produkts und sind gleichwertig.

## Nicht modelliert

@nicht-modelliert p32/abs1/satz1: Grundsatz der Beitragsdauer, die Monatsgrenzen stehen in `beitragsbeginn` und `beitragsende`
@nicht-modelliert p32/abs3/satz2: Ermessen des Trägers, auf die Beiträge zu verzichten oder sie rückzuerstatten
@nicht-modelliert p32/abs4: Keine Formalversicherung durch die verlängerte Beitragspflicht, ohne eigene Folge für die Beiträge
@nicht-modelliert p33/abs2/satz2: Einzahlung auf Gefahr und Kosten des Schuldners
@nicht-modelliert p33/abs2/satz3: Einheitliche Schuld der Beiträge zur Kranken-, Pensions- und Unfallversicherung
@nicht-modelliert p33/abs3/satz2: Pflicht zur Einzahlung zum Fälligkeitstermin, keine eigene Folge
@nicht-modelliert p33/abs4: Verweis: Eintreibung, Haftung, Verjährung und Rückforderung gelten auch für Zuschläge und Kostenersätze
@nicht-modelliert p33b/abs1/satz3: Verweis auf die Zählung der Monate nach § 33c Abs 2
@nicht-modelliert p33c/abs4/satz2: Ersatzanspruch zwischen den Trägern, ohne Folge für die Versicherten

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32 bis 33d BSVG (Beitragsmonate, Quartalsvorschreibung, Fälligkeit, Differenzbeitragsgrundlagen, Erstattungen), VwGH 2008/08/0271, Ra 2017/08/0084 | `quartals_termine`, `abmeldung_hoechstens_drei`, `beginn_fuenfzehnter`, `erstattung_bsvg_beispiel`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Faelligkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 32: Beitragsmonate -/

/-- Ein Kalendermonat als Zahl (Jahr mal 12 plus Monat minus 1). -/
def monatsIndex (jahr monat : Nat) : Nat := jahr * 12 + (monat - 1)

/-- § 32 Abs 1 Satz 2 und 3: Erster Beitragsmonat bei Beginn der Pflichtversicherung: bis zum 15. der Monat selbst, sonst der
    folgende.
    @key p32/abs1/satz2
    @key p32/abs1/satz3 -/
def beitragsbeginn (beginn : Datum) : Nat :=
  if beginn.tag ≤ 15 then monatsIndex beginn.jahr beginn.monat else monatsIndex beginn.jahr beginn.monat + 1

/-- § 32 Abs 1 Satz 2 und 4: Letzter Beitragsmonat bei Ende: nach dem 15. der Monat selbst, sonst der vorangegangene.
    @key p32/abs1/satz4 -/
def beitragsende (ende : Datum) : Nat :=
  if 15 < ende.tag then monatsIndex ende.jahr ende.monat else monatsIndex ende.jahr ende.monat - 1

/-- § 32 Abs 2: Für die Weiter- und Selbstversicherung gilt Abs 1, außer im Monat des Beginns oder Endes wird der Beitrag zur
    Pflichtversicherung fällig; dann sagt der Satz nur „es sei denn“ (offen).
    @key p32/abs2 -/
def weiterBeitragsmonat (pflichtBeitragImMonatFaellig : Bool) (monatNachAbs1 : Nat) : Option Nat :=
  if pflichtBeitragImMonatFaellig then none else some monatNachAbs1

/-- § 32 Abs 3 Satz 1: Bei fehlender oder verspäteter Abmeldung bis zum Ende des Monats der Abmeldung oder der Kenntnis des
    Trägers, höchstens des dritten Monats nach dem Ende der Versicherung (`endeMonat`, Monatsindizes).
    @key p32/abs3/satz1 -/
def verlaengertBis (endeMonat kenntnisMonat : Nat) : Nat := min (max endeMonat kenntnisMonat) (endeMonat + 3)

/-! ## § 33: Vorschreibung, Fälligkeit, Schuldner -/

/-- § 33 Abs 1 Satz 1 und 2: Fälligkeit der Quartalsbeiträge: Ablauf des Monats nach dem Vorschreibezeitraum (Quartal `q`).
    @key p33/abs1/satz1
    @key p33/abs1/satz2 -/
def quartalsFaellig (jahr q : Nat) : Datum :=
  if q = 4 then ⟨jahr + 1, 1, 31⟩ else ⟨jahr, 3 * q + 1, Datum.tageImMonat jahr (3 * q + 1)⟩

/-- § 33 Abs 1 Satz 3: Halbjährliche oder jährliche Vorschreibung darf die Satzung nur für die nach § 3 Abs 1 Z 1
    Pflichtversicherten vorsehen, wenn sie der Vereinfachung dient und mit den Interessen vereinbar ist.
    @key p33/abs1/satz3 -/
def laengererZeitraumZulaessig (nurUnfallversichertNachZ1 : Bool) (vereinfacht vereinbar : Wertung) : Wertung :=
  if nurUnfallversichertNachZ1 then Wertung.und vereinfacht vereinbar else .nein

/-- § 33 Abs 1 Satz 4: Aus der nachträglichen Feststellung der Einkünfte durch ein Finanzamt: Ablauf des der Vorschreibung
    folgenden Monats. Auch §§ 33a Abs 2 und 33b Abs 4 Satz 1.
    @key p33/abs1/satz4
    @key p33a/abs2
    @key p33b/abs4/satz1 -/
def faelligFolgemonat (vorschreibung : Datum) : Datum :=
  if vorschreibung.monat = 12 then ⟨vorschreibung.jahr + 1, 1, 31⟩
  else ⟨vorschreibung.jahr, vorschreibung.monat + 1, Datum.tageImMonat vorschreibung.jahr (vorschreibung.monat + 1)⟩

/-- § 33 Abs 1 Satz 5: Einnahmen aus Tätigkeiten nach § 2 Abs 1 Z 1 letzter Satz: Ende des Monats der Vorschreibung.
    @key p33/abs1/satz5 -/
def nebentaetigkeitFaellig (vorschreibung : Datum) : Datum :=
  ⟨vorschreibung.jahr, vorschreibung.monat, Datum.tageImMonat vorschreibung.jahr vorschreibung.monat⟩

/-- § 33 Abs 1 Satz 6: Vorschreibung spätestens mit der dritten Quartalsvorschreibung des Folgejahres, also fällig am 31.
    Oktober des Folgejahres.
    @key p33/abs1/satz6 -/
def vorschreibungSpaetestensFaellig (beitragsjahr : Nat) : Datum := quartalsFaellig (beitragsjahr + 1) 3

/-- Wer die Beiträge nach § 33 Abs 1 schuldet. -/
inductive Schuldner where
  | betriebsfuehrer
  | gesellschafter
  | verlassenschaft
  deriving DecidableEq, Repr

/-- § 33 Abs 2 Satz 1: Die Betriebsführer zur ungeteilten Hand; bei Pflichtversicherung nach § 2 Abs 1 Z 1a die unbeschränkt
    haftenden Gesellschafter; in den Fällen der §§ 2 Abs 5 und 3 Abs 3 die Verlassenschaft.
    @key p33/abs2/satz1 -/
def schuldner (nachZ1a fortgefuehrtNachTod : Bool) : Schuldner :=
  if fortgefuehrtNachTod then .verlassenschaft else if nachZ1a then .gesellschafter else .betriebsfuehrer

/-- § 33 Abs 2 Satz 4: Zahlung auf den jeweils ältesten Rückstand (`GSVG.Faelligkeit.anrechnen`; die anteilige Verteilung
    auf die Versicherungszweige ist nicht gerechnet).
    @key p33/abs2/satz4 -/
def anrechnen (rueckstaende : List Nat) (zahlung : Nat) : List Nat := GSVG.Faelligkeit.anrechnen rueckstaende zahlung

/-- § 33 Abs 3 Satz 1: Beiträge zur Weiter- und Selbstversicherung sind zu Beginn jedes Kalendermonats fällig.
    @key p33/abs3/satz1 -/
def weiterFaellig (jahr monat : Nat) : Datum := ⟨jahr, monat, 1⟩

/-- § 33 Abs 3a: Bezieher einer beitragspflichtigen ausländischen Rente schulden die Beiträge nach § 26a Abs 4 und 5 selbst.
    @key p33/abs3a -/
def auslandsRenteSchuldetSelbst (e : GSVG.BeitraegeWeitere.Einhebung) : Nat := GSVG.BeitraegeWeitere.schuldetSelbst e

/-! ## §§ 33a und 33b: Differenzbeitragsgrundlagen -/

/-- §§ 33a Abs 1 und 33b Abs 1 und 2: Sich deckende Monate zählen einmal (§ 33c Abs 2).
    @key p33c/abs2 -/
def monateEinmal (bsvg andere : List Nat) : Nat := GSVG.Mehrfachversicherung.monateVereint bsvg andere

/-- § 33a Abs 1: In der Pensionsversicherung, neben ASVG, GSVG oder FSVG: Grundlage höchstens so hoch, dass die Summe die
    monatlichen Höchstbeitragsgrundlagen nach § 23 Abs 9 lit a (`hbg`) nicht überschreitet.
    @key p33a/abs1/satz1
    @key p33a/abs1/z1
    @key p33a/abs1/z2
    @key p33a/abs1/s1 -/
def differenzPv (neben : Bool) (monate hbg andere eigene : Nat) : Nat :=
  GSVG.Mehrfachversicherung.differenzPv neben monate hbg andere eigene

/-- § 33b Abs 1 und 2: In der Krankenversicherung, neben einer anderen Krankenversicherung oder einer Pension oder B-KUVG-
    Leistung, mit der Höchstbeitragsgrundlage nach § 48 GSVG (`hbg`).
    @key p33b/abs1/satz1
    @key p33b/abs2 -/
def differenzKv (nebenKv pensionOderLeistung : Bool) (monate hbg andere eigene : Nat) : Nat :=
  GSVG.Mehrfachversicherung.differenzKv nebenKv pensionOderLeistung monate hbg andere eigene

/-- § 33b Abs 1 Satz 2: Die vorläufige Festsetzung bleibt zulässig, wenn die Voraussetzungen erst nach dem Beitragsjahr
    feststellbar sind, solange die Summe nicht endgültig feststeht; sonst schweigt der Satz.
    @key p33b/abs1/satz2 -/
def vorlaeufigeFestsetzungZulaessig (erstNachBeitragsjahr endgueltigFeststellbar : Bool) : Wertung :=
  GSVG.Mehrfachversicherung.vorlaeufigeFestsetzungZulaessig erstNachBeitragsjahr endgueltigFeststellbar

/-- § 33b Abs 3: Steht die Summe fest, wird die endgültige Differenzbeitragsgrundlage wie in Abs 1 gebildet.
    @key p33b/abs3 -/
def endgueltigeDifferenz (summeSteht : Bool) (monate hbg andere eigene : Nat) : Option Nat :=
  GSVG.Mehrfachversicherung.endgueltigeDifferenz summeSteht monate hbg andere eigene

/-- § 33b Abs 4 Satz 2: Übersteigt die vorläufige die endgültige Grundlage, werden die Beitragsteile der versicherten Person
    (6,8 %) vergütet.
    @key p33b/abs4/satz2 -/
def verguetungKv (vorlaeufig endgueltig : Nat) : Nat :=
  GSVG.Mehrfachversicherung.verguetung vorlaeufig endgueltig GSVG.Beitrag.kvSelbst

/-! ## § 33c: Erstattung in der Krankenversicherung -/

/-- § 33c Abs 1 und 5: Der auf die versicherte Person entfallende Beitragsteil (`satzBp`) vom Betrag über der Summe der
    monatlichen Höchstbeitragsgrundlagen, in Zehntausendstel Cent; nur, wenn sie nach dem BSVG beitragspflichtig war
    (sonst § 70 ASVG).
    @key p33c/abs1
    @key p33c/abs5 -/
def erstattung (nachBsvgBeitragspflichtig : Bool) (monate hbg summeAllerGrundlagen satzBp : Nat) : Nat :=
  if nachBsvgBeitragspflichtig then GSVG.Mehrfachversicherung.erstattung monate hbg summeAllerGrundlagen satzBp else 0

/-- § 33c Abs 3: Bis 30. Juni des Jahres nach der gänzlichen Entrichtung.
    @key p33c/abs3 -/
def erstattungBis (jahrEntrichtet : Nat) : Datum := GSVG.Mehrfachversicherung.erstattungBis jahrEntrichtet

/-- § 33c Abs 4 Satz 1: Aufteilung nach dem Verhältnis der Grundlagen eines Gesetzes (`teil`) zur Summe (`summe`),
    abgerundet (Rundung ist Annahme); bei Summe 0 nichts.
    @key p33c/abs4/satz1 -/
def aufteilung (betrag teil summe : Nat) : Nat := betrag * teil / summe

/-! ## § 33d: Erstattung von Beiträgen für Schul- und Studienzeiten -/

/-- § 33d Abs 1 Satz 1 und Abs 2: Erstattet werden die Beiträge, soweit die Ersatzzeiten nicht wirksam werden
    (`unwirksamBetrag`); Beiträge für Hochschulzeiten gehen vor.
    @key p33d/abs1/satz1
    @key p33d/abs2 -/
def erstattungZeiten (hochschul andere unwirksamBetrag : Nat) : Nat × Nat :=
  GSVG.BeitraegeWeitere.erstattung33a hochschul andere unwirksamBetrag

/-- § 33d Abs 1 Satz 2: Von Amts wegen innerhalb eines Jahres nach Rechtskraft der Zuerkennung der Leistung.
    @key p33d/abs1/satz2 -/
def erstattungZeitenBis (rechtskraft : Datum) : Datum := GSVG.BeitraegeWeitere.erstattungsFristEnde rechtskraft

/-- § 33d Abs 3 Satz 1: Aufwertung mit dem Faktor nach § 108 Abs 4 ASVG (Tausendstel).
    @key p33d/abs3/satz1 -/
def aufgewertetMal1000 (beitrag faktorMal1000 : Nat) : Nat := GSVG.BeitraegeWeitere.aufgewertetMal1000 beitrag faktorMal1000

/-- § 33d Abs 3 Satz 2: Mit der Erstattung erlöschen die Ansprüche.
    @key p33d/abs3/satz2 -/
def anspruchBleibt (erstattet : Bool) : Bool := GSVG.BeitraegeWeitere.anspruchBleibt erstattet

/-! ## Sätze -/

/-- Befund: Die Quartalsbeiträge sind am 30. April, 31. Juli, 31. Oktober und 31. Jänner fällig. -/
theorem quartals_termine :
    quartalsFaellig 2026 1 = ⟨2026, 4, 30⟩ ∧ quartalsFaellig 2026 2 = ⟨2026, 7, 31⟩ ∧
    quartalsFaellig 2026 3 = ⟨2026, 10, 31⟩ ∧ quartalsFaellig 2026 4 = ⟨2027, 1, 31⟩ ∧
    vorschreibungSpaetestensFaellig 2026 = ⟨2027, 10, 31⟩ := by
  decide

/-- Befund: Beginn bis zum 15. zählt den Monat, ab dem 16. nicht; Ende am 15. zählt ihn nicht, ab dem 16. schon. -/
theorem beginn_fuenfzehnter :
    beitragsbeginn ⟨2026, 3, 15⟩ = monatsIndex 2026 3 ∧ beitragsbeginn ⟨2026, 3, 16⟩ = monatsIndex 2026 4 ∧
    beitragsbeginn ⟨2026, 12, 16⟩ = monatsIndex 2027 1 ∧ beitragsende ⟨2026, 3, 15⟩ = monatsIndex 2026 2 ∧
    beitragsende ⟨2026, 3, 16⟩ = monatsIndex 2026 3 ∧ beitragsende ⟨2026, 1, 10⟩ = monatsIndex 2025 12 := by
  decide

/-- Befund: Ohne Abmeldung läuft die Beitragspflicht höchstens drei Monate über das Ende hinaus. -/
theorem abmeldung_hoechstens_drei (ende kenntnis : Nat) : verlaengertBis ende kenntnis ≤ ende + 3 := by
  simp only [verlaengertBis]; omega

/-- Befund: Erstattet wird nur der Überschuss; wer nicht nach dem BSVG beitragspflichtig war, erhält hier nichts. -/
theorem erstattung_bsvg_beispiel :
    erstattung true 12 800000 9700000 680 = 68000000 ∧ erstattung true 12 800000 9600000 680 = 0 ∧
    erstattung false 12 800000 9700000 680 = 0 ∧ erstattungBis 2026 = ⟨2027, 6, 30⟩ ∧
    aufteilung 1000 1 4 = 250 ∧ aufteilung 1000 1 0 = 0 := by
  decide

/-- Beispiele zu §§ 32 und 33. -/
example :
    weiterBeitragsmonat true 5 = none ∧ weiterBeitragsmonat false 5 = some 5 ∧ verlaengertBis 100 100 = 100 ∧
    verlaengertBis 100 102 = 102 ∧ verlaengertBis 100 110 = 103 ∧ verlaengertBis 100 90 = 100 ∧
    laengererZeitraumZulaessig true .ja .ja = .ja ∧ laengererZeitraumZulaessig true .ja .nein = .nein ∧
    laengererZeitraumZulaessig false .ja .ja = .nein ∧ faelligFolgemonat ⟨2026, 1, 20⟩ = ⟨2026, 2, 28⟩ ∧
    faelligFolgemonat ⟨2026, 12, 5⟩ = ⟨2027, 1, 31⟩ ∧ nebentaetigkeitFaellig ⟨2028, 2, 3⟩ = ⟨2028, 2, 29⟩ ∧
    schuldner false false = .betriebsfuehrer ∧ schuldner true false = .gesellschafter ∧
    schuldner true true = .verlassenschaft ∧ anrechnen [100, 50] 120 = [0, 30] ∧ weiterFaellig 2026 5 = ⟨2026, 5, 1⟩ ∧
    auslandsRenteSchuldetSelbst ⟨100, 30⟩ = 30 := by
  decide

/-- Beispiele zu §§ 33a, 33b und 33d. -/
example :
    monateEinmal [1, 2, 3] [2, 3, 4] = 4 ∧ differenzPv true 12 800000 9000000 1000000 = 600000 ∧
    differenzPv false 12 800000 9000000 1000000 = 1000000 ∧ differenzKv true false 12 800000 9600000 1000000 = 0 ∧
    differenzKv false true 12 800000 9000000 100000 = 100000 ∧ differenzKv false false 12 800000 9600000 5 = 5 ∧
    vorlaeufigeFestsetzungZulaessig true false = .ja ∧ vorlaeufigeFestsetzungZulaessig true true = .offen ∧
    endgueltigeDifferenz false 1 1 1 1 = none ∧ endgueltigeDifferenz true 12 800000 9000000 1000000 = some 600000 ∧
    verguetungKv 200000 100000 = 6800 ∧ erstattungZeiten 100 200 150 = (100, 50) ∧
    erstattungZeitenBis ⟨2026, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ aufgewertetMal1000 100 1100 = 110000 ∧
    anspruchBleibt true = false ∧ anspruchBleibt false = true := by
  decide

/-- Monatsindex und Aufteilung mit Zahlen. -/
example : monatsIndex 2026 3 = 24314 ∧ aufteilung 1000 3 4 = 750 := by decide

end AustrianLawLean.BSVG.Faelligkeit
