import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Witwen- und Witwerpension, Ausmaß und Aufschub (§§ 257, 258, 261, 261c ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 257 (`NOR40121031`), § 258
(`NOR40264355`), § 261 (`NOR40218687`), § 261c (`NOR40275021`). § 258 gilt in dieser Fassung seit 20. Juli 2024, § 261c seit 1. Jänner 2026. § 259 wendet die §§ 258, 264 und
265 sinngemäß auf eingetragene Partner an; das Modell rechnet Ehen. Geburtsjahrgänge ab 1955 haben eine Pension mit Pensionskonto (APG,
`APG.Pensionskonto`); § 261 ist vor allem für die älteren Jahrgänge und als Rechengröße für die Anteilspension (§ 254) von Bedeutung.

Zitate:
* **§ 257 ASVG:** „Für diese Leistungen gilt die Wartezeit jedenfalls als erfüllt, wenn der Versicherte bis zum Tod Anspruch auf Pension
  aus der Pensionsversicherung hatte.“
* **§ 258 Abs 2 ASVG:** „Die Pension nach Abs. 1 gebührt bis zum Ablauf von 30 Kalendermonaten nach dem Letzten des Monats des Todes“
  „das 35. Lebensjahr noch nicht vollendet hat, es wäre denn, daß die Ehe mindestens zehn Jahre gedauert hat;“ „es wäre denn, daß die Ehe
  zwei Jahre gedauert hat.“ „wurde die Weitergewährung der Pension spätestens innerhalb von drei Monaten nach deren Wegfall beantragt“
* **§ 258 Abs 3 ASVG:** „wenn in der Ehe ein Kind oder vor der Eheschließung ein gemeinsames Kind geboren wurde“
* **§ 258 Abs 4 ASVG:** „regelmäßig zur Deckung des Unterhaltsbedarfs ab einem Zeitpunkt nach der Rechtskraft der Scheidung bis zu seinem
  (ihrem) Tod, mindestens während der Dauer des letzten Jahres vor seinem (ihrem) Tod, wenn die Ehe mindestens zehn Jahre gedauert hat,“
* **§ 261 Abs 2 ASVG:** „Für je zwölf Versicherungsmonate gebühren 1,78 Steigerungspunkte.“
* **§ 261 Abs 4 ASVG:** „Das Höchstausmaß der Verminderung beträgt 15% der genannten Leistung.“ „so beträgt das Höchstausmaß der
  Verminderung 13,8% der Leistung.“
* **§ 261c Abs 1 ASVG:** „eine Erhöhung um 5,1% der nach § 261 errechneten Leistung.“ „darf höchstens 94,28% der höchsten zur Anwendung
  kommenden Bemessungsgrundlage“
* **§ 607 Abs 15 ASVG** (zu § 261 Abs 2): Für Stichtage 2004 bis 2008 ersetzen 1,96, 1,92, 1,88, 1,84 und 1,80 Steigerungspunkte die 1,78
  (sinngemäße Wiedergabe).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §258‘: 56 Treffer, die ersten zehn gelesen). Zu §§ 261 und 261c nicht abgefragt,
VwGH und VfGH nicht abgefragt.
* **OGH RS0085271** (`ECLI:AT:OGH0002:1987:RS0085271`): »Die Aufzählung der Rechtstitel in § 258 Abs 4 ASVG ist taxativ.«
* **OGH RS0085196** (`ECLI:AT:OGH0002:1988:RS0085196`): »Die Unterhaltshöhe muss aus dem Titel bestimmt oder leicht bestimmbar (§ 10a EO) hervorgehen.«
* **OGH RS0117014** (`ECLI:AT:OGH0002:2002:RS0117014`): »Daraus folgt, dass eine befristete Unterhaltsverpflichtung in der Regel auch nur zu einer befristeten Pensionszahlung führt.«
* **OGH RS0129511** (`ECLI:AT:OGH0002:2014:RS0129511`): »§ 258 Abs 4 lit d ASVG stellt auf die tatsächliche Gewährung des Unterhalts im letzten Jahr vor dem Tod des Versicherten ab«
* **OGH RS0116507** (`ECLI:AT:OGH0002:2002:RS0116507`): »Werden jedoch Leistungen erbracht, die nicht Unterhaltscharakter haben, sondern anderen Zwecken dienen, können sie nicht zur Begründung eines Witwenpensionsanspruchs führen.«
* **OGH RS0124419** (`ECLI:AT:OGH0002:2008:RS0124419`): »Es bestehen keine Bedenken gegen die Verfassungskonformität des § 258 Abs 2 Z 2 lit a ASVG.«
* **OGH RS0085158** (`ECLI:AT:OGH0002:1990:RS0085158`): »Die bloße - wenn auch noch so lange und bis zum Tod des Versicherten dauernde - nichteheliche Lebensgemeinschaft mit einem Versicherten« eröffnet keinen Anspruch auf Witwenpension.

## Annahmen und Lesarten

* Ehedauer in vollendeten Monaten; Zeiten der eingetragenen Partnerschaft mit derselben Person zählt Abs 5 dazu.
* Alter und Altersunterschied werden am Tag genau gerechnet; wo die zwei Zählweisen der Vollendung auseinandergehen, ist das Ergebnis `offen`.
* Die Frist zur Weitergewährung ist ein Antrag beim Träger; ob sich ihr Ende an einem freien Tag verschiebt, lässt das Modell an solchen
  Tagen `offen`.
* Eine befristete Unterhaltspflicht befristet in der Regel die Pension (RS0117014); das rechnet das Modell nicht.
* Abs 3 Z 1: Das gemeinsame Kind vor der Ehe steht seit 20. Juli 2024 im Text (vorher ‚durch die Ehe ein Kind legitimiert‘); für frühere
  Todesfälle ist das `offen`.
* Gerundet werden die Steigerungspunkte, wie § 261 Abs 2 es verlangt; `mitDeckel60` schneidet 60 vH auf volle Cent ab. Sonst werden Beträge
  ungerundet in Bruchteilen von Cent geführt, weil der Text keine Rundung regelt.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p261/abs7: Übertragung der Verminderung auf hinzutretende Leistungen; setzt den früheren Bescheid voraus.
* @nicht-modelliert 10008147/p261/abs5/satz3: Anmerkung zur Aufhebung des Abs 6.
* @nicht-modelliert 10008147/p261c/abs1/satz5: Anmerkung zur Aufhebung des Abs 2.
-/

-- Modultabelle: §§ 257, 258, 261, 261c ASVG (befristete Witwenpension, Geschiedene, Steigerungspunkte, Aufschub), OGH RS0085271, RS0129511 | `asvg_befristung_altersabstand`, `asvg_geschiedene_titel`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Witwenpension258

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Vollendung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 257: Die Wartezeit ist erfüllt oder gilt wegen Pensionsanspruchs bis zum Tod als erfüllt.
    @key 10008147/p257/t1/satz1
    @key 10008147/p257/t1/satz2 -/
def wartezeitGilt (erfuellt pensionBisZumTod : Bool) : Bool := erfuellt || pensionBisZumTod

theorem asvg_wartezeit_fiktion :
    wartezeitGilt false true = true ∧ wartezeitGilt true false = true ∧ wartezeitGilt false false = false := by decide

/-- § 258 Abs 1: Witwe oder Witwer nach dem Tod der versicherten Person, die verheiratet war (Lebensgefährten nie, RS0085158).
    @key 10008147/p258/abs1 -/
def grundanspruch (verheiratet wartezeit : Bool) : Bool := verheiratet && wartezeit

theorem asvg_witwenpension_nur_ehe :
    grundanspruch false true = false ∧ grundanspruch true false = false ∧ grundanspruch true true = true := by decide

/-- Eingaben zur Dauer des Anspruchs (§ 258 Abs 2 und 3). -/
structure Ehe where
  tod : Datum
  /-- Geburtstag der überlebenden Person. -/
  geburtUeberlebend : Datum
  geburtVerstorben : Datum
  heirat : Datum
  /-- Ehedauer in vollendeten Monaten (einschließlich eingetragener Partnerschaft, Abs 5). -/
  ehemonate : Nat
  verstorbeneWarPensionBeiHeirat : Bool
  verstorbeneMaennlich : Bool
  kindInEhe : Bool
  gemeinsamesKindVorEhe : Bool
  witweSchwanger : Bool
  kindMitWaisenpensionImHaushalt : Bool
  /-- Wiederverehelichung früherer Ehegatten, deren frühere Ehe den Anspruch nicht ausgeschlossen hätte. -/
  wiederheirat : Wertung

/-- § 258 Abs 5: Ehe- und Partnerschaftsmonate mit derselben Person zusammen.
    @key 10008147/p258/abs5 -/
def monateZusammen (ehe partnerschaft : Nat) : Nat := ehe + partnerschaft

theorem asvg_partnerschaftszeit_zaehlt : monateZusammen 100 20 = 120 ∧ monateZusammen 119 0 = 119 := by decide

/-- Alter vollendet bis zu einem Tag (beide Zählweisen). -/
def vollendet (geburt : Datum) (jahre : Nat) (bis : Datum) : Wertung := einig (fun l => (tag l geburt jahre).le bis)

/-- Altersunterschied höchstens `jahre` Jahre (taggenau). -/
def abstandHoechstens (a b : Datum) (jahre : Nat) : Bool :=
  if a.lt b then b.le (a.plusJahre jahre) else a.le (b.plusJahre jahre)

/-- § 258 Abs 2 Z 1: unter 35 beim Tod, Ehe unter zehn Jahren.
    @key 10008147/p258/abs2/z1 -/
def fallJung (e : Ehe) : Wertung :=
  und (nicht (vollendet e.geburtUeberlebend 35 e.tod)) (ofBool (decide (e.ehemonate < 120)))

/-- § 258 Abs 2 Z 2: ab 35, Ehe geschlossen mit einer Person in Pension; befristet, außer die Ehe genügt nach Dauer und Altersabstand.
    @key 10008147/p258/abs2/z2/satz1
    @key 10008147/p258/abs2/z2/lita
    @key 10008147/p258/abs2/z2/litb
    @key 10008147/p258/abs2/z2/litc -/
def fallPensionistenehe (e : Ehe) : Wertung :=
  und (vollendet e.geburtUeberlebend 35 e.tod)
    (ofBool (e.verstorbeneWarPensionBeiHeirat &&
      !((decide (36 ≤ e.ehemonate) && abstandHoechstens e.geburtUeberlebend e.geburtVerstorben 20) ||
        (decide (60 ≤ e.ehemonate) && abstandHoechstens e.geburtUeberlebend e.geburtVerstorben 25) ||
        (decide (120 ≤ e.ehemonate) && !abstandHoechstens e.geburtUeberlebend e.geburtVerstorben 25))))

/-- § 258 Abs 2 Z 3: ab 35, Heirat nach dem 65. (Frau als Verstorbene: 60.) Lebensjahr ohne Pension; befristet unter zwei Jahren.
    @key 10008147/p258/abs2/z3 -/
def fallSpaeteEhe (e : Ehe) : Wertung :=
  und (vollendet e.geburtUeberlebend 35 e.tod)
    (und (ofBool (!e.verstorbeneWarPensionBeiHeirat && decide (e.ehemonate < 24)))
      (vollendet e.geburtVerstorben (if e.verstorbeneMaennlich then 65 else 60) e.heirat))

/-- § 258 Abs 3: Ausnahmen von der Befristung.
    @key 10008147/p258/abs3/satz1
    @key 10008147/p258/abs3/z1
    @key 10008147/p258/abs3/z2
    @key 10008147/p258/abs3/z3 -/
def ausnahme (e : Ehe) : Wertung :=
  if e.kindInEhe || e.witweSchwanger || e.kindMitWaisenpensionImHaushalt then ja
  else
    oder (if e.gemeinsamesKindVorEhe then (if e.tod.lt ⟨2024, 7, 20⟩ then offen else ja) else nein)
      (oder (ofBool (e.heirat.lt ⟨1949, 6, 12⟩)) e.wiederheirat)

/-- § 258 Abs 2 und 3: Ist die Pension befristet?
    @key 10008147/p258/abs2/satz1 -/
def befristet (e : Ehe) : Wertung :=
  und (oder (fallJung e) (oder (fallPensionistenehe e) (fallSpaeteEhe e))) (nicht (ausnahme e))

/-- Muster: 30-jährige Witwe, verheiratet 4 Jahre, ohne Kinder. -/
def musterEhe : Ehe :=
  ⟨⟨2026, 1, 15⟩, ⟨1995, 6, 1⟩, ⟨1990, 6, 1⟩, ⟨2022, 1, 1⟩, 48, false, true, false, false, false, false, nein⟩

theorem asvg_befristung_junge_witwe :
    befristet musterEhe = ja ∧ befristet { musterEhe with ehemonate := 120 } = nein ∧ befristet { musterEhe with ehemonate := 119 } = ja ∧
    befristet { musterEhe with kindInEhe := true } = nein ∧ befristet { musterEhe with witweSchwanger := true } = nein ∧
    befristet { musterEhe with kindMitWaisenpensionImHaushalt := true } = nein ∧
    befristet { musterEhe with geburtUeberlebend := ⟨1990, 1, 16⟩ } = nein := by decide +kernel

/-- Muster: die überlebende Person ist 45, die verstorbene war bei der Heirat in Pension. -/
def musterPensionistenehe : Ehe :=
  { musterEhe with
    geburtUeberlebend := ⟨1980, 6, 1⟩
    geburtVerstorben := ⟨1960, 6, 1⟩
    verstorbeneWarPensionBeiHeirat := true
    ehemonate := 36 }

/-- Muster: Heirat nach dem 65. Lebensjahr, Ehe 23 Monate. -/
def musterSpaeteEhe : Ehe :=
  { musterEhe with
    geburtUeberlebend := ⟨1975, 6, 1⟩
    geburtVerstorben := ⟨1955, 1, 1⟩
    heirat := ⟨2024, 1, 1⟩
    ehemonate := 23 }

theorem asvg_befristung_altersabstand :
    befristet musterPensionistenehe = nein ∧ befristet { musterPensionistenehe with ehemonate := 35 } = ja ∧
    befristet { musterPensionistenehe with geburtVerstorben := ⟨1960, 5, 31⟩ } = ja ∧
    befristet { musterPensionistenehe with geburtVerstorben := ⟨1960, 5, 31⟩, ehemonate := 60 } = nein ∧
    befristet { musterPensionistenehe with geburtVerstorben := ⟨1954, 6, 1⟩, ehemonate := 60 } = ja ∧
    befristet { musterPensionistenehe with geburtVerstorben := ⟨1954, 6, 1⟩, ehemonate := 120 } = nein := by decide +kernel

theorem asvg_befristung_spaete_ehe :
    befristet musterSpaeteEhe = ja ∧ befristet { musterSpaeteEhe with ehemonate := 24 } = nein ∧
    befristet { musterSpaeteEhe with geburtVerstorben := ⟨1960, 1, 1⟩ } = nein ∧
    befristet { musterSpaeteEhe with geburtVerstorben := ⟨1960, 1, 1⟩, verstorbeneMaennlich := false } = ja ∧
    befristet { musterSpaeteEhe with gemeinsamesKindVorEhe := true } = nein ∧
    befristet { musterSpaeteEhe with gemeinsamesKindVorEhe := true, tod := ⟨2024, 7, 19⟩ } = offen ∧
    befristet { musterSpaeteEhe with wiederheirat := offen } = offen ∧ befristet { musterSpaeteEhe with heirat := ⟨1949, 6, 11⟩ } = nein := by decide +kernel

/-- Letzter Tag des Monats `monate` Monate nach dem Monat von `d`. -/
def monatsletzter (d : Datum) (monate : Nat) : Datum :=
  let m := d.jahr * 12 + (d.monat - 1) + monate
  ⟨m / 12, m % 12 + 1, Datum.tageImMonat (m / 12) (m % 12 + 1)⟩

/-- § 258 Abs 2: letzter Tag der befristeten Pension, 30 Kalendermonate nach dem Letzten des Todesmonats. -/
def befristungsende (tod : Datum) : Datum := monatsletzter tod 30

theorem asvg_befristung_ende :
    befristungsende ⟨2026, 1, 15⟩ = ⟨2028, 7, 31⟩ ∧ befristungsende ⟨2026, 1, 31⟩ = ⟨2028, 7, 31⟩ ∧
    befristungsende ⟨2026, 8, 1⟩ = ⟨2029, 2, 28⟩ := by decide

/-- § 258 Abs 2 Schlussteil Satz 1: Weitergewährung, wenn beim Ablauf invalid (sinngemäß §§ 254 Abs 1 Z 1 und 255 Abs 3) und spätestens
    drei Monate nach dem Wegfall beantragt. `antrag` ist der Tag des Antrags.
    @key 10008147/p258/abs2/s1/satz1 -/
def weitergewaehrung (ende : Datum) (invalidBeimAblauf : Wertung) (antrag : Datum) : Wertung :=
  und invalidBeimAblauf (rechtzeitigMitOderOhneVerschiebung (monatsletzter ende 3) antrag)

theorem asvg_weitergewaehrung_frist :
    weitergewaehrung ⟨2028, 7, 31⟩ ja ⟨2028, 10, 31⟩ = ja ∧ weitergewaehrung ⟨2028, 7, 31⟩ ja ⟨2028, 11, 3⟩ = nein ∧
    weitergewaehrung ⟨2028, 7, 31⟩ nein ⟨2028, 10, 2⟩ = nein := by decide +kernel

/-- § 258 Abs 2 Schlussteil Satz 2: Die befristete oder weitergewährte Pension erlischt mit Wiederverehelichung.
    @key 10008147/p258/abs2/s1/satz2 -/
def erlischt (befristetOderWeitergewaehrt wiederverehelicht : Bool) : Bool := befristetOderWeitergewaehrt && wiederverehelicht

theorem asvg_erlischt_bei_heirat : erlischt true true = true ∧ erlischt false true = false ∧ erlischt true false = false := by decide

/-- Rechtstitel nach § 258 Abs 4 lit a bis c. -/
inductive Titel where
  | urteil
  | vergleich
  | vertragVorAufloesung
  deriving DecidableEq, Repr

/-- Eingaben zum Anspruch Geschiedener (§ 258 Abs 4). `geschuldetOderGeleistet`: zur Zeit des Todes Unterhalt zu leisten oder geleistet;
    `bestimmbar`: Höhe aus dem Titel bestimmbar (RS0085196); `regelmaessigGeleistetImLetztenJahr`: tatsächlicher Unterhalt ab einem Zeitpunkt
    nach der Scheidung bis zum Tod, mindestens im letzten Jahr, zur Deckung des Bedarfs (RS0129511, RS0116507). -/
structure Geschieden where
  titel : Option Titel
  geschuldetOderGeleistet : Wertung
  bestimmbar : Wertung
  regelmaessigGeleistetImLetztenJahr : Wertung
  ehemonate : Nat
  neueEhe : Bool

/-- § 258 Abs 4: Anspruch nach früherer (geschiedener, aufgehobener, nichtiger) Ehe; die Dauer richtet sich nach Abs 2 und 3. Die Liste
    der Titel ist abschließend (RS0085271); nur lit d verlangt zehn Jahre Ehe.
    @key 10008147/p258/abs4/satz1
    @key 10008147/p258/abs4/z1
    @key 10008147/p258/abs4/z2
    @key 10008147/p258/abs4/s1
    @key 10008147/p258/abs4/lita
    @key 10008147/p258/abs4/litb
    @key 10008147/p258/abs4/litc
    @key 10008147/p258/abs4/litd
    @key 10008147/p258/abs4/s2 -/
def geschiedenAnspruch (g : Geschieden) : Wertung :=
  und (ofBool (!g.neueEhe))
    (oder (match g.titel with
        | some _ => und g.geschuldetOderGeleistet g.bestimmbar
        | none => nein)
      (und g.regelmaessigGeleistetImLetztenJahr (ofBool (decide (120 ≤ g.ehemonate)))))

/-- Muster: Vergleich über Unterhalt, Höhe bestimmt. -/
def musterGeschieden : Geschieden := ⟨some .vergleich, ja, ja, nein, 60, false⟩

theorem asvg_geschiedene_titel :
    geschiedenAnspruch musterGeschieden = ja ∧ geschiedenAnspruch { musterGeschieden with neueEhe := true } = nein ∧
    geschiedenAnspruch { musterGeschieden with titel := none } = nein ∧
    geschiedenAnspruch { musterGeschieden with titel := none, regelmaessigGeleistetImLetztenJahr := ja, ehemonate := 119 } = nein ∧
    geschiedenAnspruch { musterGeschieden with titel := none, regelmaessigGeleistetImLetztenJahr := ja, ehemonate := 120 } = ja ∧
    geschiedenAnspruch { musterGeschieden with geschuldetOderGeleistet := nein } = nein := by decide

/-- § 261 Abs 2 Satz 2 und § 607 Abs 15: Steigerungspunkte je zwölf Monate in Tausendstel, nach dem Stichtagsjahr (vor 2004: `none`). -/
def punkteJeJahr (jahr : Nat) : Option Nat :=
  if jahr < 2004 then none
  else some (match jahr with
    | 2004 => 1960
    | 2005 => 1920
    | 2006 => 1880
    | 2007 => 1840
    | 2008 => 1800
    | _ => 1780)

/-- § 261 Abs 2: Steigerungspunkte in Tausendstel, Rest je Monat ein Zwölftel, auf drei Stellen (kaufmännisch) gerundet.
    @key 10008147/p261/abs2/satz1
    @key 10008147/p261/abs2/satz2
    @key 10008147/p261/abs2/satz3
    @key 10008147/p261/abs2/satz4 -/
def steigerungspunkte (jahr monate : Nat) : Option Nat := (punkteJeJahr jahr).map (fun r => (2 * r * monate + 12) / 24)

theorem asvg_steigerungspunkte :
    steigerungspunkte 2026 12 = some 1780 ∧ steigerungspunkte 2026 480 = some 71200 ∧ steigerungspunkte 2026 1 = some 148 ∧
    steigerungspunkte 2026 5 = some 742 ∧ steigerungspunkte 2004 12 = some 1960 ∧ steigerungspunkte 2003 12 = none ∧
    steigerungspunkte 2008 12 = some 1800 ∧ steigerungspunkte 2009 12 = some 1780 := by decide

/-- Monatsnummer des Monatsersten ab einem Tag (er selbst, wenn er ein Monatserster ist). -/
def monatsersterNach (d : Datum) : Nat := d.jahr * 12 + (d.monat - 1) + (if d.tag = 1 then 0 else 1)

/-- § 261 Abs 3: Zurechnungsmonate der Invaliditätspension vom Stichtag (Monatsnummer) bis zum Monatsersten nach Vollendung des 60.
    Lebensjahres; `none`, wenn die Zählweisen der Vollendung auseinandergehen.
    @key 10008147/p261/abs3/satz1
    @key 10008147/p261/abs3/satz2 -/
def zurechnungsmonate (geburt : Datum) (stichtagMonat : Nat) : Option Nat :=
  eindeutig (fun l => monatsersterNach (tag l geburt 60) - stichtagMonat)

theorem asvg_zurechnung_bis_60 :
    zurechnungsmonate ⟨1980, 3, 15⟩ (2026 * 12 + 0) = some (14 * 12 + 3) ∧ zurechnungsmonate ⟨1960, 1, 15⟩ (2026 * 12 + 0) = some 0 ∧
    zurechnungsmonate ⟨1980, 3, 2⟩ (2026 * 12 + 0) = none := by decide +kernel

/-- § 261 Abs 4 und 4a: Verminderung in Basispunkten: 4,2 vH je zwölf Monate, 0,35 vH je Restmonat, höchstens 15 vH, bei der
    Invaliditätspension 13,8 vH; beim Sonderruhegeld keine.
    @key 10008147/p261/abs4/satz1
    @key 10008147/p261/abs4/satz2
    @key 10008147/p261/abs4/satz3
    @key 10008147/p261/abs4/satz4
    @key 10008147/p261/abs4/satz5
    @key 10008147/p261/abs4/satz6
    @key 10008147/p261/abs4a/satz1
    @key 10008147/p261/abs4a/satz2 -/
def verminderung (monateFrueher : Nat) (invaliditaetspension sonderruhegeld : Bool) : Nat :=
  if sonderruhegeld then 0 else min (35 * monateFrueher) (if invaliditaetspension then 1380 else 1500)

theorem asvg_verminderung_deckel :
    verminderung 12 false false = 420 ∧ verminderung 13 false false = 455 ∧ verminderung 42 false false = 1470 ∧
    verminderung 43 false false = 1500 ∧ verminderung 39 true false = 1365 ∧ verminderung 40 true false = 1380 ∧
    verminderung 100 true false = 1380 ∧ verminderung 100 true true = 0 := by decide

/-- § 261 Abs 1: Leistung in Cent mal 100 000: Steigerungsbetrag (Prozentsatz der Gesamtbemessungsgrundlage) und besonderer
    Steigerungsbetrag (§ 248).
    @key 10008147/p261/abs1/satz1
    @key 10008147/p261/abs1/satz2 -/
def leistung (gesamtbemessungsgrundlage punkte besondererSteigerungsbetrag : Nat) : Nat :=
  gesamtbemessungsgrundlage * punkte + 100000 * besondererSteigerungsbetrag

theorem asvg_leistung_bestandteile : leistung 100 71200 0 = 7120000 ∧ leistung 100 71200 5 = 7620000 := by decide

/-- § 261 Abs 5: Bei Zurechnungsmonaten höchstens 60 vH der höchsten Bemessungsgrundlage (ohne besonderen Steigerungsbetrag), außer die
    Leistung ohne Zurechnung ist höher. Beträge in Cent nach der Verminderung.
    @key 10008147/p261/abs5/satz1
    @key 10008147/p261/abs5/satz2 -/
def mitDeckel60 (mitZurechnung ohneZurechnung hoechsteBemessungsgrundlage : Nat) : Nat :=
  max (min mitZurechnung (hoechsteBemessungsgrundlage * 60 / 100)) ohneZurechnung

theorem asvg_deckel_sechzig :
    mitDeckel60 2000 1000 3000 = 1800 ∧ mitDeckel60 1500 1000 3000 = 1500 ∧ mitDeckel60 2000 1900 3000 = 1900 := by decide

/-- § 261c Abs 1 Satz 1: Erhöhung nur, wenn die Alterspension später als mit dem Regelpensionsalter beansprucht wird und vorher kein
    Pensionsanspruch bestand, außer aus Todesfall oder als Teilpension nach § 4a APG (dann nicht zählen).
    @key 10008147/p261c/abs1/satz1 -/
def aufschubAnspruch (spaeterAlsRegelalter andererPensionsanspruchVorher : Bool) : Bool :=
  spaeterAlsRegelalter && !andererPensionsanspruchVorher

theorem asvg_aufschub_ohne_vorpension :
    aufschubAnspruch true false = true ∧ aufschubAnspruch true true = false ∧ aufschubAnspruch false false = false := by decide

/-- § 261c Abs 1 Satz 2 und 3: Erhöhung in Tausendstelprozent: 5,1 vH je zwölf Monate, Rest monatlich ein Zwölftel, erst ab erfüllter
    Wartezeit.
    @key 10008147/p261c/abs1/satz2
    @key 10008147/p261c/abs1/satz3 -/
def erhoehung (monateSpaeter davonVorWartezeit : Nat) : Nat := 425 * (monateSpaeter - davonVorWartezeit)

theorem asvg_erhoehung_je_jahr :
    erhoehung 12 0 = 5100 ∧ erhoehung 13 0 = 5525 ∧ erhoehung 24 12 = 5100 ∧ erhoehung 6 6 = 0 := by decide

/-- § 261c Abs 1 Satz 4: erhöhte Leistung (ohne besonderen Steigerungsbetrag), höchstens 94,28 vH der höchsten Bemessungsgrundlage;
    Ergebnis in Cent mal 100 000.
    @key 10008147/p261c/abs1/satz4 -/
def erhoehteLeistung (leistungCent hoechsteBemessungsgrundlage erhoehungTausendstel : Nat) : Nat :=
  min (leistungCent * (100000 + erhoehungTausendstel)) (hoechsteBemessungsgrundlage * 94280)

theorem asvg_aufschub_deckel :
    erhoehteLeistung 1000 2000 5100 = 105100000 ∧ erhoehteLeistung 1000 1000 5100 = 94280000 := by decide

/-- § 258 Abs 2 Z 1: die Grenze von 35 Jahren. -/
theorem asvg_befristung_grenze35 :
    befristet { musterEhe with geburtUeberlebend := ⟨1991, 1, 14⟩ } = nein ∧
    befristet { musterEhe with geburtUeberlebend := ⟨1991, 1, 15⟩ } = nein ∧
    befristet { musterEhe with geburtUeberlebend := ⟨1991, 1, 16⟩ } = offen ∧
    befristet { musterEhe with geburtUeberlebend := ⟨1991, 1, 17⟩ } = ja := by decide +kernel

theorem asvg_befristung_grenze35_pension_und_alter :
    befristet { musterPensionistenehe with geburtUeberlebend := ⟨1991, 1, 14⟩, ehemonate := 12 } = ja ∧
    befristet { musterPensionistenehe with geburtUeberlebend := ⟨1991, 1, 17⟩, ehemonate := 120 } = nein ∧
    fallPensionistenehe { musterPensionistenehe with geburtUeberlebend := ⟨1991, 1, 17⟩, ehemonate := 12 } = nein ∧
    befristet { musterSpaeteEhe with geburtUeberlebend := ⟨1991, 1, 14⟩ } = ja ∧
    fallSpaeteEhe { musterSpaeteEhe with geburtUeberlebend := ⟨1991, 1, 17⟩ } = nein := by decide +kernel

/-- § 258 Abs 2 Z 2 lit b und c: Ehedauer und Altersabstand an der Grenze. -/
theorem asvg_befristung_dauer_und_abstand :
    befristet { musterPensionistenehe with geburtUeberlebend := ⟨1982, 6, 1⟩, ehemonate := 60 } = nein ∧
    befristet { musterPensionistenehe with geburtUeberlebend := ⟨1982, 6, 1⟩, ehemonate := 59 } = ja ∧
    befristet { musterPensionistenehe with geburtUeberlebend := ⟨1985, 6, 1⟩, ehemonate := 60 } = nein ∧
    befristet { musterPensionistenehe with geburtUeberlebend := ⟨1987, 6, 1⟩, ehemonate := 120 } = nein ∧
    befristet { musterPensionistenehe with geburtUeberlebend := ⟨1987, 6, 1⟩, ehemonate := 119 } = ja := by decide +kernel

/-- § 258 Abs 2 Z 3: Heirat nach dem 65., bei der Ehefrau nach dem 60. Lebensjahr. -/
theorem asvg_befristung_alter_bei_heirat :
    befristet { musterSpaeteEhe with geburtVerstorben := ⟨1958, 12, 30⟩ } = ja ∧
    befristet { musterSpaeteEhe with geburtVerstorben := ⟨1959, 1, 3⟩ } = nein ∧
    befristet { musterSpaeteEhe with geburtVerstorben := ⟨1963, 12, 30⟩, verstorbeneMaennlich := false } = ja ∧
    befristet { musterSpaeteEhe with geburtVerstorben := ⟨1964, 1, 3⟩, verstorbeneMaennlich := false } = nein := by decide +kernel

/-- § 258 Abs 3 Z 1 und 2: die beiden Stichtage. -/
theorem asvg_befristung_stichtage :
    befristet { musterSpaeteEhe with gemeinsamesKindVorEhe := true, tod := ⟨2024, 7, 20⟩ } = nein ∧
    ausnahme { musterEhe with heirat := ⟨1949, 6, 11⟩ } = ja ∧ ausnahme { musterEhe with heirat := ⟨1949, 6, 12⟩ } = nein := by
  decide +kernel

theorem asvg_befristung_ende_schaltjahr :
    befristungsende ⟨2029, 8, 15⟩ = ⟨2032, 2, 29⟩ ∧ befristungsende ⟨2018, 8, 15⟩ = ⟨2021, 2, 28⟩ := by decide

theorem asvg_steigerungspunkte_uebergang :
    steigerungspunkte 2005 12 = some 1920 ∧ steigerungspunkte 2006 12 = some 1880 ∧ steigerungspunkte 2007 12 = some 1840 := by decide

theorem asvg_monatserster :
    monatsersterNach ⟨2026, 3, 1⟩ = 2026 * 12 + 2 ∧ monatsersterNach ⟨2026, 3, 2⟩ = 2026 * 12 + 3 := by decide

end AustrianLawLean.ASVG.Witwenpension258
