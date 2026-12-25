import AustrianLawLean.KtnSHG.Fassungen
import AustrianLawLean.KtnSHG.Lebensunterhalt
import AustrianLawLean.Grundlagen.Wertung
/-!
# K-SHG 2021: Zuschläge, Wohnbeihilfe, stationäre Einrichtung und Deckelung (§§ 12 und 13)

Fassung: RIS, Stand 25. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 (Gesetzesnummer 20000380), § 12
(`LKT40019897`, ab 1. Jänner 2025; davor `LKT40015151` und `LKT40018061`), § 13 (`LKT40018062`, ab 1. Mai 2023; davor
`LKT40015152`).

Zitate (wörtlich, Auszüge):
* **§ 12 Abs 2 Z 5:** „Zuschlag für ältere Personen ohne eigenes Einkommen 10 vH pro Person, bei mehr als einer anspruchsberechtigten
  Person in einer Haushaltsgemeinschaft 7 vH pro Person, wenn die Person“
* **§ 12 Abs 2 Z 6 (Auszug):** „die nicht unter den Anwendungsbereich des Kärntner Chancengleichheitsgesetz fallen 18 vH pro Person;“
* **§ 12 Abs 2 Z 7 lit a:** „in Höhe von 149,4 Euro ab einer Maßnahmendauer von mindestens vier Monaten,“
* **§ 12 Abs 2 Z 7 Schlussteil (Auszug):** „wenn kein Anspruch auf Leistungen nach dem Arbeitslosenversicherungsgesetz besteht. Der
  Zuschlag ist jährlich mit dem Anpassungsfaktor gemäß § 108f des Allgemeinen Sozialversicherungsgesetzes zu vervielfachen“
* **§ 12 Abs 6 Satz 1:** „Wird der allgemeine Lebensunterhalt und Wohnbedarf in einer stationären Einrichtung abgedeckt, beträgt der
  Prozentsatz abweichend von Abs. 2 Z 1 18 vH.“
* **§ 13 Abs 1 Satz 2:** „Bei Überschreitung dieser Grenze sind die Geldleistungen pro volljährigem Hilfe Suchenden in dem zur
  Vermeidung der Grenzüberschreitung erforderlichen Ausmaß anteilig zu kürzen.“
* **§ 13 Abs 1 Satz 3:** „Die aufgrund der Kürzung verbleibende Geldleistung für den allgemeinen Lebensunterhalt darf 20 vH des
  Netto-Ausgleichszulagen-Richtsatzes für Alleinstehende nicht unterschreiten.“
* **§ 13 Abs 2:** „Von einer anteiligen Kürzung nach Abs. 1 sind Personen nach § 10 Abs. 5 ausgenommen.“

Der Schlussteil zu Z 7 steht im RIS-Text nach den lit a und b; das Modell bezieht ihn auf die ganze Ziffer (beide lit).

## Geltungsbeginn
Vor dem 1. Jänner 2021 `none`. Z 7 gibt es seit 1. Jänner 2025; bis dahin verlangte Z 3 auch einen Anspruch auf Familienbeihilfe. Abs 6
gibt es seit 1. Mai 2023.

## Rechtsprechung
Siehe `KtnSHG.Fassungen` (RIS-Abkürzung „SHG Krnt 2021“): KLVwG-367/4/2024 zum Zuschlag nach Z 6 ab Gültigkeit des
Behindertenpasses (nicht modelliert), KLVwG-2448/12/2023 und KLVwG-1157/4/2022 zum Wohnbedarf.

## Befunde
* **Die 20-v.-H.-Untergrenze hängt daran, was als ‚Geldleistung für den allgemeinen Lebensunterhalt‘ zählt
  (`untergrenze_zwei_lesarten`):** Zählt der Wohnbedarf (25 v. H., § 12 Abs 5) nicht mit, liegt die Grenze für die ganze Geldleistung bei
  26⅔ v. H. des Richtsatzes, sonst bei 20 v. H. Bei sieben Erwachsenen (175 v. H. geteilt durch sieben: 25 v. H.) gehen beide auseinander.
* **Wen § 13 Abs 2 schützt, entlastet nicht die Summe (`schutz_zwei_lesarten`):** Ob die geschützten Personen den Deckel mitfüllen und
  die übrigen den ganzen Überhang tragen (Kürzung bis zur Grenze), oder ob jede ungeschützte Person nur ihren Anteil am Überhang trägt
  (die Summe bleibt über der Grenze), sagt der Text nicht. Beide Rechnungen stimmen überein, wenn niemand geschützt ist
  (`lesarten_gleich_ohne_schutz`).
* **Wohnbeihilfe wird höchstens bis zum Wohnbedarf angerechnet (`wohnbeihilfe_hoechstens_wohnbedarf`):** Deckt sie ihn, sinkt die
  Summe um 25 v. H.; deckt sie ihn nicht, wird der Rest ausgezahlt.

## Nicht modelliert
* Die tatsächlichen Wohnkosten: § 12 Abs 5 bemisst den Wohnbedarf mit 25 vH, § 12 und § 13 nennen keine Abhängigkeit von den
  Kosten im Einzelfall (§ 12 Abs 1 spricht nur vom „Maß des Notwendigen“). Das LVwG Kärnten berücksichtigt den Wohnbedarf ohne
  Nachweis aber nicht (KLVwG-2448/12/2023) und voll, wenn die Miete darüber liegt (KLVwG-1157/4/2022). Das Modell setzt Wohnkosten
  mindestens in Höhe des Wohnbedarfs voraus.
* Die jährliche Anpassung des Zuschlags nach Z 7 (§ 108f ASVG): Das Modell gibt das Vielfache des Grundbetrags an, nicht den Betrag
  eines bestimmten Jahres.
* Die Reduktion bei teilweiser Bedarfsdeckung nach Abs 6 Satz 2 (ohne Rechenregel: `offen`).
* Die Haushaltsgemeinschaft (Abs 3) und die Bewertung von Sachleistungen (§ 21 Abs 8).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12, 13 K-SHG 2021 (Zuschläge, Wohnbeihilfe, stationär, Deckelung) | `wohnbeihilfe_hoechstens_wohnbedarf`, `untergrenze_zwei_lesarten`, `schutz_zwei_lesarten`
namespace AustrianLawLean.KtnSHG.Zuschlaege
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnSHG.Fassungen AustrianLawLean.KtnSHG.Lebensunterhalt

/-- § 12 Abs 2 Z 3: Zählt die minderjährige Person? Sie muss unterhaltsberechtigt sein und in der Haushaltsgemeinschaft leben (hier vorausgesetzt, keine Eingabe); bis
    31. Dezember 2024 außerdem mit Anspruch auf Familienbeihilfe. `none` vor 2021. -/
def minderjaehrigeZaehlt (stichtag : Datum) (unterhaltsberechtigt familienbeihilfe : Bool) : Option Bool :=
  (fassung stichtag).map (fun f => unterhaltsberechtigt && (f == .novelle2025 || familienbeihilfe))

theorem familienbeihilfe_bis_2024 :
    minderjaehrigeZaehlt ⟨2024, 12, 31⟩ true false = some false ∧ minderjaehrigeZaehlt ⟨2025, 1, 1⟩ true false = some true ∧
    minderjaehrigeZaehlt ⟨2024, 12, 31⟩ true true = some true ∧ minderjaehrigeZaehlt ⟨2025, 1, 1⟩ false true = some false := by decide

/-- Angaben zum Zuschlag für ältere Personen (Z 5). -/
structure Aeltere where
  /-- Ohne eigenes Einkommen. -/
  ohneEinkommen : Bool
  /-- Lebensalter in vollen Monaten. -/
  alterMonate : Nat
  /-- Sorgt oder sorgte für Pflege und Erziehung mindestens eines Kindes (lit b). -/
  kindErzogen : Bool
  /-- Anspruch auf Pension, Ruhegenuss oder Vergleichbares aufgrund eigener Erwerbstätigkeit (lit c schließt aus). -/
  eigenePension : Bool

/-- § 12 Abs 2 Z 5: Zuschlag in v. H. des Richtsatzes je Person; 7 statt 10, wenn mehr als eine Person in der Haushaltsgemeinschaft
    anspruchsberechtigt ist. -/
def zuschlagAelterePct (stichtag : Datum) (p : Aeltere) (anspruchsberechtigte : Nat) : Option Nat :=
  (fassung stichtag).map (fun _ =>
    if p.ohneEinkommen && decide (720 ≤ p.alterMonate) && p.kindErzogen && !p.eigenePension then
      (if 1 < anspruchsberechtigte then 7 else 10)
    else 0)

/-- Muster: ältere Person ohne Einkommen und Pension, Kind erzogen. -/
def musterAeltere (monate : Nat) : Aeltere :=
  { ohneEinkommen := true, alterMonate := monate, kindErzogen := true, eigenePension := false }

theorem aeltere_grenzen :
    zuschlagAelterePct ⟨2026, 1, 1⟩ (musterAeltere 719) 1 = some 0 ∧ zuschlagAelterePct ⟨2026, 1, 1⟩ (musterAeltere 720) 1 = some 10 ∧
    zuschlagAelterePct ⟨2026, 1, 1⟩ (musterAeltere 720) 2 = some 7 ∧
    zuschlagAelterePct ⟨2026, 1, 1⟩ { musterAeltere 800 with eigenePension := true } 1 = some 0 ∧
    zuschlagAelterePct ⟨2026, 1, 1⟩ { musterAeltere 800 with kindErzogen := false } 1 = some 0 ∧
    zuschlagAelterePct ⟨2026, 1, 1⟩ { musterAeltere 800 with ohneEinkommen := false } 1 = some 0 := by decide

/-- § 12 Abs 2 Z 6: 18 v. H. je Person mit Behindertenpass, die nicht unter das K-ChG fällt. -/
def zuschlagBehindertenpassPct (stichtag : Datum) (behindertenpass unterKChG : Bool) : Option Nat :=
  (fassung stichtag).map (fun _ => if behindertenpass && !unterKChG then 18 else 0)

theorem behindertenpass :
    zuschlagBehindertenpassPct ⟨2026, 1, 1⟩ true false = some 18 ∧ zuschlagBehindertenpassPct ⟨2026, 1, 1⟩ true true = some 0 ∧
    zuschlagBehindertenpassPct ⟨2026, 1, 1⟩ false false = some 0 := by decide

/-- § 12 Abs 2 Z 7: Vielfaches des Grundbetrags der lit a (0, 1 oder 2). Vor 2025 0 (die Ziffer gab es nicht). -/
def zuschlagMassnahmeFach (stichtag : Datum) (imAuftragAmsMitBeihilfe alvgAnspruch : Bool) (massnahmeMonate : Nat) : Option Nat :=
  (fassung stichtag).map (fun f =>
    if f != .novelle2025 || !imAuftragAmsMitBeihilfe || alvgAnspruch then 0
    else if 12 ≤ massnahmeMonate then 2 else if 4 ≤ massnahmeMonate then 1 else 0)

theorem massnahme_grenzen :
    zuschlagMassnahmeFach ⟨2026, 1, 1⟩ true false 3 = some 0 ∧ zuschlagMassnahmeFach ⟨2026, 1, 1⟩ true false 4 = some 1 ∧
    zuschlagMassnahmeFach ⟨2026, 1, 1⟩ true false 11 = some 1 ∧ zuschlagMassnahmeFach ⟨2026, 1, 1⟩ true false 12 = some 2 ∧
    zuschlagMassnahmeFach ⟨2026, 1, 1⟩ true true 12 = some 0 ∧ zuschlagMassnahmeFach ⟨2024, 12, 31⟩ true false 12 = some 0 := by decide

/-- § 12 Abs 5: Auszuzahlende Summe bei Bezug einer Leistung nach dem Kärntner Wohnbeihilfegesetz (bis 2024: nach dem
    Wohnbauförderungsgesetz): Die Summe sinkt um die Wohnbeihilfe, höchstens um den Wohnbedarf von 25 v. H. -/
def mitWohnbeihilfe (summeCent beihilfeCent : Nat) : Nat := summeCent - min beihilfeCent (wohnbedarf summeCent)

/-- Die Kürzung ist höchstens der Wohnbedarf, und deckt die Beihilfe ihn, ist es genau der Wohnbedarf. -/
theorem wohnbeihilfe_hoechstens_wohnbedarf (s b : Nat) :
    s - mitWohnbeihilfe s b ≤ wohnbedarf s ∧ (wohnbedarf s ≤ b → mitWohnbeihilfe s b = s - wohnbedarf s) := by
  unfold mitWohnbeihilfe wohnbedarf; omega

example : mitWohnbeihilfe 100000 10000 = 90000 ∧ mitWohnbeihilfe 100000 30000 = 75000 := by decide
example : mitWohnbeihilfe 100000 30000 = 100000 - wohnbedarf 100000 :=
  (wohnbeihilfe_hoechstens_wohnbedarf 100000 30000).2 (by decide)

/-- § 12 Abs 6: Prozentsatz der alleinstehenden Person in einer stationären Einrichtung, die Lebensunterhalt und Wohnbedarf ganz deckt
    (18 v. H.). Bei teilweiser Deckung (Satz 2) und vor dem 1. Mai 2023 `none`. -/
def stationaerPct (stichtag : Datum) (vollGedeckt : Bool) : Option Nat :=
  match fassung stichtag with
  | some .stamm | none => none
  | some _ => if vollGedeckt then some 18 else none

theorem stationaer_grenze :
    stationaerPct ⟨2023, 5, 1⟩ true = some 18 ∧ stationaerPct ⟨2023, 4, 30⟩ true = none ∧ stationaerPct ⟨2026, 1, 1⟩ false = none := by decide

/-- § 13 Abs 1: die Grenze von 175 v. H. -/
def deckel (richtsatzCent : Nat) : Nat := richtsatzCent * 175 / 100

/-- Eine volljährige leistungsbeziehende Person mit ihrer Geldleistung (ohne Zuschlag nach Z 7). -/
structure Bezieher where
  /-- Geldleistung nach § 12 Abs 2 in Cent. -/
  betragCent : Nat
  /-- Person nach § 10 Abs 5 (§ 13 Abs 2). -/
  geschuetzt : Bool
  /-- Person mit Leistung nach Z 6 (aus der Summe ausgenommen, § 13 Abs 1). -/
  z6 : Bool

/-- Die für den Deckel zählende Summe: ohne Personen mit Z 6. -/
def summeZaehlend (l : List Bezieher) : Nat := (l.filter (fun p => !p.z6)).foldl (fun a p => a + p.betragCent) 0

/-- Davon die geschützten. -/
def summeGeschuetzt (l : List Bezieher) : Nat := (l.filter (fun p => !p.z6 && p.geschuetzt)).foldl (fun a p => a + p.betragCent) 0

/-- **Lesart A** (Kürzung bis zur Grenze): Die ungeschützten tragen den ganzen Überhang anteilig; vor der Untergrenze. -/
def kuerzungBisGrenze (richtsatz : Nat) (l : List Bezieher) (p : Bezieher) : Nat :=
  if p.z6 || p.geschuetzt || summeZaehlend l ≤ deckel richtsatz then p.betragCent
  else p.betragCent * (deckel richtsatz - summeGeschuetzt l) / (summeZaehlend l - summeGeschuetzt l)

/-- **Lesart B** (anteilig nach der Gesamtsumme): Jede ungeschützte Person wird im Verhältnis Grenze zu Summe gekürzt; vor der
    Untergrenze. -/
def kuerzungAnteil (richtsatz : Nat) (l : List Bezieher) (p : Bezieher) : Nat :=
  if p.z6 || p.geschuetzt || summeZaehlend l ≤ deckel richtsatz then p.betragCent
  else p.betragCent * deckel richtsatz / summeZaehlend l

/-- Ohne geschützte Person rechnen beide Lesarten gleich. -/
theorem lesarten_gleich_ohne_schutz (r : Nat) (l : List Bezieher) (p : Bezieher) (h : summeGeschuetzt l = 0) :
    kuerzungBisGrenze r l p = kuerzungAnteil r l p := by
  simp [kuerzungBisGrenze, kuerzungAnteil, h]

/-- Unter der Grenze wird nichts gekürzt. -/
theorem unter_deckel_keine_kuerzung (r : Nat) (l : List Bezieher) (p : Bezieher) (h : summeZaehlend l ≤ deckel r) :
    kuerzungBisGrenze r l p = p.betragCent ∧ kuerzungAnteil r l p = p.betragCent := by
  simp [kuerzungBisGrenze, kuerzungAnteil, h]

/-- Muster: ungeschützte Person mit 70 000 Cent (70 v. H. bei einem Richtsatz von 100 000 Cent). -/
def musterBezieher : Bezieher := { betragCent := 70000, geschuetzt := false, z6 := false }

/-- Muster: eine von drei volljährigen Personen; 185 v. H. von 100 000 Cent gleichmäßig aufgeteilt (§ 12 Abs 4), abgerundet. -/
def musterVonDreien : Bezieher := { betragCent := 61666, geschuetzt := false, z6 := false }

/-- Drei Erwachsene, eine Person geschützt: Lesart A kürzt die beiden anderen auf je 56 667, Lesart B auf je 58 333. -/
theorem schutz_zwei_lesarten :
    let l := [musterVonDreien, musterVonDreien, { musterVonDreien with geschuetzt := true }]
    kuerzungBisGrenze 100000 l musterVonDreien = 56667 ∧ kuerzungAnteil 100000 l musterVonDreien = 58333 ∧
    kuerzungBisGrenze 100000 l { musterVonDreien with geschuetzt := true } = 61666 := by decide

/-- Eine Person mit Z 6 zählt nicht zur Summe und wird nicht gekürzt. -/
theorem z6_zaehlt_nicht :
    let p : Bezieher := { musterBezieher with z6 := true }
    summeZaehlend [musterBezieher, musterBezieher, p] = 140000 ∧
    kuerzungAnteil 100000 [musterBezieher, musterBezieher, p] musterBezieher = 70000 := by decide

example : kuerzungBisGrenze 100000 [musterBezieher] musterBezieher = 70000 :=
  (unter_deckel_keine_kuerzung 100000 [musterBezieher] musterBezieher (by decide)).1
example : kuerzungBisGrenze 100000 [musterBezieher] musterBezieher = kuerzungAnteil 100000 [musterBezieher] musterBezieher :=
  lesarten_gleich_ohne_schutz _ _ _ (by decide)

/-- § 13 Abs 1 Satz 3, **Lesart 1:** Die Untergrenze von 20 v. H. gilt für die ganze Geldleistung. -/
def mitUntergrenzeGesamt (richtsatz urspruenglich gekuerzt : Nat) : Nat :=
  max gekuerzt (min urspruenglich (richtsatz * 20 / 100))

/-- **Lesart 2:** Sie gilt für den Teil für den Lebensunterhalt, das sind 75 v. H. der Geldleistung (25 v. H. Wohnbedarf, § 12 Abs 5);
    die Grenze für die ganze Leistung ist dann 20 v. H. durch drei Viertel. -/
def mitUntergrenzeLebensunterhalt (richtsatz urspruenglich gekuerzt : Nat) : Nat :=
  max gekuerzt (min urspruenglich (richtsatz * 80 / 300))

/-- Die Untergrenze hebt nie über den ursprünglichen Betrag. -/
theorem untergrenze_hoechstens_urspruenglich (r u g : Nat) (h : g ≤ u) :
    mitUntergrenzeGesamt r u g ≤ u ∧ mitUntergrenzeLebensunterhalt r u g ≤ u := by
  unfold mitUntergrenzeGesamt mitUntergrenzeLebensunterhalt; omega

/-- Sieben Erwachsene mit je 100 000 Cent Richtsatz: nach der Deckelung 25 000 Cent je Person; nach Lesart 1 bleibt es dabei, nach Lesart 2
    sind es 26 666. -/
theorem untergrenze_zwei_lesarten :
    deckel 100000 / 7 = 25000 ∧ mitUntergrenzeGesamt 100000 52142 25000 = 25000 ∧
    mitUntergrenzeLebensunterhalt 100000 52142 25000 = 26666 := by decide

example : mitUntergrenzeGesamt 100000 52142 25000 ≤ 52142 :=
  (untergrenze_hoechstens_urspruenglich 100000 52142 25000 (by decide)).1

end AustrianLawLean.KtnSHG.Zuschlaege
