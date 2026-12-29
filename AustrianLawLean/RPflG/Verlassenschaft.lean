import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Verlassenschaftssachen: Richtervorbehalt beim Rechtspfleger (§ 18 RPflG)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 18 Abs 2 Z 1 lit a in der Fassung BGBl. I Nr. 98/2016 gilt seit 1. Jänner 2018 (§ 45 Abs 12 RPflG). Für lit b und c nennt § 45 keine eigene Zeit; sie sind hier in derselben Fassung gelesen. § 46 Abs 4 letzter Satz
knüpft § 18 Abs 2 Z 1 lit a und d in dieser Fassung an Verlassenschaftsverfahren, die nach dem 31. Dezember 2017 bei Gericht oder beim
Gerichtskommissär anhängig werden. Maßgeblich ist daher der Tag der Anhängigkeit (Eingabe `stichtag`). Für Stichtage vor dem 1. Jänner 2018
gibt das Modell kein Ergebnis aus (`fassungNichtModelliert`, `beispiel_fassung_verlassenschaft`). Der Wortlaut von lit a bis c ist in der
Fassung vom 1. Jänner 2018 und heute gleich (gelesen); die Vorfassung 2017 ist nicht modelliert.

Fassung: RIS, in Kraft am 30. Dezember 2026. Rechtspflegergesetz (Gesetzesnummer `10002703`), § 18 (`NOR40187858`).

Zitate (Wortlaut der Fassung vom 1. Jänner 2018, der mit der heutigen übereinstimmt):
* **§ 18 Abs 1:** „Der Wirkungskreis in Verlassenschaftssachen umfasst alle mit ihrer Führung zusammenhängenden Geschäfte.“
* **§ 18 Abs 2 Z 1 lit a:** „die Aktiven der Verlassenschaft voraussichtlich den Wert von 200 000 Euro übersteigen,“
* **§ 18 Abs 2 Z 1 lit b:** „es sich um die Verlassenschaft eines protokollierten Einzelunternehmers oder eines persönlich haftenden Gesellschafters einer eingetragenen Personengesellschaft handelt,“
* **§ 18 Abs 2 Z 1 lit c:** „bei der Abhandlung besondere Erbteilungsvorschriften hinsichtlich bäuerlicher Liegenschaften anzuwenden sind,“
* **§ 18 Abs 3:** „Die Ermittlung des Wertes nach Abs. 2 Z 1 lit. a hat nach § 167 AußStrG zu erfolgen.“

Vorbehalt: Dem Richter bleibt die Erledigung der Verlassenschaftssache vorbehalten, wenn eine der Voraussetzungen lit a bis c zutrifft.
Der Wortlaut sagt „wenn“ und stellt die drei Fälle als Alternativen nebeneinander; das Modell verknüpft sie mit „oder“. Daneben gilt der
Richtervorbehalt des § 16 Abs 2 Z 6 (ausländisches Recht), der für alle Wirkungskreise gilt und als Eingabe geführt wird.

Lesarten (nicht im Gesetz geregelt):
* **Stichtag.** Welche Fassung gilt, bestimmt der Tag der Anhängigkeit (Eingabe `stichtag`, § 46 Abs 4 letzter Satz).
* **Wert.** Der Wert ist der voraussichtliche Wert der Aktiven nach § 167 AußStrG (§ 18 Abs 3). Das AußStrG ist hier nicht gelesen; der
  ermittelte Wert ist Eingabe in Cent. Ist er nicht ermittelt, ist die Frage `offen`, nicht „nein“.
* **Grenze.** „übersteigen“ heißt: über 200 000 Euro. Genau 200 000 Euro bleiben beim Rechtspfleger, wenn kein anderer Vorbehalt greift.

## Rechtsprechung

Suche im RIS (Justiz, Rechtssätze und Entscheidungstexte) nach `RpflG 1985 § 18` und nach „§ 18 RpflG“ mit „Verlassenschaft“ und
„Rechtspfleger“: keine Treffer (Stand 29. Dezember 2026). Die Wertgrenze und die Fälle sind daher nur am Wortlaut geprüft.

## Befunde

* Übersteigen die Aktiven 200 000 Euro, entscheidet der Richter (`beispiel_wertgrenze_verlassenschaft`).
* Bei einem protokollierten Einzelunternehmer als Erblasser entscheidet der Richter unabhängig vom Wert (`einzelunternehmer_richter`).
* Ist keiner der Fälle nach den Eingaben gegeben und der Wert ermittelt, ist der Rechtspfleger zuständig (`nicht_ueber_grenze`). Ein
  unbekannter Wert macht das nicht `ja`; es bleibt `offen`.
* Für Verfahren, die vor dem 1. Jänner 2018 anhängig wurden, gibt das Modell kein Ergebnis aus (`fassungNichtModelliert`).

## Nicht modelliert

* § 18 Abs 1 als Grundzuständigkeit: Die Geschäfte selbst (Inventar, Abhandlung, Erbantrittserklärung) sind nicht modelliert; das Modell sagt nur,
  wer nach dem Wirkungskreis zuständig ist.
* § 16 Abs 2 Z 1, 3, 4 und 5 (Berichte, Beschwerden, Eid, Haft): nicht Teil der Verlassenschaft im engeren Sinn; nur Z 6 (ausländisches Recht)
  ist als Eingabe geführt.
* § 9 und § 10 (der Richter kann die Erledigung an sich ziehen oder vorbehalten; Vorlagepflicht des Rechtspflegers): das Modell sagt, wer
  nach dem Wirkungskreis zuständig ist, nicht, wer im Einzelfall tatsächlich entscheidet. § 8 (Weisungsrecht des Richters) ebenso.
* § 18 Abs 2 Z 2 (Absonderung der Verlassenschaft vom Vermögen des Erben, widersprechende Erbantrittserklärungen): kein Richtervorbehalt aus einem
  Wert oder einer Eigenschaft der Verlassenschaft, deshalb hier nicht geprüft.
* § 18 Abs 3: die Bewertung nach § 167 AußStrG und dem Liegenschaftsbewertungsgesetz (nicht gelesen), der Wert ist Eingabe.
* Die Vorgängerfassung vor dem 1. Jänner 2018 (Fassungen 2017, 2007 und 2005): nicht modelliert, Ergebnis `fassungNichtModelliert`.
* lit d (aufgehoben durch BGBl. I Nr. 98/2016; nach § 46 Abs 4 gilt die Vorfassung mit lit d für ältere Verfahren).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 RPflG (Richtervorbehalt in Verlassenschaftssachen: Aktiven über 200 000 Euro, protokollierter Einzelunternehmer, bäuerliche Liegenschaft, ausländisches Recht) | `einzelunternehmer_richter`, `beispiel_wertgrenze_verlassenschaft`, `nicht_ueber_grenze`

namespace AustrianLawLean.RPflG.Verlassenschaft

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Das Ergebnis der Zuständigkeitsfrage des § 18 Abs 2 Z 1 RPflG. -/
inductive Zustaendigkeit where
  /-- Der Richter entscheidet: eine der Voraussetzungen lit a bis c oder § 16 Abs 2 Z 6 steht fest. -/
  | richter
  /-- Der Rechtspfleger entscheidet: keine der Voraussetzungen liegt nach den Eingaben vor. -/
  | rechtspfleger
  /-- Offen: eine Voraussetzung ist nach den Eingaben nicht geklärt (etwa der Wert ist nicht ermittelt). -/
  | offen
  /-- Das Modell gibt für diesen Stichtag kein Ergebnis aus: die Vorgängerfassung ist nicht gelesen. -/
  | fassungNichtModelliert
  deriving DecidableEq, Repr

/-- Die Eingaben zu einer Verlassenschaft. -/
structure Verlassenschaft where
  /-- Voraussichtlicher Wert der Aktiven nach § 167 AußStrG in Cent; `none`, wenn er nicht ermittelt ist (lit a). -/
  aktivwertCent : Option Nat
  /-- Die Verlassenschaft eines protokollierten Einzelunternehmers oder eines persönlich haftenden Gesellschafters einer eingetragenen
  Personengesellschaft (lit b). -/
  protokollierterUnternehmer : Bool
  /-- Die Entscheidung ist nach ausländischem Recht zu treffen (§ 16 Abs 2 Z 6, Richtervorbehalt für alle Wirkungskreise). -/
  auslaendischesRecht : Bool
  /-- Bei der Abhandlung sind besondere Erbteilungsvorschriften für bäuerliche Liegenschaften anzuwenden (lit c). Eine Rechtsfrage, daher
  eine Wertung mit der Voreinstellung `offen`. -/
  baeuerlicheErbteilung : Wertung := .offen
  deriving Repr

/-- Die Wertgrenze des § 18 Abs 2 Z 1 lit a: 200 000 Euro in Cent. -/
def wertgrenzeCent : Nat := 20000000

/-- Die Fassung gilt für Verfahren, die nach dem 31. Dezember 2017 anhängig werden (§ 46 Abs 4 letzter Satz RPflG), also seit 1. Jänner 2018. -/
def fassungBeginn : Tag := tagNr 2018 1 1

/-- Ist der Wert über der Grenze (lit a, „übersteigen“: über 200 000 Euro)? Ein nicht ermittelter Wert ist `offen`. -/
def wertUeberGrenze (a : Verlassenschaft) : Wertung :=
  match a.aktivwertCent with
  | some w => Wertung.ofBool (decide (wertgrenzeCent < w))
  | none => .offen

/-- Der Richtervorbehalt des § 18 Abs 2 Z 1 („wenn a) … b) … c)“) und des § 16 Abs 2 Z 6: ein „ja“ aus einem der Fälle entscheidet, sonst offen oder nein. -/
def richtervorbehalt (a : Verlassenschaft) : Wertung :=
  Wertung.oder (Wertung.oder (Wertung.oder (wertUeberGrenze a) (Wertung.ofBool a.protokollierterUnternehmer))
    (Wertung.ofBool a.auslaendischesRecht)) a.baeuerlicheErbteilung

/-- Die Zuständigkeit für die Erledigung der Verlassenschaftssache bei Anhängigkeit am Stichtag `stichtag` (§ 18 Abs 1 und Abs 2 Z 1, § 46 Abs 4).
Vor dem 1. Jänner 2018 gibt das Modell kein Ergebnis aus.

@key 10002703/p18/abs1
@key 10002703/p18/abs2/satz1
@key 10002703/p18/abs2/z1
@nicht-modelliert 10002703/p18/abs2/z2: Absonderung und widersprechende Erbantrittserklärungen hängen nicht an Wert oder Eigenschaft der Verlassenschaft
@nicht-modelliert 10002703/p18/abs3: Bewertung nach § 167 AußStrG, nicht gelesen; der Wert ist Eingabe -/
def zustaendigkeit (stichtag : Tag) (a : Verlassenschaft) : Zustaendigkeit :=
  if stichtag < fassungBeginn then .fassungNichtModelliert
  else match richtervorbehalt a with
    | .ja => .richter
    | .nein => .rechtspfleger
    | .offen => .offen

/-! ## Sätze und Beispiele -/

/-- Ein protokollierter Einzelunternehmer: der Richter entscheidet, auch wenn der Wert nicht ermittelt und die Lage zu lit c offen ist. -/
theorem einzelunternehmer_richter (t : Tag) (w : Option Nat) (e : Wertung) (h : fassungBeginn ≤ t) :
    zustaendigkeit t ⟨w, true, false, e⟩ = .richter := by
  have hn : ¬ t < fassungBeginn := Nat.not_lt.mpr h
  have hoder : ∀ x : Wertung, Wertung.oder x .ja = .ja := by
    intro x; cases x <;> rfl
  have hja : ∀ x : Wertung, Wertung.oder .ja x = .ja := fun _ => rfl
  unfold zustaendigkeit richtervorbehalt
  simp [hn, hoder, hja, Wertung.ofBool]

/-- Liegt der Wert genau bei 200 000 Euro und trifft kein anderer Fall zu, entscheidet der Rechtspfleger; ab 200 000,01 Euro der Richter. -/
theorem beispiel_wertgrenze_verlassenschaft :
    zustaendigkeit (tagNr 2026 6 1) ⟨some 20000000, false, false, .nein⟩ = .rechtspfleger ∧
    zustaendigkeit (tagNr 2026 6 1) ⟨some 20000001, false, false, .nein⟩ = .richter := by
  decide

/-- Hat der Wert die Grenze nicht überschritten und trifft kein anderer Fall zu, entscheidet der Rechtspfleger. -/
theorem nicht_ueber_grenze (w : Nat) (t : Tag) (h : w ≤ wertgrenzeCent) (hf : fassungBeginn ≤ t) :
    zustaendigkeit t ⟨some w, false, false, .nein⟩ = .rechtspfleger := by
  have hn : ¬ t < fassungBeginn := Nat.not_lt.mpr hf
  have hw : ¬ wertgrenzeCent < w := Nat.not_lt.mpr h
  simp [zustaendigkeit, richtervorbehalt, wertUeberGrenze, hn, hw, Wertung.ofBool, Wertung.oder]

/-- Ohne ermittelten Wert und ohne feststehenden Fall ist die Zuständigkeit offen, nicht „Rechtspfleger“. -/
theorem beispiel_wert_offen_verlassenschaft :
    zustaendigkeit (tagNr 2026 6 1) ⟨none, false, false, .nein⟩ = .offen := by
  decide

/-- Vor dem 1. Jänner 2018 gibt das Modell kein Ergebnis aus; am 1. Jänner 2018 gilt die Fassung. -/
theorem beispiel_fassung_verlassenschaft :
    zustaendigkeit (tagNr 2017 12 31) ⟨some 30000000, false, false, .nein⟩ = .fassungNichtModelliert ∧
    zustaendigkeit (tagNr 2018 1 1) ⟨some 30000000, false, false, .nein⟩ = .richter := by
  decide

end AustrianLawLean.RPflG.Verlassenschaft
