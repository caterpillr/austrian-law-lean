import AustrianLawLean.GSVG.Leistungsrecht
import AustrianLawLean.ASVG.Entziehung99
import AustrianLawLean.ASVG.Auszahlung104

/-!
# BSVG: Übertragung, Entziehung, Erlöschen, Berichtigung, Verfall und Aufrechnung (§§ 61 bis 67)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 61 (`NOR40006082`), § 62
(`NOR40006083`), § 63 (`NOR40006084`), § 64 (`NOR40216141`), § 65 (`NOR40006086`), § 66 (`NOR40006087`), § 67 (`NOR40050048`).

Zitate:
* **§ 63 Abs 4 BSVG:** „ist nach der Erreichung des Anfallsalters für die Alterspension (§ 121) nicht mehr zulässig.“
* **§ 66 Abs 2 BSVG:** „binnen 42 Monaten nach Inanspruchnahme der Leistung geltend zu machen.“
* **§ 66 Abs 3 BSVG:** „verfällt nach Ablauf eines Jahres seit der Fälligkeit.“
* **§ 67 Abs 2 BSVG:** „nur bis zur Hälfte der zu erbringenden Geldleistung zulässig, wobei jedoch der anspruchsberechtigten
  Person ein Gesamteinkommen in der Höhe von 90% des jeweils in Betracht kommenden Richtsatzes nach § 141 verbleiben muss.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 61 folgt § 98 ASVG (`ASVG.Entziehung99`), §§ 63 und 64 §§ 99 und 100 ASVG, § 65 § 69 GSVG, § 66 § 102 ASVG
(`ASVG.Auszahlung104`), § 67 § 103 ASVG; die Kostenanteile (Z 4) kennt § 103 ASVG nicht, sie werden wie die Rückforderung
begrenzt (§ 67 Abs 2).

## Rechtsprechung

* **OGH RS0084106** (`ECLI:AT:OGH0002:1994:RS0084106`): »Die zweijährige Verfallsfrist des § 66 BSVG und 102 ASVG kann vor
  Antragstellung nicht zu laufen beginnen.« Der Rechtssatz betrifft laut Norm die Fassung vor der 49. ASVG-Novelle; der
  geltende § 66 Abs 1 knüpft an das Entstehen an. Als Voraussetzung nicht übernommen.
* **OGH RS0118869** (`ECLI:AT:OGH0002:2004:RS0118869`): »Über die Aufrechnung von geschuldeten Beiträgen auf die vom
  Versicherungsträger zu erbringenden Leistungen kann nur dann entschieden werden, wenn die Beitragsschuld entweder unbestritten
  ist oder rechtskräftig festgestellt wurde.« (§ 67 Abs 1 Z 1 BSVG als Norm)
* **OGH RS0110623** (`ECLI:AT:OGH0002:1998:RS0110623`): »Die in § 103 Abs 2 ASVG gewählte Wendung "der zu erbringenden
  Geldleistung" ist im Sinne des Nettopensionsbetrages zu verstehen, bis zu dessen Hälfte die Aufrechnung zulässig sein soll.«
  (§ 67 Abs 2 BSVG als Norm); `leistung` in `aufrechenbar` ist deshalb der Nettobetrag.
* **OGH RS0110621** (`ECLI:AT:OGH0002:1998:RS0110621`): »Eine Aufrechnung in den pfändungsfreien Teil ist rechtlich zulässig«
  (§ 67 Abs 2 BSVG als Norm): Die Grenzen der Exekutionsordnung werden hier nicht gerechnet.
* **OGH RS0084116** (`ECLI:AT:OGH0002:1990:RS0084116`): Die Aufrechnung ist »nur gegenüber dem Beitragsschuldner nach dem ASVG
  möglich«, nicht gegenüber einem Bürgen (§ 67 Abs 1 Z 1 als Norm).

Abgefragt am 31. Dezember 2026 (OGH, Rechtssätze): „BSVG §63“, „§65“ je 0 Treffer, „§64“ 1 (betrifft die Konsumtion des
Versicherungsfalls des Alters, nicht das Erlöschen), „§66“ 1, „§67“ 8 (gelesen, ein weiterer zur Trägerübergreifung,
RS0115709). §§ 61 und 62, VwGH, VfGH und BVwG nicht abgefragt.

## Spannungen

### Aufrechnung nur bei festgestellter Beitragsschuld

**Art:** Einschränkung
**Wortlaut:** § 67 Abs 1 Z 1 verlangt fällige, nicht verjährte Beiträge.
**Rechtsprechung:** RS0118869 verlangt zusätzlich eine unbestrittene oder rechtskräftig festgestellte Beitragsschuld.
**Modell:** `aufrechenbar` führt das als eigene Eingabe; sonst offen.

## Annahmen und Lesarten

* § 67 Abs 2: „90%“ wird auf volle Cent zugunsten der Person gerundet (wie `ASVG.Auszahlung104.aufrechenbar`).
* § 66: Verfallsfristen an freien Tagen sind offen (wie im ASVG-Modul).
* § 64 Abs 1 lit b Satz 2: Die Tage bis zum Wegfall sind eine Eingabe; der Monat zählt 30 Tage.

Mutationstest: 42 Mutanten, 32 gültig, 30 getötet. Die zwei Überlebenden vertauschen Glieder einer Konjunktion und sind
gleichwertig.

## Nicht modelliert

@nicht-modelliert p61/abs1/satz1: Einleitungssatz
@nicht-modelliert p62/t1: Verweis auf die Exekutionsordnung (§§ 290 ff); Folge ist, dass sich die Pfändbarkeit dort richtet
@nicht-modelliert p63/abs3/satz1: Einleitungssatz
@nicht-modelliert p64/abs1/satz1: Einleitungssatz
@nicht-modelliert p67/abs3/satz2: Anmerkung zur aufgehobenen Fassung des Abs 4; Folge ist keine

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 61 bis 67 BSVG (Übertragung, Entziehung, Erlöschen, Berichtigung, Verfall, Aufrechnung), OGH RS0118869, RS0110623 | `bsvg_verfall_beispiele`, `bsvg_aufrechnung_beispiele`, `bsvg_entziehung_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Entziehung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 61: Übertragung und Verpfändung -/

/-- § 61 Abs 1 bis 3: Geldleistungen: Übertragung und Verpfändung zur Deckung von Vorschüssen (Z 1) wirksam; für Unterhalt mit
    den Grenzen des § 291b EO (Z 2); in anderen Fällen nur Übertragung mit Zustimmung des Trägers; andere Ansprüche und
    Anwartschaften nie.
    @key p61/abs1/z1
    @key p61/abs1/z2
    @key p61/abs2
    @key p61/abs3 -/
def uebertragungWirksam (g : ASVG.Entziehung99.Gegenstand) (z : ASVG.Entziehung99.Zweck) (verpfaendung zustimmung : Bool) :
    ASVG.Entziehung99.Wirkung :=
  ASVG.Entziehung99.uebertragungWirksam g z verpfaendung zustimmung

/-! ## § 63: Entziehung -/

/-- § 63 Abs 1 und 4: Zu entziehen ist, wenn die Voraussetzungen nicht mehr vorhanden sind, außer der Anspruch erlischt ohnehin
    (§ 64), und bei Erwerbsunfähigkeit nicht mehr nach dem Anfallsalter für die Alterspension.
    @key p63/abs1
    @key p63/abs4 -/
def entziehen (voraussetzungenWeg : Wertung) (erlischtOhnehin erwerbsunfaehigkeit anfallsalterErreicht : Bool) : Wertung :=
  und (ASVG.Entziehung99.entziehungNoetig voraussetzungenWeg erlischtOhnehin)
    (ofBool (ASVG.Entziehung99.entziehungNachAlterZulaessig erwerbsunfaehigkeit anfallsalterErreicht))

/-- § 63 Abs 2: Entzieht sich die Person nach Hinweis auf die Folge einer Nachuntersuchung oder Beobachtung, kann auf Zeit ganz
    oder teilweise entzogen werden (Ermessen: offen).
    @key p63/abs2 -/
def entziehungAufZeit (entzogenNachHinweis : Wertung) : Wertung := GSVG.Leistungsrecht.entziehungAufZeit entzogenNachHinweis

/-- § 63 Abs 3: Die Entziehung wirkt bei Besserung mit Ablauf des Monats nach Zustellung, sonst mit Ende des Monats des Grundes.
    @key p63/abs3/z1
    @key p63/abs3/z2 -/
def entziehungBis (wegenBesserung : Bool) (zustellung grund : Datum) : Datum :=
  GSVG.Leistungsrecht.entziehungBis wegenBesserung zustellung grund

/-! ## § 64: Erlöschen -/

/-- § 64 Abs 1 lit a und lit b Satz 1: Erlischt der laufende Anspruch ohne Verfahren? In der Krankenversicherung mit dem Wegfall der
    Voraussetzungen, in Unfall- und Pensionsversicherung mit den aufgezählten Ereignissen (Tod, Wiederheirat der Witwe,
    Wegfall der Verschollenheitsannahme, 18 bei Waisen und Kinderzuschüssen, Wegfall bei Übergangs- und Versehrtengeld, Ablauf der
    Dauer).
    @key p64/abs1/lita
    @key p64/abs1/litb/satz1 -/
def erlischt (z : ASVG.Entziehung99.Zweig) (w : ASVG.Entziehung99.Wegfall) : Bool := ASVG.Entziehung99.erlischtVonSelbst z w

/-- § 64 Abs 1 lit b Satz 2: Verhältnismäßiger Teil im Monat des Wegfalls, Monat einheitlich 30 Tage (Cent).
    @key p64/abs1/litb/satz2 -/
def anteilImWegfallmonat (betrag tage : Nat) : Rat := ASVG.Entziehung99.anteilImWegfallsmonat betrag tage

/-- § 64 Abs 1 lit c: In den Fällen des § 166 gebührt die Pension noch für den Monat, der dem Einlangen des Antrags folgt.
    Ergebnis: letzter Tag.
    @key p64/abs1/litc -/
def pensionBisNachAntrag (einlangen : Datum) : Datum := GSVG.Leistungsrecht.pensionBisNachAntrag einlangen

/-- § 64 Abs 2: Fällt eine andere laufende Leistung aus eigener Pensionsversicherung (BSVG, ASVG oder GSVG) an, erlischt die
    frühere.
    @key p64/abs2/satz1 -/
def fruehereErlischt (andereEigenpensionFaelltAn : Bool) : Bool :=
  ASVG.Entziehung99.fruehereErlischt andereEigenpensionFaelltAn false

/-- § 64 Abs 2 Satz 2: Nach dem Erlöschen noch Geleistetes wird vom neuen Anspruch für denselben Zeitraum einbehalten
    (Ergebnis: einbehalten, noch auszuzahlen; Cent).
    @key p64/abs2/satz2 -/
def einbehalt (weitergeleistet ausNeuemAnspruch : Nat) : Nat × Nat := ASVG.Entziehung99.einbehalt weitergeleistet ausNeuemAnspruch

/-! ## § 65: Berichtigung -/

/-- § 65: Wurde eine Geldleistung bescheidmäßig wegen wesentlichen Irrtums über den Sachverhalt oder offenkundigen Versehens zu
    Unrecht abgelehnt, entzogen, eingestellt, zu niedrig bemessen oder zum Ruhen gebracht, ist der gesetzliche Zustand
    herzustellen.
    @key p65/t1 -/
def herstellen (geldleistungBescheid irrtumOderVersehen zumNachteil : Wertung) : Wertung :=
  GSVG.Leistungsrecht.herstellen geldleistungBescheid irrtumOderVersehen zumNachteil

theorem bsvg_entziehung_beispiele :
    uebertragungWirksam .geldleistung .vorschussDeckung true false = .wirksam ∧
    uebertragungWirksam .geldleistung .unterhalt true false = .inGrenzen291bEO ∧
    uebertragungWirksam .geldleistung .sonstiger false true = .wirksam ∧
    uebertragungWirksam .geldleistung .sonstiger true true = .unwirksam ∧
    uebertragungWirksam .geldleistung .sonstiger false false = .unwirksam ∧
    uebertragungWirksam .sachleistung .vorschussDeckung false true = .unwirksam ∧
    uebertragungWirksam .anwartschaft .vorschussDeckung false true = .unwirksam ∧
    entziehen ja false false false = ja ∧ entziehen ja true false false = nein ∧ entziehen nein false false false = nein ∧
    entziehen ja false true true = nein ∧ entziehen ja false true false = ja ∧ entziehen offen false false false = offen ∧
    entziehungAufZeit ja = offen ∧ entziehungAufZeit nein = nein ∧
    entziehungBis true ⟨2026, 1, 10⟩ ⟨2026, 1, 1⟩ = ⟨2026, 2, 28⟩ ∧ entziehungBis false ⟨2026, 1, 10⟩ ⟨2026, 4, 3⟩ = ⟨2026, 4, 30⟩ := by
  decide +kernel

theorem bsvg_erloeschen_beispiele :
    erlischt .kv .voraussetzungen = true ∧ erlischt .pv .voraussetzungen = false ∧ erlischt .uv .tod = true ∧
    erlischt .pv .achtzehntesLebensjahr = true ∧ erlischt .uv .wiederheiratWitwe = true ∧
    erlischt .pv .endeVerschollenheitsannahme = true ∧ erlischt .uv .uebergangsgeld = true ∧
    erlischt .pv .zuerkennungsdauerAbgelaufen = true ∧ erlischt .kv .tod = false ∧
    anteilImWegfallmonat 3000 15 = 1500 ∧ anteilImWegfallmonat 3000 31 = 3000 ∧
    pensionBisNachAntrag ⟨2026, 1, 31⟩ = ⟨2026, 2, 28⟩ ∧ fruehereErlischt true = true ∧ fruehereErlischt false = false ∧
    einbehalt 30 100 = (30, 70) ∧ einbehalt 130 100 = (100, 0) ∧ herstellen ja ja ja = ja ∧ herstellen ja nein ja = nein ∧
    herstellen ja ja nein = nein ∧ herstellen nein ja ja = nein := by decide +kernel

/-! ## § 66: Verfall -/

/-- § 66 Abs 1: Leistungen der Krankenversicherung (ohne Kostenerstattung und -zuschuss) binnen zwei Jahren nach dem Entstehen, bei
    nachträglicher Feststellung binnen zwei Jahren nach deren Rechtskraft.
    @key p66/abs1 -/
def kvRechtzeitig (entstanden : Datum) (feststellungRechtskraft : Option Datum) (tag : Datum) : Wertung :=
  ASVG.Auszahlung104.kvRechtzeitig entstanden feststellungRechtskraft tag

/-- § 66 Abs 2: Kostenerstattung und Kostenzuschuss binnen 42 Monaten nach der Inanspruchnahme, bei nachträglicher Feststellung
    frühestens zwei Jahre nach deren Rechtskraft.
    @key p66/abs2/satz1
    @key p66/abs2/satz2 -/
def erstattungRechtzeitig (inanspruchnahme : Datum) (feststellungRechtskraft : Option Datum) (tag : Datum) : Wertung :=
  ASVG.Auszahlung104.erstattungRechtzeitig inanspruchnahme feststellungRechtskraft tag

/-- § 66 Abs 3: Fällige Renten- oder Pensionsraten verfallen nach einem Jahr, gehemmt solange ein unabwendbares Hindernis besteht
    (`hemmungTage`, ein vor Fristablauf begonnenes Hindernis).
    @key p66/abs3/satz1
    @key p66/abs3/satz2 -/
def rateNichtVerfallen (faellig : Datum) (hemmungTage : Nat) (tag : Datum) : Wertung :=
  ASVG.Auszahlung104.rateNichtVerfallen faellig hemmungTage tag

theorem bsvg_verfall_beispiele :
    kvRechtzeitig ⟨2027, 2, 3⟩ none ⟨2029, 2, 3⟩ = ja ∧ kvRechtzeitig ⟨2027, 2, 3⟩ none ⟨2029, 2, 6⟩ = nein ∧
    erstattungRechtzeitig ⟨2027, 1, 4⟩ none ⟨2030, 7, 4⟩ = ja ∧ erstattungRechtzeitig ⟨2027, 1, 4⟩ none ⟨2030, 7, 5⟩ = nein ∧
    erstattungRechtzeitig ⟨2027, 1, 4⟩ (some ⟨2029, 9, 3⟩) ⟨2031, 9, 3⟩ = ja ∧
    rateNichtVerfallen ⟨2027, 3, 1⟩ 0 ⟨2028, 3, 1⟩ = ja ∧ rateNichtVerfallen ⟨2027, 3, 1⟩ 0 ⟨2028, 3, 2⟩ = nein ∧
    rateNichtVerfallen ⟨2027, 3, 1⟩ 30 ⟨2028, 3, 31⟩ = ja ∧ rateNichtVerfallen ⟨2027, 3, 1⟩ 30 ⟨2028, 4, 1⟩ = nein := by
  decide +kernel

/-! ## § 67: Aufrechnung -/

/-- Gegenforderung nach § 67 Abs 1. -/
inductive Gegenforderung where
  /-- Fällige, nicht verjährte Beiträge samt Nebengebühren (Z 1). -/
  | beitraege
  /-- Zu Unrecht erbrachte, rückzuerstattende Leistungen, nicht verjährt (Z 2). -/
  | unrechtsleistung
  /-- Vorschüsse (Z 3). -/
  | vorschuss
  /-- Kostenanteile nach § 80 (Z 4). -/
  | kostenanteil
  /-- Unterschiedsbeträge nach § 57 (Z 5). -/
  | unterschiedsbetrag
  deriving DecidableEq, Repr

/-- Die Grenzen wie in § 103 ASVG (Kostenanteile wie Rückerstattungen). -/
private def asvgForderung : Gegenforderung → ASVG.Auszahlung104.Forderung
  | .beitraege => .beitraege
  | .unrechtsleistung | .kostenanteil => .rueckzuerstattendeLeistung
  | .vorschuss => .vorschuss
  | .unterschiedsbetrag => .unterschiedsbetrag92

/-- § 67 Abs 1 bis 3: Höchstbetrag der Aufrechnung (Cent), `none` wenn offen. Beiträge müssen fällig und nicht verjährt sein,
    Rückerstattungen nicht verjährt; ob die Beitragsschuld unbestritten oder rechtskräftig festgestellt ist
    (`unbestrittenOderFestgestellt`, Rechtsprechung RS0118869), ist sonst offen. Für Z 1, 2 und 4 höchstens die Hälfte der (Netto-)
    Leistung und 90 % des Richtsatzes müssen bleiben, außer beim Tod der berechtigten Person für noch nicht ausgezahlte Leistungen
    der Unfall- oder Pensionsversicherung.
    @key p67/abs1/satz1
    @key p67/abs1/z1
    @key p67/abs1/z2
    @key p67/abs1/z3
    @key p67/abs1/z4
    @key p67/abs1/z5
    @key p67/abs2/satz1
    @key p67/abs2/satz2
    @key p67/abs3/satz1 -/
def aufrechenbar (art : Gegenforderung) (faellig verjaehrt unbestrittenOderFestgestellt : Bool) (leistung uebrigesEinkommen
    richtsatz forderung : Nat) (nachTodUvOderPv : Bool) : Option Nat :=
  if (art == .beitraege && (!faellig || verjaehrt)) || (art == .unrechtsleistung && verjaehrt) then some 0
  else if art == .beitraege && !unbestrittenOderFestgestellt then none
  else some (ASVG.Auszahlung104.aufrechenbar (asvgForderung art) leistung uebrigesEinkommen richtsatz forderung nachTodUvOderPv)

theorem bsvg_aufrechnung_beispiele :
    aufrechenbar .beitraege true false true 200000 0 135157 500000 false = some 78358 ∧
    aufrechenbar .beitraege true false true 400000 0 135157 500000 false = some 200000 ∧
    aufrechenbar .beitraege true false true 200000 100000 135157 500000 false = some 100000 ∧
    aufrechenbar .beitraege true false true 100000 0 135157 500000 false = some 0 ∧
    aufrechenbar .kostenanteil false false false 200000 0 135157 50000 false = some 50000 ∧
    aufrechenbar .kostenanteil false false false 200000 0 135157 500000 false = some 78358 ∧
    aufrechenbar .unrechtsleistung false false false 200000 0 135157 50000 false = some 50000 ∧
    aufrechenbar .unrechtsleistung false true false 200000 0 135157 50000 false = some 0 ∧
    aufrechenbar .beitraege false false true 200000 0 135157 500000 false = some 0 ∧
    aufrechenbar .beitraege true true true 200000 0 135157 500000 false = some 0 ∧
    aufrechenbar .beitraege true false false 200000 0 135157 500000 false = none ∧
    aufrechenbar .beitraege true false true 200000 0 135157 500000 true = some 200000 ∧
    aufrechenbar .vorschuss false true false 200000 0 135157 500000 false = some 200000 ∧
    aufrechenbar .unterschiedsbetrag false false false 80000 0 135157 5 false = some 5 := by decide

end AustrianLawLean.BSVG.Entziehung
