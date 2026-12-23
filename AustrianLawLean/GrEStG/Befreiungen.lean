import AustrianLawLean.GrEStG.Steuer
import AustrianLawLean.GrEStG.Uebergang

/-!
# Grunderwerbsteuer: Befreiungen nach § 3 Abs 1 Z 1, 3 bis 6, 8 und 9 GrEStG

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 3 (`NOR40269927`), § 18
(`NOR40273550`). Ältere Fassungen des § 3: 2002 (`NOR40019037`), 2014 (`NOR40162263`), 2016 (`NOR40178349`), 2024 (`NOR40254509`).

Zitate:
* **§ 3 Abs 1 Z 1 lit a und b GrEStG:** „Von der Besteuerung sind ausgenommen: 1. a) der Erwerb eines Grundstückes, wenn der für die Berechnung der
  Steuer maßgebende Wert 1 100 Euro nicht übersteigt oder b) der Erwerb eines Grundstückes gemäß § 13 des Liegenschaftsteilungsgesetzes, BGBl. Nr.
  3/1930 in der geltenden Fassung, wenn der für die Berechnung der Steuer maßgebende Wert 2 000 Euro nicht übersteigt,“
* **§ 3 Abs 1 Z 3 GrEStG:** „der unentgeltliche Erwerb eines Grundstückes durch Körperschaften, Körperschaften öffentlichen Rechtes,
  Personenvereinigungen oder Vermögensmassen, die der Förderung gemeinnütziger, mildtätiger oder kirchlicher Zwecke nach Maßgabe der §§ 34 bis 47
  BAO in der jeweils geltenden Fassung dienen.“
* **§ 3 Abs 1 Z 4 GrEStG:** „Der Erwerb eines land- und forstwirtschaftlichen Grundstückes im Rahmen eines Zusammenlegungs- oder
  Flurbereinigungsverfahrens im Sinne der jeweiligen Landesgesetze, soweit sie den Vorschriften des Flurverfassungs-Grundsatzgesetzes 1951, BGBl. Nr.
  103/1951 in der Fassung des Bundesgesetzes BGBl. I Nr. 189/2013 entsprechen.“
* **§ 3 Abs 1 Z 5 GrEStG:** „bei behördlichen Maßnahmen zur besseren Gestaltung von Bauland der Erwerb eines Grundstückes nach den für die bessere
  Gestaltung von Bauland geltenden Vorschriften,“
* **§ 3 Abs 1 Z 6 GrEStG:** „der Erwerb eines Grundstückes durch einen fremden Staat für Zwecke seiner ausländischen Vertretungsbehörden, soweit
  Gegenseitigkeit gewährleistet ist.“
* **§ 3 Abs 1 Z 8 und 9 GrEStG:** „der Erwerb eines Grundstückes infolge eines behördlichen Eingriffs oder aufgrund eines Rechtsgeschäftes zur
  Vermeidung eines solchen nachweisbar unmittelbar drohenden Eingriffs,“ und „Zuwendungen öffentlich-rechtlicher Körperschaften.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: die VwGH-Rechtssätze zu „GrEStG 1987 §3“ (49 Treffer) und die VfGH-Rechtssätze (3 Treffer), alle geholt. Die
Rechtssätze zu Z 5 und Z 8 beziehen sich meist auf die damalige Fassung mit denselben Worten.
* VwGH 2007/16/0139 (ECLI:AT:VWGH:2008:2007160139.X03): Z 5 verlangt, dass der Erwerb unmittelbare Folge der behördlich verfügten Maßnahme ist;
  Rechtssätze X06 und X07 desselben Akts: behördliche Befehlsgewalt, ohne Ausweichmöglichkeit.
* VwGH 2006/16/0006 (ECLI:AT:VWGH:2006:2006160006.X01): Eine freiwillige Vereinbarung ist keine behördliche Maßnahme.
* VwGH 19. 3. 2021, Ro 2019/13/0022 (ECLI:AT:VWGH:2021:RO2019130022.J01): entschieden zu § 30 Abs 2 Z 4 EStG 1988; zu § 3 Abs 1 Z 5 GrEStG
  nur vergleichend: Dessen Wortlaut verlangt eine Maßnahme »nach den für die bessere Gestaltung von Bauland geltenden Vorschriften«.
* VwGH 89/16/0207 (ECLI:AT:VWGH:1990:1989160207.X02): Z 4 setzt einen Zusammenlegungsbescheid voraus (frühere Fassung, gleicher Gedanke).

## Befunde

* **Die Freigrenze ist keine Freibetragsregel (`freigrenze_alles_oder_nichts`):** Über 1 100 Euro wird der ganze Wert besteuert.
* **Die Gegenseitigkeit deckt nur ihren Teil (`fremder_staat_soweit`).**

**Annahmen:** Die Voraussetzungen, die eine Beurteilung sind (Förderung gemeinnütziger Zwecke nach §§ 34 ff BAO, behördliche Maßnahme,
Landesgesetze entsprechen dem Grundsatzgesetz, unmittelbar drohender Eingriff), sind Wertungen. Beträge in Cent. Vor dem jeweiligen Stichtag
antwortet die Funktion nicht (`none`); die frühere Rechtslage ist nur genannt, nicht gerechnet. Der Wortlaut der Z 5 und 6 ist ab 2002 gelesen
und gleich, Z 8 und 9 ab 1. Juni 2014 (§ 18 Abs 2m); Z 3 ab 1. Jänner 2016 (§ 18 Abs 2q; die Wörter »Körperschaften öffentlichen Rechtes« stehen erst in
der Fassung ab 2024, werden hier auch früher unter »Körperschaften« gelesen).

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026: siehe Paketbericht `reviews/2026-12-23-grestg-paket-2.md`.

## Nicht modelliert

* Die Gemeinnützigkeit nach §§ 34 bis 47 BAO selbst (Wertung).
* Z 3 bei teilentgeltlichem Erwerb: ob der unentgeltliche Teil befreit ist, sagt der Text nicht; offen.
* Z 4 vor 2020 (Verfahren nach dem Grundsatzgesetz selbst), Z 3 vor 2016, die frühere Z 3 (Nachlassteilung, § 18 Abs 2g) und die aufgehobene
  Befreiung nach Z 2 alt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Abs 1 Z 1, 3 bis 6, 8 und 9 GrEStG (Freigrenze, gemeinnützige Körperschaft, Flurbereinigung, Bauland, fremder Staat, behördlicher Eingriff, Körperschaften), § 18 | `freigrenze_alles_oder_nichts`, `fremder_staat_soweit`, `eingriff_braucht_nachweis`

namespace AustrianLawLean.GrEStG.Befreiungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GrEStG.Uebergang (Fall neu)
open AustrianLawLean.GrEStG.Steuer (Entgeltlichkeit)

private def nurSchuld (d : Datum) : Fall := ⟨none, some d, none, none, none⟩

/-- § 3 Abs 1 Z 1: Ist der Erwerb wegen der Freigrenze ausgenommen? Lit a bis 1 100 Euro (Wortlaut ab den 2002 verwirklichten Vorgängen, § 18 Abs 2d),
    lit b bis 2 000 Euro für Erwerbe nach § 13 LiegTeilG mit Entstehung ab 2013 (§ 18 Abs 2k). `wert` ist der maßgebende Wert in Cent; `none`: vor 2002
    nicht gerechnet.
    @key 10004531/p3/abs1/satz1, 10004531/p3/abs1/z1/lita, 10004531/p3/abs1/z1/litb -/
def freigrenze (liegTeilG13 : Bool) (wert : Nat) (verwirklicht steuerschuld : Datum) : Option Bool :=
  if Datum.lt verwirklicht (Uebergang.stichtag .freigrenze2002) then none
  else some (decide (wert ≤ 110000) ||
    (liegTeilG13 && !Datum.lt steuerschuld (Uebergang.stichtag .erklaerung2013) && decide (wert ≤ 200000)))

/-- Befund: Ein Wert über der Grenze wird ganz besteuert, ein Wert bis zur Grenze gar nicht; die Grenze selbst ist noch befreit. Das Ergebnis deckt sich
    mit der Freigrenze im Stufentarif (`Steuer.betrag`). -/
theorem freigrenze_alles_oder_nichts :
    freigrenze false 110000 ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = some true ∧ freigrenze false 110001 ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = some false ∧
    freigrenze true 200000 ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = some true ∧ freigrenze true 200001 ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = some false ∧
    freigrenze true 150000 ⟨2012, 1, 1⟩ ⟨2012, 12, 31⟩ = some false ∧ freigrenze true 150000 ⟨2012, 1, 1⟩ ⟨2013, 1, 1⟩ = some true ∧
    freigrenze false 100 ⟨2001, 12, 31⟩ ⟨2002, 1, 1⟩ = none ∧
    Steuer.betrag ⟨0, 110000, .sonstige, 0⟩ = 0 ∧ Steuer.betrag ⟨0, 110001, .sonstige, 0⟩ ≠ 0 := by
  decide

/-- Wer erwirbt (für die Z 3 und 9). -/
inductive Erwerber where
  | natuerlichePerson
  /-- Körperschaft, Körperschaft öffentlichen Rechtes, Personenvereinigung oder Vermögensmasse. -/
  | koerperschaftVereinigungVermoegensmasse
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 3: der unentgeltliche Erwerb durch eine gemeinnützige, mildtätige oder kirchliche Körperschaft; `foerderung` ist die Beurteilung nach
    §§ 34 bis 47 BAO. `none`: vor 2016 nicht gerechnet. Ein teilentgeltlicher Erwerb bleibt offen.
    @key 10004531/p3/abs1/z3 -/
def gemeinnuetzig (wer : Erwerber) (e : Entgeltlichkeit) (foerderung : Wertung) (steuerschuld : Datum) : Option Wertung :=
  if neu .gemeinnuetzigkeit2016 (nurSchuld steuerschuld) ≠ some true then none
  else some (match wer, e with
    | .natuerlichePerson, _ => .nein
    | _, .entgeltlich => .nein
    | _, .teilentgeltlich => Wertung.und foerderung .offen
    | _, .unentgeltlich => foerderung)

/-- § 3 Abs 1 Z 4: Zusammenlegungs- oder Flurbereinigungsverfahren nach den Landesgesetzen (Entstehung ab 2020, § 18 Abs 2t).
    @key 10004531/p3/abs1/z4 -/
def flurbereinigung (landUndForstwirtschaftlich imZusammenlegungsOderFlurbereinigungsverfahren : Bool) (landesgesetzEntspricht : Wertung)
    (steuerschuld : Datum) : Option Wertung :=
  if neu .befreiungZ4ab2020 (nurSchuld steuerschuld) ≠ some true then none
  else some (Wertung.und (.ofBool (landUndForstwirtschaftlich && imZusammenlegungsOderFlurbereinigungsverfahren)) landesgesetzEntspricht)

/-- § 3 Abs 1 Z 5: Erwerb nach den Vorschriften zur besseren Gestaltung von Bauland als unmittelbare Folge einer behördlichen Maßnahme (VwGH
    2007/16/0139).
    @key 10004531/p3/abs1/z5 -/
def bauland (behoerdlicheMassnahme nachBaulandVorschriften unmittelbareFolge : Wertung) : Wertung :=
  Wertung.und behoerdlicheMassnahme (Wertung.und nachBaulandVorschriften unmittelbareFolge)

/-- § 3 Abs 1 Z 6: Der befreite Teil des Werts (Cent) beim Erwerb durch einen fremden Staat für seine Vertretungsbehörden: soweit die Gegenseitigkeit
    gewährleistet ist. `gegenseitigWert` ist der durch Gegenseitigkeit gedeckte Teil, `none`: nicht bekannt.
    @key 10004531/p3/abs1/z6 -/
def fremderStaatBefreiterWert (fuerVertretungsbehoerden : Bool) (wert : Nat) (gegenseitigWert : Option Nat) : Option Nat :=
  if !fuerVertretungsbehoerden then some 0 else gegenseitigWert.map (min wert)

/-- Befund: Befreit ist höchstens der Wert, höchstens der gedeckte Teil; ohne Zweck für die Vertretung nichts; unbekannte Gegenseitigkeit bleibt
    unbekannt. -/
theorem fremder_staat_soweit :
    fremderStaatBefreiterWert true 1000 (some 600) = some 600 ∧ fremderStaatBefreiterWert true 1000 (some 1500) = some 1000 ∧
    fremderStaatBefreiterWert false 1000 (some 600) = some 0 ∧ fremderStaatBefreiterWert true 1000 none = none := by
  decide

/-- § 3 Abs 1 Z 8: behördlicher Eingriff, oder Rechtsgeschäft zur Vermeidung eines nachweisbar unmittelbar drohenden Eingriffs; Wortlaut ab dem
    1. Juni 2014 (§ 18 Abs 2m).
    @key 10004531/p3/abs1/z8 -/
def behoerdlicherEingriff (infolgeEingriff rechtsgeschaeftZurVermeidung unmittelbarDrohend nachweisbar : Wertung) (steuerschuld : Datum) :
    Option Wertung :=
  if neu .reform2014 (nurSchuld steuerschuld) ≠ some true then none
  else some (Wertung.oder infolgeEingriff (Wertung.und rechtsgeschaeftZurVermeidung (Wertung.und unmittelbarDrohend nachweisbar)))

/-- § 3 Abs 1 Z 9: Zuwendungen öffentlich-rechtlicher Körperschaften; ob eine Zuwendung vorliegt, ist eine Beurteilung. Wortlaut ab 1. Juni 2014.
    @key 10004531/p3/abs1/z9 -/
def oeffentlicheZuwendung (vonOeffentlichRechtlicherKoerperschaft : Bool) (zuwendung : Wertung) (steuerschuld : Datum) : Option Wertung :=
  if neu .reform2014 (nurSchuld steuerschuld) ≠ some true then none
  else some (Wertung.und (.ofBool vonOeffentlichRechtlicherKoerperschaft) zuwendung)

/-- Befund (Z 8): Zur Vermeidung genügt ein bloß befürchteter Eingriff nicht; der Nachweis gehört dazu. -/
theorem eingriff_braucht_nachweis :
    behoerdlicherEingriff .nein .ja .ja .nein ⟨2026, 1, 1⟩ = some .nein ∧
    behoerdlicherEingriff .nein .ja .nein .ja ⟨2026, 1, 1⟩ = some .nein ∧
    behoerdlicherEingriff .nein .ja .ja .ja ⟨2026, 1, 1⟩ = some .ja ∧
    behoerdlicherEingriff .ja .nein .nein .nein ⟨2026, 1, 1⟩ = some .ja ∧
    behoerdlicherEingriff .nein .ja .ja .offen ⟨2026, 1, 1⟩ = some .offen := by
  decide

/-- Nicht-Leerheit mit Grenztagen: Z 3 (31. 12. 2015 / 1. 1. 2016), Z 4 (31. 12. 2019 / 1. 1. 2020), Z 5, Z 8 und 9 (31. 5. / 1. 6. 2014). -/
theorem grestg_befreiungen_beispiele :
    gemeinnuetzig .koerperschaftVereinigungVermoegensmasse .unentgeltlich .ja ⟨2015, 12, 31⟩ = none ∧
    gemeinnuetzig .koerperschaftVereinigungVermoegensmasse .unentgeltlich .ja ⟨2016, 1, 1⟩ = some .ja ∧
    gemeinnuetzig .koerperschaftVereinigungVermoegensmasse .entgeltlich .ja ⟨2026, 1, 1⟩ = some .nein ∧
    gemeinnuetzig .koerperschaftVereinigungVermoegensmasse .teilentgeltlich .ja ⟨2026, 1, 1⟩ = some .offen ∧
    gemeinnuetzig .koerperschaftVereinigungVermoegensmasse .teilentgeltlich .nein ⟨2026, 1, 1⟩ = some .nein ∧
    gemeinnuetzig .natuerlichePerson .unentgeltlich .ja ⟨2026, 1, 1⟩ = some .nein ∧
    flurbereinigung true true .ja ⟨2019, 12, 31⟩ = none ∧ flurbereinigung true true .ja ⟨2020, 1, 1⟩ = some .ja ∧
    flurbereinigung false true .ja ⟨2026, 1, 1⟩ = some .nein ∧ flurbereinigung true false .ja ⟨2026, 1, 1⟩ = some .nein ∧
    flurbereinigung true true .offen ⟨2026, 1, 1⟩ = some .offen ∧
    bauland .ja .ja .ja = .ja ∧ bauland .nein .ja .ja = .nein ∧ bauland .ja .nein .ja = .nein ∧ bauland .ja .ja .nein = .nein ∧
    oeffentlicheZuwendung true .ja ⟨2014, 5, 31⟩ = none ∧ oeffentlicheZuwendung true .ja ⟨2014, 6, 1⟩ = some .ja ∧
    oeffentlicheZuwendung false .ja ⟨2026, 1, 1⟩ = some .nein := by
  decide

/-- Grenztag der Freigrenze: Die am 1. Jänner 2002 verwirklichten Erwerbe sind schon erfasst. -/
theorem grestg_freigrenze_stichtag :
    freigrenze false 110000 ⟨2002, 1, 1⟩ ⟨2002, 1, 1⟩ = some true := by
  decide

end AustrianLawLean.GrEStG.Befreiungen
