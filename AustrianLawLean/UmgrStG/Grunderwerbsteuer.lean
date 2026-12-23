import AustrianLawLean.GrEStG.Steuer
import AustrianLawLean.GrEStG.Anteile

/-!
# Grunderwerbsteuer bei Umgründungen (§ 6 Abs 5 und § 22 Abs 5 UmgrStG; § 4 Abs 4 und § 7 Abs 1 Z 2 lit c GrEStG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Umgründungssteuergesetz (UmgrStG, BGBl. Nr. 699/1991): § 6 (`NOR40218440`), § 22 (`NOR40218445`). Grunderwerbsteuergesetz 1987 (GrEStG, BGBl. Nr. 309/1987):
§ 4 (`NOR40273537`), § 7 (`NOR40273540`). Alle vier gelten in der Fassung vom 1. Jänner 2030 gleich; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 6 Abs 5 UmgrStG:** „Werden auf Grund einer Verschmelzung nach § 1 Erwerbsvorgänge nach § 1 des Grunderwerbsteuergesetzes 1987 verwirklicht, so ist die Grunderwerbsteuer gemäß § 4 in Verbindung mit § 7 des
  Grunderwerbsteuergesetzes 1987 zu berechnen.“
* **§ 22 Abs 5 UmgrStG:** „Werden auf Grund einer Einbringung nach § 12 Erwerbsvorgänge nach § 1 des Grunderwerbsteuergesetzes 1987 verwirklicht, so ist die Grunderwerbsteuer gemäß § 4 in Verbindung mit § 7 des
  Grunderwerbsteuergesetzes 1987 zu berechnen.“
* **§ 4 Abs 4 Satz 1 und 2 GrEStG:** „Abweichend von Abs. 2 und 3 ist bei Erwerbsvorgängen auf Grund einer Umgründung im Sinne des Umgründungssteuergesetzes und bei Vorgängen gemäß § 1 Abs. 3 jeweils im Zusammenhang mit
  einer Immobiliengesellschaft die Steuer für alle vom Erwerbsvorgang umfassten Grundstücke vom gemeinen Wert (§ 10 BewG 1955 in der jeweils geltenden Fassung) des Grundstückes zu berechnen. Dies gilt nicht, wenn alle
  an der grundstücksbesitzenden Gesellschaft vor und nach dem Umgründungsvorgang oder Vorgang gemäß § 1 Abs. 3 unmittelbar beteiligten Gesellschafter dem Personenkreis des § 26a Abs. 1 Z 1 des Gerichtsgebührengesetzes angehören.“
* **§ 4 Abs 4 Satz 3 GrEStG:** „Eine Immobiliengesellschaft liegt vor, wenn der Schwerpunkt der Gesellschaft in der Veräußerung, Vermietung oder Verwaltung von Grundstücken liegt.“
* **§ 7 Abs 1 Z 2 lit c GrEStG:** „Die Steuer beträgt bei Erwerben von Grundstücken gemäß § 6 Abs. 1 Z 2 auf Grund einer Umgründung im Sinne des Umgründungssteuergesetzes oder eines Vorganges gemäß § 1 Abs. 3 – wenn das
  Grundstück zum Vermögen einer Immobiliengesellschaft (§ 4 Abs. 4) gehört und die Steuer vom gemeinen Wert zu berechnen ist 3,5%, – in allen übrigen Fällen 0,5%.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** **UmgrStR 2002 Rz 337** (BMF-Findok, Fassung 15 ab 16. 12. 2025, GZ 2025-0.981.373; Abschnitt 1.6.5.2, Kapitelfassung ab 16. 12. 2025; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/umgrstr-2002/rz-337`; Quelle: Bundesministerium für Finanzen, Findok): „Die Bemessungsgrundlage - Grundstückswert (bei nicht land- und forstwirtschaftlichen Grundstücken) oder einfacher Einheitswert (bei land- und forstwirtschaftlichen Grundstücken) - gilt unabhängig davon, ob eine Verschmelzung mit einer grunderwerbsteuerlichen Gegenleistung (zB Anteilsgewährung) oder ohne eine solche erfolgt.“ Verhältnis zum modellierten Gesetz (§ 6 Abs 5 UmgrStG, § 4 Abs 3 Z 2 und Abs 4 GrEStG 1987, `NOR40218440`, `NOR40273537`): **deckt** den Grundstückswert bei nicht land- und forstwirtschaftlichen Grundstücken unabhängig von der Gegenleistung (§ 4 Abs 3 Z 2 GrEStG; `Grundlage.grundstueckswert`). Die Randzahl ist **enger** als das Gesetz: Sie nennt die Ausnahme des § 4 Abs 4 GrEStG (bei einer Immobiliengesellschaft die Steuer vom gemeinen Wert, mit 3,5 %) nicht. Diese Regel stand schon in der RIS-Fassung vom 16. 12. 2025 (`--datum 2025-12-16`), die Randzahl ist also nicht überholt, sondern unvollständig; wer nur sie liest, rechnet bei der Immobiliengesellschaft zu niedrig (`immobiliengesellschaft_dreieinhalb`). Den einfachen Einheitswert bei land- und forstwirtschaftlichen Grundstücken (§ 4 Abs 2 Z 4 GrEStG) bildet das Modell nicht ab (siehe „Nicht modelliert“).

## Rechtsprechung

Abgefragt: `ris.py judikatur "UmgrStG §22 Abs5"` und `"GrEStG 1987 §4 Abs4"` (Vwgh, Volltext): zu § 4 Abs 4 GrEStG kein Treffer, zu § 22 Abs 5 UmgrStG einer.

* **VwGH Ro 2020/16/0049 (ECLI:AT:VWGH:2022:RO2020160049.J05):** »Mit dem SteuerreformG 2015/2016 wurden die speziellen Regelungen über die Bemessungsgrundlage im UmgrStG 1991 durch reine Verweise auf die
  Bestimmungen des GrEStG 1987 ersetzt«. Der Rechtssatz sagt weiter, die Grunderwerbsteuer sei bei Vorgängen nach dem UmgrStG (ohne land- und forstwirtschaftliche Grundstücke) immer vom Grundstückswert mit 0,5 % zu berechnen:
  das ist durch die später eingefügte Regel für Immobiliengesellschaften (§ 4 Abs 4, § 7 Abs 1 Z 2 lit c GrEStG in der Fassung vom 9. Dezember 2026) überholt und im Modell nicht mehr so; auf diesen Teil stützt sich das Modell nicht.

## Befunde

* **Die Immobiliengesellschaft zahlt ein Vielfaches (`immobiliengesellschaft_dreieinhalb`):** Gehört das Grundstück zu einer Immobiliengesellschaft, wird vom gemeinen Wert mit 3,5 % gerechnet, sonst vom Grundstückswert mit 0,5 %.
  Bei einem Grundstückswert von 400 000 Euro und einem gemeinen Wert von 1 000 000 Euro sind das 35 000 statt 2 000 Euro. Die Immobiliengesellschaft ist nie billiger (`immobiliengesellschaft_nie_billiger`), wenn der gemeine Wert
  den Grundstückswert nicht unterschreitet.
* **Ausnahme für nahestehende Gesellschafter (`nahestehende_gesellschafter_halbes_prozent`):** Gehören alle unmittelbar beteiligten Gesellschafter vor und nach dem Vorgang dem Personenkreis des § 26a Abs 1 Z 1 GGG an
  (Angehörige), gilt auch bei einer Immobiliengesellschaft das halbe Prozent vom Grundstückswert.
* **Die Verweisung gibt keine eigene Steuer (`umgruendung_regelsatz_verweis`):** Der Satz von 3,5 % ist der Normaltarif des § 7 Abs 1 Z 3 GrEStG (`AustrianLawLean.GrEStG.Steuer.regelSteuer`).

**Annahmen:** Beträge sind ganze Cent. Die Regel für die Immobiliengesellschaft gilt seit 1. Juli 2025 (§ 4 Abs 4 und § 7 Abs 1 Z 2 lit c GrEStG in der Fassung BGBl. I Nr. 25/2025, § 18 Abs 2w; BGBl. I Nr. 97/2025 hat später nur die land- und forstwirtschaftlichen Grundstücke einbezogen). `steuer` rechnet diese Fassung nach dem Tag der Steuerschuld; davor kein Ergebnis (bis dahin galt das halbe Prozent vom Grundstückswert, VwGH Ro 2020/16/0049, `GrEStG/Tarif`). Die Steuer wird einmal am Ende nach § 204 Abs 1 BAO gerundet (`GrEStG.Steuer.runden`). `AustrianLawLean.GrEStG.Anteile` rechnet dieselbe Regel für Vorgänge nach § 1 Abs 3 GrEStG (Anteilsvereinigung);
dass beide Module für gleiche Eingaben gleich rechnen, zeigt `gleich_wie_anteile`. Ob eine Immobiliengesellschaft vorliegt (Schwerpunkt der Gesellschaft, § 4 Abs 4 Satz 3 und 4: überwiegend nicht betrieblich genutzte Grundstücke oder überwiegend Einkünfte aus Grundstücken),
und ob alle Gesellschafter zum Personenkreis zählen, sind Eingaben (`GrEStG.Anteile.immobiliengesellschaft`; ist sie offen, gibt es kein Ergebnis).

## Nicht modelliert

* Land- und forstwirtschaftliche Grundstücke (§ 4 Abs 2 Z 4, Wert nach § 6), die Steuer vom Wert der Gegenleistung, Vorgänge nach § 1 Abs 3 GrEStG (Anteilsvereinigung), Befreiungen (§ 3), Selbstberechnung und Fristen,
  die Grundbuchseintragungsgebühr, die Berechnung von Grundstückswert und gemeinem Wert, die Bemessung bei teilweiser Übertragung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Abs 5, § 22 Abs 5 UmgrStG, § 4 Abs 4, § 7 Abs 1 Z 2 lit c GrEStG (Grunderwerbsteuer bei Umgründungen, Immobiliengesellschaft), VwGH Ro 2020/16/0049 | `immobiliengesellschaft_dreieinhalb`, `nahestehende_gesellschafter_halbes_prozent`, `umgruendung_regelsatz_verweis`, `immobiliengesellschaft_nie_billiger`, `gleich_wie_anteile`

namespace AustrianLawLean.UmgrStG.Grunderwerbsteuer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Sachverhalt: der grunderwerbsteuerliche Erwerbsvorgang aus einer Verschmelzung oder Einbringung. Beträge in Cent. -/
structure Erwerb where
  /-- Grundstückswert nach § 6 Abs 1 Z 2 GrEStG. -/
  grundstueckswert : Nat
  /-- Gemeiner Wert des Grundstücks (§ 10 BewG). -/
  gemeinerWert : Nat
  /-- Das Grundstück gehört zum Vermögen einer Immobiliengesellschaft (§ 4 Abs 4 Satz 3 bis 5 GrEStG). -/
  immobiliengesellschaft : Wertung
  /-- Alle an der Gesellschaft vor und nach dem Vorgang unmittelbar beteiligten Gesellschafter gehören zum Personenkreis des § 26a Abs 1 Z 1 GGG. -/
  alleGesellschafterNahestehend : Bool

/-- Wonach die Steuer berechnet wird. -/
inductive Grundlage where
  /-- Vom Grundstückswert (§ 4 Abs 3 Z 2 GrEStG). -/
  | grundstueckswert
  /-- Vom gemeinen Wert (§ 4 Abs 4 GrEStG). -/
  | gemeinerWert
  deriving DecidableEq, Repr

/-- § 4 Abs 4: Die Bemessungsgrundlage: gemeiner Wert nur bei einer Immobiliengesellschaft, wenn nicht alle Gesellschafter nahestehen; sonst Grundstückswert.
    `none`: offen, ob eine Immobiliengesellschaft vorliegt. -/
def grundlage (e : Erwerb) : Option Grundlage :=
  if e.alleGesellschafterNahestehend then some .grundstueckswert
  else match e.immobiliengesellschaft with
    | .ja => some .gemeinerWert
    | .nein => some .grundstueckswert
    | .offen => none

/-- § 4 Abs 3, 4: Die Bemessungsgrundlage in Cent. -/
def bemessung (e : Erwerb) : Option Nat :=
  (grundlage e).map fun
    | .gemeinerWert => e.gemeinerWert
    | .grundstueckswert => e.grundstueckswert

/-- § 7 Abs 1 Z 2 lit c, Fassung ab 1. Juli 2025: Die Steuer in Cent: 3,5 % vom gemeinen Wert bei der Immobiliengesellschaft, sonst 0,5 % vom
    Grundstückswert, einmal gerundet. `steuerschuld`: Tag ihrer Entstehung; `none`: davor, oder offen. -/
def steuer (e : Erwerb) (steuerschuld : Datum) : Option Nat :=
  if Datum.lt steuerschuld (GrEStG.Uebergang.stichtag .budgetbegleitgesetz2025) then none
  else (grundlage e).map fun
    | .gemeinerWert => GrEStG.Steuer.regelSteuer e.gemeinerWert
    | .grundstueckswert => GrEStG.Steuer.runden (e.grundstueckswert * 5)

/-- Befund (§ 7 Abs 1 Z 2 lit c): Immobiliengesellschaft ohne nahestehende Gesellschafter: 3,5 % vom gemeinen Wert (ausgewiesen als Normaltarif `regelSteuer`). Beispiel: 1 000 000 Euro gemeiner Wert: 35 000 Euro; derselbe
    Erwerb ohne Immobiliengesellschaft bei 400 000 Euro Grundstückswert: 2 000 Euro. -/
theorem immobiliengesellschaft_dreieinhalb :
    steuer ⟨40000000, 100000000, .ja, false⟩ ⟨2026, 3, 1⟩ = some 3500000 ∧
    steuer ⟨40000000, 100000000, .nein, false⟩ ⟨2025, 7, 1⟩ = some 200000 ∧
    steuer ⟨40000000, 100000000, .nein, false⟩ ⟨2025, 6, 30⟩ = none ∧
    steuer ⟨40000000, 100000000, .offen, false⟩ ⟨2026, 3, 1⟩ = none ∧
    bemessung ⟨40000000, 100000000, .offen, false⟩ = none := by
  decide

/-- Befund (§ 7 Abs 1 Z 2 lit c, § 4 Abs 4 Satz 2): Mit nahestehenden Gesellschaftern bleibt es bei 0,5 % vom Grundstückswert, auch bei einer Immobiliengesellschaft. -/
theorem nahestehende_gesellschafter_halbes_prozent (e : Erwerb) (h : e.alleGesellschafterNahestehend = true) (d : Datum)
    (hd : Datum.lt d (GrEStG.Uebergang.stichtag .budgetbegleitgesetz2025) = false) :
    steuer e d = some (GrEStG.Steuer.runden (e.grundstueckswert * 5)) := by
  simp [steuer, grundlage, h, hd]

/-- Befund: Die Verweisung des § 6 Abs 5 und § 22 Abs 5 UmgrStG führt beim Satz von 3,5 % zum Normaltarif des GrEStG: bei der Immobiliengesellschaft ist die Steuer `regelSteuer` des gemeinen Wertes. -/
theorem umgruendung_regelsatz_verweis (e : Erwerb) (h1 : e.immobiliengesellschaft = .ja) (h2 : e.alleGesellschafterNahestehend = false)
    (d : Datum) (hd : Datum.lt d (GrEStG.Uebergang.stichtag .budgetbegleitgesetz2025) = false) :
    steuer e d = some (GrEStG.Steuer.regelSteuer e.gemeinerWert) := by
  simp [steuer, grundlage, h1, h2, hd]

/-- Befund: Ist der gemeine Wert nicht kleiner als der Grundstückswert, ist die Immobiliengesellschaft nie billiger als der Erwerb ohne sie. -/
theorem immobiliengesellschaft_nie_billiger (g w : Nat) (n : Bool) (h : g ≤ w) (d : Datum) (x y : Nat)
    (hx : steuer ⟨g, w, .nein, n⟩ d = some x) (hy : steuer ⟨g, w, .ja, false⟩ d = some y) : x ≤ y := by
  unfold steuer at hx hy
  split at hx
  · simp at hx
  rename_i hd
  rw [ite_eq_right hd] at hy
  cases n <;> simp [grundlage, GrEStG.Steuer.regelSteuer, GrEStG.Steuer.runden, EStG.Abzugsteuer.rundeKaufm] at hx hy <;> omega

/-- Querverbindung: Die Steuer dieses Moduls ist die des Moduls `GrEStG.Anteile` (Vorgänge nach § 1 Abs 3), wenn die Immobiliengesellschaft dort nach den Kriterien des Gesetzes bestimmt wird: derselbe Satz, dieselbe Bemessungsgrundlage. -/
theorem gleich_wie_anteile (gs gw : Nat) (g : GrEStG.Anteile.Gesellschaft) (n : Bool) (d : Datum) :
    steuer ⟨gs, gw, GrEStG.Anteile.immobiliengesellschaft g, n⟩ d = GrEStG.Anteile.steuer ⟨gs, gw, g, n⟩ d := by
  unfold steuer grundlage GrEStG.Steuer.regelSteuer GrEStG.Anteile.steuer GrEStG.Anteile.bemessung GrEStG.Anteile.satzPromille
    GrEStG.Anteile.vomGemeinenWert
  cases GrEStG.Anteile.immobiliengesellschaft g <;> cases n <;> simp

/-- Beispiel: Alle Fälle auf einem Erwerb mit 400 000 Euro Grundstückswert und 1 000 000 Euro gemeinem Wert: Ohne Immobiliengesellschaft 2 000 Euro, mit nahestehenden Gesellschaftern 2 000 Euro, mit Immobiliengesellschaft 35 000 Euro. -/
theorem beispiel_grunderwerbsteuer :
    steuer ⟨40000000, 100000000, .nein, false⟩ ⟨2026, 3, 1⟩ = some 200000 ∧
    steuer ⟨40000000, 100000000, .ja, true⟩ ⟨2026, 3, 1⟩ = some 200000 ∧
    steuer ⟨40000000, 100000000, .ja, false⟩ ⟨2026, 3, 1⟩ = some 3500000 ∧
    bemessung ⟨40000000, 100000000, .ja, false⟩ = some 100000000 ∧
    bemessung ⟨40000000, 100000000, .ja, true⟩ = some 40000000 := by
  decide

end AustrianLawLean.UmgrStG.Grunderwerbsteuer
