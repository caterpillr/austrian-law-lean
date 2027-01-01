import AustrianLawLean.GSVG.PvAlterspension
import AustrianLawLean.BSVG.PvWartezeit
import AustrianLawLean.BSVG.PvKinder
import AustrianLawLean.BSVG.PvBemessung

/-!
# BSVG: Alterspension, Ausmaß, Höherversicherung, Aufschub, Kinderzuschuss, Frühstarterbonus (§§ 121, 125, 130 bis 135a)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 121 (`NOR40043383`), § 125 (`NOR40114622`), § 130 (`NOR40125277`), § 132 (`NOR40043386`), § 133 (`NOR40167818`),
§ 134a (`NOR40259161`), § 135 (`NOR40022086`), § 135a (`NOR40264423`). BGBl. I Nr. 146/2026 ändert keinen dieser
Paragraphen. Beträge 2027 aus BGBl. II Nr. 386/2026.

Ergänzend gelesen: § 419 BSVG (§ 134 tritt mit Ablauf des 31. Dezember 2026 außer Kraft, gilt für Erwerbstätigkeit vor
2027 weiter), § 420 Abs 4 und 5 (Übergang zum Frühstarterbonus).

**Personenkreis:** zuständige Versicherte nach dem BSVG. Alterspension ab Stichtagen 2022; das Ausmaß nach §§ 130 und 134a
nur für vor 1955 Geborene (Stichtag ab 2009 bzw. 2024) — für ab 1955 Geborene gilt das Pensionskonto des APG, und § 121
richtet sich zusätzlich nach § 4 APG. Korridor- und Teilpension regelt das APG und sind hier nicht gerechnet.

**Verhältnis zum GSVG:** §§ 121, 130, 132, 133, 134a, 135 und 135a entsprechen den §§ 130, 139, 141 bis 144a GSVG und werden
mit `GSVG.PvAlterspension` gerechnet; die Verweise auf Kinder (§ 119 statt § 128 GSVG) und Bemessung sind die des BSVG.
Abweichung: § 125 lässt das Erfordernis der dreijährigen Fortführung entfallen, wenn die Witwe oder der Witwer den Betrieb
beim Tod auf gemeinsame Rechnung und Gefahr führte oder darin hauptberuflich beschäftigt war (§ 134 GSVG nicht).

Zitate:
* **§ 121 Abs 1 BSVG:** „nach Vollendung des 65. Lebensjahres (Regelpensionsalter), die Versicherte nach Vollendung des
  60. Lebensjahres (Regelpensionsalter), wenn die Wartezeit (§ 111) erfüllt ist.“
* **§ 125 Abs 1 BSVG:** „wenn die Witwe (der Witwer) den Betrieb mindestens drei Jahre fortgeführt hat.“
* **§ 134a Abs 1 BSVG:** „eine Erhöhung um 5,1% der nach § 130 errechneten Leistung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. 1. 2027 (Justiz, erste zehn Treffer): `BSVG §121` 5, `§125` 1, `§130` 2, `§133` 1, `§135` 3 Treffer;
`§132`, `§134a`, `§135a` 0. VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0107674** (`ECLI:AT:OGH0002:1997:RS0107674`): »der Versicherungsfall des Alters kann nach allen Systemen nur
  einmal eintreten«.
* **OGH RS0085850** (`ECLI:AT:OGH0002:1995:RS0085850`): Die Hinzurechnung nach § 125 geschieht auch trotz deckender
  Kindererziehungsmonate der Witwe oder des Witwers.
* **OGH RS0111128** (`ECLI:AT:OGH0002:1998:RS0111128`): Während des Zivildienstes kein Kinderzuschuss; nachher ist er neu zu
  beantragen. Beachtet über die Kindeseigenschaft (`BSVG.PvKinder`) und den Antrag.

## Spannungen

### § 132 Abs 1: Verweis auf den außer Kraft getretenen § 134

**Art:** Novelle.
**Wortlaut:** „gemäß den §§ 118b, 133 und 134 als geleistet gelten“.
**Rechtsprechung:** nicht abgefragt. § 134 ist mit Ablauf des 31. Dezember 2026 außer Kraft getreten, gilt nach § 419 Abs 4
aber für Erwerbstätigkeit vor 2027 weiter.
**Modell:** keine Auswirkung; die Beiträge sind Eingaben.

## Befunde

* Wer nach dem Tod des Ehegatten den Hof fortführt und die Witwenpension nicht nimmt, bekommt dessen Versicherungsmonate aus
  der Ehe auch ohne drei Jahre Fortführung, wenn der Betrieb schon beim Tod gemeinsam geführt wurde
  (`bsvg_hinzurechnung_ohne_drei_jahre`).

## Annahmen

(1) Fortführung des Betriebs heißt ganze Monate. (2) Ob die Versicherte weiblich ist, ist Eingabe; die Anhebung des
Frauenpensionsalters rechnet `ASVG.Alterspension253`.

## Mutationsprüfung

Ohne tötende Mutante bleiben die Sätze zu Funktionen, die nur an das GSVG weiterreichen; die Rechnung wird dort geprüft. Der
Überlebende in der Testhilfe kind ändert nur Testdaten.

## Nicht modelliert

* @nicht-modelliert p121/abs1/satz2: Anmerkungen zu aufgehobenen Absätzen, kein Normtext.
* @nicht-modelliert p130/abs5/satz3: Anmerkung zum aufgehobenen Abs 6, kein Normtext.
* @nicht-modelliert p132/abs1/satz2: Anmerkung zu aufgehobenen Absätzen, kein Normtext.
* @nicht-modelliert p132/abs4/satz3: Anmerkung zum aufgehobenen Abs 5, kein Normtext.
* @nicht-modelliert p132/abs6/satz2: Die Faktoren setzt eine Verordnung fest; sie sind Eingaben.
* @nicht-modelliert p132/abs6/satz3: Zustimmung des Hauptausschusses, Organisation.
* @nicht-modelliert p134a/abs1/satz5: Anmerkung zum aufgehobenen Abs 2, kein Normtext.
* @nicht-modelliert p135a/abs3/satz2: RIS-Anmerkung mit den Beträgen der Vorjahre, kein Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 121, 125, 130 bis 135a BSVG, OGH RS0085850 | `bsvg_hinzurechnung_ohne_drei_jahre`, `bsvg_ausmass_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvAlterspension

open AustrianLawLean.APG.Pension (Geschlecht)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 121: Anspruch auf Alterspension: Regelpensionsalter am Stichtag (Männer 65, Frauen 60 mit der Anhebung nach § 16 APG)
    und Wartezeit nach § 111; für ab 1955 Geborene zusätzlich § 4 APG. Wie § 130 Abs 1 GSVG.
    @key p121/abs1/satz1 -/
def alterspension (g : Geschlecht) (f : GSVG.PvWartezeit.Fall120) (apg : APG.Pension.Zeiten) (monatVor2005 : Bool) : Wertung :=
  GSVG.PvAlterspension.alterspension g f apg monatVor2005

theorem bsvg_alterspension_beispiel :
    alterspension .maennlich GSVG.PvAlterspension.musterMann ⟨200, 100, 0⟩ false = ja ∧
    alterspension .maennlich { GSVG.PvAlterspension.musterMann with lebensmonate := 779 } ⟨200, 100, 0⟩ false = nein ∧
    alterspension .maennlich { GSVG.PvAlterspension.musterMann with monateImRahmen := 100, beitragsmonate := 100 } ⟨179, 100, 0⟩ false = nein ∧
    alterspension .maennlich { GSVG.PvAlterspension.musterMann with stichtag := ⟨2021, 12, 1⟩ } ⟨200, 100, 0⟩ false = offen ∧
    alterspension .maennlich GSVG.PvAlterspension.musterMann ⟨180, 50, 0⟩ true = ja ∧
    alterspension .maennlich GSVG.PvAlterspension.musterMann ⟨180, 50, 0⟩ false = nein := by
  decide +kernel

/-- § 125 Abs 1 und 3: Versicherungsmonate für eine Alters- oder Erwerbsunfähigkeitsleistung der Witwe (des Witwers, der
    eingetragenen Partner), die den land(forst)wirtschaftlichen Betrieb fortgeführt haben: dazu die während der Ehe erworbenen
    Monate der verstorbenen Person, wenn mindestens drei Jahre (36 Monate) fortgeführt wurde oder beim Tod der Betrieb auf
    gemeinsame Rechnung und Gefahr geführt oder darin hauptberuflich gearbeitet wurde, außer die Witwenpension wird in Anspruch
    genommen.
    @key p125/abs1/satz1
    @key p125/abs1/satz2
    @key p125/abs1/satz3
    @key p125/abs3 -/
def monateHinzurechnung (fortgefuehrtMonate eigene desVerstorbenenWaehrendEhe : Nat) (gemeinsamOderHauptberuflich
    witwenpensionInAnspruch : Bool) : Nat :=
  if decide (0 < fortgefuehrtMonate) && (decide (36 ≤ fortgefuehrtMonate) || gemeinsamOderHauptberuflich) &&
      !witwenpensionInAnspruch then eigene + desVerstorbenenWaehrendEhe else eigene

/-- § 125 Abs 2: Decken sich Kindererziehungszeiten mit den Zeiten der verstorbenen Person, gilt § 114 Abs 3 (die Monate
    zählen mit der höheren Bemessungsgrundlage).
    @key p125/abs2 -/
def bemessungBeiDeckung (bg113 bg114 : Rat) : Rat := BSVG.PvBemessung.bemessungImMonat .andere bg113 bg114

theorem bsvg_hinzurechnung_ohne_drei_jahre :
    monateHinzurechnung 35 100 60 true false = 160 ∧ monateHinzurechnung 35 100 60 false false = 100 ∧
    monateHinzurechnung 36 100 60 false false = 160 ∧ monateHinzurechnung 36 100 60 true true = 100 ∧
    monateHinzurechnung 0 100 60 true false = 100 ∧ monateHinzurechnung 1 100 60 true false = 160 ∧ bemessungBeiDeckung 100 200 = 300 := by decide +kernel

/-- § 130 Abs 1 bis 5 und 7: monatliche Pension in Cent mal 100 000. 1,78 Steigerungspunkte je zwölf Monate, Zurechnung bis 60
    bei Erwerbsunfähigkeit, Verminderung 4,2 % je Jahr, höchstens 15 % (13,8 % bei Erwerbsunfähigkeit), 60-%-Grenze bei
    Zurechnung, dazu der besondere Steigerungsbetrag. `none` für ab 1955 Geborene, Stichtage vor 2009 oder nicht entscheidbares
    Alter. Wie § 139 GSVG.
    @key p130/abs1/satz1
    @key p130/abs1/satz2
    @key p130/abs2/satz1
    @key p130/abs2/satz2
    @key p130/abs2/satz3
    @key p130/abs2/satz4
    @key p130/abs3/satz1
    @key p130/abs3/satz2
    @key p130/abs4/satz1
    @key p130/abs4/satz2
    @key p130/abs4/satz3
    @key p130/abs4/satz4
    @key p130/abs4/satz5
    @key p130/abs4/satz6
    @key p130/abs5/satz1
    @key p130/abs5/satz2
    @key p130/abs7 -/
def ausmass (f : GSVG.PvAlterspension.Fall139) : Option Nat := GSVG.PvAlterspension.ausmass f

/-- Alterspension aus den Gesamtbemessungsgrundlagen des § 116 (`BSVG.PvBemessung.gesamtbemessung`): 480 Monate sind 71,2
    Punkte; ein Jahr vor dem Regelpensionsalter vermindert um 4,2 %. -/
theorem bsvg_ausmass_grenzen :
    ausmass GSVG.PvAlterspension.muster139 = some 14240000000 ∧
    ausmass { GSVG.PvAlterspension.muster139 with monateFrueher := 12 } = some 13641920000 ∧
    ausmass { GSVG.PvAlterspension.muster139 with geburt := ⟨1955, 1, 1⟩ } = none ∧
    ausmass { GSVG.PvAlterspension.muster139 with stichtag := ⟨2008, 12, 1⟩ } = none := by decide +kernel

/-- § 132 Abs 1, 4, 6 und 7: besonderer Steigerungsbetrag je Monat in Cent mal 1 000 000: 1 vH der aufgewerteten Beiträge für
    Zeiten vor 1986 und die Summe der mit Faktor vervielfachten Beiträge je Jahr ab 1986 (`none` bei unbekanntem Faktor).
    @key p132/abs1/satz1
    @key p132/abs4/satz1
    @key p132/abs4/satz2
    @key p132/abs6/satz1
    @key p132/abs7 -/
def besondererSteigerungsbetrag (altAufgewertet : Nat) (jahre : List (Nat × Option Nat)) : Option Nat :=
  GSVG.PvAlterspension.besondererSteigerungsbetrag altAufgewertet jahre

/-- § 133: Beiträge zur freiwilligen Versicherung für Monate, die am Stichtag auch Pflichtbeitrags- oder wirksame
    Ersatzmonate sind, gelten als Höherversicherung; nicht bei Ersatzmonaten nach §§ 107a, 107b und nicht, wenn die
    Teilgutschrift das 420fache der Höchstbeitragsgrundlage nicht überschreitet.
    @key p133/t1/satz1
    @key p133/t1/satz2
    @key p133/z1
    @key p133/z2 -/
def freiwilligAlsHoeher (auchBeitragsOderErsatzmonat ersatzmonat107aOder107b gutschriftNichtUeber420 : Bool) : Bool :=
  GSVG.PvAlterspension.freiwilligAlsHoeher auchBeitragsOderErsatzmonat ersatzmonat107aOder107b gutschriftNichtUeber420

theorem bsvg_hoeherversicherung :
    besondererSteigerungsbetrag 1000 [(1000, some 100000)] = some 110000000 ∧
    besondererSteigerungsbetrag 1000 [(1000, none)] = none ∧
    freiwilligAlsHoeher true false false = true ∧ freiwilligAlsHoeher true true false = false ∧
    freiwilligAlsHoeher true false true = false ∧ freiwilligAlsHoeher false false false = false := by decide +kernel

/-- § 134a Abs 1: erhöhte Alterspension in Cent mal 100 000: 5,1 % je Jahr des Aufschubs nach dem Regelpensionsalter, frühestens
    ab Erfüllung der Wartezeit, höchstens 94,28 % der höchsten Bemessungsgrundlage; nicht, wenn schon ein Pensionsanspruch außer
    aus dem Tod bestand. `leistung`: nach § 130 ohne besonderen Steigerungsbetrag. `none` für ab 1955 Geborene und Stichtage vor
    2024. Wie § 143a GSVG.
    @key p134a/abs1/satz1
    @key p134a/abs1/satz2
    @key p134a/abs1/satz3
    @key p134a/abs1/satz4 -/
def aufschubLeistung (geburt stichtag : Datum) (spaeterAlsRegelalter pensionVorher : Bool) (monateSpaeter davonVorWartezeit : Nat)
    (leistung hoechsteBemessungsgrundlage : Nat) : Option Nat :=
  GSVG.PvAlterspension.aufschubLeistung geburt stichtag spaeterAlsRegelalter pensionVorher monateSpaeter davonVorWartezeit
    leistung hoechsteBemessungsgrundlage

theorem bsvg_aufschub :
    aufschubLeistung ⟨1954, 6, 15⟩ ⟨2024, 1, 1⟩ true false 12 0 100000 200000 = some 10510000000 ∧
    aufschubLeistung ⟨1954, 6, 15⟩ ⟨2024, 1, 1⟩ true false 12 12 100000 200000 = some 10000000000 ∧
    aufschubLeistung ⟨1954, 6, 15⟩ ⟨2024, 1, 1⟩ false false 12 0 100000 200000 = some 10000000000 ∧
    aufschubLeistung ⟨1954, 6, 15⟩ ⟨2024, 1, 1⟩ true true 12 0 100000 200000 = some 10000000000 ∧
    aufschubLeistung ⟨1955, 1, 1⟩ ⟨2024, 1, 1⟩ true false 12 0 100000 200000 = none := by decide +kernel

/-- § 135 Abs 1: Kinderzuschuss zu einer Alters- oder Erwerbsunfähigkeitsleistung für ein Kind nach § 119; über 18 nur auf
    besonderen Antrag.
    @key p135/abs1/satz1
    @key p135/abs1/satz3 -/
def kinderzuschussAnspruch (zuAlterOderErwerbsunfaehigkeit : Bool) (v : BSVG.PvKinder.Verhaeltnis)
    (staendigeHausgemeinschaft unterhaltsberechtigt beideImInland : Wertung) (k : ASVG.Kindeseigenschaft.Kind)
    (freiwilligendienst : Wertung) (antrag : Bool) : Wertung :=
  und (ofBool zuAlterOderErwerbsunfaehigkeit)
    (und (BSVG.PvKinder.istKind v staendigeHausgemeinschaft unterhaltsberechtigt beideImInland k freiwilligendienst)
      (ofBool (decide (k.alter < 18) || antrag)))

/-- § 135 Abs 1 Satz 2 und Abs 2: 29,07 € je Kind, für dasselbe Kind nur einmal.
    @key p135/abs1/satz2
    @key p135/abs2 -/
def kinderzuschuss (kinder beiAnderemBezogen : Nat) : Nat := GSVG.PvAlterspension.kinderzuschuss kinder beiAnderemBezogen

private def kind (alter : Nat) (lernt : Wertung) : ASVG.Kindeseigenschaft.Kind :=
  { alter := alter, ausbildung := lernt, hochschule := false, beihilfeOderZielstrebig := nein, erwerbsunfaehig := nein }

theorem bsvg_kinderzuschuss :
    kinderzuschussAnspruch true .eigenesOderWahlkind nein nein nein (kind 17 nein) nein false = ja ∧
    kinderzuschussAnspruch false .eigenesOderWahlkind nein nein nein (kind 17 nein) nein true = nein ∧
    kinderzuschussAnspruch true .eigenesOderWahlkind nein nein nein (kind 20 ja) nein false = nein ∧
    kinderzuschussAnspruch true .eigenesOderWahlkind nein nein nein (kind 20 ja) nein true = ja ∧
    kinderzuschussAnspruch true .eigenesOderWahlkind nein nein nein (kind 20 nein) nein true = nein ∧
    kinderzuschussAnspruch true .stiefkind nein ja ja (kind 10 nein) nein false = nein ∧
    kinderzuschussAnspruch true .stiefkind ja nein nein (kind 10 nein) nein false = ja ∧
    kinderzuschussAnspruch true .eigenesOderWahlkind nein nein nein (kind 18 ja) nein false = nein ∧
    kinderzuschussAnspruch true .eigenesOderWahlkind nein nein nein (kind 17 ja) nein false = ja ∧
    kinderzuschuss 2 0 = 5814 ∧ kinderzuschuss 2 1 = 2907 := by decide

/-- § 135a Abs 1 bis 3: Frühstarterbonus zu Alters- und Erwerbsunfähigkeitspensionen je Monat in Cent nach dem Jahr der Zuerkennung: je Beitragsmonat vor 20 (höchstens
    60), nur mit mindestens 300 Beitragsmonaten, davon 12 vor 20. Nur Stichtage ab 2022; wer nach dem alten § 111 Abs 8
    verschont ist (§ 420 Abs 4), bekommt ihn nicht. `none` ohne belegten Wert des Jahres. Wie § 144a GSVG.
    @key p135a/abs1/satz1
    @key p135a/abs1/satz2
    @key p135a/abs2
    @key p135a/abs3/satz1 -/
def fruehstarterbonus (stichtag : Datum) (verschontNach111Abs8Alt : Bool) (jahr beitragsmonate vorZwanzig : Nat) : Option Nat :=
  GSVG.PvAlterspension.fruehstarterbonus stichtag verschontNach111Abs8Alt jahr beitragsmonate vorZwanzig

theorem bsvg_fruehstarterbonus :
    fruehstarterbonus ⟨2027, 1, 1⟩ false 2027 300 12 = some 1536 ∧ fruehstarterbonus ⟨2027, 1, 1⟩ false 2027 299 12 = some 0 ∧
    fruehstarterbonus ⟨2027, 1, 1⟩ false 2027 300 11 = some 0 ∧ fruehstarterbonus ⟨2027, 1, 1⟩ false 2027 480 70 = some 7680 ∧
    fruehstarterbonus ⟨2021, 12, 1⟩ false 2027 300 12 = some 0 ∧ fruehstarterbonus ⟨2027, 1, 1⟩ true 2027 300 12 = some 0 ∧
    fruehstarterbonus ⟨2027, 1, 1⟩ false 2028 300 12 = none := by decide +kernel

end AustrianLawLean.BSVG.PvAlterspension
