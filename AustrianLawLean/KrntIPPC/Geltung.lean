import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner IPPC-Anlagengesetz: Welche Anlagen erfasst sind, Kosten-Nutzen-Analyse (§§ 1 und 9c)

Kärntner IPPC-Anlagengesetz (Ktn. IPPC-AnlG), Gesetzesnummer 20000115, RIS, Landesrecht Kärnten, Fassung vom
29. Dezember 2026. Quelle: RIS, CC BY 4.0.

Fassung: § 1 (`LKT40015705`) und § 9c (`LKT40015717`), seit 1. August 2021.

Zitate:
* § 1 Abs 1 lit a: „mit einer Feuerungswärmeleistung von mehr als 50 MW zur Erzeugung von Energie“
* § 1 Abs 1 lit b: „40.000 Plätzen für Geflügel“, „2000 Plätzen für Mastschweine (Schweine über 30 kg) und“, „750 Plätzen für Säue“
* § 1 Abs 1 lit c und d: „von mehr als 50 Tonnen pro Tag“, „von mehr als 10 Tonnen pro Tag“
* § 1 Abs 3: „Abweichend von Abs. 1 und 2 gilt der III. Abschnitt dieses Gesetzes auch für die in Abs. 2 lit c genannten Anlagen.“
* § 9c Abs 2: „eine Modernisierung, deren Kosten mehr als 50 vH der Investitionskosten für eine neue vergleichbare Anlage betragen“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Für Stichtage vor dem 1. August 2021 antworten die Funktionen mit `none`. Frühere Fassungen sind nicht gelesen.

## Lesarten

* § 1 Abs 1 lit b zählt drei Schwellen auf und verbindet sie mit „und“. Gemeint ist jede für sich: Die Einleitung spricht von „Geflügel oder
  Schweinen“, und ein Geflügelstall hat keine Säue.
* § 1 Abs 2 Satz 3 nimmt nur die Umweltauswirkungen aus, für die eine Genehmigung nach § 21a IG-L nötig ist. Das fragt `auswirkungErfasst` je Auswirkung;
  `anlageErfasst` betrifft die Anlage.

* § 1 Abs 3 weicht „von Abs. 1 und 2“ ab: Das Modell antwortet `ja` für Gewerbeanlagen,
  die sonst erfasst wären. Für Gewerbeanlagen unter den Schwellen oder mit zusätzlichem Bundesrecht ist `offen`: Lesart 1, „die in Abs. 2 lit c
  genannten Anlagen“ sind alle Gewerbeanlagen (Abweichung auch von Abs 1); Lesart 2, Abs 2 lit c spricht nur von den IPPC-Anlagen des Abs 1.

## Rechtsprechung

LVwG Kärnten 26. Februar 2018, KLVwG-2022-2023/5/2017 (ECLI:AT:LVWGKA:2018:KLVwG.2022.2023.5.2017) betrifft § 1, erging aber zu einer früheren Fassung; das Modell übernimmt daraus nichts.

## Befunde

* Die Gewerbeordnung nimmt eine Anlage über den Schwellen aus dem Gesetz heraus, nicht aber aus dem III. Abschnitt über die Energieeffizienz
  (`gewerbe_bleibt_bei_energie`).
* Beim neuen Fernwärme- oder Fernkältenetz verlangt § 9c keine Mindestleistung, bei Industrie- und Energieerzeugungsanlagen mehr als 20 MW
  (`netz_ohne_mindestleistung`).

## Richtlinienänderung

*Die Richtlinie (EU) 2024/1785 ändert die Industrieemissionsrichtlinie 2010/75/EU; ihre Umsetzungsfrist ist der 1. Juli 2026.*
Die hier gerechneten Landesfassungen enthalten sie nicht oder sind darauf nicht geprüft; Tätigkeiten und Schwellenwerte der
Anhänge können sich ändern.

## Nicht modelliert

* Anhang I der Industrieemissionen-Richtlinie (lit e): Eingabe `anhangI`.
* Die Übergangsbestimmung des § 14 (bestehende Anlagen mussten § 5 bis 31. Oktober 2007 entsprechen).
* Die Kosten-Nutzen-Analyse selbst, die Ausnahme des § 9c Abs 3 (zwingende Gründe) und die Verordnungsermächtigung.

@nicht-modelliert 20000115/p9c/abs4, 20000115/p9c/abs5: Antragsbeilagen und Koordinierung der Behörden.
@nicht-modelliert 20000115/p9c/abs3: Absehen von der Berücksichtigung aus zwingenden Gründen: Wertung.
-/
-- Modultabelle: §§ 1, 9c Ktn. IPPC-Anlagengesetz (Schwellen, Ausschluss von Bundesanlagen, Kosten-Nutzen-Analyse ab mehr als 20 MW) | `KrntIPPC.Geltung.gewerbe_bleibt_bei_energie`

namespace AustrianLawLean.KrntIPPC.Geltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Kennzahlen einer Anlage; was nicht zutrifft, ist 0. -/
structure Anlage where
  /-- Feuerungswärmeleistung in kW (Feuerungsanlage zur Erzeugung von Energie). -/
  feuerungKW : Nat
  /-- Plätze für Geflügel. -/
  gefluegelPlaetze : Nat
  /-- Plätze für Mastschweine über 30 kg. -/
  mastschweinPlaetze : Nat
  /-- Plätze für Säue. -/
  sauenPlaetze : Nat
  /-- Schlachtkapazität (Tierkörper) in Kilogramm je Tag. -/
  schlachtKgTag : Nat
  /-- Kapazität für Tierkörper und tierische Abfälle in Kilogramm je Tag. -/
  tierkoerperKgTag : Nat
  /-- lit e: sonstige Anlage nach Anhang I der Industrieemissionen-Richtlinie. -/
  anhangI : Wertung
  /-- Abs 2: Abfallwirtschaftsgesetz 2002, Emissionsschutzgesetz für Kesselanlagen 2013, Mineralrohstoffgesetz, Wasserrechtsgesetz 1959 oder
  sonst Bundeszuständigkeit. -/
  sonstigesBundesrecht : Wertung
  /-- Abs 2 lit c: Gewerbeordnung 1994. -/
  gewerbeordnung : Wertung

/-- Fassung seit 1. August 2021. -/
def geltungsbeginn : Datum := ⟨2021, 8, 1⟩

/-- Übersteigt die Anlage eine Schwelle der lit a bis d (jeweils „mehr als“)? -/
def ueberSchwelle (a : Anlage) : Bool :=
  decide (50000 < a.feuerungKW) || decide (40000 < a.gefluegelPlaetze) || decide (2000 < a.mastschweinPlaetze) ||
    decide (750 < a.sauenPlaetze) || decide (50000 < a.schlachtKgTag) || decide (10000 < a.tierkoerperKgTag)

/-- Gilt das Gesetz für die Anlage? Feststehende Bundeszuständigkeit schlägt jede Schwelle.

    @key 20000115/p1/abs1, 20000115/p1/abs2 -/
def anlageErfasst (stichtag : Datum) (a : Anlage) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else some (((Wertung.ofBool (ueberSchwelle a)).oder a.anhangI).und
    ((a.sonstigesBundesrecht.nicht).und a.gewerbeordnung.nicht))

/-- Gilt das Gesetz für eine bestimmte Umweltauswirkung der Anlage? Ist für sie eine Genehmigung nach § 21a IG-L erforderlich, nicht
(§ 1 Abs 2 letzter Satz); die Anlage selbst bleibt für die übrigen Auswirkungen erfasst.

    @key 20000115/p1/abs2 -/
def auswirkungErfasst (stichtag : Datum) (a : Anlage) (iglGenehmigung : Wertung) : Option Wertung :=
  (anlageErfasst stichtag a).map (·.und iglGenehmigung.nicht)

/-- Gilt der III. Abschnitt (Energieeffizienz)? Erfasst das Gesetz die Anlage ohne den Ausschluss der Gewerbeordnung (Schwelle oder Anhang I,
kein sonstiges Bundesrecht), gilt er. Für die übrigen Gewerbeanlagen ist offen, ob § 1 Abs 3 sie meint.

    @key 20000115/p1/abs3 -/
def energieAbschnittGilt (stichtag : Datum) (a : Anlage) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else
    let ohneGewO := ((Wertung.ofBool (ueberSchwelle a)).oder a.anhangI).und a.sonstigesBundesrecht.nicht
    some <| match a.gewerbeordnung, ohneGewO with
      | .nein, w => w
      | _, .ja => .ja
      | _, _ => .offen

/-- Eine Anlage über einer Schwelle ohne sonstiges Bundesrecht, für die die Gewerbeordnung feststeht, fällt nicht unter das Gesetz, aber unter den
III. Abschnitt. -/
theorem gewerbe_bleibt_bei_energie (t : Datum) (a : Anlage) (ht : Datum.lt t geltungsbeginn = false) (h : a.gewerbeordnung = .ja)
    (hs : ueberSchwelle a = true) (hb : a.sonstigesBundesrecht = .nein) :
    anlageErfasst t a = some .nein ∧ energieAbschnittGilt t a = some .ja := by
  unfold anlageErfasst energieAbschnittGilt
  rw [h, hs, hb]
  cases a.anhangI <;> simp [ht, Wertung.und, Wertung.oder, Wertung.nicht, Wertung.ofBool]

/-- Welches Vorhaben nach § 9c Abs 1 geplant ist. -/
inductive Vorhaben where
  /-- Z 1: neue Industrieanlage. -/
  | industrieNeu
  /-- Z 1: Modernisierung einer bestehenden Industrieanlage (Kosten und Kosten einer neuen vergleichbaren Anlage in Cent). -/
  | industrieModernisierung (kosten neuKosten : Nat)
  /-- Z 2: neues Fernwärme- oder Fernkältenetz. -/
  | netzNeu
  /-- Z 2: neue Energieerzeugungsanlage in einem bestehenden Netz. -/
  | energieanlageNeu
  /-- Z 2: Modernisierung einer solchen Anlage. -/
  | energieanlageModernisierung (kosten neuKosten : Nat)

/-- Erheblich ist eine Modernisierung, deren Kosten mehr als 50 vH der Investitionskosten einer neuen vergleichbaren Anlage betragen.

    @key 20000115/p9c/abs2 -/
def erheblicheModernisierung (kosten neuKosten : Nat) : Bool := decide (neuKosten < 2 * kosten)

/-- Braucht das Vorhaben eine Kosten-Nutzen-Analyse und die Energieeffizienz-Bewilligung? `nutzbareAbwaerme`: Es entsteht Abwärme mit nutzbarem
Temperaturniveau (nur Z 1). Lesart: § 9c Abs 1 erfasst das Fernwärmenetz selbst, obwohl es keine Anlage des § 1 Abs 1 ist;
den Geltungsbereich (`energieAbschnittGilt`) prüft die Funktion nicht. Ob die Anlage zu Art 14 Abs 5 lit c oder d der Richtlinie 2012/27/EU gehört, setzt die Funktion voraus.

    @key 20000115/p9c/abs1 -/
def analyseNoetig (stichtag : Datum) (v : Vorhaben) (thermischKW : Nat) (nutzbareAbwaerme : Wertung) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else
    let ueber20 := Wertung.ofBool (decide (20000 < thermischKW))
    some <| match v with
      | .industrieNeu => ueber20.und nutzbareAbwaerme
      | .industrieModernisierung k n => (Wertung.ofBool (erheblicheModernisierung k n)).und (ueber20.und nutzbareAbwaerme)
      | .netzNeu => .ja
      | .energieanlageNeu => ueber20
      | .energieanlageModernisierung k n => (Wertung.ofBool (erheblicheModernisierung k n)).und ueber20

/-- Das neue Netz braucht die Analyse ohne Mindestleistung, die neue Energieanlage mit genau 20 MW nicht. -/
theorem netz_ohne_mindestleistung :
    analyseNoetig ⟨2027, 1, 1⟩ .netzNeu 0 .nein = some .ja ∧
      analyseNoetig ⟨2027, 1, 1⟩ .energieanlageNeu 20000 .ja = some .nein ∧
      analyseNoetig ⟨2027, 1, 1⟩ .energieanlageNeu 20001 .nein = some .ja := by decide

/-- Beispielanlage: 41 000 Hühnerplätze. -/
def musterStall : Anlage :=
  { feuerungKW := 0, gefluegelPlaetze := 41000, mastschweinPlaetze := 0, sauenPlaetze := 0, schlachtKgTag := 0,
    tierkoerperKgTag := 0, anhangI := .nein, sonstigesBundesrecht := .nein, gewerbeordnung := .nein }

example : anlageErfasst ⟨2027, 1, 1⟩ musterStall = some .ja := by decide
example : anlageErfasst ⟨2027, 1, 1⟩ { musterStall with gefluegelPlaetze := 40000 } = some .nein := by decide
example : anlageErfasst ⟨2027, 1, 1⟩ { musterStall with sonstigesBundesrecht := .ja } = some .nein := by decide
example : anlageErfasst ⟨2027, 1, 1⟩ { musterStall with gewerbeordnung := .offen } = some .offen := by decide
example : anlageErfasst ⟨2021, 7, 31⟩ musterStall = none := by decide
example : energieAbschnittGilt ⟨2027, 1, 1⟩ { musterStall with sonstigesBundesrecht := .ja } = some .nein := by decide
example : energieAbschnittGilt ⟨2027, 1, 1⟩ { musterStall with gewerbeordnung := .ja, gefluegelPlaetze := 100 } = some .offen := by decide
example : energieAbschnittGilt ⟨2027, 1, 1⟩ { musterStall with gewerbeordnung := .ja, sonstigesBundesrecht := .ja } = some .offen := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, feuerungKW := 50001 } = true := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, feuerungKW := 50000 } = false := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, mastschweinPlaetze := 2001 } = true := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, mastschweinPlaetze := 2000 } = false := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, sauenPlaetze := 751 } = true := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, sauenPlaetze := 750 } = false := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, schlachtKgTag := 50001 } = true := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, schlachtKgTag := 50000 } = false := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, tierkoerperKgTag := 10001 } = true := by decide
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, tierkoerperKgTag := 10000 } = false := by decide
example : erheblicheModernisierung 500 1000 = false := by decide
example : erheblicheModernisierung 501 1000 = true := by decide
example : analyseNoetig ⟨2027, 1, 1⟩ .industrieNeu 20001 .ja = some .ja := by decide
example : analyseNoetig ⟨2027, 1, 1⟩ .industrieNeu 20000 .ja = some .nein := by decide
example : analyseNoetig ⟨2027, 1, 1⟩ (.industrieModernisierung 501 1000) 20001 .offen = some .offen := by decide
example : analyseNoetig ⟨2027, 1, 1⟩ (.energieanlageModernisierung 500 1000) 25000 .ja = some .nein := by decide
example : auswirkungErfasst ⟨2027, 1, 1⟩ musterStall .ja = some .nein := by decide
example : auswirkungErfasst ⟨2027, 1, 1⟩ musterStall .nein = some .ja := by decide
/- 50,4 MW sind mehr als 50 MW. -/
example : ueberSchwelle { musterStall with gefluegelPlaetze := 0, feuerungKW := 50400 } = true := by decide

end AustrianLawLean.KrntIPPC.Geltung
