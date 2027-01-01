import AustrianLawLean.GSVG.PvHinterbliebene
import AustrianLawLean.BSVG.PvKinder

/-!
# BSVG: Hinterbliebenenpensionen: Anspruch, Dauer, Waisen, Abfertigung, Wiederaufleben (§§ 126 bis 129, 137)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 126 (`NOR40120842`), § 127 (`NOR40264434`), § 128 (`NOR40154188`), § 129 (`NOR40006177`), § 137 (`NOR40006187`).
BGBl. I Nr. 146/2026 ändert keinen dieser Paragraphen.

**Personenkreis:** Hinterbliebene nach Versicherten, für die das BSVG zuständig ist (`BSVG.PvWanderversicherung`). Die
Befristung nach § 127 Abs 2 wird für Todesfälle ab 20. Juli 2024 gerechnet, sonst `offen`.

**Verhältnis zum GSVG:** §§ 126 bis 128 und 137 entsprechen den §§ 135 bis 137 und 146 GSVG und werden mit
`GSVG.PvHinterbliebene` gerechnet; § 129 verweist auf § 119 Abs 1 Z 1 bis 4 und Abs 2 (`BSVG.PvKinder`). § 137 Abs 4 Satz 3
verweist für das Einkommen aus dem Betrieb auf § 140 Abs 5 und 6 (GSVG: § 149).

Zitate:
* **§ 127 Abs 2 BSVG:** „bis zum Ablauf von 30 Kalendermonaten nach dem Letzten des Monats des Todes“.
* **§ 129 BSVG:** „Über das vollendete 18. Lebensjahr hinaus wird eine Waisenpension nur auf besonderen Antrag gewährt.“
* **§ 137 Abs 1 BSVG:** „gebührt eine Abfertigung in der Höhe des 35fachen der Witwen(Witwer)pension“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. 1. 2027 (Justiz): `BSVG §127` 1 Treffer, `§126`, `§128`, `§129`, `§137` 0. VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0085188** (`ECLI:AT:OGH0002:1993:RS0085188`): Eine Abgeltung des Unterhaltsanspruchs durch eine Zahlung, mit der die
  geschiedene Frau eine Liegenschaft kaufen sollte, begründet keinen Anspruch auf Witwenpension. Lehre: Ob Unterhalt
  „geschuldet oder geleistet“ wurde, ist Eingabe.

## Spannungen

**Zu § 127 Abs 2 Z 2:** Genannt sind Pensionen aus dem Versicherungsfall des Alters oder der geminderten Arbeitsfähigkeit, nicht
die Erwerbsunfähigkeitspension. `befristet` gibt bei ihr nur dann eine Antwort, wenn beide Lesarten dasselbe ergeben.

## Befunde

* Eine junge Witwe ohne Kind, deren Ehe unter zehn Jahre gedauert hat, bekommt die Witwenpension nur 30 Monate
  (`bsvg_witwe_befristet`).

## Annahmen

(1) Ehedauer und Alter sind Zahlen wie in `ASVG.Witwenpension258.Ehe`. (2) Das Wiederaufleben und die Anrechnung rechnen
Monatsnummern.

## Mutationsprüfung

Die Überlebenden vertauschen Glieder einer Und-Verknüpfung (weitergewaehrung) oder die Summanden (monateZusammen): gleichwertig.

## Nicht modelliert

* @nicht-modelliert p137/abs4/satz3: Die Ermittlung des Betriebseinkommens nach § 140 Abs 5 und 6 ist Eingabe; sie gehört zur
  Ausgleichszulage (nächstes Paket).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 126 bis 129, 137 BSVG, OGH RS0085188 | `bsvg_witwe_befristet`, `bsvg_waisen_kreis`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvHinterbliebene

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Witwenpension258 (Ehe Geschieden musterEhe musterGeschieden)
open AustrianLawLean.GSVG.PvHinterbliebene (PensionBeiHeirat)

/-- § 126: Hinterbliebenenpensionen brauchen die Wartezeit (§ 111) und die besonderen Voraussetzungen der §§ 127 und 129; wer
    bis zum Tod Anspruch auf eine Pension nach dem BSVG hatte, hat die Wartezeit erfüllt.
    @key p126/t1/satz1
    @key p126/t1/satz2 -/
def hinterbliebenenpension (wartezeit : Wertung) (pensionBisZumTod : Bool) (besondereVoraussetzungen : Wertung) : Wertung :=
  GSVG.PvHinterbliebene.hinterbliebenenpension wartezeit pensionBisZumTod besondereVoraussetzungen

/-- § 127 Abs 1 und § 128: Witwe, Witwer und hinterbliebene eingetragene Partner.
    @key p127/abs1
    @key p128/t1 -/
def witwenpensionAnspruch (verheiratet eingetragenePartnerschaft : Bool) (wartezeit : Wertung) : Wertung :=
  GSVG.PvHinterbliebene.witwenpensionAnspruch verheiratet eingetragenePartnerschaft wartezeit

/-- § 127 Abs 3: keine Befristung bei einem Kind aus der Ehe, einem gemeinsamen Kind vor der Ehe, Schwangerschaft, einem
    waisenpensionsberechtigten Kind im Haushalt oder bei erneuter Heirat der früheren Ehegatten.
    @key p127/abs3/satz1
    @key p127/abs3/z1
    @key p127/abs3/z2 -/
def ausnahme (e : Ehe) : Wertung := GSVG.PvHinterbliebene.ausnahme e

/-- § 127 Abs 2 und 3: Ist die Pension auf 30 Monate befristet (unter 35 ohne zehn Jahre Ehe; Heirat mit Pensionsbezug; Heirat
    im Alter)? Hatte die verstorbene Person eine Erwerbsunfähigkeitspension, nur entschieden, wenn beide Lesarten dasselbe
    ergeben.
    @key p127/abs2/satz1
    @key p127/abs2/z1
    @key p127/abs2/z2/satz1
    @key p127/abs2/z2/lita
    @key p127/abs2/z2/litb
    @key p127/abs2/z2/litc
    @key p127/abs2/z3 -/
def befristet (e : Ehe) (p : PensionBeiHeirat) : Wertung := GSVG.PvHinterbliebene.befristet e p

/-- § 127 Abs 2: letzter Tag der befristeten Pension, 30 Kalendermonate nach dem Letzten des Todesmonats. -/
def befristungsende (tod : Datum) : Datum := GSVG.PvHinterbliebene.befristungsende tod

/-- § 127 Abs 2 Schlussteil Satz 1: Weitergewährung bei voraussichtlich dauernder Invalidität nach dem ASVG und Antrag binnen
    drei Monaten nach dem Wegfall.
    @key p127/abs2/s1/satz1 -/
def weitergewaehrung (ende antrag : Datum) (invalidBeimAblauf voraussichtlichDauerhaft : Wertung) : Wertung :=
  GSVG.PvHinterbliebene.weitergewaehrung ende antrag invalidBeimAblauf voraussichtlichDauerhaft

/-- § 127 Abs 2 Schlussteil Satz 2: Die befristete oder weitergewährte Pension erlischt bei Wiederverehelichung oder
    eingetragener Partnerschaft. Für die unbefristete sagt der Satz nichts (`offen`).
    @key p127/abs2/s1/satz2 -/
def erlischt (befristetOderWeitergewaehrt verheiratet eingetragenePartnerschaft : Bool) : Wertung :=
  GSVG.PvHinterbliebene.erlischt befristetOderWeitergewaehrt verheiratet eingetragenePartnerschaft

/-- § 127 Abs 4: Anspruch nach früherer Ehe (Titel lit a bis c, lit d nur bei zehnjähriger Ehe, nicht nach neuer Ehe).
    @key p127/abs4/satz1
    @key p127/abs4/z1
    @key p127/abs4/z2
    @key p127/abs4/s1
    @key p127/abs4/lita
    @key p127/abs4/litb
    @key p127/abs4/litc
    @key p127/abs4/litd
    @key p127/abs4/s2 -/
def geschiedenAnspruch (g : Geschieden) : Wertung := GSVG.PvHinterbliebene.geschiedenAnspruch g

/-- § 127 Abs 5: Zeiten der eingetragenen Partnerschaft und der Ehe mit derselben Person zählen zusammen.
    @key p127/abs5 -/
def monateZusammen (ehe partnerschaft : Nat) : Nat := GSVG.PvHinterbliebene.monateZusammen ehe partnerschaft

/-- § 129: Waisenpension für Kinder nach § 119 Abs 1 Z 1 bis 4 und Abs 2 (nicht Enkel); über 18 nur auf Antrag.
    @key p129/t1/satz1
    @key p129/t1/satz2 -/
def waisenAnspruch (v : BSVG.PvKinder.Verhaeltnis) (staendigeHausgemeinschaft unterhaltsberechtigt beideImInland : Wertung)
    (k : ASVG.Kindeseigenschaft.Kind) (freiwilligendienst : Wertung) (antrag : Bool) : Wertung :=
  match v with
  | .enkel => nein
  | w => und (BSVG.PvKinder.istKind w staendigeHausgemeinschaft unterhaltsberechtigt beideImInland k freiwilligendienst)
      (ofBool (decide (k.alter < 18) || antrag))

/-- § 137 Abs 1: Abfertigung in Höhe des 35fachen (ohne Ausgleichszulage) bei Wiederverehelichung, außer bei der befristeten
    Pension; `none` ohne Wiederverehelichung oder bei Befristung.
    @key p137/abs1 -/
def abfertigung (wiederverehelicht befristet : Bool) (witwenpensionOhneAusgleichszulage : Nat) : Option Nat :=
  GSVG.PvHinterbliebene.abfertigung wiederverehelicht befristet witwenpensionOhneAusgleichszulage

/-- § 137 Abs 2 und 3: Monat, ab dem die Pension wieder auflebt (Antrag; Auflösung der neuen Ehe ohne alleiniges oder
    überwiegendes Verschulden, bei Nichtigerklärung schuldlos; frühestens zweieinhalb Jahre nach dem Erlöschen), `none` ohne
    Wiederaufleben.
    @key p137/abs2/satz1
    @key p137/abs2/lita
    @key p137/abs2/litb
    @key p137/abs3 -/
def wiederauflebenAb (ende : ASVG.HinterbliebeneAbfindung266.EheEnde) (antrag alleinOderUeberwiegendSchuld schuldlos : Bool)
    (antragMonat erloschenMonat : Nat) : Option Nat :=
  GSVG.PvHinterbliebene.wiederauflebenAb ende antrag alleinOderUeberwiegendSchuld schuldlos antragMonat erloschenMonat

/-- § 137 Abs 4: wiederaufgelebte Pension nach Anrechnung von Unterhalt (ein Vierzehntel), Einkünften und Kapitalabfindung
    (4 % jährlich, ein Vierzehntel); ohne Anrechnung, wenn das Abfindungskapital unverschuldet untergegangen ist. Cent je Monat.
    @key p137/abs4/satz1
    @key p137/abs4/satz2
    @key p137/abs4/satz4
    @key p137/abs4/satz5 -/
def nachAnrechnung (pension : Rat) (unterhaltImJahr kapitalabfindung einkuenfteMonat : Nat) (kapitalOhneVorsatzUntergegangen : Bool) :
    Rat :=
  GSVG.PvHinterbliebene.nachAnrechnung pension unterhaltImJahr kapitalabfindung einkuenfteMonat kapitalOhneVorsatzUntergegangen

/-- § 137 Abs 5: ab wann die Anrechnung wirkt (Monatsnummer).
    @key p137/abs5 -/
def anrechnungAb (wiederauflebenMonat : Nat) (bereitsBezogen : Bool) (eintrittMonat : Nat) : Nat :=
  GSVG.PvHinterbliebene.anrechnungAb wiederauflebenMonat bereitsBezogen eintrittMonat

theorem bsvg_anspruch :
    hinterbliebenenpension nein true ja = ja ∧ hinterbliebenenpension nein false ja = nein ∧
    hinterbliebenenpension offen false ja = offen ∧ hinterbliebenenpension ja false nein = nein ∧
    witwenpensionAnspruch true false ja = ja ∧ witwenpensionAnspruch false true ja = ja ∧
    witwenpensionAnspruch false false ja = nein ∧ witwenpensionAnspruch true false nein = nein := by decide

theorem bsvg_witwe_befristet :
    befristet musterEhe .keine = ja ∧ befristet { musterEhe with ehemonate := 120 } .keine = nein ∧
    befristet { musterEhe with ehemonate := 119 } .keine = ja ∧ befristet { musterEhe with kindInEhe := true } .keine = nein ∧
    befristet { musterEhe with witweSchwanger := true } .keine = nein ∧
    befristet { musterEhe with wiederheirat := offen } .keine = offen ∧
    befristet { musterEhe with geburtUeberlebend := ⟨1990, 1, 14⟩ } .keine = nein ∧
    befristet { musterEhe with tod := ⟨2024, 7, 19⟩ } .keine = offen ∧
    befristet { musterEhe with tod := ⟨2024, 7, 20⟩ } .keine = ja ∧
    befristet { ASVG.Witwenpension258.musterPensionistenehe with geburtVerstorben := ⟨1950, 6, 1⟩ } .erwerbsunfaehigkeitGsvg = offen ∧
    ausnahme { musterEhe with gemeinsamesKindVorEhe := true } = ja ∧ ausnahme musterEhe = nein ∧
    befristungsende ⟨2026, 1, 15⟩ = ⟨2028, 7, 31⟩ ∧
    weitergewaehrung ⟨2028, 7, 31⟩ ⟨2028, 10, 31⟩ ja ja = ja ∧ weitergewaehrung ⟨2028, 7, 31⟩ ⟨2028, 11, 3⟩ ja ja = nein ∧
    weitergewaehrung ⟨2028, 7, 31⟩ ⟨2028, 10, 2⟩ ja nein = nein ∧ erlischt true true false = ja ∧
    erlischt true false true = ja ∧ erlischt true false false = nein ∧ erlischt false true false = offen := by decide +kernel

theorem bsvg_geschiedene :
    geschiedenAnspruch musterGeschieden = ja ∧ geschiedenAnspruch { musterGeschieden with neueEhe := true } = nein ∧
    geschiedenAnspruch { musterGeschieden with geschuldetOderGeleistet := nein } = nein ∧ monateZusammen 100 20 = 120 := by
  decide

theorem bsvg_waisen_kreis :
    waisenAnspruch .eigenesOderWahlkind nein nein nein (ASVG.Kindeseigenschaft.ohneGrund 17) nein false = ja ∧
    waisenAnspruch .stiefkind nein nein nein (ASVG.Kindeseigenschaft.ohneGrund 17) nein false = nein ∧
    waisenAnspruch .stiefkind ja nein nein (ASVG.Kindeseigenschaft.ohneGrund 17) nein false = ja ∧
    waisenAnspruch .enkel ja ja ja (ASVG.Kindeseigenschaft.ohneGrund 5) nein false = nein ∧
    waisenAnspruch .eigenesOderWahlkind nein nein nein (ASVG.Kindeseigenschaft.lernend 17) nein false = ja ∧
    waisenAnspruch .eigenesOderWahlkind nein nein nein (ASVG.Kindeseigenschaft.lernend 18) nein false = nein ∧
    waisenAnspruch .eigenesOderWahlkind nein nein nein (ASVG.Kindeseigenschaft.lernend 19) nein true = ja := by decide +kernel

theorem bsvg_abfertigung_und_wiederaufleben :
    abfertigung true false 100000 = some 3500000 ∧ abfertigung false false 100000 = none ∧ abfertigung true true 100000 = none ∧
    wiederauflebenAb .tod true false false 24100 24000 = some 24101 ∧
    wiederauflebenAb .scheidung true false false 24010 24000 = some 24031 ∧
    wiederauflebenAb .scheidung true true false 24100 24000 = none ∧ wiederauflebenAb .tod false false false 24100 24000 = none ∧
    wiederauflebenAb .nichtig true false true 24100 24000 = some 24101 ∧
    wiederauflebenAb .nichtig true false false 24100 24000 = none ∧
    nachAnrechnung 150000 1400000 0 0 false = 50000 ∧ nachAnrechnung 80000 1400000 0 0 false = 0 ∧
    nachAnrechnung 150000 0 35000000 0 true = 150000 ∧ anrechnungAb 100 true 130 = 100 ∧ anrechnungAb 100 false 130 = 131 := by
  decide +kernel

end AustrianLawLean.BSVG.PvHinterbliebene
