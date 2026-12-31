import AustrianLawLean.BgldRPG.Widmungsverfahren

/-!
# Bgld. RPG 2019: Vereinfachtes Widmungsverfahren (§§ 44 und 44a)

Fassung: § 44 (`LBG40029743`, seit 29. Oktober 2026; davor `LBG40027584` seit 7. Jänner 2025) und § 44a (`LBG40027594`, seit
7. Jänner 2025). Gesetzesnummer 20001224, abgefragt am 31. Dezember 2026. CC BY 4.0. Die Fassung vom 29. Oktober 2026 ändert den
Wortlaut von § 44 Abs 2 und 7: Abs 2 Z 1 sagt seither, dass innerhalb der 1 500 m² auch Erschließungs-, Zufahrts- und
Wendeflächen gewidmet werden können (`m2` ist die gesamte Widmungsfläche). Die Grenzen von 1 500 m² und 500 m² und die Fristen
sind gleich.

Zitate (wörtlich, Auszüge):
* **§ 44 Abs 2 Z 1 (LBG40029743):** „wobei die Widmungsfläche ein Größenausmaß von 1 500“ m² ‚nicht überschreiten darf‘.
* **§ 44 Abs 2 Z 2:** „wobei die Widmungsfläche ein Größenausmaß von 500“ m² ‚nicht überschreiten darf‘.
* **§ 44 Abs 3:** „Pro Widmungsverfahren können maximal drei Änderungsfälle im vereinfachten Verfahren umgewidmet werden.“
* **§ 44 Abs 5:** „Das vereinfachte Verfahren ist nicht bei Änderungen des Flächenwidmungsplanes anzuwenden, die dem Verfahren
  einer Umweltprüfung unterliegen.“
* **§ 44a Abs 1 (LBG40027594):** „Wenn die Gemeinde bereits über ein rechtskräftiges Örtliches Entwicklungskonzept gemäß § 26f
  verfügt kann der Gemeinderat im vereinfachten Verfahren folgende Widmungsänderungen vornehmen, sofern diese den im Örtlichen
  Entwicklungskonzept festgelegten Zielsetzungen der Gemeinde nicht widersprechen:“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Norm-Suche zu § 44 beim VwGH, VfGH und LVwG ohne Treffer (31. Dezember 2026). Zu § 44a wurde keine eigene Suche gemacht.

## Geltungsbeginn

Seit 7. Jänner 2025. **§ 44 tritt mit 1. Jänner 2028 außer Kraft** (§ 59 Abs 14 Z 2 lit b); ab diesem Tag und vor dem 7. Jänner
2025 liefert `voraussetzungen44` `none`.

## Befunde

* **Verweisfehler (schon im Landesgesetzblatt LGBl. Nr. 108/2024):** § 44a Abs 6 nennt „Erinnerungen gemäß Abs. 4“ und „entsprechend Abs. 2
  und 4“, Erinnerungen und Auflage stehen in Abs 3 (Abs 4 schließt die Umweltprüfung aus, Abs 2 regelt Anpassungen). § 44b Abs 4 (`LBG40027595`) nennt den
  „Abgleich der digitalen Daten nach Abs. 4“, der Abgleich steht in Abs 3. Siehe `site/fehler/`.

* **Zwei Ziffern ohne eigenen Anwendungsbereich:** § 44a Abs 1 Z 4 und Z 5 unterscheiden sich nur darin, dass Z 4 keine
  Beeinträchtigungen und Z 5 keine unzumutbaren verlangt. Was Z 4 erlaubt, erlaubt daher immer auch Z 5 (`z4_in_z5`); ebenso
  Z 7 und Z 8 bei den Verkehrsflächen (`z7_in_z8`).
* **Die Grenzen 1 500 m² und 500 m² schließen nicht jede größere Fläche aus:** Die Fälle des Abs 2 sind nur Beispiele
  (‚insbesondere‘); darüber antwortet das Modell offen (`zu_gross_bleibt_offen`).

**Annahmen:** Die Beeinträchtigung der Nachbarschaft ist eine Eingabe mit den Stufen keine, zumutbar, unzumutbar und offen. ‚Vor
Erlassung eines Örtlichen Entwicklungskonzeptes‘ in der Überschrift des § 44: Besteht ein rechtskräftiges Konzept, antwortet das
Modell für § 44 offen (Lesart). Die Widmungskategorien sind die Ziffern des § 33 Abs 3 (Eingabe).

## Nicht modelliert

* § 44 Abs 4 (Auflage, Verständigung; Auflage zwei Wochen mit `Entwicklungskonzept.auflageLangGenug`), Abs 6 und 7.
* § 44a Abs 2 (Anpassungen an Katastralmappe und Gemeindegrenzen, Eintragungen nach §§ 33a, 40a und 45 Abs 2, Kenntlichmachungen nach § 32), Abs 3 (Auflage zwei Wochen, ebenso), Abs 5 und 7.
* § 44b (parallel laufende Verfahren; Abs 2 erlaubt dort nach der Auflage nur Änderungen ohne kumulative Auswirkungen). § 44a Abs 6 verweist auf ‚Abs. 2 und 4‘, gemeint ist nach dem Aufbau wohl die Auflage des
  Abs 3; § 44b Abs 4 verweist auf ‚Abs. 4‘ für den Datenabgleich des Abs 3 (mutmaßliche Verweisfehler, nicht modelliert).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44 Abs 1 bis 3, 5 und 8, 44a Abs 1 und 4 Bgld. RPG 2019 (vereinfachtes Widmungsverfahren) | `z4_in_z5`, `zu_gross_bleibt_offen`

namespace AustrianLawLean.BgldRPG.VereinfachtesVerfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BgldRPG.Entwicklungskonzept

/-- Vorgeschriebene Auflage in Wochen (§§ 44 Abs 4, 44a Abs 3), auch die Stellungnahmefrist der Nachbargemeinden. -/
def auflageWochen : Nat := 2

example : auflageLangGenug auflageWochen ⟨2026, 3, 2⟩ ⟨2026, 3, 15⟩ = some true
    ∧ auflageLangGenug auflageWochen ⟨2026, 3, 2⟩ ⟨2026, 3, 14⟩ = some false := by decide +kernel

/-- § 44 Abs 2: die Fälle eines berücksichtigungswürdigen Einzelfalls. -/
inductive Einzelfall where
  /-- Z 1: Neuwidmung oder Erweiterung von Bauland; `kategorie` ist die Ziffer in § 33 Abs 3. -/
  | bauland (kategorie m2 : Nat) (bedarf keineUebermaessigeBelaestigung : Wertung)
  /-- Z 2: Erweiterung einer Grünflächensonderausweisung mit Bedarf und Nachweis. -/
  | gruenSonder (m2 : Nat) (bedarfUndNachweis : Wertung)
  /-- Z 3: besonderer Ausnahmefall, etwa unverschuldet drohender Förderverlust. -/
  | ausnahme (liegtVor : Wertung)
  /-- Ein anderer, nicht genannter Fall. -/
  | sonst

/-- § 44 Abs 2: Ist es ein berücksichtigungswürdiger Einzelfall? Die Aufzählung ist offen (‚insbesondere‘): Was sie nicht
    erfasst, ist `offen`, nie `nein`. -/
def beruecksichtigungswuerdig : Einzelfall → Wertung
  | .bauland k m2 bedarf belaestigung =>
    if [1, 2, 3, 5, 6].contains k ∧ m2 ≤ 1500 then
      match bedarf.und belaestigung with
      | .ja => .ja
      | _ => .offen
    else .offen
  | .gruenSonder m2 b => if m2 ≤ 500 then (match b with | .ja => .ja | _ => .offen) else .offen
  | .ausnahme w => match w with | .ja => .ja | _ => .offen
  | .sonst => .offen

/-- Über 1 500 m² Bauland ist der Fall nach Z 1 nicht erfasst, aber auch nicht ausgeschlossen. -/
theorem zu_gross_bleibt_offen (k m2 : Nat) (b n : Wertung) (h : 1500 < m2) :
    beruecksichtigungswuerdig (.bauland k m2 b n) = .offen := by
  simp [beruecksichtigungswuerdig, show ¬ m2 ≤ 1500 by omega]

example : beruecksichtigungswuerdig (.bauland 1 1500 .ja .ja) = .ja
    ∧ beruecksichtigungswuerdig (.bauland 1 1501 .ja .ja) = .offen
    ∧ beruecksichtigungswuerdig (.bauland 4 100 .ja .ja) = .offen
    ∧ beruecksichtigungswuerdig (.gruenSonder 500 .ja) = .ja
    ∧ beruecksichtigungswuerdig (.gruenSonder 501 .ja) = .offen
    ∧ beruecksichtigungswuerdig (.ausnahme .ja) = .ja := by decide

/-- § 44 Abs 1, 3 und 5. -/
structure Antrag44 where
  keineOeffentlichenInteressenEntgegen : Wertung := .offen
  erschliessungGesichert : Wertung := .offen
  keineWesentlicheOrtsaenderung : Wertung := .offen
  nachbarrechteNichtVerletzt : Wertung := .offen
  keineUnzumutbarenBeeintraechtigungen : Wertung := .offen
  fall : Einzelfall
  aenderungsfaelleImVerfahren : Nat
  umweltpruefung : Wertung := .offen
  oekRechtskraeftig : Bool

/-- § 44: Sind die Voraussetzungen des vereinfachten Verfahrens am `stichtag` erfüllt? `none` außerhalb der Geltung. Ein `ja` sagt
    nur, dass § 44 nicht im Weg steht. -/
def voraussetzungen44 (a : Antrag44) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag ab2025 || Datum.le ⟨2028, 1, 1⟩ stichtag then none else
  some <|
    if a.umweltpruefung = .ja ∨ 3 < a.aenderungsfaelleImVerfahren then .nein else
    let w := a.keineOeffentlichenInteressenEntgegen.und <| a.erschliessungGesichert.und <|
      a.keineWesentlicheOrtsaenderung.und <| a.nachbarrechteNichtVerletzt.und <|
      a.keineUnzumutbarenBeeintraechtigungen.und <| (beruecksichtigungswuerdig a.fall).und a.umweltpruefung.nicht
    if a.oekRechtskraeftig then (match w with | .nein => .nein | _ => .offen) else w

/-- Musterantrag: alle Voraussetzungen liegen vor. -/
def muster44 : Antrag44 :=
  { keineOeffentlichenInteressenEntgegen := .ja, erschliessungGesichert := .ja, keineWesentlicheOrtsaenderung := .ja,
    nachbarrechteNichtVerletzt := .ja, keineUnzumutbarenBeeintraechtigungen := .ja, fall := .bauland 1 900 .ja .ja,
    aenderungsfaelleImVerfahren := 3, umweltpruefung := .nein, oekRechtskraeftig := false }

example : voraussetzungen44 muster44 ⟨2025, 1, 7⟩ = some .ja
    ∧ voraussetzungen44 muster44 ⟨2025, 1, 6⟩ = none
    ∧ voraussetzungen44 muster44 ⟨2027, 12, 31⟩ = some .ja
    ∧ voraussetzungen44 muster44 ⟨2028, 1, 1⟩ = none
    ∧ voraussetzungen44 { muster44 with aenderungsfaelleImVerfahren := 4 } ⟨2026, 3, 2⟩ = some .nein
    ∧ voraussetzungen44 { muster44 with umweltpruefung := .ja } ⟨2026, 3, 2⟩ = some .nein
    ∧ voraussetzungen44 { muster44 with erschliessungGesichert := .nein } ⟨2026, 3, 2⟩ = some .nein
    ∧ voraussetzungen44 { muster44 with oekRechtskraeftig := true } ⟨2026, 3, 2⟩ = some .offen := by decide +kernel

/-! ## § 44a: nach Erlassung eines Entwicklungskonzepts -/

/-- Wie stark die Nachbarschaft beeinträchtigt wird. -/
inductive Belastung where
  | keine
  | zumutbar
  | unzumutbar
  | offen
  deriving DecidableEq, Repr

/-- Keine Beeinträchtigungen zu befürchten. -/
def Belastung.keineBefuerchten : Belastung → Wertung
  | .keine => .ja
  | .offen => .offen
  | _ => .nein

/-- Keine unzumutbaren Beeinträchtigungen zu befürchten. -/
def Belastung.keineUnzumutbaren : Belastung → Wertung
  | .unzumutbar => .nein
  | .offen => .offen
  | _ => .ja

/-- § 44a Abs 1 Z 4 und 5: Grünflächen nach § 40 Abs 2 und 3. -/
structure Gruen where
  inEignungszoneOderWichtigerGrund : Wertung := .offen
  nachbarrechteNichtVerletzt : Wertung := .offen
  belastung : Belastung

/-- § 44a Abs 1 Z 4. -/
def z4 (g : Gruen) : Wertung :=
  g.inEignungszoneOderWichtigerGrund.und (g.nachbarrechteNichtVerletzt.und g.belastung.keineBefuerchten)

/-- § 44a Abs 1 Z 5. -/
def z5 (g : Gruen) : Wertung :=
  g.inEignungszoneOderWichtigerGrund.und (g.nachbarrechteNichtVerletzt.und g.belastung.keineUnzumutbaren)

/-- Was Z 4 erlaubt, erlaubt immer auch Z 5. -/
theorem z4_in_z5 (g : Gruen) (h : z4 g = .ja) : z5 g = .ja := by
  unfold z4 at h; unfold z5
  cases hb : g.belastung <;> cases hi : g.inEignungszoneOderWichtigerGrund <;>
    cases hn : g.nachbarrechteNichtVerletzt <;> simp_all [Belastung.keineBefuerchten, Belastung.keineUnzumutbaren, Wertung.und]

/-- Die Umkehrung gilt nicht: eine zumutbare Beeinträchtigung erfüllt Z 5, aber nicht Z 4. -/
example : z4 ⟨.ja, .ja, .zumutbar⟩ = .nein ∧ z5 ⟨.ja, .ja, .zumutbar⟩ = .ja ∧ z4 ⟨.ja, .ja, .keine⟩ = .ja := by decide

/-- § 44a Abs 1 Z 7 und 8: Verkehrsflächen (§ 39), mit und ohne ‚unzumutbar‘. -/
def z7 (b : Belastung) : Wertung := b.keineBefuerchten

/-- § 44a Abs 1 Z 8. -/
def z8 (b : Belastung) : Wertung := b.keineUnzumutbaren

/-- Was Z 7 erlaubt, erlaubt immer auch Z 8. -/
theorem z7_in_z8 (b : Belastung) (h : z7 b = .ja) : z8 b = .ja := by
  cases b <;> simp_all [z7, z8, Belastung.keineBefuerchten, Belastung.keineUnzumutbaren]

/-- Die Widmungsänderungen des § 44a Abs 1. -/
inductive Widmung where
  /-- Z 1 und 2: Bauland nach § 33 Abs 3 Z 1, 9 bzw. 2, 3, 6, 7. -/
  | bauland (kategorie : Nat)
  /-- Z 3: Bauland nach § 33 Abs 3 Z 5 ohne wesentliche Auswirkungen auf die Ortsstruktur. -/
  | baulandZ5 (ohneWesentlicheAuswirkung : Wertung)
  /-- Z 4 und 5: Grünfläche nach § 40 Abs 2 und 3. -/
  | gruenSonder (g : Gruen)
  /-- Z 6: Grünfläche nach § 40 Abs 1. -/
  | gruenAllgemein
  /-- Z 7 und 8: Verkehrsfläche. -/
  | verkehr (b : Belastung)

/-- Erfasst § 44a Abs 1 diese Widmung? Kategorie 5 hängt von der Ortsstruktur ab (`baulandZ5`), ohne diese Angabe offen. Z 4 und 5 (ebenso Z 7 und 8) stehen nebeneinander, es genügt eine. -/
def erfasst : Widmung → Wertung
  | .bauland k => if [1, 2, 3, 6, 7, 9].contains k then .ja else if k = 5 then .offen else .nein
  | .baulandZ5 o => o
  | .gruenSonder g => (z4 g).oder (z5 g)
  | .gruenAllgemein => .ja
  | .verkehr b => (z7 b).oder (z8 b)

/-- § 44a Abs 1 und 4: Voraussetzungen am `stichtag`; `none` vor dem 7. Jänner 2025. -/
def voraussetzungen44a (w : Widmung) (oekRechtskraeftig : Bool) (widersprichtOek umweltpruefung : Wertung) (stichtag : Datum) :
    Option Wertung :=
  if Datum.lt stichtag ab2025 then none else
  some <| if oekRechtskraeftig = false then .nein else
    (erfasst w).und (widersprichtOek.nicht.und umweltpruefung.nicht)

example : erfasst (.bauland 5) = .offen ∧ erfasst (.baulandZ5 .ja) = .ja := by decide

example : voraussetzungen44a (.bauland 1) true .nein .nein ⟨2026, 3, 2⟩ = some .ja
    ∧ voraussetzungen44a (.bauland 4) true .nein .nein ⟨2026, 3, 2⟩ = some .nein
    ∧ voraussetzungen44a (.bauland 1) false .nein .nein ⟨2026, 3, 2⟩ = some .nein
    ∧ voraussetzungen44a (.bauland 1) true .ja .nein ⟨2026, 3, 2⟩ = some .nein
    ∧ voraussetzungen44a (.gruenSonder ⟨.ja, .ja, .zumutbar⟩) true .nein .nein ⟨2028, 3, 2⟩ = some .ja
    ∧ voraussetzungen44a (.verkehr .unzumutbar) true .nein .nein ⟨2026, 3, 2⟩ = some .nein
    ∧ voraussetzungen44a .gruenAllgemein true .nein .nein ⟨2025, 1, 6⟩ = none := by decide +kernel

end AustrianLawLean.BgldRPG.VereinfachtesVerfahren
