/-!
# Wirtschaftliche Eigentümer einer GmbH oder FlexCo (§ 2 Z 1, § 5 WiEReG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. WiEReG § 2 (`NOR40254708`, gültig ab
10. Dezember 2024), § 5 (`NOR40281497`, gültig ab 5. November 2026). Das RIS führt beide Fassungen mit
dem Vermerk „bis 2027-07-09“. Ab 10. Juli 2027 gilt das WiEReG 2027 (BGBl. I Nr. 94/2026, im RIS
abrufbar mit `--datum`, § 2 `NOR40281605`, § 6 `NOR40281609`): Das WiEReG 2027 (Gesetzesnummer
20013323) ist ein neues Gesetz; § 27 Abs 1 (`NOR40281630`): „Mit dem Inkrafttreten dieses Bundesgesetzes tritt
das Wirtschaftliche Eigentümer Registergesetz, BGBl. I Nr. 136/2017, außer Kraft.“ Deshalb meldet das RIS beim
alten Gesetz „keine Folgefassung“. Das WiEReG 2027 verweist für das wirtschaftliche
Eigentum auf die Verordnung (EU) 2024/1624 (siehe `## Spannungen`). Alles unten gilt nur bis
9. Juli 2027.

Zitate:
* **§ 2 Z 1 lit a sublit aa WiEReG:** „Direkter wirtschaftlicher Eigentümer: wenn eine natürliche
  Person einen Anteil von Aktien oder Stimmrechten von mehr als 25 vH oder eine Beteiligung von mehr
  als 25 vH an der Gesellschaft hält oder eine natürliche Person oder mehrere natürliche Personen
  gemeinsam direkt Kontrolle auf die Gesellschaft ausüben, so ist diese natürliche Person oder sind
  diese natürlichen Personen direkte wirtschaftliche Eigentümer.“
* **§ 2 Z 1 lit a sublit bb WiEReG:** „Indirekter wirtschaftlicher Eigentümer: wenn ein Rechtsträger
  einen Anteil von Aktien oder Stimmrechten von mehr als 25 vH oder eine Beteiligung von mehr als
  25 vH an der Gesellschaft hält und eine natürliche Person oder mehrere natürliche Personen gemeinsam
  direkt oder indirekt Kontrolle auf diesen Rechtsträger ausübt, so ist diese natürliche Person oder
  sind diese natürlichen Personen indirekte wirtschaftliche Eigentümer der Gesellschaft. Wenn mehrere
  Rechtsträger, die von derselben natürlichen Person oder denselben natürlichen Personen direkt oder
  indirekt kontrolliert werden, insgesamt einen Anteil von Aktien oder Stimmrechten von mehr als 25 vH
  oder eine Beteiligung von mehr als 25 vH an der Gesellschaft halten, so ist diese natürliche Person
  oder sind diese natürlichen Personen wirtschaftliche Eigentümer. Ein von der oder den vorgenannten
  natürlichen Personen direkt gehaltener Anteil an Aktien oder Stimmrechten oder eine direkt gehaltene
  Beteiligung ist jeweils hinzuzurechnen.“
* **§ 2 Z 1 lit a (Kontrolle):** „Kontrolle liegt bei einem Aktienanteil von 50 vH zuzüglich einer
  Aktie oder einer Beteiligung von mehr als 50 vH, direkt oder indirekt gehalten, vor.“
* **§ 2 Z 1 lit b WiEReG:** „die natürlichen Personen, die der obersten Führungsebene der Gesellschaft
  angehören, wenn nach Ausschöpfung aller Möglichkeiten und sofern keine Verdachtsmomente vorliegen,
  keine Person nach lit. a ermittelt werden kann.“
* **§ 5 Abs 1 Satz 1 WiEReG:** „Die Rechtsträger haben die folgenden Daten über ihre
  wirtschaftlichen Eigentümer und Nominee-Vereinbarungen (Treuhandschaftsverhältnisse) an die
  Bundesanstalt Statistik Österreich als Auftragsverarbeiterin der Registerbehörde zu melden:“
* **§ 5 Abs 1 (Fristen):** „Die Rechtsträger haben die Daten binnen vier Wochen nach der erstmaligen
  Eintragung in das jeweilige Stammregister oder der Beendigung oder der Kenntnis vom Wegfall einer
  Meldebefreiung gemäß § 6 zu übermitteln. […] Änderungen der Angaben sind binnen vier Wochen nach
  Kenntnis der Änderung zu übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine.

## Spannungen

### Ab 10. Juli 2027 genügen 25 %, nicht erst „mehr als 25 vH“
**Art:** Novelle

**Wortlaut:** § 2 Z 1 lit a sublit aa WiEReG (gilt bis 9. Juli 2027): „wenn eine natürliche Person einen Anteil von Aktien oder Stimmrechten von mehr als 25 vH oder eine Beteiligung von mehr als 25 vH an der Gesellschaft hält“ (`NOR40254708`).

**Rechtsprechung:** Keine; Novelle. Das WiEReG 2027 (BGBl. I Nr. 94/2026, § 6 Abs 1 Z 1 `NOR40281609`) knüpft an Art. 62 und 66 der Verordnung (EU) 2024/1624 an. Art. 52 Abs 1 der Verordnung (EU) 2024/1624 (EUR-Lex, Fassung de, Abruf 6. 12. 2026): „Für die Zwecke des Artikels 51 Absatz 1 Buchstabe a bezeichnet der Ausdruck „Eigentumsbeteiligung an der Gesellschaft“ das direkte oder indirekte Eigentum von 25 % oder mehr der Anteile oder Stimmrechte oder sonstiger Eigentumsbeteiligungen an der Gesellschaft“. Die Verordnung gilt unmittelbar.

**Modell:** `mehrAlsViertel` bildet das bis 9. Juli 2027 geltende Recht ab. Der Unterschied am Beispiel: `viertel_vor_nach_2027` (genau 25 % sind bis dahin keine wirtschaftliche Eigentümerin, nach der Verordnung schon `mindestensViertel`). Vier Gesellschafter mit je 25 % haben dann einen wirtschaftlichen Eigentümer je Kopf, nicht die oberste Führungsebene. Die Meldefrist von vier Wochen (`meldungRechtzeitig`) ist im WiEReG 2027 durch die jährliche Überprüfung und andere Fristen ersetzt (§ 3 Abs 4 und 5 WiEReG 2027).

## Befunde

* **Genau 25 % ist noch kein wirtschaftliches Eigentum (`grenze_25_prozent`):** Es heißt „mehr als
  25 vH“. Ein Gesellschafter mit 30 % ist wirtschaftlicher Eigentümer (`dreissig_prozent`), einer mit
  genau 25 % nicht.
* **Vier mal 25 % ergeben keinen wirtschaftlichen Eigentümer nach Anteilen
  (`vier_mal_25_niemand`), aber nur bis 9. Juli 2027 (ab dann „25 % oder mehr“, siehe
  `## Spannungen`):** Dann greift der Auffangtatbestand: die oberste Führungsebene
  (§ 2 Z 1 lit b), das sind die Geschäftsführerinnen. Zwei mal 50 % sind beide wirtschaftliche Eigentümer,
  weil 50 % mehr als 25 % sind; Kontrolle übt aber keine von beiden aus, denn 50 % sind nicht „mehr als
  50 vH“ (`zwei_mal_50_beide`, `grenze_25_prozent`).
* **Indirekt über eine Holding (`holding_beispiel`):** Hält eine Holding 40 % und gehört sie zu mehr
  als der Hälfte einer Person, ist diese wirtschaftliche Eigentümerin der GmbH; mehrere von ihr
  kontrollierte Rechtsträger werden zusammengezählt, und ihr direkt gehaltener Anteil wird
  hinzugerechnet (15 % direkt und 15 % über eine kontrollierte Holding genügen).
* **Mehr Anteil macht nie weniger wirtschaftlich (`direkt_monoton`).**

**Annahmen:** Anteile als ganze Zahlen (Anteil am Stammkapital oder an den Stimmen, mit Gesamtgröße),
„mehr als 25 vH“ als `4 * Anteil > Gesamtgröße`, Kontrolle über einen Rechtsträger durch mehr als die
Hälfte seiner Anteile. Kontrolle auf andere Weise (§ 244 Abs 2 UGB, Treuhänder, Funktion nach Z 2
und 3) ist ein Parameter (`andereKontrolle`). Die Meldefrist rechnet mit 28 Tagen.

## Nicht modelliert

* Mehrstufige Beteiligungsketten über mehr als eine Ebene (eine Ebene reicht für das Modell), oberste
  Rechtsträger (§ 2 Z 1 lit a sublit bb Satz 4 und 5), Treuhand (§ 2a), Trusts und Stiftungen
  (§ 2 Z 2, 3).
* Befreiungen von der Meldepflicht (§ 6), Compliance-Package (§ 5a), jährliche Überprüfung (§ 3 Abs 3),
  Sanktionen (§ 15), Einsichtnahme (§ 10 ff), der Inhalt der Meldung (Name, Geburtsdatum usw.).
* Die Fassung ab 10. Juli 2027 (WiEReG 2027, Verordnung (EU) 2024/1624), außer dem Vergleich
  `mindestensViertel`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WiEReG.Eigentuemer

/-- Ein Gesellschafter der Gesellschaft: eine natürliche Person oder ein Rechtsträger. -/
inductive Eigner where
  /-- Natürliche Person mit der Nummer `id`, direkt beteiligt mit dem Anteil `anteil`. -/
  | person (id : Nat) (anteil : Nat)
  /-- Rechtsträger mit dem Anteil `anteil` an der Gesellschaft; `kontrolleur` ist die natürliche Person,
      die den Rechtsträger kontrolliert (mehr als die Hälfte seiner Anteile), falls es sie gibt. -/
  | rechtstraeger (kontrolleur : Option Nat) (anteil : Nat)
  deriving DecidableEq, Repr

/-- § 2 Z 1 lit a: „mehr als 25 vH“ bei der Gesamtgröße `gesamt` (Stammkapital oder Stimmen). -/
def mehrAlsViertel (anteil gesamt : Nat) : Bool := decide (gesamt < 4 * anteil)

/-- Ab 10. Juli 2027 (Art. 52 Abs 1 der Verordnung (EU) 2024/1624): „25 % oder mehr“. Nur zum
    Vergleich; das Modell rechnet sonst mit dem bis 9. Juli 2027 geltenden „mehr als 25 vH“. -/
def mindestensViertel (anteil gesamt : Nat) : Bool := decide (gesamt ≤ 4 * anteil)

/-- Spannung: genau 25 % sind bis 9. Juli 2027 keine, danach schon wirtschaftliches Eigentum. -/
theorem viertel_vor_nach_2027 :
    mehrAlsViertel 2500 10000 = false ∧ mindestensViertel 2500 10000 = true := by decide

/-- § 2 Z 1 lit a: Kontrolle bei „mehr als 50 vH“. -/
def kontrolle (anteil gesamt : Nat) : Bool := decide (gesamt < 2 * anteil)

/-- Direkt gehaltener Anteil der Person `p`. -/
def direkterAnteil (p : Nat) : List Eigner → Nat
  | [] => 0
  | .person q a :: es => (if p = q then a else 0) + direkterAnteil p es
  | .rechtstraeger _ _ :: es => direkterAnteil p es

/-- Anteil der von `p` kontrollierten Rechtsträger zusammen. -/
def kontrollierterAnteil (p : Nat) : List Eigner → Nat
  | [] => 0
  | .person _ _ :: es => kontrollierterAnteil p es
  | .rechtstraeger k a :: es => (if k = some p then a else 0) + kontrollierterAnteil p es

/-- Alle genannten Personen. -/
def personen : List Eigner → List Nat
  | [] => []
  | .person q _ :: es => q :: personen es
  | .rechtstraeger k _ :: es => (match k with | some q => [q] | none => []) ++ personen es

/-- § 2 Z 1 lit a sublit aa und bb: Die Person `p` ist wirtschaftliche Eigentümerin, wenn sie direkt mehr
    als 25 % hält (sublit aa), wenn die von ihr kontrollierten Rechtsträger zusammen mehr als 25 %
    halten (sublit bb Satz 1 und 2), wenn beides zusammen mehr als 25 % ergibt (sublit bb Satz 3: der
    direkt gehaltene Anteil „ist jeweils hinzuzurechnen“), oder wenn sie auf andere Weise
    kontrolliert (`andereKontrolle`, Parameter). Weil beide Anteile nicht negativ sind, deckt die
    Summe alle drei Fälle ab (`direkt_genuegt`, `indirekt_genuegt`). -/
def istWirtschaftlicherEigentuemer (gesamt : Nat) (es : List Eigner) (andereKontrolle : List Nat)
    (p : Nat) : Bool :=
  mehrAlsViertel (direkterAnteil p es + kontrollierterAnteil p es) gesamt ||
  decide (p ∈ andereKontrolle)

/-- Ergebnis der Feststellung. -/
inductive Feststellung where
  /-- Diese natürlichen Personen sind wirtschaftliche Eigentümer nach § 2 Z 1 lit a. -/
  | eigentuemer (ids : List Nat)
  /-- Niemand nach lit a: Die oberste Führungsebene gilt als wirtschaftlicher Eigentümer
      (§ 2 Z 1 lit b), wenn nach Ausschöpfung aller Möglichkeiten keine Person nach lit a ermittelt
      werden kann. -/
  | obersteFuehrungsebene
  deriving DecidableEq, Repr

/-- Feststellung der wirtschaftlichen Eigentümer einer Gesellschaft nach § 2 Z 1. -/
def feststellung (gesamt : Nat) (es : List Eigner) (andereKontrolle : List Nat) : Feststellung :=
  let kandidaten := ((personen es) ++ andereKontrolle).eraseDups
  match kandidaten.filter (istWirtschaftlicherEigentuemer gesamt es andereKontrolle) with
  | [] => .obersteFuehrungsebene
  | l => .eigentuemer l

/-- § 5 Abs 1: Meldung binnen vier Wochen (28 Tage) nach der erstmaligen Eintragung im Stammregister
    (bei Änderungen: nach Kenntnis). -/
def meldungRechtzeitig (tageSeit : Nat) : Bool := decide (tageSeit ≤ 28)

/-! ## Sätze und Beispiele -/

/-- Befund: genau 25 % ist es noch nicht, 25,01 % (bei Gesamtgröße 10 000 Hundertstelprozent) schon;
    50 % sind mehr als 25 %, aber noch keine Kontrolle. -/
theorem grenze_25_prozent :
    mehrAlsViertel 2500 10000 = false ∧ mehrAlsViertel 2501 10000 = true ∧
    kontrolle 5000 10000 = false ∧ kontrolle 5001 10000 = true := by decide

/-- Beispiel: Gesellschafterin 1 hat 30 %, Gesellschafter 2 70 %: beide sind wirtschaftliche
    Eigentümer. -/
theorem dreissig_prozent :
    feststellung 10000 [.person 1 3000, .person 2 7000] [] = .eigentuemer [1, 2] ∧
    feststellung 10000 [.person 1 2500, .person 2 7500] [] = .eigentuemer [2] := by decide

/-- Befund: Vier Gesellschafterinnen mit je 25 % sind nach Anteilen niemand wirtschaftlicher
    Eigentümer; es gilt die oberste Führungsebene. -/
theorem vier_mal_25_niemand :
    feststellung 10000 [.person 1 2500, .person 2 2500, .person 3 2500, .person 4 2500] [] =
      .obersteFuehrungsebene := by decide

/-- Befund: Zwei Gesellschafterinnen mit je 50 % sind beide wirtschaftliche Eigentümerinnen; Kontrolle
    („mehr als 50 vH“) übt keine von beiden aus. -/
theorem zwei_mal_50_beide :
    feststellung 10000 [.person 1 5000, .person 2 5000] [] = .eigentuemer [1, 2] ∧
    kontrolle 5000 10000 = false := by decide

/-- Beispiel: Eine Holding hält 40 %, Person 7 kontrolliert die Holding; Person 8 hält 20 % direkt,
    Person 10 hält 40 % direkt. Wirtschaftliche Eigentümer sind Person 7 (indirekt) und Person 10
    (direkt), nicht Person 8. Zwei Holdings mit je 15 %, beide von Person 9 kontrolliert, ergeben
    zusammen 30 %: Person 9 ist wirtschaftliche Eigentümerin (neben Person 10 mit 70 %). Hält
    Person 11 15 % direkt und 15 % über eine von ihr kontrollierte Holding, wird der direkte Anteil
    hinzugerechnet (sublit bb Satz 3): zusammen 30 %, also wirtschaftliche Eigentümerin. -/
theorem holding_beispiel :
    feststellung 10000 [.rechtstraeger (some 7) 4000, .person 8 2000, .person 10 4000] [] =
      .eigentuemer [7, 10] ∧
    feststellung 10000 [.rechtstraeger (some 9) 1500, .rechtstraeger (some 9) 1500,
      .person 10 7000] [] = .eigentuemer [9, 10] ∧
    feststellung 10000 [.person 11 1500, .rechtstraeger (some 11) 1500, .person 12 7000] [] =
      .eigentuemer [11, 12] := by decide

/-- § 2 Z 1 lit a sublit aa: Ein direkter Anteil von mehr als 25 % genügt allein. -/
theorem direkt_genuegt (gesamt : Nat) (es : List Eigner) (ak : List Nat) (p : Nat)
    (h : mehrAlsViertel (direkterAnteil p es) gesamt = true) :
    istWirtschaftlicherEigentuemer gesamt es ak p = true := by
  simp only [istWirtschaftlicherEigentuemer, mehrAlsViertel, decide_eq_true_eq, Bool.or_eq_true]
    at h ⊢
  left; omega

/-- § 2 Z 1 lit a sublit bb Satz 1 und 2: Kontrollierte Rechtsträger mit zusammen mehr als 25 %
    genügen allein. -/
theorem indirekt_genuegt (gesamt : Nat) (es : List Eigner) (ak : List Nat) (p : Nat)
    (h : mehrAlsViertel (kontrollierterAnteil p es) gesamt = true) :
    istWirtschaftlicherEigentuemer gesamt es ak p = true := by
  simp only [istWirtschaftlicherEigentuemer, mehrAlsViertel, decide_eq_true_eq, Bool.or_eq_true]
    at h ⊢
  left; omega

/-- Befund: Wer direkt mehr als 25 % hält, ist wirtschaftlicher Eigentümer; mit größerem Anteil
    bleibt er es. -/
theorem direkt_monoton (a b gesamt : Nat) (h : a ≤ b) (ha : mehrAlsViertel a gesamt = true) :
    mehrAlsViertel b gesamt = true := by
  simp only [mehrAlsViertel, decide_eq_true_eq] at *
  omega

/-- Frist: 28 Tage sind rechtzeitig, 29 nicht. -/
example : meldungRechtzeitig 28 = true ∧ meldungRechtzeitig 29 = false := by decide

end AustrianLawLean.WiEReG.Eigentuemer
