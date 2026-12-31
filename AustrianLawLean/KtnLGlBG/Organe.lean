import AustrianLawLean.KtnLGlBG.Verfahren

/-!
# Kärntner Landes-Gleichbehandlungsgesetz 2022: Förder- und Gleichstellungsgebot, Kommission und Berichte

Keine Rechtsauskunft. Siehe README.

Gesetz: Kärntner Landes-Gleichbehandlungsgesetz 2022 (K-LGlBG 2022), Gesetzesnummer 20000387, in Kraft seit 1. 1. 2022. Quellen
(RIS, Landesnormen, CC BY 4.0): § 41 (LKT40019514, seit 1. 5. 2024), § 54 (LKT40015927), § 55 (LKT40015928), § 70 (LKT40015943), § 72 (LKT40015945).
Frühere Fassung zum Vergleich: § 41 (LKT40015914, bis 30. 4. 2024; geändert sind nur die Namen der Modellfunktionen in Abs 3,
die Regel der Abs 1 und 2 ist gleich).

## Geltungsbeginn

Das Gesetz gilt seit 1. 1. 2022 (`geltungsbeginnOrganeKtn`); davor beantwortet das Modell die Fragen mit `none`. Die
Senatsbesetzung gilt für nach dem neuen Gesetz bestellte Kommissionen (§ 79 Abs 2). Die Kommissionsmitglieder
waren binnen drei Monaten danach neu zu bestellen (§ 79 Abs 2).

## Lesarten und Annahmen

* **Unterrepräsentation** (§ 41 Abs 1 und 2): weniger als 50 v. H. der dauernd Beschäftigten (Aufnahme) bzw. der Funktionen
  (höherwertige Verwendung) eines Bereichs nach Abs 3; bei genau der Hälfte ist keines der Geschlechter unterrepräsentiert.
  Welche Modellstellen zu welchem Bereich gehören (Abs 3) ist nicht abgebildet.
* **Wortlaut der Aufnahmeregel:** Abs 1 vergleicht mit „die bestgeeignetste Mitbewerberin“ auch dort, wo das andere Geschlecht
  männlich ist; das Modell liest es als Person des überrepräsentierten Geschlechts (Lesart).
* **Karenzurlaub** (§ 70 Abs 1): Anders als Tirol (§ 54 Abs 1) und das Burgenland (§ 46 Abs 1) nennt Kärnten ihn nicht. Ob ein
  Karenzurlaub von mehr als drei Monaten als Urlaub zählt, ist `offen`; bis drei Monate ruht seinetwegen nichts.
* **Ende der Fristen** (ein Monat in § 55 Abs 4, drei Monate in § 72): mit und ohne Verschiebung nach § 33 Abs 2 AVG,
  dazwischen `offen`.

## Rechtsprechung

Die Abfrage vom 29. 12. 2026 in den Rechtssätzen (Stichwort ‚Landes-Gleichbehandlungsgesetz Kärnten‘, Justiz und
Landesverwaltungsgericht, siehe `KtnLGlBG.Entschaedigung`) ergab keine Treffer. Für die Bestimmungen dieses Moduls wurde nicht
eigens gesucht.

## Nicht modelliert

* Die Frauenförderung im Landesbereich (§§ 38 bis 40) und die Vorsitzführung der Senate (§ 55 Abs 6).
* Die Qualifikationen der ständigen Mitglieder (§ 54 Abs 2) und der erste Bericht binnen zwei Jahren (§ 79 Abs 13).
* Die Zuordnung der Modellstellen zu den Bereichen (§ 41 Abs 3 und 4).
-/

-- Modultabelle: §§ 41 Abs 1, 2 und 5, 54 Abs 1 bis 5, 55 Abs 1 und 4, 70 Abs 1, 2 und 4, 72 Abs 1, 2 und 4 K-LGlBG 2022 | `unterrepraesentiertKtn`, `vorrangKtn`, `senatEinsBesetzungKtn`, `berichtUeberfaelligKtn`

namespace AustrianLawLean.KtnLGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-!
@nicht-modelliert 20000387/p41@LKT40019514/abs3: Aufzählung der Bereiche nach Modellfunktionen und Gehaltsklassen.
@nicht-modelliert 20000387/p41@LKT40019514/abs4: Zuordnung nach dem Stellenplan.
@nicht-modelliert 20000387/p54@LKT40015927/abs6: Besetzung des Senats II (Landeslehrpersonen).
@nicht-modelliert 20000387/p54@LKT40015927/abs7: Besetzung des Senats II für die land- und forstwirtschaftlichen Fachschulen.
@nicht-modelliert 20000387/p55@LKT40015928/abs2: Bestellende Stellen des Senats II.
@nicht-modelliert 20000387/p55@LKT40015928/abs3: Ersatzmitglieder in gleicher Weise.
@nicht-modelliert 20000387/p55@LKT40015928/abs5: Wiederbestellungen sind zulässig, ohne Voraussetzung.
@nicht-modelliert 20000387/p55@LKT40015928/abs6: Wahl des Vorsitzes.
@nicht-modelliert 20000387/p70@LKT40015943/abs3: Enthebung aus wichtigem Grund; der Grund ist eine Wertung des bestellenden Organs.
@nicht-modelliert 20000387/p72@LKT40015945/abs3: Veröffentlichung nach Kenntnisnahme ohne Frist.
@nicht-modelliert 20000387/p72@LKT40015945/abs5: Veröffentlichung nach Kenntnisnahme ohne Frist.
-/

/-- Das Inkrafttreten (§ 78 Abs 1). -/
def geltungsbeginnOrganeKtn : Datum := ⟨2022, 1, 1⟩

/-! ## Förder- und Gleichstellungsgebot (§ 41) -/

/-- Die Geschlechter der Regel des § 41. -/
inductive Geschlecht where
  | frau
  | mann
  deriving DecidableEq, Repr

/-- Das unterrepräsentierte Geschlecht bei `frauen` von `gesamt` dauernd Beschäftigten (Abs 1) oder Funktionen (Abs 2) eines
Bereichs: weniger als 50 v. H. `none`: keines (genau die Hälfte), leerer Bereich oder mehr Frauen als insgesamt.
@key 20000387/p41@LKT40019514/abs1
@key 20000387/p41@LKT40019514/abs2 -/
def unterrepraesentiertKtn (frauen gesamt : Nat) : Option Geschlecht :=
  if gesamt = 0 || gesamt < frauen then none
  else if 2 * frauen < gesamt then some .frau else if 2 * (gesamt - frauen) < gesamt then some .mann else none

example : unterrepraesentiertKtn 4 10 = some .frau := by decide
example : unterrepraesentiertKtn 6 10 = some .mann := by decide
example : unterrepraesentiertKtn 5 10 = none := by decide
example : unterrepraesentiertKtn 5 11 = some .frau ∧ unterrepraesentiertKtn 6 11 = some .mann := by decide
example : unterrepraesentiertKtn 0 0 = none ∧ unterrepraesentiertKtn 11 10 = none := by decide

/-- **Satz:** Nie sind beide Geschlechter unterrepräsentiert; wer unterrepräsentiert ist, hat weniger als die Hälfte. -/
theorem unterrepraesentiert_weniger_als_haelfte_ktn (f g : Nat) :
    (unterrepraesentiertKtn f g = some .frau → 2 * f < g) ∧ (unterrepraesentiertKtn f g = some .mann → 2 * (g - f) < g) := by
  unfold unterrepraesentiertKtn
  constructor
  · intro h
    by_cases h0 : (g = 0 || g < f) = true
    · simp [h0] at h
    · by_cases h1 : 2 * f < g
      · exact h1
      · by_cases h2 : 2 * (g - f) < g <;> simp [h0, h1, h2] at h
  · intro h
    by_cases h0 : (g = 0 || g < f) = true
    · simp [h0] at h
    · by_cases h1 : 2 * f < g
      · simp [h0, h1] at h
      · by_cases h2 : 2 * (g - f) < g
        · exact h2
        · simp [h0, h1, h2] at h

example : 2 * 4 < 10 := (unterrepraesentiert_weniger_als_haelfte_ktn 4 10).1 (by decide)

/-- Vorrang: Eine gleich geeignete Person des unterrepräsentierten Geschlechts ist bevorzugt, außer in der Person der
Mitbewerberin oder des Mitbewerbers liegende Gründe überwiegen; solche Gründe dürfen nicht diskriminierend wirken (Abs 5).
`diskriminierend`: ob die Gegengründe unmittelbar oder mittelbar diskriminieren. `ausschreibungVor2022`: Die Aufnahme war
beim Inkrafttreten schon ausgeschrieben (§ 79 Abs 15: dann gilt § 26 des alten Gesetzes). `none`: Aufnahme oder Bestellung vor
dem 1. 1. 2022, alte Ausschreibung, leerer oder unmöglicher Bereich.
@key 20000387/p41@LKT40019514/abs1
@key 20000387/p41@LKT40019514/abs2
@key 20000387/p41@LKT40019514/abs5 -/
def vorrangKtn (tag : Datum) (ausschreibungVor2022 : Bool) (bewerber : Geschlecht) (frauen gesamt : Nat)
    (gleichGeeignet gruendeUeberwiegen diskriminierend : Wertung) : Option Wertung :=
  if !Datum.le geltungsbeginnOrganeKtn tag || ausschreibungVor2022 || gesamt = 0 || gesamt < frauen then none
  else some (if unterrepraesentiertKtn frauen gesamt = some bewerber then
      Wertung.und gleichGeeignet (Wertung.nicht (Wertung.und gruendeUeberwiegen (Wertung.nicht diskriminierend)))
    else .nein)

example : vorrangKtn ⟨2027, 1, 1⟩ false .frau 4 10 .ja .nein .nein = some .ja := by decide
example : vorrangKtn ⟨2027, 1, 1⟩ false .mann 4 10 .ja .nein .nein = some .nein := by decide
example : vorrangKtn ⟨2027, 1, 1⟩ false .mann 6 10 .ja .nein .nein = some .ja := by decide
example : vorrangKtn ⟨2027, 1, 1⟩ false .frau 5 10 .ja .nein .nein = some .nein := by decide
example : vorrangKtn ⟨2027, 1, 1⟩ false .frau 4 10 .nein .nein .nein = some .nein := by decide
example : vorrangKtn ⟨2027, 1, 1⟩ false .frau 4 10 .ja .ja .nein = some .nein := by decide
example : vorrangKtn ⟨2027, 1, 1⟩ false .frau 4 10 .ja .ja .ja = some .ja := by decide
example : vorrangKtn ⟨2027, 1, 1⟩ false .frau 4 10 .ja .offen .nein = some .offen := by decide
example : vorrangKtn ⟨2027, 1, 1⟩ true .frau 4 10 .ja .nein .nein = none ∧
    vorrangKtn ⟨2027, 1, 1⟩ false .frau 0 0 .ja .nein .nein = none := by decide
example : vorrangKtn ⟨2021, 12, 31⟩ false .frau 4 10 .ja .nein .nein = none := by decide

/-! ## Senat I der Kommission (§ 54) -/

/-- Der Bereich des Anlassfalls (§ 54 Abs 3 bis 5). -/
inductive Anlassbereich where
  | land
  /-- Gemeinde oder Gemeindeverband; `personalvertretung`: ob dort eine eingerichtet ist. -/
  | gemeinde (personalvertretung : Bool)
  | krankenanstalten
  deriving DecidableEq, Repr

/-- Die Mitglieder des Senats I: die ständigen und die für den Anlassfall entsendeten. -/
structure Senatsbesetzung where
  staendige : Nat
  personalvertretung : Nat
  gewerkschaft : Nat
  gemeinden : Nat
  deriving DecidableEq, Repr

/-- Die Besetzung nach dem Anlassbereich.
@key 20000387/p54@LKT40015927/abs1
@key 20000387/p54@LKT40015927/abs2
@key 20000387/p54@LKT40015927/abs3
@key 20000387/p54@LKT40015927/abs4
@key 20000387/p54@LKT40015927/abs5 -/
def senatEinsSitzeKtn : Anlassbereich → Senatsbesetzung
  | .land => ⟨3, 1, 2, 0⟩
  | .gemeinde true => ⟨3, 1, 2, 2⟩
  | .gemeinde false => ⟨3, 0, 3, 2⟩
  | .krankenanstalten => ⟨3, 1, 2, 0⟩

/-- Die Besetzung des Senats I, der am `stichtag` befasst wird. `none`: vor dem 1. 1. 2022.
@key 20000387/p54@LKT40015927/abs1 -/
def senatEinsBesetzungKtn (stichtag : Datum) (b : Anlassbereich) : Option Senatsbesetzung :=
  if !Datum.le geltungsbeginnOrganeKtn stichtag then none else some (senatEinsSitzeKtn b)

/-- Die Zahl der Mitglieder. -/
def Senatsbesetzung.groesse (s : Senatsbesetzung) : Nat := s.staendige + s.personalvertretung + s.gewerkschaft + s.gemeinden

example : (senatEinsSitzeKtn .land).groesse = 6 ∧ (senatEinsSitzeKtn (.gemeinde true)).groesse = 8 ∧
    (senatEinsSitzeKtn (.gemeinde false)).groesse = 8 ∧ (senatEinsSitzeKtn .krankenanstalten).groesse = 6 := by decide
example : senatEinsBesetzungKtn ⟨2022, 1, 1⟩ .land = some (senatEinsSitzeKtn .land) ∧
    senatEinsBesetzungKtn ⟨2021, 12, 31⟩ .land = none := by decide

/-- **Satz:** Ohne Gemeinde-Personalvertretung bleibt die Größe gleich, ein weiteres Gewerkschaftsmitglied tritt an die Stelle. -/
theorem groesse_ohne_personalvertretung_ktn :
    (senatEinsSitzeKtn (.gemeinde false)).groesse = (senatEinsSitzeKtn (.gemeinde true)).groesse ∧
    (senatEinsSitzeKtn (.gemeinde false)).gewerkschaft = (senatEinsSitzeKtn (.gemeinde true)).gewerkschaft + 1 := by
  decide

/-- Funktionsdauer der Senatsmitglieder: fünf Jahre (§ 55 Abs 1 und 2; Ende am Jahrestag als Lesart).
@key 20000387/p55@LKT40015928/abs1 -/
def funktionsablaufSenatKtn (bestellt : Datum) : Datum := Datum.plusJahre bestellt 5

example : funktionsablaufSenatKtn ⟨2022, 3, 15⟩ = ⟨2027, 3, 15⟩ := by decide

/-- Geht das Bestellungsrecht auf die Landesregierung über, weil die Institution nicht binnen eines Monats nach der Aufforderung
bestellt oder vorgeschlagen hat? `vollstaendigAm`: der Tag, an dem sie vollständig nachgekommen ist (`none`: nicht). Nach dem
Übergang ist auf Vorschläge nicht Bedacht zu nehmen. `none`: Aufforderung vor dem 1. 1. 2022.
@key 20000387/p55@LKT40015928/abs4 -/
def bestellrechtBeiLandesregierungKtn (aufforderung heute : Datum) (vollstaendigAm : Option Datum) : Option Wertung :=
  if !Datum.le geltungsbeginnOrganeKtn aufforderung then none
  else some (Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate aufforderung 1)
    (match vollstaendigAm with | some d => if Datum.le d heute then d else heute | none => heute)))

/- Aufforderung Montag, 1. 2. 2027: Ende Montag, 1. 3. 2027. -/
example : bestellrechtBeiLandesregierungKtn ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ none = some .nein := by decide +kernel
example : bestellrechtBeiLandesregierungKtn ⟨2027, 2, 1⟩ ⟨2027, 3, 2⟩ none = some .ja := by decide +kernel
example : bestellrechtBeiLandesregierungKtn ⟨2027, 2, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 1⟩) = some .nein := by decide +kernel
example : bestellrechtBeiLandesregierungKtn ⟨2021, 12, 31⟩ ⟨2022, 3, 1⟩ none = none := by decide

/-! ## Ruhen und Enden (§ 70) -/

/-- Umstände, unter denen eine Funktion ruhen kann. -/
inductive Ruhensumstand where
  | disziplinarverfahren
  | suspendierung
  | ausserdienststellung
  /-- Urlaub vom Tag `von` bis zum Tag `bis`. -/
  | urlaub (von bis : Datum)
  /-- Karenzurlaub vom Tag `von` bis zum Tag `bis`. -/
  | karenzurlaub (von bis : Datum)
  /-- Präsenz-, Ausbildungs- oder Zivildienst. -/
  | praesenzAusbildungsZivildienst
  deriving DecidableEq, Repr

/-- Ruht die Funktion am `stichtag` wegen des Umstands? Urlaub nur, wenn er länger als drei Monate dauert. `none`: vor dem
1. 1. 2022.
@key 20000387/p70@LKT40015943/abs1 -/
def funktionRuhtKtn (stichtag : Datum) (u : Ruhensumstand) : Option Wertung :=
  if !Datum.le geltungsbeginnOrganeKtn stichtag then none
  else some (match u with
    | .urlaub von bis => Wertung.ofBool (Datum.le (Datum.plusMonate von 3) bis)
    | .karenzurlaub von bis => if Datum.le (Datum.plusMonate von 3) bis then .offen else .nein
    | _ => .ja)

example : funktionRuhtKtn ⟨2027, 3, 1⟩ (.urlaub ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩) = some .nein ∧
    funktionRuhtKtn ⟨2027, 3, 1⟩ (.urlaub ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩) = some .ja := by decide
example : funktionRuhtKtn ⟨2027, 3, 1⟩ (.karenzurlaub ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩) = some .offen ∧
    funktionRuhtKtn ⟨2027, 3, 1⟩ (.karenzurlaub ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩) = some .nein ∧
    funktionRuhtKtn ⟨2027, 3, 1⟩ .suspendierung = some .ja ∧ funktionRuhtKtn ⟨2021, 12, 31⟩ .suspendierung = none := by decide

/-- Endegründe des § 70 Abs 2. -/
inductive EndegrundKtn where
  | funktionsdauerAbgelaufen
  | disziplinarstrafeRechtskraeftig
  | ausOeffentlichemDienstAusgeschieden
  | verzicht
  | vorausgesetzteFunktionWeggefallen
  deriving DecidableEq, Repr

/-- Endet die Funktion? Beim Ablauf der Dauer erst mit der Neubestellung (Abs 4; Lesart: geht Abs 2 Z 1 vor).
@key 20000387/p70@LKT40015943/abs2
@key 20000387/p70@LKT40015943/abs4 -/
def funktionEndetKtn (stichtag : Datum) (neueBestellt : Bool) (grund : EndegrundKtn) : Option Bool :=
  if !Datum.le geltungsbeginnOrganeKtn stichtag then none
  else some (match grund with
    | .funktionsdauerAbgelaufen => neueBestellt
    | _ => true)

example : funktionEndetKtn ⟨2027, 3, 1⟩ false .funktionsdauerAbgelaufen = some false ∧
    funktionEndetKtn ⟨2027, 3, 1⟩ true .funktionsdauerAbgelaufen = some true ∧
    funktionEndetKtn ⟨2027, 3, 1⟩ false .verzicht = some true ∧ funktionEndetKtn ⟨2021, 12, 31⟩ false .verzicht = none := by
  decide

/-! ## Tätigkeitsberichte (§ 72) -/

/-- Ist am `tag` der nächste Bericht überfällig, wenn der letzte am `letzter` erstattet wurde? Spätestens alle zwei Jahre;
`offen` zwischen dem Jahrestag und dem verschobenen Ende. `none`: letzter Bericht vor dem 1. 1. 2022. Für die
Gleichbehandlungsbeauftragte der Landeskrankenanstalten gilt das sinngemäß (Abs 6; zusätzlich ist dem zuständigen Organ der
KABEG zu berichten, was hier nicht abgebildet ist).
@key 20000387/p72@LKT40015945/abs6
@key 20000387/p72@LKT40015945/abs1
@key 20000387/p72@LKT40015945/abs4 -/
def berichtUeberfaelligKtn (letzter tag : Datum) : Option Wertung :=
  if !Datum.le geltungsbeginnOrganeKtn letzter then none
  else some (Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzter 2) tag))

/- Letzter Bericht Freitag, 1. 3. 2024: Jahrestag Sonntag, 1. 3. 2026. -/
example : berichtUeberfaelligKtn ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ = some .nein := by decide +kernel
example : berichtUeberfaelligKtn ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩ = some .offen := by decide +kernel
example : berichtUeberfaelligKtn ⟨2024, 3, 1⟩ ⟨2026, 3, 3⟩ = some .ja := by decide +kernel
example : berichtUeberfaelligKtn ⟨2021, 3, 1⟩ ⟨2026, 3, 3⟩ = none := by decide

/-- Ob die Vorlage an den Landtag (Abs 2) oder an den Gemeinderat (Abs 4, Stadtsenat) binnen drei Monaten ab Erstattung des
Berichts erfolgte. `none`: Bericht vor dem 1. 1. 2022 oder Vorlage vor dem Bericht.
@key 20000387/p72@LKT40015945/abs2
@key 20000387/p72@LKT40015945/abs4 -/
def vorlageRechtzeitigKtn (bericht vorlage : Datum) : Option Wertung :=
  if !Datum.le geltungsbeginnOrganeKtn bericht || Datum.lt vorlage bericht then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate bericht 3) vorlage)

example : vorlageRechtzeitigKtn ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = some .ja := by decide +kernel
example : vorlageRechtzeitigKtn ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .nein := by decide +kernel
example : vorlageRechtzeitigKtn ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = none := by decide

end AustrianLawLean.KtnLGlBG
