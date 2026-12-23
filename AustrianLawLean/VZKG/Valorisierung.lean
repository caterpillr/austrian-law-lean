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
  2016: 100,5; 2018: 104,9; 2020: 108,0; 2022: 121,8; 2024: 133,8. Jahresdurchschnitt 2020: 108,2.
* **Nachfolgeindex:** Verbraucherpreisindex 2020 (Datensatz `OGD_vpi20_VPI_2020_1`, ebenda, gleiches Datum), August
  2022: 112,6; 2024: 123,7 (für August 2020 führt die Reihe keinen Wert, sie beginnt mit Jänner 2021). Die
  Verkettung mit dem Faktor 108,2 (Jahresdurchschnitt 2020 des VPI 2015) ist eine Lesart dieses Moduls; eine
  amtliche Verkettung ist nicht gelesen.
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

## Rechtsprechung

Zu einem nach Abs 3 angepassten Betrag ist keine Entscheidung gefunden (Suche: `VZKG/Basiskonto.lean`). Zum Umfang
der Obergrenzen:

* **RS0132481** (OGH 9 Ob 76/18v, 24. 1. 2019, ECLI:AT:OGH0002:2019:RS0132481): RS0132481 »Die in § 26 Abs 1 und 2 VZKG festgelegten Obergrenzen sind grundsätzlich für alle Entgelte maßgeblich, die unter den weiten Entgeltbegriff des § 2 Z 15 VZKG fallen.« Danach decken die Beträge auch die Nebenpflichten nach dem ZaDiG 2018 ab. Nach Punkt 2.5 der Entscheidung gelten die Grenzen dagegen nicht für das Entgelt für eine auf Wunsch des Verbrauchers ausgestellte neue Bankkarte, wenn das Kreditinstitut die Neuausstellung nicht zu vertreten hat.
* **RW0000914** (OLG Wien 129 R 21/18h, 19. 4. 2018, ECLI:AT:OLG0009:2018:RW0000914): RW0000914 »Die Obergrenze des § 26 Abs. 1 und Abs. 2 VZKG bewerten das Entgelt im weiteren Sinn, also auch Ansprüche auf pauschalierten Aufwand und Kostenersatz.«

Beide Entscheidungen sagen nichts zur Anpassung nach Abs 3.

## Befunde

* **Die Behördenangabe folgt nicht aus der Rechnung mit den Augustwerten (`behoerdenangabe_nicht_rechnerisch`):**
  Die Rechnung nach Abs 3 aus den oben genannten Augustwerten ergibt in keinem Jahr von 2017 bis 2026 83,45
  oder 41,73 Euro (83,45 nennen Finanzmarktaufsicht und Sozialministerium; 41,73 nennt von
  den oben angeführten Seiten nur das Sozialministerium). Für 2019 und 2020 ergibt sie 83,50 und 41,75 Euro, für 2025 und 2026 106,51 und 53,25 Euro
  (`rechnerisch_werte`). Wie diese Beträge berechnet wurden, ist aus den genannten Seiten nicht zu
  ersehen.
* **Dreiwertige Antwort (`urteil_ja_gdw`, `urteil_nein_gdw`):** Für 2017 bis 2026 ist die Antwort `ja`, wenn das
  Entgelt den Betrag des Gesetzestextes (80 bzw. 40 Euro) nicht übersteigt, und `nein` erst, wenn es über dem
  höchsten Betrag liegt, den eine der hier genannten Lesarten ergibt (`obergrenzeLesarten`, für 2025 und 2026
  106,56 bzw. 53,28 Euro). Dazwischen ist sie offen. Die Behördenangabe liegt zwischen den beiden Grenzen und
  ändert an der Antwort nichts.
* **Die Lesarten weichen um Cent voneinander ab (`obergrenze_werte`, `obergrenze_weicht_ab`):** Für 2025 und 2026
  ergibt die Rechnung mit den Augustwerten 106,51 Euro, mit gerundeter Veränderungsrate 106,48 Euro, mit dem
  verketteten Nachfolgeindex 106,54 Euro und mit gerundeter Rate auf diesem 106,56 Euro.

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
`rechnerisch` (Änderung kraft Gesetzes) und `behoerdenangabe` stehen nebeneinander, `urteil` ist offen zwischen
dem Gesetzestext und dem höchsten Betrag der Rechenlesarten; `urteil_grenzfaelle` zeigt den Unterschied an 95 Euro. Für eine Änderung kraft Gesetzes spricht
der Wortlaut „ändern sich“; die Kundmachungspflicht und § 32 Abs 2 Z 3 lassen die andere Lesart zu.

Auch die Strafbestimmung knüpft an einen Akt des Ministers an: § 32 Abs 2 Z 3 VZKG misst an „§ 26 Abs. 1 und
den vom Bundesminister für Arbeit, Soziales und Konsumentenschutz gemäß § 26 Abs. 2 und 3 Z 2 erlassenen
Verordnungen“ (`NOR40200923`, seit der Stammfassung wortgleich). § 26 Abs 3 hat keine Z 2 und sieht eine Kundmachung
vor, keine Verordnung (Seite ‚Fehler im Gesetz‘). Was daraus für die Strafbarkeit folgt, entscheidet das Modell
nicht.

**Annahmen:** (1) `rechnerisch` nimmt die in der Reihe geführten Indexzahlen mit einer Nachkommastelle im Verhältnis
zu August 2016 und rundet erst den Betrag auf ganze Cent (`Basiskonto.valorisiere`). (2) Jede Anpassung geht von
80 bzw. 40 Euro aus, weil Abs 3 gegen August 2016 vergleicht. (3) `obergrenzeLesarten` nimmt dazu drei weitere
Lesarten: Die Veränderungsrate wird vorher auf eine Nachkommastelle in Prozent gerundet (`rateGerundet_weicht_ab`);
statt des VPI 2015 gilt der verkettete VPI 2020 als der ‚an seine Stelle tretende Index‘ (mit und ohne gerundete
Rate, ab der Anpassung 2023). Andere Rundungen und Verkettungen sind nicht erfasst. (4) `ja` setzt voraus, dass
keine Lesart unter den Betrag des Gesetzestextes führt; mit den hier verwendeten Werten ist das so
(`gesetzlich_le_lesarten`).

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
    41,73 Euro laut Sozialministerium). Keine Kundmachung nach § 26 Abs 3. Vergleichswert für den Befund und die
    Spannung; `urteil` hängt nicht davon ab. -/
def behoerdenangabe : Obergrenzen := { normalCent := 8345, schutzbeduerftigCent := 4173 }

/-- Die genannten Beträge in Cent (entfaltet nur die Definition). -/
theorem behoerdenangabe_werte : behoerdenangabe = ⟨8345, 4173⟩ := rfl

/-- Die vier Anpassungen als Zahlen (Cent) an jedem Jahreswechsel, und die Jahre ohne Aussage. -/
theorem rechnerisch_werte :
    rechnerisch 2016 = none ∧
    rechnerisch 2017 = some ⟨8000, 4000⟩ ∧ rechnerisch 2018 = some ⟨8000, 4000⟩ ∧
    rechnerisch 2019 = some ⟨8350, 4175⟩ ∧ rechnerisch 2020 = some ⟨8350, 4175⟩ ∧
    rechnerisch 2021 = some ⟨8597, 4299⟩ ∧ rechnerisch 2022 = some ⟨8597, 4299⟩ ∧
    rechnerisch 2023 = some ⟨9696, 4848⟩ ∧ rechnerisch 2024 = some ⟨9696, 4848⟩ ∧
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

/-- Faktor, mit dem der VPI 2020 an den VPI 2015 angehängt wird (in Zehnteln): der Jahresdurchschnitt 2020 des
    VPI 2015 (108,2). Lesart; eine amtliche Verkettung ist nicht gelesen. -/
def verkettung2020 : Nat := 1082

/-- Veränderungsrate von `alt` zu `neu` in Zehntelprozent, kaufmännisch gerundet (Lesart: Die Rate wird vor der
    Multiplikation auf eine Nachkommastelle in Prozent gerundet). Nur für `alt ≤ neu` sinnvoll. -/
def rateZehntelprozent (neu alt : Nat) : Nat := ((neu - alt) * 2000 + alt) / (2 * alt)

/-- § 26 Abs 3 mit vorab gerundeter Veränderungsrate (Lesart). -/
def mitGerundeterRate (neu alt : Nat) : Obergrenzen :=
  valorisiert gesetzlich (1000 + rateZehntelprozent neu alt) 1000

/-- Je Betrag der höhere von zwei Lesarten. -/
def hoeher (a b : Obergrenzen) : Obergrenzen :=
  ⟨max a.normalCent b.normalCent, max a.schutzbeduerftigCent b.schutzbeduerftigCent⟩

/-- Der höchste Betrag der genannten Lesarten für eine Anpassung: Augustwert `neu` des VPI 2015 (Zehntel), mit
    und ohne gerundete Rate, und, wo es `nachfolger` gibt, der Augustwert des VPI 2020 (Zehntel), verkettet mit
    `verkettung2020`, mit und ohne gerundete Rate. Herkunft: eigene Lesarten, keine Kundmachung. -/
def lesartHoechstbetrag (neu : Nat) (nachfolger : Option Nat) : Obergrenzen :=
  let augustwerte := hoeher (valorisiert gesetzlich neu indexAugust2016) (mitGerundeterRate neu indexAugust2016)
  match nachfolger with
  | none => augustwerte
  | some n =>
    hoeher augustwerte
      (hoeher (valorisiert gesetzlich (n * verkettung2020) (indexAugust2016 * 1000))
        (mitGerundeterRate (n * verkettung2020) (indexAugust2016 * 1000)))

/-- Die obere Grenze, ab der keine der genannten Lesarten ein Entgelt mehr deckt. `none`: vor 2017 oder ab
    2027. Vor 2019 gibt es nur den Gesetzestext. -/
def obergrenzeLesarten (jahr : Nat) : Option Obergrenzen :=
  if jahr < 2017 then none
  else if jahr < 2019 then some gesetzlich
  else if jahr < 2021 then some (lesartHoechstbetrag 1049 none)
  else if jahr < 2023 then some (lesartHoechstbetrag 1080 none)
  else if jahr < 2025 then some (lesartHoechstbetrag 1218 (some 1126))
  else if jahr < 2027 then some (lesartHoechstbetrag 1338 (some 1237))
  else none

/-- Die Rate wird kaufmännisch gerundet: Eine halbe Stelle (2 001 gegen 2 000, also 0,05 %) geht nach oben, und
    104,9 gegen 100,5 sind 4,4 %. -/
theorem rate_haelfte_aufwaerts :
    rateZehntelprozent 2001 2000 = 1 ∧ rateZehntelprozent 1049 indexAugust2016 = 44 := by
  decide

/-- Für beliebige Indexzahlen liegt der höchste Betrag der Lesarten nicht unter der Rechnung mit den
    Augustwerten. -/
theorem augustwerte_le_hoechstbetrag (neu : Nat) (nachfolger : Option Nat) (s : Bool) :
    grenze (valorisiert gesetzlich neu indexAugust2016) s ≤ grenze (lesartHoechstbetrag neu nachfolger) s := by
  cases nachfolger <;> cases s <;>
    simp only [lesartHoechstbetrag, hoeher, grenze, Bool.false_eq_true, ite_false, ite_true] <;> omega

example : (10651 : Nat) ≤ 10656 := by
  have h := augustwerte_le_hoechstbetrag 1338 (some 1237) false
  have h1 : grenze (valorisiert gesetzlich 1338 indexAugust2016) false = 10651 := by decide
  have h2 : grenze (lesartHoechstbetrag 1338 (some 1237)) false = 10656 := by decide
  omega

/-- Die Obergrenzen an jedem Jahreswechsel (Cent). -/
theorem obergrenze_werte :
    obergrenzeLesarten 2016 = none ∧
    obergrenzeLesarten 2017 = some ⟨8000, 4000⟩ ∧ obergrenzeLesarten 2018 = some ⟨8000, 4000⟩ ∧
    obergrenzeLesarten 2019 = some ⟨8352, 4176⟩ ∧ obergrenzeLesarten 2020 = some ⟨8352, 4176⟩ ∧
    obergrenzeLesarten 2021 = some ⟨8600, 4300⟩ ∧ obergrenzeLesarten 2022 = some ⟨8600, 4300⟩ ∧
    obergrenzeLesarten 2023 = some ⟨9698, 4849⟩ ∧ obergrenzeLesarten 2024 = some ⟨9698, 4849⟩ ∧
    obergrenzeLesarten 2025 = some ⟨10656, 5328⟩ ∧ obergrenzeLesarten 2026 = some ⟨10656, 5328⟩ ∧
    obergrenzeLesarten 2027 = none := by
  decide

/-- Die vier Lesarten der Anpassung 2025 einzeln, und die verkettete Lesart 2023. -/
theorem lesarten_einzeln :
    mitGerundeterRate 1338 indexAugust2016 = ⟨10648, 5324⟩ ∧
    valorisiert gesetzlich (1237 * verkettung2020) (indexAugust2016 * 1000) = ⟨10654, 5327⟩ ∧
    mitGerundeterRate (1237 * verkettung2020) (indexAugust2016 * 1000) = ⟨10656, 5328⟩ ∧
    valorisiert gesetzlich (1126 * verkettung2020) (indexAugust2016 * 1000) = ⟨9698, 4849⟩ := by
  decide

/-- Hilfssatz: Die Obergrenze ist in jedem Jahr mit einem Ergebnis eine der fünf Stufen. -/
theorem obergrenze_stufen (jahr : Nat) (o : Obergrenzen) (h : obergrenzeLesarten jahr = some o) :
    (jahr < 2019 ∧ o = ⟨8000, 4000⟩) ∨
    (2019 ≤ jahr ∧ jahr < 2021 ∧ o = ⟨8352, 4176⟩) ∨
    (2021 ≤ jahr ∧ jahr < 2023 ∧ o = ⟨8600, 4300⟩) ∨
    (2023 ≤ jahr ∧ jahr < 2025 ∧ o = ⟨9698, 4849⟩) ∨
    (2025 ≤ jahr ∧ jahr < 2027 ∧ o = ⟨10656, 5328⟩) := by
  have h1 : lesartHoechstbetrag 1049 none = ⟨8352, 4176⟩ := by decide
  have h2 : lesartHoechstbetrag 1080 none = ⟨8600, 4300⟩ := by decide
  have h3 : lesartHoechstbetrag 1218 (some 1126) = ⟨9698, 4849⟩ := by decide
  have h4 : lesartHoechstbetrag 1338 (some 1237) = ⟨10656, 5328⟩ := by decide
  have h0 : gesetzlich = ⟨8000, 4000⟩ := rfl
  unfold obergrenzeLesarten at h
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

/-- Keine Lesart führt unter den Gesetzestext. -/
theorem gesetzlich_le_lesarten (jahr : Nat) (o : Obergrenzen) (s : Bool) (h : obergrenzeLesarten jahr = some o) :
    grenze gesetzlich s ≤ grenze o s := by
  rcases obergrenze_stufen jahr o h with ⟨_, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;>
    cases s <;> decide

/-- Die Obergrenze liegt nie unter der Rechnung mit den Augustwerten. -/
theorem rechnerisch_le_obergrenze (jahr : Nat) (g o : Obergrenzen) (s : Bool) (h1 : rechnerisch jahr = some g)
    (h2 : obergrenzeLesarten jahr = some o) : grenze g s ≤ grenze o s := by
  rcases rechnerisch_stufen jahr g h1 with ⟨_, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;>
  rcases obergrenze_stufen jahr o h2 with ⟨_, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;>
  cases s <;> first | decide | omega

example : (10651 : Nat) ≤ 10656 :=
  rechnerisch_le_obergrenze 2026 ⟨10651, 5325⟩ ⟨10656, 5328⟩ false (by decide) (by decide)

/-- § 26 Abs 1 bis 3: Ist ein Jahresentgelt (Cent) für die Dienste des § 25 Abs 1 zulässig? `ja` bis zum Betrag
    des Gesetzestextes, `nein` über dem höchsten Betrag der genannten Lesarten, dazwischen `offen`. Für Jahre, zu
    denen das Modell nichts sagt (vor 2017, ab 2027), ist die Antwort `offen`. Die Obergrenzen gelten nach OGH
    9 Ob 76/18v (RS0132481) grundsätzlich für alle Entgelte im weiten Sinn des § 2 Z 15, also auch für
    Nebenpflichten. Nicht erfasst: Zusatzleistungen, Zahlungsvorgänge mit Kreditkarte (§ 25 Abs 3) und Entgelte
    nach § 26 Abs 4. -/
def urteil (jahr : Nat) (schutzbeduerftig : Bool) (entgeltCent : Nat) : Wertung :=
  match obergrenzeLesarten jahr with
  | none => .offen
  | some o =>
    if entgeltZulaessig gesetzlich schutzbeduerftig entgeltCent then .ja
    else if entgeltZulaessig o schutzbeduerftig entgeltCent then .offen
    else .nein

/-- Für 2017 bis 2026 ist die Antwort genau dann `ja`, wenn das Entgelt den Betrag des Gesetzestextes nicht
    übersteigt. -/
theorem urteil_ja_gdw (jahr : Nat) (s : Bool) (e : Nat) (h1 : 2017 ≤ jahr) (h2 : jahr < 2027) :
    urteil jahr s e = .ja ↔ e ≤ grenze gesetzlich s := by
  unfold urteil
  rcases h : obergrenzeLesarten jahr with _ | o
  · unfold obergrenzeLesarten at h
    repeat' split at h
    all_goals first | omega | cases h
  · simp only [entgeltZulaessig, decide_eq_true_eq]
    constructor
    · intro hj
      split at hj
      · assumption
      · split at hj <;> cases hj
    · intro he
      rw [ite_eq_left he]

/-- Die Antwort ist genau dann `nein`, wenn das Entgelt über dem höchsten Betrag der genannten Lesarten des
    Jahres liegt. -/
theorem urteil_nein_gdw (jahr : Nat) (s : Bool) (e : Nat) (o : Obergrenzen)
    (h : obergrenzeLesarten jahr = some o) : urteil jahr s e = .nein ↔ grenze o s < e := by
  have hg := gesetzlich_le_lesarten jahr o s h
  unfold urteil
  rw [h]
  simp only [entgeltZulaessig, decide_eq_true_eq]
  constructor
  · intro hn
    split at hn
    · cases hn
    · split at hn
      · cases hn
      · omega
  · intro he
    rw [ite_eq_right (show ¬(e ≤ grenze gesetzlich s) by omega), ite_eq_right (show ¬(e ≤ grenze o s) by omega)]

/-- Die obere Grenze liegt um Cent über der Rechnung mit den Augustwerten: 2019 ist ein Entgelt von 83,51 Euro
    offen, obwohl es über den 83,50 Euro dieser Rechnung liegt. -/
theorem obergrenze_weicht_ab :
    (rechnerisch 2019).map (·.normalCent) = some 8350 ∧ urteil 2019 false 8351 = .offen := by
  decide

/-- Grenzfälle an beiden Grenzen und an jedem Jahreswechsel: Gesetzestext und ein Cent darüber, der höchste
    Betrag jeder Stufe und ein Cent darüber, der Betrag für Begünstigte, die Jahre ohne Aussage. -/
theorem urteil_grenzfaelle :
    urteil 2016 false 1 = .offen ∧ urteil 2027 false 1 = .offen ∧
    urteil 2017 false 8000 = .ja ∧ urteil 2017 false 8001 = .nein ∧
    urteil 2018 false 8000 = .ja ∧ urteil 2018 false 8001 = .nein ∧
    urteil 2019 false 8000 = .ja ∧ urteil 2019 false 8001 = .offen ∧
    urteil 2019 false 8352 = .offen ∧ urteil 2019 false 8353 = .nein ∧
    urteil 2020 false 8352 = .offen ∧ urteil 2020 false 8353 = .nein ∧
    urteil 2021 false 8600 = .offen ∧ urteil 2021 false 8601 = .nein ∧
    urteil 2022 false 8600 = .offen ∧ urteil 2022 false 8601 = .nein ∧
    urteil 2023 false 9698 = .offen ∧ urteil 2023 false 9699 = .nein ∧
    urteil 2024 false 9698 = .offen ∧ urteil 2024 false 9699 = .nein ∧
    urteil 2025 false 10656 = .offen ∧ urteil 2025 false 10657 = .nein ∧
    urteil 2026 false 10656 = .offen ∧ urteil 2026 false 10657 = .nein ∧
    urteil 2019 false 9500 = .nein ∧ urteil 2026 false 9500 = .offen ∧
    urteil 2026 true 4000 = .ja ∧ urteil 2026 true 5328 = .offen ∧ urteil 2026 true 5329 = .nein := by
  decide

example : urteil 2026 false 7900 = .ja :=
  (urteil_ja_gdw 2026 false 7900 (by decide) (by decide)).2 (by decide)

example : urteil 2026 false 15000 = .nein :=
  (urteil_nein_gdw 2026 false 15000 ⟨10656, 5328⟩ (by decide)).2 (by decide)

end AustrianLawLean.VZKG.Valorisierung
