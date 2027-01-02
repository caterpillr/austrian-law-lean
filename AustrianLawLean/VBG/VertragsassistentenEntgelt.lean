import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VBG.Entlohnung
import AustrianLawLean.VBG.HochschulEntgelt
import AustrianLawLean.VBG.LehramtAltEntgelt

/-!
# Vertragsassistentinnen und -assistenten nach Abschnitt III: Entgelt, Forschungszulage, Dienstzulage, Vergütung, Abfertigung (§§ 54 bis 54f VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`),
§ 54 (`NOR40172483`), § 54a (`NOR40274547`), § 54b (`NOR12112004`), § 54c (`NOR40047731`), § 54e (`NOR40274548`), § 54f (`NOR40033178`).
Die Beträge der §§ 54a und 54e gelten seit 1. Juli 2026; für frühere Tage geben die Betragsfunktionen keine Antwort.

Ergänzend gelesen: § 21 VBG, § 84 Abs 1 bis 3 VBG.

Personenkreis: Vertragsassistentinnen und Vertragsassistenten nach Abschnitt III des VBG (Bund), nicht Assistentinnen und Assistenten nach
Abschnitt IIc, nicht Beamtinnen und Beamte, nicht Angestellte der Universitäten nach dem Kollektivvertrag, nicht Landes- und
Gemeindebedienstete.

Zitate:
* **§ 54 VBG:** „Auf das Monatsentgelt der vollbeschäftigten Vertragsassistentin oder des vollbeschäftigten Vertragsassistenten sind die
  Bestimmungen über das Monatsentgelt der Vertragslehrpersonen der Entlohnungsgruppe l 1 anzuwenden.“
* **§ 54a Abs 2 VBG:** „Die Dienstzulage (Forschungszulage) gemäß Abs. 1 beträgt 10,91% des Gehaltes der Gehaltsstufe 2 der Dienstklasse V der
  Beamten der Allgemeinen Verwaltung.“
* **§ 54a Abs 4 Satz 1 VBG:** „Der Vertragsassistentin oder dem Vertragsassistenten, die oder der eine tatsächliche Verwendungsdauer als
  Vertragsassistentin oder Vertragsassistent 1. von mehr als sechs Jahren bei Vollbeschäftigung oder 2. von mehr als acht Jahren bei
  Teilbeschäftigung aufweist, gebührt eine Dienstzulage, wenn sie oder er das Erfordernis nach § 52 Abs. 2 Z 2 erfüllt.“
* **§ 54f Satz 1 VBG:** „§ 84 Abs. 2 Z 1 ist nicht anzuwenden, wenn die tatsächliche Verwendung als Vertragsassistent ununterbrochen wenigstens vier
  Jahre gedauert hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfragen „VBG §54“, „§54a“ und „§54f“ am 2. Jänner 2027: je 0 Rechtssätze. §§ 54b, 54c und 54e nicht abgefragt. VwGH und VfGH
nicht abgefragt, Entscheidungstexte nicht durchsucht.

## Spannungen

* **§ 54a Abs 4 VBG, Verweis auf das „Erfordernis nach § 52 Abs. 2 Z 2“.** § 52 Abs 2 hat keine Ziffern. Bis 2015 verwies die Bestimmung auf das
  Erfordernis des § 52a Abs 2 Z 2 (Doktorat oder gleichzuwertende Eignung); die Neufassung durch BGBl. I Nr. 164/2015 nennt § 52. Das Modell
  rechnet nicht aus, was gemeint ist: ob das Erfordernis erfüllt ist, ist Eingabe.

## Befunde

* Für die Abfertigung reicht bei vier Jahren ununterbrochener Verwendung auch ein Zeitablauf (`vbg_valt_abfertigung_vier_jahre`).

## Annahmen und Lesarten

* „Tatsächliche Verwendungsdauer“ zählt in ganzen Monaten; „mehr als sechs Jahre“ heißt mehr als 72 Monate. Wechseln Voll- und
  Teilbeschäftigung, ist zwischen den Schwellen offen.
* § 54a Abs 4 Satz 2: Die erhöhte Dienstzulage setzt die Bedingungen des Satzes 1 voraus.
  Gegenlesart: Die Lehrbefugnis allein reicht.
* § 54a Abs 3 Satz 2: Bei höherem Teilbeschäftigungsausmaß steigt die Zulage im Verhältnis zum halben Ausmaß.
* § 54a Abs 4: Die Beträge sind die Beträge für Vollbeschäftigte; für Teilbeschäftigte nennt das Modell keine Zahl, weil § 21 nur das Monatsentgelt
  kürzt.
* Rundung nennt das Gesetz nicht: die Funktionen geben den abgerundeten und den aufgerundeten Cent.

## Nicht modelliert

* @nicht-modelliert p54c/t1/satz1: Verweis auf § 52 des Gehaltsgesetzes 1956 (Abgeltung der Lehrtätigkeit); noch nicht formalisiert.
* @nicht-modelliert p54e/abs2/satz2: Einleitung der Ausnahmezeiten; die drei Ziffern stehen in `Abwesenheit`.
* @nicht-modelliert p54e/abs2/s1/satz2: Verkürzt sich der Ruhenszeitraum durch Zeiträume, die in ihn fallen, werden die Tage wie eine Verlängerung der Monatsfrist gerechnet; die Lage der Tage wird nicht unterschieden.
* @nicht-modelliert p54e/abs4: Vergütung für Zeiträume des Jahres 1999 für vor dem 1. Jänner 2000 beendete Dienstverhältnisse, nur auf Antrag; abgelaufenes Übergangsrecht.

## Mutation

296 von 300 gültigen Mutanten getötet; die Überlebenden ändern Musterwerte (Datum, Monate) ohne Einfluss.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54 bis 54f VBG (Entgelt, Forschungszulage, Dienstzulage, ärztliche Vergütung, Abfertigung der Vertragsassistenz) | `vbg_valt_abfertigung_vier_jahre`, `vbg_valt_dienstzulage_braucht_mehr_als_sechs_jahre`

namespace AustrianLawLean.VBG.VertragsassistentenEntgelt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab diesem Tag gelten die Beträge der §§ 54a und 54e (Fassung seit 1. Juli 2026). -/
def stand2026 : Datum := ⟨2026, 7, 1⟩

/-- Abgerundet und aufgerundet: `z / n` in Cent. -/
def abUndAuf (z n : Nat) : Nat × Nat := (z / n, (z + n - 1) / n)

/-! ## Monatsentgelt (§ 54) -/

/-- § 54: Monatsentgelt in Cent aus dem Monatsentgelt l 1 der Vertragslehrperson derselben Stufe (Eingabe). Vollbeschäftigt: der ganze Betrag;
    nicht vollbeschäftigt: der Teil nach § 21 Abs 1. @key p54/t1 -/
def monatsentgelt (l1Cent teil voll : Nat) : Nat := AustrianLawLean.VBG.Entlohnung.teilentgelt l1Cent teil voll

/-- § 54 mit § 90e Abs 1: Monatsentgelt aus der Tabelle l 1 in der Entlohnungsstufe `stufe`; `none`: diese Stufe gibt es in l 1 nicht.
    @key p54/t1 -/
def monatsentgeltStufe (stufe teil voll : Nat) : Option Nat := (LehramtAltEntgelt.entgelt .l1 stufe).map (monatsentgelt · teil voll)

example : monatsentgeltStufe 1 40 40 = some 347560 ∧ monatsentgeltStufe 2 20 40 = some 179245 ∧ monatsentgeltStufe 18 40 40 = some 765860 ∧
    monatsentgeltStufe 19 40 40 = none := by decide

example : monatsentgelt 400000 40 40 = 400000 ∧ monatsentgelt 400000 20 40 = 200000 ∧ monatsentgelt 400000 30 40 = 300000 := by decide

/-! ## Forschungszulage (§ 54a Abs 1 bis 3) -/

/-- Beschäftigung: vollbeschäftigt oder nicht, mit dem Beschäftigungsausmaß in Prozent. -/
inductive Ausmass
  | voll | teil (prozent : Nat)
  deriving DecidableEq, Repr

/-- § 54a Abs 1 bis 3: Forschungszulage in Cent (abgerundet, aufgerundet) aus dem Gehalt der Stufe 2 der Dienstklasse V (Eingabe). Voll: 10,91 %;
    halbbeschäftigt 1,56 %, bei höherem Teilausmaß im Verhältnis dazu; unter der Hälfte: keine Angabe (§ 51 Abs 4). @key p54a/abs1/satz1
    @key p54a/abs2 @key p54a/abs3/satz1 @key p54a/abs3/satz2 -/
def forschungszulage (gehaltCent : Nat) : Ausmass → Option (Nat × Nat)
  | .voll => some (abUndAuf (gehaltCent * 1091) 10000)
  | .teil p => if 50 ≤ p && p < 100 then some (abUndAuf (gehaltCent * 156 * p) (10000 * 50)) else none

/-- Art einer Mehrleistung. -/
inductive Mehrleistung
  /-- zeitliche Mehrleistung. -/
  | zeitlich
  /-- mengenmäßige Mehrleistung. -/
  | mengenmaessig
  /-- ärztlicher, zahnärztlicher oder tierärztlicher Journal- oder Bereitschaftsdienst und Dienstleistungen in deren Rahmen. -/
  | journalOderBereitschaft
  deriving DecidableEq, Repr

/-- § 54a Abs 1 Satz 2 und Abs 3 Satz 3: Ist die Mehrleistung durch die Forschungszulage abgegolten? Bei Vollbeschäftigten beide Arten, nicht die
    Journal- und Bereitschaftsdienste. Bei Teilbeschäftigten die mengenmäßigen; über zeitliche sagt der Satz nichts (offen).
    @key p54a/abs1/satz2 @key p54a/abs3/satz3 -/
def abgegolten (voll : Bool) : Mehrleistung → Wertung
  | .zeitlich => if voll then .ja else .offen
  | .mengenmaessig => .ja
  | .journalOderBereitschaft => if voll then .nein else .offen

/-- § 54a Abs 1 Satz 3: 71,35 % der Forschungszulage gelten als Abgeltung für zeitliche Mehrleistungen. @key p54a/abs1/satz3 -/
def zeitlicherAnteil (zulageCent : Nat) : Nat × Nat := abUndAuf (zulageCent * 7135) 10000

example : forschungszulage 1000000 .voll = some (109100, 109100) ∧ forschungszulage 1000000 (.teil 50) = some (15600, 15600) ∧
    forschungszulage 1000000 (.teil 75) = some (23400, 23400) ∧ forschungszulage 1000000 (.teil 49) = none ∧
    forschungszulage 1000000 (.teil 100) = none ∧ forschungszulage 100001 .voll = some (10910, 10911) ∧
    forschungszulage 100001 (.teil 60) = some (1872, 1873) ∧ forschungszulage 1000000 (.teil 99) = some (30888, 30888) ∧
    abUndAuf 11 10 = (1, 2) ∧ abUndAuf 20 10 = (2, 2) := by decide

example : abgegolten true .zeitlich = .ja ∧ abgegolten true .mengenmaessig = .ja ∧ abgegolten true .journalOderBereitschaft = .nein ∧
    abgegolten false .zeitlich = .offen ∧ abgegolten false .mengenmaessig = .ja ∧ abgegolten false .journalOderBereitschaft = .offen ∧
    zeitlicherAnteil 10000 = (7135, 7135) ∧ zeitlicherAnteil 100001 = (71350, 71351) := by decide

/-! ## Dienstzulage (§ 54a Abs 4 und 4a) -/

/-- Art der Beschäftigung während der Verwendungsdauer. -/
inductive Verlauf
  | voll | teil | gemischt
  deriving DecidableEq, Repr

/-- § 54a Abs 4 Z 1 und 2: Steht die Dienstzulage zu? `erfordernis`: das Erfordernis, auf das Satz 1 verweist (siehe Spannungen). Verwendungsdauer
    in Monaten als Vertragsassistentin oder -assistent: mehr als 72 bei Voll-, mehr als 96 bei Teilbeschäftigung. Wechseln die Arten, ist
    dazwischen offen. @key p54a/abs4/satz1 @key p54a/abs4/z1 @key p54a/abs4/z2 @key p54a/abs4/s1/satz1 @key p54a/abs3/satz4 -/
def dienstzulageAnspruch (v : Verlauf) (monate : Nat) (erfordernis : Wertung) : Wertung :=
  let dauer : Wertung := match v with
    | .voll => Wertung.ofBool (72 < monate)
    | .teil => Wertung.ofBool (96 < monate)
    | .gemischt => if 96 < monate then .ja else if monate ≤ 72 then .nein else .offen
  dauer.und erfordernis

/-- § 54a Abs 4: Ohne mehr als 72 Monate Verwendung gibt es keine Dienstzulage, auch mit Erfordernis und Vollbeschäftigung. -/
theorem vbg_valt_dienstzulage_braucht_mehr_als_sechs_jahre (v : Verlauf) (m : Nat) (e : Wertung) (h : m ≤ 72) :
    dienstzulageAnspruch v m e = .nein := by
  have h1 : ¬ 72 < m := by omega
  have h2 : ¬ 96 < m := by omega
  cases v <;> cases e <;> simp [dienstzulageAnspruch, Wertung.ofBool, Wertung.und, h, h1, h2]

example : dienstzulageAnspruch .voll 72 .ja = .nein ∧ dienstzulageAnspruch .voll 73 .ja = .ja ∧ dienstzulageAnspruch .teil 96 .ja = .nein ∧
    dienstzulageAnspruch .teil 97 .ja = .ja ∧ dienstzulageAnspruch .gemischt 72 .ja = .nein ∧ dienstzulageAnspruch .gemischt 73 .ja = .offen ∧
    dienstzulageAnspruch .gemischt 96 .ja = .offen ∧ dienstzulageAnspruch .gemischt 97 .ja = .ja ∧
    dienstzulageAnspruch .voll 100 .nein = .nein ∧ dienstzulageAnspruch .voll 100 .offen = .offen := by decide

/-- § 54a Abs 4 Satz 3: Dienstzulage in Cent je Entlohnungsstufe 1 bis 19, ohne und mit Lehrbefugnis. -/
def tabelleAbs4 : List (Nat × Nat) :=
  [(10980, 39020), (15320, 54460), (25870, 65860), (26860, 66460), (26570, 66310), (26300, 66730), (27160, 66600), (27010, 65430),
   (25130, 65310), (26860, 67010), (26860, 67010), (26860, 67480), (26730, 67330), (28030, 59820), (25420, 63550), (12730, 88850),
   (50830, 126990), (50830, 126990), (50830, 126990)]

/-- § 54a Abs 4a: Beträge für nach § 94a Abs 1 Übergeleitete bis zum Erreichen der Zielstufe, Stufen 1 bis 19. -/
def tabelleAbs4a : List (Nat × Nat) :=
  [(11860, 50710), (25550, 65730), (26860, 66600), (26860, 66180), (26000, 66730), (27010, 66890), (27760, 65610), (24530, 64720),
   (26860, 67010), (26860, 67010), (26860, 66730), (26860, 69770), (26000, 59930), (33940, 59360), (0, 76130), (50830, 126990),
   (50830, 126990), (50830, 126990), (50830, 126990)]

/-- § 54a Abs 4 und 4a: Betrag der Dienstzulage in Cent am Tag `tag` für die Entlohnungsstufe `stufe`. `lehrbefugnis`: Lehrbefugnis als
    Universitätsdozentin oder -dozent oder gleichzuwertende Befähigung (erhöhte Zulage); `uebergeleitetVorZielstufe`: nach § 94a Abs 1
    übergeleitet und die Zielstufe noch nicht erreicht. `none`: andere Stufe oder vor dem 1. Juli 2026.
    @key p54a/abs4/s1/satz2 @key p54a/abs4/s1/satz3 @key p54a/abs4a -/
def dienstzulage (tag : Datum) (stufe : Nat) (lehrbefugnis uebergeleitetVorZielstufe : Bool) : Option Nat :=
  if Datum.lt tag stand2026 || stufe == 0 then none
  else ((if uebergeleitetVorZielstufe then tabelleAbs4a else tabelleAbs4)[stufe - 1]?).map
    (fun z => if lehrbefugnis then z.2 else z.1)

example : dienstzulage ⟨2027, 1, 1⟩ 1 false false = some 10980 ∧ dienstzulage ⟨2027, 1, 1⟩ 1 true false = some 39020 ∧
    dienstzulage ⟨2027, 1, 1⟩ 1 false true = some 11860 ∧ dienstzulage ⟨2027, 1, 1⟩ 1 true true = some 50710 ∧
    dienstzulage ⟨2027, 1, 1⟩ 15 false true = some 0 ∧ dienstzulage ⟨2027, 1, 1⟩ 15 true true = some 76130 ∧
    dienstzulage ⟨2027, 1, 1⟩ 19 true false = some 126990 ∧ dienstzulage ⟨2027, 1, 1⟩ 20 true false = none ∧
    dienstzulage ⟨2027, 1, 1⟩ 0 true false = none ∧ dienstzulage ⟨2026, 6, 30⟩ 1 false false = none ∧
    dienstzulage ⟨2026, 7, 1⟩ 1 false false = some 10980 ∧ tabelleAbs4.length = 19 ∧ tabelleAbs4a.length = 19 := by decide +kernel

/-- Spaltensummen beider Tabellen (aus der Kundmachung nachgerechnet). -/
example : (tabelleAbs4.map (·.1)).sum = 537180 ∧ (tabelleAbs4.map (·.2)).sum = 1418200 ∧ (tabelleAbs4a.map (·.1)).sum = 567130 ∧
    (tabelleAbs4a.map (·.2)).sum = 1487070 := by decide

/-! ## Aufwandsentschädigung und Lehrabgeltung (§§ 54b, 54c) -/

/-- § 54b: Aufwandsentschädigung in Cent (abgerundet, aufgerundet): 3,50 % (voll) oder 1,75 % (teil, unabhängig vom Ausmaß) des Gehalts der
    Stufe 2 der Dienstklasse V. @key p54b/t1/satz1 @key p54b/t1/satz2 @key p54b/z1/satz1 @key p54b/z1/satz2 @key p54b/z2/satz1
    @key p54b/z2/satz2 -/
def aufwandsentschaedigung (gehaltCent : Nat) (voll : Bool) : Nat × Nat :=
  abUndAuf (gehaltCent * (if voll then 350 else 175)) 10000

/-- § 54c Satz 2: § 21 (Teil nach der Arbeitszeit) gilt nicht für die Abgeltung der Lehrtätigkeit. Für andere Leistungen sagt der Satz nichts.
    @key p54c/t1/satz2 -/
def paragraf21Anwendbar (lehrabgeltung : Bool) : Wertung := if lehrabgeltung then .nein else .offen

example : aufwandsentschaedigung 100000 true = (3500, 3500) ∧ aufwandsentschaedigung 100000 false = (1750, 1750) ∧
    aufwandsentschaedigung 100001 true = (3500, 3501) ∧ paragraf21Anwendbar true = .nein ∧ paragraf21Anwendbar false = .offen := by decide

/-! ## Ärztliche Vergütung (§ 54e) -/

/-- Voraussetzungen der monatlichen Vergütung. -/
structure Verguetungsfall where
  tag : Datum
  /-- an der Universität in ärztlicher oder zahnärztlicher Verwendung (nicht tierärztlich). -/
  aerztlichOderZahnaerztlich : Bool
  /-- wirkt nach § 155 Abs 5 BDG an den Aufgaben der Krankenanstalt mit. -/
  mitwirkung : Bool
  /-- Anspruch auf Monatsentgelt für den Zeitraum. -/
  entgeltAnspruch : Bool
  /-- Vereinbarung nach § 3 Abs 4 und § 4 KA-AZG wirksam, die die Grenzen voll ausschöpft. -/
  kaAzgVoll : Bool
  ausmass : Ausmass

/-- § 54e Abs 1, Abs 2 Schlussteil Satz 3 und Abs 3: Monatliche Vergütung in Cent (abgerundet, aufgerundet), 557,7 € oder mit KA-AZG-Vereinbarung
    761,3 €, bei Teilbeschäftigung der Anteil. `none`: die Fassung gilt nicht; 0: kein Anspruch. @key p54e/abs1/satz1 @key p54e/abs1/satz2
    @key p54e/abs1/satz3 @key p54e/abs2/s1/satz3 @key p54e/abs3 -/
def verguetung (v : Verguetungsfall) : Option (Nat × Nat) :=
  if Datum.lt v.tag stand2026 then none
  else if !(v.aerztlichOderZahnaerztlich && v.mitwirkung && v.entgeltAnspruch) then some (0, 0)
  else
    let voll := if v.kaAzgVoll then 76130 else 55770
    some (match v.ausmass with
      | .voll => (voll, voll)
      | .teil p => abUndAuf (voll * p) 100)

def verguetungsfallMuster : Verguetungsfall :=
  { tag := ⟨2027, 1, 15⟩, aerztlichOderZahnaerztlich := true, mitwirkung := true, entgeltAnspruch := true, kaAzgVoll := false, ausmass := .voll }

example : verguetung verguetungsfallMuster = some (55770, 55770) ∧
    verguetung { verguetungsfallMuster with kaAzgVoll := true } = some (76130, 76130) ∧
    verguetung { verguetungsfallMuster with ausmass := .teil 50 } = some (27885, 27885) ∧
    verguetung { verguetungsfallMuster with ausmass := .teil 75 } = some (41827, 41828) ∧
    verguetung { verguetungsfallMuster with aerztlichOderZahnaerztlich := false } = some (0, 0) ∧
    verguetung { verguetungsfallMuster with mitwirkung := false } = some (0, 0) ∧
    verguetung { verguetungsfallMuster with entgeltAnspruch := false } = some (0, 0) ∧
    verguetung { verguetungsfallMuster with tag := ⟨2026, 6, 30⟩ } = none ∧
    verguetung { verguetungsfallMuster with tag := ⟨2026, 7, 1⟩ } = some (55770, 55770) := by decide +kernel

/-- § 54e Abs 2 Z 1 bis 3: Zeiträume, die bei der Monatsfrist außer Betracht bleiben. -/
inductive Abwesenheit
  | urlaubMitEntgelt | freistellung160 | dienstunfall | andere
  deriving DecidableEq, Repr

/-- § 54e Abs 2 Z 1 bis 3 und Schlussteil Satz 1: Bleiben die Tage außer Betracht? Der Dienstunfall mit den unmittelbar daran anschließenden
    dienstfreien Tagen. @key p54e/abs2/z1 @key p54e/abs2/z2 @key p54e/abs2/z3 @key p54e/abs2/s1/satz1 -/
def bleibtAusserBetracht : Abwesenheit → Bool
  | .urlaubMitEntgelt | .freistellung160 | .dienstunfall => true
  | .andere => false

/-- § 54e Abs 2 Satz 1: Ruhenszeitraum der Vergütung, wenn die Mitwirkung länger als einen Monat unterbleibt: vom Beginn des letzten Tages dieser
    Frist bis zum letzten Tag des Unterbleibens. `ausgenommeneTage`: Tage nach Z 1 bis 3 innerhalb der Abwesenheit. `none`: kein Ruhen.
    @key p54e/abs2/satz1 -/
def ruhenszeitraum (beginn letzterTag : Datum) (ausgenommeneTage : Nat) : Option (Datum × Datum) :=
  AustrianLawLean.VBG.HochschulEntgelt.ruhenszeitraum beginn letzterTag ausgenommeneTage

example : ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 15⟩) ∧
    ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 0 = none ∧ ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 1⟩) ∧
    ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ 10 = some (⟨2027, 4, 10⟩, ⟨2027, 4, 15⟩) ∧
    ruhenszeitraum ⟨2027, 3, 1⟩ ⟨2027, 4, 10⟩ 10 = none ∧ bleibtAusserBetracht .urlaubMitEntgelt = true ∧
    bleibtAusserBetracht .freistellung160 = true ∧ bleibtAusserBetracht .dienstunfall = true ∧ bleibtAusserBetracht .andere = false := by
  decide +kernel

/-! ## Abfertigung (§ 54f) -/

/-- Das befristete Dienstverhältnis eines Vertragsassistenten, das durch Zeitablauf endet. -/
structure Verwendungszeit where
  /-- tatsächliche Verwendung als Vertragsassistent in Monaten ohne die Unterbrechungen. -/
  monate : Nat
  /-- Unterbrechungen in Monaten. -/
  unterbrechungsmonate : Nat
  /-- alle Unterbrechungen nur, weil eine entsprechende Planstelle vorübergehend fehlte. -/
  nurWegenPlanstelle : Bool

/-- § 54f Satz 1 bis 3: Hat die tatsächliche Verwendung ununterbrochen wenigstens vier Jahre gedauert? Unterbrechungen bis insgesamt drei Monate
    wegen fehlender Planstelle unterbrechen nicht, zählen aber nicht mit. @key p54f/t1/satz1 @key p54f/t1/satz2 @key p54f/t1/satz3 -/
def vierJahreUnunterbrochen (v : Verwendungszeit) : Bool :=
  (v.unterbrechungsmonate == 0 || (v.nurWegenPlanstelle && v.unterbrechungsmonate ≤ 3)) && decide (48 ≤ v.monate)

/-- § 54f Satz 1 mit § 84 Abs 2 Z 1: Schließt der Zeitablauf die Abfertigung aus? Bei vier Jahren ununterbrochener Verwendung nicht; sonst gilt
    § 84 Abs 2 Z 1 (Ausschluss, außer das Dienstverhältnis diente der Vertretung). Die übrigen Voraussetzungen des § 84 sind nicht geprüft.
    @key p54f/t1/satz1 -/
def zeitablaufSchliesstAus (v : Verwendungszeit) (vertretung : Bool) : Bool := !vierJahreUnunterbrochen v && !vertretung

def verwendungMuster : Verwendungszeit := { monate := 48, unterbrechungsmonate := 0, nurWegenPlanstelle := false }

/-- § 54f: Nach 48 Monaten ununterbrochener Verwendung schließt auch der Zeitablauf die Abfertigung nicht aus. -/
theorem vbg_valt_abfertigung_vier_jahre (n : Nat) (h : 48 ≤ n) (vertretung : Bool) :
    zeitablaufSchliesstAus ⟨n, 0, false⟩ vertretung = false := by
  have h1 : decide (48 ≤ n) = true := decide_eq_true h
  simp [zeitablaufSchliesstAus, vierJahreUnunterbrochen, h1]

example : zeitablaufSchliesstAus verwendungMuster false = false ∧ zeitablaufSchliesstAus { verwendungMuster with monate := 47 } false = true ∧
    zeitablaufSchliesstAus { verwendungMuster with monate := 47 } true = false ∧
    zeitablaufSchliesstAus { verwendungMuster with unterbrechungsmonate := 3, nurWegenPlanstelle := true } false = false ∧
    zeitablaufSchliesstAus { verwendungMuster with unterbrechungsmonate := 4, nurWegenPlanstelle := true } false = true ∧
    zeitablaufSchliesstAus { verwendungMuster with unterbrechungsmonate := 1 } false = true ∧
    zeitablaufSchliesstAus ⟨48, 0, false⟩ false = false := by decide

/-- § 54f Satz 4: Vereinbarung über die Abfertigung bei einverständlicher Auflösung nur, wenn nach den Voraussetzungen des § 84 Abs 3 aufgelöst
    wurde und das Dienstverhältnis wenigstens vier Jahre gedauert hat. Sind beide erfüllt, folgt noch keine Vereinbarung (offen).
    @key p54f/t1/satz4 -/
def vereinbarungZulaessig (voraussetzungenNach84Abs3 : Bool) (dienstverhaeltnisMonate : Nat) : Wertung :=
  if voraussetzungenNach84Abs3 && decide (48 ≤ dienstverhaeltnisMonate) then .offen else .nein

example : vereinbarungZulaessig true 48 = .offen ∧ vereinbarungZulaessig true 47 = .nein ∧ vereinbarungZulaessig false 60 = .nein := by decide

end AustrianLawLean.VBG.VertragsassistentenEntgelt
