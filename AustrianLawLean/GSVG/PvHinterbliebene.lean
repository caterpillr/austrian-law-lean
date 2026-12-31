import AustrianLawLean.ASVG.HinterbliebeneAbfindung266
import AustrianLawLean.GSVG.PvWanderversicherung

/-!
# GSVG: Witwen-, Witwer- und Waisenpension dem Grunde nach (§§ 135 bis 138 und 146)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 135 (`NOR40120896`),
§ 136 (`NOR40264401`), § 137 (`NOR40154020`), § 138 (`NOR12098633`), § 146 (`NOR12098642`). BGBl. I Nr. 147/2026
ändert diese Paragraphen nicht.

Die Befristung nach § 136 Abs 2 und 3 rechnet das Modell für Todesfälle ab 20. Juli 2024, dem Beginn der gelesenen Fassung;
davor ist das Ergebnis `offen`.

Zitate:
* **§ 135 GSVG:** „Die Wartezeit gilt jedenfalls als erfüllt, wenn der (die) Versicherte bis zum Tod Anspruch auf Pension“.
* **§ 136 Abs 2 GSVG:** „Die Pension nach Abs. 1 gebührt bis zum Ablauf von 30 Kalendermonaten nach dem Letzten des Monats des
  Todes“, „einen bescheidmäßig zuerkannten Anspruch auf eine Pension aus einem Versicherungsfall des Alters oder der
  geminderten Arbeitsfähigkeit“.
* **§ 136 Abs 3 GSVG:** „wenn in der Ehe ein Kind oder vor der Eheschließung ein gemeinsames Kind geboren wurde“.
* **§ 138 GSVG:** „die Kinder im Sinne des § 128 Abs. 1 Z. 1 bis 4 und Abs. 2.“
* **§ 146 Abs 1 GSVG:** „eine Abfertigung in der Höhe des 35fachen der Witwen(Witwer)pension“.
* **§ 146 Abs 3 GSVG:** „dem Ablauf von zweieinhalb Jahren nach dem seinerzeitigen Erlöschen des Anspruches folgt.“

Ergänzend gelesen: § 128 (`GSVG.PvWanderversicherung`) sowie §§ 254 Abs 1 Z 1 und 255 Abs 3 ASVG (im Schlussteil des § 136
Abs 2 sinngemäß angewandt).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (Justiz): `GSVG §136` 9 Treffer, die ersten neun gelesen. Zu §§ 135, 137, 138 und 146 nicht
abgefragt, VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0124419** (`ECLI:AT:OGH0002:2008:RS0124419`): »Es bestehen keine Bedenken gegen die Verfassungskonformität des § 258
  Abs 2 Z 2 lit a ASVG.« (auch zu § 136 Abs 2 Z 2 lit a GSVG)
* **OGH RS0105155** (`ECLI:AT:OGH0002:1996:RS0105155`): Die Unterhaltshöhe muss aus einem der abschließend aufgezählten Titel
  bestimmt oder »ohne weiteren Verfahrensaufwand bestimmbar« sein (Feld `bestimmbar` in
  `ASVG.Witwenpension258.Geschieden`).
* **OGH RS0085219** (`ECLI:AT:OGH0002:1994:RS0085219`): »Hat sich der Versicherte durch Vereinbarung einer einmaligen
  Abschlagszahlung von der Unterhaltsverpflichtung befreit, besteht nach dem Tod des Versicherten kein Anspruch auf
  Witwenpension.« (dann ist nichts geschuldet)

## Spannungen

**Reine Wortlautfragen**
* § 136 Abs 2 Z 2 nennt Pensionen aus dem Versicherungsfall des Alters oder der geminderten Arbeitsfähigkeit. Die
  Erwerbsunfähigkeitspension des GSVG ist im Text ein eigener Versicherungsfall und nicht genannt. Ob eine Ehe mit ihrem
  Bezieher darunter fällt, ist offen.
* § 146 Abs 1 spricht von der Wiederverehelichung; § 137 überträgt die Regel auf eingetragene Partner.

## Annahmen und Lesarten

* Alter, Altersunterschied und Ehedauer wie in `ASVG.Witwenpension258`; wo die Zählweisen der Vollendung auseinandergehen,
  ist das Ergebnis `offen`.
* Der Weg nach § 136 Abs 2 Schlussteil verlangt Invalidität nach dem ASVG, nicht Erwerbsunfähigkeit nach § 133.
* § 136 Abs 2 Schlussteil Satz 2 (Erlöschen bei Wiederverehelichung) gilt nur für befristete und weitergewährte Pensionen;
  die Eingabe `befristet` entscheidet, ob es um sie geht.

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Geprüft am 31. Dezember 2026 mit tools/mutiere.py. Die verbliebenen überlebenden Mutanten sind gleichwertig:

* `befristet`: Im Zweig sind beide Werte gleich.
* `monateZusammen` und `waisenAnspruch`: Vertauschte Glieder einer Summe oder Verknüpfung.

## Verweis auf § 149

Die Einkünfte aus Land- und Forstwirtschaft nach § 146 Abs 4 Satz 3 rechnet das Modul zur Ausgleichszulage (§ 149 Abs 5
und 6, Namensraum GSVG.PvAusgleichszulage); hier sind sie Teil der Eingabe `einkuenfteMonat`.
-/

-- Modultabelle: §§ 135 bis 138 und 146 GSVG (Hinterbliebenenpensionen, Befristung, Abfertigung), OGH RS0105155, RS0085219 | `gsvg_befristung_junge_witwe`, `gsvg_befristung_erwerbsunfaehigkeitspension`, `gsvg_waisen_kreis`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.PvHinterbliebene

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Witwenpension258 (Ehe Geschieden musterEhe musterGeschieden)

/-- Todesfälle ab diesem Tag rechnet die Befristung. -/
def fassungAb : Datum := ⟨2024, 7, 20⟩

/-! ## §§ 135 bis 137: Anspruch -/

/-- § 135: Hinterbliebenenpensionen brauchen die Wartezeit (§ 120) und die besonderen Voraussetzungen der §§ 136 und 138; wer
    bis zum Tod Anspruch auf Pension hatte, hat die Wartezeit erfüllt.
    @key p135/t1/satz1
    @key p135/t1/satz2 -/
def hinterbliebenenpension (wartezeit : Wertung) (pensionBisZumTod : Bool) (besondereVoraussetzungen : Wertung) : Wertung :=
  und (if pensionBisZumTod then ja else wartezeit) besondereVoraussetzungen

theorem gsvg_wartezeit_fiktion :
    hinterbliebenenpension nein true ja = ja ∧ hinterbliebenenpension nein false ja = nein ∧
    hinterbliebenenpension offen false ja = offen ∧ hinterbliebenenpension ja false nein = nein := by decide

/-- § 136 Abs 1 und § 137: Witwe, Witwer und hinterbliebene eingetragene Partner.
    @key p136/abs1
    @key p137/t1 -/
def witwenpensionAnspruch (verheiratet eingetragenePartnerschaft : Bool) (wartezeit : Wertung) : Wertung :=
  und (ofBool (verheiratet || eingetragenePartnerschaft)) wartezeit

theorem gsvg_witwen_oder_partner :
    witwenpensionAnspruch true false ja = ja ∧ witwenpensionAnspruch false true ja = ja ∧
    witwenpensionAnspruch false false ja = nein := by decide

/-! ## § 136 Abs 2, 3 und 5: Befristung -/

/-- Der Pensionsanspruch der verstorbenen Person bei der Heirat. -/
inductive PensionBeiHeirat where
  | keine
  /-- Alterspension oder Pension aus geminderter Arbeitsfähigkeit. -/
  | alterOderGeminderteArbeitsfaehigkeit
  | knappschaftssoldOderKnappschaftspension
  | erwerbsunfaehigkeitGsvg
  deriving DecidableEq, Repr

/-- § 136 Abs 3: keine Befristung bei einem Kind aus der Ehe, einem gemeinsamen Kind vor der Ehe, Schwangerschaft, einem
    waisenpensionsberechtigten Kind im Haushalt oder bei erneuter Heirat der früheren Ehegatten.
    @key p136/abs3/satz1
    @key p136/abs3/z1
    @key p136/abs3/z2 -/
def ausnahme (e : Ehe) : Wertung :=
  if e.kindInEhe || e.gemeinsamesKindVorEhe || e.witweSchwanger || e.kindMitWaisenpensionImHaushalt then ja else e.wiederheirat

/-- Die drei Fälle des § 136 Abs 2 (unter 35; Heirat mit Pensionist; Heirat im Alter) wie §258 Abs 2 ASVG, ohne die
    Ausnahmen; `inPension`: die verstorbene Person hatte bei der Heirat eine in Z 2 genannte Pension. -/
def befristungsfall (e : Ehe) (inPension : Bool) : Wertung :=
  let e := { e with verstorbeneWarPensionBeiHeirat := inPension }
  oder (ASVG.Witwenpension258.fallJung e)
    (oder (ASVG.Witwenpension258.fallPensionistenehe e) (ASVG.Witwenpension258.fallSpaeteEhe e))

/-- § 136 Abs 2 und 3: Ist die Pension auf 30 Monate befristet? Bei Erwerbsunfähigkeitspension der verstorbenen Person bei der
    Heirat nur dann entschieden, wenn beide Lesarten dasselbe ergeben.
    @key p136/abs2/satz1
    @key p136/abs2/z1
    @key p136/abs2/z2/satz1
    @key p136/abs2/z2/lita
    @key p136/abs2/z2/litb
    @key p136/abs2/z2/litc
    @key p136/abs2/z3 -/
def befristet (e : Ehe) (p : PensionBeiHeirat) : Wertung :=
  if e.tod.lt fassungAb then offen
  else
    let mit (inPension : Bool) : Wertung := und (befristungsfall e inPension) (nicht (ausnahme e))
    match p with
    | .alterOderGeminderteArbeitsfaehigkeit => mit true
    | .keine | .knappschaftssoldOderKnappschaftspension => mit false
    | .erwerbsunfaehigkeitGsvg => if mit true = mit false then mit true else offen

/-- § 136 Abs 2: letzter Tag der befristeten Pension. -/
def befristungsende (tod : Datum) : Datum := ASVG.Witwenpension258.befristungsende tod

theorem gsvg_befristung_junge_witwe :
    befristet musterEhe .keine = ja ∧ befristet { musterEhe with ehemonate := 120 } .keine = nein ∧
    befristet { musterEhe with ehemonate := 119 } .keine = ja ∧ befristet { musterEhe with kindInEhe := true } .keine = nein ∧
    befristet { musterEhe with gemeinsamesKindVorEhe := true } .keine = nein ∧
    befristet { musterEhe with witweSchwanger := true } .keine = nein ∧
    befristet { musterEhe with kindMitWaisenpensionImHaushalt := true } .keine = nein ∧
    befristet { musterEhe with wiederheirat := offen } .keine = offen ∧
    befristet { musterEhe with geburtUeberlebend := ⟨1990, 1, 14⟩ } .keine = nein ∧
    befristet { musterEhe with tod := ⟨2024, 7, 19⟩ } .keine = offen ∧
    befristet { musterEhe with heirat := ⟨1949, 6, 11⟩ } .keine = ja ∧
    befristungsende ⟨2026, 1, 15⟩ = ⟨2028, 7, 31⟩ := by decide +kernel

/-- Heirat eines über 65-jährigen Erwerbsunfähigkeitspensionisten: Ohne die Pension griffe Z 3 nicht (Ehe über zwei Jahre), mit ihr
    als Z-2-Pension greift Z 2 (Altersabstand über 25 Jahre, Ehe unter zehn Jahren): offen. -/
theorem gsvg_befristung_erwerbsunfaehigkeitspension :
    befristet { ASVG.Witwenpension258.musterPensionistenehe with geburtVerstorben := ⟨1950, 6, 1⟩ } .erwerbsunfaehigkeitGsvg = offen ∧
    befristet { ASVG.Witwenpension258.musterPensionistenehe with geburtVerstorben := ⟨1950, 6, 1⟩ }
      .alterOderGeminderteArbeitsfaehigkeit = ja ∧
    befristet { ASVG.Witwenpension258.musterPensionistenehe with geburtVerstorben := ⟨1950, 6, 1⟩ } .keine = nein ∧
    befristet { ASVG.Witwenpension258.musterPensionistenehe with geburtVerstorben := ⟨1950, 6, 1⟩ }
      .knappschaftssoldOderKnappschaftspension = nein ∧
    befristet ASVG.Witwenpension258.musterPensionistenehe .erwerbsunfaehigkeitGsvg = nein := by decide +kernel

/-- § 136 Abs 2 Schlussteil Satz 1: Weitergewährung bei voraussichtlich dauernder Invalidität nach dem ASVG und Antrag binnen
    drei Monaten nach dem Wegfall.
    @key p136/abs2/s1/satz1 -/
def weitergewaehrung (ende antrag : Datum) (invalidBeimAblauf voraussichtlichDauerhaft : Wertung) : Wertung :=
  ASVG.Witwenpension258.weitergewaehrung ende invalidBeimAblauf voraussichtlichDauerhaft antrag

/-- § 136 Abs 2 Schlussteil Satz 2 (mit § 137): Die befristete oder weitergewährte Pension erlischt bei Wiederverehelichung oder
    eingetragener Partnerschaft. Für die unbefristete sagt Satz 2 nichts (`offen`).
    @key p136/abs2/s1/satz2 -/
def erlischt (befristetOderWeitergewaehrt verheiratet eingetragenePartnerschaft : Bool) : Wertung :=
  if befristetOderWeitergewaehrt then ofBool (ASVG.Witwenpension258.erlischt verheiratet eingetragenePartnerschaft) else offen

theorem gsvg_weitergewaehrung_und_erloeschen :
    weitergewaehrung ⟨2028, 7, 31⟩ ⟨2028, 10, 31⟩ ja ja = ja ∧ weitergewaehrung ⟨2028, 7, 31⟩ ⟨2028, 11, 3⟩ ja ja = nein ∧
    weitergewaehrung ⟨2028, 7, 31⟩ ⟨2028, 10, 2⟩ ja nein = nein ∧ erlischt true true false = ja ∧ erlischt true false true = ja ∧
    erlischt true false false = nein ∧ erlischt false true false = offen := by decide +kernel

/-- § 136 Abs 4: Anspruch nach früherer Ehe, wie `ASVG.Witwenpension258.geschiedenAnspruch` (Titel lit a bis c abschließend,
    lit d nur bei zehnjähriger Ehe, nicht nach neuer Ehe). Dauer nach Abs 2 und 3.
    @key p136/abs4/satz1
    @key p136/abs4/z1
    @key p136/abs4/z2
    @key p136/abs4/s1
    @key p136/abs4/lita
    @key p136/abs4/litb
    @key p136/abs4/litc
    @key p136/abs4/litd
    @key p136/abs4/s2 -/
def geschiedenAnspruch (g : Geschieden) : Wertung := ASVG.Witwenpension258.geschiedenAnspruch g

/-- § 136 Abs 5: Zeiten der eingetragenen Partnerschaft und der Ehe mit derselben Person zählen zusammen.
    @key p136/abs5 -/
def monateZusammen (ehe partnerschaft : Nat) : Nat := ASVG.Witwenpension258.monateZusammen ehe partnerschaft

theorem gsvg_geschiedene :
    geschiedenAnspruch musterGeschieden = ja ∧ geschiedenAnspruch { musterGeschieden with neueEhe := true } = nein ∧
    geschiedenAnspruch { musterGeschieden with geschuldetOderGeleistet := nein } = nein ∧ monateZusammen 100 20 = 120 := by decide

/-! ## § 138: Waisen -/

/-- § 138: Waisenpension für Kinder nach § 128 Abs 1 Z 1 bis 4 und Abs 2 (nicht Enkel); über 18 nur auf Antrag.
    @key p138/t1/satz1
    @key p138/t1/satz2 -/
def waisenAnspruch (v : PvWanderversicherung.Verwandtschaft) (hausgemeinschaft unterhaltsberechtigt beideImInland : Wertung)
    (k : ASVG.Kindeseigenschaft.Kind) (freiwilligendienst : Wertung) (antrag : Bool) : Wertung :=
  if v = .enkel then nein
  else und (PvWanderversicherung.istKind (PvWanderversicherung.kindKreis v hausgemeinschaft unterhaltsberechtigt beideImInland)
      k freiwilligendienst) (ofBool (decide (k.alter < 18) || antrag))

theorem gsvg_waisen_kreis :
    waisenAnspruch .eigenesOderWahlkind nein nein nein (ASVG.Kindeseigenschaft.ohneGrund 17) nein false = ja ∧
    waisenAnspruch .stiefkind nein nein nein (ASVG.Kindeseigenschaft.ohneGrund 17) nein false = nein ∧
    waisenAnspruch .stiefkind ja nein nein (ASVG.Kindeseigenschaft.ohneGrund 17) nein false = ja ∧
    waisenAnspruch .enkel ja ja ja (ASVG.Kindeseigenschaft.ohneGrund 5) nein false = nein ∧
    waisenAnspruch .eigenesOderWahlkind nein nein nein (ASVG.Kindeseigenschaft.lernend 19) nein false = nein ∧
    waisenAnspruch .eigenesOderWahlkind nein nein nein (ASVG.Kindeseigenschaft.lernend 19) nein true = ja := by decide +kernel

/-! ## § 146: Abfertigung und Wiederaufleben -/

/-- § 146 Abs 1: Abfertigung in Höhe des 35fachen (ohne Ausgleichszulage) bei Wiederverehelichung, außer bei der befristeten
    Pension; `none` ohne Wiederverehelichung oder bei Befristung.
    @key p146/abs1 -/
def abfertigung (wiederverehelicht befristet : Bool) (witwenpensionOhneAusgleichszulage : Nat) : Option Nat :=
  if wiederverehelicht then ASVG.HinterbliebeneAbfindung266.abfertigung befristet witwenpensionOhneAusgleichszulage else none

/-- § 146 Abs 2 und 3: Monat, ab dem die Pension wieder auflebt (Monatsnummer), `none` ohne Wiederaufleben.
    @key p146/abs2/satz1
    @key p146/abs2/lita
    @key p146/abs2/litb
    @key p146/abs3 -/
def wiederauflebenAb (ende : ASVG.HinterbliebeneAbfindung266.EheEnde) (antrag alleinOderUeberwiegendSchuld schuldlos : Bool)
    (antragMonat erloschenMonat : Nat) : Option Nat :=
  if ASVG.HinterbliebeneAbfindung266.wiederaufleben ende antrag alleinOderUeberwiegendSchuld schuldlos then
    some (ASVG.HinterbliebeneAbfindung266.wiederauflebenAb antragMonat erloschenMonat)
  else none

/-- § 146 Abs 4: wiederaufgelebte Pension nach Anrechnung von Unterhalt (ein Vierzehntel), Einkünften und Kapitalabfindung.
    Cent je Monat.
    @key p146/abs4/satz1
    @key p146/abs4/satz2
    @key p146/abs4/satz4
    @key p146/abs4/satz5 -/
def nachAnrechnung (pension : Rat) (unterhaltImJahr kapitalabfindung einkuenfteMonat : Nat) (kapitalOhneVorsatzUntergegangen : Bool) :
    Rat :=
  ASVG.HinterbliebeneAbfindung266.nachAnrechnung pension
    (ASVG.HinterbliebeneAbfindung266.anrechnung unterhaltImJahr kapitalabfindung einkuenfteMonat kapitalOhneVorsatzUntergegangen)

/-- § 146 Abs 5: ab wann die Anrechnung wirkt (Monatsnummer).
    @key p146/abs5 -/
def anrechnungAb (wiederauflebenMonat : Nat) (bereitsBezogen : Bool) (eintrittMonat : Nat) : Nat :=
  ASVG.HinterbliebeneAbfindung266.anrechnungAb wiederauflebenMonat bereitsBezogen eintrittMonat

theorem gsvg_abfertigung_und_wiederaufleben :
    abfertigung true false 100000 = some 3500000 ∧ abfertigung false false 100000 = none ∧ abfertigung true true 100000 = none ∧
    wiederauflebenAb .tod true false false 24100 24000 = some 24101 ∧
    wiederauflebenAb .scheidung true false false 24010 24000 = some 24031 ∧
    wiederauflebenAb .scheidung true true false 24100 24000 = none ∧ wiederauflebenAb .tod false false false 24100 24000 = none ∧
    nachAnrechnung 150000 1400000 0 0 false = 50000 ∧ nachAnrechnung 80000 1400000 0 0 false = 0 ∧
    nachAnrechnung 150000 0 35000000 0 true = 150000 ∧ anrechnungAb 100 true 130 = 100 ∧ anrechnungAb 100 false 130 = 131 := by
  decide +kernel

/-- Grenztag der Befristung, Altersgrenze der Waisenpension und Verschulden beim Wiederaufleben. -/
theorem gsvg_hinterbliebene_randfaelle :
    befristet { musterEhe with tod := ⟨2024, 7, 20⟩ } .keine = ja ∧
    waisenAnspruch .eigenesOderWahlkind nein nein nein (ASVG.Kindeseigenschaft.lernend 18) nein false = nein ∧
    waisenAnspruch .eigenesOderWahlkind nein nein nein (ASVG.Kindeseigenschaft.lernend 17) nein false = ja ∧
    wiederauflebenAb .nichtig true false true 24100 24000 = some 24101 ∧
    wiederauflebenAb .nichtig true false false 24100 24000 = none := by decide +kernel

end AustrianLawLean.GSVG.PvHinterbliebene
