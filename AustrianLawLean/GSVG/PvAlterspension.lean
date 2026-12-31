import AustrianLawLean.ASVG.Alterspension253
import AustrianLawLean.ASVG.Witwenpension258
import AustrianLawLean.ASVG.Hoeherversicherung248
import AustrianLawLean.ASVG.Kinderzuschuss262
import AustrianLawLean.GSVG.PvWartezeit
import AustrianLawLean.GSVG.PvWanderversicherung

/-!
# GSVG: Alterspension, Ausmaß, Höherversicherung, Aufschub, Kinderzuschuss (§§ 130, 134, 139, 141 bis 144a)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 130 (`NOR40043325`),
§ 134 (`NOR40114550`), § 139 (`NOR40125190`), § 141 (`NOR40043329`), § 142 (`NOR40167794`), § 143 (`NOR40167795`),
§ 143a (`NOR40259147`), § 144 (`NOR40021954`), § 144a (`NOR40264402`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht. Die Werte 2027 des § 144a
stehen in BGBl. II Nr. 386/2026.

Der Faktor zu § 143 Abs 2 steht in der Verordnung BGBl. II Nr. 523/2004 (Gesetzesnummer 20003850), Art. 1
(`NOR40061018`).

§ 143 tritt mit Ablauf des 31. Dezember 2026 außer Kraft (§ 425 Abs 2 GSVG, BGBl. I Nr. 88/2026) und gilt weiter für Zeiten
einer pflichtversicherten Erwerbstätigkeit vor dem 1. Jänner 2027 (§ 425 Abs 3).

Zitate:
* **§ 130 Abs 1 GSVG:** „nach Vollendung des 65. Lebensjahres (Regelpensionsalter)“, „wenn die Wartezeit (§ 120) erfüllt ist.“
* **§ 134 Abs 1 GSVG:** „wenn die Witwe (der Witwer) den Betrieb mindestens drei Jahre fortgeführt hat.“
* **§ 139 Abs 2 GSVG:** „Für je zwölf Versicherungsmonate gebühren 1,78 Steigerungspunkte.“
* **§ 139 Abs 4 GSVG:** „Das Höchstausmaß der Verminderung beträgt 15% der genannten Leistung.“
* **§ 143 Abs 2 GSVG:** „die auf die versicherte Person und ihren Dienstgeber entfallen, mit einem Faktor zu vervielfachen.“
* **§ 143a Abs 1 GSVG:** „eine Erhöhung um 5,1% der nach § 139 errechneten Leistung.“
* **§ 144 Abs 2 GSVG:** „Der Kinderzuschuß beträgt 29,07 € monatlich.“
* **§ 144a Abs 2 GSVG:** „mindestens 300 Beitragsmonate auf Grund einer Erwerbstätigkeit“.
* **§ 425 Abs 3 GSVG:** „ist auf Zeiten einer die Pflichtversicherung begründenden Erwerbstätigkeit vor dem 1. Jänner 2027
  weiterhin anzuwenden.“

Ergänzend gelesen: § 16 Abs 6 APG (Regelpensionsalter der Frauen, `APG.Pension`), § 383 Abs 4 und 5 GSVG (Frühstarterbonus
nur bei Stichtagen ab 2022), § 425 GSVG
(`NOR40280815`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu diesen Paragraphen nicht abgefragt.

## Spannungen

### § 143 Abs 2: Dienstgeberbeiträge

**Art:** Novelle

**Wortlaut:** „die auf die versicherte Person und ihren Dienstgeber entfallen, mit einem Faktor zu vervielfachen.“

**Rechtsprechung:** nicht abgefragt. Die Faktorverordnung BGBl. II Nr. 523/2004 nennt nur die Beiträge, ‚die auf die
versicherte Person entfallen‘; der Gesetzestext wurde danach geändert (BGBl. I Nr. 2/2015).

**Modell:** rechnet den Betrag nur ohne Dienstgeberbeitrag; sonst unbekannt.

## Annahmen und Lesarten

* Die Regelpensionsalter-Tabelle des § 16 Abs 6 APG gilt für die weiblichen Versicherten auch hier (`APG.Pension.regelalter`).
* Die Beitragszeit nach § 425 Abs 3 ist der Tag der Erwerbstätigkeit, für den der Beitrag geleistet wird.
* §§ 139 und 143a rechnen nur für vor 1955 Geborene (§ 1 Abs 3 APG); für Jüngere ist das Ergebnis unbekannt, ihr Ausmaß
  folgt dem APG. § 139 rechnet erst ab Stichtagen 2009 (davor gelten Übergangsalter).
* Die Vervielfachungsfaktoren zur Höherversicherung nach § 141 Abs 6 sind Eingaben; die Verordnung dazu wurde nicht gefunden.
* Beträge in Cent; wo die Rechnung Bruchteile erzeugt, ist das Ergebnis in Hunderttausendsteln oder Millionsteln Cent und wird
  nicht gerundet. Gerundet werden nur die Steigerungspunkte.

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Geprüft am 31. Dezember 2026 mit tools/mutiere.py. Die verbliebenen überlebenden Mutanten sind gleichwertig:

* `ausmass`: Ohne Zurechnung sind Leistung mit und ohne Zurechnung gleich, die 60-%-Grenze ändert nichts.
* `mitZurechnung`: Testdaten; ein Tag Unterschied ändert die Vollendung nicht.
* `hoeherversicherungsbetragGebuehrt`: Vertauschte Bedingungen derselben Verknüpfung.
* `faktor143`: Kein Produkt der beiden Faktoren endet auf 49 999 oder 50 000; die Rundung um eins ändert keinen Faktor.

## Nicht modelliert

* @nicht-modelliert p130/abs1/satz2: Anmerkung des RIS zu den aufgehobenen Abs 2 und 3, kein Normtext.
* @nicht-modelliert p134/abs2: Bei Überschneidung mit Kindererziehungszeiten gilt § 123 Abs 3; die Rechnung dort setzt Lagerung und Grundlagen voraus.
* @nicht-modelliert p139/abs5/satz3: Anmerkung zur Aufhebung des Abs 6, kein Normtext.
* @nicht-modelliert p141/abs1/satz2: Anmerkung zur Aufhebung der Abs 2 und 3, kein Normtext.
* @nicht-modelliert p141/abs4/satz3: Anmerkung zur Aufhebung des Abs 5, kein Normtext.
* @nicht-modelliert p141/abs6/satz2: Die Faktoren setzt eine Verordnung fest; sie sind Eingaben.
* @nicht-modelliert p141/abs6/satz3: Zustimmung des Hauptausschusses zur Verordnung, Organisationsnorm.
* @nicht-modelliert p143a/abs1/satz5: Anmerkung zur Aufhebung des Abs 2, kein Normtext.
* @nicht-modelliert p144a/abs3/satz2: Anmerkung des RIS zu den Beträgen; sie stehen in `ASVG.Kinderzuschuss262.fruehstarterBetrag`.
* Anfall und Ruhen der Pension (§§ 55 ff) stehen in `GSVG.Leistungsrecht`.
-/

-- Modultabelle: §§ 130, 134, 139, 141 bis 144a GSVG (Alterspension, Ausmaß, Höherversicherung, Aufschub, Kinderzuschuss) | `gsvg_alterspension_alter_und_wartezeit`, `gsvg_hoeherversicherung_ende`, `gsvg_ausmass_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.PvAlterspension

open AustrianLawLean.APG.Pension (Geschlecht)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 130: Alterspension -/

/-- § 130 Abs 1: Anspruch auf Alterspension: Regelpensionsalter am Stichtag (Männer 65, Frauen nach § 16 Abs 6 APG) und
    Wartezeit nach § 120; für ab 1955 Geborene rechnet `GSVG.PvWartezeit.alterspensionWartezeit` auch die
    Mindestversicherungszeit des APG. Für Stichtage vor 2022 `offen`.
    @key p130/abs1/satz1 -/
def alterspension (g : Geschlecht) (f : PvWartezeit.Fall120) (apg : APG.Pension.Zeiten) (monatVor2005 : Bool) : Wertung :=
  ASVG.Alterspension253.anspruch g ⟨f.geburt.jahr, f.geburt.monat⟩ f.lebensmonate
    (PvWartezeit.alterspensionWartezeit f apg monatVor2005)

/-- Muster: 1961 geborener Mann, Stichtag 1. Mai 2026, 65 Jahre, 200 Monate im Rahmen. -/
def musterMann : PvWartezeit.Fall120 :=
  ⟨.alterspension, ⟨1961, 4, 10⟩, ⟨2026, 5, 1⟩, ⟨2026, 4, 10⟩, nein, nein, nein, 780, 200, 200, 200, 200⟩

theorem gsvg_alterspension_alter_und_wartezeit :
    alterspension .maennlich musterMann ⟨200, 100, 0⟩ false = ja ∧
    alterspension .maennlich { musterMann with lebensmonate := 779 } ⟨200, 100, 0⟩ false = nein ∧
    alterspension .maennlich { musterMann with monateImRahmen := 100, beitragsmonate := 100 } ⟨179, 100, 0⟩ false = nein ∧
    alterspension .maennlich { musterMann with stichtag := ⟨2021, 12, 1⟩ } ⟨200, 100, 0⟩ false = offen ∧
    alterspension .weiblich { musterMann with geburt := ⟨1963, 4, 10⟩, lebensmonate := 720 } ⟨200, 100, 0⟩ false = ja ∧
    alterspension .weiblich { musterMann with geburt := ⟨1963, 4, 10⟩, lebensmonate := 719 } ⟨200, 100, 0⟩ false = nein := by
  decide +kernel

/-! ## § 134: Betrieb fortgeführt -/

/-- § 134 Abs 1 und 3: Versicherungsmonate für die Alters- oder Erwerbsunfähigkeitsleistung der Witwe (des Witwers, der
    hinterbliebenen Partner), die den Betrieb fortgeführt haben: ab 36 Monaten Fortführung kommen die Versicherungsmonate des
    verstorbenen Ehegatten während der Ehe dazu, außer die Witwenpension wird in Anspruch genommen.
    @key p134/abs1/satz1
    @key p134/abs1/satz2
    @key p134/abs3 -/
def monateHinzurechnung (betriebFortgefuehrtMonate eigene desVerstorbenenWaehrendEhe : Nat) (witwenpensionInAnspruch : Bool) : Nat :=
  if decide (36 ≤ betriebFortgefuehrtMonate) && !witwenpensionInAnspruch then eigene + desVerstorbenenWaehrendEhe else eigene

theorem gsvg_hinzurechnung :
    monateHinzurechnung 36 100 80 false = 180 ∧ monateHinzurechnung 35 100 80 false = 100 ∧
    monateHinzurechnung 36 100 80 true = 100 := by decide

/-! ## § 139: Ausmaß der Alters- und Erwerbsunfähigkeitspension -/

/-- Eingaben zu § 139. `monateFrueher`: Monate vom Stichtag bis zum Monatsersten nach dem Regelpensionsalter;
    `fruehereVerminderung`: Verminderung (in Basispunkten) eines bescheidmäßig zuerkannten eigenen Pensionsanspruchs (Abs 7). -/
structure Fall139 where
  geburt : Datum
  stichtag : Datum
  versicherungsmonate : Nat
  gesamtbemessungsgrundlage : Nat
  hoechsteBemessungsgrundlage : Nat
  besondererSteigerungsbetrag : Nat
  erwerbsunfaehigkeit : Bool
  monateFrueher : Nat
  fruehereVerminderung : Option Nat

/-- § 139 Abs 1 bis 5 und 7: monatliche Pension in Cent mal 100 000. Steigerungspunkte wie `ASVG.Witwenpension258.steigerungspunkte`,
    Zurechnung bis 60 bei Erwerbsunfähigkeit, Verminderung, 60-%-Grenze bei Zurechnung, dann der besondere Steigerungsbetrag.
    `none` für ab 1955 Geborene, Stichtage vor 2009 oder eine nicht entscheidbare Altersvollendung.
    @key p139/abs1/satz1
    @key p139/abs1/satz2
    @key p139/abs2/satz1
    @key p139/abs2/satz2
    @key p139/abs2/satz3
    @key p139/abs2/satz4
    @key p139/abs3/satz1
    @key p139/abs3/satz2
    @key p139/abs4/satz1
    @key p139/abs4/satz2
    @key p139/abs4/satz3
    @key p139/abs4/satz4
    @key p139/abs4/satz5
    @key p139/abs4/satz6
    @key p139/abs5/satz1
    @key p139/abs5/satz2
    @key p139/abs7 -/
def ausmass (f : Fall139) : Option Nat :=
  if f.stichtag.jahr < 2009 then none
  else
    let zurechnung : Option Nat :=
      if f.erwerbsunfaehigkeit then ASVG.Witwenpension258.zurechnungsmonate f.geburt (f.stichtag.jahr * 12 + (f.stichtag.monat - 1))
      else some 0
    let abschlag : Option Nat :=
      match f.fruehereVerminderung with
      | some v => some v
      | none => ASVG.Witwenpension258.verminderung f.geburt f.monateFrueher f.erwerbsunfaehigkeit false
    zurechnung.bind (fun z => abschlag.bind (fun v =>
      let gekuerzt (monate : Nat) : Option Nat :=
        (ASVG.Witwenpension258.steigerungspunkte f.geburt f.stichtag.jahr monate).map
          (fun p => f.gesamtbemessungsgrundlage * p * (10000 - v) / 10000)
      (gekuerzt (f.versicherungsmonate + z)).bind (fun mit => (gekuerzt f.versicherungsmonate).map (fun ohne =>
        (if z = 0 then mit
         else ASVG.Witwenpension258.mitDeckel60 mit ohne (f.hoechsteBemessungsgrundlage * 100000))
          + 100000 * f.besondererSteigerungsbetrag))))

/-- Muster: 1950 geboren, Stichtag 2015, 480 Monate, Bemessungsgrundlage 2 000 €. -/
def muster139 : Fall139 := ⟨⟨1950, 4, 4⟩, ⟨2015, 6, 1⟩, 480, 200000, 200000, 0, false, 0, none⟩

theorem gsvg_ausmass_beispiele :
    ausmass muster139 = some 14240000000 ∧
    ausmass { muster139 with besondererSteigerungsbetrag := 1000 } = some 14340000000 ∧
    ausmass { muster139 with monateFrueher := 12 } = some 13641920000 ∧
    ausmass { muster139 with monateFrueher := 12, fruehereVerminderung := some 1500 } = some 12104000000 ∧
    ausmass { muster139 with stichtag := ⟨2008, 12, 1⟩ } = none ∧
    ausmass { muster139 with geburt := ⟨1955, 1, 1⟩ } = none := by decide +kernel

/-- Erwerbsunfähigkeitspension einer am 10. Dezember 1954 geborenen Person mit Stichtag 1. Februar 2009. -/
def mitZurechnung (monate frueher : Nat) : Fall139 :=
  { muster139 with geburt := ⟨1954, 12, 10⟩, stichtag := ⟨2009, 2, 1⟩, versicherungsmonate := monate, erwerbsunfaehigkeit := true,
                   monateFrueher := frueher }

/-- Mit Zurechnung bis 60 (Geburt 1954, Stichtag 2009, 55 Jahre): höchstens 60 % der höchsten Bemessungsgrundlage, die Leistung
    ohne Zurechnung aber, wenn sie höher ist. -/
theorem gsvg_ausmass_zurechnung :
    ausmass (mitZurechnung 360 0) = some 12000000000 ∧ ausmass (mitZurechnung 480 0) = some 14240000000 ∧
    ausmass (mitZurechnung 120 0) = some 5666400000 ∧ ausmass (mitZurechnung 360 60) = some 11021876800 := by decide +kernel

/-! ## §§ 141 und 142: Höherversicherung -/

/-- § 141 Abs 1, 4, 6 und 7: besonderer Steigerungsbetrag je Monat in Cent mal 1 000 000: 1 vH der aufgewerteten Beiträge für
    Zeiten vor 1986 und die Summe der mit Faktor vervielfachten Beiträge je Jahr ab 1986 (`none` bei unbekanntem Faktor).
    @key p141/abs1/satz1
    @key p141/abs4/satz1
    @key p141/abs4/satz2
    @key p141/abs6/satz1
    @key p141/abs7 -/
def besondererSteigerungsbetrag (altAufgewertet : Nat) (jahre : List (Nat × Option Nat)) : Option Nat :=
  (ASVG.Hoeherversicherung248.neuerSteigerungsbetrag jahre).map
    (fun n => ASVG.Hoeherversicherung248.alterSteigerungsbetrag altAufgewertet false * 10000 + n)

/-- § 142: Beiträge zur freiwilligen Versicherung für Monate, die am Stichtag auch Beitragsmonate der Pflichtversicherung,
    Beitragsmonate nach § 115 Abs 1 Z 2 oder leistungswirksame Ersatzmonate sind, gelten als Höherversicherung; nicht bei
    Ersatzmonaten nach §§ 116a, 116b und nicht, wenn die Teilgutschrift unter dem 420fachen bleibt.
    @key p142/t1/satz1
    @key p142/t1/satz2
    @key p142/z1
    @key p142/z2 -/
def freiwilligAlsHoeher (auchBeitragsOderErsatzmonat ersatzmonat116aOder116b gutschriftNichtUeber420 : Bool) : Bool :=
  ASVG.Hoeherversicherung248.freiwilligZurHoeherversicherung true auchBeitragsOderErsatzmonat ersatzmonat116aOder116b
    gutschriftNichtUeber420

theorem gsvg_hoeher_alt_und_freiwillig :
    besondererSteigerungsbetrag 100000 [(1000, some 5000)] = some 1005000000 ∧
    besondererSteigerungsbetrag 100000 [(1000, none)] = none ∧
    freiwilligAlsHoeher true false false = true ∧ freiwilligAlsHoeher false false false = false ∧
    freiwilligAlsHoeher true true false = false ∧ freiwilligAlsHoeher true false true = false := by decide

/-! ## § 143: besondere Höherversicherung der Erwerbstätigen in Alterspension -/

/-- § 143 Abs 1 mit § 425 Abs 2 und 3: Gebührt der besondere Höherversicherungsbetrag für eine Beitragszeit (`beitragszeit`: ein
    Tag der Erwerbstätigkeit)? Alterspension, ab dem Monatsersten nach dem Regelpensionsalter, pflichtversicherte Tätigkeit
    nach GSVG, ASVG oder BSVG oder ein Anrechnungsbetrag nach § 13 BBezG. Ab 2027 nicht mehr.
    @key p143/abs1/satz1
    @key p143/abs1/satz2 -/
def hoeherversicherungsbetragGebuehrt (beitragszeit : Datum)
    (alterspensionBezug abMonatserstemNachRegelalter pflichtversicherteTaetigkeit anrechnungsbetragBBezG : Bool) : Bool :=
  ASVG.Hoeherversicherung248.gebuehrtBetrag beitragszeit alterspensionBezug abMonatserstemNachRegelalter
    pflichtversicherteTaetigkeit anrechnungsbetragBBezG

theorem gsvg_hoeherversicherung_ende :
    hoeherversicherungsbetragGebuehrt ⟨2026, 12, 31⟩ true true true false = true ∧
    hoeherversicherungsbetragGebuehrt ⟨2027, 1, 1⟩ true true true false = false ∧
    hoeherversicherungsbetragGebuehrt ⟨2026, 6, 1⟩ true false true false = false ∧
    hoeherversicherungsbetragGebuehrt ⟨2026, 6, 1⟩ false true true false = false ∧
    hoeherversicherungsbetragGebuehrt ⟨2026, 6, 1⟩ true true false true = true := by decide

/-- Erster Faktor (Lebensalter in vollendeten Jahren) in Hunderttausendsteln, BGBl. II Nr. 523/2004. Die letzte Stufe gilt für
    alle, die das 85. Lebensjahr vollendet haben, also auch für Ältere. -/
def faktorAlter : Nat → Option Nat
  | 60 => some 338 | 61 => some 348 | 62 => some 359 | 63 => some 370 | 64 => some 382 | 65 => some 395 | 66 => some 410
  | 67 => some 426 | 68 => some 442 | 69 => some 460 | 70 => some 480 | 71 => some 501 | 72 => some 525 | 73 => some 551
  | 74 => some 579 | 75 => some 610 | 76 => some 645 | 77 => some 684 | 78 => some 725 | 79 => some 774 | 80 => some 824
  | 81 => some 870 | 82 => some 937 | 83 => some 1010 | 84 => some 1090 | n => if 85 ≤ n then some 1198 else none

/-- Zweiter Faktor (Jahr der Bemessung) in Hunderttausendsteln, BGBl. II Nr. 523/2004. -/
def faktorJahr : Nat → Option Nat
  | 2005 => some 100000 | 2006 => some 99514 | 2007 => some 99035 | 2008 => some 98563 | 2009 => some 98098
  | 2010 => some 97639 | 2011 => some 97187 | 2012 => some 96741 | 2013 => some 96302 | 2014 => some 95868
  | 2015 => some 95441 | 2016 => some 95020 | 2017 => some 94604 | 2018 => some 94194 | 2019 => some 93790
  | 2020 => some 93392 | 2021 => some 92999 | 2022 => some 92611 | 2023 => some 92228 | 2024 => some 91851
  | 2025 => some 91479 | 2026 => some 91111 | 2027 => some 90749 | 2028 => some 90391 | 2029 => some 90038
  | 2030 => some 89690 | 2031 => some 89346 | 2032 => some 89007 | 2033 => some 88672 | 2034 => some 88342
  | _ => none

/-- Der Faktor: Produkt beider, auf fünf Dezimalstellen gerundet (Hunderttausendstel). -/
def faktor143 (alter jahr : Nat) : Option Nat :=
  (faktorAlter alter).bind (fun a => (faktorJahr jahr).map (fun j => (a * j + 50000) / 100000))

/-- § 143 Abs 2: Jahresbetrag aus den nach 2003 geleisteten Beiträgen (Cent) in Cent mal 1 000 000. Mit Dienstgeberbeiträgen
    widersprechen sich Gesetz und Verordnung: unbekannt.
    @key p143/abs2/satz1
    @key p143/abs2/satz2 -/
def hoeherversicherungsbetrag (beitraegePersonNach2003 beitraegeDienstgeberNach2003 alter jahr : Nat) : Option Nat :=
  if beitraegeDienstgeberNach2003 ≠ 0 then none
  else ASVG.Hoeherversicherung248.besondererBetrag beitraegePersonNach2003 ((faktor143 alter jahr).map (· * 10))

/-- § 143 Abs 3: Der Betrag gebührt ab dem Jahr nach Aufnahme der Tätigkeit, die Leistung ab dem Jahr nach der ersten
    Festsetzung.
    @key p143/abs3/satz1
    @key p143/abs3/satz2 -/
def ab143 (jahr : Nat) : Nat := ASVG.Hoeherversicherung248.besondererBetragAb jahr

theorem gsvg_hoeherversicherungsbetrag_beispiele :
    faktor143 65 2026 = some 360 ∧ faktor143 60 2005 = some 338 ∧ faktor143 85 2034 = some 1058 ∧
    faktor143 59 2026 = none ∧ faktor143 90 2034 = some 1058 ∧ faktor143 65 2035 = none ∧
    hoeherversicherungsbetrag 1000000 0 65 2026 = some 3600000000 ∧ hoeherversicherungsbetrag 1000000 1 65 2026 = none ∧
    ab143 2026 = 2027 := by decide

/-! ## § 143a: Aufschub -/

/-- § 143a Abs 1: erhöhte Alterspension in Cent mal 100 000. `spaeterAlsRegelalter` und `pensionVorher` (bescheidmäßig
    zuerkannter Anspruch auf eine gesetzliche Pension außer aus dem Tod): sonst bleibt die Leistung. `leistung`: nach § 139 ohne
    besonderen Steigerungsbetrag (Cent). `none` für ab 1955 Geborene und Stichtage vor 2024.
    @key p143a/abs1/satz1
    @key p143a/abs1/satz2
    @key p143a/abs1/satz3
    @key p143a/abs1/satz4 -/
def aufschubLeistung (geburt stichtag : Datum) (spaeterAlsRegelalter pensionVorher : Bool) (monateSpaeter davonVorWartezeit : Nat)
    (leistung hoechsteBemessungsgrundlage : Nat) : Option Nat :=
  if !ASVG.Witwenpension258.aufschubAnspruch spaeterAlsRegelalter pensionVorher then some (leistung * 100000)
  else (ASVG.Witwenpension258.erhoehung geburt stichtag monateSpaeter davonVorWartezeit).map
    (fun e => ASVG.Witwenpension258.erhoehteLeistung leistung hoechsteBemessungsgrundlage e)

theorem gsvg_aufschub :
    aufschubLeistung ⟨1950, 4, 4⟩ ⟨2024, 1, 1⟩ true false 12 0 100000 200000 = some 10510000000 ∧
    aufschubLeistung ⟨1950, 4, 4⟩ ⟨2024, 1, 1⟩ true false 120 0 200000 200000 = some 18856000000 ∧
    aufschubLeistung ⟨1950, 4, 4⟩ ⟨2024, 1, 1⟩ true true 12 0 100000 200000 = some 10000000000 ∧
    aufschubLeistung ⟨1950, 4, 4⟩ ⟨2024, 1, 1⟩ false false 0 0 100000 200000 = some 10000000000 ∧
    aufschubLeistung ⟨1955, 1, 1⟩ ⟨2024, 1, 1⟩ true false 12 0 100000 200000 = none := by decide +kernel

/-! ## §§ 144 und 144a: Kinderzuschuss und Frühstarterbonus -/

/-- § 144 Abs 1: Kinderzuschuss zu einer Alters- oder Erwerbsunfähigkeitsleistung für ein Kind nach § 128; über 18 nur auf
    Antrag.
    @key p144/abs1/satz1
    @key p144/abs1/satz3 -/
def kinderzuschussAnspruch (zuAlterOderErwerbsunfaehigkeit : Bool) (kreis : Wertung) (k : ASVG.Kindeseigenschaft.Kind)
    (freiwilligendienst : Wertung) (antrag : Bool) : Wertung :=
  und (ofBool zuAlterOderErwerbsunfaehigkeit)
    (und (PvWanderversicherung.istKind kreis k freiwilligendienst) (ofBool (decide (k.alter < 18) || antrag)))

/-- § 144 Abs 1 Satz 2 und Abs 2: 29,07 € je Kind, für dasselbe Kind nur einmal.
    @key p144/abs1/satz2
    @key p144/abs2 -/
def kinderzuschuss (kinder beiAnderemBezogen : Nat) : Nat := ASVG.Kinderzuschuss262.monatlich kinder beiAnderemBezogen

/-- § 144a Abs 1 bis 3 mit § 383 Abs 4 und 5: Bonus je Monat in Cent nach dem Jahr der Zuerkennung (`none` ohne belegten
    Wert). Stichtag ab 2022; wer nach dem alten § 120 Abs 7 verschont ist, bekommt ihn nicht.
    @key p144a/abs1/satz1
    @key p144a/abs1/satz2
    @key p144a/abs2
    @key p144a/abs3/satz1 -/
def fruehstarterbonus (stichtag : Datum) (verschontNach120Abs7Alt : Bool) (jahr beitragsmonate vorZwanzig : Nat) : Option Nat :=
  if stichtag.lt ⟨2022, 1, 1⟩ || verschontNach120Abs7Alt then some 0
  else ASVG.Kinderzuschuss262.fruehstarterbonus jahr beitragsmonate vorZwanzig true

theorem gsvg_kinderzuschuss_und_bonus :
    kinderzuschuss 1 0 = 2907 ∧ kinderzuschuss 2 1 = 2907 ∧
    kinderzuschussAnspruch true ja (ASVG.Kindeseigenschaft.ohneGrund 17) nein false = ja ∧
    kinderzuschussAnspruch true ja (ASVG.Kindeseigenschaft.ohneGrund 18) nein true = nein ∧
    kinderzuschussAnspruch true ja (ASVG.Kindeseigenschaft.lernend 19) nein false = nein ∧
    kinderzuschussAnspruch true ja (ASVG.Kindeseigenschaft.lernend 19) nein true = ja ∧
    kinderzuschussAnspruch false ja (ASVG.Kindeseigenschaft.ohneGrund 5) nein false = nein ∧
    fruehstarterbonus ⟨2027, 1, 1⟩ false 2027 300 12 = some 1536 ∧ fruehstarterbonus ⟨2027, 1, 1⟩ false 2027 299 12 = some 0 ∧
    fruehstarterbonus ⟨2021, 12, 1⟩ false 2027 300 12 = some 0 ∧ fruehstarterbonus ⟨2027, 1, 1⟩ true 2027 300 12 = some 0 ∧
    fruehstarterbonus ⟨2027, 1, 1⟩ false 2028 300 12 = none := by decide +kernel

/-- Die beiden Faktoren der Verordnung für alle Alter von 60 bis 85 und alle Jahre von 2005 bis 2034. -/
theorem gsvg_faktor_tabellen :
    (List.range 26).map (fun i => faktorAlter (60 + i)) =
      [some 338, some 348, some 359, some 370, some 382, some 395, some 410, some 426, some 442, some 460, some 480, some 501,
       some 525, some 551, some 579, some 610, some 645, some 684, some 725, some 774, some 824, some 870, some 937, some 1010,
       some 1090, some 1198] ∧
    (List.range 30).map (fun i => faktorJahr (2005 + i)) =
      [some 100000, some 99514, some 99035, some 98563, some 98098, some 97639, some 97187, some 96741, some 96302, some 95868,
       some 95441, some 95020, some 94604, some 94194, some 93790, some 93392, some 92999, some 92611, some 92228, some 91851,
       some 91479, some 91111, some 90749, some 90391, some 90038, some 89690, some 89346, some 89007, some 88672, some 88342] ∧
    faktor143 70 2011 = some 466 ∧ faktor143 60 2013 = some 326 := by decide

/-- Die Wartezeit nach den früheren Regeln verlangt einen Monat vor 2005; Grenzen bei Ausmaß, Kinderzuschuss und
    Frühstarterbonus. -/
theorem gsvg_alter_randfaelle :
    alterspension .maennlich { musterMann with monateImRahmen := 180, beitragsmonate := 100 } ⟨180, 50, 0⟩ true = ja ∧
    alterspension .maennlich { musterMann with monateImRahmen := 180, beitragsmonate := 100 } ⟨180, 50, 0⟩ false = nein ∧
    ausmass { muster139 with versicherungsmonate := 359 } = some 10650400000 ∧
    ausmass { muster139 with versicherungsmonate := 479 } = some 14210400000 ∧
    ausmass { muster139 with versicherungsmonate := 540 } = some 16020000000 ∧
    kinderzuschussAnspruch true ja (ASVG.Kindeseigenschaft.lernend 18) nein false = nein ∧
    kinderzuschussAnspruch true ja (ASVG.Kindeseigenschaft.lernend 17) nein false = ja ∧
    fruehstarterbonus ⟨2021, 12, 31⟩ false 2027 300 12 = some 0 ∧ fruehstarterbonus ⟨2022, 1, 1⟩ false 2027 300 12 = some 1536 := by
  decide +kernel

end AustrianLawLean.GSVG.PvAlterspension
