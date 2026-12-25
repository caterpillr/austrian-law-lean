import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verwaltungsstrafen und Übergang (§§ 47, 48 PlG 2013)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. BGBl. I Nr. 182/2013 (PlG 2013), Gesetzesnummer 20008552.
Dokumentnummern: § 6 `NOR40155192`, § 22 `NOR40155208`, § 47 `NOR40161771`, § 48 `NOR40161772`.

## Geltungsbeginn

§ 47 gilt seit 1. 7. 2014 (§ 50 Abs 4 Z 3); für Taten davor gibt `strafrahmen` `none` (es galt das Psychologengesetz
BGBl. Nr. 360/1990, nicht gelesen). Die Fassung ist seither nicht geändert.

## Wortlaut (Auszug)

* **§ 47 Abs 1 (Auszug):** „die Gesundheitspsychologie oder die Klinische Psychologie berufsmäßig ausübt, ohne hiezu
  nach diesem Bundesgesetz berechtigt zu sein“
* **§ 47 Abs 2 Satz 2:** „Der Versuch ist strafbar.“
* **§ 47 Abs 3 Z 1:** „aus der Tat gemäß Abs. 1 oder Abs. 2 eine schwerwiegende Gefahr für Leib, Leben oder
  Gesundheit einer Person entstanden ist“
* **§ 47 Abs 4 Z 3:** „in den §§ 31 bis 39 enthaltenen Anordnungen oder Verboten“

## Lesarten

* **Qualifikation (§ 47 Abs 3):** Der höhere Rahmen gilt für Taten nach Abs 1 und 2 (bei Z 1 ausdrücklich, bei Z 2
  und 3 nach dem Zusammenhang). Ob er auch eine Tat nach Abs 4 eines zweimal Bestraften erfasst, ist `offen`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 47 Abs 4 Z 1 stellt Verstöße gegen die „in den § 6 Abs. 5 enthaltenen Bestimmungen des Bezeichnungsrechts“ unter
  Strafe. § 6 Abs 5 sagt nur, dass die Gewerbeordnung nicht gilt; die vorbehaltene Bezeichnung
  (‚Militärpsychologin‘) steht in § 6 Abs 6. Ob eine unbefugte Führung dieser Bezeichnung strafbar ist, ist im
  Modell `offen` (ein Analogieschluss zu Lasten wäre unzulässig, der Verweisfehler ist nicht zu entscheiden).
* § 47 Abs 3 Z 3 nennt Vorstrafen wegen unbefugter Ausübung der in § 13 Abs 2 umschriebenen Tätigkeiten; Abs 2
  stellt aber nur die Tätigkeiten des § 22 Abs 2 unter Strafe. Der Grund: Die Stammfassung (BGBl. I Nr. 182/2013) nannte in
  § 47 Abs 2 noch „den §§ 13 Abs. 2 und 22 Abs. 2“; BGBl. I Nr. 32/2014 hat die Worte „den §§ 13 Abs. 2 und“ durch „§“ ersetzt,
  Abs 3 Z 3 aber nicht geändert. Eine Bestrafung wegen § 13 Abs 2 allein kann heute nur auf anderer Grundlage (etwa Abs 1)
  ergangen sein; das Modell zählt die Vorstrafe, wie sie eingegeben wird.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Justiz zu den §§ 35 und 37, 47 PlG 2013; VwGH, VfGH und Landesverwaltungsgerichte, Suchwort
‚PlG 2013‘ und ‚PsychologenG 2013‘): zu den Strafbestimmungen keine Entscheidung, die eine Lesart trägt oder widerlegt.

* OGH 19. 5. 2026, 10 ObS 36/26f, `ECLI:AT:OGH0002:2026:010OBS00036.26F.0519.000` (Sozialrechtssache, zu § 22 Abs 2): »Aus diesem
  Grund können auch Klinische Psychologen keinesfalls von vornherein als ungeeignet für die im Sozialrechtsverfahren zu
  beantwortenden Fragestellungen angesehen werden.« Der Senat begründet das auch mit den Befunden und Gutachten des § 22 Abs 2
  Z 2. Über die Strafbestimmung für Unberechtigte sagt die Entscheidung nichts.

## Befunde

* **Ein Verweis lässt eine Strafe offen (`militaerbezeichnung_offen`):** § 47 Abs 4 Z 1 verweist auf § 6 Abs 5, die vorbehaltene Bezeichnung
  steht in Abs 6; das Modell entscheidet die Strafbarkeit nicht.

## Nicht modelliert

* Die Subsidiarität gegenüber gerichtlich strafbaren Handlungen: Eingabe `gerichtlichStrafbar`.
* Verfolgungsverjährung und Verwaltungsstrafverfahren (VStG), Verordnungen nach § 46.
* Die Strafbarkeit des Versuchs (§ 47 Abs 2 Satz 2 und Abs 5): Der Strafrahmen ist derselbe, eine eigene Rechnung
  gibt es dazu nicht.
* §§ 40 bis 45 (Verwaltungszusammenarbeit, Psychologenbeirat), § 49 und § 49a (Überleitung der
  Ausbildungseinrichtungen und anhängiger Verfahren).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 47, 48 Abs 7 und 9 Psychologengesetz 2013 | `qualifiziert_bei_gefahr`, `gericht_geht_vor_plg`, `militaerbezeichnung_offen`

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen

namespace AustrianLawLean.PsychG.Strafen

/-- Inkrafttreten der übrigen Bestimmungen (§ 50 Abs 4 Z 3). -/
def inkraft : Datum := ⟨2014, 7, 1⟩

/-- Die Tathandlungen des § 47. -/
inductive Tat where
  /-- Abs 1 Z 1: berufsmäßige Ausübung der Gesundheits- oder Klinischen Psychologie ohne Berechtigung. -/
  | unbefugteAusuebung
  /-- Abs 1 Z 2: Heranziehung einer nicht berechtigten Person. -/
  | heranziehung
  /-- Abs 2: eine in § 22 Abs 2 umschriebene Tätigkeit ohne Berechtigung (auch nach anderen Vorschriften nicht). -/
  | diagnostikUndGutachten
  /-- Abs 4 Z 2: Bezeichnungsrecht der §§ 20 und 29. -/
  | bezeichnung
  /-- Abs 4 Z 3 und 4: Gebote und Verbote der §§ 31 bis 39 oder einer Verordnung. -/
  | berufspflicht
  /-- § 6 Abs 6: Führen der Bezeichnung Militärpsychologin ohne Voraussetzungen (Abs 4 Z 1 verweist auf Abs 5). -/
  | militaerbezeichnung
  deriving DecidableEq, Repr

/-- Sachverhalt für den Strafrahmen. -/
structure Umstaende where
  tattag : Datum
  /-- Aus der Tat ist eine schwerwiegende Gefahr für Leib, Leben oder Gesundheit entstanden. -/
  schwereGefahr : Bool
  /-- Z 2: Bestrafungen wegen unbefugter berufsmäßiger Ausübung oder Heranziehung (Anzahl). -/
  vorstrafenAusuebung : Nat
  /-- Z 3: Bestrafungen wegen unbefugter Ausübung einer in §§ 13 Abs 2, 22 Abs 2 umschriebenen Tätigkeit (Anzahl). -/
  vorstrafenTaetigkeit : Nat
  /-- Die Tat bildet eine gerichtlich strafbare Handlung. -/
  gerichtlichStrafbar : Bool

/-- Die Obergrenze in Euro. `none`: nach dem PlG keine Verwaltungsstrafe oder nicht bestimmbar (Tat vor dem
Inkrafttreten, gerichtlich strafbar). -/
inductive Rahmen where
  | bisEuro (betrag : Nat)
  /-- Ob überhaupt bestraft wird oder welcher Rahmen gilt, lässt der Text offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 1 oder 2: die Taten, für die die Qualifikation des Abs 3 gilt. -/
def qualifizierbar : Tat → Bool
  | .unbefugteAusuebung | .heranziehung | .diagnostikUndGutachten => true
  | _ => false

/-- Z 2 oder Z 3: zweimal bestraft; die beiden Gruppen werden nicht zusammengezählt. -/
def zweimalBestraft (u : Umstaende) : Bool :=
  decide (2 ≤ u.vorstrafenAusuebung) || decide (2 ≤ u.vorstrafenTaetigkeit)

/-- § 47 Abs 1 bis 4 und § 48 Abs 9. -/
def strafrahmen (t : Tat) (u : Umstaende) : Option Rahmen :=
  if Datum.lt u.tattag inkraft || u.gerichtlichStrafbar then none
  else if t = .militaerbezeichnung then some .offen
  else if qualifizierbar t && (u.schwereGefahr || zweimalBestraft u) then some (.bisEuro 25000)
  else match t with
    | .diagnostikUndGutachten => some (.bisEuro 5000)
    | .unbefugteAusuebung | .heranziehung => some (.bisEuro 15000)
    | .bezeichnung => if zweimalBestraft u then some .offen else some (.bisEuro 15000)
    | .berufspflicht => if zweimalBestraft u then some .offen else some (.bisEuro 15000)
    | .militaerbezeichnung => some .offen

/-- Eine schwerwiegende Gefahr hebt jede Tat nach Abs 1 oder 2 auf 25 000 Euro. -/
theorem qualifiziert_bei_gefahr (t : Tat) (u : Umstaende) (ht : qualifizierbar t = true)
    (hz : Datum.lt u.tattag inkraft = false) (hg : u.gerichtlichStrafbar = false) (hs : u.schwereGefahr = true) :
    strafrahmen t u = some (.bisEuro 25000) := by
  unfold strafrahmen
  cases t <;> simp_all [qualifizierbar]

/-- Ist die Tat gerichtlich strafbar, gibt es keine Verwaltungsstrafe nach dem PlG. -/
theorem gericht_geht_vor_plg (t : Tat) (u : Umstaende) (h : u.gerichtlichStrafbar = true) : strafrahmen t u = none := by
  unfold strafrahmen; rw [h, Bool.or_true]; rfl

/-- Die Strafbarkeit der unbefugten Militärbezeichnung bleibt wegen des Verweisfehlers offen. -/
theorem militaerbezeichnung_offen (u : Umstaende) (hz : Datum.lt u.tattag inkraft = false)
    (hg : u.gerichtlichStrafbar = false) : strafrahmen .militaerbezeichnung u = some .offen := by
  unfold strafrahmen; simp [hz, hg]

/-- Eine Tat 2026 ohne Vorstrafen. -/
def muster : Umstaende := ⟨⟨2026, 3, 1⟩, false, 0, 0, false⟩

/-- 5 000, 15 000, 25 000 Euro; zwei Vorstrafen derselben Gruppe qualifizieren, je eine aus beiden nicht; vor dem 1. 7. 2014 `none`. -/
example :
    strafrahmen .diagnostikUndGutachten muster = some (.bisEuro 5000) ∧
    strafrahmen .unbefugteAusuebung muster = some (.bisEuro 15000) ∧
    strafrahmen .unbefugteAusuebung { muster with vorstrafenAusuebung := 1, vorstrafenTaetigkeit := 1 } = some (.bisEuro 15000) ∧
    strafrahmen .unbefugteAusuebung { muster with vorstrafenAusuebung := 2 } = some (.bisEuro 25000) ∧
    strafrahmen .diagnostikUndGutachten { muster with vorstrafenTaetigkeit := 2 } = some (.bisEuro 25000) ∧
    strafrahmen .heranziehung { muster with schwereGefahr := true } = some (.bisEuro 25000) ∧
    strafrahmen .berufspflicht muster = some (.bisEuro 15000) ∧
    strafrahmen .berufspflicht { muster with vorstrafenAusuebung := 2 } = some .offen ∧
    strafrahmen .bezeichnung muster = some (.bisEuro 15000) ∧
    strafrahmen .unbefugteAusuebung { muster with tattag := ⟨2014, 6, 30⟩ } = none := by decide

/-- § 48 Abs 9: Die Strafbestimmung zu § 35 (Dokumentation) gilt nur für Sachverhalte nach dem Inkrafttreten.
`true`: Die Sache ist zeitlich erfasst. -/
def dokumentationsverstossZeitlich (sachverhalt : Datum) : Bool := Datum.le inkraft sachverhalt

/-- § 48 Abs 7: Wer beim Inkrafttreten bereits eingetragen war, hatte die Haftpflichtversicherung bis 31. 12. 2015
abzuschließen. -/
def versicherungsfristAltfall (abschluss : Datum) : Bool := Datum.le abschluss ⟨2015, 12, 31⟩

/-- Die Fristen der Übergangsbestimmungen. -/
example : dokumentationsverstossZeitlich ⟨2014, 6, 30⟩ = false ∧ dokumentationsverstossZeitlich ⟨2014, 7, 1⟩ = true ∧
    versicherungsfristAltfall ⟨2015, 12, 31⟩ = true ∧ versicherungsfristAltfall ⟨2016, 1, 1⟩ = false := by decide

end AustrianLawLean.PsychG.Strafen
