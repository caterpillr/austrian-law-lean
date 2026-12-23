import AustrianLawLean.VZKG.Basiskonto
import AustrianLawLean.Grundlagen.Wertung

/-!
# Basiskonto: die heutige Entgeltobergrenze (§ 26 Abs 3 VZKG, Issue #57, teilweise)

Fassung: RIS, geltende Fassung am 23. Dezember 2026 (Gesetzesnummer `20009550`), § 26 (`NOR40181602`);
Wortlaut der Absätze 1 bis 3 im Dateikopf von `VZKG/Basiskonto.lean`. Abs 3 ändert die Beträge „erstmals
mit 1. Jänner 2019 und dann im Abstand von zwei Jahren“ und verlangt, dass die neuen Beträge „im
Bundesgesetzblatt kundzumachen“ sind. Eine solche Kundmachung ist nicht gefunden worden
(`VZKG/Basiskonto.lean`, „Rechtsprechung“ und „Befunde“).

## Quellen außerhalb des Gesetzes

* **Indexzahlen:** Statistik Austria, Open Data, Verbraucherpreisindex 2015 (Datensatz `OGD_vpi15_VPI_2015_1`,
  https://data.statistik.gv.at, CC BY 4.0, abgerufen am 23. 12. 2026), Position `VPI-0`, Monat August:
  2016: 100,5; 2018: 104,9; 2020: 108,0; 2022: 121,8; 2024: 133,8.
* **Finanzmarktaufsicht,** https://www.fma.gv.at/konto/basiskonto/ (abgerufen am 23. 12. 2026): ‚Das Basiskonto
  darf nicht mehr als 83,45 Euro pro Jahr kosten.‘ Für sozial und wirtschaftlich besonders Schutzbedürftige
  nennt dieselbe Seite höchstens 40 Euro.
* **Sozialministerium,** ‚Informationen zum Basiskonto‘ (Infoblatt, Stand 2020,
  https://www.konsumentenfragen.at, abgerufen am 23. 12. 2026): höchstens 83,45 Euro im Jahr und für
  Begünstigte höchstens 41,73 Euro im Jahr. Die Seite https://www.konsumentenfragen.at/basiskonto nennt am
  Abrufdatum dieselben beiden Beträge.

Diese Angaben sind weder Gesetz noch Kundmachung nach Abs 3.

## Geltungsbeginn

Das Gesetz trat nach § 36 Abs 2 VZKG mit 18. September 2016 in Kraft; eine Übergangsbestimmung zu § 26 enthält
es nicht. § 26 Abs 3 lässt die Beträge erstmals mit 1. 1. 2019 ändern; für Kalenderjahre davor gelten die Beträge des
Gesetzestextes. Das Modell rechnet in Kalenderjahren von 2017 bis 2026. Für 2016 (das Gesetz galt nur einen
Teil des Jahres) und ab 2027 sagt es nichts: Für die Änderung mit 1. 1. 2027 braucht es den Wert des August
2026, den die hier verwendete Reihe des VPI 2015 nicht mehr führt (letzter Monat Dezember 2025); der an seine
Stelle tretende Index ist zu verketten, das ist nicht modelliert.

## Befunde

* **Die Behördenangabe folgt nicht aus den veröffentlichten Indexzahlen (`behoerdenangabe_nicht_rechnerisch`):**
  Die Rechnung nach Abs 3 aus den oben genannten Augustwerten ergibt in keinem Jahr von 2017 bis 2026 83,45
  oder 41,73 Euro (83,45 nennen Finanzmarktaufsicht und Sozialministerium; 41,73 nennt von
  den oben angeführten Seiten nur das Sozialministerium). Für 2019 und 2020 ergibt sie 83,50 und 41,75 Euro, für 2025 und 2026 106,51 und 53,25 Euro
  (`rechnerisch_werte`). Wie diese Beträge berechnet wurden, ist aus den genannten Seiten nicht zu
  ersehen.
* **Drei Lesarten, eine dreiwertige Antwort (`urteil_ja_gdw`, `urteil_nein_gdw`):** Für 2019 bis 2026 ist ein
  Entgelt nach allen drei Lesarten zulässig, wenn es den Betrag des Gesetzestextes (80 bzw. 40 Euro) nicht
  übersteigt, und nach keiner, wenn es über dem rechnerischen Betrag des Jahres liegt. Dazwischen ist die
  Antwort offen.

## Spannungen

### Die Obergrenze für das Basiskonto: Gesetzestext, Indexrechnung und Behördenangabe weichen voneinander ab
**Art:** Verwaltungspraxis

**Wortlaut:** § 26 Abs 3 VZKG: „Die neuen Beträge sind kaufmännisch auf ganze Cent zu runden und vom
Bundesminister für Arbeit, Soziales und Konsumentenschutz im Bundesgesetzblatt kundzumachen.“
(`NOR40181602`)

**Verwaltungspraxis:** Finanzmarktaufsicht (abgerufen am 23. 12. 2026): ‚Das Basiskonto darf nicht mehr als
83,45 Euro pro Jahr kosten.‘, für besonders Schutzbedürftige dort höchstens 40 Euro (Gesetzestext).
Sozialministerium, Infoblatt Stand 2020: 83,45 und 41,73 Euro. Eine Kundmachung
im Bundesgesetzblatt wurde nicht gefunden.

**Modell:** entscheidet nicht zwischen den Lesarten. `gesetzlich` (Änderung erst mit der Kundmachung),
`rechnerisch` (Änderung kraft Gesetzes) und `behoerdenangabe` stehen nebeneinander, `urteil` ist offen, wo sie
auseinandergehen; `urteil_beispiele` zeigt den Unterschied an 95 Euro. Für eine Änderung kraft Gesetzes spricht
der Wortlaut „ändern sich“; die Kundmachungspflicht und § 32 Abs 2 Z 3 lassen die andere Lesart zu.

Auch die Strafbestimmung knüpft an einen Akt des Ministers an: § 32 Abs 2 Z 3 VZKG misst an „§ 26 Abs. 1 und
den vom Bundesminister für Arbeit, Soziales und Konsumentenschutz gemäß § 26 Abs. 2 und 3 Z 2 erlassenen
Verordnungen“ (`NOR40200923`). § 26 Abs 3 hat keine Z 2 und sieht eine Kundmachung vor, keine Verordnung. Was daraus für die
Strafbarkeit folgt, entscheidet das Modell nicht.

**Annahmen:** (1) Gerechnet wird mit den heute in der Reihe geführten Indexzahlen mit einer Nachkommastelle,
im Verhältnis zu August 2016, kaufmännisch auf ganze Cent gerundet (`Basiskonto.valorisiere`). Eine Rundung
der Veränderungsrate vor der Multiplikation nennt der Text nicht; sie ergäbe andere Cent-Beträge, für 2019
etwa 83,52 statt 83,50 Euro (`rateGerundet_weicht_ab`), und damit eine andere obere Grenze von `urteil`. (2) Jede Anpassung geht von 80 bzw. 40 Euro
aus, weil Abs 3 gegen August 2016 vergleicht. (3) Als Index
dient durchgehend die Reihe des VPI 2015, auch für 2020, 2022 und 2024. Abs 3 nennt auch den „an seine Stelle
tretenden Index“; ein Nachfolgeindex könnte die Beträge und damit die obere Grenze von `urteil` um Cent
verschieben, das ist eine Lesart. (4) Die Lesart ‚Behördenangabe‘ wird für 2019 bis 2026
mitgeführt; die Seiten sagen nicht, ab wann der Betrag gilt.

## Nicht modelliert

* Die Anpassung mit 1. 1. 2027 und später (Indexverkettung, siehe „Geltungsbeginn“).
* Rückwirkung der neuen Grenzen auf bestehende Rahmenverträge (siehe `VZKG/Basiskonto.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 Abs 3 VZKG, Indexzahlen VPI 2015 (Issue #57) | `behoerdenangabe_nicht_rechnerisch`, `rechnerisch_mono`, `urteil_ja_gdw`, `urteil_nein_gdw`

namespace AustrianLawLean.VZKG.Valorisierung

open Basiskonto Grundlagen.Wertung

/-- Indexzahl VPI 2015 des Monats August 2016 in Zehnteln (100,5), die Basis des § 26 Abs 3. -/
def indexAugust2016 : Nat := 1005

/-- § 26 Abs 3 als Rechnung aus den veröffentlichten Augustwerten (Lesart: Die Änderung tritt kraft
    Gesetzes ein). `jahr` ist das Kalenderjahr, in dem das Entgelt verlangt wird; maßgeblich ist der
    August vor der letzten Anpassung (1. 1. 2019, 2021, 2023, 2025). `none`: vor 2017 oder ab 2027. -/
def rechnerisch (jahr : Nat) : Option Obergrenzen :=
  if jahr < 2017 then none
  else if jahr < 2019 then some gesetzlich
  else if jahr < 2021 then some (valorisiert gesetzlich 1049 indexAugust2016)
  else if jahr < 2023 then some (valorisiert gesetzlich 1080 indexAugust2016)
  else if jahr < 2025 then some (valorisiert gesetzlich 1218 indexAugust2016)
  else if jahr < 2027 then some (valorisiert gesetzlich 1338 indexAugust2016)
  else none

/-- Gegenlesart zur Rundung: Wird die Veränderungsrate 2019 (104,9 zu 100,5) zuerst auf eine Nachkommastelle
    gerundet (4,4 %), ergeben sich 83,52 statt 83,50 Euro. -/
theorem rateGerundet_weicht_ab :
    valorisiere 8000 1044 1000 = 8352 ∧ (rechnerisch 2019).map (·.normalCent) = some 8350 := by
  decide

/-- Die von Finanzmarktaufsicht und Sozialministerium genannten Beträge (83,45 Euro, für Begünstigte
    41,73 Euro laut Sozialministerium). Keine Kundmachung nach § 26 Abs 3. -/
def behoerdenangabe : Obergrenzen := { normalCent := 8345, schutzbeduerftigCent := 4173 }

/-- Die vier Anpassungen als Zahlen (Cent), und die Jahre ohne Anpassung oder ohne Aussage. -/
theorem rechnerisch_werte :
    rechnerisch 2016 = none ∧
    rechnerisch 2018 = some ⟨8000, 4000⟩ ∧
    rechnerisch 2019 = some ⟨8350, 4175⟩ ∧ rechnerisch 2020 = some ⟨8350, 4175⟩ ∧
    rechnerisch 2021 = some ⟨8597, 4299⟩ ∧
    rechnerisch 2023 = some ⟨9696, 4848⟩ ∧
    rechnerisch 2025 = some ⟨10651, 5325⟩ ∧ rechnerisch 2026 = some ⟨10651, 5325⟩ ∧
    rechnerisch 2027 = none := by
  decide

/-- Hilfssatz: Jedes Jahr mit einem Ergebnis hat eine der fünf Stufen. -/
theorem rechnerisch_stufen (jahr : Nat) (g : Obergrenzen) (h : rechnerisch jahr = some g) :
    (jahr < 2019 ∧ g = ⟨8000, 4000⟩) ∨
    (2019 ≤ jahr ∧ jahr < 2021 ∧ g = ⟨8350, 4175⟩) ∨
    (2021 ≤ jahr ∧ jahr < 2023 ∧ g = ⟨8597, 4299⟩) ∨
    (2023 ≤ jahr ∧ jahr < 2025 ∧ g = ⟨9696, 4848⟩) ∨
    (2025 ≤ jahr ∧ jahr < 2027 ∧ g = ⟨10651, 5325⟩) := by
  have h1 : valorisiert gesetzlich 1049 indexAugust2016 = ⟨8350, 4175⟩ := by decide
  have h2 : valorisiert gesetzlich 1080 indexAugust2016 = ⟨8597, 4299⟩ := by decide
  have h3 : valorisiert gesetzlich 1218 indexAugust2016 = ⟨9696, 4848⟩ := by decide
  have h4 : valorisiert gesetzlich 1338 indexAugust2016 = ⟨10651, 5325⟩ := by decide
  have h0 : gesetzlich = ⟨8000, 4000⟩ := rfl
  unfold rechnerisch at h
  rw [h1, h2, h3, h4, h0] at h
  split at h
  · cases h
  split at h
  · cases h; exact Or.inl ⟨by omega, rfl⟩
  split at h
  · cases h; exact Or.inr (Or.inl ⟨by omega, by omega, rfl⟩)
  split at h
  · cases h; exact Or.inr (Or.inr (Or.inl ⟨by omega, by omega, rfl⟩))
  split at h
  · cases h; exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by omega, by omega, rfl⟩)))
  split at h
  · cases h; exact Or.inr (Or.inr (Or.inr (Or.inr ⟨by omega, by omega, rfl⟩)))
  · cases h

/-- Befund: In keinem Jahr, für das die Rechnung etwas sagt, ergibt sie 83,45 oder 41,73 Euro. -/
theorem behoerdenangabe_nicht_rechnerisch (jahr : Nat) (g : Obergrenzen) (h : rechnerisch jahr = some g) :
    g.normalCent ≠ behoerdenangabe.normalCent ∧
    g.schutzbeduerftigCent ≠ behoerdenangabe.schutzbeduerftigCent := by
  rcases rechnerisch_stufen jahr g h with ⟨_, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;>
    decide

example : ⟨8350, 4175⟩ ≠ behoerdenangabe :=
  fun h => (behoerdenangabe_nicht_rechnerisch 2019 _ (by decide)).1 (congrArg Obergrenzen.normalCent h)

/-- Befund: Mit den veröffentlichten Indexzahlen sinkt keine der beiden Grenzen je von einem Jahr zu einem
    späteren (2017 bis 2026). -/
theorem rechnerisch_mono (j k : Nat) (g1 g2 : Obergrenzen) (hjk : j ≤ k)
    (h1 : rechnerisch j = some g1) (h2 : rechnerisch k = some g2) :
    g1.normalCent ≤ g2.normalCent ∧ g1.schutzbeduerftigCent ≤ g2.schutzbeduerftigCent := by
  rcases rechnerisch_stufen j g1 h1 with ⟨_, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;>
  rcases rechnerisch_stufen k g2 h2 with ⟨_, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;>
  first
    | exact ⟨by decide, by decide⟩
    | omega

example : (8000 : Nat) ≤ 10651 :=
  (rechnerisch_mono 2018 2026 ⟨8000, 4000⟩ ⟨10651, 5325⟩ (by decide) (by decide) (by decide)).1

/-- Die drei Lesarten zusammen: Ist ein Jahresentgelt (Cent) zulässig? `ja`, wenn nach jeder Lesart, `nein`,
    wenn nach keiner, sonst `offen`. Vor 2019 gibt es nur den Gesetzestext; für Jahre, zu denen die Rechnung
    nichts sagt (vor 2017, ab 2027), ist die Antwort `offen`. -/
def urteil (jahr : Nat) (schutzbeduerftig : Bool) (entgeltCent : Nat) : Wertung :=
  match rechnerisch jahr with
  | none => .offen
  | some g =>
    if jahr < 2019 then
      (if entgeltZulaessig g schutzbeduerftig entgeltCent then .ja else .nein)
    else if entgeltZulaessig gesetzlich schutzbeduerftig entgeltCent &&
        entgeltZulaessig behoerdenangabe schutzbeduerftig entgeltCent &&
        entgeltZulaessig g schutzbeduerftig entgeltCent then .ja
    else if entgeltZulaessig gesetzlich schutzbeduerftig entgeltCent ||
        entgeltZulaessig behoerdenangabe schutzbeduerftig entgeltCent ||
        entgeltZulaessig g schutzbeduerftig entgeltCent then .offen
    else .nein

/-- Für 2019 bis 2026 ist die Antwort genau dann `ja`, wenn das Entgelt den Betrag des Gesetzestextes nicht
    übersteigt. -/
theorem urteil_ja_gdw (jahr : Nat) (s : Bool) (e : Nat) (h1 : 2019 ≤ jahr) (h2 : jahr < 2027) :
    urteil jahr s e = .ja ↔ e ≤ grenze gesetzlich s := by
  unfold urteil
  rcases h : rechnerisch jahr with _ | g
  · unfold rechnerisch at h
    repeat' split at h
    all_goals first | omega | cases h
  · have hg : grenze gesetzlich s ≤ grenze g s ∧ grenze gesetzlich s ≤ grenze behoerdenangabe s := by
      rcases rechnerisch_stufen jahr g h with ⟨_, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;>
        cases s <;> decide
    simp only [entgeltZulaessig, ite_eq_right (Nat.not_lt.mpr h1), Bool.and_eq_true, Bool.or_eq_true,
      decide_eq_true_eq]
    constructor
    · intro hj
      split at hj
      · rename_i hc; exact hc.1.1
      · split at hj <;> cases hj
    · intro he
      rw [ite_eq_left (show (e ≤ grenze gesetzlich s ∧ e ≤ grenze behoerdenangabe s) ∧ e ≤ grenze g s by omega)]

/-- Für 2019 bis 2026 ist die Antwort genau dann `nein`, wenn das Entgelt über dem rechnerischen Betrag des
    Jahres liegt (er ist in jedem dieser Jahre der höchste der drei). -/
theorem urteil_nein_gdw (jahr : Nat) (s : Bool) (e : Nat) (g : Obergrenzen) (h1 : 2019 ≤ jahr)
    (h : rechnerisch jahr = some g) : urteil jahr s e = .nein ↔ grenze g s < e := by
  have hg : grenze gesetzlich s ≤ grenze g s ∧ grenze behoerdenangabe s ≤ grenze g s := by
    rcases rechnerisch_stufen jahr g h with ⟨h3, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩
    · omega
    all_goals cases s <;> decide
  unfold urteil
  rw [h]
  simp only [entgeltZulaessig, ite_eq_right (Nat.not_lt.mpr h1), Bool.and_eq_true, Bool.or_eq_true,
    decide_eq_true_eq]
  constructor
  · intro hn
    split at hn
    · cases hn
    · split at hn
      · cases hn
      · rename_i _ hc; omega
  · intro he
    rw [ite_eq_right (show ¬((e ≤ grenze gesetzlich s ∧ e ≤ grenze behoerdenangabe s) ∧ e ≤ grenze g s) by omega),
      ite_eq_right (show ¬((e ≤ grenze gesetzlich s ∨ e ≤ grenze behoerdenangabe s) ∨ e ≤ grenze g s) by omega)]

/-- Grenzfälle: 80 Euro und ein Cent darüber, 95 Euro in den Jahren 2019 und 2026, der rechnerische Betrag
    2026 und ein Cent darüber, der Betrag für Begünstigte, die Jahre ohne Aussage. -/
theorem urteil_beispiele :
    urteil 2026 false 8000 = .ja ∧ urteil 2026 false 8001 = .offen ∧
    urteil 2019 false 9500 = .nein ∧ urteil 2026 false 9500 = .offen ∧
    urteil 2026 false 10651 = .offen ∧ urteil 2026 false 10652 = .nein ∧
    urteil 2019 false 8350 = .offen ∧ urteil 2019 false 8351 = .nein ∧
    urteil 2026 true 4000 = .ja ∧ urteil 2026 true 5325 = .offen ∧ urteil 2026 true 5326 = .nein ∧
    urteil 2018 false 8000 = .ja ∧ urteil 2018 false 8001 = .nein ∧
    urteil 2016 false 1 = .offen ∧ urteil 2027 false 1 = .offen := by
  decide

example : urteil 2026 false 7900 = .ja :=
  (urteil_ja_gdw 2026 false 7900 (by decide) (by decide)).2 (by decide)

example : urteil 2026 false 15000 = .nein :=
  (urteil_nein_gdw 2026 false 15000 ⟨10651, 5325⟩ (by decide) (by decide)).2 (by decide)

end AustrianLawLean.VZKG.Valorisierung
