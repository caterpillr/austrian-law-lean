import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Pflegefreistellung (§ 50)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
26. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 50 (`LOO40024132`, seit 1. August 2022).

Zitate:
* **§ 50 Abs 1**: „wegen der notwendigen Pflege einer oder eines erkrankten oder verunglückten nahen Angehörigen (Abs. 2) oder einer
  im gemeinsamen Haushalt lebenden erkrankten oder verunglückten Person“ (Z 1), „wegen der Begleitung ihres oder seines erkrankten
  Kindes“ bei einem stationären Aufenthalt, „sofern das Kind das 14. Lebensjahr noch nicht vollendet hat.“ (Z 3)
* **§ 50 Abs 3**: „darf im Kalenderjahr das Ausmaß der auf eine Woche entfallenden dienstplanmäßigen Dienstzeit des
  Vertragsbediensteten nicht übersteigen.“
* **§ 50 Abs 4**: „bis zum Höchstausmaß einer weiteren Woche“ wegen der Pflege des im gemeinsamen Haushalt lebenden erkrankten
  Kindes, „das das zwölfte Lebensjahr noch nicht überschritten hat oder für das erhöhte Familienbeihilfe im Sinn des § 8 Abs. 4 des
  Familienlastenausgleichsgesetzes 1967 gewährt wird“
* **§ 50 Abs 6**: „Bruchteile von Stunden sind hiebei auf volle Stunden aufzurunden.“
* **§ 50 Abs 9**: „Anspruch auf Pflegefreistellung nach Abs. 4 und 8, die oder der nicht mit ihrem oder seinem erkrankten Kind
  (Wahl- oder Pflegekind) im gemeinsamen Haushalt lebt.“

## Geltungsbeginn

`anspruchRest` nimmt den Tag der Verhinderung und gibt vor dem 1. August 2022 `none`: Gelesen sind die geltende Fassung (im RIS seit
1. August 2022) und die am 31. Juli 2021, in der Z 1 bei Angehörigen den gemeinsamen Haushalt verlangte und Abs 4 die erhöhte
Familienbeihilfe nicht kannte; die Fassung dazwischen ist nicht gelesen.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (‚Oö. LVBG §50‘ bei Justiz, VwGH und LVwG; Suchworte ‚Oö. LVBG‘): kein Rechtssatz gefunden. Auch die Suche in den Entscheidungstexten (‚Oö. LVBG‘) ergab zu § 50 nichts.

## Befunde

* **Die zweite Woche gibt es nur für das kranke Kind und erst nach der ersten** (`zweite_woche`).
* **Umrechnung rundet auf** (`umrechnen_grenzen`): Aus 10 verbrauchten Stunden bei Vollzeit werden bei halber Beschäftigung 5,
  aus 9 Stunden ebenfalls 5.
* **Beim 12-jährigen Kind ist die zweite Woche offen** (`zwoelftes_jahr_offen`).

## Lesarten

* „das zwölfte Lebensjahr noch nicht überschritten“: Ob das Jahr nach dem 12. Geburtstag noch dazugehört, sagt der Text nicht
  (wie bei § 16 Abs 2 UrlG, `UrlG.Pflegefreistellung.weitereWoche`): vom 12. bis zum 13. Geburtstag offen (`zwoelftes_jahr_offen`).
  „das 14. Lebensjahr noch nicht vollendet“: vor dem 14. Geburtstag.
* Abs 6 setzt eine Änderung des Beschäftigungsausmaßes voraus: Bei gleichem Ausmaß bleibt die verbrauchte Zeit unverändert.
* Die Wochendienstzeit ist die maßgebende für das Beschäftigungsausmaß (Abs 3 Satz 2 ist damit erfasst).

## Nicht modelliert

* Die COVID-19-Sondergesetze vom Frühjahr 2020 (Fristen) sind nicht berücksichtigt.
* § 2 (Anwendungsbereich): Das Gesetz gilt für privatrechtlich Bedienstete des Landes, aber etwa nicht für
  Landesvertragslehrpersonen, Land- und Forstarbeiter, Bedienstete mit vereinbartem Kollektivvertrag, Lehrlinge, Ferialkräfte
  und Praktikum (Abs 2 und 3); Beamtinnen und Beamte fallen nicht darunter. Die Funktionen setzen voraus, dass es gilt.
* § 50 Abs 1 Z 2 (Ausfall der Betreuungsperson, § 15d Abs 2 MSchG): als Grund, die Voraussetzung ist eine Tatsache.
* Abs 2 (wer naher Angehöriger ist): Tatsache `nahestehend`. Abs 5 (Tage, Halbtage, Stunden), Abs 7 (Anrechnung aus dem
  öffentlich-rechtlichen Dienstverhältnis: Eingabe `verbraucht`), Abs 8 (Antritt von Erholungsurlaub ohne Vereinbarung).
* § 47 (Sonderurlaub), §§ 47a und 47b (Familienhospiz, Frühkarenz), § 49a (Pflegekarenz).

Zuordnung der übrigen Stellen:

* @nicht-modelliert 10000420/p50/abs2: Begriff der nahen Angehörigen; Tatsache `nahestehend`.
* @nicht-modelliert 10000420/p50/abs5: Verbrauch in Tagen, Halbtagen oder Stunden.
* @nicht-modelliert 10000420/p50/abs7: Anrechnung aus dem vorangegangenen Beamtendienstverhältnis; Teil der Eingabe `verbraucht`.
* @nicht-modelliert 10000420/p50/abs8: Antritt von Erholungsurlaub ohne Vereinbarung.

-/

-- Modultabelle: § 50 Oö. LVBG (Pflegefreistellung, zweite Woche, Umrechnung) | `zweite_woche`, `zwoelftes_jahr_offen`, `umrechnen_grenzen`

namespace AustrianLawLean.OoeLVBG.Freistellungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Grund der Verhinderung nach § 50 Abs 1. -/
inductive Grund where
  /-- Z 1: Pflege eines nahen Angehörigen oder einer Person im Haushalt. -/
  | pflege
  /-- Z 2: Betreuung des Kindes, weil die Betreuungsperson ausfällt. -/
  | betreuung
  /-- Z 3: Begleitung des Kindes im Spital. -/
  | begleitung
  deriving DecidableEq, Repr

/-- Die Lage. -/
structure Lage where
  /-- Tag der Verhinderung. -/
  tag : Datum
  /-- Grund. -/
  grund : Grund
  /-- Ist das Kind erkrankt (nicht bloß verunglückt)? Abs 1 Z 3 und Abs 4 nennen nur das erkrankte Kind. -/
  erkrankt : Bool
  /-- Z 1: naher Angehöriger (Abs 2) oder Person im gemeinsamen Haushalt. -/
  nahestehend : Bool
  /-- Geburtstag des Kindes, sofern es um ein Kind des Abs 1 Z 3 oder Abs 4 geht. -/
  kindGeburt : Option Datum
  /-- Lebt das Kind im gemeinsamen Haushalt? -/
  kindImHaushalt : Bool
  /-- Ist es das eigene Kind (Wahl- oder Pflegekind; Abs 9)? -/
  eigenesKind : Bool
  /-- Wird erhöhte Familienbeihilfe gewährt (§ 8 Abs 4 FLAG)? -/
  erhoehteBeihilfe : Bool

/-- Ist das Kind am `tag` jünger als `jahre`? -/
def juengerAls (geburt tag : Datum) (jahre : Nat) : Bool := Datum.lt tag (Datum.plusJahre geburt jahre)

/-- § 50 Abs 1: Liegt ein Grund vor?
@key 10000420/p50/abs1 -/
def grundLiegtVor (l : Lage) : Bool :=
  match l.grund with
  | .pflege => l.nahestehend
  | .betreuung => true
  | .begleitung => match l.kindGeburt with
    | some g => l.erkrankt && juengerAls g l.tag 14
    | none => false

/-- § 50 Abs 4 Z 2 und Abs 9: Kommt die weitere Woche in Betracht? Krankes Kind (Grund Pflege) im Haushalt oder eigenes Kind; ja
mit erhöhter Familienbeihilfe oder vor dem 12. Geburtstag, offen vom 12. bis zum 13. Geburtstag (Lesarten zu „das zwölfte
Lebensjahr noch nicht überschritten“), sonst nein.
@key 10000420/p50/abs4
@key 10000420/p50/abs9 -/
def weitereWocheMoeglich (l : Lage) : Wertung :=
  match l.grund, l.kindGeburt with
  | .pflege, some g =>
    if !(l.erkrankt && (l.kindImHaushalt || l.eigenesKind)) then .nein
    else if l.erhoehteBeihilfe || juengerAls g l.tag 12 then .ja
    else if juengerAls g l.tag 13 then .offen else .nein
  | _, _ => .nein

/-- § 50 Abs 1, 3 und 4: die als Nächstes offenen Minuten im Kalenderjahr (erst die erste Woche, danach die weitere). `wochenMinuten`
ist die dienstplanmäßige Wochendienstzeit, `verbraucht` die im Jahr schon verbrauchte Pflegefreistellung. Die weitere Woche gibt es
erst, wenn die erste verbraucht ist. `none` vor dem 1. August 2022 und wenn offen ist, ob die weitere Woche gebührt, und noch etwas
davon übrig wäre; ohne Grund 0.
@key 10000420/p50/abs3 -/
def anspruchRest (l : Lage) (wochenMinuten verbraucht : Nat) : Option Nat :=
  if Datum.lt l.tag ⟨2022, 8, 1⟩ then none
  else if !grundLiegtVor l then some 0
  else if verbraucht < wochenMinuten then some (wochenMinuten - verbraucht)
  else match weitereWocheMoeglich l with
    | .ja => some (2 * wochenMinuten - verbraucht)
    | .offen => if 2 * wochenMinuten ≤ verbraucht then some 0 else none
    | .nein => some 0

/-- Muster: krankes eigenes Kind im Haushalt, geboren am 1. März 2015, am 2. März 2026. -/
def musterKind : Lage :=
  { tag := ⟨2026, 3, 2⟩, grund := .pflege, nahestehend := true, kindGeburt := some ⟨2015, 3, 1⟩, kindImHaushalt := true,
    eigenesKind := true, erhoehteBeihilfe := false, erkrankt := true }

/-- Erste Woche, dann die zweite, beim 11-jährigen Kind. -/
theorem zweite_woche :
    anspruchRest musterKind 2400 0 = some 2400 ∧ anspruchRest musterKind 2400 2400 = some 2400 ∧
    anspruchRest musterKind 2400 4800 = some 0 ∧
    anspruchRest { musterKind with tag := ⟨2027, 2, 28⟩ } 2400 2400 = some 2400 ∧
    anspruchRest { musterKind with tag := ⟨2027, 3, 1⟩, erhoehteBeihilfe := true } 2400 2400 = some 2400 := by decide

/-- Vom 12. bis zum 13. Geburtstag ist die weitere Woche offen: keine Zahl, außer sie wäre ohnehin verbraucht; die erste Woche
bleibt. Ab dem 13. Geburtstag keine weitere Woche. -/
theorem zwoelftes_jahr_offen :
    weitereWocheMoeglich { musterKind with tag := ⟨2027, 3, 1⟩ } = .offen ∧
    anspruchRest { musterKind with tag := ⟨2027, 3, 1⟩ } 2400 0 = some 2400 ∧
    anspruchRest { musterKind with tag := ⟨2027, 3, 1⟩ } 2400 2400 = none ∧
    anspruchRest { musterKind with tag := ⟨2027, 3, 1⟩ } 2400 4799 = none ∧
    anspruchRest { musterKind with tag := ⟨2027, 3, 1⟩ } 2400 4800 = some 0 ∧
    anspruchRest { musterKind with tag := ⟨2028, 2, 29⟩ } 2400 2400 = none ∧
    weitereWocheMoeglich { musterKind with tag := ⟨2028, 3, 1⟩ } = .nein ∧
    anspruchRest { musterKind with tag := ⟨2028, 3, 1⟩ } 2400 2400 = some 0 ∧
    weitereWocheMoeglich { musterKind with tag := ⟨2028, 3, 1⟩, erhoehteBeihilfe := true } = .ja ∧
    weitereWocheMoeglich { musterKind with erkrankt := false } = .nein ∧
    weitereWocheMoeglich { musterKind with kindImHaushalt := false, eigenesKind := false } = .nein ∧
    weitereWocheMoeglich { musterKind with kindImHaushalt := false } = .ja := by decide

/-- Ohne nahestehende Person und vor 2022 keine Freistellung bzw. keine Antwort; die Spitalsbegleitung endet mit dem 14. Geburtstag. -/
theorem gruende :
    anspruchRest { musterKind with erkrankt := false } 2400 2400 = some 0 ∧
    anspruchRest { musterKind with nahestehend := false } 2400 0 = some 0 ∧
    anspruchRest { musterKind with tag := ⟨2022, 7, 31⟩ } 2400 0 = none ∧
    anspruchRest { musterKind with grund := .begleitung, tag := ⟨2029, 2, 28⟩ } 2400 0 = some 2400 ∧
    anspruchRest { musterKind with grund := .begleitung, tag := ⟨2029, 3, 1⟩ } 2400 0 = some 0 ∧
    anspruchRest { musterKind with grund := .begleitung, erkrankt := false } 2400 0 = some 0 ∧
    anspruchRest { musterKind with grund := .betreuung } 2400 2400 = some 0 := by decide

/-- § 50 Abs 6: die verbrauchte Zeit bei Änderung des Beschäftigungsausmaßes in Minuten, auf volle Stunden aufgerundet. `alt` und
`neu` sind die Wochendienstzeiten in Minuten. Ohne Änderung bleibt die verbrauchte Zeit; `none` bei einer Wochendienstzeit von 0.
@key 10000420/p50/abs6 -/
def umrechnen (verbraucht alt neu : Nat) : Option Nat :=
  if alt = 0 ∨ neu = 0 then none
  else if alt = neu then some verbraucht
  else some ((verbraucht * neu + (60 * alt - 1)) / (60 * alt) * 60)

/-- Halbierung der Wochendienstzeit: 10 Stunden werden 5, 9 Stunden (4,5) werden 5; ohne Änderung bleibt es. -/
theorem umrechnen_grenzen :
    umrechnen 600 2400 1200 = some 300 ∧ umrechnen 540 2400 1200 = some 300 ∧ umrechnen 480 2400 1200 = some 240 ∧
    umrechnen 0 2400 1200 = some 0 ∧ umrechnen 90 2400 2400 = some 90 ∧ umrechnen 90 0 2400 = none ∧
    umrechnen 90 2400 0 = none := by decide

example : anspruchRest { musterKind with tag := ⟨2022, 8, 1⟩, kindGeburt := some ⟨2015, 3, 1⟩ } 2400 600 = some 1800 ∧
    anspruchRest { musterKind with tag := ⟨2022, 7, 31⟩ } 2400 600 = none := by decide +kernel
-- Umrechnung mit Rest: 61 Minuten bei Halbierung sind eine angefangene Stunde
example : umrechnen 121 2400 1200 = some 120 ∧ umrechnen 120 2400 1200 = some 60 ∧ umrechnen 4801 2400 30 = some 120 := by decide

end AustrianLawLean.OoeLVBG.Freistellungen
