import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Wohnbeihilfen-Verordnung 2012: Höhe der Wohnbeihilfe (§§ 2 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Wohnbeihilfen-Verordnung 2012 (LGBl. Nr. 107/2011), Gesetzesnummer `20000661`,
Stand 29. Dezember 2026. Dokumentnummern: § 2 `LOO40024265` (ab 1. August 2023), § 3 `LOO40024502` (ab 1. Jänner 2024),
§ 4 `LOO40026448` (ab 1. Jänner 2026), Art. 2 (Übergangsrecht, ab 1. Jänner 2026).

Fassung ab 1. Jänner 2027: Oö. LGBl. Nr. 88/2026 (ausgegeben am 1. Dezember 2026); im RIS schon als künftige Fassung:
§ 2 `LOO40027153`, § 3 `LOO40027154`, § 4 `LOO40027155`. Art. II des LGBl.: Auf Ansuchen, deren Bewilligungszeitraum vor dem
1. Jänner 2027 beginnt, ist die Fassung LGBl. Nr. 79/2025 anzuwenden. Der Parameter `stichtag` ist der Beginn des
Bewilligungszeitraums: 2026 die alte, 2027 die neue Fassung; andere Jahre sind `nichtGeregelt` (für 2028 gibt es den
Teuerungsfreibetrag noch nicht, frühere Fassungen sind nicht modelliert).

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
* **§ 4 Abs 5:** „eine um 50 % verminderte Wohnbeihilfe gewährt werden“
* **LGBl. Nr. 88/2026 (neuer § 3 Abs 3):** „für einen Einpersonenhaushalt höchstens 50 m², für einen Zweipersonenhaushalt höchstens 70 m²“
* **LGBl. Nr. 88/2026 (neuer § 4 Abs 3 Z 1):** „bei einem Einpersonenhaushalt beträgt der Gewichtungsfaktor 2,48“
* **§ 4 Abs 6:** „Für Bewilligungen mit Laufzeitbeginn im Jahr 2026 erhöht sich das gewichtete Haushaltseinkommen um 100 Euro“

## Geltungsbeginn

Gelesen: § 6 (Inkrafttreten 1. Jänner 2012, Außerkrafttreten der Verordnung 2009), Art. 2 Artikel II (Übergangsrecht zu den
Novellen 2020 bis 2025) und Art. II LGBl. Nr. 88/2026. Für Bewilligungszeiträume, die 2026 beginnen, gilt die Fassung ab
1. Jänner 2026 (LGBl. Nr. 79/2025), für Zeiträume, die 2027 beginnen, die Fassung LGBl. Nr. 88/2026; für Zeiträume vor 2026 gilt
die Fassung LGBl. Nr. 109/2024, die hier nicht modelliert ist. Laufende Zeiträume bleiben beim alten Recht.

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
  `.offen` gibt den sicheren Teil aus (`mindestens`), wenn beide Lesarten eine Zahlung ergeben. Ab 2027 entfällt der Höchstbetrag
  von 300 Euro; nach der Lesart ohne Untergrenze kann der Betrag dann den Aufwand übersteigen (keine weitere Grenze im Text).
* **Halbe Beihilfe (§ 4 Abs 5):** Für Studierende ohne Studienbeihilfe sowie Schülerinnen und Schüler wird erst begrenzt
  (§ 2 Abs 3, bis 2026), dann halbiert; die Sieben-Euro-Grenze (§ 2 Abs 2) gilt für den halben Betrag. Ein Halbieren vor dem
  Höchstbetrag ergäbe bei hohen Beträgen mehr. Der Text sagt ‚kann‘; das Modell rechnet den Betrag, der dann gewährt werden kann.

Nicht modelliert: § 1 (übrige Voraussetzungen nach §§ 23 ff. Oö. WFG 1993 außer § 23 Abs 4, Untermiete nach § 23 Abs 2a), § 2 Abs 4 (Dauer und Beginn),
§ 3 Abs 1 (Abzüge nach §§ 21 und 24 MRG, § 14 WGG, die Eingabe ist der bereits gekürzte Aufwand), § 3 Abs 4 (Nachweis),
§ 4 Abs 4 (Unterhalt und Waisenrenten, ab 2027 neu gefasst; Eingabe ist das Haushaltseinkommen), § 4 Abs 5 Satz 1 (volle
Wohnbeihilfe für Studierende mit Studienbeihilfe, Berufsausbildung, Präsenz- und Zivildienst: ‚kann‘), § 5 (Änderung, Geburt,
Todesfall; Abs 3 ab 2027 neu), Art. 2 (Übergangsrecht für andere Jahre).

Stellen ohne Modell:

@nicht-modelliert 20000661/p2/abs3/satz2, 20000661/p2/abs3/satz3, 20000661/p2/abs3a/satz3, 20000661/p2/abs3a/satz4: Anmerkungen zu Änderungen.
@nicht-modelliert 20000661/p2/abs3a/satz2: Begriff der Neuvermietung: als Eingabe `neuvermietung` geführt.
@nicht-modelliert 20000661/p2/abs4: Zuerkennung höchstens ein Jahr, frühester Beginn und rückwirkend höchstens drei Monate: noch nicht gerechnet.
@nicht-modelliert 20000661/p3/abs2: Entfallen.
@nicht-modelliert 20000661/p3/abs4: Nachweis des Mietverhältnisses: Unterlagen zum Antrag, ohne Wirkung auf die Höhe.
@nicht-modelliert 20000661/p4/abs4: Unterhalt und Waisenrenten beim Einkommen: das Haushaltseinkommen ist eine Eingabe.
@nicht-modelliert 20000661/p4/abs5/satz1, 20000661/p4/abs5/satz3, 20000661/p4/abs5/satz4: Volle Wohnbeihilfe (kann) für Studierende mit Studienbeihilfe, Berufsausbildung, Präsenz- und Zivildienst: der gerechnete Betrag; Anmerkungen.

Stellen ohne Modell:

@nicht-modelliert 10000366/p23/abs1, 10000366/p23/abs2, 10000366/p23/abs2a, 10000366/p23/abs3: Voraussetzungen der Förderung (unzumutbare Belastung, Wohnbedürfnis, Zuschüsse, Darlehen, Mietverhältnis, Untermiete): nicht geprüft, in den Fragen als übrige Voraussetzungen genannt.
@nicht-modelliert 10000366/p23/abs5: Unterhalt beim Einkommen: das Haushaltseinkommen ist eine Eingabe.
@nicht-modelliert 10000366/p23/abs6: Ausnahmen vom Mindesteinkommen: in der Eingabe `mindesteinkommen` zusammengefasst.

Mutation (`tools/mutiere.py`): Überlebende sind gleichwertig (`≤` statt `<` bei Fläche und Deckel; `personen = 1` statt `= 2`
im zweiten Zweig der Gewichtung ergibt für zwei Personen denselben Wert).

-/

-- Modultabelle: §§ 2 bis 4 Oö. Wohnbeihilfen-VO 2012 (Höhe, Sieben-Euro-Grenze, anrechenbarer und zumutbarer Aufwand) | `ausBetrag_bereich`, `hoehe`

namespace AustrianLawLean.OoeWBVO.Beihilfe

/-! ## Hinweis

Geprüft ist nur die Höhe und das Mindesteinkommen. Dieses ist eine Angabe: Entweder Sie selbst oder Ehegatte, eingetragene
Partnerin oder eingetragener Partner, Lebensgefährtin oder Lebensgefährte oder ein Kind, das mit Ihnen im gemeinsamen
Haushalt lebt, verdient über der Geringfügigkeitsgrenze, oder eine Ausnahme gilt. Andere Mitbewohner zählen nicht. Die
übrigen Voraussetzungen (zum Beispiel Mietvertrag und dauerndes Wohnen) sind nicht geprüft. Maßgeblich ist, in welchem Jahr
Ihr Bewilligungszeitraum beginnt: 2026 gelten die alten, 2027 die neuen Werte; für 2028 und später gibt es noch keine Antwort.
-/

open AustrianLawLean.Grundlagen

/-- Angaben über den Haushalt. Alle Felder sind Pflichtfelder; keine Voreinstellung.

    @key 10000366/p23/abs4 -/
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
  /-- § 4 Abs 5 Satz 2: Studierende ohne Studienbeihilfe oder Schülerin beziehungsweise Schüler an Allgemeinbildenden oder
      Berufsbildenden Höheren Schulen (um 50 % verminderte Wohnbeihilfe). Eingabe. -/
  halbeBeihilfe : Bool
  /-- § 23 Abs 4 Oö. WFG 1993: wahr, wenn der Förderungswerber oder ein im gemeinsamen Haushalt lebender Ehegatte, eingetragener
      Partner, Lebensgefährte oder im gemeinsamen Haushalt lebendes Kind ein Einkommen über der Geringfügigkeitsgrenze erzielt,
      oder eine Ausnahme greift (§ 23 Abs 6, § 24 Abs 3a, § 4 Abs 5 der Verordnung). Andere Mitbewohner zählen nicht. -/
  mindesteinkommen : Bool

/-- Angaben über die Wohnung. Alle Felder sind Pflichtfelder. -/
structure Wohnung where
  /-- Tatsächliche Nutzfläche in Quadratmetern. Eingabe, muss größer als null sein. -/
  flaeche : Rat
  /-- Monatlicher Aufwand inkl. USt in Euro, ohne sonstige Zuschüsse, nach Abzug der Beträge nach §§ 21, 24 MRG oder
      § 14 Abs 1 Z 6 und 7 WGG (§ 3 Abs 1). Eingabe. -/
  aufwand : Rat
  /-- Neuvermietung im Sinn des § 2 Abs 3a (ab 2027: Abs 3). Eingabe. -/
  neuvermietung : Bool
  /-- Neuvermietung ab dem 1. Jänner 2023 (Grenze 8 Euro je m²; sonst 7 Euro). Eingabe. -/
  neuvermietungAb2023 : Bool
  /-- Wohnung einer gemeinnützigen Bauvereinigung (dann keine Grenze von 7 bzw. 8 Euro). Eingabe. -/
  gemeinnuetzig : Bool

/-- Ergebnis nach §§ 2 bis 4. Jeder Ausgang sagt, warum er so ausfällt. -/
inductive HoehenAusgang where
  /-- § 2 Abs 1: Wohnbeihilfe in Euro je Monat, mindestens 7 Euro, bis 2026 auf 300 Euro begrenzt. -/
  | leistung (euro : Rat)
  /-- Mindestens dieser Betrag; ob es mehr ist, hängt von der offenen Untergrenze des zumutbaren Aufwands ab. -/
  | mindestens (euro : Rat)
  /-- § 2 Abs 2: Der Betrag erreicht nicht 7 Euro im Monat; dann wird nichts ausbezahlt. -/
  | unterSiebenEuro
  /-- § 2 Abs 3a (ab 2027: Abs 3): Neuvermietung ohne gemeinnützige Bauvereinigung über 7 bzw. 8 Euro je m². -/
  | neuvermietungZuHoch
  /-- § 23 Abs 4 Oö. WFG 1993: kein Einkommen über der Geringfügigkeitsgrenze und keine Ausnahme; unzulässig. -/
  | keinMindesteinkommen
  /-- Keine Antwort: Laufzeitbeginn nicht 2026 oder 2027, unmögliche Angaben, oder offen, ob überhaupt etwas ausbezahlt wird. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Werte eines Jahres: Gewichtung (§ 4 Abs 3 Z 1 und 2 in Hundertstel), angemessene Fläche (§ 3 Abs 3) und Höchstbetrag
    (§ 2 Abs 3, ab 2027 keiner). -/
structure Jahreswerte where
  gewichtEins : Nat
  gewichtZwei : Nat
  /-- angemessene Nutzfläche in m² nach der Personenzahl -/
  angemessen : Nat → Nat
  hoechstbetrag : Option Rat

/-- Fassung 2026: 2,44 und 3,84; 45 m² und 15 m² je weitere Person; höchstens 300 Euro. -/
def werte2026 : Jahreswerte := ⟨244, 384, fun n => 45 + 15 * (n - 1), some 300⟩

/-- Fassung 2027 (LGBl. Nr. 88/2026): 2,48 und 3,91; 50, 70, 85 und ab vier Personen 95 m²; kein Höchstbetrag. -/
def werte2027 : Jahreswerte :=
  ⟨248, 391, fun n => if n = 1 then 50 else if n = 2 then 70 else if n = 3 then 85 else 95, none⟩

/-- Datumsweiche nach dem Jahr, in dem der Bewilligungszeitraum beginnt (Art. II LGBl. Nr. 88/2026). -/
def werte (stichtag : Grundlagen.Datum) : Option Jahreswerte :=
  if stichtag.jahr = 2026 then some werte2026 else if stichtag.jahr = 2027 then some werte2027 else none

/-- § 4 Abs 3: Gewichtungsfaktor in Hundertstel. Jede weitere Person +80; Z 4 und 5: je 50. Aufrufer müssen `personen ≥ 1` prüfen.

    @key 20000661/p4/abs3 -/
def gewichtHundertstel (w : Jahreswerte) (h : Haushalt) : Nat :=
  (if h.personen = 1 then w.gewichtEins else if h.personen = 2 then w.gewichtZwei else w.gewichtZwei + 80 * (h.personen - 2))
    + 50 * (h.erheblichBehinderteKinder + h.erwerbsgemindert)

/-- § 4 Abs 2 und 6: gewichtetes Haushaltseinkommen in Euro: Faktor mal Sockelbetrag 580 Euro, zuzüglich des
    Teuerungsfreibetrags von 100 Euro (Laufzeitbeginn 2026 bzw. 2027).

    @key 20000661/p4/abs2, 20000661/p4/abs6 -/
def gewichtet (w : Jahreswerte) (h : Haushalt) : Rat :=
  (gewichtHundertstel w h : Rat) / 100 * 580 + 100

/-- § 4 Abs 1: zumutbarer Wohnungsaufwand = ein Zwölftel des jährlichen Haushaltseinkommens minus das gewichtete. Ist er negativ,
    entscheidet `untergrenze` (Eingabe, Lesart im Kopf): `.ja` setzt null, `.nein` rechnet den negativen Wert, `.offen` gibt `none`.

    @key 20000661/p4/abs1 -/
def zumutbar (w : Jahreswerte) (untergrenze : Grundlagen.Wertung.Wertung) (h : Haushalt) : Option Rat :=
  let z := h.jahreseinkommen / 12 - gewichtet w h
  if 0 ≤ z then some z
  else match untergrenze with
    | .ja => some 0
    | .nein => some z
    | .offen => none

/-- § 3 Abs 1 und 3: anrechenbarer Wohnungsaufwand in Euro. Gezählt wird die tatsächliche Fläche, wenn sie kleiner als die
    angemessene ist. Der Satz ist 3,70 Euro je m², bei einem Einpersonenhaushalt mit Eigenpension 4,70 Euro je m² (Lesart).

    @key 20000661/p3/abs1, 20000661/p3/abs3 -/
def anrechenbar (j : Jahreswerte) (h : Haushalt) (w : Wohnung) : Rat :=
  let angemessen : Rat := (j.angemessen h.personen : Rat)
  let zaehl : Rat := if w.flaeche ≤ angemessen then w.flaeche else angemessen
  let satz : Rat := if h.personen = 1 ∧ h.eigenpension = true then 47 / 10 else 37 / 10
  let deckel : Rat := satz * zaehl
  if w.aufwand ≤ deckel then w.aufwand else deckel

/-- § 2 Abs 2: Mindestbetrag je Monat in Cent; darunter wird nichts ausbezahlt. -/
def mindestCent : Nat := 700

/-- § 2 Abs 2 und 3 und § 4 Abs 5: aus dem Betrag vor Begrenzung wird die Leistung: höchstens der Höchstbetrag (falls es einen
    gibt), bei halber Beihilfe die Hälfte davon, und nichts, wenn er unter 7 Euro liegt.

    @key 20000661/p2/abs2, 20000661/p2/abs3/satz1, 20000661/p4/abs5/satz2 -/
def ausBetrag (hoechst : Option Rat) (halb : Bool) (roh : Rat) : HoehenAusgang :=
  let begrenzt : Rat := match hoechst with
    | some m => if roh ≤ m then roh else m
    | none => roh
  let betrag : Rat := if halb then begrenzt / 2 else begrenzt
  if betrag < (mindestCent : Rat) / 100 then .unterSiebenEuro else .leistung betrag

/-- Offene Untergrenze: gleiches Ergebnis beider Lesarten wird ausgegeben, sonst der sichere Teil (Lesart mit null). -/
def beide (hoechst : Option Rat) (halb : Bool) (nullAufwand negativ : Rat) : HoehenAusgang :=
  let tief := ausBetrag hoechst halb nullAufwand
  if tief = ausBetrag hoechst halb negativ then tief
  else match tief with
    | .leistung x => .mindestens x
    | _ => .nichtGeregelt

/-- Unmögliche Angaben. -/
def unmoeglich (h : Haushalt) (w : Wohnung) : Bool :=
  decide (h.personen = 0 ∨ w.flaeche ≤ 0 ∨ w.aufwand < 0 ∨ h.jahreseinkommen < 0)

/-- § 2: Höhe der Wohnbeihilfe für einen Bewilligungszeitraum, der in `stichtag.jahr` beginnt. Reihenfolge: keine Antwort (Jahr,
    Angaben), dann das Mindesteinkommen, dann der Ausschluss bei Neuvermietung (feststehend, vor der Untergrenze), dann Höhe
    (Aufwand minus zumutbarer Aufwand) und die Grenzen.

    @key 20000661/p2/abs1, 20000661/p2/abs3a/satz1 -/
def hoehe (stichtag : Grundlagen.Datum) (untergrenze : Grundlagen.Wertung.Wertung) (h : Haushalt) (w : Wohnung) : HoehenAusgang :=
  match werte stichtag with
  | none => .nichtGeregelt
  | some j =>
    if unmoeglich h w then .nichtGeregelt
    else if h.mindesteinkommen = false then .keinMindesteinkommen
    else if w.neuvermietung = true ∧ w.gemeinnuetzig = false ∧
        w.aufwand / w.flaeche > (if w.neuvermietungAb2023 = true then 8 else 7) then .neuvermietungZuHoch
    else
      match zumutbar j untergrenze h with
      | some z => ausBetrag j.hoechstbetrag h.halbeBeihilfe (anrechenbar j h w - z)
      | none =>
        beide j.hoechstbetrag h.halbeBeihilfe (anrechenbar j h w)
          (anrechenbar j h w - (h.jahreseinkommen / 12 - gewichtet j h))

/-- Satz: Eine geleistete Wohnbeihilfe der Fassung 2026 (nicht halbiert) liegt zwischen 7 und 300 Euro im Monat. -/
theorem ausBetrag_bereich (roh x : Rat) (hx : ausBetrag (some 300) false roh = .leistung x) : 7 ≤ x ∧ x ≤ 300 := by
  unfold ausBetrag at hx
  have h700 : (mindestCent : Rat) / 100 = 7 := by decide +kernel
  rw [h700] at hx
  by_cases h7 : (if roh ≤ 300 then roh else 300) < 7
  · simp only [Bool.false_eq_true, h7, ↓reduceIte] at hx
    cases hx
  · simp only [Bool.false_eq_true, h7, ↓reduceIte] at hx
    cases hx
    exact ⟨Rat.not_lt.mp h7, by split <;> simp_all⟩

/-- Alleinlebende Person, 40 m², 450 Euro, 24.000 Euro im Jahr. -/
def musterHaushalt : Haushalt :=
  { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 24000, eigenpension := false,
    halbeBeihilfe := false, mindesteinkommen := true }

/-- Die Wohnung dazu. -/
def musterWohnung : Wohnung :=
  { flaeche := 40, aufwand := 450, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false }

/-- Beispiel: der zumutbare Aufwand übersteigt den angerechneten, in beiden Jahren keine Auszahlung. -/
example : hoehe ⟨2026, 1, 1⟩ .offen musterHaushalt musterWohnung = .unterSiebenEuro := by decide +kernel
example : hoehe ⟨2027, 1, 1⟩ .offen musterHaushalt musterWohnung = .unterSiebenEuro := by decide +kernel

/-- Beispiel: 12.000 Euro im Jahr, 45 m², 600 Euro. Die Untergrenze entscheidet die Höhe: bei `.offen` sicher 166,50 Euro, bei
    `.ja` genau das, bei `.nein` 2026 der Höchstbetrag von 300 Euro. -/
example : hoehe ⟨2026, 1, 1⟩ .offen { musterHaushalt with jahreseinkommen := 12000 } { musterWohnung with flaeche := 45, aufwand := 600 }
    = .mindestens (16650 / 100) := by decide +kernel
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with jahreseinkommen := 12000 } { musterWohnung with flaeche := 45, aufwand := 600 }
    = .leistung (16650 / 100) := by decide +kernel
example : hoehe ⟨2026, 1, 1⟩ .nein { musterHaushalt with jahreseinkommen := 12000 } { musterWohnung with flaeche := 45, aufwand := 600 }
    = .leistung 300 := by decide +kernel
/-- Bei offener Untergrenze und gleichem Ergebnis beider Lesarten (beide am Höchstbetrag) wird dieses ausgegeben. -/
example : hoehe ⟨2026, 1, 1⟩ .offen { musterHaushalt with personen := 6, jahreseinkommen := 0 }
    { musterWohnung with flaeche := 120, aufwand := 500 } = .leistung 300 := by decide +kernel
/-- 2027 ohne Höchstbetrag: die Lesarten gehen auseinander, sicher sind 185 Euro (50 m² mal 3,70 Euro). -/
example : hoehe ⟨2027, 1, 1⟩ .offen { musterHaushalt with jahreseinkommen := 12000 }
    { musterWohnung with flaeche := 55, aufwand := 600 } = .mindestens 185 := by decide +kernel

/-- Beispiel: Dreipersonenhaushalt, 36.000 Euro, 80 m²: 2026 sind 75 m² angemessen (277,50 Euro), 2027 sind es 85 m². -/
example : hoehe ⟨2026, 1, 1⟩ .offen { musterHaushalt with personen := 3, jahreseinkommen := 36000 }
    { musterWohnung with flaeche := 80, aufwand := 1000 } = .leistung (6870 / 100) := by decide +kernel
example : hoehe ⟨2027, 1, 1⟩ .offen { musterHaushalt with personen := 3, jahreseinkommen := 36000 }
    { musterWohnung with flaeche := 80, aufwand := 1000 } = .leistung (12780 / 100) := by decide +kernel
/-- Beispiel: Zweipersonenhaushalt und Vierpersonenhaushalt (angemessen 70 und 95 m² ab 2027). -/
example : anrechenbar werte2027 { musterHaushalt with personen := 2 } { musterWohnung with flaeche := 100, aufwand := 1000 } = 259 := by
  decide +kernel
example : anrechenbar werte2027 { musterHaushalt with personen := 5 } { musterWohnung with flaeche := 100, aufwand := 1000 }
    = 3515 / 10 := by decide +kernel
example : anrechenbar werte2027 { musterHaushalt with eigenpension := true } { musterWohnung with flaeche := 100, aufwand := 1000 }
    = 235 := by decide +kernel

/-- Beispiel: Vierpersonenhaushalt ohne Einkommen, für den eine Ausnahme vom Mindesteinkommen greift (etwa § 23 Abs 6 Z 1):
    2026 der Höchstbetrag von 300 Euro. -/
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with personen := 4, jahreseinkommen := 0 }
    { musterWohnung with flaeche := 90, aufwand := 1000 } = .leistung 300 := by decide +kernel
/-- 2027 ohne Höchstbetrag: 90 m² mal 3,70 Euro. -/
example : hoehe ⟨2027, 1, 1⟩ .ja { musterHaushalt with personen := 4, jahreseinkommen := 0 }
    { musterWohnung with flaeche := 90, aufwand := 1000 } = .leistung 333 := by decide +kernel

/-- Beispiel: derselbe Haushalt ohne Ausnahme: unzulässig (§ 23 Abs 4). -/
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with personen := 4, jahreseinkommen := 0, mindesteinkommen := false }
    { musterWohnung with flaeche := 90, aufwand := 1000 } = .keinMindesteinkommen := by decide +kernel

/-- Beispiel § 4 Abs 5: die halbe Beihilfe (2026: 300 Euro Höchstbetrag, dann halbiert), und halb weniger als 7 Euro wird
    nicht ausbezahlt. -/
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with personen := 4, jahreseinkommen := 0, halbeBeihilfe := true }
    { musterWohnung with flaeche := 90, aufwand := 1000 } = .leistung 150 := by decide +kernel
example : ausBetrag (some 300) true 600 = .leistung 150 := by decide +kernel
example : ausBetrag none true 13 = .unterSiebenEuro := by decide +kernel
example : ausBetrag none true 14 = .leistung 7 := by decide +kernel

/-- Beispiel: Neuvermietung über 8 Euro je m² ohne gemeinnützige Bauvereinigung: nein. Die Grenze gilt in beiden Jahren. -/
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with jahreseinkommen := 12000 }
    { musterWohnung with flaeche := 45, aufwand := 600, neuvermietung := true } = .neuvermietungZuHoch := by decide +kernel
example : hoehe ⟨2027, 1, 1⟩ .ja { musterHaushalt with jahreseinkommen := 12000 }
    { musterWohnung with flaeche := 45, aufwand := 600, neuvermietung := true } = .neuvermietungZuHoch := by decide +kernel

/-- Grenze von 7 Euro: 6,99 Euro werden nicht ausbezahlt, 7 Euro schon. -/
example : ausBetrag (some 300) false (699 / 100) = .unterSiebenEuro := by decide +kernel
example : ausBetrag (some 300) false 7 = .leistung 7 := by decide +kernel

/-- Datumsweiche: 2025 und 2028 keine Antwort, 31. Dezember 2026 alt, 1. Jänner 2027 neu. -/
example : hoehe ⟨2025, 12, 31⟩ .ja musterHaushalt musterWohnung = .nichtGeregelt := by decide +kernel
example : hoehe ⟨2028, 1, 1⟩ .ja musterHaushalt musterWohnung = .nichtGeregelt := by decide +kernel
example : hoehe ⟨2026, 12, 31⟩ .ja { musterHaushalt with personen := 4, jahreseinkommen := 0 }
    { musterWohnung with flaeche := 90, aufwand := 1000 } = .leistung 300 := by decide +kernel

/-- Unmögliche Angaben. -/
example : hoehe ⟨2026, 1, 1⟩ .ja musterHaushalt { musterWohnung with aufwand := -1 } = .nichtGeregelt := by decide +kernel
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with jahreseinkommen := -1 } musterWohnung = .nichtGeregelt := by decide +kernel
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with personen := 0 } musterWohnung = .nichtGeregelt := by decide +kernel
example : hoehe ⟨2026, 1, 1⟩ .ja musterHaushalt { musterWohnung with flaeche := 0 } = .nichtGeregelt := by decide +kernel

/-- Grenze 7 Euro je m² vor 2023: 300 Euro auf 40 m² (7,50 Euro je m²) sind bei Neuvermietung vor 2023 zu viel, ab 2023 zulässig. -/
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with jahreseinkommen := 12000 }
    { musterWohnung with aufwand := 300, neuvermietung := true } = .neuvermietungZuHoch := by decide +kernel
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with jahreseinkommen := 12000 }
    { musterWohnung with aufwand := 300, neuvermietung := true, neuvermietungAb2023 := true } = .leistung 148 := by decide +kernel

/-- Gewichtung und angemessene Fläche beider Fassungen. -/
example : gewichtHundertstel werte2026 musterHaushalt = 244 ∧ gewichtHundertstel werte2027 musterHaushalt = 248 ∧
    gewichtHundertstel werte2026 { musterHaushalt with personen := 2 } = 384 ∧
    gewichtHundertstel werte2027 { musterHaushalt with personen := 2 } = 391 ∧
    gewichtHundertstel werte2026 { musterHaushalt with personen := 3, erheblichBehinderteKinder := 2, erwerbsgemindert := 1 } = 614 := by
  decide +kernel
example : werte2027.angemessen 1 = 50 ∧ werte2027.angemessen 2 = 70 ∧ werte2027.angemessen 3 = 85 ∧ werte2027.angemessen 4 = 95 := by
  decide
example : gewichtHundertstel werte2026 { musterHaushalt with personen := 4 } = 544 := by decide +kernel
/-- Genau null zumutbarer Aufwand ist nicht negativ: auch bei offener Untergrenze entschieden. -/
example : zumutbar werte2026 .offen { musterHaushalt with jahreseinkommen := 181824 / 10 } = some 0 := by decide +kernel
/-- Offene Untergrenze ohne Aufwand: ergibt auch der negative zumutbare Aufwand weniger als 7 Euro, ist das Ergebnis sicher,
    sonst nicht. -/
example : hoehe ⟨2026, 1, 1⟩ .offen { musterHaushalt with jahreseinkommen := 181464 / 10 } { musterWohnung with aufwand := 0 }
    = .unterSiebenEuro := by decide +kernel
example : hoehe ⟨2026, 1, 1⟩ .offen { musterHaushalt with jahreseinkommen := 180624 / 10 } { musterWohnung with aufwand := 0 }
    = .nichtGeregelt := by decide +kernel
example : beide none false 0 100 = .nichtGeregelt := by decide +kernel
example : unmoeglich musterHaushalt { musterWohnung with flaeche := 1, aufwand := 0 } = false := by decide +kernel
/-- Neuvermietung: genau 8 Euro je m² (vor 2023 genau 7 Euro) sind zulässig, ein Euro mehr auf 40 m² nicht. -/
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with jahreseinkommen := 12000 }
    { musterWohnung with aufwand := 320, neuvermietung := true, neuvermietungAb2023 := true } = .leistung 148 := by decide +kernel
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with jahreseinkommen := 12000 }
    { musterWohnung with aufwand := 321, neuvermietung := true, neuvermietungAb2023 := true } = .neuvermietungZuHoch := by
  decide +kernel
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with jahreseinkommen := 12000 }
    { musterWohnung with aufwand := 280, neuvermietung := true } = .leistung 148 := by decide +kernel
example : hoehe ⟨2026, 1, 1⟩ .ja { musterHaushalt with jahreseinkommen := 12000 }
    { musterWohnung with aufwand := 281, neuvermietung := true } = .neuvermietungZuHoch := by decide +kernel

end AustrianLawLean.OoeWBVO.Beihilfe
