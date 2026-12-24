import AustrianLawLean.HGG.Familienunterhalt
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Heeresgebühren: Einkommensbemessung Selbständiger und gemischter Einkommen, Kürzung und Vorrang beim Familienunterhalt (§§ 26, 27, 28, 30, 38 HGG 2001)

Fassung: RIS, Gesamtfassung zum 24. Dezember 2026, CC BY 4.0. Heeresgebührengesetz 2001 (HGG 2001), BGBl. I Nr. 31/2001,
Gesetzesnummer `20001214`: § 26 (`NOR40262482`), § 27 (`NOR40017195`), § 28 (`NOR40113023`), § 30 (`NOR40155503`), § 38
(`NOR40218292`), § 61 (`NOR40262487`).

## Geltungsbeginn

§ 27 gilt seit 2001, § 28 seit 1. 1. 2010 (§ 60 Abs 2k), § 30 Abs 5 seit 1. 1. 2014 (Abs 2p), § 38 Abs 4 und 5 seit
1. 12. 2019 (Abs 2t), § 26 Abs 1 in der geltenden Formulierung seit 1. 9. 2024 (Abs 2x). Nur `basis` führt einen Stichtag (für die
Entschädigung ab 1. 12. 2019); die übrigen Funktionen führen keinen und gelten für Einberufungen ab dem 1. 9. 2024.

Zitate:
* **§ 27 Abs 3 (Satz 2):** „Liegt eine solche Erklärung nicht vor, so ist zunächst die Mindestbemessungsgrundlage
  heranzuziehen.“
* **§ 38 Abs 3 (Satz 2):** „Liegt eine solche Erklärung nicht vor, so ist über den Antrag erst nach Vorlage der
  Steuererklärung zu entscheiden.“
* **§ 28 Abs 2 (Satz 2):** „In diesen Fällen ist zunächst für die Ermittlung der Bemessungsgrundlage nur das Einkommen aus
  der nicht selbständigen Erwerbstätigkeit heranzuziehen.“
* **§ 30 Abs 4 (Satz 2):** „Die Ansprüche nach den Abs. 1 bis 3 sind, sofern sie insgesamt 80 vH der Bemessungsgrundlage
  überschreiten würden, verhältnismäßig zu kürzen.“

Lesarten:
1. §§ 27 und 38 nehmen die erste vorhandene Unterlage der Reihenfolge Bescheid des Vorjahres, Erklärung des Vorjahres,
   Bescheid des Vorvorjahres, Erklärung des Vorvorjahres; bei erstmaliger Veranlagung nur die Unterlagen des Jahres selbst.
2. § 30 Abs 4: Die Kürzung ist je Anspruch verhältnismäßig und wird abgerundet, damit die Summe „in keinem Fall“ 80 vH
   übersteigt (abweichend von der kaufmännischen Rundung des § 54 Abs 3).
3. § 30 Abs 5 Satz 2: Der zweite Anspruchsberechtigte bekommt, was sein Anspruch über den des ersten hinausgeht.

## Rechtsprechung

Abgefragt auf der RIS-Webseite (24. 12. 2026): VwGH, Norm HGG 2001 § 26 (4 Treffer, eine Geschäftszahl), § 27 und § 28
(0 Treffer); § 30 (0 Treffer, 11. 12. 2026).

* **VwGH 21. 3. 2006, 2004/11/0085** (ECLI:AT:VWGH:2006:2004110085.X01): »Der für die Ermittlung der Bemessungsgrundlage gemäß
  § 26 Abs. 1 HGG 2001 heranzuziehende Stichtag ist der Zeitpunkt der Zustellung des Einberufungsbefehls.« Die weiteren
  Rechtssätze (wiederkehrende Bezüge wie 13. und 14. Monatsentgelt) sind nicht modelliert.

## Befunde

* Bei erstmaliger Veranlagung ohne Unterlage für das maßgebliche Jahr gehen §§ 27 und 38 verschiedene Wege:
  Familienunterhalt zunächst nach der Mindestbemessungsgrundlage, Entschädigung erst nach der Steuererklärung (`ohne_erklaerung_unterschied`).
* Bei gemischtem Einkommen ohne Unterlage für die selbständige Seite in den Fällen des § 27 Abs 3 und 4 zählt vorläufig nur das Einkommen aus nicht
  selbständiger Arbeit, nicht die Mindestbemessungsgrundlage allein (`gemischt_vorlaeufig`).
* Der zweite Antragsteller bekommt nie mehr als seinen eigenen Anspruch (`zweiter_hoechstens_eigener`).

## Nicht modelliert

* Die Berechnung der Einkommensteuer, die den Gesamtbetrag der Einkünfte vermindert (§ 27 Abs 5 Satz 2): Eingabe.
* Wann ein Bescheid rechtskräftig oder eine Erklärung abgegeben ist, und die Gewährung nach Antrag auf Neubemessung
  (§ 27 Abs 3 und 4 letzter Satz).
* § 29 (Mindest- und Höchstbemessungsgrundlage) und § 30 Abs 1 bis 3 stehen in `HGG.Familienunterhalt`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26 bis 28, 30 Abs 4 und 5, 38, 61 Abs 10 HGG 2001 | `ohne_erklaerung_unterschied`, `kuerzen_nie_ueber_grenze`, `zweiter_hoechstens_eigener`

namespace AustrianLawLean.HGG.Einkommen

open GehG.Bezuege (rundeKaufm)
open HGG.Familienunterhalt (grundbetrag)
open Grundlagen Grundlagen.Datum
open Grundlagen.Wertung (Wertung)

/-! ## § 26 Abs 2, 4 und 6: nicht selbständig Erwerbstätige -/

/-- Ein Monat vor der Einberufung: Einkommen und ob der volle Arbeitslohn bezogen wurde. -/
structure Monat where
  netto : Nat
  vollerLohn : Bool
  deriving DecidableEq, Repr

/-- § 26 Abs 2 (und § 37 Abs 2): die drei Monate für den Grundbetrag. `monate` steht vom letzten Monat vor der Einberufung
    rückwärts. Ohne Antrag zählen die ersten drei; auf Antrag die ersten drei mit vollem Lohn, `none` wenn nicht drei
    vorhanden sind.
    @key 20001214/p26/abs2
    @nicht-modelliert 20001214/p26/abs1: Grundbetrag und Zuschläge stehen in `HGG.Familienunterhalt`.
    Annahme: § 26 Abs 2 lässt nur die Zeiten ohne vollen Lohn außer Betracht und ersetzt sie im fehlenden Ausmaß; das Modell
    rechnet in ganzen Monaten und verwirft einen Monat mit einer solchen Zeit ganz.
    @nicht-modelliert 20001214/p26/abs3: welche Bezüge und Abzüge zum Nettoeinkommen gehören, entscheidet der Aufrufer; die Monatsbeträge sind Eingaben.
    @nicht-modelliert 20001214/p26/abs5: die Zuschläge für sonstige Bezüge stehen in `HGG.Familienunterhalt`. -/
def dreiMonate (antrag : Bool) (monate : List Monat) : Option (List Nat) :=
  let auswahl := if antrag then monate.filter Monat.vollerLohn else monate
  if auswahl.length < 3 then none else some ((auswahl.take 3).map Monat.netto)

/-- § 26 Abs 2: Ein Monat ohne vollen Lohn wird durch den unmittelbar vorher liegenden mit vollem Lohn ersetzt. -/
theorem ersatzmonat :
    dreiMonate true [⟨200000, true⟩, ⟨50000, false⟩, ⟨210000, true⟩, ⟨190000, true⟩] = some [200000, 210000, 190000] ∧
    dreiMonate false [⟨200000, true⟩, ⟨50000, false⟩, ⟨210000, true⟩, ⟨190000, true⟩] = some [200000, 50000, 210000] ∧
    dreiMonate true [⟨200000, true⟩, ⟨50000, false⟩, ⟨210000, true⟩] = none := by decide

/-- § 26 Abs 4: Familienbetrieb ohne Dienstnehmereigenschaft: Vergleichsbezüge aus einem Kollektivvertrag, ohne einen solchen
    die Mindestbemessungsgrundlage `mindest`.
    @key 20001214/p26/abs4 -/
def familienbetrieb (kvBezug : Option Nat) (mindest : Nat) : Nat := kvBezug.getD mindest

/-- § 26 Abs 6: Für veranlagte Unselbständige ohne eigenes Verschulden ohne Arbeitgeberbestätigung gelten die Regeln der
    Selbständigen.
    @key 20001214/p26/abs6 -/
def selbstaendigenRegeln (veranlagt bestaetigungFehlt : Bool) (verschuldet : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (veranlagt && bestaetigungFehlt)) verschuldet.nicht

/-- § 26 Abs 6: Ohne Verschulden gelten die Regeln der Selbständigen, mit Verschulden nicht, ungeklärt bleibt es offen. -/
theorem selbstaendigenRegeln_beispiele :
    selbstaendigenRegeln true true .nein = .ja ∧ selbstaendigenRegeln true true .ja = .nein ∧
    selbstaendigenRegeln true true .offen = .offen ∧ selbstaendigenRegeln false true .nein = .nein := by decide

/-! ## §§ 27 und 38: die Unterlage für selbständig Erwerbstätige -/

/-- Die vorhandenen Unterlagen: Nettoeinkommen (Cent) laut Bescheid oder Erklärung. -/
structure Unterlagen where
  bescheidVorjahr : Option Nat
  erklaerungVorjahr : Option Nat
  bescheidVorvorjahr : Option Nat
  erklaerungVorvorjahr : Option Nat
  deriving DecidableEq, Repr

/-- § 27 Abs 1 und § 38 Abs 1: die erste vorhandene Unterlage (Lesart 1).
    @key 20001214/p27/abs1
    @key 20001214/p38/abs1 -/
def massgeblich (u : Unterlagen) : Option Nat :=
  u.bescheidVorjahr.or (u.erklaerungVorjahr.or (u.bescheidVorvorjahr.or u.erklaerungVorvorjahr))

/-- Ergebnis der Bemessung: ein Jahreseinkommen, vorläufig die Mindestbemessungsgrundlage, oder Entscheidung erst nach der
    Erklärung. -/
inductive Basis where
  | jahreseinkommen (cent : Nat)
  | mindestbemessung
  | wartenAufErklaerung
  | keineUnterlage
  | fruehereFassung
  deriving DecidableEq, Repr

/-- Welches Recht fragt: Familienunterhalt (§ 27) oder Entschädigung (§ 38). -/
inductive Verfahren where
  | familienunterhalt
  | entschaedigung
  deriving DecidableEq, Repr

/-- Ob die erste Veranlagung im Vorjahr (Abs 3) oder erst im Jahr des Wehrdienstes (Abs 4) liegt. -/
inductive Veranlagung where
  | fruehere
  | erstmalsVorjahr
  | erstmalsLaufendesJahr
  deriving DecidableEq, Repr

/-- §§ 27 Abs 1, 3, 4 und 38 Abs 1, 3, 4. Bei `erstmalsLaufendesJahr` sind die Felder `…Vorjahr` die Unterlagen des laufenden
    Jahres. Ohne jede Unterlage gilt beim Familienunterhalt die Mindestbemessungsgrundlage (§ 29 Abs 2). Vor dem 1. 12. 2019 ist
    für die Entschädigung die frühere Fassung maßgeblich. `vorWirksamkeitAufgenommen`: beim Familienunterhalt wurde die Tätigkeit vor der Wirksamkeit der Einberufung aufgenommen
    (§ 27 Abs 4, § 23 Abs 3), bei der Entschädigung vor dem Antritt des Wehrdienstes (§ 38 Abs 4).
    @key 20001214/p27/abs3
    @key 20001214/p27/abs4
    @key 20001214/p38/abs3
    @key 20001214/p38/abs4 -/
def basis (stichtag : Datum) (v : Verfahren) (a : Veranlagung) (vorWirksamkeitAufgenommen : Bool) (u : Unterlagen) : Basis :=
  let ohne : Basis := if v = .familienunterhalt then .mindestbemessung else .keineUnterlage
  if v = .entschaedigung && lt stichtag ⟨2019, 12, 1⟩ then .fruehereFassung
  else match a with
  | .fruehere =>
    match massgeblich u with
    | some e => .jahreseinkommen e
    | none => ohne
  | _ =>
    if a = .erstmalsLaufendesJahr && !vorWirksamkeitAufgenommen then ohne
    else
      match v, a, u.bescheidVorjahr.or u.erklaerungVorjahr with
      | .entschaedigung, .erstmalsLaufendesJahr, _ =>
        match u.erklaerungVorjahr with
        | some e => .jahreseinkommen e
        | none => .wartenAufErklaerung
      | _, _, some e => .jahreseinkommen e
      | .familienunterhalt, _, none => .mindestbemessung
      | .entschaedigung, _, none => .wartenAufErklaerung

/-- Ohne Unterlage für das maßgebliche Jahr: Familienunterhalt vorläufig nach der Mindestbemessungsgrundlage, Entschädigung
    erst nach der Erklärung.
    @key 20001214/p27/abs3
    @key 20001214/p38/abs3 -/
theorem ohne_erklaerung_unterschied :
    basis ⟨2026, 9, 1⟩ .familienunterhalt .erstmalsVorjahr true ⟨none, none, some 900000, none⟩ = .mindestbemessung ∧
    basis ⟨2026, 9, 1⟩ .entschaedigung .erstmalsVorjahr true ⟨none, none, some 900000, none⟩ = .wartenAufErklaerung ∧
    basis ⟨2026, 9, 1⟩ .familienunterhalt .fruehere true ⟨none, none, some 900000, none⟩ = .jahreseinkommen 900000 ∧
    basis ⟨2026, 9, 1⟩ .entschaedigung .erstmalsLaufendesJahr true ⟨some 500000, none, none, none⟩ = .wartenAufErklaerung ∧
    basis ⟨2026, 9, 1⟩ .familienunterhalt .erstmalsLaufendesJahr true ⟨some 500000, none, none, none⟩ = .jahreseinkommen 500000 ∧
    basis ⟨2026, 9, 1⟩ .familienunterhalt .erstmalsLaufendesJahr false ⟨some 500000, none, none, none⟩ = .mindestbemessung ∧
    basis ⟨2026, 9, 1⟩ .entschaedigung .fruehere true ⟨none, none, none, none⟩ = .keineUnterlage ∧
    basis ⟨2019, 11, 30⟩ .entschaedigung .fruehere true ⟨some 1, none, none, none⟩ = .fruehereFassung := by decide

/-- § 27 Abs 2 und § 38 Abs 2: Hat die erstmalig veranlagte Tätigkeit nur `monate` Monate des Jahres gedauert, wird auf
    das ganze Jahr umgerechnet.
    @key 20001214/p27/abs2
    @key 20001214/p38/abs2 -/
def aufJahr (einkommen monate : Nat) : Nat := if monate = 0 then 0 else rundeKaufm (einkommen * 12) monate

/-- § 27 Abs 1: die Bemessungsgrundlage ist ein Zwölftel.
    @key 20001214/p27/abs1 -/
def monatsgrundlage (jahr : Nat) : Nat := rundeKaufm jahr 12

/-- § 27 Abs 5 und § 38 Abs 5 mit § 61 Abs 10: das Einkommen aus den drei Einkunftsarten, um den Investitionsfreibetrag
    vermehrt, soweit er geltend gemacht werden kann. Nur beim Familienunterhalt (§ 27 Abs 5 Satz 2) wird die darauf
    entfallende Einkommensteuer abgezogen; § 38 Abs 5 kennt keinen Abzug.
    @key 20001214/p27/abs5
    @key 20001214/p38/abs5
    @key 20001214/p61/abs10 -/
def nettoeinkommen (v : Verfahren) (landForst selbstArbeit gewerbe steuer freibetrag : Nat) (freibetragMoeglich : Bool) :
    Nat :=
  landForst + selbstArbeit + gewerbe - (if v = .familienunterhalt then steuer else 0) +
    (if freibetragMoeglich then freibetrag else 0)

/-- § 38 Abs 5 letzter Satz: Zeiten einer Wehrdienstleistung im maßgeblichen Jahr zählen nicht; das Jahreseinkommen wird auf
    die übrigen Tage bezogen und daraus der Monatsdurchschnitt gebildet.
    @key 20001214/p38/abs5 -/
def monatsdurchschnitt (jahresEinkommen jahrTage wehrdienstTage : Nat) : Nat :=
  if jahrTage ≤ wehrdienstTage then 0 else rundeKaufm (jahresEinkommen * jahrTage) ((jahrTage - wehrdienstTage) * 12)

theorem monatsdurchschnitt_beispiel :
    monatsdurchschnitt 1200000 365 0 = 100000 ∧ monatsdurchschnitt 1200000 365 73 = 125000 := by decide

theorem selbstaendige_beispiel :
    aufJahr 900000 9 = 1200000 ∧ monatsgrundlage (aufJahr 900000 9) = 100000 ∧
    nettoeinkommen .familienunterhalt 0 3000000 1000000 800000 50000 true = 3250000 ∧
    nettoeinkommen .entschaedigung 0 3000000 1000000 800000 50000 true = 4050000 := by decide

/-! ## § 28: beide Einkommensarten -/

/-- § 28 Abs 1 und 2: die Summe der getrennt ermittelten Grundlagen; ohne Unterlage für die selbständige Seite
    (`selbstaendig = none`) vorläufig nur die nicht selbständige.
    @key 20001214/p28/abs1
    @key 20001214/p28/abs2 -/
def gemischt (unselbstaendig : Nat) (selbstaendig : Option Nat) : Nat := unselbstaendig + selbstaendig.getD 0

theorem gemischt_vorlaeufig : gemischt 200000 none = 200000 ∧ gemischt 200000 (some 100000) = 300000 := by decide

/-! ## § 30 Abs 4 und 5 -/

/-- § 30 Abs 4: Kürzung der einzelnen Ansprüche, wenn ihre Summe 80 vH der Bemessungsgrundlage `bg` übersteigt (Lesart 2).
    @key 20001214/p30/abs4
    @nicht-modelliert 20001214/p30/abs1: die Hundertsätze je Person stehen in `HGG.Familienunterhalt`.
    @nicht-modelliert 20001214/p30/abs2: die Hundertsätze je Person stehen in `HGG.Familienunterhalt`.
    @nicht-modelliert 20001214/p30/abs3: die Hundertsätze je Person stehen in `HGG.Familienunterhalt`. -/
def kuerzen (bg : Nat) (ansprueche : List Nat) : List Nat :=
  let summe := ansprueche.sum
  let grenze := 8000 * bg / 10000
  if summe ≤ grenze then ansprueche else ansprueche.map fun x => x * grenze / summe

/-- Bis zur Grenze bleibt alles unverändert. -/
theorem kuerzen_unter_grenze (bg : Nat) (l : List Nat) (h : l.sum ≤ 8000 * bg / 10000) : kuerzen bg l = l := by
  unfold kuerzen
  simp only [h, ↓reduceIte]

example : kuerzen 200000 [50000, 60000] = [50000, 60000] :=
  kuerzen_unter_grenze 200000 _ (by decide)

/-- § 30 Abs 4: Die gekürzten Ansprüche übersteigen zusammen nie 80 vH der Bemessungsgrundlage.
    @key 20001214/p30/abs4 -/
theorem kuerzen_nie_ueber_grenze (bg : Nat) (l : List Nat) : (kuerzen bg l).sum ≤ 8000 * bg / 10000 := by
  have h : ∀ (g s : Nat) (m : List Nat), (m.map fun x => x * g / s).sum * s ≤ m.sum * g := by
    intro g s m
    induction m with
    | nil => simp
    | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons, Nat.add_mul]
      exact Nat.add_le_add (Nat.div_mul_le_self _ _) ih
  unfold kuerzen
  dsimp only
  split
  · assumption
  · rename_i hn
    have hs : 0 < l.sum := by omega
    refine Nat.le_of_mul_le_mul_right ?_ hs
    rw [Nat.mul_comm (8000 * bg / 10000)]
    exact h _ _ l

example : (kuerzen 200000 [90000, 110000]).sum ≤ 8000 * 200000 / 10000 :=
  kuerzen_nie_ueber_grenze 200000 _

/-- Ehegatte 50 vH und vier weitere Personen zu je 10 vH sind 90 vH; gekürzt auf 80 vH. -/
theorem hgg_kuerzung_hoechstens :
    (kuerzen 200000 [100000, 20000, 20000, 20000, 20000]) = [88888, 17777, 17777, 17777, 17777] ∧
    (kuerzen 200000 [100000, 20000, 20000, 20000, 20000]).sum = 159996 ∧
    kuerzen 200000 [100000, 20000, 20000, 20000] = [100000, 20000, 20000, 20000] := by decide

/-- § 30 Abs 5: Anspruch eines Anspruchsberechtigten, wenn mehrere für dieselbe Person beantragen. Der erste Antragsteller
    bekommt seinen Anspruch, der andere das, was über den des ersten hinausgeht (Lesart 3).
    @key 20001214/p30/abs5 -/
def anteilMehrere (erster : Bool) (eigener andererErster : Nat) : Nat :=
  if erster then eigener else eigener - andererErster

theorem zweiter_hoechstens_eigener (e a : Nat) : anteilMehrere false e a ≤ e := by
  unfold anteilMehrere; simp

example : anteilMehrere false 80000 120000 ≤ 80000 := zweiter_hoechstens_eigener 80000 120000

theorem mehrere_beispiel : anteilMehrere false 40000 30000 = 10000 ∧ anteilMehrere false 30000 40000 = 0 := by decide

end AustrianLawLean.HGG.Einkommen
