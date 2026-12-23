import AustrianLawLean.WrVG.Geltung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wiener Veranstaltungsgesetz 2020: Wer darf Veranstalterin oder Veranstalter sein? (§§ 6, 7, 9)

Fassung: RIS, Landesrecht Wien, geltende Fassung vom 13. Dezember 2026, CC BY 4.0. Wiener Veranstaltungsgesetz 2020
(Wr. VG, Gesetzesnummer 20000607): § 6 (`LWI40017594`, ab 1. Juli 2025), § 7 (`LWI40017595`, ab 1. Juli 2025), § 9
(`LWI40014302`, ab 1. Dezember 2020).

Zitate:
* **§ 6 Abs 2 Wr. VG:** „Eine natürliche Person als Veranstalterin bzw. Veranstalter muss eigenberechtigt sein sowie ihren bzw.
  seinen Wohnsitz in einem EWR-Vertragsstaat oder der Schweiz haben.“
* **§ 6 Abs 3 Wr. VG:** „Eine Veranstalterin bzw. ein Veranstalter muss zuverlässig sein. Die Zuverlässigkeit einer natürlichen
  Person ist nicht gegeben, wenn 1. sie von einem Gericht wegen einer mit Vorsatz begangenen strafbaren Handlung zu einer drei
  Monate übersteigenden Freiheitsstrafe oder zu einer Geldstrafe von mehr als 180 Tagessätzen rechtskräftig verurteilt wurde und
  die Verurteilung noch nicht getilgt ist, oder 2. sie in den letzten drei Jahren wegen mindestens drei schwerwiegenden
  Übertretungen veranstaltungsrechtlicher, jugendschutzrechtlicher oder tierschutzrechtlicher Normen rechtskräftig bestraft worden
  ist, oder 3. über ihr Vermögen das Insolvenzverfahren mangels kostendeckenden Vermögens rechtskräftig nicht eröffnet oder
  aufgehoben wurde und der Zeitraum, in dem in der Insolvenzdatei gemäß § 256 Abs. 4 Bundesgesetz über das Insolvenzverfahren
  (Insolvenzordnung – IO), RGBl. Nr. 337/1914, in der Fassung BGBl. I Nr. 77/2023, Einsicht in den genannten Insolvenzfall gewährt
  wird, noch nicht abgelaufen ist.“
* **§ 6 Abs 5 Wr. VG:** „Juristische Personen oder eingetragene Personengesellschaften sind von der Durchführung einer
  Veranstaltung ausgeschlossen, wenn auf sie ein Ausschlussgrund gemäß Abs. 3 Z 3 oder auf eine natürliche Person, der ein
  maßgebender Einfluss auf den Betrieb der Geschäfte des betreffenden Rechtsträgers zusteht, ein Ausschlussgrund gemäß Abs. 3
  zutrifft.“
* **§ 7 Abs 1 Wr. VG:** „Ist eine Veranstalterin bzw. ein Veranstalter nicht eigenberechtigt, hat diese bzw. dieser keinen Wohnsitz
  in einem EWR-Vertragsstaat oder der Schweiz, ist diese bzw. dieser keine natürliche Person oder treten mehrere Personen als
  Veranstalterin bzw. Veranstalter auf, so hat die Veranstalterin bzw. der Veranstalter eine veranstaltungsrechtliche
  Geschäftsführerin oder einen veranstaltungsrechtlichen Geschäftsführer zu bestellen, welche bzw. welcher die in § 6 Abs. 2 sowie
  § 6 Abs. 3 Z 1 und Z 2 genannten persönlichen Voraussetzungen erfüllt. In allen anderen Fällen kann eine solche Bestellung
  erfolgen.“
* **§ 9 Abs 1 und 3 Wr. VG:** „(1) Die Behörde hat im Falle des Ausschlusses von der Durchführung einer Veranstaltung aus Gründen
  mangelnder Zuverlässigkeit gemäß § 6 Abs. 3 Z 1 oder 2 auf Antrag die Nachsicht für alle oder bestimmte Veranstaltungsarten zu
  erteilen, wenn nach der Eigenart der strafbaren Handlung und der Persönlichkeit die Begehung der gleichen oder einer ähnlichen
  Straftat bzw. Verwaltungsübertretung bei Durchführung aller oder bestimmter Veranstaltungsarten nicht zu befürchten ist. Diese
  Nachsicht ist jedoch ausgeschlossen, wenn eine Person wegen eines Verbrechens rechtskräftig verurteilt wurde und diese Strafe
  noch nicht getilgt ist.“ und „(3) Die Nachsicht gemäß Abs. 1 und 2 ist nicht zu erteilen, wenn andere Ausschluss- oder
  Entziehungsgründe wegen mangelnder Zuverlässigkeit gemäß § 6 Abs. 3 vorliegen als jene, für welche die Nachsicht erteilt werden
  soll.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Wien, CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "Wr VeranstaltungsG 2020" --gericht Vwgh --text` (6 Rechtssätze, alle gelesen): **keiner
betrifft §§ 6, 7 oder 9.** Die Norm der Vorgängerfassung („VeranstaltungsG Wr 1971“) wurde nicht abgefragt. Es gibt daher keinen
Rechtsprechungssatz in diesem Modul.

## Befunde

* **Ausschlussgrund, nicht Zuverlässigkeit:** Z 1 bis 3 nennen Gründe, aus denen die Zuverlässigkeit fehlt. `nein` heißt nur, dass
  keiner davon vorliegt, nicht, dass die Person zuverlässig ist.
* **Z 2 ist dreiwertig:** Ob eine Übertretung „schwerwiegend“ ist, sagt das Gesetz nicht; das Modell nimmt es als Wertung je
  Übertretung. Mit drei sicher schwerwiegenden im Dreijahreszeitraum `ja`, auch wenn weitere offen sind
  (`strafenGrund_feststehend`, ausgewiesen); reichen erst die offenen zu drei, `offen`; sonst `nein`.
* **Gerade noch drei Monate:** Eine Freiheitsstrafe von genau drei Monaten reicht nicht („übersteigenden“), drei Monate und ein Tag
  schon; ebenso 180 gegenüber 181 Tagessätzen (`grenze_verurteilung`).
* **Nachsicht:** Eine nicht getilgte Verurteilung wegen eines Verbrechens schließt sie für jede Wertung aus
  (`verbrechen_keine_nachsicht`, ausgewiesen). Fehlt der Antrag oder ist eine Wiederholung zu befürchten, besteht keine Pflicht zur Erteilung;
  mehr sagt § 9 Abs 1 dazu nicht.

## Nicht modelliert

* **Lesart (Strafausmaß):** „Drei Monate übersteigend“: Das Modell vergleicht Monate und Tage (Tage unter 28) mit drei Monaten; wie
  Monate und Tage eines Strafausmaßes zu vergleichen sind, regelt § 6 Wr. VG nicht (StGB § 19; nicht nachgeprüft). Ein nur in Tagen
  ausgedrücktes Strafausmaß ab 28 Tagen und bedingt nachgesehene Strafen sind nicht modelliert.
* **Lesart (Dreijahresfenster):** „In den letzten drei Jahren“: Das Modell zählt eine Bestrafung mit, solange der Stichtag nicht nach
  dem Tag liegt, der drei Jahre nach dem Tag der Rechtskraft liegt (Klemmregel, keine Verschiebung an einem freien Tag); es zählt die
  Rechtskraft, nicht die Tat. Beide Grenzen könnte man anders lesen.
* **Lesart (Übertretungen):** Ein Eintrag je Übertretung; eine Bestrafung wegen mehrerer Übertretungen wird mehrfach eingetragen.
  Dass die Übertretung veranstaltungs-, jugendschutz- oder tierschutzrechtlich ist, ist vorausgesetzt.
* **Lesart (Zahl der Veranstalter):** § 7 Abs 1 „treten mehrere Personen als Veranstalterin bzw. Veranstalter auf“ nimmt das Modell als
  eine Zahl.
* Nicht modelliert: Ausschluss juristischer Personen und Personengesellschaften (§ 6 Abs 5), Ausland (§ 6 Abs 4), Wechsel und
  Umgründung (§ 6 Abs 6 und 7), Anzeige und Prüfung der Geschäftsführerin (§ 7 Abs 2 bis 4), Ausschließung, Entziehung und Widerruf
  (§ 8), Nachsicht wegen Insolvenz (§ 9 Abs 2), Fortführungsrecht (§ 10), der Katalog der Verbrechen (Eingabe), die Tilgung (Eingabe;
  siehe `TilgG`).

Keine Rechtsauskunft. Siehe README.
## Stichtag

§§ 6, 7 und 9 gelten seit dem 1. Dezember 2020, die Gleichstellung der Schweiz beim Wohnsitz erst seit dem 1. Juli 2025
(`WrVG.Geltung`); davor keine Antwort. `imDreijahresfenster` liest die drei Jahre ab der Rechtskraft der Bestrafung; die Gegenlesart ab
der Tat zeigt `fenster_lesarten`.
-/

-- Modultabelle: §§ 6, 7, 9 Wr. VG | `strafenGrund`, `ausschlussgrundW`, `nachsicht`, `verbrechen_keine_nachsicht`

namespace AustrianLawLean.WrVG.Zuverlaessigkeit

open Grundlagen Datum
open Grundlagen.Wertung Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Strafausmaß einer Freiheitsstrafe in Monaten und weiteren Tagen (Lesart, siehe Dateikopf). -/
structure Freiheitsstrafe where
  /-- ganze Monate -/
  monate : Nat
  /-- weitere Tage, unter 28 (Lesart, siehe Dateikopf) -/
  tage : Fin 28
  deriving DecidableEq, Repr

/-- **§ 6 Abs 3 Z 1:** Eine Freiheitsstrafe „übersteigt“ drei Monate, wenn sie länger als genau drei Monate ist (Lesart: Monate und
    Tage). -/
def uebersteigtDreiMonate (f : Freiheitsstrafe) : Bool := decide (3 < f.monate) || (decide (f.monate = 3) && decide (0 < f.tage.val))

/-- Eine gerichtliche Verurteilung (§ 6 Abs 3 Z 1); gleichgestellte ausländische Verurteilungen (§ 6 Abs 4, nicht modelliert) sind hier
    mit einzutragen. -/
structure Verurteilung where
  /-- wegen einer mit Vorsatz begangenen strafbaren Handlung -/
  vorsaetzlich : Bool
  /-- Freiheitsstrafe, falls verhängt -/
  freiheitsstrafe : Option Freiheitsstrafe
  /-- Geldstrafe in Tagessätzen, falls verhängt -/
  tagessaetze : Option Nat
  /-- rechtskräftig -/
  rechtskraeftig : Bool
  /-- die Verurteilung ist noch nicht getilgt -/
  nichtGetilgt : Bool
  deriving DecidableEq, Repr

/-- **§ 6 Abs 3 Z 1:** Die Verurteilung nimmt die Zuverlässigkeit: vorsätzlich, rechtskräftig, nicht getilgt und eine Freiheitsstrafe über
    drei Monaten oder eine Geldstrafe über 180 Tagessätzen. -/
def verurteilungSchliesstAus (v : Verurteilung) : Bool :=
  v.vorsaetzlich && v.rechtskraeftig && v.nichtGetilgt &&
    ((match v.freiheitsstrafe with | some f => uebersteigtDreiMonate f | none => false) ||
     (match v.tagessaetze with | some t => decide (180 < t) | none => false))

/-- Eine rechtskräftige Bestrafung wegen einer Übertretung veranstaltungs-, jugendschutz- oder tierschutzrechtlicher Normen
    (§ 6 Abs 3 Z 2). -/
structure Bestrafung where
  /-- Tag der Rechtskraft der Bestrafung -/
  rechtskraeftigAm : Datum
  /-- Die Übertretung ist schwerwiegend (Wertung; die Voreinstellung ist `offen`). -/
  schwerwiegend : Wertung := .offen
  deriving DecidableEq, Repr

/-- **§ 6 Abs 3 Z 2 (Lesart: Fenster):** Eine Bestrafung liegt „in den letzten drei Jahren“ vor dem Stichtag, wenn sie nicht nach dem Stichtag
    rechtskräftig wurde und der Stichtag nicht nach dem Tag drei Jahre nach der Rechtskraft liegt. -/
def imDreijahresfenster (stichtag : Datum) (b : Bestrafung) : Bool :=
  decide (toTag b.rechtskraeftigAm ≤ toTag stichtag) && decide (toTag stichtag ≤ toTag (plusJahre b.rechtskraeftigAm 3))

/-- **§ 6 Abs 3 Z 2:** Zahl der im Dreijahresfenster sicher schwerwiegenden Bestrafungen. -/
def anzahlSicher (stichtag : Datum) (bs : List Bestrafung) : Nat :=
  ((bs.filter (imDreijahresfenster stichtag)).filter (fun b => b.schwerwiegend = .ja)).length

/-- **§ 6 Abs 3 Z 2:** Zahl der im Dreijahresfenster Bestrafungen, deren Schwere offen ist. -/
def anzahlOffen (stichtag : Datum) (bs : List Bestrafung) : Nat :=
  ((bs.filter (imDreijahresfenster stichtag)).filter (fun b => b.schwerwiegend = .offen)).length

/-- **§ 6 Abs 3 Z 2:** Zählt mindestens drei schwerwiegende Übertretungen im Dreijahresfenster: `ja`, wenn drei sicher
    schwerwiegende, `offen`, wenn erst mit den offenen drei, sonst `nein`. -/
def strafenGrund (stichtag : Datum) (bs : List Bestrafung) : Wertung :=
  if 3 ≤ anzahlSicher stichtag bs then .ja else if 3 ≤ anzahlSicher stichtag bs + anzahlOffen stichtag bs then .offen else .nein

/-- Die Tatsachen zur Person für § 6 Abs 3 Z 3 und § 6 Abs 2. -/
structure Person where
  /-- natürliche Person: eigenberechtigt -/
  eigenberechtigt : Bool
  /-- Wohnsitz in einem EWR-Vertragsstaat oder der Schweiz -/
  wohnsitzEwrOderSchweiz : Bool
  /-- § 6 Abs 3 Z 3: Insolvenzverfahren mangels kostendeckenden Vermögens rechtskräftig nicht eröffnet oder aufgehoben, und die Einsicht
      in der Insolvenzdatei ist noch nicht abgelaufen -/
  insolvenzdateiEinsichtLaeuft : Bool
  deriving DecidableEq, Repr

/-- **§ 6 Abs 2:** Eine natürliche Person als Veranstalterin oder Veranstalter muss eigenberechtigt sein und ihren Wohnsitz im EWR oder in
    der Schweiz haben. -/
def persoenlichRegel (p : Person) : Bool := p.eigenberechtigt && p.wohnsitzEwrOderSchweiz

/-- **§ 6 Abs 3:** Liegt bei der natürlichen Person ein Grund vor, aus dem die Zuverlässigkeit fehlt? `ja` bei einer Verurteilung nach Z 1, mindestens drei sicher
    schwerwiegenden Übertretungen nach Z 2 oder einer laufenden Insolvenzdatei-Einsicht nach Z 3 (auch wenn Z 2 noch offen ist); `offen`,
    wenn nur Z 2 offen ist; sonst `nein` (kein Grund nach Z 1 bis 3; damit ist die Zuverlässigkeit noch nicht festgestellt). -/
def ausschlussRegel (stichtag : Datum) (vs : List Verurteilung) (bs : List Bestrafung) (p : Person) : Wertung :=
  oder (ofBool (vs.any verurteilungSchliesstAus || p.insolvenzdateiEinsichtLaeuft)) (strafenGrund stichtag bs)

/-- **§ 7 Abs 1 Satz 1 mit § 6 Abs 2 und Abs 3 Z 1 und 2:** Liegt bei der Geschäftsführerin oder dem Geschäftsführer ein Grund nach Z 1 oder 2 vor? § 7 Abs 1
    verlangt von ihr oder ihm nur Z 1 und Z 2, nicht die Insolvenzdatei (Z 3); darum ohne `insolvenzdateiEinsichtLaeuft`. -/
def ausschlussGfRegel (stichtag : Datum) (vs : List Verurteilung) (bs : List Bestrafung) : Wertung :=
  oder (ofBool (vs.any verurteilungSchliesstAus)) (strafenGrund stichtag bs)

/-- **§ 7 Abs 1 Satz 1:** Muss die Veranstalterin oder der Veranstalter eine veranstaltungsrechtliche Geschäftsführerin oder einen
    veranstaltungsrechtlichen Geschäftsführer bestellen? Wenn sie oder er nicht eigenberechtigt ist, keinen Wohnsitz im EWR oder in der
    Schweiz hat, keine natürliche Person ist oder mehrere Personen auftreten. -/
def geschaeftsfuehrerRegel (natuerlichePerson eigenberechtigt wohnsitzEwrOderSchweiz : Bool) (anzahlPersonen : Nat) : Bool :=
  !eigenberechtigt || !wohnsitzEwrOderSchweiz || !natuerlichePerson || decide (2 ≤ anzahlPersonen)

/-- Was § 9 Abs 1 und 3 zur Nachsicht sagt. -/
inductive Nachsicht where
  /-- Die Behörde hat die Nachsicht zu erteilen (Abs 1 Satz 1). -/
  | zuErteilen
  /-- Ausgeschlossen bzw. nicht zu erteilen (Abs 1 Satz 2, Abs 3). -/
  | ausgeschlossen
  /-- Die Bedingungen der Pflicht fehlen (kein Antrag, Wiederholung zu befürchten); der Text sagt dazu nichts weiter. -/
  | keinePflicht
  /-- Ob eine Wiederholung zu befürchten ist, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Nachsicht := Verfeinerbar.flach .offen

/-- **§ 9 Abs 1 Satz 1 und 2, Abs 3:** Nachsicht von der mangelnden Zuverlässigkeit nach § 6 Abs 3 Z 1 oder 2. Ausgeschlossen bei
    einer nicht getilgten Verurteilung wegen eines Verbrechens (Abs 1 Satz 2) oder bei anderen Gründen als denen, für die sie erteilt
    werden soll (Abs 3); die Nachsicht gilt „für alle oder bestimmte Veranstaltungsarten“, die Funktion ist je Veranstaltungsart zu lesen;
    sonst nur auf Antrag und nach der Wertung, ob die Begehung der gleichen oder einer ähnlichen Tat nicht zu
    befürchten ist (Voreinstellung `offen`). -/
def nachsichtRegel (verbrechenNichtGetilgt andereAusschlussgruende antrag : Bool) (keineBefuerchtung : Wertung := .offen) : Nachsicht :=
  if verbrechenNichtGetilgt || andereAusschlussgruende then .ausgeschlossen
  else if !antrag then .keinePflicht
  else match keineBefuerchtung with
    | .ja => .zuErteilen
    | .nein => .keinePflicht
    | .offen => .offen

/-- **Gegenlesart zu `imDreijahresfenster`:** die drei Jahre ab der Tat (`tat`) statt ab der Rechtskraft der Bestrafung. -/
def imFensterAbTat (stichtag tat : Datum) : Bool :=
  decide (toTag tat ≤ toTag stichtag) && decide (toTag stichtag ≤ toTag (plusJahre tat 3))

/-! ## Öffentliche Funktionen mit Stichtag -/

/-- **§ 6 Abs 2:** Persönliche Eignung am Tag `am`; vor dem 1. Juli 2025 (Schweiz) keine Antwort. -/
def persoenlichGeeignet (am : Datum) (p : Person) : Option Bool :=
  if Geltung.seit2025 am then some (persoenlichRegel p) else none

/-- **§ 6 Abs 3:** Ausschlussgrund der natürlichen Person zum Stichtag; vor dem 1. Dezember 2020 keine Antwort (`offen`). -/
def ausschlussgrundW (stichtag : Datum) (vs : List Verurteilung) (bs : List Bestrafung) (p : Person) : Wertung :=
  if Geltung.seit2020 stichtag then ausschlussRegel stichtag vs bs p else .offen

/-- **§ 7 Abs 1:** Ausschlussgrund der Geschäftsführung zum Stichtag; vor dem 1. Dezember 2020 keine Antwort (`offen`). -/
def ausschlussgrundGeschaeftsfuehrerW (stichtag : Datum) (vs : List Verurteilung) (bs : List Bestrafung) : Wertung :=
  if Geltung.seit2020 stichtag then ausschlussGfRegel stichtag vs bs else .offen

/-- **§ 7 Abs 1:** Muss am Tag `am` eine Geschäftsführung bestellt werden? Vor dem 1. Juli 2025 (Schweiz) keine Antwort. -/
def geschaeftsfuehrerNoetig (am : Datum) (natuerlichePerson eigenberechtigt wohnsitzEwrOderSchweiz : Bool) (anzahlPersonen : Nat) :
    Option Bool :=
  if Geltung.seit2025 am then
    some (geschaeftsfuehrerRegel natuerlichePerson eigenberechtigt wohnsitzEwrOderSchweiz anzahlPersonen)
  else none

/-- **§ 9 Abs 1 und 3:** Nachsicht bei einem Ansuchen am Tag `am`; vor dem 1. Dezember 2020 keine Antwort. -/
def nachsicht (am : Datum) (verbrechenNichtGetilgt andereAusschlussgruende antrag : Bool) (keineBefuerchtung : Wertung := .offen) :
    Option Nachsicht :=
  if Geltung.seit2020 am then some (nachsichtRegel verbrechenNichtGetilgt andereAusschlussgruende antrag keineBefuerchtung) else none

/-! ## Sätze -/

/-- Ausgewiesen (entfaltet die Definition): die vier Fälle des § 7 Abs 1. -/
theorem geschaeftsfuehrer_noetig_gdw (n e w : Bool) (k : Nat) :
    geschaeftsfuehrerRegel n e w k = true ↔ (e = false ∨ w = false ∨ n = false ∨ 2 ≤ k) := by
  unfold geschaeftsfuehrerRegel
  cases n <;> cases e <;> cases w <;> simp

/-- **Satz (§ 9 Abs 1 Satz 2):** Mit einer nicht getilgten Verurteilung wegen eines Verbrechens ist die Nachsicht ausgeschlossen, für
    jede Wertung der Persönlichkeit, mit oder ohne Antrag. -/
theorem verbrechen_keine_nachsicht (a antrag : Bool) (w : Wertung) : nachsichtRegel true a antrag w = .ausgeschlossen := by
  simp [nachsichtRegel]

/-- **Satz (Monotonie):** Wird die offene Prognose entschieden, bleibt ein schon entschiedenes Ergebnis stehen. -/
theorem nachsicht_monoton (v a antrag : Bool) : Grundlagen.WertungSchnittstelle.Monoton (fun w => nachsichtRegel v a antrag w) := by
  intro w w' h
  cases v <;> cases a <;> cases antrag <;> cases w <;> cases w' <;> revert h <;>
    simp [nachsichtRegel, Verfeinerbar.Verfeinert] <;> decide

/-- **Satz (feststehend schlägt offen, Z 1):** Eine Verurteilung nach Z 1 ist ein Ausschlussgrund, gleichgültig, ob die Z 2
    offen ist. -/
theorem verurteilung_feststehend (stichtag : Datum) (vs : List Verurteilung) (bs : List Bestrafung) (p : Person)
    (h : vs.any verurteilungSchliesstAus = true) : ausschlussRegel stichtag vs bs p = .ja := by
  unfold ausschlussRegel
  simp [h, oder, ofBool]

/-- **Satz (feststehend schlägt offen, Z 2):** Hat die Person im Fenster mindestens drei sicher schwerwiegende Bestrafungen, ist das
    Ergebnis `ja`, gleichgültig, wie viele weitere Bestrafungen offen oder nicht schwerwiegend sind. -/
theorem strafenGrund_feststehend (stichtag : Datum) (bs : List Bestrafung) (h : 3 ≤ anzahlSicher stichtag bs) :
    strafenGrund stichtag bs = .ja := by
  unfold strafenGrund
  simp [h]

/-- **Satz (Ergebnis `nein`):** Das Ergebnis ist genau dann `nein`, wenn schon mit allen offenen mitgezählt weniger als drei
    Bestrafungen im Fenster schwerwiegend sein können; es ist `offen` genau dann, wenn die sicheren weniger als drei, die sicheren
    und offenen zusammen aber mindestens drei sind. -/
theorem strafenGrund_nein_und_offen (stichtag : Datum) (bs : List Bestrafung) :
    (strafenGrund stichtag bs = .nein ↔ anzahlSicher stichtag bs + anzahlOffen stichtag bs < 3) ∧
    (strafenGrund stichtag bs = .offen ↔
      anzahlSicher stichtag bs < 3 ∧ 3 ≤ anzahlSicher stichtag bs + anzahlOffen stichtag bs) := by
  unfold strafenGrund
  by_cases h1 : 3 ≤ anzahlSicher stichtag bs
  · simp [h1]
    omega
  · by_cases h2 : 3 ≤ anzahlSicher stichtag bs + anzahlOffen stichtag bs
    · simp [h1, h2]
      omega
    · simp [h1, h2]
      omega

/-! ## Grenzen beidseitig -/

/-- § 6 Abs 3 Z 1: genau drei Monate Freiheitsstrafe reichen nicht, drei Monate und ein Tag schon; 180 Tagessätze reichen nicht, 181 schon. -/
theorem grenze_verurteilung :
    verurteilungSchliesstAus ⟨true, some ⟨3, 0⟩, none, true, true⟩ = false ∧
    verurteilungSchliesstAus ⟨true, some ⟨3, 1⟩, none, true, true⟩ = true ∧
    verurteilungSchliesstAus ⟨true, none, some 180, true, true⟩ = false ∧
    verurteilungSchliesstAus ⟨true, none, some 181, true, true⟩ = true := by decide

/-- § 6 Abs 3 Z 1: Jede der drei weiteren Voraussetzungen ist nötig (vorsätzlich, rechtskräftig, nicht getilgt). -/
theorem verurteilung_alle_voraussetzungen :
    verurteilungSchliesstAus ⟨false, some ⟨6, 0⟩, none, true, true⟩ = false ∧
    verurteilungSchliesstAus ⟨true, some ⟨6, 0⟩, none, false, true⟩ = false ∧
    verurteilungSchliesstAus ⟨true, some ⟨6, 0⟩, none, true, false⟩ = false ∧
    verurteilungSchliesstAus ⟨true, some ⟨6, 0⟩, none, true, true⟩ = true := by decide

set_option maxRecDepth 100000 in
/-- § 6 Abs 3 Z 2 (Lesart): Eine Bestrafung, die am 15. 3. 2024 rechtskräftig wurde, zählt am 15. 3. 2027 noch, am 16. 3. 2027 nicht mehr. -/
theorem grenze_dreijahresfenster :
    imDreijahresfenster ⟨2027, 3, 15⟩ ⟨⟨2024, 3, 15⟩, .ja⟩ = true ∧
    imDreijahresfenster ⟨2027, 3, 16⟩ ⟨⟨2024, 3, 15⟩, .ja⟩ = false := by decide

/-! ## Nicht-Leerheit: jeder Ausgang jeder Entscheidung -/

set_option maxRecDepth 100000 in
/-- Beispiel (§ 6 Abs 3 Z 2): Drei sicher schwerwiegende Bestrafungen im Fenster: `ja`; zwei sichere und eine offene: `offen`; zwei sichere und
    eine `nein`: `nein`; drei sichere und eine offene: `ja` (feststehend schlägt offen). -/
theorem beispiel_strafen :
    let b : Wertung → Bestrafung := fun w => ⟨⟨2026, 6, 1⟩, w⟩
    strafenGrund ⟨2027, 1, 1⟩ [b .ja, b .ja, b .ja] = .ja ∧
    strafenGrund ⟨2027, 1, 1⟩ [b .ja, b .ja, b .offen] = .offen ∧
    strafenGrund ⟨2027, 1, 1⟩ [b .ja, b .ja, b .nein] = .nein ∧
    strafenGrund ⟨2027, 1, 1⟩ [b .ja, b .ja, b .ja, b .offen] = .ja := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (§ 6 Abs 3 Z 2 mit Fenster): Dreimal bestraft, aber eine davon vor mehr als drei Jahren: nicht mehr drei im Fenster. -/
theorem beispiel_fenster :
    strafenGrund ⟨2027, 3, 16⟩ [⟨⟨2024, 3, 15⟩, .ja⟩, ⟨⟨2025, 6, 1⟩, .ja⟩, ⟨⟨2026, 6, 1⟩, .ja⟩] = .nein ∧
    strafenGrund ⟨2027, 3, 15⟩ [⟨⟨2024, 3, 15⟩, .ja⟩, ⟨⟨2025, 6, 1⟩, .ja⟩, ⟨⟨2026, 6, 1⟩, .ja⟩] = .ja := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (§ 6 Abs 3): Verurteilung nach Z 1: `ja`; ohne Verurteilung, Bestrafung und Insolvenz: kein Grund (`nein`); die laufende
    Einsicht in die Insolvenzdatei (Z 3): `ja`. -/
theorem beispiel_ausschlussgrund :
    let p : Person := ⟨true, true, false⟩
    ausschlussRegel ⟨2027, 1, 1⟩ [⟨true, some ⟨6, 0⟩, none, true, true⟩] [] p = .ja ∧
    ausschlussRegel ⟨2027, 1, 1⟩ [] [] p = .nein ∧
    ausschlussRegel ⟨2027, 1, 1⟩ [] [] { p with insolvenzdateiEinsichtLaeuft := true } = .ja := by decide

/-- Beispiel (§ 9 Abs 1 und 3): alle vier Ausgänge. -/
theorem beispiel_nachsicht :
    nachsichtRegel false false true .ja = .zuErteilen ∧ nachsichtRegel false false true .nein = .keinePflicht ∧
    nachsichtRegel false false false .ja = .keinePflicht ∧ nachsichtRegel false false true = .offen ∧
    nachsichtRegel false true true .ja = .ausgeschlossen := by decide

/-- Beispiel (§ 7 Abs 1 und § 6 Abs 2): Eine einzelne eigenberechtigte Person im EWR braucht keinen Geschäftsführer; ein Verein
    (juristische Person), zwei Personen, eine nicht eigenberechtigte oder eine Person ohne Wohnsitz im EWR schon. -/
theorem beispiel_geschaeftsfuehrer :
    geschaeftsfuehrerRegel true true true 1 = false ∧ geschaeftsfuehrerRegel false true true 1 = true ∧
    geschaeftsfuehrerRegel true true true 2 = true ∧ geschaeftsfuehrerRegel true false true 1 = true ∧
    geschaeftsfuehrerRegel true true false 1 = true ∧
    persoenlichRegel ⟨true, true, false⟩ = true ∧ persoenlichRegel ⟨true, false, false⟩ = false := by decide

set_option maxRecDepth 100000 in
/-- **Satz (die Lesarten des Fensters gehen auseinander):** Tat am 1. 3. 2024, rechtskräftig bestraft am 1. 6. 2024: Zum Stichtag
    1. 5. 2027 zählt die Bestrafung ab der Rechtskraft noch, ab der Tat nicht mehr. -/
theorem fenster_lesarten :
    imDreijahresfenster ⟨2027, 5, 1⟩ ⟨⟨2024, 6, 1⟩, .ja⟩ = true ∧ imFensterAbTat ⟨2027, 5, 1⟩ ⟨2024, 3, 1⟩ = false := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (Stichtag): Vor dem 1. Juli 2025 keine Antwort zur Schweiz, vor dem 1. Dezember 2020 keine zum Ausschluss. -/
theorem beispiel_stichtag_zuverlaessigkeit :
    persoenlichGeeignet ⟨2025, 6, 30⟩ ⟨true, true, false⟩ = none ∧ persoenlichGeeignet ⟨2025, 7, 1⟩ ⟨true, true, false⟩ = some true ∧
    ausschlussgrundW ⟨2020, 11, 30⟩ [] [] ⟨true, true, false⟩ = .offen ∧
    ausschlussgrundGeschaeftsfuehrerW ⟨2020, 11, 30⟩ [] [] = .offen ∧
    ausschlussgrundGeschaeftsfuehrerW ⟨2020, 12, 1⟩ [] [] = .nein ∧
    geschaeftsfuehrerNoetig ⟨2025, 6, 30⟩ true true true 1 = none ∧ geschaeftsfuehrerNoetig ⟨2025, 7, 1⟩ true true true 1 = some false ∧
    nachsicht ⟨2020, 11, 30⟩ false false true .ja = none ∧ nachsicht ⟨2027, 1, 1⟩ false false true .ja = some .zuErteilen := by decide

/-! ## Die allgemeinen Sätze an Daten -/

example : geschaeftsfuehrerRegel true true true 2 = true := (geschaeftsfuehrer_noetig_gdw _ _ _ _).mpr (by decide)
example : nachsichtRegel true false true .ja = .ausgeschlossen := verbrechen_keine_nachsicht _ _ _
example : Verfeinerbar.Verfeinert (nachsichtRegel false false true .offen) (nachsichtRegel false false true .ja) :=
  nachsicht_monoton false false true .offen .ja (Or.inl rfl)
example : ausschlussRegel ⟨2027, 1, 1⟩ [⟨true, some ⟨6, 0⟩, none, true, true⟩] [] ⟨true, true, false⟩ = .ja :=
  verurteilung_feststehend _ _ _ _ (by decide)
set_option maxRecDepth 100000 in
example : strafenGrund ⟨2027, 1, 1⟩ [⟨⟨2026, 6, 1⟩, .ja⟩, ⟨⟨2026, 6, 1⟩, .ja⟩, ⟨⟨2026, 6, 1⟩, .ja⟩] = .ja :=
  strafenGrund_feststehend _ _ (by decide)
set_option maxRecDepth 100000 in
example : strafenGrund ⟨2027, 1, 1⟩ [⟨⟨2026, 6, 1⟩, .ja⟩] = .nein :=
  (strafenGrund_nein_und_offen _ _).1.mpr (by decide)

/-! ## Grenzfälle -/

/-- Die Gegenlesart an den Grenztagen: Tattag und der Tag drei Jahre danach zählen. -/
example : imFensterAbTat ⟨2024, 3, 1⟩ ⟨2024, 3, 1⟩ = true ∧ imFensterAbTat ⟨2027, 3, 1⟩ ⟨2024, 3, 1⟩ = true ∧
    imFensterAbTat ⟨2027, 3, 2⟩ ⟨2024, 3, 1⟩ = false := by decide
/-- Ohne Verurteilung und Bestrafung liegt bei der Geschäftsführung kein Grund vor. -/
example : ausschlussGfRegel ⟨2027, 1, 1⟩ [] [] = .nein := by decide
/-- Ohne Angabe ist die Prognose offen. -/
example : nachsicht ⟨2027, 1, 1⟩ false false true = some .offen := by decide
/-- Bei der Geschäftsführung genügt eine Verurteilung nach Z 1, ohne Bestrafungen. -/
example (s : Datum) (vs : List Verurteilung) (bs : List Bestrafung) (h : vs.any verurteilungSchliesstAus = true) :
    ausschlussGfRegel s vs bs = .ja := by
  unfold ausschlussGfRegel
  rw [h]
  cases strafenGrund s bs <;> rfl

end AustrianLawLean.WrVG.Zuverlaessigkeit
