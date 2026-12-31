import AustrianLawLean.GSpG.Konzessionsabgabe

/-!
# Spielbankabgabe (§ 28 GSpG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. GSpG § 28 (`NOR40282740`, idF BGBl. I Nr. 128/2026, seit 29. Dezember 2026; `NOR40217904` davor, der Unterschied betrifft nur die
Behörde), § 57 Abs 6 Z 1 (`NOR40282765`, siehe `GSpG.Gluecksspielabgabe`).

Zitate:
* **§ 28 Abs 1 GSpG:** „Der Konzessionär hat eine Spielbankabgabe zu entrichten.“
* **§ 28 Abs 2 GSpG:** „Die Bemessungsgrundlage für die Spielbankabgabe bilden die Jahresbruttospieleinnahmen eines jeden Spielbankbetriebes, im Falle von Ausspielungen über Glücksspielautomaten
  die um die gesetzliche Umsatzsteuer verminderten Jahresbruttospieleinnahmen aus Glücksspielautomaten eines jeden Spielbankbetriebes. Jahresbruttospieleinnahmen sind die im Kalenderjahr dem
  Spielbankbetrieb zugekommenen Spieleinsätze und die ihm von den Spielern für die Überlassung von Spieleinrichtungen geleisteten Vergütungen abzüglich der vom Spielbankbetrieb ausgezahlten
  Gewinne und entweder jener Einsätze, die in Form besonders gekennzeichneter, in Geld nicht einlösbarer und nur mit Genehmigung der Glücksspielaufsichtsbehörde im Einvernehmen mit dem Finanzamt Österreich von der Spielbankunternehmung ausgegebener
  Spielmarken (Sonderjetons) geleistet werden oder eines von der Glücksspielaufsichtsbehörde im Einvernehmen mit dem Finanzamt Österreich festgesetzten Betrages für jeden registrierten Spielbankbesuch.“
* **§ 28 Abs 3 GSpG:** „Die Spielbankabgabe beträgt 30 vH.“
* **§ 29 Abs 1 GSpG (`NOR40282741`):** „Die Spielbankabgabe ist am 15. des der Spieleinnahme folgenden zweiten Kalendermonats fällig.“
* **§ 57 Abs 6 Z 1 GSpG:** „Von der Glücksspielabgabe befreit sind 1. Ausspielungen in nach diesem Bundesgesetz konzessionierten Spielbanken im Sinne des § 21,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GSpG §28" --gericht Vwgh --text` (7. Dezember 2026, alle Treffer gelesen).
* **VwGH 2001/17/0071 (17. 9. 2001), `ECLI:AT:VWGH:2001:2001170071.X02`:** »Unter "Spielbanken" sind, wie auch der Verweis auf die Jahresbruttospieleinnahmen im Sinne des § 28 Abs 2 GSpG zeigt, jene
  Unternehmen zu verstehen, denen der Bundesminister für Finanzen gemäß § 21 Abs 1 GSpG das Recht zum Betrieb einer Spielbank durch Erteilung einer Konzession übertragen hat. Nur solche Unternehmungen sind
  nach § 28 Abs 1 GSpG auch zur Entrichtung der Spielbankabgabe verpflichtet.« Dazu `ohne_konzession_keine_spielbankabgabe`.
* **VwGH Ro 2018/17/0003 (24. 6. 2020), `ECLI:AT:VWGH:2020:RO2018170003.J04`:** Der Begriff der Jahresbruttospieleinnahmen bei den elektronischen Lotterien ist derselbe wie bei der Spielbankabgabe; die Bruttospieleinnahme ist „eine Rechengröße“, nämlich eine, »die sich aus dem Ertragsrest der Spiele eines bestimmten Zeitraumes ergibt«, die Saldierung ist nicht je Ausspielung vorzunehmen. Im Modell gilt die Rechengröße für den Abrechnungszeitraum (`GSpG.Gluecksspielabgabe.jbse`).

## Befunde

* **Die Spielbank zahlt 30 vH vom Saldo, ein Automat in der Spielbank vom Saldo ohne Umsatzsteuer (`spielbank_beispiel`):** Eine Spielbank mit 10 Millionen Euro Tischeinsätzen, 9,2 Millionen Euro Gewinnen, 300 000 Euro Sonderjetons und Automaten mit
  Einsätzen von 5 Millionen Euro und Gewinnen von 4,6 Millionen Euro (Umsatzsteuer 20 vH) hat Tischeinnahmen von 500 000 Euro und netto 333 333,33 Euro aus Automaten, zusammen 833 333,33 Euro, die Abgabe beträgt 250 000 Euro.
* **Der Abzug ist entweder Sonderjetons oder Besuchsbetrag, nie beides (`Abzug`):** Der Typ hat nur einen der beiden Fälle; eine Spielbank, die beides abzöge, ist nicht darstellbar. Ein höherer Abzug erhöht die Abgabe nie, gleich welcher Art der Abzug ist (`abzug_senkt_hoechstens`, Vergleich der Beträge); die Abgabe ist nie negativ (Nat).
* **Die Spielbankabgabe ist am 15. des zweitfolgenden Monats fällig (`faelligMonatSpielbank`, `spielbank_spaeter_faellig`):** Spieleinnahmen im Mai 2026 sind am 15. Juli 2026 fällig, solche im November 2026 am 15. Jänner 2027; die
  Fälligkeit liegt immer später als die der Glücksspielabgabe nach § 59 Abs 3 (20. des Folgemonats) bei gleichem Monat.
* **Mehr Gewinne bedeuten nie mehr Abgabe (`abgabe_antiton_gewinne`).** Eine negative Bemessungsgrundlage (mehr Gewinne und Abzug als Einsätze) ergibt keine Abgabe (`negativ_keine_abgabe`; Annahme 3).
* **Spielbankabgabe und Glücksspielabgabe schließen einander aus (`nie_beide`):** Ausspielungen in konzessionierten Spielbanken sind von der Glücksspielabgabe befreit (§ 57 Abs 6 Z 1, `GSpG.Gluecksspielabgabe.Befreiung.spielbank`); wer keine
  Konzession hat, schuldet die Spielbankabgabe nicht (VwGH 2001/17/0071), sondern bei Ausspielungen die Glücksspielabgabe.
* **Ein Automat in der Spielbank trägt mehr als ein Automat mit Landesbewilligung (`automat_spielbank_teurer`):** 30 vH gegen 11 vH (ab 2026) der netto-Jahresbruttospieleinnahmen, bei gleichen Zahlen 3 000 Euro gegen 1 100 Euro auf 10 000 Euro netto
  (die Zuschläge der Länder nach `GSpG.Landesabgaben` kommen beim bewilligten Automaten hinzu).

**Annahmen:** (1) Der Abzug (Sonderjetons oder Besuchsbetrag) mindert die Jahresbruttospieleinnahmen aus Tischspielen; das Gesetz sagt nicht, von welchem Teil der Einnahmen er abzuziehen ist, wenn es auch Automaten gibt (Lesart). (2) Ein negativer
Saldo des Spielbankbetriebs ergibt Abgabe null (das Gesetz regelt es nicht). (3) Der Umsatzsteuersatz für die Automaten ist Parameter (`ustProzent`, Normalsatz 20). (4) Die Rundung folgt § 204 Abs 2 BAO sinngemäß auf die Abgabe (Summe, nicht
Teile). (5) Die Abgabe wird für den Abrechnungszeitraum gerechnet, den der Aufrufer wählt; § 28 Abs 2 nennt das Kalenderjahr, die Fälligkeit regelt § 29 Abs 1 (`faelligMonatSpielbank`; Monat der Spieleinnahme als Monat der Einnahme gelesen).

## Nicht modelliert

* Die Erteilung der Konzession (§ 21), die Zuordnung der Einsätze zu Sonderjetons, die Genehmigung der Sonderjetons und die Festsetzung des Besuchsbetrags durch das Finanzamt, die Abrechnung und Abgabenerklärung (§ 29 Abs 2) und die Überwachung der Spielbank (§ 29 Abs 3).
* Die Landesabgaben und Zuschläge auf Spielbanken, die Glücksspielabgabe für Ausspielungen außerhalb der Spielbank, die Umsatzsteuer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28 GSpG (Spielbankabgabe, Abzug von Sonderjetons oder Besuchsbetrag) | `spielbank_beispiel`, `abgabe_antiton_gewinne`, `abzug_senkt_hoechstens`, `negativ_keine_abgabe`, `ohne_konzession_keine_spielbankabgabe`, `nie_beide`, `automat_spielbank_teurer`, `spielbank_faelligkeit_beispiel`, `spielbank_spaeter_faellig`

namespace AustrianLawLean.GSpG.Spielbankabgabe

open AustrianLawLean.GSpG.Gluecksspielabgabe AustrianLawLean.GSpG.Abgabenschuld

/-- Der Abzug nach § 28 Abs 2 Satz 2: entweder die Sonderjeton-Einsätze oder ein festgesetzter Betrag für jeden registrierten Spielbankbesuch (Summe in Cent), nie beides. -/
inductive Abzug where
  /-- Einsätze in Form von Sonderjetons (Betrag in Cent). -/
  | sonderjetons (cent : Nat)
  /-- Der vom Finanzamt festgesetzte Betrag für jeden registrierten Spielbankbesuch, zusammen für den Zeitraum (in Cent). -/
  | besuchsbetrag (cent : Nat)
  deriving DecidableEq, Repr

/-- Der Betrag des Abzugs in Cent. -/
def Abzug.cent : Abzug → Nat
  | .sonderjetons c => c
  | .besuchsbetrag c => c

/-- Ein Spielbankbetrieb im Abrechnungszeitraum (§ 28 Abs 2). -/
structure Betrieb where
  /-- Spieleinsätze der Tischspiele und von den Spielern für die Überlassung von Spieleinrichtungen geleistete Vergütungen (Cent). -/
  tischEinnahmenCent : Nat
  /-- Ausgezahlte Gewinne der Tischspiele (Cent). -/
  tischGewinneCent : Nat
  /-- Einsätze an Glücksspielautomaten (Cent, einschließlich Umsatzsteuer). -/
  automatenEinsaetzeCent : Nat
  /-- Ausgezahlte Gewinne der Glücksspielautomaten (Cent). -/
  automatenGewinneCent : Nat
  /-- Der Abzug. -/
  abzug : Abzug
  deriving DecidableEq, Repr

/-- § 28 Abs 2: Die Bemessungsgrundlage mal `100 + ustProzent` (Zähler, ganzzahlig): Tischspiele brutto (Einnahmen minus Gewinne minus Abzug), Automaten netto, nämlich Saldo mal 100 geteilt durch `100 + ustProzent`; die Summe kann
    negativ sein. -/
def zaehler (b : Betrieb) (ustProzent : Nat) : Int :=
  ((b.tischEinnahmenCent : Int) - b.tischGewinneCent - b.abzug.cent) * (100 + ustProzent) +
    (jbse b.automatenEinsaetzeCent b.automatenGewinneCent : Int) * 100

/-- § 28 Abs 2 und 3: Die Spielbankabgabe, 30 vH der Bemessungsgrundlage (Zähler durch `100 + ustProzent` mal 30 vH), auf volle Cent gerundet; eine negative Grundlage ergibt null (Annahme 2). -/
def spielbankabgabe (b : Betrieb) (ustProzent : Nat) : Nat :=
  rundeKaufm ((zaehler b ustProzent).toNat * 300) (1000 * (100 + ustProzent))

/-- Ein Beispielbetrieb: Tische 10 Millionen Euro Einnahmen, 9,2 Millionen Euro Gewinne, 300 000 Euro Sonderjetons; Automaten 5 Millionen Euro Einsätze, 4,6 Millionen Euro Gewinne. -/
def beispielbetrieb : Betrieb :=
  { tischEinnahmenCent := 1000000000, tischGewinneCent := 920000000, automatenEinsaetzeCent := 500000000,
    automatenGewinneCent := 460000000, abzug := .sonderjetons 30000000 }

/-- Beispiel (Nicht-Leerheit): Der Beispielbetrieb zahlt 250 000 Euro Spielbankabgabe (30 vH von 500 000 Euro Tischeinnahmen und 333 333,33 Euro netto aus Automaten = 833 333,33 Euro); mit Besuchsbetrag von 300 000 Euro
    statt der Sonderjetons dasselbe. -/
theorem spielbank_beispiel :
    spielbankabgabe beispielbetrieb 20 = 25000000 ∧
    spielbankabgabe { beispielbetrieb with abzug := .besuchsbetrag 30000000 } 20 = 25000000 := by
  decide

/-- Befund: Mehr Gewinne bedeuten nie mehr Abgabe (Antitonie in den Tischgewinnen). -/
theorem abgabe_antiton_gewinne (b : Betrieb) (u g : Nat) (h : b.tischGewinneCent ≤ g) :
    spielbankabgabe { b with tischGewinneCent := g } u ≤ spielbankabgabe b u := by
  unfold spielbankabgabe rundeKaufm
  apply Nat.div_le_div_right
  have hz : (zaehler { b with tischGewinneCent := g } u).toNat ≤ (zaehler b u).toNat := by
    unfold zaehler
    have key : ((b.tischEinnahmenCent : Int) - g - b.abzug.cent) * (100 + u) ≤
        ((b.tischEinnahmenCent : Int) - b.tischGewinneCent - b.abzug.cent) * (100 + u) :=
      Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    simp only [Abzug.cent] at key ⊢
    omega
  have := Nat.mul_le_mul_right 300 hz
  omega

/-- Befund: Ein höherer Abzug (gleich welcher Art, verglichen wird der Betrag) erhöht die Abgabe nie (sie sinkt höchstens bis null). -/
theorem abzug_senkt_hoechstens (b : Betrieb) (u : Nat) (a a' : Abzug) (h : a.cent ≤ a'.cent) :
    spielbankabgabe { b with abzug := a' } u ≤ spielbankabgabe { b with abzug := a } u := by
  unfold spielbankabgabe rundeKaufm
  apply Nat.div_le_div_right
  have hz : (zaehler { b with abzug := a' } u).toNat ≤ (zaehler { b with abzug := a } u).toNat := by
    unfold zaehler
    have key : ((b.tischEinnahmenCent : Int) - b.tischGewinneCent - a'.cent) * (100 + u) ≤
        ((b.tischEinnahmenCent : Int) - b.tischGewinneCent - a.cent) * (100 + u) :=
      Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    simp only at key ⊢
    omega
  have := Nat.mul_le_mul_right 300 hz
  omega

/-- Befund: Ist die Bemessungsgrundlage negativ (mehr Gewinne und Abzug als Einsätze), gibt es keine Abgabe (Annahme 2). Hier: Gewinne über den Einnahmen, keine Automaten. -/
theorem negativ_keine_abgabe :
    spielbankabgabe { tischEinnahmenCent := 100000, tischGewinneCent := 150000, automatenEinsaetzeCent := 0,
                      automatenGewinneCent := 0, abzug := .sonderjetons 0 } 20 = 0 := by
  decide

/-- § 28 Abs 1 nach VwGH 2001/17/0071: Spielbankabgabe schuldet nur, wer die Konzession nach § 21 Abs 1 hat. (Definition, die den Rechtssatz abbildet; die Konzession ist Eingabe.) -/
def schuldetSpielbankabgabe (konzessioniert : Bool) : Bool := konzessioniert

/-- Befund (VwGH 2001/17/0071): Ohne Konzession keine Spielbankabgabe, mit Konzession ja. (Definitionssatz, ausgewiesen: `schuldetSpielbankabgabe` ist so definiert; die Aussage ist die Abbildung des Rechtssatzes, keine Folgerung.) -/
theorem ohne_konzession_keine_spielbankabgabe :
    schuldetSpielbankabgabe false = false ∧ schuldetSpielbankabgabe true = true := by
  decide

/-- Die Glücksspielabgabe auf eine Ausspielung in einer Spielbank (Abs 1) mit oder ohne Konzession: mit Konzession befreit (§ 57 Abs 6 Z 1), sonst Abgabe nach § 57 Abs 1 aus dem Einsatz. -/
def gluecksspielabgabeSpielbank (f : Fassung) (konzessioniert : Bool) (einsaetzeCent : Nat) : Ergebnis :=
  if konzessioniert then ergebnis f { art := .spielbank } 20 else ergebnis f { art := .ausspielung, einsaetzeCent := einsaetzeCent } 20

/-- Befund: Spielbankabgabe und Glücksspielabgabe schließen einander aus. Mit Konzession ist die Ausspielung von der Glücksspielabgabe befreit, ohne Konzession fällt keine Spielbankabgabe an, dafür die Glücksspielabgabe
    (Beispiel: 100 000 Euro Einsatz in der Fassung ab 2026 17 500 Euro). -/
theorem nie_beide :
    gluecksspielabgabeSpielbank .ab2026 true 10000000 = .befreit .spielbank ∧ schuldetSpielbankabgabe true = true ∧
    gluecksspielabgabeSpielbank .ab2026 false 10000000 = .abgabe 1750000 ∧ schuldetSpielbankabgabe false = false := by
  decide

/-- § 29 Abs 1: Die Spielbankabgabe ist am 15. des der Spieleinnahme folgenden zweiten Kalendermonats fällig; der Wert ist der Monat, der Tag ist immer der 15. (Lesart: „der Spieleinnahme folgenden“ bezieht sich auf den Monat, in dem die Einnahme erzielt wurde.) -/
def faelligMonatSpielbank (einnahmeMonat : Monat) : Monat := folgemonat (folgemonat einnahmeMonat)

/-- Beispiel: Spieleinnahmen im Mai 2026 sind am 15. Juli 2026 fällig, im November 2026 am 15. Jänner 2027. -/
theorem spielbank_faelligkeit_beispiel :
    faelligMonatSpielbank (monat 2026 5) = monat 2026 7 ∧ faelligMonatSpielbank (monat 2026 11) = monat 2027 1 := by
  decide

/-- Befund: Die Spielbankabgabe ist später fällig als die Glücksspielabgabe nach § 59 Abs 3 bei gleichem Einnahmenmonat (der Monat der Spielbank liegt immer nach dem der Glücksspielabgabe). -/
theorem spielbank_spaeter_faellig (m : Nat) : faelligMonat m < faelligMonatSpielbank m := by
  unfold faelligMonat faelligMonatSpielbank folgemonat
  by_cases h : m % 100 = 12
  · have h1 : (m + 89) % 100 = 1 := by omega
    simp [h, h1]
  · by_cases h2 : (m + 1) % 100 = 12
    · simp [h, h2]
    · simp [h, h2]

/-- Befund: Bei gleichen netto-Jahresbruttospieleinnahmen (10 000 Euro) trägt ein Automat in der Spielbank 3 000 Euro (30 vH), ein Automat mit landesrechtlicher Bewilligung ab 2026 1 100 Euro (Bundesautomaten- und VLT-Abgabe, 11 vH); die Spielbank
    trägt mehr (Zuschläge der Länder nicht eingerechnet). -/
theorem automat_spielbank_teurer :
    spielbankabgabe { tischEinnahmenCent := 0, tischGewinneCent := 0, automatenEinsaetzeCent := 5000000,
                      automatenGewinneCent := 3800000, abzug := .sonderjetons 0 } 20 = 300000 ∧
    ergebnis .ab2026 { art := .bundesautomatenVlt, einsaetzeCent := 5000000, gewinneCent := 3800000 } 20 = .abgabe 110000 := by
  decide

end AustrianLawLean.GSpG.Spielbankabgabe
