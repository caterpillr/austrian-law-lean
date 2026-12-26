import AustrianLawLean.EKEG.Gesellschafter
import AustrianLawLean.IO.ForderungenMitverpflichtete

/-!
# Eigenkapitalersatz: Bürgschaft und Pfand des Gesellschafters, Kontokorrent (§§ 14 bis 16 EKEG)

Fassung: RIS, Eigenkapitalersatz-Gesetz (Gesetzesnummer `20002949`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 14 (`NOR40120153`), § 15 (`NOR40120154`), § 16 (`NOR40045372`), § 17 (`NOR40045373`), § 19 (`NOR40045375`).

* **Bürgen ist wie leihen.** Wer als Gesellschafter mit einem Viertel oder mehr, oder als der, der das Sagen hat, in der Krise für den Bankkredit seiner Firma bürgt, trägt die Last selbst, solange sie nicht saniert ist.
* **Die Bank darf gleich zum Bürgen,** auch wenn im Vertrag steht, dass sie zuerst die Firma klagen muss.
* **Zahlt die Firma den Kredit selbst zurück,** kann sie das Geld vom Bürgen holen. Wer ein Pfand gegeben hat, kann es stattdessen der Firma überlassen.
* **Hat die Bank von der Krise gewusst,** bekommt sie von der Firma nur, was die Sicherheit nicht deckt.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 1 bis 19 EKEG (Justiz, VwGH, VfGH), gelesen als Rechtssätze; dazu in den Entscheidungstexten `'§ 15 EKEG'` (Justiz, 5 Treffer).

* **OGH RS0128982** (ECLI:AT:OGH0002:2013:RS0128982, 9 Ob 41/12p): Wer sich gegenüber dem bürgenden Gesellschafter für dessen Schaden verbürgt hat, muss im Regelfall zahlen, auch wenn der Gesellschafter von der Firma noch nichts verlangen kann.
* **OGH 6 Ob 246/16v** (ECLI:AT:OGH0002:2017:0060OB00246.16V.0130.000), 30. Jänner 2017, Zurückweisung der außerordentlichen Revision: Wer als Gesellschafter von der Gesellschaft Ersatz will, muss beweisen, dass sie wieder saniert ist (`regress`). Ob sie irgendwann vor seiner Zahlung saniert war, zählt nicht. ‚Nicht saniert‘ versteht der OGH in § 15 Abs 1 wie in § 14 Abs 1; die Revision hatte das nicht bekämpft. Das Pfand stammte von 1999; auch nach der früheren Rechtsprechung gab es Ersatz erst, wenn die Gesellschaft wieder kreditwürdig war.
* **LG Klagenfurt 27 Cg 113/11p** (ECLI:AT:LG00729:2012:0270CG00113.11P.0427.000), 27. April 2012, erste Instanz, Rechtsmittel nicht geprüft: Die Ausnahmen des § 3 gelten auch für Sicherheiten. Wer Sicherheit und Kredit schon vor der Krise gegeben hat und die Sicherheit in der Krise stehen lässt, fällt nicht unter § 15.

**Materialien** (124 BlgNR XXII. GP, Erläuterungen, zu §§ 14 bis 16): Erfasst sind alle Sicherheiten, auch Garantie, Schuldbeitritt und Sicherungszession. Bei der Krise nach Kennzahlen muss sie erkennbar gewesen sein (§ 2 Abs 2). Der Dritte muss die Sicherheit nicht erst verwerten. Er kann sofort verlangen, was er beweisbar nicht aus ihr bekommen hätte.

## Befunde

* **Der Bürge zahlt und bekommt nichts zurück** (`ekeg_regress`): Bis zur Sanierung kann er von der Firma keinen Ersatz fordern. Dass sie saniert ist, muss er beweisen. Nach einem Sanierungsplan bekommt er höchstens die Quote.
* **Wissen kostet die Bank** (`ekeg_bank_wusste`): Kannte sie die Krise, muss sie sich an die Sicherheit halten.
* **Zahlt die Firma nur einen Teil, ist oft noch nichts frei** (`ekeg_erstattung_sicherheit`): Erstatten muss der Gesellschafter nur, soweit seine Sicherheit durch die Zahlung frei wurde.
* **Ein Pfand kann man hergeben, eine Bürgschaft nicht** (`ekeg_erstattung_sicherheit`): Nur wer Gegenstände gestellt hat, kann sich durch Überlassen befreien.

## Spannungen

### Nach der Sanierung zahlt die Gesellschaft den Kredit wohl selbst
**Art:** Materialien

**Wortlaut:** § 15 Abs 3 EKEG gibt den Anspruch, wenn die Sicherheit frei geworden ist, weil „die Gesellschaft den Kredit zurückgezahlt hat“ (`NOR40120154`). Wann sie gezahlt hat, sagt er nicht. In Abs 1 und 2 steht dagegen „bis zur Sanierung“ und „vor ihrer Sanierung“.

**Materialien:** 124 BlgNR XXII. GP, zu § 15: Der Anspruch bestehe, ‚wenn sie in der Krise die Schuld aus Eigenem beglichen hat‘.

**Modell:** `erstattungSicherheit` fragt nach der Sicht. Den Unterschied zeigt `ekeg_erstattung_nach_sanierung`.

## Auslegung

* **§ 14 Abs 2:** Zinsen zählen nur dazu, soweit sie im Saldo nicht stehen. Der höchste Tagessaldo ist der höchste während der Sperre.
* **§ 15 Abs 1 Satz 1 mit § 3:** Das Modell nimmt die Ausnahmen des § 3 auch bei Sicherheiten an: Eine Bürgschaft für einen Geldkredit bis 60 Tage ist nicht gesperrt, ebenso eine, die schon vor der Krise bestand. § 15 fragt, ob „eine Kreditgewährung Eigenkapital ersetzend wäre“, und in den Fällen des § 3 wäre sie es nicht. So auch das LG Klagenfurt zur Sicherheit aus der Zeit vor der Krise. Eine Entscheidung des OGH fand sich nicht.
* **§ 15 Abs 1 Satz 1 mit § 13:** Ob das Sanierungsprivileg auch die Sicherheit schützt, ist `offen` (`ekeg_buergschaft_privileg`). Dagegen spricht der Wortlaut: § 13 nennt nur die „neu gewährten Kredite“, und die Ausnahme ist nach den Erläuterungen ‚einschränkend auszulegen‘ (124 BlgNR XXII. GP, S. 19). Dafür spricht, dass § 15 nach einem gedachten Kredit fragt und die Sicherheit nach den Erläuterungen wirtschaftlich ‚im wesentlichen nicht anders zu sehen‘ ist als ein eigener Kredit (S. 20).
* **§ 15 Abs 1 Satz 1, Abs 2, außerhalb der Sperre:** Der Absatz sagt nur, was bis zur Sanierung gilt. Für die Zeit danach und für andere Sicherheiten ist das Ergebnis `nichtGeregelt` oder `none`: Dann zählen der Vertrag und das allgemeine Recht.
* **§ 15 Abs 1 Satz 2:** Für den Ersatz rechnet das Modell wie beim eigenen Kredit (`Eigenkapitalersatz.rueckforderbar`), weil der Text derselbe ist.
* **§ 15 Abs 1 Satz 4, Abs 3 Satz 3:** Die fünf Jahre rechnet das Modell wie bei § 14 Abs 3. Bei Abs 3 gibt es keine Ausnahme für Bösgläubige.
* **§ 15 Abs 3:** Erstattet wird höchstens, was die Gesellschaft gezahlt hat, und nur, ‚soweit die Sicherheit frei geworden ist‘ (Erläuterungen, S. 21). Wie viel frei wurde, ist eine Eingabe.
* **§ 16 Z 2:** Der Abschluss war veröffentlicht oder dem Dritten sonst bekannt.

## Zeitlicher Bereich

Die Verjährung ist für Vorgänge vor dem 1. Jänner 2004 `offen` (§ 18 Abs 1). `ersetzendeSicherheit` hat für Sicherheiten von vor 2004 kein Ergebnis. Die übrigen Funktionen haben kein Datum. Ihre Eingabe `ersetzend` meint das Ergebnis von `ersetzendeSicherheit`; auf ältere Sicherheiten sind sie nicht anzuwenden.

## Nicht modelliert

* @nicht-modelliert p17/t1: Verweise auf andere Gesetze meinen deren geltende Fassung.
* @nicht-modelliert p19/t1: Vollziehung.
* Den Anspruch des Dritten im Insolvenzverfahren (§ 18a IO) rechnet `IO.ForderungenMitverpflichtete`; `vonDerGesellschaft` verwendet dieselbe Funktion für den Ausfall.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 Abs 2, 15, 16, 17, 19 EKEG, OGH RS0128982, 6 Ob 246/16v (Bürgschaft und Pfand des Gesellschafters in der Krise, Zugriff des Dritten, Ersatz, Freistellung, Erstattung, Kenntnis des Dritten, Kontokorrent) | `ekeg_kontokorrent`, `ekeg_buergschaft`, `ekeg_buergschaft_kurz`, `ekeg_buergschaft_privileg`, `ekeg_zugriff`, `ekeg_regress`, `ekeg_regress_hoechstens`, `ekeg_regress_verjaehrung`, `ekeg_freistellung`, `ekeg_erstattung_sicherheit`, `ekeg_erstattung_nach_sanierung`, `ekeg_bank_wusste`, `ekeg_subbuerge`

namespace AustrianLawLean.EKEG.Sicherheiten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.EKEG.Eigenkapitalersatz (Gesellschaftsart Kreditart Gesellschaftslage Erkennbarkeit kurzVerjaehrt rueckforderbar rueckerstattung)
open AustrianLawLean.EKEG.Gesellschafter (ersetztEigenkapital)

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

/-- **§ 15 Abs 1 Satz 1:** Ersetzt die Sicherheit Eigenkapital? Ein erfasster Gesellschafter hat sie an einem Tag gegeben, an dem sein eigener Kredit Eigenkapital ersetzt hätte. `k`: Art und Dauer des besicherten Kredits. `schonVorDerKrise`: Er hat die Sicherheit schon vor der Krise gegeben und in der Krise nur stehen gelassen. Beides rechnet das Modell wie beim Kredit (§ 3, Lesart). Wäre ein Kredit durch § 13 geschützt (`privileg`), ist es bei der Sicherheit `offen`. Sicherheit von vor dem 1. Jänner 2004: kein Ergebnis (§ 18 Abs 1).
    * @key p15/abs1/satz1
    * @key p18/abs1/satz2 -/
def ersetzendeSicherheit (gegeben : Datum) (a : Gesellschaftsart) (gesellschafter : Wertung) (k : Kreditart) (schonVorDerKrise : Bool) (g : Gesellschaftslage) (e : Erkennbarkeit) (eigenmittelregelVerletzt : Option Bool) (privileg : Wertung) : Option Wertung :=
  (ersetztEigenkapital gegeben a gesellschafter k schonVorDerKrise g e eigenmittelregelVerletzt .nein).map fun w => w.und (if privileg = .nein then .ja else .offen)

/-- **§ 15 Abs 1 Satz 1:** Darf der Dritte gleich auf die Sicherheit greifen, ohne zuerst gegen die Gesellschaft vorzugehen, auch wenn etwas anderes vereinbart ist? Bis zur Sanierung ja. `nichtGeregelt` heißt: nicht nach § 15. Dann zählen der Vertrag und das allgemeine Recht.
    * @key p15/abs1/satz1 -/
def direktZugreifen (ersetzend : Wertung) (saniert : Bool) : Ausgang :=
  if saniert then .nichtGeregelt else .ausWertung ersetzend

/-- Was bei einer Sicherheit, die Eigenkapital ersetzt, von der bezahlten Schuld zurückverlangt werden darf. Eine Quote über 1000 Promille gibt es nicht: kein Ergebnis. -/
def regressBis (ersetzend saniert : Bool) (planQuotePromille : Option Nat) (bezahlt : Nat) : Option Nat :=
  if planQuotePromille.any (fun q => decide (1000 < q)) then none else some (rueckforderbar ersetzend saniert planQuotePromille bezahlt)

/-- **§ 15 Abs 1 Satz 2, OGH 6 Ob 246/16v:** Wie viel kann der Gesellschafter von der Gesellschaft verlangen, nachdem er ihre Schuld bezahlt hat? Bis zur Sanierung nichts, nach einem bestätigten Sanierungsplan nur die Quote (in Promille). Die Sanierung muss er beweisen: Bleibt sie `offen`, bekommt er nichts.
    * @key p15/abs1/satz2 -/
def regress (ersetzend : Bool) (saniert : Wertung) (planQuotePromille : Option Nat) (bezahlt : Nat) : Option Nat := regressBis ersetzend (saniert = .ja) planQuotePromille bezahlt

/-- **§ 15 Abs 1 Satz 3:** Was muss er zurückgeben, wenn die Gesellschaft ihm trotzdem gezahlt hat? Wer hier beweisen muss, ob die Gesellschaft saniert war, sagt 6 Ob 246/16v nicht. Das muss für die Eingabe feststehen.
    * @key p15/abs1/satz3 -/
def regressZurueck (ersetzend saniert : Bool) (planQuotePromille : Option Nat) (bezahlt erhalten : Nat) : Option Nat := (regressBis ersetzend saniert planQuotePromille bezahlt).map (rueckerstattung erhalten)

/-- **§ 15 Abs 1 Satz 4:** Ist die Rückgabe verjährt? Fünf Jahre ab der Zahlung, außer die Gesellschaft beweist, dass er wusste, dass sie nicht erlaubt war.
    * @key p15/abs1/satz4 -/
def regressZurueckVerjaehrt (k : Fristkalender) (zahlung klage : Datum) (kenntnisBewiesen hemmungBehauptet : Bool) : Wertung := kurzVerjaehrt k zahlung klage kenntnisBewiesen hemmungBehauptet

/-- **§ 15 Abs 2:** Der Dritte fordert den Kredit von der Gesellschaft. Welchen Betrag kann sie vom Gesellschafter verlangen, zu zahlen an den Dritten? Vor der Sanierung so viel, wie die Sicherheit reicht. `none`: Abs 2 sagt dazu nichts, weil die Sicherheit nicht Eigenkapital ersetzt oder die Gesellschaft saniert ist.
    * @key p15/abs2 -/
def freistellung (ersetzend saniert : Bool) (gefordert sicherheitReicht : Nat) : Option Nat := if ersetzend && !saniert then some (min gefordert sicherheitReicht) else none

/-- Wonach sich richtet, ob § 15 Abs 3 auch nach der Sanierung gilt. -/
inductive Sicht where
  | wortlaut
  | materialien
  deriving DecidableEq, Repr

/-- **§ 15 Abs 3 Satz 1 und 2:** Die Gesellschaft hat den Kredit selbst zurückgezahlt, ganz oder zum Teil. Wie viel muss der Gesellschafter ihr erstatten? So viel, wie dadurch von seiner Sicherheit frei wurde (`freiGeworden`). Bleibt nach einer Teilzahlung so viel offen, dass die Sicherheit weiter voll haftet, ist das 0. Nichts, wenn er ihr die Gegenstände überlässt, die als Sicherheit gedient haben. Bei einer Bürgschaft geht das nicht. `none`: Die Sicherheit ersetzt kein Eigenkapital, § 15 sagt dazu nichts.
    * @key p15/abs3/satz1
    * @key p15/abs3/satz2 -/
def erstattungSicherheit (s : Sicht) (ersetzend saniertBeiZahlung : Bool) (art : Sicherheit) (zurueckgezahlt freiGeworden : Nat) (gegenstaendeUeberlassen : Bool) : Option Nat :=
  if !ersetzend then none
  else some (if (s = .materialien && saniertBeiZahlung) || (art = .gegenstaende && gegenstaendeUeberlassen) then 0 else min zurueckgezahlt freiGeworden)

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

/-- **§ 16:** Wie viel vom Kredit kann der Dritte von der Gesellschaft verlangen? Musste er von der Krise wissen, bis zur Sanierung nur den Ausfall: was er aus der Sicherheit nicht bekommt oder nicht bekommen hätte. Sonst alles. `ausSicherheit`: was er aus ihr bekommt oder bekommen hätte. Den Ausfall rechnet dieselbe Funktion wie im Insolvenzverfahren (§ 18a IO). Kein Ergebnis, wenn sein Wissen `offen` ist und es darauf ankommt.
    * @key p16/t1 -/
def vonDerGesellschaft (ersetzend saniert : Bool) (wusste : Wertung) (kredit ausSicherheit : Nat) : Option Nat :=
  let ausfall := IO.ForderungenMitverpflichtete.ausfallCent true kredit ausSicherheit
  if !ersetzend || saniert || ausfall == kredit then some kredit
  else match wusste with
    | .ja => some ausfall
    | .nein => some kredit
    | .offen => none

/-! ## Beispiele und Sätze -/

/-- **§ 14 Abs 2:** Das Konto stand während der Sperre höchstens bei 80.000 Euro, jetzt sind 50.000 offen, und 2.000 Euro Zinsen wurden extra gezahlt: 32.000 Euro zurück, egal wie oft hin und her gebucht wurde. -/
theorem ekeg_kontokorrent : kontokorrent 80000 50000 2000 = some 32000 ∧ kontokorrent 80000 80000 0 = some 0 ∧ kontokorrent 80000 80001 0 = none := by
  decide

/-- **§ 15 Abs 1 Satz 1:** Eine Bürgschaft ohne Krise ersetzt kein Eigenkapital. Zeigen nur die Kennzahlen die Krise, muss sie erkennbar gewesen sein. Verletzt eine Bank ihre Eigenmittelregeln, nicht. Für Bürgschaften von vor 2004 gibt es kein Ergebnis. -/
theorem ekeg_buergschaft :
    let buergt := fun a ges g e regel => ersetzendeSicherheit ⟨2026, 3, 2⟩ a ges (.geld 730) false g e regel .nein
    buergt .kapitalgesellschaft .ja ⟨true, false, false, false⟩ ⟨false, false, false⟩ none = some .ja ∧ buergt .kapitalgesellschaft .ja ⟨false, false, false, false⟩ ⟨true, false, false⟩ none = some .nein ∧
    buergt .kapitalgesellschaft .ja ⟨false, false, true, false⟩ ⟨false, false, false⟩ none = some .nein ∧ buergt .kapitalgesellschaft .ja ⟨false, false, true, false⟩ ⟨true, false, false⟩ none = some .ja ∧
    buergt .kapitalgesellschaft .ja ⟨false, false, false, false⟩ ⟨false, false, false⟩ (some true) = some .ja ∧
    buergt .kapitalgesellschaft .nein ⟨true, false, false, false⟩ ⟨false, false, false⟩ none = some .nein ∧ buergt .sonstige .ja ⟨true, false, false, false⟩ ⟨false, false, false⟩ none = some .nein ∧
    ersetzendeSicherheit ⟨2003, 12, 31⟩ .kapitalgesellschaft .ja (.geld 730) false ⟨true, false, false, false⟩ ⟨false, false, false⟩ none .nein = none := by
  decide

/-- **§ 15 Abs 1 Satz 1 mit § 3:** Die Bürgschaft für einen Bankkredit über 60 Tage ist nicht gesperrt, ab 61 Tagen schon. Eine Bürgschaft, die schon vor der Krise bestand, ist es nicht. -/
theorem ekeg_buergschaft_kurz :
    let buergt := fun k vorher => ersetzendeSicherheit ⟨2026, 3, 2⟩ .kapitalgesellschaft .ja k vorher ⟨true, false, false, false⟩ ⟨false, false, false⟩ none .nein
    buergt (.geld 60) false = some .nein ∧ buergt (.geld 61) false = some .ja ∧ buergt (.geld 730) true = some .nein := by
  decide

/-- **§ 13 gegen § 15:** Wer zur Rettung einsteigt, ist mit seinem Kredit geschützt. Ob das auch für seine Bürgschaft gilt, ist `offen`. Ohne die Voraussetzungen des § 13 ist beides gesperrt. -/
theorem ekeg_buergschaft_privileg :
    let kredit := ersetztEigenkapital ⟨2026, 3, 2⟩ .kapitalgesellschaft .ja (.geld 730) false ⟨true, false, false, false⟩ ⟨false, false, false⟩ none
    let buergt := ersetzendeSicherheit ⟨2026, 3, 2⟩ .kapitalgesellschaft .ja (.geld 730) false ⟨true, false, false, false⟩ ⟨false, false, false⟩ none
    kredit .ja = some .nein ∧ buergt .ja = some .offen ∧ buergt .offen = some .offen ∧ kredit .nein = some .ja ∧ buergt .nein = some .ja := by
  decide

/-- **§ 15 Abs 1 Satz 1:** Der Vertrag kann die Bank bis zur Sanierung nicht zuerst zur Firma schicken. Danach, und bei anderen Sicherheiten, sagt § 15 nichts. -/
theorem ekeg_zugriff (w : Wertung) :
    direktZugreifen .ja false = .besteht ∧ direktZugreifen .offen false = .offen ∧ direktZugreifen .nein false = .nichtGeregelt ∧ direktZugreifen w true = .nichtGeregelt := by
  cases w <;> decide

/-- **§ 15 Abs 1 Satz 2 und 3:** Der Bürge hat 100.000 Euro gezahlt. Bis zur Sanierung bekommt er nichts, auch wenn er sie nur nicht beweisen kann. Nach einem Sanierungsplan mit 30 Prozent bekommt er dann 30.000. Hat die Firma ihm zu früh 100.000 gegeben, muss er alles zurückgeben. -/
theorem ekeg_regress :
    regress true .nein none 100000 = some 0 ∧ regress true .offen none 100000 = some 0 ∧ regress true .ja (some 300) 100000 = some 30000 ∧ regress true .ja none 100000 = some 100000 ∧ regress false .nein none 100000 = some 100000 ∧
    regress true .ja (some 1000) 100000 = some 100000 ∧ regress true .ja (some 1001) 100000 = none ∧ regressZurueck true true (some 1001) 100000 100000 = none ∧
    regressZurueck true false none 100000 100000 = some 100000 ∧ regressZurueck true true (some 300) 100000 100000 = some 70000 ∧ regressZurueck true true none 100000 100000 = some 0 ∧ regressZurueck false false none 100000 100000 = some 0 := by
  decide

/-- **§ 15 Abs 1 Satz 2 und 3:** Der Bürge bekommt nie mehr zurück, als er bezahlt hat. -/
theorem ekeg_regress_hoechstens (e : Bool) (s : Wertung) (q : Option Nat) (b x : Nat) (h : regress e s q b = some x) : x ≤ b := by
  unfold regress regressBis at h
  split at h
  · cases h
  · rename_i hq
    cases h
    apply EKEG.Eigenkapitalersatz.rueckforderbar_le
    intro y hy
    subst hy
    simpa using hq

/-- **§ 15 Abs 1 Satz 4, Abs 3 Satz 3:** Zahlung am 10. Juni 2022: einklagbar bis 10. Juni 2027, bei bewiesenem Wissen länger. Für die Erstattung nach Abs 3 hilft Wissen nicht. Zahlung am 10. Juni 2019: wegen des Frühjahrs 2020 bis Montag, 22. Juli 2024. -/
theorem ekeg_regress_verjaehrung :
    regressZurueckVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 10⟩ false false = .nein ∧ regressZurueckVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ false false = .ja ∧ regressZurueckVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ true false = .nein ∧
    regressZurueckVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ false true = .offen ∧ erstattungSicherheitVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 10⟩ false = .nein ∧
    erstattungSicherheitVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ false = .ja ∧ erstattungSicherheitVerjaehrt (argKalender .offen) ⟨2022, 6, 10⟩ ⟨2027, 6, 11⟩ true = .offen ∧
    regressZurueckVerjaehrt (argKalender .offen) ⟨2019, 6, 10⟩ ⟨2024, 7, 22⟩ false false = .nein ∧ erstattungSicherheitVerjaehrt (argKalender .offen) ⟨2019, 6, 10⟩ ⟨2024, 7, 22⟩ false = .nein ∧ erstattungSicherheitVerjaehrt (argKalender .offen) ⟨2019, 6, 10⟩ ⟨2024, 7, 23⟩ false = .ja := by
  decide +kernel

/-- **§ 15 Abs 2:** Die Bank fordert 100.000 Euro von der Firma, die Bürgschaft geht bis 60.000: So viel muss der Bürge der Bank zahlen. Nach der Sanierung sagt Abs 2 nichts mehr. -/
theorem ekeg_freistellung :
    freistellung true false 100000 60000 = some 60000 ∧ freistellung true false 50000 60000 = some 50000 ∧ freistellung true true 100000 60000 = none ∧ freistellung false false 100000 60000 = none := by
  decide

/-- **§ 15 Abs 3:** Die Firma hat den Kredit von 100.000 Euro in der Krise zurückgezahlt. Der Bürge bis 60.000 Euro ist frei und erstattet so viel. Wer eine Maschine verpfändet hat, kann sie stattdessen überlassen. Hat die Firma nur 40.000 gezahlt, haftet der Bürge für die offenen 60.000 weiter: Nichts ist frei, er erstattet nichts. Mehr, als die Firma gezahlt hat, schuldet er nie. -/
theorem ekeg_erstattung_sicherheit (s : Sicht) :
    erstattungSicherheit s true false .persoenlich 100000 60000 false = some 60000 ∧ erstattungSicherheit s true false .persoenlich 100000 60000 true = some 60000 ∧ erstattungSicherheit s true false .gegenstaende 100000 60000 true = some 0 ∧
    erstattungSicherheit s true false .gegenstaende 100000 60000 false = some 60000 ∧ erstattungSicherheit s true false .persoenlich 40000 0 false = some 0 ∧ erstattungSicherheit s true false .persoenlich 40000 60000 false = some 40000 ∧ erstattungSicherheit s false false .persoenlich 100000 60000 false = none := by
  cases s <;> decide

/-- **§ 15 Abs 3:** Zahlt die Firma erst, wenn sie wieder gesund ist, gibt es nach den Erläuterungen keinen Anspruch. Der Wortlaut macht diese Einschränkung nicht. -/
theorem ekeg_erstattung_nach_sanierung : erstattungSicherheit .wortlaut true true .persoenlich 100000 60000 false = some 60000 ∧ erstattungSicherheit .materialien true true .persoenlich 100000 60000 false = some 0 := by
  decide

/-- **§ 16:** Die Bank hat 100.000 Euro geliehen, die Sicherheit deckt 60.000. Wusste sie von der Krise, bekommt sie von der Firma nur 40.000. Nach der Sanierung ist es egal. -/
theorem ekeg_bank_wusste :
    vonDerGesellschaft true false .ja 100000 60000 = some 40000 ∧ vonDerGesellschaft true false .nein 100000 60000 = some 100000 ∧ vonDerGesellschaft true false .offen 100000 60000 = none ∧ vonDerGesellschaft true true .offen 100000 60000 = some 100000 ∧
    vonDerGesellschaft false false .ja 100000 60000 = some 100000 ∧ vonDerGesellschaft true false .offen 100000 0 = some 100000 ∧ vonDerGesellschaft true false .ja 100000 120000 = some 0 ∧
    dritterWusste .ja .nein .nein .nein = .ja ∧ dritterWusste .nein .ja .ja .ja = .ja ∧ dritterWusste .nein .ja .ja .nein = .nein ∧ dritterWusste .nein .ja .nein .ja = .nein ∧ dritterWusste .nein .nein .ja .ja = .nein := by
  decide

/-- **OGH RS0128982:** Der Bürge des Bürgen muss in der Regel zahlen. -/
theorem ekeg_subbuerge : subbuergeBeruftSichAufSperre false = .nein ∧ subbuergeBeruftSichAufSperre true = .offen := by
  decide

end AustrianLawLean.EKEG.Sicherheiten
