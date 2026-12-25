import AustrianLawLean.SJG.Querschnitt
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Jugendgesetz: Gasthäuser, Übernachten, Veranstaltungen, Strafbarkeit (§§ 25, 26, 33, 40 S.JG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. § 25: LSB12014032, § 26: LSB12014033, § 33: LSB40022321, § 40: LSB40022328.

§ 25 Abs 1 S.JG: „Kindern und Jugendlichen bis zum vollendeten 16. Lebensjahr ist es nicht erlaubt, sich ohne Begleitung einer
Aufsichtsperson in Gastgewerbebetrieben aller Art während der im § 24 Abs. 1 angeführten Zeiten aufzuhalten.“

§ 26 S.JG: „(1) Kindern und Jugendlichen bis 16 Jahre ist es nicht erlaubt, ohne Begleitung einer Aufsichtsperson in
Beherbergungsbetrieben aller Art sowie auf Campingplätzen zu übernachten. (2) Abs. 1 gilt nicht für das Übernachten von
Jugendlichen zwischen 14 und 16 Jahren, wenn vom Standpunkt des Jugendschutzes keine Bedenken bestehen (zB im Zusammenhang mit der
Verrichtung von Arbeitsleistungen, auf Ausflügen).“

§ 33 Abs 1 bis 3 S.JG (Auszug): „(1) Kindern und Jugendlichen bis zum vollendeten 16. Lebensjahr ist es nicht erlaubt, ohne
Begleitung einer Aufsichtsperson sonstige, nicht unter § 28 fallende öffentliche Veranstaltungen während der im § 24 Abs. 1
angeführten Zeiten zu besuchen. (2) Kinder bis sechs Jahre müssen sich beim Besuch sonstiger öffentlicher Veranstaltungen (Abs. 1)
stets in Begleitung einer Aufsichtsperson befinden. Dies gilt nicht bei besonders für Kinder geeigneten Veranstaltungen, die
spätestens um 20:00 Uhr enden. (3) Abs. 1 gilt nicht a) für Jugendliche ab dem vollendeten 14. Lebensjahr, wenn - es sich um eine
Tanzveranstaltung handelt, die von Jugendorganisationen, […] veranstaltet wird; oder - die Tanzveranstaltung der künstlerischen
Betätigung oder der Brauchtumspflege dient; b) für Kinder und Jugendliche für sonstige Veranstaltungen von Jugendorganisationen,
die Mitglied des Landes-Jugendbeirates sind.“

§ 40 Abs 1 S.JG (Auszug): „Übertretungen der Bestimmungen des § 36, die nicht in der Öffentlichkeit begangen werden, sind nicht zu
bestrafen. Jugendliche ab Vollendung des 16. Lebensjahres sind bei Übertretung der Bestimmungen des § 36 Abs 2 auch dann
straffrei, wenn die Übertretung in der Öffentlichkeit erfolgt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Zu Hause ist Alkohol und Tabak auch in Salzburg verboten (§ 36), aber nicht strafbar; Tabak ist ab 16 auch in der Öffentlichkeit
  straffrei, Nikotinbeutel (§ 36 Abs 2a) nicht (`tabak_ab_16_straffrei`).
* Ob eine Veranstaltung unter § 33 Abs 3 fällt, steht nicht in der Eingabe: Allein außerhalb der Zeiten antwortet das Modell mit
  `none`. Theater und Film (§ 28, andere Zeiten) sind nicht modelliert.

## Nicht modelliert

§§ 27 bis 32 (Betriebsanlagen, Theater, Film), § 33 Abs 4 (Ring- und Boxkämpfe), die übrigen Strafbestimmungen des § 40.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 26, 33, 40 S.JG (Gasthaus, Übernachten, Veranstaltungen, Strafbarkeit) | `tabak_ab_16_straffrei`

namespace AustrianLawLean.SJG

open Grundlagen Grundlagen.Wertung

/-- § 25 Abs 1: Gasthaus zur Uhrzeit `t`. `begleitet`: Aufsichtsperson (§ 22 Abs 1 Z 3). -/
def gasthausErlaubt (alter : Nat) (t : Uhrzeit) (begleitet : Bool) : Bool :=
  if 16 ≤ alter then true else begleitet || erlaubteZeit alter t

/-- § 26: Ist das Übernachten in Beherbergungsbetrieben oder auf Campingplätzen ohne Weiteres verboten? `unbedenklich`: ob vom
    Standpunkt des Jugendschutzes keine Bedenken bestehen (Abs 2, nur 14 und 15 Jahre). -/
def naechtigungVerboten (alter : Nat) (begleitet : Bool) (unbedenklich : Wertung) : Wertung :=
  if 16 ≤ alter || begleitet then .nein
  else if alter < 14 then .ja
  else match unbedenklich with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-- § 33 Abs 1 bis 3: sonstige öffentliche Veranstaltungen. `none`: Es kommt auf die Art der Veranstaltung an. -/
def veranstaltungErlaubt (alter : Nat) (t : Uhrzeit) (begleitet : Bool) : Option Bool :=
  if 16 ≤ alter || begleitet then some true
  else if alter ≤ 6 then none
  else if erlaubteZeit alter t then some true
  else none

/-- § 24 und § 33 zusammen. -/
def aufenthaltErlaubtW (a : Aufenthalt) : Option Bool :=
  let beg := match a.begleitung with | some b => istAufsichtsperson b | none => false
  if !a.ort.oeffentlicheVeranstaltung then some (aufenthaltErlaubt a)
  else if !aufenthaltErlaubt a then some false
  else veranstaltungErlaubt a.alter a.zeit beg

/-- Was nach § 36 verboten ist, für die Straffreiheit nach § 40 Abs 1. -/
inductive Verbot36
  | alkohol
  /-- Tabakwaren (§ 36 Abs 2). -/
  | tabak
  /-- Nikotinbeutel und andere Nikotinerzeugnisse (§ 36 Abs 2a). -/
  | nikotinbeutel
  deriving DecidableEq, Repr

/-- § 40 Abs 1: Ist eine Übertretung des § 36 durch einen Jugendlichen nach diesen Sätzen nicht zu bestrafen? -/
def straffrei36 (alter : Nat) (v : Verbot36) (oeffentlich : Bool) : Bool :=
  !oeffentlich || (decide (16 ≤ alter) && decide (v = .tabak))

/-- Tabak ist für 16- und 17-Jährige auch in der Öffentlichkeit straffrei, Alkohol und Nikotinbeutel nicht. -/
theorem tabak_ab_16_straffrei :
    straffrei36 16 .tabak true = true ∧ straffrei36 15 .tabak true = false ∧
    straffrei36 17 .alkohol true = false ∧ straffrei36 17 .nikotinbeutel true = false := by
  decide

/-- § 25: ab 16 keine Schranke im Gasthaus. -/
theorem gasthaus_ab_16 : gasthausErlaubt 16 (Uhrzeit.um 3 0) false = true := by
  decide

/-- § 26: die Altersgrenzen 14 und 16 und die Unbedenklichkeit. -/
theorem salzburg_grenzfaelle_naechtigung :
    naechtigungVerboten 13 false .ja = .ja ∧ naechtigungVerboten 14 false .ja = .nein ∧
    naechtigungVerboten 14 false .nein = .ja ∧ naechtigungVerboten 14 false .offen = .offen ∧
    naechtigungVerboten 13 true .nein = .nein := by
  decide

/-- § 33: Begleitete und ab 16 immer; bis 6 Jahre allein ist die Art der Veranstaltung entscheidend. -/
theorem grenzfaelle_veranstaltung :
    veranstaltungErlaubt 16 (Uhrzeit.um 3 0) false = some true ∧ veranstaltungErlaubt 5 (Uhrzeit.um 3 0) true = some true ∧
    veranstaltungErlaubt 6 (Uhrzeit.um 12 0) false = none ∧ veranstaltungErlaubt 7 (Uhrzeit.um 12 0) false = some true := by
  decide

/-- Außerhalb von Veranstaltungen gilt § 24; ist schon die Straße verboten, bleibt es dabei. -/
theorem salzburg_grenzfaelle_aufenthalt :
    aufenthaltErlaubtW ⟨13, Ort.strasse, Uhrzeit.um 12 0, none, false, false⟩ = some true ∧
    aufenthaltErlaubtW ⟨13, ⟨true, false, true, false⟩, Uhrzeit.um 3 0, none, false, false⟩ = some false := by
  decide

end AustrianLawLean.SJG
