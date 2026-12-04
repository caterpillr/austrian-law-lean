import AustrianLawLean.IO.Insolvenzgruende
import AustrianLawLean.URG.Reorganisation

/-!
# Eigenkapital ersetzende Gesellschafterkredite (§§ 1 bis 5, 14 EKEG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. EKEG § 1 (`NOR40045357`), § 2 (`NOR40118815`),
§ 3 (`NOR40045359`), § 4 (`NOR40045360`), § 5 (`NOR40045361`), § 14 (`NOR40120153`).

Zitate:
* **§ 1 EKEG:** „Ein Kredit, den eine Gesellschafterin oder ein Gesellschafter der Gesellschaft in der
  Krise gewährt, ist Eigenkapital ersetzend.“
* **§ 2 Abs 1 EKEG:** „Die Gesellschaft befindet sich in der Krise, wenn sie 1. zahlungsunfähig (§ 66
  IO) oder 2. überschuldet (§ 67 IO) ist oder wenn 3. die Eigenmittelquote (§ 23 URG) der Gesellschaft
  weniger als 8% und die fiktive Schuldentilgungsdauer (§ 24 URG) mehr als 15 Jahre betragen, es sei
  denn, die Gesellschaft bedarf nicht der Reorganisation.“
* **§ 2 Abs 2 EKEG:** „Im Fall des Abs. 1 Z 3 ist ein Kredit nur dann Eigenkapital ersetzend, wenn im
  Zeitpunkt der Gewährung 1. aus dem zuletzt aufgestellten Jahresabschluss ersichtlich ist, dass die
  Eigenmittelquote weniger als 8% und die fiktive Schuldentilgungsdauer mehr als 15 Jahre betragen, oder
  2. dies aus einem rechtzeitig aufgestellten Jahresabschluss ersichtlich wäre oder 3. der Kreditgeber
  weiß oder es für ihn offensichtlich ist, dass ein Jahres- oder Zwischenabschluss dies aufzeigen
  würde.“
* **§ 3 Abs 1 EKEG:** „Ein Kredit im Sinne des § 1 liegt nicht vor, wenn 1. ein Geldkredit für nicht
  mehr als 60 Tage oder 2. ein Waren- oder sonstiger Kredit für nicht mehr als sechs Monate zur
  Verfügung gestellt wird oder 3. ein vor der Krise gewährter Kredit verlängert oder dessen Rückzahlung
  gestundet wird.“
* **§ 3 Abs 2 EKEG:** „Die Frist nach Abs. 1 Z 2 verlängert sich, wenn der Gesellschafter nachweist,
  dass für seine Leistung die Einräumung längerer Zahlungsziele branchenüblich ist.“
* **§ 4 EKEG:** „Gesellschaften im Sinne des § 1 sind 1. Kapitalgesellschaften, 2. Genossenschaften mit
  beschränkter Haftung sowie 3. Personengesellschaften, bei denen kein unbeschränkt haftender
  Gesellschafter eine natürliche Person ist.“
* **§ 5 Abs 1 EKEG** (Auszug): „Gesellschafter im Sinne des § 1 ist, wer 1. an einer Gesellschaft
  kontrollierend oder 2. mit einem Anteil von zumindest 25% beteiligt ist, und zwar bei einer
  Kapitalgesellschaft am Nennkapital“ […] „oder 3. wie ein Gesellschafter, dem die Mehrheit der
  Stimmrechte zusteht, einen beherrschenden Einfluss auf eine Gesellschaft ausübt, selbst wenn er an
  dieser nicht beteiligt ist; kreditvertragstypische Informations- und Einflussrechte und Sicherheiten
  bleiben hiebei außer Betracht.“
* **§ 14 Abs 1 EKEG:** „Der Gesellschafter kann einen Eigenkapital ersetzenden Kredit samt den darauf
  entfallenden Zinsen nicht zurückfordern, solange die Gesellschaft nicht saniert ist und, wenn das
  Insolvenzverfahren nach einem bestätigten Sanierungsplan aufgehoben ist, soweit der
  Rückzahlungsanspruch die Sanierungsplanquote übersteigt; die Gesellschaft ist nicht saniert, solange
  sie zahlungsunfähig oder überschuldet ist oder Reorganisationsbedarf besteht oder einer dieser
  Umstände durch Rückzahlung des Eigenkapital ersetzenden Kredits eintreten würde. Dennoch geleistete
  Zahlungen hat der Gesellschafter der Gesellschaft rückzuerstatten.“
* **§ 14 Abs 3 EKEG:** „Der Rückerstattungsanspruch der Gesellschaft verjährt in fünf Jahren ab Zahlung
  oder sonstiger Befriedigung, wenn sie nicht beweist, dass der Ersatzpflichtige die Widerrechtlichkeit
  der Zahlung kannte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EKEG §14"`, Gericht `Justiz`.
* **OGH RS0133188** (ECLI:AT:OGH0002:2020:RS0133188), im Wortlaut: „Die Rückzahlungssperre des § 14 EKEG
  setzt grundsätzlich voraus, dass der Kreditgeber im Zeitpunkt der Kreditgewährung Gesellschafter iSd
  §§ 5 ff EKEG und damit nach der Wertung des Gesetzes für die Finanzierung der Gesellschaft
  verantwortlich war.“ Das Modell prüft die Gesellschafterstellung deshalb zum Zeitpunkt der Gewährung;
  die Ausnahme für eine unmittelbar vereinbarte Beteiligung ist nicht modelliert.
* **OLG Wien RW0000733** (ECLI:AT:OLG0009:2012:RW0000733, zweitinstanzlich): Beantragt ein Gläubiger
  aufgrund einer Eigenkapital ersetzenden Forderung die Eröffnung, ist diese bei der Beurteilung der
  Zahlungsunfähigkeit nicht zu berücksichtigen (nicht modelliert).
* **OGH RS0132905** zum Sanierungsprivileg des § 13 EKEG (Beteiligungserwerb in der Krise zum Zweck der
  Sanierung; nicht modelliert).

## Befunde

* **Ohne Krise kein Eigenkapitalersatz (`ohne_krise_nie_ersetzend`):** Ein Gesellschafterkredit ist
  nie Eigenkapital ersetzend, wenn die Gesellschaft bei Gewährung weder zahlungsunfähig noch überschuldet
  war noch die Kennzahlen des § 2 Abs 1 Z 3 erfüllte.
* **Kennzahlenkrise nur mit Erkennbarkeit (`kennzahlenkrise_braucht_erkennbarkeit`):** Befindet sich
  die Gesellschaft nur nach den URG-Kennzahlen in der Krise, ist der Kredit nur Eigenkapital ersetzend,
  wenn Abs 2 erfüllt ist (Jahresabschluss, rechtzeitiger Jahresabschluss oder Wissen des Kreditgebers).
* **Kurzkredite sind frei (`beispiele_kreditgewaehrung`):** Ein Geldkredit bis 60 Tage ist keiner im
  Sinn des EKEG, ab dem 61. Tag schon; Warenkredit bis sechs Monate ebenso.
* **Die Rückzahlungssperre (`sperre_ohne_sanierung`, `beispiele_rueckzahlungssperre`):** Solange die
  Gesellschaft nicht saniert ist, kann der Gesellschafter einen Eigenkapital ersetzenden Kredit im Modell
  gar nicht zurückfordern; nach einem bestätigten Sanierungsplan nur bis zur Sanierungsplanquote;
  Eigenkapital ersetzende Kredite werden nach einer echten Sanierung wieder rückzahlbar. Was dennoch
  gezahlt wurde, ist zurückzuerstatten (`rueckerstattung`).
* **Kleine Beteiligungen sind frei (`beteiligung_unter_25_prozent_frei`):** Wer weder kontrolliert noch
  beherrschenden Einfluss hat und unter 25 % hält, ist kein Gesellschafter im Sinn des § 5 Abs 1; mit
  genau 25 % schon (`beteiligung_25_prozent_erfasst`).

**Annahmen:** (1) „Es sei denn, die Gesellschaft bedarf nicht der Reorganisation“ im § 2 Abs 1 Z 3 wird
auf Z 3 bezogen (Parameter `keinReorganisationsbedarf`). (2) Zeiträume in Tagen und Monaten, Anteile in
Promille. (3) Die Auslegung von § 14 Abs 1 („soweit der Rückzahlungsanspruch die Sanierungsplanquote
übersteigt“) ist als Wortlautauslegung modelliert: Nach einem bestätigten Sanierungsplan bleibt der Teil
über der Quote gesperrt, der Teil bis zur Quote ist rückforderbar. Rechtsprechung dazu fand sich in den
abgefragten Rechtssätzen nicht (`ris.py judikatur "EKEG §14"`, drei Treffer, keiner zur Quote). Das
Modell liest die Doppelbedingung des § 14 Abs 1 (nicht saniert; nach Sanierungsplan: soweit über der
Quote) so, dass die Quote die Sperre im Zustand „nicht saniert“ auf den überschießenden Teil
begrenzt und die Sperre mit der Sanierung ganz endet (`rueckforderbar true true (some q) f = f`,
`saniert_hebt_sperre_auf`). Eine strengere Lesart, nach der die Quote auch nach der Sanierung
begrenzt, ist nicht ausgeschlossen. Der Quotenanteil wird abgerundet.

## Nicht modelliert

* Verbundene Unternehmen, Konzern, Treuhandschaft, abgestimmtes Verhalten, stille Gesellschafter und
  Gesellschaftersicherheiten (§§ 6 bis 10, 15), Sanierungsprivileg (§ 13), Rückzahlung von Kontokorrent
  (§ 14 Abs 2), Nutzungsüberlassung und Dienstleistung (§ 3 Abs 3), Verjährung nur ab Zahlung.
* Die Gesellschafterstellung wird als Parameter (`Beteiligung`) beim Zeitpunkt der Gewährung vorgegeben.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EKEG.Eigenkapitalersatz

open AustrianLawLean.IO.Insolvenzgruende AustrianLawLean.URG.Reorganisation

/-! ## Krise (§ 2) -/

/-- Lage der Gesellschaft für die Krise nach § 2 Abs 1. -/
structure Gesellschaftslage where
  /-- Z 1: zahlungsunfähig (§ 66 IO). -/
  zahlungsunfaehig : Bool
  /-- Z 2: überschuldet (§ 67 IO). -/
  ueberschuldet : Bool
  /-- Z 3: Eigenmittelquote unter 8 % und fiktive Schuldentilgungsdauer über 15 Jahre (§§ 23, 24 URG). -/
  kennzahlenErfuellt : Bool
  /-- Z 3 letzter Halbsatz: Die Gesellschaft bedarf nicht der Reorganisation. -/
  keinReorganisationsbedarf : Bool
  deriving DecidableEq, Repr

/-- Die Lage aus den Modulen `Insolvenzgruende` und `Reorganisation` zusammengesetzt (Z 1 bis 3). -/
def lageAus (l : Zahlungslage) (v : Vermoegen) (k : Kennzahlen) (keinBedarf : Bool) :
    Gesellschaftslage :=
  ⟨zahlungsunfaehig l, ueberschuldet v, vermutungReorganisationsbedarf k, keinBedarf⟩

/-- § 2 Abs 1: Krise ist Zahlungsunfähigkeit, Überschuldung oder die URG-Kennzahlen (außer die
    Gesellschaft bedarf nicht der Reorganisation). -/
def krise (g : Gesellschaftslage) : Bool :=
  g.zahlungsunfaehig || g.ueberschuldet || (g.kennzahlenErfuellt && !g.keinReorganisationsbedarf)

/-- § 2 Abs 2: Wodurch die Kennzahlenkrise für den Kreditgeber erkennbar war. -/
structure Erkennbarkeit where
  /-- Z 1: aus dem zuletzt aufgestellten Jahresabschluss ersichtlich. -/
  zuletztAufgestellterAbschluss : Bool
  /-- Z 2: aus einem rechtzeitig aufgestellten Jahresabschluss ersichtlich. -/
  rechtzeitigerAbschluss : Bool
  /-- Z 3: Der Kreditgeber weiß es oder es ist für ihn offensichtlich. -/
  kreditgeberWeiss : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 2: erkennbar, wenn eine der drei Alternativen vorliegt. -/
def erkennbar (e : Erkennbarkeit) : Bool :=
  e.zuletztAufgestellterAbschluss || e.rechtzeitigerAbschluss || e.kreditgeberWeiss

/-- Krise im Sinn des § 1 für die Frage, ob ein Kredit Eigenkapital ersetzend ist: Zahlungsunfähigkeit
    oder Überschuldung genügen, die Kennzahlenkrise nur bei Erkennbarkeit nach Abs 2. -/
def kriseFuerKredit (g : Gesellschaftslage) (e : Erkennbarkeit) : Bool :=
  g.zahlungsunfaehig || g.ueberschuldet ||
    (g.kennzahlenErfuellt && !g.keinReorganisationsbedarf && erkennbar e)

/-- Die Krise für den Kredit setzt die Krise nach § 2 Abs 1 voraus. -/
theorem kriseFuerKredit_impl_krise (g : Gesellschaftslage) (e : Erkennbarkeit)
    (h : kriseFuerKredit g e = true) : krise g = true := by
  obtain ⟨z, u, k, r⟩ := g
  unfold kriseFuerKredit at h
  unfold krise
  cases z <;> cases u <;> cases k <;> cases r <;> simp_all

/-! ## Gesellschaft, Gesellschafter und Kredit (§§ 3 bis 5) -/

/-- Erfasste Gesellschaftsformen (§ 4). -/
inductive Gesellschaftsart where
  /-- Kapitalgesellschaft (GmbH, AG, FlexCo): § 4 Z 1. -/
  | kapitalgesellschaft
  /-- Genossenschaft mit beschränkter Haftung: § 4 Z 2. -/
  | genossenschaftBeschraenkt
  /-- Personengesellschaft ohne unbeschränkt haftende natürliche Person: § 4 Z 3. -/
  | personengesellschaftOhneNatuerlicheVollhafter
  /-- Alle anderen Gesellschaften: vom EKEG nicht erfasst. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 4: Das EKEG erfasst die Gesellschaft. -/
def gesellschaftErfasst (a : Gesellschaftsart) : Bool := a != .sonstige

/-- Beteiligung des Kreditgebers im Zeitpunkt der Kreditgewährung (§ 5 Abs 1, RS0133188). -/
structure Beteiligung where
  /-- § 5 Abs 1 Z 1 und Abs 2: kontrollierende Beteiligung (Stimmenmehrheit u. a.). -/
  kontrollierend : Bool
  /-- Anteil am Nennkapital in Promille (Z 2: zumindest 25 %, also 250 Promille). -/
  anteilPromille : Nat
  /-- § 5 Abs 1 Z 3: beherrschender Einfluss ohne Beteiligung. -/
  beherrschenderEinfluss : Bool
  deriving DecidableEq, Repr

/-- § 5 Abs 1: erfasster Gesellschafter. -/
def gesellschafterErfasst (b : Beteiligung) : Bool :=
  b.kontrollierend || decide (250 ≤ b.anteilPromille) || b.beherrschenderEinfluss

/-- Befund (§ 5 Abs 1): Wer weder kontrolliert noch beherrschenden Einfluss hat und unter 25 % hält,
    ist nicht erfasst. Siehe `beteiligung_25_prozent_erfasst` für die Grenze. -/
theorem beteiligung_unter_25_prozent_frei (b : Beteiligung) (h1 : b.kontrollierend = false)
    (h2 : b.beherrschenderEinfluss = false) (h3 : b.anteilPromille < 250) :
    gesellschafterErfasst b = false := by
  simp [gesellschafterErfasst, h1, h2]
  omega

/-- Grenze (§ 5 Abs 1 Z 2, „zumindest 25%“): Mit genau 25 % (250 Promille) und mit mehr ist der Kreditgeber
    erfasst, mit 24,9 % (249 Promille) ohne Kontrolle und Einfluss nicht. -/
theorem beteiligung_25_prozent_erfasst :
    gesellschafterErfasst ⟨false, 250, false⟩ = true ∧
    gesellschafterErfasst ⟨false, 249, false⟩ = false ∧
    (∀ (b : Beteiligung), 250 ≤ b.anteilPromille → gesellschafterErfasst b = true) := by
  refine ⟨by decide, by decide, ?_⟩
  intro b h
  simp [gesellschafterErfasst, h]

/-- Art des Kredits (§ 3 Abs 1 Z 1 und 2). -/
inductive Kreditart where
  /-- Geldkredit mit Dauer in Tagen. -/
  | geld (tage : Nat)
  /-- Waren- oder sonstiger Kredit mit Dauer in Monaten; `branchenueblich`: Der Gesellschafter weist nach,
      dass längere Zahlungsziele branchenüblich sind und die Dauer sich in diesem Rahmen hält
      (§ 3 Abs 2). -/
  | warenOderSonstiger (monate : Nat) (branchenueblich : Bool)
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Ein Kredit im Sinn des § 1 liegt vor, außer bei Geldkredit bis 60 Tage, Waren- oder
    sonstigem Kredit bis sechs Monate (oder branchenüblich länger) und bei Verlängerung oder
    Stundung eines vor der Krise gewährten Kredits (`vorKriseGewaehrt`). -/
def istKredit (k : Kreditart) (vorKriseGewaehrt : Bool) : Bool :=
  !vorKriseGewaehrt &&
    match k with
    | .geld tage => decide (60 < tage)
    | .warenOderSonstiger monate branchenueblich => decide (6 < monate) && !branchenueblich

/-- Beispiele: Geldkredit 60 Tage frei, 61 Tage nicht; Warenkredit sechs Monate frei, sieben nicht
    (außer branchenüblich); ein vor der Krise gewährter, in der Krise verlängerter Kredit ist keiner. -/
theorem beispiele_kreditgewaehrung :
    istKredit (.geld 60) false = false ∧ istKredit (.geld 61) false = true ∧
    istKredit (.warenOderSonstiger 6 false) false = false ∧
    istKredit (.warenOderSonstiger 7 false) false = true ∧
    istKredit (.warenOderSonstiger 7 true) false = false ∧
    istKredit (.geld 365) true = false := by
  decide

/-- § 1 mit §§ 2 bis 5: Ein Kredit ist Eigenkapital ersetzend, wenn die Gesellschaft erfasst ist, der
    Kreditgeber ein erfasster Gesellschafter ist, ein Kredit im Sinn des § 3 vorliegt und die Gesellschaft
    bei Gewährung in der Krise war (§ 2 Abs 1, bei Kennzahlenkrise mit Abs 2). -/
def ersetzend (a : Gesellschaftsart) (b : Beteiligung) (k : Kreditart) (vorKriseGewaehrt : Bool)
    (g : Gesellschaftslage) (e : Erkennbarkeit) : Bool :=
  gesellschaftErfasst a && gesellschafterErfasst b && istKredit k vorKriseGewaehrt && kriseFuerKredit g e

/-- Befund (§ 1): Ohne Krise bei Gewährung (weder zahlungsunfähig noch überschuldet noch die
    Kennzahlen des § 2 Abs 1 Z 3) ist ein Gesellschafterkredit nie Eigenkapital ersetzend. -/
theorem ohne_krise_nie_ersetzend (a : Gesellschaftsart) (b : Beteiligung) (k : Kreditart)
    (v : Bool) (g : Gesellschaftslage) (e : Erkennbarkeit) (h1 : g.zahlungsunfaehig = false)
    (h2 : g.ueberschuldet = false) (h3 : g.kennzahlenErfuellt = false) :
    ersetzend a b k v g e = false := by
  simp [ersetzend, kriseFuerKredit, h1, h2, h3]

/-- Befund (§ 2 Abs 2): Liegt nur die Kennzahlenkrise vor und war sie für den Kreditgeber nicht
    erkennbar, ist der Kredit nicht Eigenkapital ersetzend. -/
theorem kennzahlenkrise_braucht_erkennbarkeit (a : Gesellschaftsart) (b : Beteiligung)
    (k : Kreditart) (v : Bool) (g : Gesellschaftslage) (e : Erkennbarkeit)
    (h1 : g.zahlungsunfaehig = false) (h2 : g.ueberschuldet = false)
    (h3 : erkennbar e = false) : ersetzend a b k v g e = false := by
  simp [ersetzend, kriseFuerKredit, h1, h2, h3]

/-- Beispiel: Ein Gesellschafter mit 50 % gewährt einer Gesellschaft, die nur nach den URG-Kennzahlen in
    der Krise ist, einen Kredit auf zwei Jahre: Eigenkapital ersetzend, wenn der Jahresabschluss die
    Kennzahlen zeigt; nicht, wenn die Krise nicht erkennbar war; auch nicht bei einem Kredit über
    30 Tage, bei einer Beteiligung unter 25 % und bei einer sonstigen Gesellschaft. -/
theorem beispiele_ersetzend :
    ersetzend .kapitalgesellschaft ⟨false, 500, false⟩ (.geld 730) false ⟨false, false, true, false⟩
      ⟨true, false, false⟩ = true ∧
    ersetzend .kapitalgesellschaft ⟨false, 500, false⟩ (.geld 730) false ⟨false, false, true, false⟩
      ⟨false, false, false⟩ = false ∧
    ersetzend .kapitalgesellschaft ⟨false, 500, false⟩ (.geld 30) false ⟨false, false, true, false⟩
      ⟨true, false, false⟩ = false ∧
    ersetzend .kapitalgesellschaft ⟨false, 200, false⟩ (.geld 730) false ⟨false, false, true, false⟩
      ⟨true, false, false⟩ = false ∧
    ersetzend .sonstige ⟨false, 500, false⟩ (.geld 730) false ⟨false, false, true, false⟩
      ⟨true, false, false⟩ = false ∧
    ersetzend .kapitalgesellschaft ⟨false, 500, false⟩ (.geld 730) false ⟨true, false, false, false⟩
      ⟨false, false, false⟩ = true := by
  decide

/-! ## Rückzahlungssperre (§ 14) -/

/-- § 14 Abs 1: Die Gesellschaft ist saniert, wenn sie weder zahlungsunfähig noch überschuldet ist,
    kein Reorganisationsbedarf besteht und keiner dieser Umstände durch die Rückzahlung eintreten
    würde. -/
def saniert (zahlungsunfaehig ueberschuldet reorganisationsbedarf durchRueckzahlung : Bool) : Bool :=
  !(zahlungsunfaehig || ueberschuldet || reorganisationsbedarf || durchRueckzahlung)

/-- § 14 Abs 1: Betrag (in Cent), den der Gesellschafter von seiner Forderung zurückfordern kann. Ein
    nicht Eigenkapital ersetzender Kredit und eine sanierte Gesellschaft: die ganze Forderung. Sonst
    nichts, außer nach einem bestätigten Sanierungsplan (`planQuotePromille`): der Teil bis zur
    Sanierungsplanquote (abgerundet). Ist die Gesellschaft saniert, entfällt die Sperre ganz, auch
    mit Sanierungsplan (Lesart, siehe Annahme 3 im Dateikopf); die Quote begrenzt nur im Zustand
    „nicht saniert“. -/
def rueckforderbar (ersetzend saniert : Bool) (planQuotePromille : Option Nat) (forderung : Nat) :
    Nat :=
  if !ersetzend || saniert then forderung
  else match planQuotePromille with
    | none => 0
    | some q => forderung * q / 1000

/-- § 14 Abs 1 Satz 2: Was der Gesellschafter dennoch über das Rückforderbare hinaus erhalten hat,
    muss er zurückerstatten (Betrag in Cent). -/
def rueckerstattung (gezahlt rueckforderbarGesamt : Nat) : Nat := gezahlt - rueckforderbarGesamt

/-- § 14 Abs 3: Die kurze Verjährung von fünf Jahren (60 Monate) ab Zahlung greift nur, wenn die
    Gesellschaft nicht beweist, dass der Gesellschafter die Widerrechtlichkeit kannte. Sonst gilt die
    Frist des Abs 3 nicht (andere Fristen nicht modelliert). -/
def kurzVerjaehrt (monateSeitZahlung : Nat) (kenntnisBewiesen : Bool) : Bool :=
  !kenntnisBewiesen && decide (60 ≤ monateSeitZahlung)

/-- Befund (§ 14 Abs 1): Solange die Gesellschaft nicht saniert ist und kein Sanierungsplan bestätigt
    wurde, kann der Gesellschafter einen Eigenkapital ersetzenden Kredit nicht zurückfordern. -/
theorem sperre_ohne_sanierung (forderung : Nat) :
    rueckforderbar true false none forderung = 0 := by
  simp [rueckforderbar]

/-- Befund: Rückforderbar ist nie mehr als die Forderung. -/
theorem rueckforderbar_le (e s : Bool) (q : Option Nat) (f : Nat) (hq : ∀ x, q = some x → x ≤ 1000) :
    rueckforderbar e s q f ≤ f := by
  unfold rueckforderbar
  split
  · exact Nat.le_refl _
  · cases hqq : q with
    | none => simp
    | some x =>
      have := hq x hqq
      simp only
      calc f * x / 1000 ≤ f * 1000 / 1000 :=
            Nat.div_le_div_right (Nat.mul_le_mul_left f this)
        _ = f := by omega

/-- Beispiele: Darlehen 20 000 Euro (2 000 000 Cent). Eigenkapital ersetzend und nicht saniert: nichts
    rückforderbar; nach Sanierungsplan mit 30 % Quote 6 000 Euro; saniert: alles; Kredit nicht Eigenkapital
    ersetzend: alles. Hat der Gesellschafter 20 000 Euro erhalten, muss er 20 000 zurückerstatten (nicht
    saniert), bei 30 % Quote 14 000 Euro, wenn saniert: nichts. Die Rückzahlung allein kann die
    Sanierung kippen. -/
theorem beispiele_rueckzahlungssperre :
    rueckforderbar true false none 2000000 = 0 ∧
    rueckforderbar true false (some 300) 2000000 = 600000 ∧
    rueckforderbar true true none 2000000 = 2000000 ∧
    rueckforderbar false false none 2000000 = 2000000 ∧
    rueckerstattung 2000000 (rueckforderbar true false none 2000000) = 2000000 ∧
    rueckerstattung 2000000 (rueckforderbar true false (some 300) 2000000) = 1400000 ∧
    rueckerstattung 2000000 (rueckforderbar true true none 2000000) = 0 ∧
    saniert false false false false = true ∧ saniert false false false true = false ∧
    saniert true false false false = false := by
  decide

/-- Lesart (Annahme 3): Ist die Gesellschaft saniert, ist die Forderung auch mit bestätigtem
    Sanierungsplan voll rückforderbar; ist sie nicht saniert, kommt es bei Eigenkapital ersetzenden
    Krediten auf die Quote an (ohne Plan nichts, mit Plan der Teil bis zur Quote). -/
theorem saniert_hebt_sperre_auf (q : Option Nat) (f : Nat) :
    rueckforderbar true true q f = f ∧ rueckforderbar true false none f = 0 ∧
    rueckforderbar true false (some 300) 2000000 = 600000 := by
  refine ⟨?_, ?_, by decide⟩ <;> simp [rueckforderbar]

/-- Beispiele zur Verjährung: nach 60 Monaten verjährt, nach 59 nicht, bei bewiesener Kenntnis der
    Widerrechtlichkeit greift die kurze Frist nicht. -/
theorem beispiele_verjaehrung :
    kurzVerjaehrt 60 false = true ∧ kurzVerjaehrt 59 false = false ∧ kurzVerjaehrt 120 true = false := by
  decide

end AustrianLawLean.EKEG.Eigenkapitalersatz
