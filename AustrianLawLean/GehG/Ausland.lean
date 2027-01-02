import AustrianLawLean.GehG.Nebengebuehren
import AustrianLawLean.GehG.Grundsaetze
import AustrianLawLean.Grundlagen.Fristende

/-!
# GehG 1956 §§ 21 bis 21h: Im Ausland verwendete Beamtinnen und Beamte

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 21 (`NOR40060312`), § 21a (`NOR40133919`), § 21b (`NOR40274328`), § 21c (`NOR40088994`), § 21d (`NOR40133920`), § 21e (`NOR40088995`), § 21f (`NOR40060318`), § 21g (`NOR40274329`), § 21h (`NOR40274330`).

Zitate:
* **§ 21 GehG** (`p21/t1`): „Der Beamte hat, solange er einer im Ausland gelegenen Dienststelle zur dauernden Dienstleistung zugewiesen ist und dort wohnen muss, nach Maßgabe der §§ 21a bis 21h Anspruch auf den Ersatz der besonderen Kosten, die ihm durch die Verwendung im Ausland notwendigerweise entstehen oder entstanden sind.“
* **§ 21g GehG** (`p21g/abs2`): „Die Zuschläge gemäß § 21a Z 7 und 8 sowie die Zuschüsse gemäß den §§ 21c bis 21f gebühren nur auf Antrag des Beamten.“
* **§ 21g GehG** (`p21g/abs7/satz1`): „Ist der Familienangehörige innerhalb eines Kalenderjahres mehr als 91 Kalendertage vom Dienst- und Wohnort des Beamten abwesend, ruht während des verbleibenden Kalenderjahres der jeweilige Zuschlag gemäß § 21a Z 7 oder 8 an jedem weiteren Tag der Abwesenheit.“
* **§ 21h GehG** (`p21h/abs3/satz2`): „Diesen Vorschuss hat der Beamte in allen Fällen längstens binnen 30 Tagen nach Enden der Verwendung am ausländischen Dienstort oder, wenn das Mietverhältnis früher endet, binnen 30 Tagen nach Enden des Mietverhältnisses zur Gänze zurück zu zahlen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GehG §21a" --gericht Vwgh --text` (14 Treffer, die ersten sieben gelesen). §§ 21b bis 21h nicht abgefragt.
* **VwGH Ra 2018/13/0037 (ECLI:AT:VWGH:2020:RA2018130037.L01):** Grundbetrag und Zuschläge nach § 21a Z 2 bis 6 stehen ohne Antrag zu; so gerechnet (`antragNoetig`).
* **VwGH 2013/12/0088 (ECLI:AT:VWGH:2014:2013120088.X01):** Die Ansprüche der §§ 21a bis 21h sind abschließend.

## Annahmen

Personenkreis: Beamtinnen und Beamte des Bundes; für Vertragsbedienstete gilt § 22a VBG. Beträge in Cent. Die Beträge der Auslandsverwendungsverordnung
(`20004023`) sind nicht eingetragen: Beträge werden eingegeben. Die Bestimmungen zum Ehegattenzuschlag und -zuschuss gelten nach § 5 auch für
eingetragene Partnerinnen und Partner (`GehG.Grundsaetze.partnerschaftSinngemaess` nennt § 21a Z 7, § 21d Z 3 und § 21g Abs 11).
Kaufkraftausgleichszulage: der Hundertsatz kommt aus der Verordnung (`Gruppen.Kaufkraftzulagen`).

## Nicht modelliert

@nicht-modelliert 10008163/p21b/abs2/satz1: Verordnungsermächtigung für die Kaufkraft-Hundertsätze; die Verordnungen führt Gruppen.Kaufkraftzulagen
@nicht-modelliert 10008163/p21b/abs3/satz1: Erhebungsverfahren für die Hundertsätze ohne Rechtsfolge im Einzelfall
@nicht-modelliert 10008163/p21b/abs3/satz2: Näherungsweise Festsetzung bei außerordentlichen Ereignissen, Verordnungsgeber
@nicht-modelliert 10008163/p21g/abs3/satz2: Verordnungsermächtigung der Bundesregierung
@nicht-modelliert 10008163/p21g/abs3/satz3: Zuständigkeit für die Bemessung im Einzelfall
@nicht-modelliert 10008163/p21g/abs4/s1/satz1: jährliche Anpassung der Pauschalbeträge nach dem VPI; die Indexwerte sind nicht geführt, Beträge sind Eingabe
@nicht-modelliert 10008163/p21g/abs4/s1/satz2: Kundmachungspflicht
@nicht-modelliert 10008163/p21g/abs11/satz2: Anrechnung von Unterhaltsansprüchen des Stiefkinds; Höhe nach Zivilrecht
@nicht-modelliert 10008163/p21h/abs1: Auszahlung in ausländischer Währung mit Zustimmung; Ermessen ohne Betrag

Mutation (`tools/mutiere.py`): Nach den Beispielen zu den Nachbarfällen bleiben nur gleichwertige Mutanten (Vertauschung bei `&&`, Gleichheitsfälle
mit demselben Ergebnis, Tag 0 statt 1 vor der Monatsrechnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21 bis 21h GehG 1956, VwGH Ra 2018/13/0037 | `gehg_kaution_rueckzahlung_frueheres_ende`, `gehg_familie_ruht_ab_tag_92`

namespace AustrianLawLean.GehG.Ausland

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GehG.Bezuege (rundeKaufm)

/-! ## Grundanspruch und Bestandteile (§§ 21, 21a, 21g Abs 1, 2) -/

/-- § 21: Anspruch auf Ersatz der besonderen Kosten, solange die Person einer Dienststelle im Ausland zur dauernden Dienstleistung zugewiesen ist und
    dort wohnen muss (nach Maßgabe der §§ 21a bis 21h). @key 10008163/p21/t1 -/
def auslandsverwendet (dauerndZugewiesen mussDortWohnen : Bool) : Bool := dauerndZugewiesen && mussDortWohnen

/-- § 21 mit § 21g Abs 1: Grundvoraussetzung der Zulagen und Zuschüsse der §§ 21a bis 21e (Parameter `anspruchsfaehig` unten): Verwendung im Ausland
    und Anspruch auf Gehalt im Zeitraum. -/
def anspruchsfaehig (dauerndZugewiesen mussDortWohnen gehaltsanspruch : Bool) : Bool :=
  auslandsverwendet dauerndZugewiesen mussDortWohnen && gehaltsanspruch

example : anspruchsfaehig true true true = true ∧ anspruchsfaehig true true false = false ∧ anspruchsfaehig true false true = false := by decide

example : auslandsverwendet true true = true ∧ auslandsverwendet true false = false ∧ auslandsverwendet false true = false := by decide

/-- Die Bestandteile der Auslandsverwendungszulage (§ 21a). -/
inductive Bestandteil where
  | grundbetrag | funktion | zone | klima | haerte | krise | ehegatte | kind
  deriving DecidableEq, Repr

/-- § 21g Abs 2: Antrag nötig nur für die Zuschläge nach § 21a Z 7 und 8 und für die Zuschüsse der §§ 21c bis 21f; Grundbetrag und Z 2 bis 6 ohne
    Antrag. @key 10008163/p21g/abs2 -/
def antragNoetig : Bestandteil → Bool
  | .ehegatte | .kind => true
  | _ => false

example : [Bestandteil.grundbetrag, .funktion, .zone, .klima, .haerte, .krise, .ehegatte, .kind].map antragNoetig =
    [false, false, false, false, false, false, true, true] := by decide

/-- Angaben zum Auslandsdienstort und zur Familie. -/
structure Dienstort where
  /-- Kürzeste geographische Entfernung von Wien in Kilometern. -/
  kmVonWien : Nat
  grenzort : Bool
  klimaWesentlichAbweichend : Wertung
  besondersSchwierigeVerhaeltnisse : Wertung
  krise : Bool
  kriseZusaetzlicheKosten : Wertung
  ehegatteStaendigImGemeinsamenHaushaltDort : Bool
  kindMitKinderzuschussStaendigDort : Bool

/-- § 21a mit § 21g Abs 2: Ob ein Bestandteil gebührt (Personenkreis: Beamtinnen und Beamte nach § 21; `anspruchsfaehig` nach § 21 und § 21g
    Abs 1, `antrag` für Z 7 und 8). Funktionszuschlag nach Maßgabe der dauernden
    dienstlichen Verwendung (Höhe nicht gerechnet). @key 10008163/p21a/t1/satz1 @key 10008163/p21a/z1 @key 10008163/p21a/z2 @key 10008163/p21a/z3
    @key 10008163/p21a/z4 @key 10008163/p21a/z5 @key 10008163/p21a/z6 @key 10008163/p21a/z7 @key 10008163/p21a/z8 -/
def bestandteil (verwendet antrag : Bool) (o : Dienstort) : Bestandteil → Wertung
  | .grundbetrag => Wertung.ofBool verwendet
  | .funktion => if verwendet then .offen else .nein
  | .zone => Wertung.ofBool (verwendet && decide (200 < o.kmVonWien) && !o.grenzort)
  | .klima => if verwendet then o.klimaWesentlichAbweichend else .nein
  | .haerte => if verwendet then o.besondersSchwierigeVerhaeltnisse else .nein
  | .krise => if verwendet && o.krise then o.kriseZusaetzlicheKosten else .nein
  | .ehegatte => Wertung.ofBool (verwendet && antrag && o.ehegatteStaendigImGemeinsamenHaushaltDort)
  | .kind => Wertung.ofBool (verwendet && antrag && o.kindMitKinderzuschussStaendigDort)

/-- Beispielort. -/
def musterOrt : Dienstort := ⟨500, false, .ja, .ja, true, .ja, true, true⟩

example : bestandteil true true musterOrt .grundbetrag = .ja ∧ bestandteil false true musterOrt .grundbetrag = .nein ∧
    bestandteil true true musterOrt .funktion = .offen ∧ bestandteil false true musterOrt .funktion = .nein ∧
    bestandteil true true musterOrt .zone = .ja ∧ bestandteil true true { musterOrt with kmVonWien := 200 } .zone = .nein ∧
    bestandteil true true { musterOrt with kmVonWien := 201 } .zone = .ja ∧ bestandteil true true { musterOrt with grenzort := true } .zone = .nein ∧
    bestandteil false true musterOrt .zone = .nein ∧ bestandteil true true musterOrt .klima = .ja ∧
    bestandteil true true { musterOrt with klimaWesentlichAbweichend := .offen } .klima = .offen ∧ bestandteil false true musterOrt .klima = .nein ∧
    bestandteil true true musterOrt .haerte = .ja ∧ bestandteil false true musterOrt .haerte = .nein ∧ bestandteil true true musterOrt .krise = .ja ∧
    bestandteil true true { musterOrt with krise := false } .krise = .nein ∧ bestandteil false true musterOrt .krise = .nein ∧
    bestandteil true true musterOrt .ehegatte = .ja ∧ bestandteil true true { musterOrt with ehegatteStaendigImGemeinsamenHaushaltDort := false } .ehegatte = .nein ∧
    bestandteil false true musterOrt .ehegatte = .nein ∧ bestandteil true true musterOrt .kind = .ja ∧
    bestandteil true true { musterOrt with kindMitKinderzuschussStaendigDort := false } .kind = .nein ∧ bestandteil false true musterOrt .kind = .nein ∧
    bestandteil true false musterOrt .ehegatte = .nein ∧ bestandteil true false musterOrt .kind = .nein ∧
    bestandteil true false musterOrt .grundbetrag = .ja := by decide

/-- § 21g Abs 1: Zulagen und Zuschüsse der §§ 21a bis 21e nur für Zeiträume mit Anspruch auf Gehalt. @key 10008163/p21g/abs1 -/
def zeitraumMoeglich (gehaltsanspruch : Bool) : Wertung := if gehaltsanspruch then .offen else .nein

/-- § 21g Abs 3 Satz 1: Zulagen und Zuschüsse der §§ 21a bis 21f gelten als Aufwandsentschädigung; ausgewiesen ohne Rechnung. Abs 4 Z 1, 2: Die
    Auslandsverwendungszulage und die Zuschüsse nach § 21d Z 2 bis 4 und § 21e in Pauschalbeträgen, die nach § 21c, § 21d Z 1 und § 21f im
    bemessenen Betrag. @key 10008163/p21g/abs3/satz1 @key 10008163/p21g/abs4/satz1 @key 10008163/p21g/abs4/z1 @key 10008163/p21g/abs4/z2 -/
inductive Leistung where
  | verwendungszulage | wohnkosten | ausbildungskosten | kinderzuschussInland | ehegattenzuschuss | tropenvorbeugung | ausstattung | folgekosten
  deriving DecidableEq, Repr

def pauschalbetrag : Leistung → Bool
  | .verwendungszulage | .kinderzuschussInland | .ehegattenzuschuss | .tropenvorbeugung | .ausstattung => true
  | .wohnkosten | .ausbildungskosten | .folgekosten => false

example : [Leistung.verwendungszulage, .wohnkosten, .ausbildungskosten, .kinderzuschussInland, .ehegattenzuschuss, .tropenvorbeugung, .ausstattung,
    .folgekosten].map pauschalbetrag = [true, false, false, true, true, true, true, false] ∧ zeitraumMoeglich false = .nein ∧
    zeitraumMoeglich true = .offen := by decide

/-! ## Kaufkraftausgleichszulage (§ 21b) -/

/-- § 21b Abs 1, Abs 2 Satz 2: Solange für den Dienstort ein Hundertsatz festgesetzt ist (er gilt für den in der Verordnung festgesetzten Monat),
    gebührt die Zulage in diesem Hundertsatz (in Zehntelprozent) von Monatsbezug, Sonderzahlung und Auslandsverwendungszulage. Ohne Hundertsatz keine
    (`0`). @key 10008163/p21b/abs1 @key 10008163/p21b/abs2/satz2 -/
def kaufkraftzulage (hundertsatzZehntel : Option Nat) (monatsbezug sonderzahlung verwendungszulage : Nat) : Nat :=
  match hundertsatzZehntel with
  | some h => rundeKaufm ((monatsbezug + sonderzahlung + verwendungszulage) * h) 1000
  | none => 0

example : kaufkraftzulage (some 100) 300000 50000 100000 = 45000 ∧ kaufkraftzulage none 300000 50000 100000 = 0 ∧
    kaufkraftzulage (some 25) 100 0 0 = 3 := by decide

/-! ## Wohnkostenzuschuss, Familienzuschüsse, Ausstattung, Folgekosten (§§ 21c bis 21f) -/

/-- § 21c Abs 1 Satz 1: Wohnkostenzuschuss zu den Kosten einer angemessenen eigenen Wohnung, wenn am Dienstort weder Dienst- noch Naturalwohnung
    zugewiesen oder überlassen ist; auf Antrag (§ 21g Abs 2). Die Angemessenheit berücksichtigt Familie (Zuschläge § 21a Z 7, 8), ortsübliche
    Verhältnisse, aufgetragene Öffentlichkeitsarbeit und das Mietpreisniveau (Satz 2, Z 1 bis 4). @key 10008163/p21c/abs1/satz1
    @key 10008163/p21c/abs1/satz2 @key 10008163/p21c/abs1/z1 @key 10008163/p21c/abs1/z2 @key 10008163/p21c/abs1/z3 @key 10008163/p21c/abs1/z4 -/
def wohnkostenzuschuss (verwendet antrag dienstOderNaturalwohnung : Bool) (angemessen : Wertung) : Wertung :=
  if !verwendet || !antrag || dienstOderNaturalwohnung then .nein else angemessen

/-- § 21c Abs 2: Wohnkostenzuschuss für eine vorübergehende Unterkunft aus zwingenden Gründen, auf die unbedingt notwendige Dauer; auf Antrag.
    @key 10008163/p21c/abs2 -/
def wohnkostenVoruebergehend (verwendet antrag : Bool) (zwingendeGruende : Wertung) : Wertung :=
  if !verwendet || !antrag then .nein else zwingendeGruende

example : wohnkostenzuschuss true true false .ja = .ja ∧ wohnkostenzuschuss true true false .offen = .offen ∧
    wohnkostenzuschuss true true true .ja = .nein ∧ wohnkostenzuschuss true false false .ja = .nein ∧ wohnkostenzuschuss false true false .ja = .nein ∧
    wohnkostenVoruebergehend true true .ja = .ja ∧ wohnkostenVoruebergehend true false .ja = .nein ∧ wohnkostenVoruebergehend false true .ja = .nein := by
  decide

/-- § 21d Z 1: Ausbildungskostenzuschuss je Kind mit Anspruch auf Kinderzuschlag nach § 21a Z 8: für institutionelle frühe Förderung im Schuljahr vor
    Beginn der Schulpflicht (lit a) oder für die Schul- oder Berufsausbildung am Dienstort bis zur Volljährigkeit oder, bei späterer Reifeprüfung,
    bis dahin (lit b). @key 10008163/p21d/t1/satz1 @key 10008163/p21d/z1/satz1 @key 10008163/p21d/z1/lita @key 10008163/p21d/z1/litb -/
def ausbildungskostenzuschuss (anspruchsfaehig antrag kinderzuschlag fruehFoerderungVorSchulpflicht ausbildungAmDienstort volljaehrig reifepruefungAussteht : Bool) : Bool :=
  anspruchsfaehig && antrag && kinderzuschlag && (fruehFoerderungVorSchulpflicht || (ausbildungAmDienstort && (!volljaehrig || reifepruefungAussteht)))

example : ausbildungskostenzuschuss true true true true false false false = true ∧ ausbildungskostenzuschuss true true true false true false false = true ∧
    ausbildungskostenzuschuss true true true false true true true = true ∧ ausbildungskostenzuschuss true true true false true true false = false ∧
    ausbildungskostenzuschuss true false true true false false false = false ∧ ausbildungskostenzuschuss true true false true false false false = false ∧
    ausbildungskostenzuschuss false true true true false false false = false := by decide

/-- § 21d Z 2, 3 und Schlussteil: Zuschuss für ein Kind (Z 2) oder für die Ehegattin, den Ehegatten oder eingetragene Partner (Z 3), die aus
    Erziehungs-, Ausbildungs- oder gleich bedeutenden Gründen nach der Versetzung im Inland bleiben oder zurückkehren (Präsenz- und Zivildienst
    ausgenommen), nachdem bisher ständig ein gemeinsamer Haushalt bestand. Nicht, solange für diese Person ein Zuschlag nach § 21a Z 7 oder 8
    gebührt. Beim Kind zusätzlich Anspruch auf Kinderzuschuss (§ 4); beim Ehegattenzuschuss im Interesse eines Kindes.
    @key 10008163/p21d/z2 @key 10008163/p21d/z3 @key 10008163/p21d/s1 -/
def inlandszuschuss (anspruchsfaehig antrag bisherHaushalt inlandAusGrund praesenzZivildienst zuschlagLaufend anspruchsbasis : Bool) : Bool :=
  anspruchsfaehig && antrag && bisherHaushalt && inlandAusGrund && !praesenzZivildienst && !zuschlagLaufend && anspruchsbasis

example : inlandszuschuss true true true true false false true = true ∧ inlandszuschuss true false true true false false true = false ∧
    inlandszuschuss true true false true false false true = false ∧ inlandszuschuss true true true false false false true = false ∧
    inlandszuschuss true true true true true false true = false ∧ inlandszuschuss true true true true false true true = false ∧
    inlandszuschuss true true true true false false false = false ∧
    inlandszuschuss false true true true false false true = false := by decide

/-- § 21d Z 4: Zuschuss zur Vorbeugung vor Tropenkrankheiten für Familienangehörige mit Zuschlag nach § 21a Z 7 oder 8, wenn am Dienst- und Wohnort
    die besondere Gefahr einer parasitären oder tropischen Erkrankung besteht. @key 10008163/p21d/z4 -/
def tropenzuschuss (anspruchsfaehig antrag angehoerigerMitZuschlag : Bool) (besondereGefahr : Wertung) : Wertung :=
  if !anspruchsfaehig || !antrag || !angehoerigerMitZuschlag then .nein else besondereGefahr

example : tropenzuschuss true true true .ja = .ja ∧ tropenzuschuss true true false .ja = .nein ∧ tropenzuschuss true false true .ja = .nein ∧
    tropenzuschuss true true true .offen = .offen ∧
    tropenzuschuss false true true .ja = .nein := by decide

/-- § 21e: Ausstattungszuschuss bei Versetzung vom Inland ins Ausland für Beamte, die nach der Natur des Dienstes immer wieder ins Ausland zu
    versetzen sein werden, insgesamt höchstens bei zwei solcher Versetzungen (`fruehereZuschuesse`); auf Antrag. Höhe nach Verwendungsgruppe,
    Klima und Familie (Verordnung). @key 10008163/p21e/t1 -/
def ausstattungszuschuss (antrag versetzungInsAusland : Bool) (immerWieder : Wertung) (fruehereZuschuesse : Nat) : Wertung :=
  if !antrag || !versetzungInsAusland || 2 ≤ fruehereZuschuesse then .nein else immerWieder

example : ausstattungszuschuss true true .ja 0 = .ja ∧ ausstattungszuschuss true true .ja 1 = .ja ∧ ausstattungszuschuss true true .ja 2 = .nein ∧
    ausstattungszuschuss false true .ja 0 = .nein ∧ ausstattungszuschuss true false .ja 0 = .nein ∧ ausstattungszuschuss true true .offen 0 = .offen := by
  decide

/-- § 21f: Folgekostenzuschuss nach der Auslandsverwendung: dort noch Kosten nach § 21c Abs 1 oder § 21d Z 1 (Z 1) oder im Inland Kosten der
    Eingliederung der Kinder ins österreichische Schulsystem oder, wenn unzumutbar, der fremdsprachigen Fortsetzung (Z 2); Ursache zwingend in der
    früheren Auslandsverwendung und nicht selbst zu vertreten. @key 10008163/p21f/t1/satz1 @key 10008163/p21f/z1 @key 10008163/p21f/z2/satz1
    @key 10008163/p21f/z2/lita @key 10008163/p21f/z2/litb @key 10008163/p21f/s1 -/
def folgekostenzuschuss (antrag kostenDort schulEingliederung fortsetzungFremdsprachig selbstZuVertreten : Bool)
    (eingliederungUnzumutbar zwingendAusAuslandsverwendung : Wertung) : Wertung :=
  if !antrag || selbstZuVertreten then .nein
  else ((Wertung.ofBool kostenDort).oder ((Wertung.ofBool schulEingliederung).oder
    ((Wertung.ofBool fortsetzungFremdsprachig).und eingliederungUnzumutbar))).und zwingendAusAuslandsverwendung

example : folgekostenzuschuss true true false false false .nein .ja = .ja ∧ folgekostenzuschuss true false true false false .nein .ja = .ja ∧
    folgekostenzuschuss true false false true false .ja .ja = .ja ∧ folgekostenzuschuss true false false true false .nein .ja = .nein ∧
    folgekostenzuschuss true false false false false .ja .ja = .nein ∧ folgekostenzuschuss true true false false true .ja .ja = .nein ∧
    folgekostenzuschuss false true false false false .ja .ja = .nein ∧ folgekostenzuschuss true true false false false .ja .offen = .offen := by decide

/-! ## Auszahlung, Ruhen, Anteile, Meldung (§ 21g) -/

/-- § 21g Abs 5: Auslandsverwendungs- und Kaufkraftausgleichszulage werden mit dem Monatsbezug im Voraus ausgezahlt; Abrechnungszeitraum der
    Zuschüsse nach §§ 21c, 21d und 21f ist der Kalendermonat der Kosten. @key 10008163/p21g/abs5/satz1 @key 10008163/p21g/abs5/satz2 -/
def abrechnungsmonat (kostenDatum : Datum) : Nat × Nat := (kostenDatum.jahr, kostenDatum.monat)

def auszahlung (arbeitstag : Datum → Bool) (jahr monat : Nat) : Datum := Nebengebuehren.auszahlung arbeitstag jahr monat

example : abrechnungsmonat ⟨2027, 3, 14⟩ = (2027, 3) := by decide

/-- § 21g Abs 6: Der Funktionszuschlag (§ 21a Z 2) ruht nach § 15 Abs 5; innerhalb des Ruhenszeitraums ruhen auch Auslandsverwendungs- und
    Kaufkraftausgleichszulage für Zeiten, in denen sich die Person nicht am Dienst- und Wohnort aufhält. @key 10008163/p21g/abs6/satz1
    @key 10008163/p21g/abs6/satz2 -/
def ruhtVerwendungszulage (imRuhenszeitraum amDienstort : Bool) : Bool := imRuhenszeitraum && !amDienstort

def funktionszuschlagRuhen (beginn letzterTag : Datum) (ausgenommen : Nat) : Option (Datum × Datum) :=
  Nebengebuehren.ruhenszeitraum beginn letzterTag ausgenommen

example : ruhtVerwendungszulage true false = true ∧ ruhtVerwendungszulage true true = false ∧ ruhtVerwendungszulage false false = false := by decide

/-- § 21g Abs 7 Satz 1 bis Z 2: Ruhende Tage eines Zuschlags für die Ehegattin, den Ehegatten oder ein Kind: jeder Abwesenheitstag über 91
    Kalendertage im Kalenderjahr; Tage nach Z 1 (außerordentliche Ereignisse) oder Z 2 (stationäre Behandlung im Inland) bleiben außer Betracht.
    @key 10008163/p21g/abs7/satz1 @key 10008163/p21g/abs7/satz2 @key 10008163/p21g/abs7/z1 @key 10008163/p21g/abs7/z2
    @key 10008163/p21g/abs7/s1/satz1 -/
def ruhendeTage (abwesendTage ausgenommeneTage : Nat) : Nat := abwesendTage - ausgenommeneTage - 91

/-- Befund: Bis zum 91. Abwesenheitstag im Kalenderjahr ruht der Familienzuschlag nicht, ab dem 92. an jedem weiteren Tag. -/
theorem gehg_familie_ruht_ab_tag_92 : ruhendeTage 91 0 = 0 ∧ ruhendeTage 92 0 = 1 ∧ ruhendeTage 100 0 = 9 ∧ ruhendeTage 100 10 = 0 := by decide

/-- § 21g Abs 7 Satz 4: Liegen die Voraussetzungen der Z 1 länger als sechs Monate vor, endet der Anspruch auf den Zuschlag mit Ablauf des sechsten
    Monats nach ihrem Eintreten; sonst `none`. **Lesart:** der sechste volle Kalendermonat nach dem Monat des Eintretens.
    **Gegenlesart:** sechs Monate vom Tag des Eintretens an (bei Eintritt am 10. Jänner also bis 10. Juli). @key 10008163/p21g/abs7/s1/satz2 -/
def endeNachSechsMonaten (laengerAlsSechsMonate : Bool) (eintritt : Datum) : Option Datum :=
  if !laengerAlsSechsMonate then none
  else
    let m := Datum.plusMonate ⟨eintritt.jahr, eintritt.monat, 1⟩ 7
    some (Datum.vortag m)

example : endeNachSechsMonaten true ⟨2027, 1, 10⟩ = some ⟨2027, 7, 31⟩ ∧ endeNachSechsMonaten true ⟨2027, 8, 1⟩ = some ⟨2028, 2, 29⟩ ∧
    endeNachSechsMonaten false ⟨2027, 1, 10⟩ = none := by decide +kernel

/-- § 21g Abs 8: Die Auslandsverwendungszulage ist mit dem Tag einer wesentlichen Änderung des Sachverhalts neu zu bemessen. @key 10008163/p21g/abs8 -/
def neubemessungAb (aenderungsTag : Datum) (wesentlich : Bool) : Option Datum := if wesentlich then some aenderungsTag else none

/-- § 21g Abs 9: Zulage und monatliche Pauschalzuschüsse gebühren im Ausmaß des Beschäftigungsausmaßes (`stunden` von `voll`).
    @key 10008163/p21g/abs9 -/
def nachBeschaeftigungsausmass (monatsbetrag stunden voll : Nat) : Nat := rundeKaufm (monatsbetrag * stunden) voll

/-- § 21g Abs 10 Satz 1, 2: Nicht den vollen Monat gegeben: je Kalendertag ohne Anspruch der verhältnismäßige Teil abzuziehen. Der Teiler ist
    der Text nicht genannt und wird eingegeben. @key 10008163/p21g/abs10/satz1 @key 10008163/p21g/abs10/satz2 -/
def anteilig (monatsbetrag tageOhneAnspruch teiler : Nat) : Option Nat :=
  if teiler = 0 || teiler < tageOhneAnspruch then none else some (monatsbetrag - rundeKaufm (monatsbetrag * tageOhneAnspruch) teiler)

/-- § 21g Abs 10 Satz 3: Bereits Ausgezahltes, das nicht gebührt, ist hereinzubringen. @key 10008163/p21g/abs10/satz3 -/
def hereinzubringen (ausgezahlt gebuehrt : Nat) : Nat := GehG.Kuerzungen.hereinzubringen ausgezahlt gebuehrt

example : neubemessungAb ⟨2027, 2, 3⟩ true = some ⟨2027, 2, 3⟩ ∧ neubemessungAb ⟨2027, 2, 3⟩ false = none ∧
    nachBeschaeftigungsausmass 100000 20 40 = 50000 ∧ anteilig 31000 10 31 = some 21000 ∧ anteilig 31000 32 31 = none ∧ anteilig 31000 1 0 = none ∧
    hereinzubringen 500 300 = 200 ∧ hereinzubringen 300 500 = 0 := by decide

/-- § 21g Abs 11 Satz 1: Zuwendungen an die Ehegattin oder den Ehegatten nach § 21 oder gleichartige von dritter Seite werden nach ihrem Zweck auf die
    entsprechenden Zuschläge (§ 21a Z 7, 8) und Zuschüsse (§§ 21c bis 21f) angerechnet. @key 10008163/p21g/abs11/satz1 -/
def nachAnrechnung (zuschuss zuwendungGleichenZwecks : Nat) : Nat := zuschuss - zuwendungGleichenZwecks

/-- § 21g Abs 12: Rechtzeitigkeit der Meldung an die Dienstbehörde (alle Tatsachen zu den Zuschlägen § 21a Z 7, 8 und den Zuschüssen §§ 21c bis
    21f): ein Monat ab der Tatsache, oder bei nachgewiesener späterer Kenntnis ab dieser (§ 33 Abs 2 AVG über § 1 DVG verschiebt ein Ende am freien
    Tag). Meldung vor der Tatsache: `offen`. @key 10008163/p21g/abs12/satz1 @key 10008163/p21g/abs12/satz2 @key 10008163/p21g/abs12/z1
    @key 10008163/p21g/abs12/z2 -/
def meldungRechtzeitig (tatsache : Datum) (kenntnisNachgewiesen : Option Datum) (meldung : Datum) : Wertung :=
  let beginn := match kenntnisNachgewiesen with
    | some k => if Datum.lt tatsache k then k else tatsache
    | none => tatsache
  if Datum.lt meldung tatsache then .offen
  else Wertung.ofBool (Datum.le meldung (Grundlagen.Fristende.fristendeAvg33 (Datum.plusMonate beginn 1)))

example : meldungRechtzeitig ⟨2027, 3, 1⟩ none ⟨2027, 4, 1⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 1⟩ none ⟨2027, 4, 2⟩ = .nein ∧
    meldungRechtzeitig ⟨2027, 3, 1⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 6, 10⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 1⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 6, 11⟩ = .nein ∧
    meldungRechtzeitig ⟨2027, 3, 1⟩ (some ⟨2027, 2, 1⟩) ⟨2027, 4, 1⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 1⟩ none ⟨2027, 2, 28⟩ = .offen ∧
    meldungRechtzeitig ⟨2027, 7, 3⟩ none ⟨2027, 8, 3⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 7, 1⟩ none ⟨2027, 8, 2⟩ = .ja ∧
    meldungRechtzeitig ⟨2027, 7, 1⟩ none ⟨2027, 8, 3⟩ = .nein := by decide +kernel

/-! ## Vorschüsse (§ 21h) -/

/-- § 21h Abs 2 Satz 1, 2: Vorschuss auf Antrag bei besonderen Verhältnissen höchstens bis zum Dreifachen der Auslandsverwendungs- und
    Kaufkraftausgleichszulage, @key 10008163/p21h/abs2/satz1 -/
def vorschussHoechstens (verwendungszulage kaufkraftzulage : Nat) : Nat := 3 * (verwendungszulage + kaufkraftzulage)

/-- § 21h Abs 3 Satz 1: Kautionsvorschuss auf Antrag höchstens bis zur ortsüblichen Kaution. @key 10008163/p21h/abs3/satz1 -/
def kautionsvorschussHoechstens (ortsueblicheKaution beantragt : Nat) : Nat := min beantragt ortsueblicheKaution

/-- § 21h Abs 3 Satz 2: Rückzahlung längstens binnen 30 Tagen nach Enden der Verwendung oder, wenn das Mietverhältnis früher endet, nach Enden des
    Mietverhältnisses: letzter Tag (ohne Verschiebung an freien Tagen: Zahlung, Art der Frist offen). @key 10008163/p21h/abs3/satz2 -/
def kautionRueckzahlungBis (verwendungsEnde : Datum) (mietEnde : Option Datum) : Datum :=
  let ende := match mietEnde with
    | some m => if Datum.lt m verwendungsEnde then m else verwendungsEnde
    | none => verwendungsEnde
  Datum.plusTage ende 30

/-- Befund: Endet das Mietverhältnis vor der Verwendung, läuft die 30-Tage-Frist schon ab dem Ende des Mietverhältnisses. -/
theorem gehg_kaution_rueckzahlung_frueheres_ende :
    kautionRueckzahlungBis ⟨2027, 6, 30⟩ (some ⟨2027, 3, 31⟩) = ⟨2027, 4, 30⟩ ∧
    kautionRueckzahlungBis ⟨2027, 6, 30⟩ (some ⟨2027, 9, 30⟩) = ⟨2027, 7, 30⟩ ∧ kautionRueckzahlungBis ⟨2027, 6, 30⟩ none = ⟨2027, 7, 30⟩ := by
  decide +kernel

/-- § 21h Abs 2 Satz 2: Der Vorschuss ist längstens binnen einem Jahr (ab der Auszahlung, **Lesart**) durch Abzug hereinzubringen.
    @key 10008163/p21h/abs2/satz2 -/
def vorschussHereinbringungBis (auszahlung : Datum) : Datum := Datum.plusMonate auszahlung 12

example : vorschussHereinbringungBis ⟨2027, 3, 5⟩ = ⟨2028, 3, 5⟩ := by decide +kernel

/-- Währung der Rückzahlung eines Kautionsvorschusses. -/
inductive Waehrung where
  | derKaution | euroGegenwert
  deriving DecidableEq, Repr

/-- § 21h Abs 3 Satz 3: Rückzahlung samt allfälligen Zinsen in der Währung der Kaution, bei Unzweckmäßigkeit in Euro zum Gegenwert bei Rückzahlung
    oder Fälligkeit. Offen, ob unzweckmäßig: `none`. @key 10008163/p21h/abs3/satz3 -/
def rueckzahlungsWaehrung : Wertung → Option Waehrung
  | .ja => some .euroGegenwert
  | .nein => some .derKaution
  | .offen => none

/-- § 21h Abs 3 Satz 4: Bei nicht oder nur teilweiser Rückzahlung ist der aushaftende Betrag binnen kürzestmöglicher Zeit abzuziehen.
    @key 10008163/p21h/abs3/satz4 -/
def aushaftend (vorschuss zinsen bezahlt : Nat) : Nat := vorschuss + zinsen - bezahlt

example : vorschussHoechstens 200000 30000 = 690000 ∧ kautionsvorschussHoechstens 300000 500000 = 300000 ∧ kautionsvorschussHoechstens 300000 100000 = 100000 ∧
    aushaftend 100000 500 40000 = 60500 ∧ aushaftend 100000 0 100000 = 0 ∧ rueckzahlungsWaehrung .ja = some .euroGegenwert ∧ rueckzahlungsWaehrung .nein = some .derKaution ∧
    rueckzahlungsWaehrung .offen = none ∧ nachAnrechnung 1000 400 = 600 ∧
    nachAnrechnung 1000 2000 = 0 := by decide

/-! ## Nachbarfälle -/

example : anteilig 31000 0 1 = some 31000 ∧ anteilig 31000 31 31 = some 0 ∧ meldungRechtzeitig ⟨2027, 3, 1⟩ none ⟨2027, 3, 1⟩ = .ja ∧
    auszahlung (fun _ => true) 2027 3 = ⟨2027, 3, 1⟩ := by decide +kernel

end AustrianLawLean.GehG.Ausland
