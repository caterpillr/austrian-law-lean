import AustrianLawLean.EStG.Werbungskosten
import AustrianLawLean.EStG.Sonderausgaben
import AustrianLawLean.EStG.Belastung
import AustrianLawLean.EStG.Veranlagung

/-!
# Die Jahresrechnung der Arbeitnehmerveranlagung (§§ 2, 16, 18, 33, 34, 39, 41 EStG 1988)

Fassung: RIS, geltende Fassung am 30. Dezember 2026. EStG 1988 § 2 (`NOR40246516`), § 39 (`NOR40263365`).
Ab 1. Jänner 2027 gilt § 2 in der Fassung `NOR40280832` (BGBl. I Nr. 88/2026): Abs 2 nennt dann „der Freibeträge nach den
§§ 105 und 105a“ statt „des Freibetrags nach § 105“ (neu: Aktivitätsfreibetrag, § 124b Z 500, `NOR40282710`); das Modell
kennt keinen Freibetrag nach § 105 und keinen nach § 105a, die Rechenkette bleibt gleich.
Dieses Modul bringt nur die Rechenkette zusammen; die einzelnen Bestimmungen stehen in
`Werbungskosten`, `Sonderausgaben`, `Belastung`, `Sonderzahlungen`, `Veranlagung`, `Tarif` und
`Absetzbetraege`.
Zitate ohne Änderungsvermerk wurden am 4. Dezember 2026 gelesen, damals: § 124b `NOR40280839`.

Zitate:
* **§ 2 Abs 2 EStG:** „Einkommen ist der Gesamtbetrag der Einkünfte aus den im Abs. 3 aufgezählten
  Einkunftsarten nach Ausgleich mit Verlusten, die sich aus einzelnen Einkunftsarten ergeben, und nach
  Abzug der Sonderausgaben (§ 18) und außergewöhnlichen Belastungen (§§ 34 und 35) sowie des
  Freibetrags nach § 105.“
* **§ 39 Abs 3 EStG:** „Die im Bescheid festgesetzte Einkommensteuer ist auf volle Euro abzurunden
  oder aufzurunden. Dabei sind Beträge unter 0,50 Euro abzurunden, Beträge ab 0,50 Euro aufzurunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene. Die Abfrage `ris.py judikatur "EStG 1988 §41" --gericht Vwgh` (siehe `Veranlagung`) und
`§16 Abs3` (siehe `Werbungskosten`) betrifft die Einzelbestimmungen.

## Befunde

* **Reihenfolge (`einkommen_hoechstens_einkuenfte`):** Sonderausgaben, außergewöhnliche Belastungen und
  Freibeträge senken das Einkommen, nie darüber hinaus: Das Einkommen ist nie höher als der Gesamtbetrag
  der Einkünfte.
* **Zahnarztrechnung ohne Wirkung (`zahnersatz_ohne_wirkung` im Fall 2.6):** Bei durchschnittlichem
  Einkommen bleibt eine mittlere Krankheitsrechnung unter dem Selbstbehalt.
* **Mehr Belastung, nie mehr Tarifsteuer (`mehr_belastung_nie_mehr_tarifsteuer`).**
* **Sechstel-Bezüge in der Veranlagung (`sechstel_nach_veranlagung`):** Bis zur Freigrenze von 2 615 Euro
  (sonstige Bezüge innerhalb des Jahressechstels) fällt die Steuer auf das 13. und 14. Gehalt in der
  Veranlagung weg, auch wenn der Arbeitgeber 6 % einbehalten hat; knapp darüber gilt die Einschleifung.
* **Keine Rundung bei Gutschriften:** Die Rundung auf volle Euro (§ 39 Abs 3) nimmt das Modell nur für
  eine positive Steuer vor (`rundeEuro`).

**Annahmen:** Alle Posten sind Parameter in Cent; die Lohnsteuer des Arbeitgebers (`einbehaltenCent`)
ist ein Parameter. Die Steuer auf die Sechstel-Bezüge rechnet das Modell wie die Veranlagung nach
§ 41 Abs 4 (nicht wie der Lohnsteuerabzug nach § 67 Abs 1): bei sonstigen Bezügen innerhalb des
Jahressechstels bis zur Freigrenze (2 615 Euro) fällt sie weg, knapp darüber gilt die Einschleifung.
Übersteigen die sonstigen Bezüge das Jahressechstel, zieht das Modell den ganzen SV-Beitrag der
sonstigen Bezüge vom Teil innerhalb des Sechstels ab (nicht anteilig auf den Rest). Negative Einkünfte werden nicht gegen andere ausgeglichen (der Gesamtbetrag ist
`max 0`). Die Sonderausgaben und die außergewöhnliche Belastung ziehen höchstens das vorhandene
Einkommen ab. Die Sechstel-Bezüge werden nach `Sonderzahlungen.aufteilen` mit festen Steuersätzen
besteuert; ein Teil nach Abs 10 (`tarifBasis`) wird dem Tarif unterworfen.

## Nicht modelliert

* Verlustausgleich, andere Einkunftsarten, Freibetrag nach § 105 und ab 2027 der Aktivitätsfreibetrag nach § 105a
  (BGBl. I Nr. 88/2026), der Progressionsvorbehalt,
  der Familienbonus Plus, der Alleinverdiener- und Alleinerzieherabsetzbetrag (Parameter im Aufrufer),
  der Kindermehrbetrag und die Negativsteuer (Erstattung der SV-Beiträge), sie stehen in
  `Absetzbetraege`.
* Die Berechnung der Lohnsteuer des Arbeitgebers (§ 66, Lohnsteuertarif), die Berücksichtigung der
  Lohnsteuer im Lohnzettel (§ 84) und der Abzug der Lohnsteuer von der Steuerschuld im Einzelnen
  (§ 46: Anrechnung).
* Die Rundung der Steuer genau nach § 39 Abs 3 bei Absetzbeträgen unter null.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 2, § 39 Abs 3 EStG (Rechenkette der Arbeitnehmerveranlagung) | `einkommen_hoechstens_einkuenfte`, `mehr_belastung_nie_mehr_tarifsteuer`, `rundung_unter_einem_euro`

namespace AustrianLawLean.EStG.Lohnsteuer

open Absetzbetraege (Betraege)

/-- Ein Arbeitnehmer-Jahr (alle Beträge in Cent). -/
structure Jahresfall where
  /-- Die laufenden Bezüge des Jahres, brutto, tariflich versteuert. -/
  laufendCent : Nat
  /-- Pflichtbeiträge zur Sozialversicherung (§ 16 Abs 1 Z 4), die auf die laufenden Bezüge
      entfallen. -/
  svLaufendCent : Nat
  /-- Sonstige Bezüge (13. und 14. Monatsbezug) und die darauf entfallenden SV-Beiträge (Abs 12). -/
  sonstigeCent : Nat := 0
  svSonstigeCent : Nat := 0
  /-- Pendlerpauschale: Art, Entfernung in Metern, Dienstwagen, Fahrtage je Monat und Zuschuss des
      Arbeitgebers für die Fahrkarte. -/
  pendlerart : Werbungskosten.Pendlerart := .klein
  meter : Nat := 0
  dienstwagen : Bool := false
  tageProMonat : List Nat := []
  arbeitgeberKartenCent : Nat := 0
  /-- Andere Werbungskosten ohne Anrechnung auf den Pauschbetrag (Gewerkschaftsbeitrag u. a.). -/
  weitereOhneAnrechnungCent : Nat := 0
  /-- Nachgewiesene übrige Werbungskosten (etwa Fortbildung). -/
  nachgewiesenCent : Nat := 0
  /-- Sonderausgaben. -/
  sa : Sonderausgaben.Eingabe := {}
  /-- Verhältnisse für den Selbstbehalt. -/
  verhaeltnisse : Belastung.Verhaeltnisse := {}
  /-- Außergewöhnliche Belastung mit Selbstbehalt (Krankheit, Begräbnis u. a.). -/
  belastungCent : Nat := 0
  /-- Abzüge ohne Selbstbehalt (Freibetrag für Behinderte, Katastrophenschäden, Ausbildung). -/
  ohneSelbstbehaltCent : Nat := 0
  /-- Die vom Arbeitgeber einbehaltene Lohnsteuer des Jahres (für die Gutschrift). -/
  einbehaltenCent : Nat := 0

/-- Das Ergebnis der Jahresrechnung. -/
structure Ergebnis where
  /-- Einkünfte aus nichtselbständiger Arbeit (Bezüge minus Werbungskosten), mit Vorzeichen. -/
  einkuenfte : Int
  /-- Das Einkommen (Tarifbemessung), nicht negativ. -/
  einkommen : Nat
  /-- Tarifsteuer nach § 33 Abs 1 (ohne Rundung), in Cent. -/
  tarifSteuer : Nat
  /-- Verkehrsabsetzbetrag und Pendlereuro. -/
  absetz : Nat
  /-- Steuer auf die Sechstel-Bezüge in der Veranlagung nach § 41 Abs 4: neu berechnet (Einschleifung),
      null bis zur Freigrenze, darüber (Bemessungsgrundlage über 25 000 Euro) die feste Steuer nach
      § 67 Abs 1. -/
  sechstelSteuer : Nat
  /-- Die Steuer insgesamt (auf volle Euro gerundet, wenn positiv), in Cent. -/
  steuer : Int
  /-- Gutschrift (positiv) oder Nachzahlung (negativ): einbehaltene Lohnsteuer minus Steuer. -/
  gutschrift : Int

/-- § 39 Abs 3: Auf volle Euro runden (nur für eine positive Steuer; Beträge unter 50 Cent ab-, ab 50
    Cent aufrunden). Negative Beträge bleiben unberührt. -/
def rundeEuro (x : Int) : Int := if 0 < x then ((x + 50) / 100) * 100 else x

/-- Das Pendlerpauschale des Falles in Cent. -/
def pendlerCent (f : Jahresfall) : Nat :=
  Werbungskosten.jahrespauschaleCent f.dienstwagen f.pendlerart f.meter f.tageProMonat f.arbeitgeberKartenCent

/-- Die Jahresrechnung für das Kalenderjahr mit dem Tarif `t`, den Beträgen `b` und den Werten `w`.
    Schritte: Aufteilung der sonstigen Bezüge (§ 67), Einkünfte (§ 16), Sonderausgaben (§ 18),
    außergewöhnliche Belastung (§§ 34, 35), Tarif (§ 33 Abs 1), Verkehrsabsetzbetrag und Pendlereuro
    (§ 33 Abs 5), Steuer auf Sechstel-Bezüge nach § 41 Abs 4 (`Veranlagung.neuberechnung`). -/
def rechne (t : Tarif.Tarif) (b : Betraege) (w : Sonderzahlungen.Werte) (f : Jahresfall) : Ergebnis :=
  let aufteilung := Sonderzahlungen.aufteilen w
    { sonstigeCent := f.sonstigeCent, svCent := f.svSonstigeCent, laufendJahrCent := f.laufendCent }
  let wk : Werbungskosten.Eingabe :=
    { bezuegeCent := f.laufendCent + aufteilung.tarifBasis
      ohneAnrechnungCent := f.svLaufendCent + pendlerCent f + f.weitereOhneAnrechnungCent
      nachgewiesenCent := f.nachgewiesenCent }
  let einkuenfte := Werbungskosten.einkuenfteCent wk
  let gde : Nat := einkuenfte.toNat
  let sa := min gde (Sonderausgaben.abzugCent f.sa gde)
  let vorAgb := gde - sa
  let selbstbehaltBasis := vorAgb + aufteilung.festBasis
  let agb := Belastung.abzugCent f.verhaeltnisse selbstbehaltBasis f.belastungCent + f.ohneSelbstbehaltCent
  let einkommen := vorAgb - min vorAgb agb
  let tarifSteuer := Tarif.steuerGenau t einkommen / 100
  let hatPendler := Werbungskosten.hatPendlerpauschale f.dienstwagen f.pendlerart f.meter f.tageProMonat
    f.arbeitgeberKartenCent
  let absetz := Absetzbetraege.verkehrsabsetzbetragCent b true hatPendler einkommen +
    Werbungskosten.pendlereuroJahrCent f.dienstwagen f.pendlerart f.meter f.tageProMonat
  -- § 41 Abs 4: In der Veranlagung entfällt die feste Steuer und wird neu berechnet, wenn die sonstigen
  -- Bezüge innerhalb des Jahressechstels (brutto) die Freigrenze übersteigen.
  let sechstel : Nat :=
    match Veranlagung.neuberechnung w (aufteilung.festBasis + aufteilung.svAbzug) aufteilung.festBasis with
    | .keineNeuberechnung => 0
    | .neuberechnet s => s
    | .ausserhalbModell => aufteilung.festSteuer
  let steuerOhneRundung : Int := Absetzbetraege.steuerNachAbsetzbetraegen tarifSteuer 0 absetz + sechstel
  let steuer := rundeEuro steuerOhneRundung
  { einkuenfte := einkuenfte, einkommen := einkommen, tarifSteuer := tarifSteuer, absetz := absetz,
    sechstelSteuer := sechstel, steuer := steuer, gutschrift := (f.einbehaltenCent : Int) - steuer }

/-- Das Einkommen ist nie höher als der Gesamtbetrag der Einkünfte (nie unter null). -/
theorem einkommen_hoechstens_einkuenfte (t : Tarif.Tarif) (b : Betraege) (w : Sonderzahlungen.Werte)
    (f : Jahresfall) : ((rechne t b w f).einkommen : Int) ≤ max 0 (rechne t b w f).einkuenfte := by
  unfold rechne
  dsimp only
  omega

/-- Mehr außergewöhnliche Belastung bedeutet nie ein höheres Einkommen. -/
theorem mehr_belastung_nie_hoeheres_einkommen (t : Tarif.Tarif) (b : Betraege)
    (w : Sonderzahlungen.Werte) (f : Jahresfall) (extra : Nat) :
    (rechne t b w { f with belastungCent := f.belastungCent + extra }).einkommen ≤
      (rechne t b w f).einkommen := by
  have h : ∀ (v : Belastung.Verhaeltnisse) (e x y : Nat), x ≤ y →
      Belastung.abzugCent v e x ≤ Belastung.abzugCent v e y := by
    intro v e x y hxy
    unfold Belastung.abzugCent
    omega
  have k : ∀ v a1 a2 : Nat, a1 ≤ a2 → v - min v a2 ≤ v - min v a1 := by
    intro v a1 a2 h
    omega
  unfold rechne
  dsimp only
  exact k _ _ _ (Nat.add_le_add_right (h _ _ _ _ (by omega)) _)

/-- Mehr außergewöhnliche Belastung bedeutet nie mehr Tarifsteuer. -/
theorem mehr_belastung_nie_mehr_tarifsteuer (t : Tarif.Tarif) (b : Betraege)
    (w : Sonderzahlungen.Werte) (f : Jahresfall) (extra : Nat) :
    (rechne t b w { f with belastungCent := f.belastungCent + extra }).tarifSteuer ≤
      (rechne t b w f).tarifSteuer := by
  have h := mehr_belastung_nie_hoeheres_einkommen t b w f extra
  have hm := Tarif.monoton t h
  unfold rechne
  dsimp only at *
  exact Nat.div_le_div_right hm

/-- Die Rundung ändert eine positive Steuer um weniger als einen Euro. -/
theorem rundung_unter_einem_euro (x : Int) (h : 0 < x) : rundeEuro x - x < 100 ∧ x - rundeEuro x ≤ 50 := by
  unfold rundeEuro
  simp only [h, ite_true]
  omega

/-- Die Rundung: 100,49 Euro auf 100 Euro, 100,50 Euro auf 101 Euro, eine Erstattung bleibt unberührt. -/
theorem runde_beispiele :
    rundeEuro 10049 = 10000 ∧ rundeEuro 10050 = 10100 ∧ rundeEuro (-12345) = -12345 ∧ rundeEuro 0 = 0 := by
  decide

/-- Die Steuer auf die Sechstel-Bezüge folgt in der Veranlagung § 41 Abs 4, nicht dem Lohnsteuerabzug:
    Bei laufenden Bezügen von 36 000 Euro (Sechstel 6 000 Euro) und sonstigen Bezügen von 2 000 Euro
    (Freigrenze 2 615 Euro) fällt sie weg, obwohl der Lohnsteuerabzug 82,80 Euro einbehalten hätte; bei
    2 700 Euro und 100 Euro SV gilt die Einschleifung (33 Euro statt 118,80 Euro). -/
theorem sechstel_nach_veranlagung :
    let f : Jahresfall := { laufendCent := 3600000, svLaufendCent := 0, sonstigeCent := 200000 }
    (rechne Tarif.tarif2026 Absetzbetraege.betraege2026 Sonderzahlungen.werte2026 f).sechstelSteuer = 0 ∧
    Sonderzahlungen.festSteuerCent 200000 = 8280 ∧
    (rechne Tarif.tarif2026 Absetzbetraege.betraege2026 Sonderzahlungen.werte2026
      { f with sonstigeCent := 270000, svSonstigeCent := 10000 }).sechstelSteuer = 3300 ∧
    Sonderzahlungen.festSteuerCent 260000 = 11880 := by
  decide

end AustrianLawLean.EStG.Lohnsteuer
