import AustrianLawLean.ASVG.Alterspension253
import AustrianLawLean.ASVG.Invaliditaet255
import AustrianLawLean.ASVG.Invaliditaetspension254
import AustrianLawLean.ASVG.Witwenpension258
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WegfallFrist

/-!
# Knappschaftliche Pensionsversicherung (§§ 275 bis 289 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 275 (`NOR40027903`), § 276
(`NOR40043200`), § 276e (`NOR40191774`), § 276f (`NOR40147044`), § 277 (`NOR40276440`), § 278 (`NOR12115998`), § 279 (`NOR40276441`), § 280
(`NOR12093802`), § 280a (`NOR40190820`), § 280b (`NOR40206244`), § 281 (`NOR40276442`), § 282 (`NOR40276443`), § 283 (`NOR40188795`), § 284
(`NOR40125001`), § 284c (`NOR40049750`), § 285 (`NOR40018093`), § 288 (`NOR40188796`), § 289 (`NOR40043203`). Kinderzuschüsse (§ 286)
und Frühstarterbonus (§ 286a) stehen in `ASVG.Kinderzuschuss262`, die Abfindung (§ 291) in `ASVG.HinterbliebeneAbfindung266`.

Nur für Verweise zitiert: § 254 (`NOR40275020`), § 256 in der Fassung vom 31. Dezember 2013 (`NOR12093769`), § 607 (`NOR40196120`).

Zitate:
* **§ 275 Abs 1 ASVG:** „Anspruch auf Knappschaftssold hat der Versicherte, der das 45. Lebensjahr vollendet hat, wenn die Wartezeit erfüllt
  ist (§ 236).“
* **§ 276 Abs 2 ASVG:** „Anspruch auf Knappschaftsalterspension hat ferner der männliche Versicherte nach Vollendung des 60. Lebensjahres,
  wenn er die Wartezeit (§ 236) für den Knappschaftssold erfüllt hat.“
* **§ 278 ASVG:** „Als dienstunfähig gilt der Versicherte, der infolge seines körperlichen oder geistigen Zustandes weder imstande ist, die
  von ihm bisher verrichtete Tätigkeit noch andere im wesentlichen gleichartige und nicht erheblich geringer entlohnte Tätigkeiten von
  Personen mit ähnlicher Ausbildung sowie gleichwertigen Kenntnissen und Fähigkeiten auszuüben.“
* **§ 280 ASVG:** „Als invalid gilt der Versicherte, der die im § 255 angeführten Voraussetzungen erfüllt.“
* **§ 283 ASVG:** „Der Knappschaftssold beträgt monatlich 80,30 €“ (sowie die jährlich valorisierten Beträge).
* **§ 284 Z 3 ASVG:** „Statt 1,78 Steigerungspunkten sind jeweils 1,955 Steigerungspunkte und statt 4,2% der Leistung sind jeweils 4,45% der
  Leistung heranzuziehen; das Höchstausmaß der Verminderung beträgt 15,575% der Leistung, handelt es sich jedoch um eine
  Knappschaftsvollpension, so beträgt das Höchstausmaß der Verminderung 14,3 % der Leistung.“
* **§ 284c ASVG:** „ist § 261c so anzuwenden, dass an die Stelle des Prozentsatzes von 91,76 der Prozentsatz von 99,79 tritt.“
* **§ 285 Abs 2 ASVG:** „wobei für jeden Versicherungsmonat ein Zehntel eines Steigerungspunktes gebührt.“
* **§ 288 Abs 1 ASVG:** „1 204,70 € (Anm. 1), insgesamt jedoch höchstens das 10fache dieses Betrages.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Beträge 2027 stehen in BGBl. II Nr. 386/2026.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §275‘ bis ‚§278‘, ‚§282‘ bis ‚§289‘: keine Treffer; ‚§279‘ und ‚§280‘: 1; ‚§281‘: 2).
VwGH und VfGH nicht abgefragt.
* **OGH RS0107808** (`ECLI:AT:OGH0002:1997:RS0107808`): »Bei einem mit Hilfsarbeiten im Bergbau betraut gewesenen Arbeiter sind im Bereich
  der Knappschaftsvollpension für die Frage der Invalidität die allgemein für Arbeiter geltenden Regelungen anzuwenden. Einschränkungen auf
  Tätigkeiten in bergmännischen Betrieben bestehen nicht.«

* **§ 254 Abs 3 ASVG:** Nach Anfall einer Alterspension (außer Knappschaftssold) oder einer Erwerbsunfähigkeitspension nach GSVG oder BSVG
  „kann ein Anspruch auf Invaliditätspension nicht mehr entstehen“.
* **§ 256 Abs 1 und 2 ASVG** in der Fassung vom 31. Dezember 2013 (`NOR12093769`): „gebührt längstens für die Dauer von 24 Monaten ab dem
  Stichtag.“ „ohne zeitliche Befristung zuzuerkennen, wenn auf Grund des körperlichen oder geistigen Zustandes dauernde Invalidität
  (Berufsunfähigkeit, Dienstunfähigkeit) anzunehmen ist.“
* **§ 607 Abs 17 ASVG** (zu § 284 Z 3): Für Stichtage 2004 bis 2008 ersetzen 2,135, 2,095, 2,055, 2,015 und 1,975 Steigerungspunkte die
  1,955.
* **§ 607 Abs 7 ASVG:** Wer die Anspruchsvoraussetzungen spätestens am 31. Dezember 2003 erfüllt, für den gelten §§ 261c und 284c in der
  Fassung dieses Tages weiter, sofern günstiger.

## Annahmen und Lesarten

* Die Wartezeit nach § 236 (samt den bergmännischen Monaten) und ‚männlich‘ sind Eingaben.
* § 281 Abs 1: ‚wenn der Versicherte mindestens ein volles Jahr‘ aufweist und Knappschaftssold bezogen hat oder beziehen hätte können; die
  Gewinnungshauertätigkeit (Anlage 10) ist Eingabe in vollen Jahren.

## Spannungen

### § 284c nennt einen Prozentsatz, den § 261c nicht mehr enthält

**Art:** Novelle

**Wortlaut:** § 284c ersetzt in § 261c den Prozentsatz 91,76; die geltende Fassung von § 261c Abs 1 nennt 94,28. Die Fassung
`NOR40049423` (Stichtage 2004 bis 2023) nannte 91,76, dort ist die Ersetzung eindeutig. Für Altfälle hält § 607 Abs 7 die Fassung vom
31. Dezember 2003 aufrecht.

**Rechtsprechung:** Keine Rechtssätze zu § 284c gefunden (OGH, Rechtssätze, 29. Dezember 2026); Volltextsuche nicht durchgeführt.

**Modell:** `aufschubDeckel` setzt für Stichtage 2004 bis 2023 die Obergrenze 99,79 an. Ab 2024 rechnet es beide Lesarten (die Ersetzung geht
leer aus, oder 99,79 tritt an die Stelle der Obergrenze) und antwortet nur, wenn sie zum gleichen Ergebnis führen. Vor 2004 und in Altfällen
nach § 607 Abs 7 gibt es `none`.

## Befunde

* **§ 284c läuft seit 2024 ins Leere** (`asvg_knappschaft_aufschub_lesarten`): Bei einer Knappschaftsalterspension mit Aufschub hängt das Ergebnis von
  der Lesart ab, sobald die erhöhte Leistung über 94,28 vH der Bemessungsgrundlage liegt.

## Mutationstest

`tools/mutiere.py` (29. Dezember 2026): Ein Mutant in `medizinischeRehabilitation` (zwei Bewertungen vertauscht) überlebt und ist
gleichwertig, weil beide nur gemeinsam mit ‚und‘ wirken. Ebenfalls gleichwertig: die Grenze ‚vor 2004‘ in `punkteJeJahr` (2004 ist ein
eigener Fall davor) und die vertauschten Faktoren in `steigerungspunkte` (Produkt).

## Nicht modelliert

* @nicht-modelliert 10008147/p284/z4/satz2: Aufhebungsvermerk (Z 5), kein Normsatz.
* @nicht-modelliert 10008147/p276/abs1/satz2: Verweis auf die Berechnungsvorschriften der §§ 261, 261c; die Abweichungen rechnen
  `verminderung` und `aufschubDeckel` (§§ 284, 284c).
* @nicht-modelliert 10008147/p280a/t1/satz2: Verfahrensregel (gesonderter Bescheid).
* @nicht-modelliert 10008147/p280b/t1/satz2: Verfahrensregel (gesonderter Feststellungsbescheid).
* @nicht-modelliert 10008147/p280b/t1/satz3: Verweis auf § 223 Abs 2 (Stichtag); Eingabe.
* @nicht-modelliert 10008147/p282/t1: Verweisung auf die §§ 257 bis 260; deren Funktionen (`ASVG.Witwenpension258`,
  `ASVG.Kindeseigenschaft`) unterscheiden nicht nach dem Zweig, eine eigene Rechtsfolge entsteht nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 275 bis 289 ASVG (Knappschaftssold, -pension, -vollpension, Bergmannstreuegeld, Ausmaß), OGH RS0107808 | `asvg_knappschaft_aufschub_lesarten`, `asvg_knappschaft_treuegeld`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Knappschaft275

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.APG.Pension (Geschlecht Geburt)

/-! ## §§ 275 bis 276: Sold und Alterspension -/

/-- § 275 Abs 1: Knappschaftssold ab 45 und mit erfüllter Wartezeit.
    @key 10008147/p275/abs1 -/
def soldAnspruch (lebensjahre : Nat) (wartezeit : Wertung) : Wertung := und (ofBool (decide (45 ≤ lebensjahre))) wartezeit

theorem asvg_knappschaftssold_alter :
    soldAnspruch 45 ja = ja ∧ soldAnspruch 44 ja = nein ∧ soldAnspruch 45 offen = offen ∧ soldAnspruch 45 nein = nein := by decide

/-- Zustand des Knappschaftssoldes. -/
inductive SoldStand where
  | laeuft
  | ruht
  | weggefallen
  deriving DecidableEq, Repr

/-- § 275 Abs 2: Ruht ab dem Anfall einer Leistung wegen geminderter Arbeitsfähigkeit oder einer vorzeitigen Knappschaftsalterspension,
    solange sie bescheidmäßig zuerkannt ist; fällt mit der Knappschaftsalterspension weg.
    @key 10008147/p275/abs2/satz1
    @key 10008147/p275/abs2/satz2 -/
def soldStand (geminderteArbeitsfaehigkeitOderVorzeitig knappschaftsalterspension : Bool) : SoldStand :=
  if knappschaftsalterspension then .weggefallen
  else if geminderteArbeitsfaehigkeitOderVorzeitig then .ruht else .laeuft

theorem asvg_knappschaftssold_ruhen :
    soldStand false false = .laeuft ∧ soldStand true false = .ruht ∧ soldStand false true = .weggefallen ∧
    soldStand true true = .weggefallen := by decide

/-- § 276 Abs 1 Satz 1 (§ 253 entsprechend): Anspruch auf Knappschaftsalterspension.
    @key 10008147/p276/abs1/satz1 -/
def alterspensionAnspruch (g : Geschlecht) (b : Geburt) (lebensmonate : Nat) (wartezeit : Wertung) : Wertung :=
  Alterspension253.anspruch g b lebensmonate wartezeit

/-- § 276 Abs 2: zusätzlich der männliche Versicherte ab 60 mit der Wartezeit für den Knappschaftssold.
    @key 10008147/p276/abs2 -/
def alterspensionAb60 (maennlich : Bool) (lebensjahre : Nat) (wartezeitSold : Wertung) : Wertung :=
  und (ofBool (maennlich && decide (60 ≤ lebensjahre))) wartezeitSold

theorem asvg_knappschaft_alter_60 :
    alterspensionAb60 true 60 ja = ja ∧ alterspensionAb60 true 59 ja = nein ∧ alterspensionAb60 false 65 ja = nein ∧
    alterspensionAb60 true 60 offen = offen := by decide

/-! ## §§ 276e, 276f: Rehabilitation -/

/-- § 276e: berufliche Rehabilitation wie § 270a, für die Knappschaftsvollpension oder das Rehabilitationsgeld (§ 253e Abs 1 Satz 2, 3 und
    Abs 2 bis 7 entsprechend).
    @key 10008147/p276e/t1/satz1
    @key 10008147/p276e/t1/satz2 -/
def beruflicheRehabilitation (geburtstag : Datum) (voraussetzungen ohneMonate : Wertung) (ersatzweg : Bool) : Wertung :=
  Invaliditaetspension254.beruflicheRehabilitation geburtstag voraussetzungen ohneMonate ersatzweg

/-- § 276f: medizinische Maßnahmen bei bescheidmäßig festgestellter vorübergehender Invalidität von mindestens sechs Monaten.
    @key 10008147/p276f/abs1
    @key 10008147/p276f/abs2/satz1
    @key 10008147/p276f/abs2/satz2
    @key 10008147/p276f/abs3 -/
def medizinischeRehabilitation (tag : Datum) (bescheid : Bool) (voraussichtlicheMonate : Nat) (notwendigUndZweckmaessig massGerecht : Wertung) :
    Wertung :=
  Invaliditaetspension254.medizinischeRehabilitation tag bescheid voraussichtlicheMonate notwendigUndZweckmaessig massGerecht

theorem asvg_knappschaft_reha :
    beruflicheRehabilitation ⟨1975, 1, 1⟩ ja nein false = ja ∧ beruflicheRehabilitation ⟨1960, 1, 1⟩ ja ja true = offen ∧
    beruflicheRehabilitation ⟨1975, 1, 1⟩ nein ja true = ja ∧ beruflicheRehabilitation ⟨1975, 1, 1⟩ nein ja false = nein ∧
    medizinischeRehabilitation ⟨2026, 1, 1⟩ true 6 ja ja = ja ∧ medizinischeRehabilitation ⟨2026, 1, 1⟩ true 5 ja ja = nein := by decide

/-! ## §§ 277 und 278: Knappschaftspension -/

/-- § 278: dienstunfähig, wer weder die bisherige noch eine gleichartige, nicht erheblich geringer entlohnte Tätigkeit ausüben kann.
    `bisherige`: kann die bisherige Tätigkeit noch ausüben; `gleichartige`: kann eine gleichartige ausüben.
    @key 10008147/p278/t1 -/
def dienstunfaehig (kannBisherige kannGleichartige : Wertung) : Wertung := und (nicht kannBisherige) (nicht kannGleichartige)

theorem asvg_dienstunfaehig_beide :
    dienstunfaehig nein nein = ja ∧ dienstunfaehig ja nein = nein ∧ dienstunfaehig nein ja = nein ∧
    dienstunfaehig offen nein = offen ∧ dienstunfaehig offen ja = nein := by decide

/-- § 277 Abs 1 und 2: Knappschaftspension bei Dienstunfähigkeit von voraussichtlich sechs Monaten und erfüllter Wartezeit; nicht mehr nach
    Anfall einer Alters- oder (GSVG, BSVG) Erwerbsunfähigkeitspension (§ 254 Abs 3, `fruehereEigenpension`; der Knappschaftssold zählt nicht).
    @key 10008147/p277/abs1/satz1
    @key 10008147/p277/abs1/z1
    @key 10008147/p277/abs1/z2
    @key 10008147/p277/abs2 -/
def knappschaftspensionAnspruch (dienstunfaehig : Wertung) (voraussichtlicheMonate : Nat) (wartezeit : Wertung)
    (fruehereEigenpension : Bool) : Wertung :=
  und (ofBool (!fruehereEigenpension)) (und dienstunfaehig (und (ofBool (decide (6 ≤ voraussichtlicheMonate))) wartezeit))

/-- Dauer des Pensionsanspruchs nach § 256 aF. -/
inductive Dauer where
  | laengstens24Monate
  | unbefristet
  | offen
  deriving DecidableEq, Repr

/-- § 277 Abs 2 mit § 256 Abs 1 und 2 aF: längstens 24 Monate, ohne Befristung bei anzunehmender dauernder Dienstunfähigkeit.
    @key 10008147/p277/abs2 -/
def pensionDauer : Wertung → Dauer
  | ja => .unbefristet
  | nein => .laengstens24Monate
  | Wertung.offen => .offen

/-- § 256 Abs 1 Satz 2 aF: weitere Zuerkennung für längstens 24 Monate, wenn die Minderung der Arbeitsfähigkeit (hier die
    Dienstunfähigkeit) weiterbesteht und der Antrag innerhalb von drei Monaten nach dem Wegfall gestellt wird. `befristungsEnde`:
    letzter Tag der befristeten Pension; `antrag`: Tag des Antrags. -/
def weiterzuerkennung (weiterGemindert : Wertung) (befristungsEnde antrag : Grundlagen.Datum) : Wertung :=
  und weiterGemindert (Grundlagen.WegfallFrist.rechtzeitigNachWegfall befristungsEnde antrag)

theorem asvg_knappschaftspension_dauer :
    pensionDauer ja = .unbefristet ∧ pensionDauer nein = .laengstens24Monate ∧ pensionDauer offen = .offen ∧
    weiterzuerkennung ja ⟨2026, 6, 30⟩ ⟨2026, 9, 30⟩ = ja ∧ weiterzuerkennung ja ⟨2026, 6, 30⟩ ⟨2026, 10, 1⟩ = nein ∧
    weiterzuerkennung nein ⟨2026, 6, 30⟩ ⟨2026, 9, 30⟩ = nein := by decide +kernel

/-- § 277 Abs 3: ruht neben Knappschaftsvoll-, Invaliditäts-, Berufsunfähigkeits- oder Erwerbsunfähigkeitspension, fällt mit der
    Alterspension weg.
    @key 10008147/p277/abs3/satz1
    @key 10008147/p277/abs3/satz2 -/
def pensionStand (andereGeminderteArbeitsfaehigkeit alterspension : Bool) : SoldStand :=
  soldStand andereGeminderteArbeitsfaehigkeit alterspension

theorem asvg_knappschaftspension :
    knappschaftspensionAnspruch ja 6 ja false = ja ∧ knappschaftspensionAnspruch ja 5 ja false = nein ∧
    knappschaftspensionAnspruch ja 6 nein false = nein ∧ knappschaftspensionAnspruch offen 6 ja false = offen ∧
    knappschaftspensionAnspruch ja 6 ja true = nein ∧
    pensionStand true false = .ruht ∧ pensionStand false true = .weggefallen ∧ pensionStand false false = .laeuft := by decide

/-! ## §§ 279 bis 280b: Knappschaftsvollpension -/

/-- § 280: invalid wie nach § 255 (RS0107808: ohne Beschränkung auf bergmännische Betriebe).
    @key 10008147/p280/t1 -/
def invalid (stichtag : Datum) (f : Invaliditaet255.Fall) : Wertung := Invaliditaet255.invalid stichtag f

/-- § 279 Abs 1 und 3 (mit § 254 Abs 3): Anspruch auf Knappschaftsvollpension; die Voraussetzung der Z 4 ist hier nur die
    Knappschaftsalterspension.
    @key 10008147/p279/abs1/satz1
    @key 10008147/p279/abs1/z1
    @key 10008147/p279/abs1/z2
    @key 10008147/p279/abs1/z3
    @key 10008147/p279/abs1/z4
    @key 10008147/p279/abs3 -/
def vollpensionAnspruch (geburtstag stichtag : Datum) (f : Invaliditaet255.Fall) (dauerhaft rechtsanspruchRehabilitation : Wertung)
    (wartezeitErfuellt knappschaftsalterspensionErfuellt fruehereEigenpension : Bool) : Wertung :=
  Invaliditaetspension254.anspruch
    ⟨geburtstag, stichtag, invalid stichtag f, dauerhaft, rechtsanspruchRehabilitation, wartezeitErfuellt, knappschaftsalterspensionErfuellt,
      fruehereEigenpension⟩

/-- § 280a Satz 1: gesonderter Feststellungsantrag wie § 255a.
    @key 10008147/p280a/t1/satz1 -/
def feststellungsantrag (nurZurRehabilitationspruefung vorPensionsantrag : Bool) : Wertung :=
  Invaliditaet255.feststellungsantrag nurZurRehabilitationspruefung vorPensionsantrag

/-- § 280b Satz 1: Rehabilitationsgeld bei vorübergehender Invalidität von mindestens sechs Monaten und den Voraussetzungen nach § 279 Abs 1
    Z 2 bis 4.
    @key 10008147/p280b/t1/satz1 -/
def rehabilitationsgeld (geburtstag : Datum) (voruebergehendInvalid rechtsanspruchRehabilitation : Wertung) (monate : Nat)
    (wartezeitErfuellt knappschaftsalterspensionErfuellt : Bool) : Wertung :=
  match Rehabilitationsgeld143a.neuesRecht geburtstag with
  | ja => und voruebergehendInvalid (und (ofBool (decide (6 ≤ monate) && wartezeitErfuellt && !knappschaftsalterspensionErfuellt))
      (nicht rechtsanspruchRehabilitation))
  | _ => offen

theorem asvg_knappschaft_voll :
    vollpensionAnspruch ⟨1980, 4, 4⟩ ⟨2026, 3, 1⟩ { Invaliditaet255.musterFall with taetigkeitsschutz := ja } ja nein true false false = ja ∧
    vollpensionAnspruch ⟨1980, 4, 4⟩ ⟨2026, 3, 1⟩ { Invaliditaet255.musterFall with taetigkeitsschutz := ja } ja nein true true false =
      nein ∧
    feststellungsantrag true true = ja ∧ feststellungsantrag true false = offen ∧ feststellungsantrag false true = nein ∧
    rehabilitationsgeld ⟨1980, 1, 1⟩ ja nein 6 true false = ja ∧ rehabilitationsgeld ⟨1980, 1, 1⟩ ja nein 5 true false = nein ∧
    rehabilitationsgeld ⟨1960, 1, 1⟩ ja nein 6 true false = offen := by decide

/-! ## §§ 281 und 288: Bergmannstreuegeld -/

/-- § 281 Abs 1: Anspruch beim Anfall einer Leistung wegen geminderter Arbeitsfähigkeit oder des Alters (nicht Knappschaftssold), mit
    mindestens einem vollen Jahr Gewinnungshauer- oder gleichgestellter Tätigkeit und Knappschaftssold in diesem Jahr (bezogen oder
    beziehbar).
    @key 10008147/p281/abs1 -/
def treuegeldAnspruch (leistungFaelltAn : Bool) (volleJahre : Nat) (soldBezogenOderBeziehbar : Bool) : Bool :=
  leistungFaelltAn && decide (1 ≤ volleJahre) && soldBezogenOderBeziehbar

/-- § 281 Abs 3 Satz 2: Die Arbeit gilt für einen nicht dienstunfähigen Versicherten nicht als unterbrochen (lit a, b); sonst sagt der Satz
    nichts.
    @key 10008147/p281/abs3/satz1
    @key 10008147/p281/abs3/satz2
    @key 10008147/p281/abs3/lita
    @key 10008147/p281/abs3/litb -/
def nichtUnterbrochen (dienstunfaehig : Bool) (sonstigeMonateImJahr : Nat) (betrieblich betriebsratFreigestellt : Bool) : Wertung :=
  if !dienstunfaehig && ((betrieblich && decide (sonstigeMonateImJahr ≤ 3)) || betriebsratFreigestellt) then ja else offen

/-- Angehörige nach § 281 Abs 2 in der Reihenfolge des Gesetzes. -/
inductive Angehoeriger where
  | hinterbliebenenpensionsberechtigte
  | ehegatteOderPartner
  | uebrigeKinder
  | eltern
  | geschwister
  deriving DecidableEq, Repr

/-- § 281 Abs 2 Satz 1 und 2: Wenn beim Tod die Voraussetzungen nach Abs 1 außer dem Anfall gegeben sind (`volleJahre`,
    `soldBezogenOderBeziehbar`): zuerst die Angehörigen mit Anspruch auf Hinterbliebenenpension, sonst nach der Reihenfolge, wenn der
    Verstorbene ihren Unterhalt vorwiegend bestritten hat (diese Voraussetzung steckt in den Eingaben).
    @key 10008147/p281/abs2/satz1
    @key 10008147/p281/abs2/satz2 -/
def zustehtAn (volleJahre : Nat) (soldBezogenOderBeziehbar hinterbliebenenberechtigte ehegatte kinder eltern geschwister : Bool) :
    Option Angehoeriger :=
  if !treuegeldAnspruch true volleJahre soldBezogenOderBeziehbar then none
  else if hinterbliebenenberechtigte then some .hinterbliebenenpensionsberechtigte
  else if ehegatte then some .ehegatteOderPartner else if kinder then some .uebrigeKinder
  else if eltern then some .eltern else if geschwister then some .geschwister else none

theorem asvg_treuegeld_anspruch :
    treuegeldAnspruch true 1 true = true ∧ treuegeldAnspruch true 0 true = false ∧ treuegeldAnspruch false 5 true = false ∧
    treuegeldAnspruch true 5 false = false ∧ nichtUnterbrochen false 3 true false = ja ∧ nichtUnterbrochen false 4 true false = offen ∧
    nichtUnterbrochen true 0 true true = offen ∧ nichtUnterbrochen false 12 false true = ja ∧
    zustehtAn 1 true true true true true true = some .hinterbliebenenpensionsberechtigte ∧
    zustehtAn 1 true false true true true true = some .ehegatteOderPartner ∧
    zustehtAn 1 true false false true true true = some .uebrigeKinder ∧ zustehtAn 1 true false false false true true = some .eltern ∧
    zustehtAn 1 true false false false false true = some .geschwister ∧ zustehtAn 1 true false false false false false = none ∧
    zustehtAn 0 true true true true true true = none ∧ zustehtAn 1 false true true true true true = none := by decide

/-- § 281 Abs 2 Satz 1: Teilung unter die Hinterbliebenenpensionsberechtigten im Verhältnis der Höhe ihrer Pension (Cent); `summe`: Summe
    aller ihrer Pensionen, `eigene`: die eine Pension. Unmögliche Eingaben `none`.
    @key 10008147/p281/abs2/satz1 -/
def anteilNachPension (treuegeld eigene summe : Nat) : Option Rat :=
  if summe = 0 ∨ summe < eigene then none else some ((treuegeld : Rat) * eigene / summe)

/-- § 281 Abs 2 Satz 2: mehrere Angehörige derselben Stufe zu gleichen Teilen.
    @key 10008147/p281/abs2/satz2 -/
def anteilGleich (treuegeld berechtigte : Nat) : Option Rat :=
  if berechtigte = 0 then none else some ((treuegeld : Rat) / berechtigte)

theorem asvg_treuegeld_teilung :
    anteilNachPension 90000 100000 150000 = some 60000 ∧ anteilNachPension 90000 50000 150000 = some 30000 ∧
    anteilNachPension 90000 150000 150000 = some 90000 ∧ anteilNachPension 90000 150001 150000 = none ∧
    anteilNachPension 90000 0 0 = none ∧ anteilGleich 90000 3 = some 30000 ∧ anteilGleich 90000 0 = none := by decide +kernel

/-- Beträge je volles Jahr in Cent (§ 288 Abs 1) nach dem Kalenderjahr; Grundbetrag 1 204,70 €.
    @key 10008147/p288/abs1/satz2
    @key 10008147/p288/abs2/satz3 -/
def treuegeldBetrag : Nat → Option Nat
  | 2017 => some 158007
  | 2018 => some 160535
  | 2019 => some 163746
  | 2020 => some 166693
  | 2021 => some 169193
  | 2022 => some 172238
  | 2023 => some 182228
  | 2024 => some 199904
  | 2025 => some 209100
  | 2026 => some 214746
  | 2027 => some 222047
  | _ => none

/-- § 288 Abs 1 Satz 1: je volles Jahr mit Knappschaftssold (bezogen oder beziehbar), höchstens das Zehnfache.
    @key 10008147/p288/abs1/satz1 -/
def treuegeld (jahr volleJahre : Nat) : Option Nat := (treuegeldBetrag jahr).map (fun b => b * min 10 volleJahre)

theorem asvg_knappschaft_treuegeld :
    treuegeld 2027 1 = some 222047 ∧ treuegeld 2027 10 = some 2220470 ∧ treuegeld 2027 11 = some 2220470 ∧
    treuegeld 2026 3 = some 644238 ∧ treuegeld 2027 0 = some 0 ∧ treuegeld 2028 3 = none := by decide

theorem asvg_treuegeld_betraege :
    treuegeldBetrag 2016 = none ∧ treuegeldBetrag 2017 = some 158007 ∧ treuegeldBetrag 2018 = some 160535 ∧
    treuegeldBetrag 2019 = some 163746 ∧ treuegeldBetrag 2020 = some 166693 ∧ treuegeldBetrag 2021 = some 169193 ∧
    treuegeldBetrag 2022 = some 172238 ∧ treuegeldBetrag 2023 = some 182228 ∧ treuegeldBetrag 2024 = some 199904 ∧
    treuegeldBetrag 2025 = some 209100 := by decide

/-- § 288 Abs 2: Vorauszahlung, einmal, höchstens die Hälfte des erworbenen Ausmaßes; `none`, wenn schon eine gewährt wurde.
    @key 10008147/p288/abs2/satz1
    @key 10008147/p288/abs2/satz2 -/
def vorauszahlungHoechstens (erworben : Nat) (schonGewaehrt : Bool) : Option Nat := if schonGewaehrt then none else some (erworben / 2)

theorem asvg_treuegeld_vorauszahlung :
    vorauszahlungHoechstens 1000 false = some 500 ∧ vorauszahlungHoechstens 1001 false = some 500 ∧
    vorauszahlungHoechstens 1000 true = none := by decide

/-! ## § 283: Knappschaftssold -/

/-- § 283: monatlicher Knappschaftssold in Cent nach dem Kalenderjahr; Grundbetrag 80,30 €.
    @key 10008147/p283/t1/satz1
    @key 10008147/p283/t1/satz2
    @key 10008147/p283/t1/satz3 -/
def soldBetrag : Nat → Option Nat
  | 2017 => some 10533
  | 2018 => some 10702
  | 2019 => some 10916
  | 2020 => some 11112
  | 2021 => some 11279
  | 2022 => some 11482
  | 2023 => some 12148
  | 2024 => some 13326
  | 2025 => some 13939
  | 2026 => some 14315
  | 2027 => some 14802
  | _ => none

theorem asvg_sold_betraege :
    soldBetrag 2016 = none ∧ soldBetrag 2017 = some 10533 ∧ soldBetrag 2018 = some 10702 ∧ soldBetrag 2019 = some 10916 ∧
    soldBetrag 2020 = some 11112 ∧ soldBetrag 2021 = some 11279 ∧ soldBetrag 2022 = some 11482 ∧ soldBetrag 2023 = some 12148 ∧
    soldBetrag 2024 = some 13326 ∧ soldBetrag 2025 = some 13939 ∧ soldBetrag 2026 = some 14315 ∧ soldBetrag 2027 = some 14802 ∧
    soldBetrag 2028 = none := by decide

/-! ## §§ 284, 284c, 285, 289: Ausmaß -/

/-- § 284 Z 1: Leistungszuschlag in Zehntel vH der Bemessungsgrundlage: 0,3 vH je zwölf Monate; Monate mit Anspruch auf Knappschafts(voll)-
    pension oder Alterspension (außer Sold) zählen nicht.
    @key 10008147/p284/t1/satz1
    @key 10008147/p284/z1/satz1
    @key 10008147/p284/z1/satz2 -/
def leistungszuschlagZehntel (bergmaennischeMonate davonMitPensionsanspruch : Nat) : Nat :=
  3 * ((bergmaennischeMonate - davonMitPensionsanspruch) / 12)

theorem asvg_knappschaft_zuschlag :
    leistungszuschlagZehntel 120 0 = 30 ∧ leistungszuschlagZehntel 131 0 = 30 ∧ leistungszuschlagZehntel 132 0 = 33 ∧
    leistungszuschlagZehntel 132 12 = 30 := by decide

/-- § 284 Z 3 mit § 607 Abs 17: Steigerungspunkte je zwölf Monate in Tausendstel nach dem Stichtagsjahr: 1,955 statt 1,78, für 2004 bis
    2008 die Werte des § 607 Abs 17; vor 2004 `none`.
    @key 10008147/p284/z3
    @key 10008147/p607/abs17/satz1
    @key 10008147/p607/abs17/z1
    @key 10008147/p607/abs17/z2
    @key 10008147/p607/abs17/z3
    @key 10008147/p607/abs17/z4
    @key 10008147/p607/abs17/z5 -/
def punkteJeJahr : Nat → Option Nat
  | 2004 => some 2135
  | 2005 => some 2095
  | 2006 => some 2055
  | 2007 => some 2015
  | 2008 => some 1975
  | j => if j < 2004 then none else some 1955

/-- § 284 Z 3 mit § 261 Abs 2: Steigerungspunkte für `monate` Versicherungsmonate (nur vor 1955 Geborene, § 1 Abs 3 APG). -/
def steigerungspunkte (geburt : Datum) (jahr monate : Nat) : Option Nat :=
  if Witwenpension258.altesAusmass geburt then (punkteJeJahr jahr).map (fun r => Witwenpension258.punkte r monate) else none

theorem asvg_knappschaft_steigerungspunkte :
    steigerungspunkte ⟨1950, 1, 1⟩ 2026 12 = some 1955 ∧ steigerungspunkte ⟨1954, 12, 31⟩ 2009 24 = some 3910 ∧
    steigerungspunkte ⟨1955, 1, 1⟩ 2026 12 = none ∧ steigerungspunkte ⟨1950, 1, 1⟩ 2003 12 = none ∧
    punkteJeJahr 2004 = some 2135 ∧ punkteJeJahr 2005 = some 2095 ∧ punkteJeJahr 2006 = some 2055 ∧ punkteJeJahr 2007 = some 2015 ∧
    punkteJeJahr 2008 = some 1975 ∧ punkteJeJahr 2009 = some 1955 := by decide

/-- § 284 Z 2 bis 4: Verminderung in Hundertstel Basispunkten (1 = 0,001 vH): 4,45 vH je zwölf Monate, Rest monatlich ein Zwölftel,
    höchstens 15,575 vH, bei der Knappschaftsvollpension 14,3 vH; nur für vor 1955 Geborene (§ 261).
    @key 10008147/p284/z2
    @key 10008147/p284/z3 -/
def verminderung (geburt : Datum) (monateFrueher : Nat) (vollpension : Bool) : Option Nat :=
  if !Witwenpension258.altesAusmass geburt then none
  else some (min (4450 * monateFrueher / 12) (if vollpension then 14300 else 15575))

theorem asvg_knappschaft_verminderung :
    verminderung ⟨1950, 1, 1⟩ 12 false = some 4450 ∧ verminderung ⟨1950, 1, 1⟩ 42 false = some 15575 ∧ verminderung ⟨1950, 1, 1⟩ 43 false = some 15575 ∧
    verminderung ⟨1950, 1, 1⟩ 41 false = some 15204 ∧ verminderung ⟨1950, 1, 1⟩ 39 true = some 14300 ∧
    verminderung ⟨1950, 1, 1⟩ 38 true = some 14091 ∧ verminderung ⟨1955, 1, 1⟩ 12 false = none := by decide

/-- § 284 Z 4: Statt 60 vH der (Gesamt)Bemessungsgrundlage gelten 66 vH. Deckel bei Zurechnungsmonaten wie § 261 Abs 5.
    @key 10008147/p284/z4/satz1 -/
def mitDeckel66 (mitZurechnung ohneZurechnung hoechsteBemessungsgrundlage : Nat) : Nat :=
  max (min mitZurechnung (hoechsteBemessungsgrundlage * 66 / 100)) ohneZurechnung

theorem asvg_knappschaft_deckel :
    mitDeckel66 2000 1000 3000 = 1980 ∧ mitDeckel66 1500 1000 3000 = 1500 ∧ mitDeckel66 2000 1990 3000 = 1990 := by decide

/-- § 284c mit § 261c: die erhöhte Alterspension (Cent mal 100 000) in beiden Lesarten: die Ersetzung geht leer aus (94,28 bleibt, wie
    `Witwenpension258.erhoehteLeistung`) und 99,79 tritt an die Stelle der Obergrenze. -/
def aufschubLesarten (leistungCent hoechsteBemessungsgrundlage erhoehungTausendstel : Nat) : Nat × Nat :=
  (Witwenpension258.erhoehteLeistung leistungCent hoechsteBemessungsgrundlage erhoehungTausendstel,
    min (leistungCent * (100000 + erhoehungTausendstel)) (hoechsteBemessungsgrundlage * 99790))

/-- § 284c: für Stichtage 2004 bis 2023 (§ 261c nannte 91,76) die Obergrenze 99,79; ab 2024 der Betrag nur, wenn beide Lesarten ihn gleich
    ergeben. `none` vor 2004 und bei Anspruchsvoraussetzungen bis 31. Dezember 2003 (`altfall607`, § 607 Abs 7: alte Fassung, wenn
    günstiger; sie ist nicht gelesen).
    @key 10008147/p284c/t1 -/
def aufschubDeckel (stichtag : Datum) (altfall607 : Bool) (leistungCent hoechsteBemessungsgrundlage erhoehungTausendstel : Nat) :
    Option Nat :=
  let l := aufschubLesarten leistungCent hoechsteBemessungsgrundlage erhoehungTausendstel
  if altfall607 || stichtag.lt ⟨2004, 1, 1⟩ then none
  else if stichtag.lt ⟨2024, 1, 1⟩ then some l.2
  else if l.1 = l.2 then some l.1 else none

theorem asvg_knappschaft_aufschub_obergrenzen :
    aufschubLesarten 1000 1000 5100 = (94280000, 99790000) := by decide

theorem asvg_knappschaft_aufschub_lesarten :
    aufschubDeckel ⟨2026, 1, 1⟩ false 1000 2000 5100 = some 105100000 ∧ aufschubDeckel ⟨2026, 1, 1⟩ false 1000 1000 5100 = none ∧
    aufschubDeckel ⟨2024, 1, 1⟩ false 895 1000 5100 = some 94064500 ∧ aufschubDeckel ⟨2026, 1, 1⟩ false 898 1000 5100 = none := by decide

theorem asvg_knappschaft_aufschub_stichtag :
    aufschubDeckel ⟨2023, 12, 31⟩ false 1000 1000 5100 = some 99790000 ∧ aufschubDeckel ⟨2004, 1, 1⟩ false 1000 1000 5100 = some 99790000 ∧
    aufschubDeckel ⟨2024, 1, 1⟩ false 1000 1000 5100 = none ∧
    aufschubDeckel ⟨2003, 12, 31⟩ false 1000 1000 5100 = none ∧ aufschubDeckel ⟨2023, 12, 31⟩ true 1000 1000 5100 = none := by decide

/-- § 285 Abs 2 bis 4: Steigerungspunkte der Knappschaftspension in Zehntel Punkten (ein Zehntel je Monat); bei Inanspruchnahme vor dem
    50. Lebensjahr zählen die Monate bis zum Monatsersten danach mit, die Summe höchstens 28 (Abs 3). Versicherungsmonate zählen höchstens
    280 (Abs 4, `bemessungsMonate`).
    @key 10008147/p285/abs1
    @key 10008147/p285/abs2
    @key 10008147/p285/abs3/satz1
    @key 10008147/p285/abs3/satz2 -/
def pensionspunkte (versicherungsmonate monateBisFuenfzig : Nat) : Nat := min 280 (versicherungsmonate + monateBisFuenfzig)

theorem asvg_knappschaft_punkte :
    pensionspunkte 200 0 = 200 ∧ pensionspunkte 200 1 = 201 ∧ pensionspunkte 200 60 = 260 ∧ pensionspunkte 200 80 = 280 ∧ pensionspunkte 200 100 = 280 ∧
    pensionspunkte 280 0 = 280 ∧ pensionspunkte 300 0 = 280 ∧ pensionspunkte 300 10 = 280 := by decide

/-- § 285 Abs 4: Für den Steigerungsbetrag zählen nur knappschaftliche Monate und Beitragsmonate der Angestelltenversicherung nach § 235
    Abs 2, höchstens 280.
    @key 10008147/p285/abs4 -/
def bemessungsMonate (knappschaftlich angestellte : Nat) : Nat := min 280 (knappschaftlich + angestellte)

/-- § 285 Abs 5: Leistungszuschlag der Knappschaftspension in Hundertstel vH: 0,15 vH je zwölf Monate wesentlich bergmännischer Arbeit.
    @key 10008147/p285/abs5/satz1
    @key 10008147/p285/abs5/satz2 -/
def pensionszuschlagHundertstel (bergmaennischeMonate davonMitPensionsanspruch : Nat) : Nat :=
  15 * ((bergmaennischeMonate - davonMitPensionsanspruch) / 12)

theorem asvg_knappschaft_pensionsbetrag :
    bemessungsMonate 250 40 = 280 ∧ bemessungsMonate 250 20 = 270 ∧ pensionszuschlagHundertstel 120 0 = 150 ∧
    pensionszuschlagHundertstel 119 0 = 135 ∧ pensionszuschlagHundertstel 120 12 = 135 := by decide

/-- § 289: Hinterbliebenenpensionen wie §§ 264 bis 267; im Fall des § 264 Abs 1 Z 3 höchstens 87 vH der Bemessungsgrundlage, und an die
    Stelle der Invaliditäts- und der Alterspension treten die Knappschaftsvoll- und -alterspension.
    @key 10008147/p289/t1 -/
def bemessungsPensionKnappschaft (pension bemessungsgrundlage : Nat) : Nat := min pension (bemessungsgrundlage * 87 / 100)

theorem asvg_knappschaft_hinterbliebene :
    bemessungsPensionKnappschaft 100000 100000 = 87000 ∧ bemessungsPensionKnappschaft 80000 100000 = 80000 := by decide

end AustrianLawLean.ASVG.Knappschaft275
