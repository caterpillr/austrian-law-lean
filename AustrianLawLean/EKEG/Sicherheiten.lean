import AustrianLawLean.EKEG.Gesellschafter

/-!
# Eigenkapitalersatz: Bürgschaft und Pfand des Gesellschafters, Kontokorrent (§§ 14 bis 16 EKEG)

Fassung: RIS, Eigenkapitalersatz-Gesetz (Gesetzesnummer `20002949`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 14 (`NOR40120153`), § 15 (`NOR40120154`), § 16 (`NOR40045372`), § 17 (`NOR40045373`), § 19 (`NOR40045375`).

* **Bürgen ist wie leihen.** Wer in der Krise für den Bankkredit seiner Firma bürgt, trägt die Last selbst, solange sie nicht saniert ist.
* **Die Bank darf gleich zum Bürgen,** auch wenn im Vertrag steht, dass sie zuerst die Firma klagen muss.
* **Zahlt die Firma den Kredit selbst zurück,** kann sie das Geld vom Bürgen holen. Wer ein Pfand gegeben hat, kann es stattdessen der Firma überlassen.
* **Hat die Bank von der Krise gewusst,** bekommt sie von der Firma nur, was die Sicherheit nicht deckt.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 1 bis 19 EKEG (Justiz, VwGH, VfGH), gelesen als Rechtssätze.

* **OGH RS0128982** (9 Ob 41/12p): Wer sich gegenüber dem bürgenden Gesellschafter für dessen Schaden verbürgt hat, muss im Regelfall zahlen, auch wenn der Gesellschafter von der Firma noch nichts verlangen kann.

**Materialien** (124 BlgNR XXII. GP, Erläuterungen, zu §§ 14 bis 16): Erfasst sind alle Sicherheiten, auch Garantie, Schuldbeitritt und Sicherungszession. Bei der Krise nach Kennzahlen muss sie erkennbar gewesen sein (§ 2 Abs 2). Der Dritte muss die Sicherheit nicht erst verwerten. Er kann sofort verlangen, was er beweisbar nicht aus ihr bekommen hätte.

## Befunde

* **Der Bürge zahlt und bekommt nichts zurück** (`ekeg_regress`): Bis zur Sanierung kann er von der Firma keinen Ersatz fordern. Nach einem Sanierungsplan bekommt er höchstens die Quote.
* **Wissen kostet die Bank** (`ekeg_bank_wusste`): Kannte sie die Krise, muss sie sich an die Sicherheit halten.
* **Ein Pfand kann man hergeben, eine Bürgschaft nicht** (`ekeg_erstattung_sicherheit`): Nur wer Gegenstände gestellt hat, kann sich durch Überlassen befreien.

## Spannungen

### Nach der Sanierung zahlt die Gesellschaft den Kredit wohl selbst
**Art:** Materialien

**Wortlaut:** § 15 Abs 3 EKEG gibt den Anspruch, wenn die Sicherheit frei geworden ist, weil „die Gesellschaft den Kredit zurückgezahlt hat“ (`NOR40120154`). Wann sie gezahlt hat, sagt er nicht. In Abs 1 und 2 steht dagegen „bis zur Sanierung“ und „vor ihrer Sanierung“.

**Materialien:** 124 BlgNR XXII. GP, zu § 15: Der Anspruch bestehe, ‚wenn sie in der Krise die Schuld aus Eigenem beglichen hat‘.

**Modell:** `erstattungSicherheit` fragt nach der Sicht. Den Unterschied zeigt `ekeg_erstattung_nach_sanierung`.

## Auslegung

* **§ 14 Abs 2:** Zinsen zählen nur dazu, soweit sie im Saldo nicht stehen. Der höchste Tagessaldo ist der höchste während der Sperre.
* **§ 15 Abs 1 Satz 1:** § 13 spricht nur von Krediten. Das Modell schützt auch die Sicherheit, weil § 15 fragt, ob ‚eine Kreditgewährung‘ Eigenkapital ersetzend wäre.
* **§ 15 Abs 1 Satz 2:** Für den Ersatz rechnet das Modell wie beim eigenen Kredit (`Eigenkapitalersatz.rueckforderbar`), weil der Text derselbe ist.
* **§ 15 Abs 1 Satz 4, Abs 3 Satz 3:** Die fünf Jahre rechnet das Modell wie bei § 14 Abs 3. Bei Abs 3 gibt es keine Ausnahme für Bösgläubige.
* **§ 15 Abs 3:** Erstattet wird höchstens, was die Gesellschaft gezahlt hat, und nur, soweit die Sicherheit dafür gereicht hätte.
* **§ 16 Z 2:** Der Abschluss war veröffentlicht oder dem Dritten sonst bekannt.

## Zeitlicher Bereich

Die Verjährung ist für Vorgänge vor dem 1. Jänner 2004 `offen` (§ 18 Abs 1). Die übrigen Funktionen haben kein Datum.

## Nicht modelliert

* @nicht-modelliert p17/t1: Verweise auf andere Gesetze meinen deren geltende Fassung.
* @nicht-modelliert p19/t1: Vollziehung.
* Der Anspruch des Dritten im Insolvenzverfahren (§ 18a IO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 Abs 2, 15, 16, 17, 19 EKEG, OGH RS0128982 (Bürgschaft und Pfand des Gesellschafters in der Krise, Zugriff des Dritten, Ersatz, Freistellung, Erstattung, Kenntnis des Dritten, Kontokorrent) | `ekeg_kontokorrent`, `ekeg_buergschaft`, `ekeg_zugriff`, `ekeg_regress`, `ekeg_regress_verjaehrung`, `ekeg_freistellung`, `ekeg_erstattung_sicherheit`, `ekeg_erstattung_nach_sanierung`, `ekeg_bank_wusste`, `ekeg_subbuerge`

namespace AustrianLawLean.EKEG.Sicherheiten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.EKEG.Eigenkapitalersatz (Gesellschaftsart Gesellschaftslage Erkennbarkeit gesellschaftErfasst kriseFuerKredit kurzVerjaehrt rueckforderbar rueckerstattung)

/-! ## Kontokorrent (§ 14 Abs 2) -/

/-- **§ 14 Abs 2:** Wie viel muss der Gesellschafter beim laufenden Konto zurückgeben? Den Abstand zwischen dem höchsten Tagessaldo während der Sperre und dem, was noch offen ist, und Zinsen, die darin nicht stehen. Offener Saldo über dem höchsten: kein Ergebnis.
    * @key p14/abs2 -/
def kontokorrent (hoechsterTagessaldo offenerSaldo zinsenNichtImSaldo : Nat) : Option Nat :=
  if hoechsterTagessaldo < offenerSaldo then none else some (hoechsterTagessaldo - offenerSaldo + zinsenNichtImSaldo)

/-! ## Bürgschaft, Pfand und andere Sicherheiten (§ 15) -/

/-- Welche Sicherheit der Gesellschafter gegeben hat. -/
inductive Sicherheit where
  /-- Bürgschaft, Garantie, Schuldbeitritt. -/
  | persoenlich
  /-- Pfand oder zur Sicherung übereignete Sachen und Rechte. -/
  | gegenstaende
  deriving DecidableEq, Repr

/-- **§ 15 Abs 1 Satz 1:** Ersetzt die Sicherheit Eigenkapital? Ein erfasster Gesellschafter hat sie an einem Tag gegeben, an dem sein eigener Kredit Eigenkapital ersetzt hätte. Wäre dieser durch § 13 geschützt (`privileg`), ist es die Sicherheit auch.
    * @key p15/abs1/satz1 -/
def ersetzendeSicherheit (a : Gesellschaftsart) (gesellschafter : Wertung) (g : Gesellschaftslage) (e : Erkennbarkeit) (privileg : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (gesellschaftErfasst a && kriseFuerKredit g e)) (Wertung.und gesellschafter privileg.nicht)

/-- **§ 15 Abs 1 Satz 1:** Darf der Dritte gleich auf die Sicherheit greifen, ohne zuerst gegen die Gesellschaft vorzugehen? Bis zur Sanierung ja, auch gegen eine Vereinbarung. Sonst kommt es auf den Vertrag an.
    * @key p15/abs1/satz1 -/
def direktZugreifen (ersetzend : Wertung) (saniert : Bool) (vertragErlaubtEs : Wertung) : Wertung :=
  Wertung.oder (Wertung.und ersetzend (Wertung.ofBool (!saniert))) vertragErlaubtEs

/-- **§ 15 Abs 1 Satz 2:** Wie viel kann der Gesellschafter von der Gesellschaft verlangen, nachdem er ihre Schuld bezahlt hat? Bis zur Sanierung nichts, nach einem bestätigten Sanierungsplan nur die Quote (in Promille).
    * @key p15/abs1/satz2 -/
def regress (ersetzend saniert : Bool) (planQuotePromille : Option Nat) (bezahlt : Nat) : Nat := rueckforderbar ersetzend saniert planQuotePromille bezahlt

/-- **§ 15 Abs 1 Satz 3:** Was muss er zurückgeben, wenn die Gesellschaft ihm trotzdem gezahlt hat?
    * @key p15/abs1/satz3 -/
def regressZurueck (ersetzend saniert : Bool) (planQuotePromille : Option Nat) (bezahlt erhalten : Nat) : Nat := rueckerstattung erhalten (regress ersetzend saniert planQuotePromille bezahlt)

/-- **§ 15 Abs 1 Satz 4:** Ist die Rückgabe verjährt? Fünf Jahre ab der Zahlung, außer die Gesellschaft beweist, dass er wusste, dass sie nicht erlaubt war.
    * @key p15/abs1/satz4 -/
def regressZurueckVerjaehrt (k : Fristkalender) (zahlung klage : Datum) (kenntnisBewiesen hemmungBehauptet : Bool) : Wertung := kurzVerjaehrt k zahlung klage kenntnisBewiesen hemmungBehauptet

/-- **§ 15 Abs 2:** Der Dritte fordert den Kredit von der Gesellschaft. Welchen Betrag kann sie vom Gesellschafter verlangen, zu zahlen an den Dritten? Vor der Sanierung so viel, wie die Sicherheit reicht.
    * @key p15/abs2 -/
def freistellung (ersetzend saniert : Bool) (gefordert sicherheitReicht : Nat) : Nat := if ersetzend && !saniert then min gefordert sicherheitReicht else 0

/-- Wonach sich richtet, ob § 15 Abs 3 auch nach der Sanierung gilt. -/
inductive Sicht where
  | wortlaut
  | materialien
  deriving DecidableEq, Repr

/-- **§ 15 Abs 3 Satz 1 und 2:** Die Gesellschaft hat den Kredit selbst zurückgezahlt, und die Sicherheit ist frei. Wie viel muss der Gesellschafter ihr erstatten? Nichts, wenn er ihr die Gegenstände überlässt, die als Sicherheit gedient haben. Bei einer Bürgschaft geht das nicht.
    * @key p15/abs3/satz1
    * @key p15/abs3/satz2 -/
def erstattungSicherheit (s : Sicht) (ersetzend saniertBeiZahlung : Bool) (art : Sicherheit) (zurueckgezahlt sicherheitReicht : Nat) (gegenstaendeUeberlassen : Bool) : Nat :=
  if !ersetzend || (s = .materialien && saniertBeiZahlung) || (art = .gegenstaende && gegenstaendeUeberlassen) then 0 else min zurueckgezahlt sicherheitReicht

/-- **§ 15 Abs 3 Satz 3:** Ist die Erstattung verjährt? Fünf Jahre ab der Rückzahlung des Kredits.
    * @key p15/abs3/satz3 -/
def erstattungSicherheitVerjaehrt (k : Fristkalender) (rueckzahlung klage : Datum) (hemmungBehauptet : Bool) : Wertung := kurzVerjaehrt k rueckzahlung klage false hemmungBehauptet

/-- **OGH RS0128982:** Kann sich ein weiterer Bürge, der dem Gesellschafter für dessen Schaden einsteht, auf die Sperre berufen? Im Regelfall nicht. Haben die beiden etwas anderes vereinbart, ist es `offen`. -/
def subbuergeBeruftSichAufSperre (andersVereinbart : Bool) : Wertung := if andersVereinbart then .offen else .nein

/-! ## Der Dritte und die Gesellschaft (§ 16) -/

/-- **§ 16 Z 1 und 2:** Muss sich der Dritte die Krise entgegenhalten lassen? Er kannte sie, als er den Kredit gab. Oder ein Abschluss, der veröffentlicht oder ihm bekannt war, zeigte beide Kennzahlen: Eigenmittel unter 8 Prozent und Tilgung über 15 Jahre.
    * @key p16/z1
    * @key p16/z2 -/
def dritterWusste (kannteKrise abschlussBekannt quoteUnter8 tilgungUeber15 : Wertung) : Wertung := Wertung.oder kannteKrise (Wertung.und abschlussBekannt (Wertung.und quoteUnter8 tilgungUeber15))

/-- **§ 16:** Wie viel vom Kredit kann der Dritte von der Gesellschaft verlangen? Musste er von der Krise wissen, bis zur Sanierung nur den Ausfall: was er aus der Sicherheit nicht bekommt oder nicht bekommen hätte. Sonst alles. Kein Ergebnis, wenn sein Wissen `offen` ist und es darauf ankommt, oder wenn der Ausfall höher ist als der Kredit.
    * @key p16/t1 -/
def vonDerGesellschaft (ersetzend saniert : Bool) (wusste : Wertung) (kredit ausfall : Nat) : Option Nat :=
  if kredit < ausfall then none
  else if !ersetzend || saniert || ausfall == kredit then some kredit
  else match wusste with
    | .ja => some ausfall
    | .nein => some kredit
    | .offen => none

/-! ## Beispiele und Sätze -/

/-- **§ 14 Abs 2:** Das Konto stand während der Sperre höchstens bei 80.000 Euro, jetzt sind 50.000 offen, und 2.000 Euro Zinsen wurden extra gezahlt: 32.000 Euro zurück, egal wie oft hin und her gebucht wurde. -/
theorem ekeg_kontokorrent : kontokorrent 80000 50000 2000 = some 32000 ∧ kontokorrent 80000 80000 0 = some 0 ∧ kontokorrent 80000 80001 0 = none := by
  decide

/-- **§ 15 Abs 1 Satz 1:** Eine Bürgschaft ohne Krise ersetzt kein Eigenkapital. Zeigen nur die Kennzahlen die Krise, muss sie erkennbar gewesen sein. -/
theorem ekeg_buergschaft :
    ersetzendeSicherheit .kapitalgesellschaft .ja ⟨true, false, false, false⟩ ⟨false, false, false⟩ .nein = .ja ∧ ersetzendeSicherheit .kapitalgesellschaft .ja ⟨false, false, false, false⟩ ⟨true, false, false⟩ .nein = .nein ∧
    ersetzendeSicherheit .kapitalgesellschaft .ja ⟨false, false, true, false⟩ ⟨false, false, false⟩ .nein = .nein ∧ ersetzendeSicherheit .kapitalgesellschaft .ja ⟨false, false, true, false⟩ ⟨true, false, false⟩ .nein = .ja ∧
    ersetzendeSicherheit .kapitalgesellschaft .nein ⟨true, false, false, false⟩ ⟨false, false, false⟩ .nein = .nein ∧ ersetzendeSicherheit .sonstige .ja ⟨true, false, false, false⟩ ⟨false, false, false⟩ .nein = .nein ∧
    ersetzendeSicherheit .kapitalgesellschaft .ja ⟨true, false, false, false⟩ ⟨false, false, false⟩ .ja = .nein := by
  decide

/-- **§ 15 Abs 1 Satz 1:** Der Vertrag kann die Bank bis zur Sanierung nicht zuerst zur Firma schicken. Danach gilt er wieder. -/
theorem ekeg_zugriff :
    direktZugreifen .ja false .nein = .ja ∧ direktZugreifen .ja true .nein = .nein ∧ direktZugreifen .ja true .ja = .ja ∧ direktZugreifen .nein false .nein = .nein ∧ direktZugreifen .offen false .nein = .offen := by
  decide

/-- **§ 15 Abs 1 Satz 2 und 3:** Der Bürge hat 100.000 Euro gezahlt. Bis zur Sanierung bekommt er nichts, nach einem Sanierungsplan mit 30 Prozent 30.000. Hat die Firma ihm zu früh 100.000 gegeben, muss er alles zurückgeben. -/
theorem ekeg_regress :
    regress true false none 100000 = 0 ∧ regress true true (some 300) 100000 = 30000 ∧ regress true true none 100000 = 100000 ∧ regress false false none 100000 = 100000 ∧
    regressZurueck true false none 100000 100000 = 100000 ∧ regressZurueck true true (some 300) 100000 100000 = 70000 ∧ regressZurueck true true none 100000 100000 = 0 ∧ regressZurueck false false none 100000 100000 = 0 := by
  decide

/-- **§ 15 Abs 1 Satz 4, Abs 3 Satz 3:** Zahlung am 10. Juni 2022: einklagbar bis 10. Juni 2027, bei bewiesenem Wissen länger. Für die Erstattung nach Abs 3 hilft Wissen nicht. -/
theorem ekeg_regress_verjaehrung :
    regressZurueckVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 10⟩ false false = .nein ∧ regressZurueckVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ false false = .ja ∧ regressZurueckVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ true false = .nein ∧
    regressZurueckVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ false true = .offen ∧ erstattungSicherheitVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 10⟩ false = .nein ∧
    erstattungSicherheitVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ false = .ja ∧ erstattungSicherheitVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ true = .offen := by
  decide +kernel

/-- **§ 15 Abs 2:** Die Bank fordert 100.000 Euro von der Firma, die Bürgschaft geht bis 60.000: So viel muss der Bürge der Bank zahlen. -/
theorem ekeg_freistellung :
    freistellung true false 100000 60000 = 60000 ∧ freistellung true false 50000 60000 = 50000 ∧ freistellung true true 100000 60000 = 0 ∧ freistellung false false 100000 60000 = 0 := by
  decide

/-- **§ 15 Abs 3:** Die Firma hat den Kredit von 100.000 Euro in der Krise zurückgezahlt. Der Bürge bis 60.000 Euro erstattet so viel. Wer eine Maschine verpfändet hat, kann sie stattdessen überlassen. -/
theorem ekeg_erstattung_sicherheit (s : Sicht) :
    erstattungSicherheit s true false .persoenlich 100000 60000 false = 60000 ∧ erstattungSicherheit s true false .persoenlich 100000 60000 true = 60000 ∧ erstattungSicherheit s true false .gegenstaende 100000 60000 true = 0 ∧
    erstattungSicherheit s true false .gegenstaende 100000 60000 false = 60000 ∧ erstattungSicherheit s true false .persoenlich 40000 60000 false = 40000 ∧ erstattungSicherheit s false false .persoenlich 100000 60000 false = 0 := by
  cases s <;> decide

/-- **§ 15 Abs 3:** Zahlt die Firma erst, wenn sie wieder gesund ist, gibt es nach den Erläuterungen keinen Anspruch. Der Wortlaut macht diese Einschränkung nicht. -/
theorem ekeg_erstattung_nach_sanierung : erstattungSicherheit .wortlaut true true .persoenlich 100000 60000 false = 60000 ∧ erstattungSicherheit .materialien true true .persoenlich 100000 60000 false = 0 := by
  decide

/-- **§ 16:** Die Bank hat 100.000 Euro geliehen, die Sicherheit deckt 60.000. Wusste sie von der Krise, bekommt sie von der Firma nur 40.000. Nach der Sanierung ist es egal. -/
theorem ekeg_bank_wusste :
    vonDerGesellschaft true false .ja 100000 40000 = some 40000 ∧ vonDerGesellschaft true false .nein 100000 40000 = some 100000 ∧ vonDerGesellschaft true false .offen 100000 40000 = none ∧ vonDerGesellschaft true true .offen 100000 40000 = some 100000 ∧
    vonDerGesellschaft false false .ja 100000 40000 = some 100000 ∧ vonDerGesellschaft true false .offen 100000 100000 = some 100000 ∧ vonDerGesellschaft true false .ja 100000 100001 = none ∧
    dritterWusste .ja .nein .nein .nein = .ja ∧ dritterWusste .nein .ja .ja .ja = .ja ∧ dritterWusste .nein .ja .ja .nein = .nein ∧ dritterWusste .nein .ja .nein .ja = .nein ∧ dritterWusste .nein .nein .ja .ja = .nein := by
  decide

/-- **OGH RS0128982:** Der Bürge des Bürgen muss in der Regel zahlen. -/
theorem ekeg_subbuerge : subbuergeBeruftSichAufSperre false = .nein ∧ subbuergeBeruftSichAufSperre true = .offen := by
  decide

end AustrianLawLean.EKEG.Sicherheiten
