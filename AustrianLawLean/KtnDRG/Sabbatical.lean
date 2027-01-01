import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Dienstrechtsgesetz 1994: Sabbatical der Beamten (§§ 82, 147a)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Fassung: RIS, Gesetzesnummer 20000360, geltende Fassung am 1. Jänner 2027: § 82 (`LKT40018560`, seit 1. Jänner 2024),
§ 147a (`LKT40020610`, seit 1. Dezember 2025; die
Fassung `LKT40018547` vom 1. Jänner 2024 bis 30. November 2025 nahm die Kinderzulage in Abs 1 nicht aus). Bis 31. Dezember 2023 stand in § 82 ‚entfällt‘ (`LKT40013470`): Für Anträge vor dem 1. Jänner 2024
liefert das Modell `none`.

Eine Übergangsbestimmung (Anlage 11, `LKT40021134`; seit 1. Jänner 2026) ändert § 82 für Beamte, die nach § 15b ausscheiden und vor dem
31. März 1966 geboren sind.

## Quellen

Übergangsbestimmung: „§ 82 des Kärntner Dienstrechtsgesetzes 1994 ist auf Beamte, die durch schriftliche Erklärung nach § 15b aus dem Dienststand ausscheiden und vor dem 31. März 1966 geboren sind, mit der Maßgabe anzuwenden, dass die Rahmenzeit ein Jahr und die Dienstfreistellung sechs Monate betragen.“

§ 82 Abs 1: „Der Beamte kann auf Antrag für einen Zeitraum von mindestens sechs und höchstens zwölf Monaten gegen anteilige Bezugskürzung innerhalb einer Rahmenzeit von zwei bis fünf vollen Jahren vom Dienst freigestellt werden, wenn“
§ 82 Abs 2: „Der Antrag ist spätestens drei Monate vor Beginn der beantragten Rahmenzeit zu stellen.“
§ 82 Abs 3: „Die Freistellung darf im Falle einer zwei- oder dreijährigen Rahmenzeit erst nach Zurücklegung einer einjährigen und im Falle einer vier- oder fünfjährigen Rahmenzeit erst nach Zurücklegung einer zweijährigen Dienstleistungszeit angetreten werden.“
§ 147a Abs 1: „Für die Dauer der Rahmenzeit nach § 82 gebührt dem Beamten der Monatsbezug mit Ausnahme der Kinderzulage in dem Ausmaß, das … seiner besoldungsrechtlichen Stellung und … dem Anteil der Dienstleistungszeit an der gesamten Rahmenzeit … entspricht.“

## Lesarten

* **Drei Jahre Dienstverhältnis** (Abs 1 Z 2): der Text sagt nicht, ob am Tag des Antrags oder am Beginn der Rahmenzeit. Wo das
  einen Unterschied macht, ist die Antwort `offen`.
* **Rückwärtsfrist** (Abs 2): Rechtzeitig ist, wer spätestens am Tag drei Monate vor dem Beginn beantragt
  (`Grundlagen.DatumZurueck.monateZurueck`). Ist dieser Tag ein Wochenende oder Feiertag, ist die Antwort bis zum nächsten
  Werktag `offen`, weil der Text dazu nichts anordnet; ebenso im übrigen Zielmonat, wenn die Rahmenzeit am Monatsletzten
  beginnt. Danach `nein`.
* **COVID-19:** Die Fristenhemmung vom Frühjahr 2020 betrifft § 82 nicht, er gilt erst wieder seit 2024.
* **Dienstleistungszeit** vor der Freistellung (Abs 3) ist die Zeit ab dem Beginn der Rahmenzeit: Freistellungsbeginn frühestens
  ein bzw. zwei Jahre danach.
* **Anteil** (§ 147a Abs 1): Dienstleistungszeit = Rahmenzeit weniger Freistellung, in Monaten.

## Befunde

* Eine Freistellung von mehr als zwölf oder weniger als sechs Monaten erfüllt die Voraussetzungen nie (`dauer_ausserhalb_nie`).
* Bei einer Rahmenzeit von fünf Jahren und einem Jahr Freistellung gebühren 80 % des Monatsbezuges (Beispiel).

## Rechtsprechung

RIS-Suche am 1. Jänner 2027 (VwGH, Rechtssätze zu § 82 K-DRG 1994): kein Treffer.

## Nicht modelliert

@nicht-modelliert 20000360/p147a/abs2: Nebengebühren und Kinderzulage während Dienstleistungs- und Freistellungszeit; Beträge stehen nicht im Text.
@nicht-modelliert 20000360/p147a/abs3: Verteilung bei wechselnder Wochendienstzeit und Abrechnung bei vorzeitigem Ende.
@nicht-modelliert 20000360/p147a/abs4: Neuberechnung und Rückforderung bei vorzeitigem Ende; Verfahren.
@nicht-modelliert 20000360/p82/abs4: Dienst im gewöhnlichen Beschäftigungsausmaß; keine Rechtsfolge mit Zahl.
@nicht-modelliert 20000360/p82/abs5: Befugnis der Landesregierung auf Antrag, kein Anspruch.

* § 82 Abs 2 zweiter bis letzter Satz (Inhalt des Antrags, Vereinbarung): `vertretungGesichert` steht für die Prognose zur Vertretung.
* § 82 Abs 3 letzter Satz, Abs 4 (Dienst während der Rahmenzeit): keine Zahl.
* § 82 Abs 5 (Widerruf oder Beendigung auf Antrag): Befugnis der Landesregierung.
* § 147a Abs 2 bis 4 (Nebengebühren, Kinderzulage, Neuberechnung bei vorzeitigem Ende).
-/
-- Modultabelle: §§ 82, 147a K-DRG 1994: Sabbatical | `dauer_ausserhalb_nie`, `bezugsanteil_hoechstens`

namespace AustrianLawLean.KtnDRG.Sabbatical

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ein Antrag auf Sabbatical. -/
structure Antrag where
  antragstag : Datum
  rahmenbeginn : Datum
  /-- Beginn des ununterbrochenen Dienstverhältnisses zum Land Kärnten. -/
  dienstbeginn : Datum
  rahmenJahre : Nat
  freiBeginn : Datum
  freiMonate : Nat
  /-- Keine wichtigen dienstlichen Interessen stehen entgegen (Abs 1 Z 1). -/
  interessenFrei : Wertung
  /-- Eine Vertretung wird voraussichtlich wahrgenommen werden können (Abs 2). -/
  vertretungGesichert : Wertung
  geburt : Datum
  /-- Scheidet durch schriftliche Erklärung nach § 15b (Korridorpension) aus dem Dienststand aus. -/
  korridorpension : Bool

/-- Der Tag, ab dem § 82 in der heutigen Fassung wieder gilt (`LKT40018560`). -/
def geltungsbeginn : Datum := ⟨2024, 1, 1⟩

/-- § 82 Abs 2 erster Satz: ob der Antrag spätestens `monate` Monate (drei, nach der Übergangsbestimmung einer) vor Beginn
der Rahmenzeit gestellt ist. Siehe die Lesart im Kopf. @key 20000360/p82/abs2 -/
def antragRechtzeitig (monate : Nat) (antragstag rahmenbeginn : Datum) : Wertung :=
  let letzter := DatumZurueck.monateZurueck rahmenbeginn monate
  if Datum.le antragstag letzter then .ja
  else if Datum.le antragstag (Fristende.fristendeAvg33 letzter) then .offen
  else if rahmenbeginn.tag = Datum.tageImMonat rahmenbeginn.jahr rahmenbeginn.monat ∧ antragstag.jahr = letzter.jahr
      ∧ antragstag.monat = letzter.monat then .offen
  else .nein

/-- § 82 Abs 1 Z 2: drei Jahre ununterbrochenes Dienstverhältnis. Einig, wenn Antragstag und Rahmenbeginn dasselbe
ergeben. @key 20000360/p82/abs1/z2 -/
def dreiJahre (a : Antrag) : Wertung :=
  let amAntrag := Datum.le (Datum.plusJahre a.dienstbeginn 3) a.antragstag
  let amBeginn := Datum.le (Datum.plusJahre a.dienstbeginn 3) a.rahmenbeginn
  if amAntrag = amBeginn then Wertung.ofBool amAntrag else .offen

/-- § 82 Abs 3 erster Satz: die Dienstleistungszeit in Jahren vor der Freistellung. -/
def wartezeitJahre (rahmenJahre : Nat) : Nat := if rahmenJahre ≤ 3 then 1 else 2

/-- Die Übergangsbestimmung zur Korridorpension (Anhang, zu § 82): Beamte, die nach § 15b ausscheiden und vor dem
31. März 1966 geboren sind. -/
def uebergangKorridor (a : Antrag) : Bool := a.korridorpension && Datum.lt a.geburt ⟨1966, 3, 31⟩

/-- Der Tag, an dem die Übergangsbestimmung in Kraft tritt. -/
def uebergangInkraft : Datum := ⟨2026, 1, 1⟩

/-- § 82 Abs 1 und 3: Rahmenzeit von zwei bis fünf vollen Jahren, Freistellung von sechs bis zwölf Monaten, nicht vor der
Wartezeit und innerhalb der Rahmenzeit. @key 20000360/p82/abs1
@key 20000360/p82/abs3 -/
def zeitraumPasst (a : Antrag) : Bool :=
  decide (2 ≤ a.rahmenJahre) && decide (a.rahmenJahre ≤ 5) && decide (6 ≤ a.freiMonate) && decide (a.freiMonate ≤ 12)
    && Datum.le (Datum.plusJahre a.rahmenbeginn (wartezeitJahre a.rahmenJahre)) a.freiBeginn
    && Datum.le (Datum.plusMonate a.freiBeginn a.freiMonate) (Datum.plusJahre a.rahmenbeginn a.rahmenJahre)

/-- Übergangsbestimmung zur Korridorpension: Rahmenzeit ein Jahr, Freistellung sechs Monate, Antritt erst nach sechs
Monaten Dienstleistungszeit. -/
def zeitraumPasstKorridor (a : Antrag) : Bool :=
  decide (a.rahmenJahre = 1) && decide (a.freiMonate = 6) && Datum.le (Datum.plusMonate a.rahmenbeginn 6) a.freiBeginn
    && Datum.le (Datum.plusMonate a.freiBeginn a.freiMonate) (Datum.plusJahre a.rahmenbeginn 1)

/-- Monate der Antragsfrist: einer für die nach der Übergangsbestimmung vor dem 1. September 1965 Geborenen, sonst drei. -/
def fristMonate (a : Antrag) : Nat := if uebergangKorridor a && Datum.lt a.geburt ⟨1965, 9, 1⟩ then 1 else 3

/-- § 82 Abs 1 bis 3 samt Übergangsbestimmung: ob die Voraussetzungen erfüllt sind. Ein `ja` gibt keinen Anspruch: Der
Beamte ‚kann‘ freigestellt werden. Anträge vor dem 1. Jänner 2024: `none`. Für den Personenkreis der Übergangsbestimmung
gibt es vor ihrem Inkrafttreten (Anträge vor dem 1. Jänner 2026) `none`, weil der Text ihre Wirkung auf solche Anträge nicht
nennt. -/
def voraussetzungen (a : Antrag) : Option Wertung :=
  if Datum.lt a.antragstag geltungsbeginn then none
  else if uebergangKorridor a && Datum.lt a.antragstag uebergangInkraft then none
  else some (Wertung.und (Wertung.ofBool (if uebergangKorridor a then zeitraumPasstKorridor a else zeitraumPasst a))
    (Wertung.und (antragRechtzeitig (fristMonate a) a.antragstag a.rahmenbeginn)
      (Wertung.und (dreiJahre a) (Wertung.und a.interessenFrei a.vertretungGesichert))))

/-- § 82 Abs 6 Z 1 bis 6: Anlässe, mit denen das Sabbatical endet. `gaenzlicheFreistellung` steht für gänzliche
Dienstfreistellung oder Außerdienststellung (Z 2). -/
inductive Anlass where
  | karenzurlaubOderKarenz
  | fruehkarenz
  | gaenzlicheFreistellung
  | praesenzdienst
  | suspendierung
  | unentschuldigt
  | beschaeftigungsverbot
  deriving DecidableEq, Repr

/-- § 82 Abs 6: ob das Sabbatical am Tag `stichtag` endet (vor dem 1. Jänner 2024 `none`). `ueberEinMonat`: es steht fest, dass der Anlass länger als einen Monat dauert.
Die Frühkarenz ist ausgenommen. @key 20000360/p82/abs6 -/
def endet (stichtag : Datum) (anlass : Anlass) (ueberEinMonat : Wertung) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else if anlass = .fruehkarenz then some .nein else some ueberEinMonat

/-- § 147a Abs 1: der Anteil am Monatsbezug während der Rahmenzeit (ab 1. Dezember 2025 ohne Kinderzulage).
`none` bei unmöglichen Eingaben. @key 20000360/p147a/abs1 -/
def bezugsanteil (rahmenMonate freiMonate : Nat) : Option Rat :=
  if rahmenMonate = 0 ∨ freiMonate > rahmenMonate then none
  else some (((rahmenMonate - freiMonate : Nat) : Rat) / (rahmenMonate : Rat))

/-! ## Sätze -/

theorem dauer_ausserhalb_nie (a : Antrag) (h : a.freiMonate < 6 ∨ 12 < a.freiMonate) : zeitraumPasst a = false := by
  unfold zeitraumPasst
  rcases h with h | h
  · have : decide (6 ≤ a.freiMonate) = false := decide_eq_false (by omega)
    simp [this]
  · have : decide (a.freiMonate ≤ 12) = false := decide_eq_false (by omega)
    simp [this]

theorem bezugsanteil_hoechstens (r f : Nat) (q : Rat) (h : bezugsanteil r f = some q) : q ≤ 1 := by
  unfold bezugsanteil at h
  split at h
  · cases h
  · cases h
    rename_i hh
    have hr : (0 : Rat) < (r : Rat) := by
      have : 0 < r := by omega
      exact Rat.natCast_pos.mpr this
    have hle : (((r - f : Nat)) : Rat) ≤ (r : Rat) := Rat.natCast_le_natCast.mpr (by omega)
    have h1 := Rat.mul_le_mul_of_nonneg_right hle (Rat.le_of_lt (Rat.inv_pos.mpr hr))
    rw [Rat.mul_inv_cancel _ (Rat.ne_of_gt hr)] at h1
    exact h1

/-! ## Beispiele an den Grenzen -/

/-- Muster: Dienst seit 2020, Antrag am 1. Oktober 2026 für eine Rahmenzeit ab 1. Jänner 2027 mit fünf Jahren,
Freistellung ab 1. Jänner 2029 für zwölf Monate. -/
def musterAntrag : Antrag :=
  { antragstag := ⟨2026, 10, 1⟩, rahmenbeginn := ⟨2027, 1, 1⟩, dienstbeginn := ⟨2020, 1, 1⟩, rahmenJahre := 5,
    freiBeginn := ⟨2029, 1, 1⟩, freiMonate := 12, interessenFrei := .ja, vertretungGesichert := .ja, geburt := ⟨1980, 1, 1⟩,
    korridorpension := false }

/-- Muster: geboren 1. Mai 1965, Ausscheiden nach § 15b, Antrag 1. November 2026, Rahmenzeit ein Jahr ab 1. Februar 2027,
Freistellung sechs Monate ab 1. August 2027. -/
def musterKorridor : Antrag :=
  { musterAntrag with
    antragstag := ⟨2026, 11, 1⟩, rahmenbeginn := ⟨2027, 2, 1⟩, rahmenJahre := 1, freiBeginn := ⟨2027, 8, 1⟩,
    freiMonate := 6, geburt := ⟨1965, 5, 1⟩, korridorpension := true }

example : voraussetzungen musterAntrag = some .ja := by decide +kernel
example : voraussetzungen { musterAntrag with freiBeginn := ⟨2028, 12, 31⟩ } = some .nein := by decide +kernel
example : voraussetzungen { musterAntrag with rahmenJahre := 3, freiBeginn := ⟨2028, 1, 1⟩ } = some .ja := by decide +kernel
example : voraussetzungen { musterAntrag with rahmenJahre := 6 } = some .nein := by decide +kernel
example : voraussetzungen { musterAntrag with rahmenJahre := 1 } = some .nein := by decide +kernel
example : voraussetzungen { musterAntrag with freiMonate := 5 } = some .nein := by decide +kernel
example : voraussetzungen { musterAntrag with freiBeginn := ⟨2031, 7, 1⟩ } = some .nein := by decide +kernel
example : voraussetzungen { musterAntrag with interessenFrei := .offen } = some .offen := by decide +kernel
example : voraussetzungen { musterAntrag with vertretungGesichert := .nein } = some .nein := by decide +kernel
example : voraussetzungen { musterAntrag with antragstag := ⟨2023, 12, 31⟩ } = none := by decide +kernel

example : voraussetzungen musterKorridor = some .ja := by decide +kernel
example : voraussetzungen { musterKorridor with freiBeginn := ⟨2027, 7, 31⟩ } = some .nein := by decide +kernel
example : voraussetzungen { musterKorridor with rahmenJahre := 5 } = some .nein := by decide +kernel
example : voraussetzungen { musterKorridor with antragstag := ⟨2027, 1, 1⟩ } = some .ja := by decide +kernel
example : voraussetzungen { musterKorridor with antragstag := ⟨2027, 1, 5⟩ } = some .nein := by decide +kernel
example : voraussetzungen { musterKorridor with geburt := ⟨1965, 9, 1⟩ } = some .ja := by decide +kernel
example : voraussetzungen { musterKorridor with geburt := ⟨1966, 3, 31⟩ } = some .nein := by decide +kernel
example : voraussetzungen { musterKorridor with antragstag := ⟨2025, 11, 1⟩ } = none := by decide +kernel

example : antragRechtzeitig 3 ⟨2026, 10, 1⟩ ⟨2027, 1, 1⟩ = .ja := by decide +kernel
example : antragRechtzeitig 3 ⟨2026, 10, 2⟩ ⟨2027, 1, 1⟩ = .nein := by decide +kernel
example : antragRechtzeitig 3 ⟨2026, 11, 28⟩ ⟨2027, 2, 28⟩ = .ja := by decide +kernel
example : antragRechtzeitig 3 ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel
example : antragRechtzeitig 3 ⟨2026, 12, 1⟩ ⟨2027, 2, 28⟩ = .nein := by decide +kernel
example : antragRechtzeitig 1 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .ja := by decide +kernel
example : endet ⟨2023, 12, 31⟩ .suspendierung .ja = none := by decide +kernel

example : dreiJahre { musterAntrag with dienstbeginn := ⟨2023, 10, 1⟩ } = .ja := by decide +kernel
example : dreiJahre { musterAntrag with dienstbeginn := ⟨2023, 12, 1⟩ } = .offen := by decide +kernel
example : dreiJahre { musterAntrag with dienstbeginn := ⟨2024, 2, 1⟩ } = .nein := by decide +kernel

example : endet ⟨2027, 1, 1⟩ .karenzurlaubOderKarenz .ja = some .ja := by decide +kernel
example : endet ⟨2027, 1, 1⟩ .fruehkarenz .ja = some .nein := by decide +kernel
example : endet ⟨2027, 1, 1⟩ .suspendierung .offen = some .offen := by decide +kernel
example : endet ⟨2027, 1, 1⟩ .beschaeftigungsverbot .nein = some .nein := by decide +kernel

example : bezugsanteil 60 12 = some (4/5) := by decide +kernel
example : bezugsanteil 24 6 = some (3/4) := by decide +kernel
example : bezugsanteil 0 0 = none := by decide +kernel
example : bezugsanteil 12 13 = none := by decide +kernel
example : zeitraumPasst { musterAntrag with freiMonate := 13 } = false := dauer_ausserhalb_nie _ (Or.inr (by decide))
example : (4 : Rat) / 5 ≤ 1 := bezugsanteil_hoechstens 60 12 (4/5) (by decide +kernel)

end AustrianLawLean.KtnDRG.Sabbatical
