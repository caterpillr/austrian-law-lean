import AustrianLawLean.AerzteG.Kammerorgane
import AustrianLawLean.AerzteG.Kammerumlage
import AustrianLawLean.AerzteG.Kammerwahl
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Kammeramt, Haushalt, Umlagen, Ordnungsstrafen, gemeinsamer Wohlfahrtsfonds, Disziplinarbegriff (§§ 130 bis 135)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 130 (`NOR40271133`), § 131 (`NOR40022952`), § 132 (`NOR40150156`), § 133 (`NOR40022953`), § 134 (`NOR40150157`),
§ 135 (`NOR40258980`).

Zitate:
* **§ 132 Abs 1 Satz 2:** „Die notwendigen Kosten aus der Geschäftsführung der Österreichischen Ärztekammer sind von den
  Landesärztekammern im Verhältnis der Anzahl der bei ihnen gemeldeten Kammerangehörigen zu tragen.“
* **§ 133 Abs 2:** „Vor der Verhängung einer Ordnungsstrafe ist dem Betroffenen, außer im Falle der Störung der Ordnung in der
  Kammer, Gelegenheit zu geben, sich mündlich oder schriftlich zu rechtfertigen.“
* **§ 134 Abs 1** (Auszug): „… zwei oder mehr Schadensfälle mit lebenslangen Versorgungsleistungsverpflichtungen eintreten und die
  gesamten versicherungsmathematischen Barwerte der dadurch ausgelösten Grundleistungen das 666fache der Grundleistung im
  Bereich einer Ärztekammer übersteigen.“

## Rechtsprechung

RIS am 2. Jänner 2027 (Rechtssätze): Justiz kein Treffer zu §§ 130 bis 135 (beide Schreibweisen). Nur Rechtssätze gelesen:
* **VfGH V24/05** (2006-03-17, Leitsatz) und **VwGH 2006/11/0062** (2006-05-23, `ECLI:AT:VWGH:2006:2006110062.X02`): Die
  Umlagen- und Beitragsordnung der Österreichischen Ärztekammer für 2002 mit einer Kopfquote ist nicht gesetzwidrig
  (Durchschnittsbetrachtung).
* **VfGH V9/03** (2003-06-25): Eine Bundeskurienumlage ohne die damals nötige aufsichtsbehördliche Genehmigung war
  gesetzwidrig; ältere Fassung (heute keine Genehmigung, sondern Aufhebung, § 195d).
* **VwGH 2004/11/0080** (2007-10-23, `ECLI:AT:VWGH:2007:2004110080.X01`) zu § 134 Abs 2: Die Verwaltung des gemeinsamen
  Wohlfahrtsfonds obliegt dem Verwaltungsausschuss.

## Spannungen

### Anteil nach Köpfen und Leistungsfähigkeit

**Art:** Wortlaut. **Wortlaut:** § 132 Abs 1 Satz 2 verteilt die Kosten auf die Landesärztekammern „im Verhältnis der Anzahl“ der
Kammerangehörigen, Satz 3 verlangt Bedacht auf Leistungsfähigkeit und Art der Berufsausübung.
**Modell:** `umlageAnteil` rechnet nur Satz 2; zu einer Kopfquote siehe VfGH V24/05.

### Störung der Ordnung ohne eigenen Anlass

**Art:** Wortlaut. **Wortlaut:** § 133 Abs 1 erlaubt Ordnungsstrafen nur bei Vernachlässigung der Pflichten gegenüber der
Österreichischen Ärztekammer, Abs 2 nimmt aber die „Störung der Ordnung in der Kammer“ vom Gehör aus.
**Modell:** `ordnungsstrafeZulaessig` lässt bei Störung das Gehör weg und verlangt den Anlass des Abs 1.

### Ein Bundesministerium, das so nicht mehr heißt

**Art:** Wortlaut. **Wortlaut:** § 134 Abs 4 nennt den „Bundesminister für Arbeit, Gesundheit und Soziales“.
**Modell:** `genehmigungsbehoerde` rechnet den zuständigen Bundesminister.

## Annahmen

* Der Pensionssicherungsbeitrag des § 130 Abs 3a ist wortgleich zu § 87 Abs 4 (dort an die Landeskammer); gerechnet mit
  `Kammerorgane.kammerpensionSicherungsbeitrag`.
* Das Haushaltsprovisorium des § 131 Abs 3 ist wortgleich zu § 90 Abs 3 (`Kammerorgane.provisoriumGrenze`).
* Für die Disziplinarbegriffe des § 135 sind außerordentliche Kammerangehörige gleichgestellt.

## Nicht modelliert

* `@nicht-modelliert 10011138/p133/abs1/satz2: Strafgelder fließen der Österreichischen Ärztekammer zu`
* `@nicht-modelliert 10011138/p133/abs3: Einbringung nach dem VVG`
* `@nicht-modelliert 10011138/p134/abs2/satz1: Verwaltungsausschuss; gerechnet wird nur die Wahl`
* `@nicht-modelliert 10011138/p130/abs1/satz2: Dienstaufsicht`
* `@nicht-modelliert 10011138/p130/abs1/satz3: Organisationsverantwortung`
* `@nicht-modelliert 10011138/p130/abs2/satz1: Aufgaben des Kammeramts`
* `@nicht-modelliert 10011138/p130/abs2/satz2: Aufgaben des Kammeramts`
* `@nicht-modelliert 10011138/p130/abs2/z1-4: Aufgabenkatalog`
* `@nicht-modelliert 10011138/p130/abs3/satz1: Dienstordnung durch die Vollversammlung`
* `@nicht-modelliert 10011138/p130/abs3/satz2: Dienstordnung und öffentliche Interessen`
* `@nicht-modelliert 10011138/p130/abs4: Verweis auf § 89, gerechnet von Kammerorgane.geheimzuhalten`
* `@nicht-modelliert 10011138/p132/abs1/satz3: Bedachtnahme bei der Festsetzung der Umlage`
* `@nicht-modelliert 10011138/p134/abs1/satz2: sinngemäße Anwendung der §§ 96 bis 116 (WohlfahrtsfondsBeitraege, WohlfahrtsfondsLeistungen)`
* `@nicht-modelliert 10011138/p134/abs2/satz2: Zusammensetzung des Verwaltungsausschusses`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 130 bis 135 ÄrzteG (Kammeramt, Haushalt, Umlage, Ordnungsstrafen, Großschaden), VfGH V24/05 | `aerzteg_grossschaden_ab_zwei_faellen_und_666fach`, `aerzteg_ordnungsstrafe_bund_hoechstens_1450`, `aerzteg_ordentliche_und_ausserordentliche_disziplinar`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Bundeshaushalt

open AustrianLawLean.AerzteG.Kammerorgane (kammerpensionSicherungsbeitrag provisoriumGrenze)
open AustrianLawLean.AerzteG.Kammerumlage (Umlageart Entscheider)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Kammeramt (§ 130) -/

/-- @key 10011138/p130/abs1/satz1, 10011138/p130/abs1/satz4, 10011138/p130/abs1/satz5
    § 130 Abs 1: ein Direktor, ein zweiter gleichrangiger ist zulässig; bei zweien muss mindestens einer rechtskundig sein.
    Für mehr als zwei sagt die Stelle nichts. -/
def leitungZulaessig (direktoren rechtskundige : Nat) : Wertung :=
  if direktoren = 1 then .ja
  else if direktoren = 2 then .ofBool (1 ≤ rechtskundige && rechtskundige ≤ 2)
  else .offen

/-- @key 10011138/p130/abs3a/satz1, 10011138/p130/abs3a/satz2, 10011138/p130/abs3a/satz3, 10011138/p130/abs3a/z1,
    @key 10011138/p130/abs3a/z2, 10011138/p130/abs3a/z3, 10011138/p130/abs3a/z4
    § 130 Abs 3a: Pensionssicherungsbeitrag aus direkter Leistungszusage der Dienstordnung der Österreichischen Ärztekammer,
    5, 10, 20, 25 Prozent über 100, 150, 200 und 300 Prozent der monatlichen Höchstbeitragsgrundlage, auch für
    Sonderzahlungen; wortgleich zu § 87 Abs 4 (Beträge in Cent). -/
def pensionssicherungsbeitragBund (direkteZusage : Bool) (leistung asvgTeil hbg : Nat) : Option Nat :=
  kammerpensionSicherungsbeitrag direkteZusage leistung asvgTeil hbg

/-! ## Haushalt (§ 131) -/

/-- @key 10011138/p131/abs1/satz1, 10011138/p131/abs1/z1, 10011138/p131/abs1/z2, 10011138/p131/abs1/s1
    § 131 Abs 1: Voranschlag bis 1. Dezember für das nächste, Rechnungsabschluss bis 30. Juni für das abgelaufene Jahr (in den
    Landeskammern bis 15. Dezember, § 90). `jahr`: das Jahr, in dem vorzulegen ist. -/
def vorlageRechtzeitigBund (voranschlag : Bool) (jahr : Nat) (vorgelegt : Datum) : Bool :=
  if voranschlag then Datum.le vorgelegt ⟨jahr, 12, 1⟩ else Datum.le vorgelegt ⟨jahr, 6, 30⟩

/-- @key 10011138/p131/abs2/satz1, 10011138/p131/abs2/satz2
    § 131 Abs 2: Voranschlag und Abschluss der Bundeskurien werden ohne Beschluss in den Kammerhaushalt einbezogen. -/
def kurienhaushaltOhneBeschlussEinbezogen (vonBundeskurieBeschlossen : Bool) : Wertung :=
  if vonBundeskurieBeschlossen then .ja else .offen

/-- @key 10011138/p131/abs3/satz1, 10011138/p131/abs3/satz2, 10011138/p131/abs3/z1, 10011138/p131/abs3/z2,
    @key 10011138/p131/abs3/s1/satz1
    § 131 Abs 3: Ohne Voranschlag je Monat höchstens ein Zwölftel, nach dem Entwurf in den ersten vier Monaten, danach nach
    dem letzten Voranschlag (wie § 90 Abs 3). -/
def provisoriumBund (entwurfVorgelegt : Bool) (entwurf letzter monat : Nat) : Option Nat :=
  provisoriumGrenze entwurfVorgelegt entwurf letzter monat

/-- @key 10011138/p131/abs3/s1/satz2
    § 131 Abs 3: Zur Erfüllung von Verpflichtungen erforderliche Ausgaben sind bei Fälligkeit zu leisten. -/
def verpflichtungBeiFaelligkeitBund (erforderlich faellig : Bool) : Wertung :=
  Kammerorgane.verpflichtungBeiFaelligkeit erforderlich faellig

/-! ## Umlagen (§ 132) -/

/-- @key 10011138/p132/abs1/satz1, 10011138/p132/abs1/satz2
    § 132 Abs 1: Die Österreichische Ärztekammer hebt von den Landesärztekammern (nicht vom einzelnen Arzt) Umlagen ein, nach
    der Zahl der gemeldeten Kammerangehörigen; der Wohlfahrtsfonds ist ausgenommen. Anteil in Cent, `none`, wenn er nicht
    aufgeht oder Zahlen unmöglich sind. -/
def umlageAnteil (kosten angehoerigeKammer angehoerigeGesamt : Nat) : Option Nat :=
  if angehoerigeGesamt = 0 || angehoerigeGesamt < angehoerigeKammer || kosten * angehoerigeKammer % angehoerigeGesamt != 0
  then none else some (kosten * angehoerigeKammer / angehoerigeGesamt)

/-- @key 10011138/p132/abs2
    § 132 Abs 2: Die Bundeskurien können eine Umlage von den Landeskurien einheben. -/
def bundeskurienumlageMoeglich (vonLandeskurie kurienspezifisch : Bool) : Wertung :=
  if vonLandeskurie && kurienspezifisch then .ja else .offen

/-- @key 10011138/p132/abs3, 10011138/p132/abs4
    § 132 Abs 3 und 4: Über die Kammerumlage entscheidet der Präsident, über die Kurienumlage der Bundeskurienobmann (wie in
    den Landeskammern, `Kammerumlage.entscheidet`). -/
def entscheidetBund (art : Umlageart) : Entscheider := Kammerumlage.entscheidet art

/-- @key 10011138/p132/abs5/satz1, 10011138/p132/abs5/satz2, 10011138/p132/abs5/satz3
    § 132 Abs 5: Rückstand nach dem VVG einbringbar, nachdem der Präsident einen Rückstandsausweis ausgestellt hat;
    Verzugszinsen nur laut Umlagenordnung, höchstens 8 vH (`Kammerumlage.zinssatzZulaessig`, Satz in Hundertsteln). -/
def vvgNachAusweis (rueckstand ausweisDurchPraesident : Bool) : Wertung :=
  if !rueckstand then .nein else if ausweisDurchPraesident then .ja else .nein

/-- Verzugszinssatz nach § 132 Abs 5. -/
def verzugszinsBundZulaessig (ordnungSiehtZinsen : Bool) (satz : Nat) : Bool :=
  Kammerumlage.zinssatzZulaessig ordnungSiehtZinsen satz

/-! ## Ordnungsstrafen (§ 133) -/

/-- @key 10011138/p133/abs1/satz1, 10011138/p133/abs2
    § 133: Der Vorstand darf gegen Kammerangehörige der Landeskammern wegen Vernachlässigung ihrer Pflichten gegenüber der
    Österreichischen Ärztekammer Ordnungsstrafen bis 1 450 Euro (Cent: 145 000) verhängen; vorher Gehör, außer bei Störung der
    Ordnung. -/
def ordnungsstrafeZulaessig (betrag : Nat) (pflichtenVernachlaessigt : Wertung) (gehoer stoerung : Bool) : Wertung :=
  if !(0 < betrag && betrag ≤ 145000) || !(gehoer || stoerung) then .nein else pflichtenVernachlaessigt

/-! ## Gemeinsamer Wohlfahrtsfonds (§ 134) -/

/-- @key 10011138/p134/abs1/satz1
    § 134 Abs 1: Zwei oder mehr Kammern können auf Grund gleichlautender Vollversammlungsbeschlüsse einen gemeinsamen Fonds
    bei der Österreichischen Ärztekammer errichten. -/
def gemeinsamerFondsMoeglich (kammern : Nat) (gleichlautendeBeschluesse : Bool) : Wertung :=
  if kammern < 2 || !gleichlautendeBeschluesse then .nein else .ja

/-- @key 10011138/p134/abs1/satz3
    § 134 Abs 1: Großschaden: aus derselben Ursache zwei oder mehr Schadensfälle mit lebenslangen Versorgungsleistungen, deren
    Barwerte zusammen mehr als das 666fache der Grundleistung übersteigen. -/
def grossschaden (faelle : Nat) (dieselbeUrsache lebenslang : Bool) (barwertSumme grundleistung : Nat) : Bool :=
  2 ≤ faelle && dieselbeUrsache && lebenslang && 666 * grundleistung < barwertSumme

/-- @key 10011138/p134/abs2/satz3, 10011138/p134/abs2/satz4
    § 134 Abs 2: Der Verwaltungsausschuss wählt Obmann und Stellvertreter mit absoluter Mehrheit. Im ersten Wahlgang gewählt? -/
def ausschussObmannGewaehlt (gueltig ja : Nat) : Bool := ja ≤ gueltig && gueltig < 2 * ja

/-- @key 10011138/p134/abs2/satz5, 10011138/p134/abs2/satz6, 10011138/p134/abs2/satz7
    § 134 Abs 2: Engere Wahl der zwei Stimmenstärksten; bei Gleichstand entscheidet das Los (`none`), wie
    `Kammerorgane.engereWahl`. -/
def engereWahlAusschuss (a b : Nat) : Option Bool := Kammerorgane.engereWahl a b

/-- @key 10011138/p134/abs3
    § 134 Abs 3: Die Österreichische Ärztekammer kann die Geschäftsführung einer beteiligten Kammer übertragen. -/
def geschaeftsfuehrungUebertragbar (anBeteiligteKammer : Bool) : Wertung := if anBeteiligteKammer then .ja else .offen

/-- Wer statt der Landesregierung genehmigt. -/
inductive Genehmiger where
  /-- Die Landesregierung. -/
  | landesregierung
  /-- Der zuständige Bundesminister. -/
  | bundesminister
  deriving DecidableEq, Repr

/-- @key 10011138/p134/abs4
    § 134 Abs 4: Beim gemeinsamen Fonds tritt an die Stelle der Landesregierung der Bundesminister. -/
def genehmigungsbehoerde (gemeinsamerFonds : Bool) : Genehmiger := if gemeinsamerFonds then .bundesminister else .landesregierung

/-! ## Disziplinarbegriff (§ 135) -/

/-- @key 10011138/p135/abs1, 10011138/p135/abs2
    § 135: Ärzte im Sinn des Disziplinarrechts sind ordentliche Kammerangehörige und Ärzte nach §§ 35, 36, 37;
    außerordentliche Kammerangehörige sind gleichgestellt. -/
def disziplinarArzt (ordentlich ausserordentlich paragraf35bis37 : Bool) : Bool := ordentlich || ausserordentlich || paragraf35bis37

/-! ## Sätze und Beispiele -/

/-- Ein Großschaden braucht zwei Fälle aus derselben Ursache und mehr als das 666fache. -/
theorem aerzteg_grossschaden_ab_zwei_faellen_und_666fach :
    grossschaden 2 true true 667 1 = true ∧ grossschaden 2 true true 666 1 = false ∧ grossschaden 1 true true 1000 1 = false := by
  decide

/-- Die Ordnungsstrafe des Bundes ist höchstens 1 450 Euro und braucht Gehör, außer bei Störung. -/
theorem aerzteg_ordnungsstrafe_bund_hoechstens_1450 :
    ordnungsstrafeZulaessig 145000 .ja true false = .ja ∧ ordnungsstrafeZulaessig 145001 .ja true false = .nein ∧
    ordnungsstrafeZulaessig 100 .ja false false = .nein ∧ ordnungsstrafeZulaessig 100 .ja false true = .ja := by decide

/-- Wer außerordentlich angehört, ist disziplinarrechtlich gleichgestellt. -/
theorem aerzteg_ordentliche_und_ausserordentliche_disziplinar :
    disziplinarArzt false true false = true ∧ disziplinarArzt false false true = true ∧ disziplinarArzt false false false = false := by
  decide

example : leitungZulaessig 1 0 = .ja ∧ leitungZulaessig 2 0 = .nein ∧ leitungZulaessig 2 1 = .ja ∧ leitungZulaessig 2 3 = .nein ∧
    leitungZulaessig 3 3 = .offen ∧ leitungZulaessig 0 0 = .offen ∧ leitungZulaessig 2 2 = .ja := by decide
example : pensionssicherungsbeitragBund true 1500 0 1000 = some 25 ∧ pensionssicherungsbeitragBund false 1500 0 1000 = some 0 := by
  decide
example : vorlageRechtzeitigBund true 2027 ⟨2027, 12, 1⟩ = true ∧ vorlageRechtzeitigBund true 2027 ⟨2027, 12, 2⟩ = false ∧
    vorlageRechtzeitigBund false 2027 ⟨2027, 6, 30⟩ = true ∧ vorlageRechtzeitigBund false 2027 ⟨2027, 7, 1⟩ = false := by decide
example : provisoriumBund true 1200 2400 4 = some 100 ∧ provisoriumBund true 1200 2400 5 = some 200 ∧
    verpflichtungBeiFaelligkeitBund true true = .ja ∧ verpflichtungBeiFaelligkeitBund true false = .offen ∧
    kurienhaushaltOhneBeschlussEinbezogen true = .ja ∧ kurienhaushaltOhneBeschlussEinbezogen false = .offen := by decide
example : umlageAnteil 900 2 9 = some 200 ∧ umlageAnteil 900 2 7 = none ∧ umlageAnteil 900 2 0 = none ∧
    umlageAnteil 900 10 9 = none ∧ umlageAnteil 900 9 9 = some 900 := by decide
example : bundeskurienumlageMoeglich true true = .ja ∧ bundeskurienumlageMoeglich false true = .offen ∧
    bundeskurienumlageMoeglich true false = .offen ∧ entscheidetBund .kammerumlage = .praesident ∧
    entscheidetBund .kurienumlage = .kurienobmann := by decide
example : vvgNachAusweis true true = .ja ∧ vvgNachAusweis true false = .nein ∧ vvgNachAusweis false true = .nein ∧
    verzugszinsBundZulaessig true 800 = true ∧ verzugszinsBundZulaessig true 801 = false ∧
    verzugszinsBundZulaessig false 1 = false := by decide
example : ordnungsstrafeZulaessig 0 .ja true false = .nein ∧ ordnungsstrafeZulaessig 100 .offen true false = .offen ∧
    ordnungsstrafeZulaessig 100 .nein true true = .nein := by decide
example : gemeinsamerFondsMoeglich 2 true = .ja ∧ gemeinsamerFondsMoeglich 1 true = .nein ∧
    gemeinsamerFondsMoeglich 2 false = .nein := by decide
example : grossschaden 2 false true 1000 1 = false ∧ grossschaden 2 true false 1000 1 = false := by decide
example : ausschussObmannGewaehlt 5 3 = true ∧ ausschussObmannGewaehlt 6 3 = false ∧ ausschussObmannGewaehlt 2 3 = false ∧
    geschaeftsfuehrungUebertragbar true = .ja ∧ geschaeftsfuehrungUebertragbar false = .offen ∧
    genehmigungsbehoerde true = .bundesminister ∧ genehmigungsbehoerde false = .landesregierung := by decide
example : disziplinarArzt true false false = true ∧ engereWahlAusschuss 3 3 = none ∧ engereWahlAusschuss 2 3 = some false := by
  decide

-- Grenzfälle.
example : umlageAnteil 5 1 1 = some 5 ∧ ordnungsstrafeZulaessig 1 .ja true false = .ja ∧
    grossschaden 2 true true 1000 2 = false ∧ ausschussObmannGewaehlt 1 1 = true := by decide

end AustrianLawLean.AerzteG.Bundeshaushalt
