import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# ASVG: Haftung für Beitragsschulden (§ 67 ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 67 (`NOR40150987`).

Zitate:
* **§ 67 Abs 4 Satz 1 ASVG:** „für die Zeit von höchstens zwölf Monaten vom Tag des Erwerbes zurückgerechnet.“
* **§ 67 Abs 4 Satz 2:** „Im Fall einer Anfrage beim Versicherungsträger haftet er jedoch nur mit dem Betrag, der ihm als
  Rückstand ausgewiesen worden ist.“
* **§ 67 Abs 10 Satz 1:** „insoweit, als die Beiträge infolge schuldhafter Verletzung der den Vertretern auferlegten Pflichten
  nicht eingebracht werden können.“

## Rechtsprechung

* VwGH 29. 1. 2020, Ra 2019/08/0153 (`ECLI:AT:VWGH:2020:RA2019080153.L02`): »Unter dem im Gesetz verwendeten Begriff "Übereignung" ist die "Verschaffung der wirtschaftlichen Verfügungsmacht" anzusehen«. Die Übereignung ist Voraussetzung des Abs 4 und nicht eigens modelliert.
* VwGH 13. 11. 2026, Ra 2025/08/0117 (`ECLI:AT:VWGH:2026:RA2025080117.L03`): »Eine Haftung für den gesamten Rückstand würde sich aber nur dann ergeben, wenn genügend liquide Mittel zur Verfügung gestanden wären«. Bei Liquiditätsmangel haftet der Vertreter nur, soweit er die Gläubigergleichbehandlung verletzt; der Betrag ist Eingabe ursaechlicherAusfall.

Abgefragt: `ASVG §67 Abs4` (VwGH, 316 Treffer) und `§67 Abs10` (VwGH, 516 Treffer), je zehn geladen; zwei ausgewertet.

## Spannungen

**Wortlaut:**
* § 67 Abs 4 nennt weder, ob sich die zwölf Monate nach der Fälligkeit oder nach dem Beitragszeitraum richten, noch ob der Tag
  genau ein Jahr vor dem Erwerb dazugehört. Die Zeit ist Eingabe, der Grenztag ‚offen‘.
* § 67 Abs 6 lässt den nahestehenden Nachfolger ‚wie ein Erwerber gemäß Abs. 4‘ haften; ob die Ausnahmen des Abs 5 mitgelten,
  ist nicht gesagt.

## Befunde

* **Der Rückstand allein belegt die Vertreterhaftung nicht:** Sind Uneinbringlichkeit, Pflichtverletzung, Verschulden oder
  Kausalität offen, ist auch die Haftung offen (`asvg_vertreterHaftung67`).

## Annahmen

Die wirtschaftliche Zurechnung nach Abs 8 Satz 2 ist im Anteil am Betriebskapital bereits berücksichtigt. Nachweise der
Unkenntnis sind Wertungen; `ja` heißt: nachgewiesen.

## Nicht modelliert

§ 1409 ABGB und § 38 UGB (die daneben weitergelten), die sinngemäße Anwendung der §§ 22 bis 24 BAO, die Verjährung (siehe
`ASVG.Verjaehrung68`) und das Verfahren des Haftungsbescheids.

## Stellen

@nicht-modelliert p67/abs8/satz3: Verweis auf die §§ 22 bis 24 BAO

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 67 ASVG (Haftung von Mitdienstgebern, Erwerbern, Nahestehenden und Vertretern) | `asvg_erwerberHaftung67`, `asvg_vertreterHaftung67`

namespace AustrianLawLean.ASVG.Beitragshaftung67

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Umstände der Absätze 1 bis 3. -/
structure Mitwirkende where
  /-- mehrere Dienstgeber beschäftigen im Einvernehmen dieselbe Person -/
  einvernehmenDieselbePerson : Bool
  /-- in einer die Pflichtversicherung begründenden Weise -/
  pflichtversichernd : Bool
  /-- Betrieb auf gemeinsame Rechnung -/
  gemeinsameRechnung : Bool
  /-- einheitlicher Plan (Mitunternehmer) oder getrennte Teile (Teilunternehmer) -/
  einheitlicherPlan : Bool
  /-- wirtschaftliche Gefahr oder Gewinn fällt vorwiegend einem anderen als dem Dienstgeber zu -/
  gefahrOderGewinnBeiAnderem : Bool

/-- § 67 Abs 1 bis 3: Welche der Absätze 1 bis 3 begründen die Haftung zur ungeteilten Hand? Eine leere Liste heißt nur, dass
    diese Absätze nicht greifen. Der gemeinsame Plan ist nach Abs 2 unerheblich.

    @key p67/abs1
    @key p67/abs2
    @key p67/abs3 -/
def solidarhaftungAus (m : Mitwirkende) : List Nat :=
  (if m.einvernehmenDieselbePerson && m.pflichtversichernd then [1] else []) ++
  (if m.gemeinsameRechnung then [2] else []) ++
  (if m.gefahrOderGewinnBeiAnderem then [3] else [])

/-- Art des Betriebserwerbs (§ 67 Abs 5). -/
inductive Erwerbsart where
  | rechtsgeschaeft
  | vollstreckungsverfahren
  | insolvenzmasse
  | treuhaenderUeberwachung
  deriving DecidableEq, Repr

/-- § 67 Abs 5: Gilt Abs 4 für diesen Erwerb?

    @key p67/abs5 -/
def abs4Anwendbar (a : Erwerbsart) : Bool := a == .rechtsgeschaeft

/-- § 67 Abs 4 Satz 1: Der Tag zwölf Monate vor dem Erwerb (29. Februar auf den 28.). -/
def zeitraumBeginn (erwerb : Datum) : Datum :=
  ⟨erwerb.jahr - 1, erwerb.monat, min erwerb.tag (Datum.tageImMonat (erwerb.jahr - 1) erwerb.monat)⟩

/-- § 67 Abs 4 Satz 1: Fällt die Zeit, für die die Beiträge geschuldet sind (zeit), in den Haftungszeitraum? Der Grenztag ein
    Jahr davor ist `offen`.

    @key p67/abs4/satz1 -/
def imHaftungszeitraum (zeit erwerb : Datum) : Wertung :=
  if zeit.lt (zeitraumBeginn erwerb) then .nein
  else if erwerb.lt zeit then .nein
  else if zeit = zeitraumBeginn erwerb then .offen
  else .ja

/-- § 67 Abs 4: Haftungsbetrag des Erwerbers in Cent: der Rückstand aus dem Zeitraum; hat er beim Träger angefragt, höchstens der
    ausgewiesene Betrag. Nach Vollstreckungs-, Insolvenz- oder Treuhandererwerb (Abs 5) keine Haftung nach Abs 4 (0).

    @key p67/abs4/satz2 -/
def erwerberHaftungsbetrag (art : Erwerbsart) (rueckstandImZeitraum : Nat) (ausgewiesen : Option Nat) : Nat :=
  if !abs4Anwendbar art then 0
  else match ausgewiesen with
    | some a => min a rueckstandImZeitraum
    | none => rueckstandImZeitraum

/-- Nahestehen zum Betriebsvorgänger (§ 67 Abs 7). -/
inductive Verwandtschaft where
  | ehegatteOderEingetragenerPartner
  | geradeLinie
  | seitenlinie (grad : Nat)
  | verschwaegertGerade
  | verschwaegertSeitenlinie (grad : Nat)
  | wahlOderPflegeElternKinder
  | lebensgefaehrte
  | naheNach32InsO
  | sonstige
  deriving DecidableEq, Repr

/-- § 67 Abs 7: Ist die Person Angehörige?

    @key p67/abs7/satz1
    @key p67/abs7/z1
    @key p67/abs7/z2
    @key p67/abs7/z3
    @key p67/abs7/z4
    @key p67/abs7/z5
    @key p67/abs7/z6 -/
def istAngehoerig : Verwandtschaft → Bool
  | .ehegatteOderEingetragenerPartner => true
  | .geradeLinie => true
  | .seitenlinie g => g == 2 || g == 3
  | .verschwaegertGerade => true
  | .verschwaegertSeitenlinie g => g == 2
  | .wahlOderPflegeElternKinder => true
  | .lebensgefaehrte => true
  | .naheNach32InsO => true
  | .sonstige => false

/-- § 67 Abs 8: Wesentlich beteiligt ist, wer mehr als ein Viertel am Betriebskapital hat (`anteil` von kapital).

    @key p67/abs8/satz1
    @key p67/abs8/satz2 -/
def wesentlichBeteiligt (anteil kapital : Nat) : Bool := decide (kapital < 4 * anteil)

/-- § 67 Abs 6: Haftet der Betriebsnachfolger wie ein Erwerber? Angehörige, wesentlich Beteiligte und Personen mit wesentlichem
    Einfluss auf die Geschäftsführung haften ohne Rücksicht auf das Rechtsgeschäft, außer sie weisen nach, die Schulden nicht
    gekannt und nicht kennen gekonnt zu haben. Nicht nahestehend: `nein` (Abs 6). Nach einem Erwerb nach Abs 5 ist die
    Anwendung offen.

    @key p67/abs6/satz1
    @key p67/abs6/z1
    @key p67/abs6/z2
    @key p67/abs6/z3 -/
def nachfolgerHaftet (art : Erwerbsart) (angehoerig wesentlich einfluss : Bool) (unkenntnisNachgewiesen : Wertung) : Wertung :=
  if angehoerig || wesentlich || einfluss then
    match unkenntnisNachgewiesen with
    | .ja => .nein
    | u => if art = .rechtsgeschaeft then u.nicht else .offen
  else .nein

/-- § 67 Abs 9: Haftet der Eigentümer mit den dem Betrieb dienenden Wirtschaftsgütern? Nur wesentlich Beteiligte und Personen
    mit wesentlichem Einfluss (Abs 6 Z 2 und 3), nicht Angehörige als solche.

    @key p67/abs9 -/
def sachhaftungEigentuemer (dientDemBetrieb fremdesEigentum wesentlich einfluss : Bool) (unkenntnisNachgewiesen : Wertung) :
    Wertung :=
  if dientDemBetrieb && fremdesEigentum && (wesentlich || einfluss) then unkenntnisNachgewiesen.nicht else .nein

/-- Wer vertritt (§ 67 Abs 10). -/
inductive Vertreter where
  | juristischePerson
  | personenhandelsgesellschaft
  | gesetzlichNatuerlichePerson
  | vermoegensverwalter
  | keinVertreterDieserArt
  deriving DecidableEq, Repr

/-- § 67 Abs 10: Haftet der Vertreter? Im Rahmen der Vertretungsmacht (beim Vermögensverwalter: soweit die Verwaltung reicht),
    wenn die Beiträge uneinbringlich sind, eine Pflicht verletzt wurde, schuldhaft, und deswegen. Jede Voraussetzung ist eine
    Wertung; aus dem Rückstand allein folgt nichts.

    @key p67/abs10/satz1
    @key p67/abs10/satz2 -/
def vertreterHaftet (v : Vertreter) (imRahmen : Bool) (uneinbringlich pflichtverletzung verschulden ursaechlich : Wertung) :
    Wertung :=
  if v = .keinVertreterDieserArt ∨ imRahmen = false then .nein
  else Wertung.und uneinbringlich (Wertung.und pflichtverletzung (Wertung.und verschulden ursaechlich))

/-- § 67 Abs 10: Umfang der Vertreterhaftung in Cent: nur der durch die Verletzung bedingte Ausfall, höchstens der Rückstand.
    Ohne festgestellten Ausfall `none`. -/
def vertreterHaftungsbetrag (rueckstand : Nat) (ursaechlicherAusfall : Option Nat) : Option Nat :=
  ursaechlicherAusfall.map (min rueckstand)

/-- Mehrere Absätze können nebeneinander greifen; der Arbeitsplan ändert bei gemeinsamer Rechnung nichts. -/
theorem asvg_solidarhaftung67 (p : Bool) :
    solidarhaftungAus ⟨true, true, true, p, true⟩ = [1, 2, 3] ∧ solidarhaftungAus ⟨true, false, false, p, false⟩ = [] ∧
    solidarhaftungAus ⟨false, true, false, p, false⟩ = [] ∧ solidarhaftungAus ⟨false, false, true, p, false⟩ = [2] := by
  cases p <;> decide

/-- Drei Ausnahmen des Abs 5. -/
theorem asvg_erwerbsart67 :
    abs4Anwendbar .rechtsgeschaeft = true ∧ abs4Anwendbar .vollstreckungsverfahren = false ∧
    abs4Anwendbar .insolvenzmasse = false ∧ abs4Anwendbar .treuhaenderUeberwachung = false := by decide

/-- Erwerb am 1. März 2026: Haftungszeit ab 1. März 2025 (dieser Tag offen) bis zum Erwerb. -/
theorem asvg_haftungszeitraum67 :
    imHaftungszeitraum ⟨2025, 2, 28⟩ ⟨2026, 3, 1⟩ = .nein ∧ imHaftungszeitraum ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧
    imHaftungszeitraum ⟨2025, 3, 2⟩ ⟨2026, 3, 1⟩ = .ja ∧ imHaftungszeitraum ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    imHaftungszeitraum ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .nein ∧ zeitraumBeginn ⟨2028, 2, 29⟩ = ⟨2027, 2, 28⟩ := by
  decide +kernel

/-- Anfrage deckelt, nie über den wirklichen Rückstand hinaus; Erwerb aus der Insolvenzmasse haftet nicht. -/
theorem asvg_erwerberHaftung67 :
    erwerberHaftungsbetrag .rechtsgeschaeft 1000 (some 600) = 600 ∧
    erwerberHaftungsbetrag .rechtsgeschaeft 1000 (some 1500) = 1000 ∧
    erwerberHaftungsbetrag .rechtsgeschaeft 1000 none = 1000 ∧ erwerberHaftungsbetrag .insolvenzmasse 1000 none = 0 := by
  decide

/-- Seitenverwandte zweiten und dritten Grades, Verschwägerte der Seitenlinie nur zweiten Grades. -/
theorem asvg_angehoerige67 :
    istAngehoerig (.seitenlinie 3) = true ∧ istAngehoerig (.seitenlinie 4) = false ∧
    istAngehoerig (.seitenlinie 1) = false ∧ istAngehoerig (.seitenlinie 2) = true ∧
    istAngehoerig (.verschwaegertSeitenlinie 2) = true ∧ istAngehoerig (.verschwaegertSeitenlinie 3) = false ∧
    istAngehoerig .ehegatteOderEingetragenerPartner = true ∧ istAngehoerig .geradeLinie = true ∧
    istAngehoerig .verschwaegertGerade = true ∧ istAngehoerig .wahlOderPflegeElternKinder = true ∧
    istAngehoerig .lebensgefaehrte = true ∧ istAngehoerig .naheNach32InsO = true ∧ istAngehoerig .sonstige = false := by
  decide

/-- Genau ein Viertel ist noch nicht wesentlich. -/
theorem asvg_wesentlichBeteiligt67 : wesentlichBeteiligt 25 100 = false ∧ wesentlichBeteiligt 26 100 = true := by decide

/-- Nahestehende haften bis zum Nachweis; Unbeteiligte nicht nach Abs 6. -/
theorem asvg_nachfolger67 :
    nachfolgerHaftet .rechtsgeschaeft true false false .nein = .ja ∧
    nachfolgerHaftet .rechtsgeschaeft false true false .nein = .ja ∧
    nachfolgerHaftet .rechtsgeschaeft false false true .nein = .ja ∧
    nachfolgerHaftet .rechtsgeschaeft true false false .ja = .nein ∧
    nachfolgerHaftet .rechtsgeschaeft true false false .offen = .offen ∧
    nachfolgerHaftet .insolvenzmasse true false false .nein = .offen ∧
    nachfolgerHaftet .rechtsgeschaeft false false false .nein = .nein := by decide

/-- Angehörigenstellung allein bringt keine Sachhaftung. -/
theorem asvg_sachhaftung67 :
    sachhaftungEigentuemer true true true false .nein = .ja ∧ sachhaftungEigentuemer true true false true .ja = .nein ∧
    sachhaftungEigentuemer true true false false .nein = .nein ∧ sachhaftungEigentuemer false true true false .nein = .nein ∧
    sachhaftungEigentuemer true false true false .nein = .nein := by decide

/-- Vertreterhaftung nur mit allen Merkmalen; offene Merkmale lassen sie offen. -/
theorem asvg_vertreterHaftung67 :
    vertreterHaftet .juristischePerson true .ja .ja .ja .ja = .ja ∧
    vertreterHaftet .vermoegensverwalter true .ja .ja .ja .ja = .ja ∧
    vertreterHaftet .juristischePerson true .offen .offen .offen .offen = .offen ∧
    vertreterHaftet .juristischePerson true .ja .nein .offen .offen = .nein ∧
    vertreterHaftet .keinVertreterDieserArt true .ja .ja .ja .ja = .nein ∧
    vertreterHaftet .juristischePerson false .ja .ja .ja .ja = .nein := by decide

/-- Nur der bedingte Ausfall, höchstens der Rückstand. -/
theorem asvg_vertreterBetrag67 :
    vertreterHaftungsbetrag 1000 (some 300) = some 300 ∧ vertreterHaftungsbetrag 1000 (some 5000) = some 1000 ∧
    vertreterHaftungsbetrag 1000 none = none := by decide

/-- Verschulden ja, Ursächlichkeit nein: keine Haftung. -/
theorem asvg_vertreterUrsache67 : vertreterHaftet .juristischePerson true .ja .ja .ja .nein = .nein := by decide

end AustrianLawLean.ASVG.Beitragshaftung67
