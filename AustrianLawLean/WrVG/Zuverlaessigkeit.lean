import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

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

* **Die Zuverlässigkeit ist dreiwertig:** Ob eine Übertretung „schwerwiegend“ ist, sagt das Gesetz nicht; das Modell nimmt es als
  Wertung je Übertretung. Mit drei sicher schwerwiegenden Übertretungen im Dreijahreszeitraum fehlt die Zuverlässigkeit (`ja`), auch
  wenn weitere offen sind; reichen erst die offenen zu drei, ist das Ergebnis `offen`; sonst `nein` (`strafenGrund_feststehend`).
* **Gerade noch drei Monate:** Eine Freiheitsstrafe von genau drei Monaten reicht nicht („übersteigenden“), drei Monate und ein Tag
  schon; ebenso 180 gegenüber 181 Tagessätzen (`grenze_verurteilung`). Das Strafausmaß in Monaten und Tagen ist eine Lesart (siehe
  unten).
* **Dreijahresfenster beidseitig:** Eine Bestrafung, die genau drei Jahre vor dem Stichtag rechtskräftig wurde, zählt noch mit, eine
  einen Tag davor nicht mehr (`grenze_dreijahresfenster`, Lesart).
* **Geschäftsführer:** Eine einzelne eigenberechtigte natürliche Person mit Wohnsitz im EWR muss keinen veranstaltungsrechtlichen
  Geschäftsführer bestellen; jeder der vier Fälle des § 7 Abs 1 genügt (`geschaeftsfuehrer_noetig_gdw`).
* **Verbrechen schließt die Nachsicht aus:** Eine nicht getilgte Verurteilung wegen eines Verbrechens schließt die Nachsicht nach § 9
  Abs 1 für jede Wertung der Persönlichkeit aus (`verbrechen_keine_nachsicht`).

## Nicht modelliert

* **Lesart (Strafausmaß):** „Drei Monate übersteigend“ bei einer Freiheitsstrafe: Das Modell vergleicht (Monate, Tage) mit drei Monaten;
  wie Monate und Tage eines Strafausmaßes zu vergleichen sind, regelt § 6 Wr. VG nicht (StGB § 19 zählt Freiheitsstrafen nach Tagen,
  Wochen, Monaten und Jahren; nicht nachgeprüft). Bedingt nachgesehene Strafen sind nicht gesondert behandelt.
* **Lesart (Dreijahresfenster):** „In den letzten drei Jahren“: Das Modell zählt eine Bestrafung mit, solange der Stichtag nicht nach dem
  Tag liegt, der drei Jahre nach dem Tag der Rechtskraft liegt (Klemmregel); es zählt die Rechtskraft, nicht die Tat.
* **Lesart (Zahl der Veranstalter):** § 7 Abs 1 „treten mehrere Personen als Veranstalterin bzw. Veranstalter auf“ nimmt das Modell als eine Zahl.
* Nicht modelliert: Ausschluss juristischer Personen und Personengesellschaften (§ 6 Abs 5), Ausland (§ 6 Abs 4), Wechsel und Umgründung (§ 6 Abs 6 und 7), Anzeige und Prüfung der Geschäftsführerin (§ 7 Abs 2
  bis 4), Ausschließung, Entziehung und Widerruf (§ 8), Nachsicht wegen Insolvenz (§ 9 Abs 2), Fortführungsrecht (§ 10), den
  Katalog der Verbrechen (die Eigenschaft ist eine Eingabe), die Tilgung (ein Eingabewert; siehe `TilgG`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 9 Wr. VG | `strafenGrund`, `unzuverlaessigW`, `geschaeftsfuehrer_noetig_gdw`

namespace AustrianLawLean.WrVG.Zuverlaessigkeit

open Grundlagen Datum
open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Strafausmaß einer Freiheitsstrafe in Monaten und weiteren Tagen (Lesart, siehe Dateikopf). -/
structure Freiheitsstrafe where
  /-- ganze Monate -/
  monate : Nat
  /-- weitere Tage -/
  tage : Nat
  deriving DecidableEq, Repr

/-- **§ 6 Abs 3 Z 1:** Eine Freiheitsstrafe „übersteigt“ drei Monate, wenn sie länger als genau drei Monate ist (Lesart: Monate und
    Tage). -/
def uebersteigtDreiMonate (f : Freiheitsstrafe) : Bool := decide (3 < f.monate) || (decide (f.monate = 3) && decide (0 < f.tage))

/-- Eine gerichtliche Verurteilung (§ 6 Abs 3 Z 1). -/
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
def persoenlichGeeignet (p : Person) : Bool := p.eigenberechtigt && p.wohnsitzEwrOderSchweiz

/-- **§ 6 Abs 3:** Fehlt der natürlichen Person die Zuverlässigkeit? `ja` bei einer Verurteilung nach Z 1, mindestens drei sicher
    schwerwiegenden Übertretungen nach Z 2 oder einer laufenden Insolvenzdatei-Einsicht nach Z 3 (auch wenn Z 2 noch offen ist); `offen`,
    wenn nur Z 2 offen ist; sonst `nein`. -/
def unzuverlaessigW (stichtag : Datum) (vs : List Verurteilung) (bs : List Bestrafung) (p : Person) : Wertung :=
  oder (ofBool (vs.any verurteilungSchliesstAus || p.insolvenzdateiEinsichtLaeuft)) (strafenGrund stichtag bs)

/-- **§ 7 Abs 1 Satz 1 mit § 6 Abs 2 und Abs 3 Z 1 und 2:** Fehlt der Geschäftsführerin oder dem Geschäftsführer die Zuverlässigkeit? § 7 Abs 1
    verlangt von ihr oder ihm nur Z 1 und Z 2, nicht die Insolvenzdatei (Z 3); darum ohne `insolvenzdateiEinsichtLaeuft`. -/
def unzuverlaessigGeschaeftsfuehrerW (stichtag : Datum) (vs : List Verurteilung) (bs : List Bestrafung) : Wertung :=
  oder (ofBool (vs.any verurteilungSchliesstAus)) (strafenGrund stichtag bs)

/-- **§ 7 Abs 1 Satz 1:** Muss die Veranstalterin oder der Veranstalter eine veranstaltungsrechtliche Geschäftsführerin oder einen
    veranstaltungsrechtlichen Geschäftsführer bestellen? Wenn sie oder er nicht eigenberechtigt ist, keinen Wohnsitz im EWR oder in der
    Schweiz hat, keine natürliche Person ist oder mehrere Personen auftreten. -/
def geschaeftsfuehrerNoetig (natuerlichePerson eigenberechtigt wohnsitzEwrOderSchweiz : Bool) (anzahlPersonen : Nat) : Bool :=
  !eigenberechtigt || !wohnsitzEwrOderSchweiz || !natuerlichePerson || decide (2 ≤ anzahlPersonen)

/-- **§ 9 Abs 1 Satz 1 und 2, Abs 3:** Ist die Nachsicht von der mangelnden Zuverlässigkeit nach § 6 Abs 3 Z 1 oder 2 zu erteilen? Nein,
    wenn eine nicht getilgte Verurteilung wegen eines Verbrechens vorliegt (Satz 2) oder andere Ausschlussgründe als die, für die die
    Nachsicht erteilt werden soll, vorliegen (Abs 3); sonst folgt sie der Wertung, ob nach Eigenart der Tat und Persönlichkeit die Begehung
    der gleichen oder einer ähnlichen Straftat nicht zu befürchten ist (Voreinstellung `offen`). -/
def nachsichtZuErteilen (verbrechenNichtGetilgt andereAusschlussgruende : Bool) (keineBefuerchtung : Wertung := .offen) : Wertung :=
  und (ofBool (!verbrechenNichtGetilgt && !andereAusschlussgruende)) keineBefuerchtung

/-! ## Sätze -/

/-- **Satz (§ 7 Abs 1):** Der Geschäftsführer ist genau dann zu bestellen, wenn einer der vier Fälle vorliegt; eine einzelne
    eigenberechtigte natürliche Person mit Wohnsitz im EWR muss keinen bestellen. -/
theorem geschaeftsfuehrer_noetig_gdw (n e w : Bool) (k : Nat) :
    geschaeftsfuehrerNoetig n e w k = true ↔ (e = false ∨ w = false ∨ n = false ∨ 2 ≤ k) := by
  unfold geschaeftsfuehrerNoetig
  cases n <;> cases e <;> cases w <;> simp

/-- **Satz (§ 9 Abs 1 Satz 2):** Mit einer nicht getilgten Verurteilung wegen eines Verbrechens ist die Nachsicht für jede Wertung der
    Persönlichkeit und jeden Stand der übrigen Gründe `nein`. -/
theorem verbrechen_keine_nachsicht (a : Bool) (w : Wertung) : nachsichtZuErteilen true a w = .nein := by
  unfold nachsichtZuErteilen
  simp [und, ofBool]

/-- **Satz (feststehend schlägt offen, Z 1):** Eine Verurteilung nach Z 1 macht den Veranstalter unzuverlässig, gleichgültig, ob die Z 2
    offen ist. -/
theorem verurteilung_feststehend (stichtag : Datum) (vs : List Verurteilung) (bs : List Bestrafung) (p : Person)
    (h : vs.any verurteilungSchliesstAus = true) : unzuverlaessigW stichtag vs bs p = .ja := by
  unfold unzuverlaessigW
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
/-- Beispiel (§ 6 Abs 3 und 9): Verurteilung nach Z 1 und nicht getilgt: unzuverlässig (`ja`); ohne Verurteilung, Bestrafung und
    Insolvenz: zuverlässig (`nein`); die laufende Einsicht in die Insolvenzdatei (Z 3) macht ebenfalls unzuverlässig. Nachsicht: bei
    Verbrechen nein, sonst nach Wertung; andere Ausschlussgründe schließen sie aus. -/
theorem beispiel_unzuverlaessig_und_nachsicht :
    let p : Person := ⟨true, true, false⟩
    unzuverlaessigW ⟨2027, 1, 1⟩ [⟨true, some ⟨6, 0⟩, none, true, true⟩] [] p = .ja ∧
    unzuverlaessigW ⟨2027, 1, 1⟩ [] [] p = .nein ∧
    unzuverlaessigW ⟨2027, 1, 1⟩ [] [] { p with insolvenzdateiEinsichtLaeuft := true } = .ja ∧
    nachsichtZuErteilen false false .ja = .ja ∧ nachsichtZuErteilen false false .nein = .nein ∧
    nachsichtZuErteilen false false = .offen ∧ nachsichtZuErteilen false true .ja = .nein := by decide

/-- Beispiel (§ 7 Abs 1 und § 6 Abs 2): Eine einzelne eigenberechtigte Person im EWR braucht keinen Geschäftsführer; ein Verein
    (juristische Person), zwei Personen, eine nicht eigenberechtigte oder eine Person ohne Wohnsitz im EWR schon. -/
theorem beispiel_geschaeftsfuehrer :
    geschaeftsfuehrerNoetig true true true 1 = false ∧ geschaeftsfuehrerNoetig false true true 1 = true ∧
    geschaeftsfuehrerNoetig true true true 2 = true ∧ geschaeftsfuehrerNoetig true false true 1 = true ∧
    geschaeftsfuehrerNoetig true true false 1 = true ∧
    persoenlichGeeignet ⟨true, true, false⟩ = true ∧ persoenlichGeeignet ⟨true, false, false⟩ = false := by decide

end AustrianLawLean.WrVG.Zuverlaessigkeit
