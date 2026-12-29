import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Wohnbeihilfen-Verordnung 2012: Höhe der Wohnbeihilfe (§§ 2 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Wohnbeihilfen-Verordnung 2012 (LGBl. Nr. 107/2011), Gesetzesnummer `20000661`,
Stand 29. Dezember 2026. Dokumentnummern: § 2 `LOO40024265` (ab 1. August 2023), § 3 `LOO40024502` (ab 1. Jänner 2024),
§ 4 `LOO40026448` (ab 1. Jänner 2026), Art. 2 (Übergangsrecht, ab 1. Jänner 2026). Modelliert sind nur
Bewilligungszeiträume, die im Jahr 2026 beginnen. Für andere Jahre antwortet das Modell `nichtGeregelt`: Ab 1. Jänner 2027 gelten
andere Gewichte und Grenzen (künftige Fassungen laut RIS), und Art. 2 verweist für ältere Zeiträume auf frühere Fassungen.

Dazu die Voraussetzung des Mindesteinkommens nach dem Oö. Wohnbauförderungsgesetz 1993, Gesetzesnummer `10000366`,
§ 23 `LOO40022909`: Ohne Einkommen über der Geringfügigkeitsgrenze ist die Wohnbeihilfe unzulässig; Ausnahmen in § 23 Abs 6,
§ 24 Abs 3a und § 4 Abs 5 der Verordnung. Ob das zutrifft, ist eine Eingabe.

Zitate (wörtlich, RIS, CC BY 4.0):

* **Oö. Wohnbauförderungsgesetz 1993 § 23 Abs 4:** „Die Gewährung einer Wohnbeihilfe ist unzulässig, wenn der Förderungswerber kein Einkommen“
* **§ 2 Abs 2:** „Eine Wohnbeihilfe wird nur dann ausbezahlt, wenn der Betrag mindestens 7 Euro monatlich erreicht.“
* **§ 2 Abs 3:** „Die Höhe der Wohnbeihilfe wird mit 300 Euro monatlich begrenzt“
* **§ 2 Abs 3a:** „nicht höher als 7 Euro, bzw. bei Neuvermietung ab 1. Jänner 2023 nicht höher als 8 Euro, ist“
* **§ 3 Abs 3:** „Die Höhe des anrechenbaren Wohnungsaufwands wird mit höchstens 3,70 Euro/m² Nutzfläche begrenzt“
* **§ 4 Abs 2:** „dem Sockelbetrag, der mit 580 Euro festgelegt wird.“
* **§ 4 Abs 6:** „Für Bewilligungen mit Laufzeitbeginn im Jahr 2026 erhöht sich das gewichtete Haushaltseinkommen um 100 Euro“

## Geltungsbeginn

Gelesen: § 6 (Inkrafttreten 1. Jänner 2012, Außerkrafttreten der Verordnung 2009) und Art. 2 Artikel II (Übergangsrecht zu den
Novellen 2020 bis 2025). Für Bewilligungszeiträume, die 2026 beginnen, gilt die Fassung ab 1. Jänner 2026 (LGBl. Nr. 79/2025);
für Zeiträume vor 2026 gilt die Fassung LGBl. Nr. 109/2024, die hier nicht modelliert ist. Modelliert ist der Bewilligungszeitraum,
der im Jahr 2026 beginnt (Parameter `stichtag`); andere Jahre sind `nichtGeregelt`. Ab 1. Jänner 2027 gelten neue Gewichte und
Grenzen (künftige Fassungen laut RIS).

Lesarten (keine ausdrückliche Regel im Wortlaut):

* **Gewichtung (§ 4 Abs 3 Z 4 und 5):** Der Faktor erhöht sich um 0,5 für ein erheblich behindertes Kind (Z 4) und für eine
  Person mit Erwerbsminderung von mindestens 60 % in den Fällen der Z 5. Die Modellierung zählt jeden Fall einzeln (Lesart).
* **Pensionsbonus (§ 3 Abs 3):** Die Anhebung um einen Euro je m² erhöht den Höchstsatz von 3,70 auf 4,70 Euro je m²
  (Einpersonenhaushalt mit Eigenpension; Lesart).
* **Neuvermietung (§ 2 Abs 3a):** Geprüft wird der Aufwand vor der Deckelung nach § 3 Abs 3. Nach dem gedeckelten Wert wäre die
  Grenze nie erreicht. Die Grenze ist 7 Euro je m² bei Neuvermietungen vor dem 1. Jänner 2023 und 8 Euro danach (Eingabe
  `neuvermietungAb2023`). Die Fläche ist die tatsächliche Nutzfläche. Der Ausschluss wird vor der Untergrenze geprüft, weil er
  feststeht, sobald die Tatsachen da sind.
* **Negativer zumutbarer Aufwand (§ 4 Abs 1):** Der Text sagt nicht, ob der zumutbare Aufwand bei niedrigem Einkommen auf null
  gesetzt wird. Das Modell führt die Frage als Eingabe `untergrenze`: `.ja` setzt null, `.nein` rechnet den negativen Wert,
  `.offen` antwortet `nichtGeregelt`.

Nicht modelliert: § 1 (übrige Voraussetzungen nach §§ 23 ff. Oö. WFG 1993 außer § 23 Abs 4, Untermiete nach § 23 Abs 2a), § 2 Abs 4 (Dauer und Beginn),
§ 3 Abs 1 (Abzüge nach §§ 21 und 24 MRG, § 14 WGG, die Eingabe ist der bereits gekürzte Aufwand), § 3 Abs 4 (Nachweis),
§ 4 Abs 4 (Unterhalt und Waisenrenten, Eingabe ist das Haushaltseinkommen), § 4 Abs 5 (Studierende, Präsenzdiener: volle oder
halbe Wohnbeihilfe, nicht als Eingabe), § 5 (Änderung, Geburt, Todesfall), Art. 2 (Übergangsrecht für andere Jahre).
-/

-- Modultabelle: §§ 2 bis 4 Oö. Wohnbeihilfen-VO 2012 (Höhe, Sieben-Euro-Grenze, anrechenbarer und zumutbarer Aufwand) | `ausBetrag_bereich`, `hoehe`

namespace AustrianLawLean.OoeWBVO.Beihilfe

open AustrianLawLean.Grundlagen

/-- Angaben über den Haushalt. Alle Felder sind Pflichtfelder; keine Voreinstellung. -/
structure Haushalt where
  /-- Zahl der im Haushalt lebenden Personen, die Wohnbeihilfenwerberin oder Wohnbeihilfenwerber mitgezählt. -/
  personen : Nat
  /-- § 4 Abs 3 Z 4: Kinder, die im Sinn des § 8 FLAG 1967 erheblich behindert sind (je 0,5). -/
  erheblichBehinderteKinder : Nat
  /-- § 4 Abs 3 Z 5: Personen im Beruf mit mindestens 60 % Minderung der Erwerbsfähigkeit, und Ruheständler, bei denen die
      Minderung schon während der Berufsausübung festgestellt wurde (je 0,5). Eingabe, nur Personen, auf die das zutrifft. -/
  erwerbsgemindert : Nat
  /-- Jährliches Haushaltseinkommen in Euro (§ 4 Abs 1 und § 2 Z 11 und 12 Oö. WFG 1993). Eingabe. -/
  jahreseinkommen : Rat
  /-- Eigenpension aus einem eigenen Versicherungsverhältnis (§ 3 Abs 3, Pensionsbonus). Eingabe. -/
  eigenpension : Bool
  /-- § 23 Abs 4 Oö. WFG 1993: wahr, wenn jemand im Haushalt ein Einkommen über der Geringfügigkeitsgrenze erzielt oder eine Ausnahme
      greift (§ 23 Abs 6, § 24 Abs 3a, § 4 Abs 5 der Verordnung). -/
  mindesteinkommen : Bool

/-- Angaben über die Wohnung. Alle Felder sind Pflichtfelder. -/
structure Wohnung where
  /-- Tatsächliche Nutzfläche in Quadratmetern. Eingabe, muss größer als null sein. -/
  flaeche : Rat
  /-- Monatlicher Aufwand inkl. USt in Euro, ohne sonstige Zuschüsse, nach Abzug der Beträge nach §§ 21, 24 MRG oder
      § 14 Abs 1 Z 6 und 7 WGG (§ 3 Abs 1). Eingabe. -/
  aufwand : Rat
  /-- Neuvermietung im Sinn des § 2 Abs 3a. Eingabe. -/
  neuvermietung : Bool
  /-- Neuvermietung ab dem 1. Jänner 2023 (Grenze 8 Euro je m²; sonst 7 Euro). Eingabe. -/
  neuvermietungAb2023 : Bool
  /-- Wohnung einer gemeinnützigen Bauvereinigung (§ 2 Abs 3a, dann keine Grenze von 7 bzw. 8 Euro). Eingabe. -/
  gemeinnuetzig : Bool

/-- Ergebnis nach §§ 2 bis 4. Jeder Ausgang sagt, warum er so ausfällt. -/
inductive HoehenAusgang where
  /-- § 2 Abs 1 und 3: Wohnbeihilfe in Euro je Monat, auf 300 Euro begrenzt, mindestens 7 Euro. -/
  | leistung (euro : Rat)
  /-- § 2 Abs 2: Der Betrag erreicht nicht 7 Euro im Monat; dann wird nichts ausbezahlt. -/
  | unterSiebenEuro
  /-- § 2 Abs 3a: Neuvermietung ohne gemeinnützige Bauvereinigung über 7 bzw. 8 Euro je m²: die Förderung ist nicht zu gewähren. -/
  | neuvermietungZuHoch
  /-- § 23 Abs 4 Oö. WFG 1993: kein Einkommen über der Geringfügigkeitsgrenze und keine Ausnahme; die Wohnbeihilfe ist unzulässig. -/
  | keinMindesteinkommen
  /-- Der Verordnungstext sagt zu diesem Fall nichts, oder das Jahr des Laufzeitbeginns ist nicht 2026. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 4 Abs 3: Gewichtungsfaktor in Hundertstel. Z 1: ein Haushalt 244, Z 2: zwei Personen 384, Z 3: jede weitere Person
    +80; Z 4 und 5: je 50. Aufrufer müssen `personen ≥ 1` prüfen. -/
def gewichtHundertstel (h : Haushalt) : Nat :=
  (if h.personen = 1 then 244 else if h.personen = 2 then 384 else 384 + 80 * (h.personen - 2))
    + 50 * (h.erheblichBehinderteKinder + h.erwerbsgemindert)

/-- § 4 Abs 2 und 6: gewichtetes Haushaltseinkommen in Euro (Fassung 2026): Faktor mal Sockelbetrag 580 Euro, zuzüglich des
    Teuerungsfreibetrags von 100 Euro. `none` ohne Person im Haushalt. -/
def gewichtet (h : Haushalt) : Option Rat :=
  if h.personen = 0 then none
  else some ((gewichtHundertstel h : Rat) / 100 * 580 + 100)

/-- § 4 Abs 1: zumutbarer Wohnungsaufwand = ein Zwölftel des jährlichen Haushaltseinkommens minus das gewichtete. Ist er negativ,
    entscheidet `untergrenze` (Eingabe, Lesart im Kopf): `.ja` setzt null, `.nein` rechnet den negativen Wert, `.offen` gibt `none`. -/
def zumutbar (untergrenze : Grundlagen.Wertung.Wertung) (h : Haushalt) : Option Rat :=
  match gewichtet h with
  | none => none
  | some g =>
    let z := h.jahreseinkommen / 12 - g
    if 0 ≤ z then some z
    else match untergrenze with
      | .ja => some 0
      | .nein => some z
      | .offen => none

/-- § 3 Abs 1 und 3: anrechenbarer Wohnungsaufwand in Euro. Die angemessene Nutzfläche ist 45 m² für eine Person und 15 m² für jede
    weitere; zählt wird die tatsächliche Fläche, wenn sie kleiner ist. Der Satz ist 3,70 Euro je m², bei einem
    Einpersonenhaushalt mit Eigenpension 4,70 Euro je m² (Lesart). -/
def anrechenbar (h : Haushalt) (w : Wohnung) : Option Rat :=
  if h.personen = 0 then none
  else
    let angemessen : Rat := 45 + 15 * ((h.personen - 1 : Nat) : Rat)
    let zaehl : Rat := if w.flaeche ≤ angemessen then w.flaeche else angemessen
    let satz : Rat := if h.personen = 1 ∧ h.eigenpension = true then 47 / 10 else 37 / 10
    let deckel : Rat := satz * zaehl
    some (if w.aufwand ≤ deckel then w.aufwand else deckel)

/-- § 2 Abs 2 und 3: aus dem Betrag vor Begrenzung (Euro je Monat) wird die Leistung: höchstens 300 Euro, und nichts, wenn er unter
    7 Euro liegt. -/
def ausBetrag (roh : Rat) : HoehenAusgang :=
  let betrag : Rat := if roh ≤ 300 then roh else 300
  if betrag < 7 then .unterSiebenEuro else .leistung betrag

/-- § 2 Abs 1 bis 3: Höhe der Wohnbeihilfe für einen Bewilligungszeitraum, der im Jahr 2026 beginnt. Reihenfolge: nicht geregelt
    (Jahr, Personen, Fläche), dann das Mindesteinkommen, dann der Ausschluss bei Neuvermietung (feststehend, vor der Untergrenze), dann Höhe (Aufwand minus
    zumutbarer Aufwand) und die Grenzen. -/
def hoehe (stichtag : Grundlagen.Datum) (untergrenze : Grundlagen.Wertung.Wertung) (h : Haushalt) (w : Wohnung) : HoehenAusgang :=
  if stichtag.jahr ≠ 2026 ∨ h.personen = 0 ∨ w.flaeche ≤ 0 then .nichtGeregelt
  else if h.mindesteinkommen = false then .keinMindesteinkommen
  else if w.neuvermietung = true ∧ w.gemeinnuetzig = false ∧
      w.aufwand / w.flaeche > (if w.neuvermietungAb2023 = true then 8 else 7) then .neuvermietungZuHoch
  else
    match zumutbar untergrenze h, anrechenbar h w with
    | some z, some a => ausBetrag (a - z)
    | _, _ => .nichtGeregelt

/-- Satz: Eine geleistete Wohnbeihilfe liegt zwischen 7 und 300 Euro im Monat. Das ist der Teil des Gesetzes, der die Grenzen
    tatsächlich setzt; der Satz folgt nicht aus der Definition allein, weil erst der Vergleich die Fälle trennt. -/
theorem ausBetrag_bereich (roh x : Rat) (hx : ausBetrag roh = .leistung x) : 7 ≤ x ∧ x ≤ 300 := by
  unfold ausBetrag at hx
  by_cases h7 : (if roh ≤ 300 then roh else 300) < 7
  · simp only [h7, ↓reduceIte] at hx
    cases hx
  · simp only [h7, ↓reduceIte] at hx
    cases hx
    exact ⟨Rat.not_lt.mp h7, by split <;> simp_all⟩

/-- Beispiel (Alleinlebende, 24.000 Euro im Jahr, 40 m², 450 Euro Aufwand): der zumutbare Aufwand übersteigt den angerechneten,
    also keine Auszahlung. -/
example : hoehe ⟨2026, 1, 1⟩ .offen
    { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 24000, eigenpension := false, mindesteinkommen := true }
    { flaeche := 40, aufwand := 450, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .unterSiebenEuro := by
  decide +kernel

/-- Beispiel: Alleinlebende mit 12.000 Euro im Jahr, 45 m², 600 Euro Aufwand. Die Untergrenze entscheidet: bei `.offen` nicht
    geregelt, bei `.ja` (null) gilt der volle Höchstbetrag von 3,70 Euro je m². -/
example : hoehe ⟨2026, 1, 1⟩ .offen
    { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 12000, eigenpension := false, mindesteinkommen := true }
    { flaeche := 45, aufwand := 600, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .nichtGeregelt := by
  decide +kernel

example : hoehe ⟨2026, 1, 1⟩ .ja
    { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 12000, eigenpension := false, mindesteinkommen := true }
    { flaeche := 45, aufwand := 600, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .leistung (16650 / 100) := by
  decide +kernel

/-- Beispiel: Dreipersonenhaushalt, 36.000 Euro im Jahr, 80 m²: Die Angemessenheit ist 75 m², der Höchstsatz 277,50 Euro. -/
example : hoehe ⟨2026, 1, 1⟩ .offen
    { personen := 3, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 36000, eigenpension := false, mindesteinkommen := true }
    { flaeche := 80, aufwand := 1000, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .leistung (6870 / 100) := by
  decide +kernel

/-- Beispiel: Vierpersonenhaushalt ohne Einkommen, für den eine Ausnahme vom Mindesteinkommen greift (etwa § 23 Abs 6 Z 1):
    der Höchstbetrag von 300 Euro greift. -/
example : hoehe ⟨2026, 1, 1⟩ .ja
    { personen := 4, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 0, eigenpension := false, mindesteinkommen := true }
    { flaeche := 90, aufwand := 1000, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .leistung 300 := by
  decide +kernel

/-- Beispiel: derselbe Haushalt ohne Ausnahme: unzulässig (§ 23 Abs 4). -/
example : hoehe ⟨2026, 1, 1⟩ .ja
    { personen := 4, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 0, eigenpension := false,
      mindesteinkommen := false }
    { flaeche := 90, aufwand := 1000, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .keinMindesteinkommen := by
  decide +kernel

/-- Beispiel: Neuvermietung über 8 Euro je m² ohne gemeinnützige Bauvereinigung: nein. -/
example : hoehe ⟨2026, 1, 1⟩ .ja
    { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 12000, eigenpension := false, mindesteinkommen := true }
    { flaeche := 45, aufwand := 600, neuvermietung := true, gemeinnuetzig := false, neuvermietungAb2023 := false } = .neuvermietungZuHoch := by
  decide +kernel

/-- Grenze von 7 Euro: 6,99 Euro werden nicht ausbezahlt, 7 Euro schon. -/
example : ausBetrag (699 / 100) = .unterSiebenEuro := by decide +kernel
example : ausBetrag 7 = .leistung 7 := by decide +kernel

/-- Jahr 2027: Die Fassung von 2026 gilt nicht, das Modell schweigt. -/
example : hoehe ⟨2027, 1, 1⟩ .ja
    { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 12000, eigenpension := false, mindesteinkommen := true }
    { flaeche := 45, aufwand := 600, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .nichtGeregelt := by
  decide +kernel

/-- Grenzfall vor dem Geltungsbeginn: Ein Bewilligungszeitraum, der am letzten Tag von 2025 beginnt, fällt nicht unter diese Fassung. -/
example : hoehe ⟨2025, 12, 31⟩ .ja
    { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 12000, eigenpension := false, mindesteinkommen := true }
    { flaeche := 45, aufwand := 600, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .nichtGeregelt := by
  decide +kernel

/-- Grenze 7 Euro je m² vor 2023: 300 Euro Aufwand auf 40 m² (7,50 Euro je m²) sind bei Neuvermietung vor 2023 zu viel. -/
example : hoehe ⟨2026, 1, 1⟩ .ja
    { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 12000, eigenpension := false, mindesteinkommen := true }
    { flaeche := 40, aufwand := 300, neuvermietung := true, gemeinnuetzig := false, neuvermietungAb2023 := false } = .neuvermietungZuHoch := by
  decide +kernel

/-- Ab 2023 gilt 8 Euro je m²: derselbe Aufwand von 7,50 Euro je m² ist zulässig. -/
example : hoehe ⟨2026, 1, 1⟩ .ja
    { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 12000, eigenpension := false, mindesteinkommen := true }
    { flaeche := 40, aufwand := 300, neuvermietung := true, gemeinnuetzig := false, neuvermietungAb2023 := true } = .leistung 148 := by
  decide +kernel

end AustrianLawLean.OoeWBVO.Beihilfe
