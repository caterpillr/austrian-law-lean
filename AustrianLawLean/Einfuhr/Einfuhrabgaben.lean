import AustrianLawLean.Einfuhr.Befreiungen

/-!
# Einfuhrabgaben im Zusammenspiel: Zoll, Einfuhrumsatzsteuer, Vorsteuerabzug (§ 5 Abs 4 Z 2, § 12 Abs 1 Z 2 UStG 1994; § 2 Abs 4, § 108 Abs 2 ZollR-DG)

Dieses Modul setzt die drei Teile der Einfuhr zusammen: den Zoll (`Einfuhr.Zoll`), die Einfuhrumsatzsteuer (`Einfuhr.Einfuhrumsatzsteuer`) und deren Befreiungen (`Einfuhr.Befreiungen`). Es hat keinen eigenen
Gesetzestext; die Fassungen, Zitate und Rechtsprechung stehen in den drei Modulen. Der Kern: **Der Zoll gehört zur Bemessungsgrundlage der Einfuhrumsatzsteuer** (§ 5 Abs 4 Z 2 UStG, „die im Zeitpunkt der
Entstehung der Steuerschuld auf den Gegenstand entfallenden Beträge an Zoll“); wer ab 1. Juli 2026 3 Euro Pauschalzoll je Ware zahlt, zahlt daher zusätzlich 60 Cent Einfuhrumsatzsteuer je Ware zum Normalsatz.

## Rechtsprechung

Keine eigene; siehe `Einfuhr.Einfuhrumsatzsteuer` (VwGH Ro 2022/15/0002, Ra 2022/16/0010).

## Befunde

* **Die Pauschale verteuert die Sendung um mehr als 3 Euro je Ware (`pauschale_verteuert_mindestens`):** Gegenüber der Rechtslage bis 30. Juni 2026 (Zollfreiheit bis 150 Euro) steigt die Gesamtbelastung aus Zoll und
  Einfuhrumsatzsteuer um mindestens die 3 Euro je Ware, wenn die Einfuhr nicht von der Einfuhrumsatzsteuer befreit ist; zum Normalsatz sind es bei einer Ware genau 3,60 Euro (`pauschale_normalsatz_360`), weil die Einfuhrumsatzsteuer auf den Zoll erhoben wird.
  Bei steuerfreier Einfuhr (Sonderregelung nach § 25b UStG, `Einfuhr.Befreiungen.sonderregelungBefreit`) steigt nur der Zoll (`befreit_aber_zoll`).
* **Für Unternehmer ist nur der Zoll eine Kostenbelastung (`netto_belastung_unternehmer`):** Wer voll unternehmerisch einführt, die Einfuhrumsatzsteuer entrichtet und kein Pkw-Fall vorliegt, zieht die
  Einfuhrumsatzsteuer als Vorsteuer ab und trägt netto nur den Zoll.
* **Befreite Einfuhr, keine Einfuhrumsatzsteuer, aber trotzdem Zoll (`befreit_aber_zoll`):** Die Steuerbefreiung nach § 6 Abs 4 bis 6 UStG betrifft nur die Einfuhrumsatzsteuer; der Zoll richtet sich nach dem Zollrecht.
* **Die Ordnung der Abgaben:** Der Zoll ist eine ausschließliche Bundesabgabe, die Einfuhrumsatzsteuer eine gemeinschaftliche Bundesabgabe (FAG 2024 § 10 Abs 1; `eustTyp`, `eustTyp_in_gruppe`), beide stehen in verschiedenen
  Gruppen der Seite.

**Annahmen:** (1) Der Zollwert ist für den Zoll und für die Einfuhrumsatzsteuer derselbe (§ 5 Abs 1 UStG: „nach dem Zollwert des eingeführten Gegenstandes“); der Rechnungspreis (§ 2 Abs 4 ZollR-DG) dient nur der Wertgrenze
der Befreiung bzw. Pauschale. (2) Nebenkosten, Auslandsabgaben und Verbrauchsteuern sind Eingaben (nur Zollwert und Zoll werden hier abgeleitet). (3) Der Zoll ist in dem Monat zu berechnen, in dem die Zollschuld entsteht
(`Einfuhr.Zoll.rechtslageAm`).

## Nicht modelliert

Siehe die drei Module; zusätzlich die Mehrfachbesteuerung bei Verbrauchsteuern (Tabaksteuer, Alkoholsteuer, Mineralölsteuer auf Einfuhren) und die Erstattung von Einfuhrabgaben.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Einfuhr.Einfuhrabgaben

open AustrianLawLean.Einfuhr.Zoll (Sendung Rechtslage zoll rundeProm)
open AustrianLawLean.Einfuhr.Einfuhrumsatzsteuer (Gegenstand einfuhrumsatzsteuer vorsteuerAbzug Abzug bemessung)
open AustrianLawLean.Einfuhr.Befreiungen (eustMitBefreiung)
open AustrianLawLean.UStG.Steuersatz (Satz)
open AustrianLawLean.Grundlagen.Abgabenarten (Typ Gruppe)

/-- Die Beträge der Bemessung der Einfuhrumsatzsteuer, die nicht aus der Sendung folgen (Annahme 2): Auslandsabgaben, Verbrauchsteuern, Nebenkosten (Cent) und der Steuersatz. -/
structure Zuschlaege where
  abgabenAusland : Nat
  verbrauchsteuern : Nat
  nebenkosten : Nat
  satz : Satz
  deriving DecidableEq, Repr

/-- Der Gegenstand der Einfuhrumsatzsteuer zur Sendung: Zollwert und Zoll aus der Sendung (Zoll nach der Rechtslage `r`), der Rest aus den Zuschlägen. -/
def gegenstand (r : Rechtslage) (s : Sendung) (z : Zuschlaege) : Gegenstand :=
  { zollwert := s.zollwert, abgabenAusland := z.abgabenAusland, zoll := zoll r s, verbrauchsteuern := z.verbrauchsteuern,
    nebenkosten := z.nebenkosten, satz := z.satz }

/-- Die Einfuhrumsatzsteuer der Sendung (Cent), bei Befreiung 0. -/
def eust (r : Rechtslage) (s : Sendung) (z : Zuschlaege) (befreit : Bool) : Nat := eustMitBefreiung befreit (gegenstand r s z)

/-- Die Gesamtbelastung aus Zoll und Einfuhrumsatzsteuer (Cent). -/
def gesamt (r : Rechtslage) (s : Sendung) (z : Zuschlaege) (befreit : Bool) : Nat := zoll r s + eust r s z befreit

/-- Die Pauschale (3 Euro je Ware) verteuert eine Sendung bis 150 Euro um mindestens die 3 Euro je Ware, wenn die Einfuhrumsatzsteuer nicht befreit ist: Auf den Zoll kommt Einfuhrumsatzsteuer hinzu. -/
theorem pauschale_verteuert_mindestens (s : Sendung) (z : Zuschlaege) (hg : Zoll.pauschaleAnwendbar s = true) :
    gesamt .befreiungBis150 s z false + Zoll.pauschaleJeWare * s.anzahlWaren ≤ gesamt .pauschale s z false := by
  have hu : Zoll.unterGrenze s = true := by
    simp only [Zoll.pauschaleAnwendbar, Bool.and_eq_true] at hg
    exact hg.1
  have h0 : zoll .befreiungBis150 s = 0 := Zoll.befreiung_unter_grenze s hu
  have h1 : zoll .pauschale s = Zoll.pauschaleJeWare * s.anzahlWaren := by simp [zoll, hg]
  have hm : einfuhrumsatzsteuer (gegenstand .befreiungBis150 s z) ≤ einfuhrumsatzsteuer (gegenstand .pauschale s z) := by
    have := Einfuhrumsatzsteuer.einfuhrumsatzsteuer_monoton_zoll (gegenstand .befreiungBis150 s z) (a := zoll .befreiungBis150 s) (b := zoll .pauschale s)
      (by omega)
    simpa [gegenstand] using this
  simp only [gesamt, eust, eustMitBefreiung, Bool.false_eq_true, ↓reduceIte]
  omega

/-- Die Pauschale von 3 Euro (300 Cent) für eine Ware erhöht die Einfuhrumsatzsteuer zum Normalsatz um genau 60 Cent: 3,60 Euro Zusatzbelastung insgesamt gegenüber der Zollfreiheit bis 30. Juni 2026. -/
theorem pauschale_normalsatz_360 (s : Sendung) (z : Zuschlaege) (hz : z.satz = .normal) (hg : Zoll.pauschaleAnwendbar s = true) (h1 : s.anzahlWaren = 1) :
    gesamt .pauschale s z false = gesamt .befreiungBis150 s z false + 360 := by
  have hu : Zoll.unterGrenze s = true := by
    simp only [Zoll.pauschaleAnwendbar, Bool.and_eq_true] at hg
    exact hg.1
  have h0 : zoll .befreiungBis150 s = 0 := Zoll.befreiung_unter_grenze s hu
  have h2 : zoll .pauschale s = 300 := by simp [zoll, hg, Zoll.pauschaleJeWare, h1]
  simp only [gesamt, eust, eustMitBefreiung, Bool.false_eq_true, ↓reduceIte, gegenstand, einfuhrumsatzsteuer, bemessung, rundeProm, hz, Satz.promille, h0, h2]
  omega

/-- Nur der Zoll ist für den voll unternehmerisch Einführenden eine Last: Zoll plus Einfuhrumsatzsteuer abzüglich des Vorsteuerabzugs ist der Zoll. (Voraussetzung: Die Einfuhrumsatzsteuer ist entrichtet, keine Pkw,
    kein Ausschluss.) -/
theorem netto_belastung_unternehmer (r : Rechtslage) (s : Sendung) (z : Zuschlaege) :
    vorsteuerAbzug (eust r s z false) false true false 100 false .keines = .abziehbar (eust r s z false) ∧
    gesamt r s z false - eust r s z false = zoll r s := by
  refine ⟨Einfuhrumsatzsteuer.abzug_voll_neutral _, ?_⟩
  simp only [gesamt]
  omega

/-- Die Befreiung der Einfuhrumsatzsteuer lässt den Zoll unberührt: Befreit oder nicht, der Zoll ist derselbe, die Einfuhrumsatzsteuer ist bei Befreiung 0. -/
theorem befreit_aber_zoll (r : Rechtslage) (s : Sendung) (z : Zuschlaege) :
    gesamt r s z true = zoll r s ∧ gesamt r s z true ≤ gesamt r s z false := by
  simp only [gesamt, eust, eustMitBefreiung, Bool.false_eq_true, ↓reduceIte]
  omega

/-- Ein T-Shirt (5 Euro Zollwert, eine Ware, Postsendung) aus einem Drittland im Dezember 2026 mit Normalsatz und 1 Euro Beförderungskosten bis zum ersten Bestimmungsort: Zoll 3 Euro (Pauschale),
    Bemessungsgrundlage 5 + 3 + 1 = 9 Euro, Einfuhrumsatzsteuer 1,80 Euro; im Juni 2026 wäre der Zoll 0 und die Einfuhrumsatzsteuer 1,20 Euro. (Fiktive Zahlen.) -/
example :
    let s : Sendung := Zoll.tshirt
    let z : Zuschlaege := ⟨0, 0, 100, .normal⟩
    zoll .pauschale s = 300 ∧ eust .pauschale s z false = 180 ∧ gesamt .pauschale s z false = 480 ∧
    zoll .befreiungBis150 s = 0 ∧ eust .befreiungBis150 s z false = 120 ∧ gesamt .befreiungBis150 s z false = 120 := by decide

/-- Der Typ der Einfuhrumsatzsteuer in der Ordnung der Abgaben: Steuer, vom Bund erhoben, gemeinschaftliche Bundesabgabe (FAG 2024 § 10 Abs 1). -/
def eustTyp : Typ := ⟨.steuer, .bund, .gemeinschaftlichBund⟩

/-- Die Einfuhrumsatzsteuer passt in die Gruppe der Steuern vom Umsatz, Verkehr und Vermögen und nicht in die der Zölle; der Zoll passt in die Gruppe der Zölle und nicht in die der Umsatzsteuern
    (`Grundlagen.Abgabenarten.Gruppe.erlaubt` ist eine Obergrenze: die Gruppe der Einkommensteuern lässt die Typenmerkmale der Einfuhrumsatzsteuer ebenfalls zu, ohne dass sie dort steht). -/
theorem eustTyp_in_gruppe : Gruppe.umsatzVerkehrVermoegen.erlaubt eustTyp = true ∧ Gruppe.zoelle.erlaubt eustTyp = false ∧
    Gruppe.zoelle.erlaubt Zoll.zollTyp = true ∧ Gruppe.umsatzVerkehrVermoegen.erlaubt Zoll.zollTyp = false := by decide

end AustrianLawLean.Einfuhr.Einfuhrabgaben
