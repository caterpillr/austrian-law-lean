/-!
# Bundesbeamte: Elektronische Zustellung im Dienst (§§ 275 bis 277c BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. BDG 1979, Gesetzesnummer `10008470`: § 275 (`NOR40250385`),
§ 276 (`NOR40250386`), § 277 (`NOR40250387`), § 277a (`NOR40250388`), § 277b (`NOR40250389`), § 277c (`NOR40250390`).
Der Abschnitt gilt abweichend von § 1 für Dienstbehörden und Personalstellen des Bundes und für Personen in einem Dienst- oder
Rechtsverhältnis nach § 280 Abs 1 Z 1 bis 6; auch für Personen, die nicht Beamte des Bundes sind. Das Zustellgesetz (§ 35
Abs 7) bleibt daneben; siehe `ZustG.ElektronischeZustellung`.

Zitate:
* **§ 277 BDG:** „Zustellungen haben vorrangig elektronisch zu erfolgen. (2) In Fällen, in denen eine elektronische Zustellung
  voraussichtlich gemäß § 277a nicht bewirkt werden kann oder am Tag der Zustellung aus technischen Gründen nicht möglich ist, ist eine
  andere geeignete Zustellart zu wählen.“
* **§ 277a BDG:** „Die elektronische Zustellung mit Zustellnachweis gilt über § 35 Abs. 7 ZustG hinaus als nicht bewirkt, wenn sich ergibt,
  dass die Empfängerin oder der Empfänger von den elektronischen Verständigungen zwar Kenntnis hatte, aber 1. während der Abholfrist vom
  Dienst abwesend war, doch wird die Zustellung an dem der Rückkehr in den Dienst folgenden Tag innerhalb der Abholfrist wirksam, an dem das
  Dokument abgeholt werden könnte; 2. während der Abholfrist die Abholung aus technischen Gründen nicht möglich ist, doch wird die
  Zustellung mit dem Zeitpunkt, an dem die Abholung wieder technisch möglich ist, wirksam, sofern dieser innerhalb der Abholfrist liegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu diesen Paragrafen wurde keine Rechtsprechung abgefragt. Zu § 35 Abs 7 ZustG siehe `ZustG.ElektronischeZustellung`.

## Spannungen

### § 277a Z 1 BDG: Abwesenheit während eines Teils der Abholfrist

**Art:** Wortlaut.

**Wortlaut:** „während der Abholfrist vom Dienst abwesend war“ sagt nicht, ob die ganze Frist gemeint ist oder ein Teil; der
Nachsatz rechnet mit der Rückkehr innerhalb der Frist.

**Modell:** Die Eingabe ist die Abwesenheit im Sinne der Z 1; wer zurückkommt, ist mit dem Tag nach der Rückkehr gemeint.

## Befunde

* **Abwesenheit hindert die Zustellung (`bdg_zustellung_bei_abwesenheit`):** Wer während der Abholfrist vom Dienst abwesend war, bekommt die
  elektronische Zustellung mit Zustellnachweis frühestens am Tag nach der Rückkehr; kommt er erst nach Ablauf der Frist zurück, ist nicht
  zugestellt.

**Annahmen:** Tage sind Tageszahlen. Ob jemand Kenntnis von der Verständigung hatte, ist Eingabe; ohne Kenntnis gilt § 35 Abs 7 ZustG.

**Mutation:** Alle gültigen Mutanten sind getötet.

## Nicht modelliert

@nicht-modelliert p277b/t1: technische Anbindung des Anzeigemoduls auf den Serviceplattformen, keine Rechtsfolge für Einzelne
@nicht-modelliert p277c/t1: zusätzliche Angaben in der Verständigung; Rechtsfolge eines Fehlens nennt der Text nicht

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 275 bis 277c BDG (elektronische Zustellung im Dienst, Nichtbewirkung bei Abwesenheit oder Technik) | `bdg_zustellung_bei_abwesenheit`, `bdg_zustellung_bei_technik`, `bdg_zustellweg_dienst`

namespace AustrianLawLean.BDG.ZustellungDienst

/-- § 275: Hat diese Stelle oder Person an der elektronischen Zustellung im Dienst teilzunehmen (Satz 2: nach Maßgabe der
    technischen Voraussetzungen)? `dienstOderRechtsverhaeltnis` meint ein Dienst- oder Rechtsverhältnis nach
    § 280 Abs 1 Z 1 bis 6, `behoerdeOderPersonalstelle` eine Dienstbehörde oder Personalstelle des Bundes.

    @key p275/t1/satz1, p275/t1/satz2 -/
def erfasst (behoerdeOderPersonalstelle dienstOderRechtsverhaeltnis technischMoeglich : Bool) : Bool :=
  (behoerdeOderPersonalstelle || dienstOderRechtsverhaeltnis) && technischMoeglich

/-- Anmeldung im Teilnehmerverzeichnis (§ 28b ZustG). -/
inductive Anmeldung where
  /-- Neu angelegt, gilt als angemeldet, elektronische Zustellung nur in dienstlichen Angelegenheiten. -/
  | nurDienstlich
  /-- Schon angemeldet: Vermerk der Teilnahme an der Zustellung dieses Abschnittes. -/
  | vermerk
  deriving DecidableEq, Repr

/-- § 276 Abs 2 und 3: Was mit der Anmeldung geschieht.

    @key p276/abs2/satz1, p276/abs2/satz2, p276/abs2/satz3, p276/abs3 -/
def anmeldung (schonAngemeldet : Bool) : Anmeldung := if schonAngemeldet then .vermerk else .nurDienstlich

/-- § 276 Abs 1: Die Daten, die die Bundeskanzlerin oder der Bundeskanzler übermittelt. -/
inductive Datum_ where
  /-- Vor- und Nachname. -/
  | name
  /-- Geburtsdatum. -/
  | geburtsdatum
  /-- Dienstlich hinterlegte elektronische Adresse. -/
  | adresse
  /-- Bereichsspezifisches Personenkennzeichen (§ 280a Abs 1). -/
  | bpk
  /-- Alles andere. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 276 Abs 1 und 4: Ist dieses Datum an das Teilnehmerverzeichnis zu übermitteln?
    @key p276/abs1/satz1, p276/abs1/z1, p276/abs1/z2, p276/abs1/z3, p276/abs1/z4, p276/abs4 -/
def zuUebermitteln : Datum_ → Bool
  | .sonstiges => false
  | _ => true

/-- § 277: Welcher Zustellweg? Elektronisch vorrangig; ist sie voraussichtlich nicht bewirkbar (§ 277a) oder am Zustelltag aus
    technischen Gründen nicht möglich, eine andere geeignete Zustellart.

    @key p277/abs1, p277/abs2 -/
def elektronisch (voraussichtlichNichtBewirkbar technischNichtMoeglich : Bool) : Bool :=
  !(voraussichtlichNichtBewirkbar || technischNichtMoeglich)

/-- Wirkung der elektronischen Zustellung mit Zustellnachweis nach § 277a. -/
inductive Wirkung where
  /-- § 277a greift nicht (kein Zustellnachweis, keine Kenntnis, weder Abwesenheit noch Technik). -/
  | unberuehrt
  /-- Gilt als nicht bewirkt. -/
  | nichtBewirkt
  /-- Wird an diesem Tag wirksam. -/
  | wirksamAm (tag : Nat)
  /-- Nicht eindeutig (beide Ziffern zugleich, oder am Tag nach der Rückkehr ist keine Abholung möglich). -/
  | offen
  deriving DecidableEq, Repr

/-- § 277a Z 1: Wirkung bei Abwesenheit vom Dienst während der Abholfrist. `rueckkehr` ist der Tag der Rückkehr (`none`: noch nicht),
    `ende` der letzte Tag der Abholfrist, `abholbar` ob das Dokument am Tag nach der Rückkehr abgeholt werden könnte.

    @key p277a/t1/satz1, p277a/z1 -/
def beiAbwesenheit (rueckkehr : Option Nat) (ende : Nat) (abholbar : Bool) : Wirkung :=
  match rueckkehr with
  | none => .nichtBewirkt
  | some r => if r + 1 ≤ ende then (if abholbar then .wirksamAm (r + 1) else .offen) else .nichtBewirkt

/-- § 277a Z 2: Wirkung bei technischer Unmöglichkeit der Abholung. `wiederMoeglich` ist der Tag, an dem die Abholung wieder möglich ist.

    @key p277a/z2 -/
def beiTechnik (wiederMoeglich : Option Nat) (ende : Nat) : Wirkung :=
  match wiederMoeglich with
  | none => .nichtBewirkt
  | some w => if w ≤ ende then .wirksamAm w else .nichtBewirkt

/-- § 277a: Die elektronische Zustellung mit Zustellnachweis. Ohne Kenntnis von der Verständigung gilt § 35 Abs 7 ZustG, nicht § 277a.

    @key p277a/t1/satz1 -/
def zustellung277a (mitZustellnachweis kenntnis abwesend : Bool) (rueckkehr : Option Nat) (abholbarNachRueckkehr : Bool)
    (technischNichtMoeglich : Bool) (wiederMoeglich : Option Nat) (ende : Nat) : Wirkung :=
  if !mitZustellnachweis || !kenntnis then .unberuehrt
  else if abwesend && technischNichtMoeglich then .offen
  else if abwesend then beiAbwesenheit rueckkehr ende abholbarNachRueckkehr
  else if technischNichtMoeglich then beiTechnik wiederMoeglich ende
  else .unberuehrt

/-- Beispiele (Abholfrist bis Tag 114): Rückkehr am Tag 100, wirksam am 101; Rückkehr am Tag 113, wirksam am 114; am Tag 114 nicht
    mehr; ohne Rückkehr nicht; ohne Abholmöglichkeit offen; ohne Zustellnachweis oder Kenntnis unberührt. -/
theorem bdg_zustellung_bei_abwesenheit :
    zustellung277a true true true (some 100) true false none 114 = .wirksamAm 101 ∧
    zustellung277a true true true (some 113) true false none 114 = .wirksamAm 114 ∧
    zustellung277a true true true (some 114) true false none 114 = .nichtBewirkt ∧
    zustellung277a true true true none true false none 114 = .nichtBewirkt ∧
    zustellung277a true true true (some 100) false false none 114 = .offen ∧
    zustellung277a false true true (some 100) true false none 114 = .unberuehrt ∧
    zustellung277a true false true (some 100) true false none 114 = .unberuehrt := by decide

/-- Beispiele zur Technik: wieder möglich am letzten Tag wirkt, danach nicht; beides zugleich offen; keines unberührt. -/
theorem bdg_zustellung_bei_technik :
    zustellung277a true true false none true true (some 114) 114 = .wirksamAm 114 ∧
    zustellung277a true true false none true true (some 115) 114 = .nichtBewirkt ∧
    zustellung277a true true false none true true none 114 = .nichtBewirkt ∧
    zustellung277a true true true (some 100) true true (some 105) 114 = .offen ∧
    zustellung277a true true false none true false none 114 = .unberuehrt := by decide

/-- Beispiele zum Anwendungsbereich und zum Weg. -/
theorem bdg_zustellweg_dienst :
    erfasst false true true = true ∧ erfasst true false true = true ∧ erfasst false false true = false ∧
    erfasst false true false = false ∧ anmeldung false = .nurDienstlich ∧ anmeldung true = .vermerk ∧
    zuUebermitteln .name = true ∧ zuUebermitteln .bpk = true ∧ zuUebermitteln .sonstiges = false ∧
    elektronisch false false = true ∧ elektronisch true false = false ∧ elektronisch false true = false := by decide

end AustrianLawLean.BDG.ZustellungDienst
