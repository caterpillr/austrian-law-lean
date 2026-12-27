import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Kinderbildungs- und -betreuungsgesetz 2019: Betrieb, Ausschluss und Strafen (§§ 16a, 20, 69)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001217, abgerufen am 27. 12. 2026, CC BY 4.0. Dokumentnummern: § 16a LSB40030199,
§ 20 LSB40030201, § 69 LSB40030593.

§ 16a Abs 1: Wurde ein Kind, „das zu Beginn des betreffenden Kinderbetreuungsjahres das vierte Lebensjahr noch nicht
vollendet hat“, aufgrund der Reihungskriterien aufgenommen und sind die Umstände weggefallen, kann die Aufnahme „während der
ersten drei Monate der Betreuung widerrufen werden“ oder die Betreuungszeit auf die Hälfte eingeschränkt werden.

§ 16a Abs 2 Z 1: Ausschluss, „wenn die/der Erziehungsberechtigte(n) eines nicht besuchspflichtigen Kindes seinen/ihren
Pflichten gemäß § 24 Abs 1 trotz schriftlicher Mahnung wiederholt und nachweislich nicht nachkommt/nachkommen“.

§ 16a Abs 3: „Die erstmalige Suspendierung darf höchstens vier Wochen umfassen. Im Fall einer weiteren Suspendierung darf
diese höchstens acht Wochen umfassen, kann jedoch mit Zustimmung der Aufsichtsbehörde auch darüber hinaus verlängert und –
sofern es sich nicht um ein besuchspflichtiges Kind (§ 22) handelt - als letztes Mittel in einen Ausschluss umgewandelt
werden.“

§ 20 Abs 1a: Tägliche Randzeiten nach der Wochenöffnungszeit: „von 31 Stunden bis 40 Stunden 2 Stunden von 41 Stunden bis
50 Stunden 2,5 Stunden von 51 Stunden bis 60 Stunden 3,5 Stunden ab 61 Stunden 4 Stunden“.

§ 20 Abs 2: Die Wochenöffnungszeit „hat aber jedenfalls mindestens 20 Stunden pro Woche zu betragen. Institutionelle
Einrichtungen sind an mindestens 4 Tagen pro Wochen offen zu halten.“

§ 20 Abs 3: Bei ganzjähriger Öffnung haben die Kinder „mindestens fünf Wochen, davon durchgehend zumindest zwei Wochen,
außerhalb der Einrichtung zu verbringen (Ferien)“; in begründeten Ausnahmefällen kann mit Einverständnis des Rechtsträgers
davon abgesehen werden.

§ 69 Abs 1 und 2: Verwaltungsübertretungen; Geldstrafe bei Z 1 bis 10.000 €, bei Z 2, 2a und 4 bis 8 bis 3.000 €, bei Z 3
(Pflichten der Erziehungsberechtigten nach § 24 Abs 1 Z 1, 2 und 4 bis 7) bis 500 €.

## Geltungsbeginn

§§ 16a und 20 Abs 1 und 1a gelten in der modellierten Fassung seit 1. Jänner 2026 (§ 80 Abs 1 Z 1); § 69 (LSB40030593)
seit 1. Mai 2026. Für frühere Stichtage antworten die Funktionen `none`; die früheren Fassungen sind nicht verglichen.

## Lesarten

* **Randzeit zwischen den Stufen.** Der Text nennt „von 31 Stunden bis 40 Stunden“ und „von 41 Stunden bis 50 Stunden“; eine
  Wochenöffnungszeit von 40,5 Stunden steht in keiner Zeile. Die Funktion nimmt Minuten und antwortet dort `none`, ebenso
  unter 31 Stunden (keine Zeile).
* **Letzter Tag der drei Monate.** Ob die „ersten drei Monate der Betreuung“ ab 14. September am 13. oder am 14. Dezember
  enden, sagt der Text nicht: Am Tag „Beginn plus drei Monate“ gibt es keine Antwort (`none`).
* **Zustimmung bei der Umwandlung.** In § 16a Abs 3 kann sich „mit Zustimmung der Aufsichtsbehörde“ auf die Verlängerung
  allein oder auch auf die Umwandlung in einen Ausschluss beziehen. Ohne Zustimmung antwortet das Modell `offen`.
* **Vier Wochen** sind 28, **acht Wochen** 56 Kalendertage.
* **Verjährung und Verschulden** richten sich nach dem VStG und sind nicht geprüft.

## Rechtsprechung

Abgefragt am 27. 12. 2026 (Norm ‚Kinderbildungs- und -betreuungsgesetz‘ und ‚S.KBBG‘): keine Entscheidung zu §§ 16a, 20, 69.

## Befunde

* Bei 40,5 Wochenstunden nennt § 20 Abs 1a keine Randzeit.

## Nicht modelliert

* Abweichungen in genehmigten Pilotprojekten (§ 12) und durch Verordnung in Krisenzeiten (§ 65a); ob eine solche
  Verordnung gilt, ist nicht geprüft.
* § 16a Abs 1 Z 2 und Satz 3 (Einschränkung der Betreuungszeit), § 20 Abs 1a Satz 2.
* § 16a Abs 3: Voraussetzung der Gefährdung, Einbindung und Stellungnahme vor der Suspendierung; `suspendierungDauer` prüft
  nur die Dauer.
* § 16 (Aufnahme, Reihung), § 16a Abs 2 Z 2 bis 4 (Mitteilungspflicht, Gastkinder, Betriebseinrichtung).
* § 20 Abs 1 (Festlegung durch den Rechtsträger), § 20 Abs 2 Satz 1 (VIF-Kriterien).
* § 69: welche Handlung unter welche Ziffer fällt (Eingabe `Tat`), Vorsatz, Verjährung.
* §§ 45 bis 47b (Elternbeiträge), §§ 36 bis 42 (Tageseltern).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16a, 20 und 69 S. KBBG 2019 (Salzburg): Widerruf und Suspendierung, Randzeiten, Mindestöffnung, Ferien, Höchststrafen | `randzeit_stufen`, `sbg_suspendierung_grenzen`, `ferien_grenzen`

namespace AustrianLawLean.SbgKBBG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die modellierte Fassung der §§ 16a und 20 gilt ab dem 1. Jänner 2026. -/
def ab2026 (stichtag : Datum) : Bool := Datum.le ⟨2026, 1, 1⟩ stichtag

/-- § 20 Abs 1a: tägliche Randzeit in Minuten nach der Wochenöffnungszeit in Minuten; `none`, wo keine Zeile passt
(unter 31 Stunden, zwischen den Stufen) und vor 2026. -/
def randzeit (stichtag : Datum) (wocheMinuten : Nat) : Option Nat :=
  if !ab2026 stichtag then none
  else if 31 * 60 ≤ wocheMinuten ∧ wocheMinuten ≤ 40 * 60 then some 120
  else if 41 * 60 ≤ wocheMinuten ∧ wocheMinuten ≤ 50 * 60 then some 150
  else if 51 * 60 ≤ wocheMinuten ∧ wocheMinuten ≤ 60 * 60 then some 210
  else if 61 * 60 ≤ wocheMinuten then some 240
  else none

/-- § 20 Abs 2: Mindestöffnung: 20 Stunden je Woche an mindestens vier Tagen. -/
def mindestOeffnung (stichtag : Datum) (wocheMinuten tage : Nat) : Option Bool :=
  if !ab2026 stichtag || 7 < tage then none else some (decide (20 * 60 ≤ wocheMinuten ∧ 4 ≤ tage))

/-- § 20 Abs 3: Ferienzeiten außerhalb der Einrichtung bei ganzjähriger Öffnung: insgesamt mindestens fünf Wochen
(`wochen`), davon durchgehend mindestens zwei (`amStueck`); `ausnahme`: Einverständnis des Rechtsträgers in einem
begründeten Ausnahmefall. -/
def ferienErfuellt (stichtag : Datum) (ganzjaehrig ausnahme : Bool) (wochen amStueck : Nat) : Option Bool :=
  if !ab2026 stichtag || wochen < amStueck then none
  else some (!ganzjaehrig || ausnahme || decide (5 ≤ wochen ∧ 2 ≤ amStueck))

/-- § 16a Abs 1: Widerruf der Aufnahme: nur bei einem Kind, das zu Beginn des Betreuungsjahres nicht vier war
(`alterZuBeginn`), aufgrund der Reihungskriterien aufgenommen wurde, deren Umstände weggefallen sind, und innerhalb der
ersten drei Monate der Betreuung (letzter Tag offen, Kopf). Nicht geprüft: Beim Widerruf ist auch „auf das Kindeswohl und die pädagogische Qualität zu achten“
(§ 16a Abs 1). -/
def widerruf (stichtag : Datum) (alterZuBeginn : Nat) (reihung weggefallen : Bool) (beginn erklaert : Datum) : Option Bool :=
  if !ab2026 stichtag || !ab2026 erklaert || Datum.lt erklaert beginn then none
  else if !(decide (alterZuBeginn < 4) && reihung && weggefallen) then some false
  else if erklaert = Datum.plusMonate beginn 3 then none
  else some (Datum.lt erklaert (Datum.plusMonate beginn 3))

/-- § 16a Abs 2 Z 1: Ausschluss wegen Pflichtverletzung nur bei nicht besuchspflichtigen Kindern nach schriftlicher
Mahnung, wenn die Pflichten wiederholt und nachweislich nicht erfüllt werden. -/
def ausschlussPflichten (stichtag : Datum) (besuchspflichtig schriftlichGemahnt wiederholtNachweislich : Bool) : Option Bool :=
  if !ab2026 stichtag then none else some <|
    !besuchspflichtig && schriftlichGemahnt && wiederholtNachweislich

/-- § 16a Abs 3: Darf die Suspendierung `tage` Tage dauern? Erstmalig höchstens 28, weitere höchstens 56, mit Zustimmung
der Aufsichtsbehörde auch länger. -/
def suspendierungDauer (stichtag : Datum) (erstmalig zustimmungAufsicht : Bool) (tage : Nat) : Option Bool :=
  if !ab2026 stichtag then none
  else some (if erstmalig then decide (tage ≤ 28) else decide (tage ≤ 56) || zustimmungAufsicht)

/-- § 16a Abs 3: Darf eine Suspendierung als letztes Mittel in einen Ausschluss umgewandelt werden? Nur nach einer
weiteren (nicht erstmaligen) Suspendierung und nie bei besuchspflichtigen Kindern; ob es das letzte Mittel ist, ist eine
Wertung. -/
def umwandlung (stichtag : Datum) (besuchspflichtig weitereSuspendierung zustimmungAufsicht : Bool)
    (letztesMittel : Wertung) : Option Wertung :=
  if !ab2026 stichtag then none else some <|
    if besuchspflichtig || !weitereSuspendierung || letztesMittel = .nein then .nein
    else if zustimmungAufsicht then letztesMittel else .offen

/-- Die Tatbestände des § 69 Abs 1. -/
inductive Tat where
  /-- Z 1: Einrichtung ohne Genehmigung betreiben. -/
  | ohneGenehmigung
  /-- Z 3: Erziehungsberechtigte erfüllen Pflichten nach § 24 Abs 1 Z 1, 2 oder 4 bis 7 nicht. -/
  | elternPflichten
  /-- Z 2, 2a und 4 bis 8. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 69 Abs 2: Höchste Geldstrafe in Cent. -/
def hoechststrafeCent : Tat → Nat
  | .ohneGenehmigung => 10000 * 100
  | .sonstige => 3000 * 100
  | .elternPflichten => 500 * 100

/-- Der Strafrahmen am Tattag; `none` vor dem 1. Mai 2026. -/
def strafrahmen (tattag : Datum) (t : Tat) : Option Nat :=
  if Datum.lt tattag ⟨2026, 5, 1⟩ then none else some (hoechststrafeCent t)

/-! ## Grenzen und Beispiele -/

/-- Die Stufen der Randzeit an ihren Rändern und die Lücke bei 40,5 Stunden. -/
theorem randzeit_stufen :
    randzeit ⟨2026, 12, 27⟩ (30 * 60) = none ∧ randzeit ⟨2026, 12, 27⟩ (31 * 60) = some 120 ∧
    randzeit ⟨2026, 12, 27⟩ (40 * 60) = some 120 ∧ randzeit ⟨2026, 12, 27⟩ (40 * 60 + 30) = none ∧
    randzeit ⟨2026, 12, 27⟩ (41 * 60) = some 150 ∧ randzeit ⟨2026, 12, 27⟩ (50 * 60) = some 150 ∧
    randzeit ⟨2026, 12, 27⟩ (51 * 60) = some 210 ∧ randzeit ⟨2026, 12, 27⟩ (60 * 60) = some 210 ∧
    randzeit ⟨2026, 12, 27⟩ (61 * 60) = some 240 ∧ randzeit ⟨2025, 12, 31⟩ (41 * 60) = none := by
  decide

/-- Mindestöffnung: 20 Stunden an vier Tagen; mehr als sieben Tage gibt es nicht. -/
theorem sbg_oeffnung_grenzen :
    mindestOeffnung ⟨2026, 12, 27⟩ 1200 4 = some true ∧ mindestOeffnung ⟨2026, 12, 27⟩ 1199 4 = some false ∧
    mindestOeffnung ⟨2026, 12, 27⟩ 1200 3 = some false ∧ mindestOeffnung ⟨2026, 12, 27⟩ 1200 8 = none := by
  decide

/-- Fünf Wochen Ferien, davon zwei am Stück; ohne ganzjährige Öffnung keine Vorgabe. -/
theorem ferien_grenzen :
    ferienErfuellt ⟨2026, 12, 27⟩ true false 5 2 = some true ∧ ferienErfuellt ⟨2026, 12, 27⟩ true false 4 2 = some false ∧
    ferienErfuellt ⟨2026, 12, 27⟩ true false 5 1 = some false ∧ ferienErfuellt ⟨2026, 12, 27⟩ true true 0 0 = some true ∧
    ferienErfuellt ⟨2026, 12, 27⟩ false false 0 0 = some true ∧ ferienErfuellt ⟨2026, 12, 27⟩ true false 1 2 = none := by
  decide

/-- Erste Suspendierung höchstens 28 Tage, weitere höchstens 56 ohne Zustimmung; Ausschluss nur nach weiterer
Suspendierung und nie bei Besuchspflicht. -/
theorem sbg_suspendierung_grenzen :
    suspendierungDauer ⟨2026, 12, 27⟩ true false 28 = some true ∧ suspendierungDauer ⟨2026, 12, 27⟩ true true 29 = some false ∧
    suspendierungDauer ⟨2026, 12, 27⟩ false false 56 = some true ∧ suspendierungDauer ⟨2026, 12, 27⟩ false false 57 = some false ∧
    suspendierungDauer ⟨2026, 12, 27⟩ false true 90 = some true ∧ umwandlung ⟨2026, 12, 27⟩ true true true .ja = some .nein ∧
    umwandlung ⟨2026, 12, 27⟩ false false true .ja = some .nein ∧ umwandlung ⟨2026, 12, 27⟩ false true true .ja = some .ja ∧ umwandlung ⟨2026, 12, 27⟩ false true true .offen = some .offen ∧
    umwandlung ⟨2026, 12, 27⟩ false true false .ja = some .offen ∧
    ausschlussPflichten ⟨2026, 12, 27⟩ false true true  = some true ∧ ausschlussPflichten ⟨2026, 12, 27⟩ true true true  = some false ∧
    ausschlussPflichten ⟨2026, 12, 27⟩ false false true  = some false ∧ ausschlussPflichten ⟨2026, 12, 27⟩ false true false  = some false := by
  decide

/-- Widerruf: Aufnahme am 14. 9. 2026, bis 13. 12. möglich, am 14. 12. offen, am 15. 12. nicht mehr, nie ab vier Jahren. -/
theorem sbg_widerruf_grenzen :
    widerruf ⟨2026, 12, 1⟩ 3 true true ⟨2026, 9, 14⟩ ⟨2026, 12, 13⟩ = some true ∧
    widerruf ⟨2026, 12, 1⟩ 3 true true ⟨2026, 9, 14⟩ ⟨2026, 12, 14⟩ = none ∧
    widerruf ⟨2026, 12, 1⟩ 3 true true ⟨2026, 9, 14⟩ ⟨2026, 12, 15⟩ = some false ∧
    widerruf ⟨2026, 12, 1⟩ 4 true true ⟨2026, 9, 14⟩ ⟨2026, 10, 1⟩ = some false ∧
    widerruf ⟨2026, 12, 1⟩ 3 false true ⟨2026, 9, 14⟩ ⟨2026, 10, 1⟩ = some false ∧
    widerruf ⟨2026, 12, 1⟩ 3 true false ⟨2026, 9, 14⟩ ⟨2026, 10, 1⟩ = some false ∧
    widerruf ⟨2026, 12, 1⟩ 3 true true ⟨2026, 9, 14⟩ ⟨2026, 9, 1⟩ = none := by
  decide

/-- Strafrahmen: 10.000, 3.000 und 500 Euro; vor dem 1. Mai 2026 keine Aussage. -/
theorem sbg_strafrahmen_grenzen :
    strafrahmen ⟨2026, 5, 1⟩ .ohneGenehmigung = some 1000000 ∧ strafrahmen ⟨2026, 5, 1⟩ .sonstige = some 300000 ∧
    strafrahmen ⟨2026, 5, 1⟩ .elternPflichten = some 50000 ∧ strafrahmen ⟨2026, 4, 30⟩ .sonstige = none := by
  decide

end AustrianLawLean.SbgKBBG.Betrieb
