import AustrianLawLean.FSG.Mindestalter
import AustrianLawLean.FSG.Stichtag
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StVO.Alkohol

/-!
# Mindestalter, Ausbildungsbeginn und Alkohol bei Ausbildungsfahrten (§ 6 FSG)

Ab wann darf man welchen Führerschein haben, ab wann mit der Fahrschule beginnen, und was gilt beim Alkohol? Die Altersstufen selbst stehen in `FSG/Mindestalter`; hier werden sie aus dem Geburtsdatum
gerechnet, dazu der Ausbildungsbeginn, die Lehrlinge zum Berufskraftfahrer und die 0,1-Promille-Grenze.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 6 (`NOR40188561`) FSG, Gesetzesnummer `10012723`. Gelesen ist § 6 in der Fassung seit 1. März 2017; für frühere Zeiten sagt das Modell nichts.
Der Ausbildungsbeginn antwortet davor `offen`.

Außerdem zitiert, ohne die Paragraphen abzudecken: § 18 (`NOR40277408`) und § 18a (`NOR40216164`) FSG.

§ 6 Abs 2 FSG: „Bewerber um eine Lenkberechtigung dürfen unbeschadet der Bestimmungen des Abs. 5, des § 18 Abs. 1, des § 18a Abs. 4 und des § 19 Abs. 1 frühestens sechs Monate vor Vollendung des für
die angestrebte Lenkberechtigung erforderlichen Mindestalters mit der theoretischen und praktischen Ausbildung in Fahrschulen beginnen.“

§ 6 Abs 3 FSG: „Bewerber um eine Lenkberechtigung dürfen bei Fahrten, die sie im Zuge ihrer Ausbildung durchführen, ein Kraftfahrzeug nur in Betrieb nehmen und lenken, wenn der Alkoholgehalt des
Blutes nicht mehr als 0,1 g/l (0,1 Promille) oder der Alkoholgehalt der Atemluft nicht mehr als 0,05 mg/l beträgt. Diese Bestimmung gilt ebenfalls für Besitzer einer Lenkberechtigung für die Klasse F
bis zur Vollendung des 20. Lebensjahres.“

§ 6 Abs 5 FSG (Auszug): „Für Lehrlinge für den Beruf „Berufskraftfahrer“ gemäß der Verordnung des Bundesministers für wirtschaftliche Angelegenheiten, BGBl. II Nr. 190/2007, gilt abweichend von den
Abs. 2 und 4: 1. die Ausbildung gemäß Abs. 2 für die Lenkberechtigung für die Klassen B und C darf frühestens sechs Monate vor Vollendung des 17. Lebensjahres begonnen werden; 2. mit Vollendung des
17. Lebensjahres dürfen die Lehrfahrten gemäß § 122a KFG 1967 auf Straßen mit öffentlichem Verkehr durchgeführt werden; 3. die theoretische Fahrprüfung darf frühestens mit Vollendung des
17. Lebensjahres, die praktische Fahrprüfung frühestens vier Monate vor Vollendung des 18. Lebensjahres abgelegt werden.“

Für die Klasse AM darf mit Ausbildung und Prüfung „frühestens zwei Monate vor Vollendung des 15. Lebensjahres begonnen werden“ (§ 18 Abs 1), und wer die vorgezogene Lenkberechtigung B anstrebt,
darf die Ausbildung für A2 „mit dem vollendeten 16. Lebensjahr beginnen“ (§ 18a Abs 4).

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

**Befund:** Wer am 29. Februar geboren ist, kann an einem einzelnen Tag nicht sicher sagen, ob die Fahrschule schon beginnen darf: Vorwärts vom Geburtsdatum und rückwärts vom Geburtstag gezählt ergeben
sich verschiedene Tage (`fsg_beginn_schaltjahr`).

**Befund:** Mit 19 Jahren, Klasse F und 0,3 Promille ist die 0,1-Promille-Grenze des Führerscheingesetzes verletzt, obwohl die Stufen der Straßenverkehrsordnung keinen Verstoß zeigen
(`fsg_klasse_f_alkohol_neben_stvo`).

**Befund:** § 6 Abs 5 gilt nach dem Wortlaut „abweichend von den Abs. 2 und 4“, obwohl Abs 4 durch BGBl. I Nr. 152/2005 entfallen ist. Die Verweisung wurde nicht angepasst; sie geht heute ins
Leere. An den Regeln für Lehrlinge ändert das nichts.

## Annahmen

* „Vollendung“ eines Lebensjahres mit dem Anfang des Geburtstags (Konvention des Repositories, `Grundlagen/Lebensalter`).
* Der zweijährige Besitz der Klasse A2 zählt ab der Erteilung ohne Unterbrechung.
* **Lesart:** „frühestens sechs Monate vor Vollendung“ wird sowohl vom Geburtsdatum vorwärts als auch vom Geburtstag rückwärts gezählt; gehen die Tage auseinander, bleibt es `offen`.
* **Lesart:** Die Alkoholgrenze gilt für Inhaber der Klasse F bis 20 bei allen Fahrten mit Kraftfahrzeugen; der Wortlaut nennt keine Einschränkung auf Fahrzeuge der Klasse F.

## Nicht modelliert

* @nicht-modelliert 10012723/p6/abs3/satz3: Anmerkung zum aufgehobenen Abs 4, ohne eigenen Inhalt.
* § 6 Abs 1 Z 4a zweiter Halbsatz: Wer das Alter für dreirädrige Kraftfahrzeuge nicht erreicht hat, begeht keine Übertretung nach § 1 Abs 3; welche andere Folge eintritt, sagt der Paragraph nicht.
* Die weiteren Voraussetzungen der Ausbildung nach §§ 18, 18a und 19 (Unterrichtseinheiten, Prüfungen, Begleiter).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 FSG (Mindestalter aus dem Geburtsdatum, Ausbildungsbeginn, Lehrlinge, Alkohol) | `fsg_alter_klasse_a`, `fsg_beginn_grenzen`, `fsg_alkohol_grenzen`, `fsg_lehrling_frueher`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Mindestalter6

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSG.Mindestalter (Klasse Ausnahmen mindestalter ausbildungsbeginnMonate)
open AustrianLawLean.StVO.Alkohol (Messung uebersteigt)

/-- Ist am `tag` der früheste Zeitpunkt ‚`davor` Monate vor Vollendung des `jahre`-ten Lebensjahres‘ erreicht? Gezählt wird vorwärts vom Geburtsdatum und rückwärts vom Geburtstag; gehen beide
    auseinander (29. Februar), ist es `offen`. -/
def vorVollendung (geb tag : Datum) (jahre davor : Nat) : Wertung :=
  let vorwaerts := Datum.le (Datum.plusMonate geb (jahre * 12 - davor)) tag
  let rueckwaerts := Datum.le (Grundlagen.DatumZurueck.monateZurueck (Datum.geburtstag geb jahre) davor) tag
  if vorwaerts == rueckwaerts then ofBool vorwaerts else .offen

/-- § 6 Abs 1: Ist am `tag` das Mindestalter für die Klasse erreicht? Die Ausnahmen wie in `FSG.Mindestalter`; die übrigen Voraussetzungen der Erteilung bleiben unberührt.

* @key 10012723/p6/abs1/satz1
* @key 10012723/p6/abs1/z1
* @key 10012723/p6/abs1/z2
* @key 10012723/p6/abs1/z3
* @key 10012723/p6/abs1/z4a
* @key 10012723/p6/abs1/z6
* @key 10012723/p6/abs1/z7
* @key 10012723/p6/abs1/z8
* @key 10012723/p6/abs1/z9
* @key 10012723/p6/abs1/z10 -/
def alterErfuellt (geb tag : Datum) (k : Klasse) (a : Ausnahmen) : Bool :=
  Datum.vollendetAmAnfang geb tag (mindestalter k a)

/-- § 6 Abs 1 Z 4 und 5: Klasse A auf zwei Rädern. Mit zweijährigem Besitz der Klasse A2 (seit `a2Seit`) ab 20, sonst ab 24.

* @key 10012723/p6/abs1/z4
* @key 10012723/p6/abs1/z5 -/
def klasseAErfuellt (geb tag : Datum) (a2Seit : Option Datum) : Bool :=
  alterErfuellt geb tag .A { vorbesitzA2ZweiJahre := a2Seit.any (fun d => Datum.le (Datum.plusJahre d 2) tag) }

/-- § 6 Abs 1 Z 11: Klasse F. Ab 18 ohne Weiteres (lit b); ab 16 nur, wenn die Berechtigung auf landwirtschaftliche Fahrzeuge beschränkt wird, die Reife nachgewiesen ist und die nötigen Auflagen
    oder Beschränkungen vorgeschrieben werden (lit a).

* @key 10012723/p6/abs1/z11/satz1
* @key 10012723/p6/abs1/z11/lita
* @key 10012723/p6/abs1/z11/litb -/
def klasseFErfuellt (geb tag : Datum) (nurLandwirtschaft reifeNachgewiesen auflagenVorgeschrieben : Wertung) : Wertung :=
  oder (ofBool (Datum.vollendetAmAnfang geb tag 18))
    (und (ofBool (Datum.vollendetAmAnfang geb tag 16)) (und nurLandwirtschaft (und reifeNachgewiesen auflagenVorgeschrieben)))

/-- § 6 Abs 2 mit Abs 5 Z 1, § 18 Abs 1 und § 18a Abs 4: frühester Ausbildungsbeginn in vollendeten Lebensmonaten. `lehrling`: Lehrling für den Beruf Berufskraftfahrer.

* @key 10012723/p6/abs2
* @key 10012723/p6/abs5/satz1
* @key 10012723/p6/abs5/z1 -/
def beginnMonate (k : Klasse) (a : Ausnahmen) (lehrling : Bool) : Nat :=
  match k with
  | .AM => 15 * 12 - 2
  | .A2 => if a.l17 then 16 * 12 else ausbildungsbeginnMonate k a
  | .B | .C => if lehrling then min (ausbildungsbeginnMonate k a) (17 * 12 - 6) else ausbildungsbeginnMonate k a
  | _ => ausbildungsbeginnMonate k a

/-- § 6 Abs 2: Darf die Ausbildung in der Fahrschule am `tag` beginnen? Vor dem 1. März 2017 `offen`. -/
def ausbildungAlterErfuellt (geb tag : Datum) (k : Klasse) (a : Ausnahmen) (lehrling : Bool) : Wertung :=
  let monate := beginnMonate k a lehrling
  let jahre := (monate + 11) / 12
  FSG.Stichtag.seit ⟨2017, 3, 1⟩ tag (vorVollendung geb tag jahre (jahre * 12 - monate))

/-- § 6 Abs 3 Satz 1 und 2: Gilt die Grenze von 0,1 Promille? Bei Fahrten im Zuge der Ausbildung und für Inhaber der Klasse F bis zur Vollendung des 20. Lebensjahres.

* @key 10012723/p6/abs3/satz2 -/
def alkoholGrenzeGilt (ausbildungsfahrt besitztF : Bool) (geb tag : Datum) : Bool :=
  ausbildungsfahrt || (besitztF && !Datum.vollendetAmAnfang geb tag 20)

/-- § 6 Abs 3: Wird gegen die Grenze verstoßen? Genau 0,1 Promille oder 0,05 mg/l sind noch erlaubt. `false` sagt nichts über die Grenzen der StVO.

* @key 10012723/p6/abs3/satz1 -/
def verletztAlkoholGrenze (ausbildungsfahrt besitztF : Bool) (geb tag : Datum) (m : Messung) : Bool :=
  alkoholGrenzeGilt ausbildungsfahrt besitztF geb tag && uebersteigt m .nullKommaEins

/-- § 6 Abs 5 Z 2: Darf ein Lehrling am `tag` Lehrfahrten auf öffentlichen Straßen machen?

* @key 10012723/p6/abs5/z2 -/
def lehrfahrtAlterErfuellt (geb tag : Datum) : Bool :=
  Datum.vollendetAmAnfang geb tag 17

/-- § 6 Abs 5 Z 3: Alter des Lehrlings für die theoretische (ab 17) oder die praktische Fahrprüfung (ab vier Monaten vor 18).

* @key 10012723/p6/abs5/z3 -/
def lehrlingPruefungAlterErfuellt (praktisch : Bool) (geb tag : Datum) : Wertung :=
  if praktisch then vorVollendung geb tag 18 4 else ofBool (Datum.vollendetAmAnfang geb tag 17)

/-- Klasse A: mit 20 und zwei Jahren A2 ja, ohne A2 oder mit zu kurzem Besitz erst mit 24. -/
theorem fsg_alter_klasse_a :
    klasseAErfuellt ⟨2006, 5, 10⟩ ⟨2026, 5, 10⟩ (some ⟨2024, 5, 10⟩) = true ∧
    klasseAErfuellt ⟨2006, 5, 10⟩ ⟨2026, 5, 9⟩ (some ⟨2024, 5, 9⟩) = false ∧
    klasseAErfuellt ⟨2006, 5, 10⟩ ⟨2026, 5, 10⟩ (some ⟨2024, 5, 11⟩) = false ∧
    klasseAErfuellt ⟨2006, 5, 10⟩ ⟨2026, 5, 10⟩ none = false ∧
    klasseAErfuellt ⟨2002, 5, 10⟩ ⟨2026, 5, 10⟩ none = true := by
  decide

/-- Geburtstag am 10. 5.: Klasse B ab 18, dreirädrig über 15 kW erst ab 21. -/
theorem fsg_alter_b_und_dreirad :
    alterErfuellt ⟨2008, 5, 10⟩ ⟨2026, 5, 10⟩ .B Mindestalter.standard = true ∧
    alterErfuellt ⟨2008, 5, 10⟩ ⟨2026, 5, 9⟩ .B Mindestalter.standard = false ∧
    alterErfuellt ⟨2005, 5, 10⟩ ⟨2026, 5, 10⟩ .A_dreiraedrig Mindestalter.standard = true ∧
    alterErfuellt ⟨2005, 5, 10⟩ ⟨2026, 5, 9⟩ .A_dreiraedrig Mindestalter.standard = false := by
  decide

/-- Klasse F mit 16 nur mit allen drei Bedingungen; mit 18 ohne sie; mit 15 nie. -/
theorem fsg_alter_klasse_f :
    klasseFErfuellt ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ .ja .ja .ja = .ja ∧
    klasseFErfuellt ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ .nein .ja .ja = .nein ∧
    klasseFErfuellt ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ .ja .nein .ja = .nein ∧
    klasseFErfuellt ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ .ja .ja .nein = .nein ∧
    klasseFErfuellt ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ .ja .ja .offen = .offen ∧
    klasseFErfuellt ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ .nein .nein .nein = .ja ∧
    klasseFErfuellt ⟨2010, 3, 2⟩ ⟨2026, 3, 1⟩ .ja .ja .ja = .nein := by
  decide

/-- Fahrschulbeginn: B ab 17,5, L17 ab 15,5, AM zwei Monate vor 15, A2 bei L17 ab 16; je am Grenztag und am Tag davor. -/
theorem fsg_beginn_grenzen :
    ausbildungAlterErfuellt ⟨2009, 1, 15⟩ ⟨2026, 7, 15⟩ .B Mindestalter.standard false = .ja ∧
    ausbildungAlterErfuellt ⟨2009, 1, 15⟩ ⟨2026, 7, 14⟩ .B Mindestalter.standard false = .nein ∧
    ausbildungAlterErfuellt ⟨2011, 1, 15⟩ ⟨2026, 7, 15⟩ .B { l17 := true } false = .ja ∧
    ausbildungAlterErfuellt ⟨2011, 1, 15⟩ ⟨2026, 7, 14⟩ .B { l17 := true } false = .nein ∧
    ausbildungAlterErfuellt ⟨2012, 1, 15⟩ ⟨2026, 11, 15⟩ .AM Mindestalter.standard false = .ja ∧
    ausbildungAlterErfuellt ⟨2012, 1, 15⟩ ⟨2026, 11, 14⟩ .AM Mindestalter.standard false = .nein ∧
    beginnMonate .A2 Mindestalter.standard false = 210 ∧ beginnMonate .A2 { l17 := true } false = 192 := by
  decide

/-- Lehrlinge dürfen mit B und C schon mit 16,5 beginnen, mit anderen Klassen nicht früher; L17 bleibt für B früher. -/
theorem fsg_lehrling_frueher :
    beginnMonate .B Mindestalter.standard true = 198 ∧ beginnMonate .B Mindestalter.standard false = 210 ∧
    beginnMonate .C Mindestalter.standard true = 198 ∧ beginnMonate .C Mindestalter.standard false = 246 ∧
    beginnMonate .C { qualifikationCD := true } true = 198 ∧
    beginnMonate .CE Mindestalter.standard true = beginnMonate .CE Mindestalter.standard false ∧
    beginnMonate .B { l17 := true } true = 186 := by
  decide

/-- Lehrlinge: Lehrfahrten und Theorie ab 17, Praxis ab 17 Jahren und 8 Monaten. -/
theorem fsg_lehrling_pruefung :
    lehrfahrtAlterErfuellt ⟨2009, 4, 1⟩ ⟨2026, 4, 1⟩ = true ∧ lehrfahrtAlterErfuellt ⟨2009, 4, 1⟩ ⟨2026, 3, 31⟩ = false ∧
    lehrlingPruefungAlterErfuellt false ⟨2009, 4, 1⟩ ⟨2026, 4, 1⟩ = .ja ∧
    lehrlingPruefungAlterErfuellt false ⟨2009, 4, 1⟩ ⟨2026, 3, 31⟩ = .nein ∧
    lehrlingPruefungAlterErfuellt true ⟨2009, 4, 1⟩ ⟨2026, 12, 1⟩ = .ja ∧
    lehrlingPruefungAlterErfuellt true ⟨2009, 4, 1⟩ ⟨2026, 11, 30⟩ = .nein := by
  decide

/-- Alkohol: genau 0,1 Promille oder 0,05 mg/l sind erlaubt, darüber nicht; für Klasse F nur bis zum 20. Geburtstag, ohne Ausbildungsfahrt und ohne F gilt diese Grenze nicht. -/
theorem fsg_alkohol_grenzen :
    verletztAlkoholGrenze true false ⟨2000, 1, 1⟩ ⟨2026, 5, 1⟩ (.blut 10) = false ∧
    verletztAlkoholGrenze true false ⟨2000, 1, 1⟩ ⟨2026, 5, 1⟩ (.blut 11) = true ∧
    verletztAlkoholGrenze true false ⟨2000, 1, 1⟩ ⟨2026, 5, 1⟩ (.atemluft 5) = false ∧
    verletztAlkoholGrenze true false ⟨2000, 1, 1⟩ ⟨2026, 5, 1⟩ (.atemluft 6) = true ∧
    verletztAlkoholGrenze false true ⟨2006, 5, 2⟩ ⟨2026, 5, 1⟩ (.blut 11) = true ∧
    verletztAlkoholGrenze false true ⟨2006, 5, 1⟩ ⟨2026, 5, 1⟩ (.blut 11) = false ∧
    verletztAlkoholGrenze false false ⟨2008, 1, 1⟩ ⟨2026, 5, 1⟩ (.blut 49) = false := by
  decide

/-- Mit 17 genügt ohne die drei Merkmale nichts; die Klasse F ohne Einschränkung gibt es erst mit 18. -/
theorem fsg_klasse_f_siebzehn : klasseFErfuellt ⟨2009, 3, 1⟩ ⟨2026, 3, 1⟩ .nein .nein .nein = .nein := by
  decide

/-- Am 29. Februar Geborene: an den Tagen zwischen den beiden Zählungen offen, davor nein, danach ja. -/
theorem fsg_beginn_schaltjahr :
    ausbildungAlterErfuellt ⟨2008, 2, 29⟩ ⟨2025, 8, 27⟩ .B Mindestalter.standard false = .nein ∧
    ausbildungAlterErfuellt ⟨2008, 2, 29⟩ ⟨2025, 8, 28⟩ .B Mindestalter.standard false = .offen ∧
    ausbildungAlterErfuellt ⟨2008, 2, 29⟩ ⟨2025, 8, 29⟩ .B Mindestalter.standard false = .ja ∧
    ausbildungAlterErfuellt ⟨2012, 2, 29⟩ ⟨2026, 12, 28⟩ .AM Mindestalter.standard false = .offen ∧
    ausbildungAlterErfuellt ⟨2012, 2, 29⟩ ⟨2026, 12, 29⟩ .AM Mindestalter.standard false = .ja ∧
    ausbildungAlterErfuellt ⟨2008, 2, 29⟩ ⟨2024, 8, 28⟩ .B Mindestalter.standard true = .offen ∧
    lehrlingPruefungAlterErfuellt true ⟨2008, 2, 29⟩ ⟨2025, 10, 28⟩ = .offen ∧
    lehrlingPruefungAlterErfuellt true ⟨2008, 2, 29⟩ ⟨2025, 10, 29⟩ = .ja := by
  decide +kernel

/-- Geburtstage am 31.: Beide Zählungen fallen auf denselben Tag. -/
theorem fsg_beginn_monatsende :
    ausbildungAlterErfuellt ⟨2008, 8, 31⟩ ⟨2026, 2, 27⟩ .B Mindestalter.standard false = .nein ∧
    ausbildungAlterErfuellt ⟨2008, 8, 31⟩ ⟨2026, 2, 28⟩ .B Mindestalter.standard false = .ja ∧
    ausbildungAlterErfuellt ⟨2008, 5, 31⟩ ⟨2025, 11, 29⟩ .B Mindestalter.standard false = .nein ∧
    ausbildungAlterErfuellt ⟨2008, 5, 31⟩ ⟨2025, 11, 30⟩ .B Mindestalter.standard false = .ja := by
  decide +kernel

/-- Vor dem 1. März 2017 sagt das Modell nichts zum Ausbildungsbeginn. -/
theorem fsg_beginn_stichtag :
    ausbildungAlterErfuellt ⟨1990, 1, 15⟩ ⟨2017, 2, 28⟩ .B Mindestalter.standard false = .offen ∧
    ausbildungAlterErfuellt ⟨1990, 1, 15⟩ ⟨2017, 3, 1⟩ .B Mindestalter.standard false = .ja := by
  decide +kernel

/-- § 6 Abs 3 Satz 2 neben den Stufen der StVO: 19 Jahre, Klasse F, 0,3 Promille. -/
theorem fsg_klasse_f_alkohol_neben_stvo :
    verletztAlkoholGrenze false true ⟨2007, 5, 1⟩ ⟨2026, 12, 1⟩ (.blut 30) = true ∧
    AustrianLawLean.StVO.Alkohol.stufe {} (.blut 30) = .keinVerstoss := by
  decide

/-- Sind es ganze Jahre (L17 bei A2: 192 Monate), zählt auch für den am 29. Februar Geborenen im Schaltjahr erst der 29. Februar. -/
theorem fsg_beginn_ganze_jahre :
    ausbildungAlterErfuellt ⟨2008, 2, 29⟩ ⟨2024, 2, 28⟩ .A2 { l17 := true } false = .nein ∧
    ausbildungAlterErfuellt ⟨2008, 2, 29⟩ ⟨2024, 2, 29⟩ .A2 { l17 := true } false = .ja := by
  decide +kernel

end AustrianLawLean.FSG.Mindestalter6
