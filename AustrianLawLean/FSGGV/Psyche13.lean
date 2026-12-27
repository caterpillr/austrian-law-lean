import AustrianLawLean.FSG.Massnahmen24
import AustrianLawLean.FSGGV.Zucker

/-!
# Psyche, Alkohol, Drogen und Medikamente, Nieren, andere Leiden (FSG-GV §§ 13 bis 16)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Führerscheingesetz-Gesundheitsverordnung, Gesetzesnummer `10012726`: § 13 (`NOR40037067`), § 14 (`NOR40037068`), § 15 (`NOR40037069`), § 16 (`NOR12158018`).

§ 13 Abs 1 Satz 2 FSG-GV: „Wenn sich aus der Vorgeschichte oder bei der Untersuchung der Verdacht einer psychischen Erkrankung ergibt, der die psychische Eignung zum Lenken eines Kraftfahrzeuges einschränken oder ausschließen würde, ist eine psychiatrische fachärztliche Stellungnahme beizubringen, die die kraftfahrspezifische Leistungsfähigkeit mitbeurteilt.“

§ 14 Abs 1 Satz 1 FSG-GV: „Personen, die von Alkohol, einem Sucht- oder Arzneimittel abhängig sind oder den Konsum dieser Mittel nicht so weit einschränken können, daß sie beim Lenken eines Kraftfahrzeuges nicht beeinträchtigt sind, darf, soweit nicht Abs. 4 anzuwenden ist, eine Lenkberechtigung weder erteilt noch belassen werden.“

§ 14 Abs 2 FSG-GV: „Lenker von Kraftfahrzeugen, bei denen ein Alkoholgehalt des Blutes von 1,6 g/l (1,6 Promille) oder mehr oder der Atemluft von 0,8 mg/l oder mehr festgestellt wurde, haben ihre psychologische Eignung zum Lenken von Kraftfahrzeugen durch eine verkehrspsychologische Stellungnahme nachzuweisen.“

§ 14 Abs 3 FSG-GV: „Personen, die ohne abhängig zu sein, in einem durch Sucht- oder Arzneimittel beeinträchtigten Zustand ein Kraftfahrzeug gelenkt haben, darf eine Lenkberechtigung weder erteilt noch belassen werden, es sei denn, sie haben ihre Eignung zum Lenken von Kraftfahrzeugen durch eine verkehrspsychologische und eine fachärztliche Stellungnahme nachgewiesen.“

§ 14 Abs 4 FSG-GV: „Personen, die aus medizinischen Gründen Sucht- oder Arzneimittel erhalten, die geeignet sind, die Fahrtauglichkeit zu beeinträchtigen, darf nach einer befürwortenden fachärztlichen Stellungnahme eine Lenkberechtigung erteilt oder belassen werden.“

§ 14 Abs 5 FSG-GV: „Personen, die alkohol-, suchtmittel- oder arzneimittelabhängig waren oder damit gehäuften Mißbrauch begangen haben, ist nach einer befürwortenden fachärztlichen Stellungnahme und unter der Auflage ärztlicher Kontrolluntersuchungen eine Lenkberechtigung der Gruppe 1 zu erteilen oder wiederzuerteilen.“

§ 16 Abs 2 FSG-GV: „Personen, die an einer in den vorangehenden Bestimmungen nicht genannten Krankheit leiden, diese jedoch eine funktionelle Untauglichkeit bedeuten oder zur Folge haben kann, so daß dadurch beim Lenken eines Kraftfahrzeugs die Sicherheit im Straßenverkehr gefährdet wird, darf eine Lenkberechtigung weder erteilt noch belassen werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: VwGH zu den Normen „FSG-GV 1997 §13“ (27 Treffer, gespeichert) und „FSG-GV 1997 §14“ (88 Treffer, gespeichert). Gelesen sind die Kurzfassungen der unten genannten Rechtssätze. Zu §§ 15 und 16 nicht abgefragt.

* VwGH 14. 2. 2024, Ra 2021/11/0094 (ECLI:AT:VWGH:2024:RA2021110094.L02): Auch eine frühere Abhängigkeit oder früherer gehäufter Missbrauch schließt die ‚uneingeschränkte‘ Eignung aus (§ 14 Abs 5), es liegt eine bedingte vor.
* VwGH 21. 4. 2026, Ra 2025/11/0020 (ECLI:AT:VWGH:2026:RA2025110020.L01): »Gehäufter Missbrauch von Alkohol in der Vergangenheit bedingt - zwingend, ohne weitere Voraussetzungen - die Einschränkung der Lenkberechtigung durch die Auflage ärztlicher Kontrolluntersuchungen samt Befristung und einer amtsärztlichen Nachuntersuchung bei deren Ablauf«.
* VwGH 13. 3. 2023, Ro 2023/11/0002 (ECLI:AT:VWGH:2023:RO2023110002.J01): Für ‚gehäuften Missbrauch‘ genügt nicht »ein gelegentlicher wiederholter Missbrauch, sondern es muss sich um häufigen Missbrauch innerhalb relativ kurzer Zeit handeln«. Gelegentlicher Konsum ohne Fahren führt also nicht schon deshalb zu § 14 Abs 5.
* VwGH 13. 12. 2023, Ra 2021/11/0165 (ECLI:AT:VWGH:2023:RA2021110165.L04): »Eine völlige Alkoholabstinenz ist weder im FSG 1997 noch in der FSG-GV 1997 für die Bejahung der Bereitschaft zur Verkehrsanpassung gefordert.«
* VwGH 3. 11. 2022, Ra 2020/11/0076 (ECLI:AT:VWGH:2022:RA2020110076.L01): Ein erstmaliges Lenken mit 1,6 Promille oder mehr nimmt nicht allein schon die gesundheitliche Eignung; § 14 Abs 2 verlangt den Nachweis durch die verkehrspsychologische Stellungnahme.
* VwGH 16. 9. 2020, Ra 2019/11/0142 (ECLI:AT:VWGH:2020:RA2019110142.L02): § 14 Abs 3 verlangt »eine bestehende Beeinträchtigung, hervorgerufen durch Sucht- oder Arzneimittel schlechthin, aber nicht, dass die Beeinträchtigung durch eine bestimmte Substanz verursacht wurde«.

## Befunde

* **Befund:** Abhängigkeit schließt aus, außer § 14 Abs 4 (Mittel aus medizinischen Gründen mit befürwortender Stellungnahme) greift (`sucht_abhaengig`).
* **Befund:** Bei früherer Abhängigkeit oder gehäuftem Missbrauch ‚ist‘ die Lenkberechtigung nur der Gruppe 1 zu erteilen; für Gruppe 2 sagt Abs 5 nichts (`sucht_frueher`).
* **Befund:** Die Schwelle 1,6 Promille oder 0,8 mg/l verlangt die verkehrspsychologische Stellungnahme; sie deckt sich mit § 24 Abs 3 FSG, das dort zusätzlich ein amtsärztliches Gutachten anordnet (`sucht_schwelle_wie_fsg24`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 14 Abs 5 nennt ausdrücklich nur die Gruppe 1. Ob Gruppe 2 bei früherer Abhängigkeit geht, sagt der Text nicht (§ 14 Abs 1 betrifft die gegenwärtige).
* § 14 Abs 3 setzt voraus, dass die Person nicht abhängig ist; § 14 Abs 1 und Abs 3 schließen sich aus.

## Annahmen

* Abhängigkeit, Störungen und Gefährdung sind Wertungen der Sachverständigen. 1,6 g/l und 0,8 mg/l sind in Hundertstel g/l und Tausendstel mg/l angegeben (160 bzw. 800).
* `zulässig` heißt nur: diese Bestimmung steht nicht entgegen; die Behörde entscheidet nach dem Gutachten.

## Nicht modelliert

* Welche Substanzen als Sucht- oder Arzneimittel gelten und der Nachweis der Abhängigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13 bis 16 FSG-GV (psychische Störung, Sucht und Arzneimittel, 1,6 Promille, Nieren, Organtransplantation), VwGH Ra 2025/11/0020, Ro 2023/11/0002 | `sucht_abhaengig`, `sucht_frueher`, `sucht_schwelle_wie_fsg24`, `psyche_schwer`

set_option autoImplicit false

namespace AustrianLawLean.FSGGV.Psyche13

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSGGV.Eignung (Gruppe)
open AustrianLawLean.FSGGV.Zucker (Ausgang Folge)

private def nur (w : Wertung) (f : Folge) : Ausgang :=
  match w with
  | .nein => .nichtErteilbar
  | .offen => .offen
  | .ja => .unterBedingungen f

/-! ## § 13 Psyche -/

/-- § 13 Abs 1 Satz 1: Ausreichend frei von psychischen Krankheiten ist, bei wem keine Erscheinungsformen vorliegen, die eine Beeinträchtigung des Fahrverhaltens erwarten lassen.
    * @key p13/abs1/satz1 -/
def ausreichendFrei (beeintraechtigungZuErwarten : Wertung) : Wertung := nicht beeintraechtigungZuErwarten

theorem psyche_frei : ausreichendFrei .ja = .nein ∧ ausreichendFrei .nein = .ja ∧ ausreichendFrei .offen = .offen := by decide

/-- § 13 Abs 2: Besteht eine der vier Störungen (Z 1 schwere psychische Störung, Z 2 erhebliche geistige Behinderung, Z 3 schwerer pathologischer Alterungsprozess, Z 4 schwere persönlichkeitsbedingte Störung), nur, wenn das Gutachten auf Grund einer psychiatrischen Stellungnahme die Eignung bestätigt.
    Ohne eine davon regelt Abs 2 nichts.
    * @key p13/abs2/satz1, p13/abs2/z1, p13/abs2/z2, p13/abs2/z3, p13/abs2/z4, p13/abs2/s1 -/
def schwereStoerung (z1 z2 z3 z4 gutachtenBestaetigt : Wertung) : Ausgang :=
  match oder z1 (oder z2 (oder z3 z4)) with
  | .ja => nur gutachtenBestaetigt {}
  | _ => .offen

theorem psyche_schwer :
    schwereStoerung .ja .nein .nein .nein .ja = .unterBedingungen {} ∧ schwereStoerung .nein .ja .nein .nein .nein = .nichtErteilbar ∧
    schwereStoerung .nein .nein .ja .nein .offen = .offen ∧ schwereStoerung .nein .nein .nein .ja .ja = .unterBedingungen {} ∧
    schwereStoerung .nein .nein .nein .nein .nein = .offen ∧ schwereStoerung .offen .nein .nein .nein .nein = .offen := by
  decide

/-! ## § 14 Alkohol, Sucht- und Arzneimittel -/

/-- § 14 Abs 1 Satz 1 und Abs 4: Abhängig oder unfähig, den Konsum so weit einzuschränken: nicht erteilbar, außer Abs 4 ist anzuwenden (Mittel aus medizinischen Gründen und befürwortende Stellungnahme).
    * @key p14/abs1/satz1, p14/abs4 -/
def abhaengig (abhaengigOderNichtSteuerbar ausMedizinischenGruenden stellungnahmeBefuerwortend : Wertung) : Ausgang :=
  match abhaengigOderNichtSteuerbar, ausMedizinischenGruenden with
  | .ja, .ja => nur stellungnahmeBefuerwortend {}
  | .ja, .nein => .nichtErteilbar
  | _, _ => .offen

/-- § 14 Abs 4 für Personen, die aus medizinischen Gründen beeinträchtigende Mittel erhalten: erst nach einer befürwortenden fachärztlichen Stellungnahme.
    * @key p14/abs4 -/
def medizinisch (erhaeltBeeintraechtigendeMittel stellungnahmeBefuerwortend : Wertung) : Ausgang :=
  match erhaeltBeeintraechtigendeMittel with
  | .ja => nur stellungnahmeBefuerwortend {}
  | _ => .offen

theorem sucht_abhaengig :
    abhaengig .ja .nein .ja = .nichtErteilbar ∧ abhaengig .ja .ja .ja = .unterBedingungen {} ∧ abhaengig .ja .ja .nein = .nichtErteilbar ∧
    abhaengig .ja .offen .ja = .offen ∧ abhaengig .nein .nein .ja = .offen ∧
    medizinisch .ja .ja = .unterBedingungen {} ∧ medizinisch .ja .nein = .nichtErteilbar ∧ medizinisch .ja .offen = .offen ∧ medizinisch .nein .nein = .offen := by
  decide

/-- § 14 Abs 5: frühere Abhängigkeit oder gehäufter Missbrauch: Gruppe 1 nach befürwortender fachärztlicher Stellungnahme und mit der Auflage ärztlicher Kontrolluntersuchungen (nach § 2 Abs 1 mit Befristung und Nachuntersuchung). Für Gruppe 2 sagt der Satz nichts.
    * @key p14/abs5 -/
def frueher (g : Gruppe) (warAbhaengigOderGehaeufterMissbrauch stellungnahmeBefuerwortend : Wertung) : Ausgang :=
  match g, warAbhaengigOderGehaeufterMissbrauch with
  | .eins, .ja => nur stellungnahmeBefuerwortend { kontrollAuflage := true }
  | _, _ => .offen

theorem sucht_frueher :
    frueher .eins .ja .ja = .unterBedingungen { kontrollAuflage := true } ∧ frueher .eins .ja .nein = .nichtErteilbar ∧
    frueher .zwei .ja .ja = .offen ∧ frueher .eins .nein .ja = .offen ∧ frueher .eins .offen .ja = .offen ∧
    AustrianLawLean.FSGGV.Zucker.kontrolleOhneBefristung true false false = true := by
  decide

/-- § 14 Abs 2: Schwelle für die verkehrspsychologische Stellungnahme: Blut 1,6 g/l (in Hundertstel g/l: 160) oder Atemluft 0,8 mg/l (in Tausendstel mg/l: 800) oder mehr, nicht erst darüber.
    * @key p14/abs2 -/
def stellungnahmeWegenAlkohol (blutHundertstel atemTausendstel : Nat) : Bool := decide (160 ≤ blutHundertstel) || decide (800 ≤ atemTausendstel)

theorem sucht_schwelle :
    stellungnahmeWegenAlkohol 160 0 = true ∧ stellungnahmeWegenAlkohol 159 0 = false ∧ stellungnahmeWegenAlkohol 0 800 = true ∧
    stellungnahmeWegenAlkohol 0 799 = false ∧ stellungnahmeWegenAlkohol 159 799 = false := by
  decide

/-- Zum Vergleich: Bei einer Übertretung nach § 99 Abs 1 StVO (ab 1,6 Promille) ordnet § 24 Abs 3 FSG neben der verkehrspsychologischen Stellungnahme ein amtsärztliches Gutachten an (`Massnahmen24.gutachtenUndStellungnahmePflicht`). Die Stellungnahme nach § 14 Abs 2 ist mit dieser Anordnung dieselbe Untersuchung, das Gutachten kommt dazu. -/
theorem sucht_schwelle_wie_fsg24 :
    stellungnahmeWegenAlkohol 160 0 = true ∧
    AustrianLawLean.FSG.Massnahmen24.gutachtenUndStellungnahmePflicht
      ⟨.stvo1, ⟨2026, 9, 1⟩, false, false, []⟩ = .ja := by
  decide

/-- Wessen Stellungnahme § 14 Abs 2 und 3 verlangen: beim Alkohol ab der Schwelle die verkehrspsychologische, beim beeinträchtigten Fahren ohne Abhängigkeit die verkehrspsychologische und die fachärztliche. -/
inductive Nachweis where
  | verkehrspsychologisch
  | fachaerztlich
  deriving DecidableEq, Repr

/-- § 14 Abs 3: ohne abhängig zu sein, beeinträchtigt durch Sucht- oder Arzneimittel gefahren: nur mit beiden Nachweisen.
    * @key p14/abs3 -/
def beeintraechtigtGefahren (beeintraechtigtGelenkt nichtAbhaengig : Wertung) (nachweise : List Nachweis) : Ausgang :=
  match und beeintraechtigtGelenkt nichtAbhaengig with
  | .ja => nur (ofBool (nachweise.contains .verkehrspsychologisch && nachweise.contains .fachaerztlich)) {}
  | _ => .offen

theorem sucht_beeintraechtigt :
    beeintraechtigtGefahren .ja .ja [.verkehrspsychologisch, .fachaerztlich] = .unterBedingungen {} ∧
    beeintraechtigtGefahren .ja .ja [.verkehrspsychologisch] = .nichtErteilbar ∧ beeintraechtigtGefahren .ja .ja [.fachaerztlich] = .nichtErteilbar ∧
    beeintraechtigtGefahren .ja .ja [] = .nichtErteilbar ∧ beeintraechtigtGefahren .ja .nein [] = .offen ∧ beeintraechtigtGefahren .nein .ja [] = .offen ∧
    beeintraechtigtGefahren .offen .ja [] = .offen := by
  decide

/-- § 14 Abs 1 Satz 2: Bei Verdacht auf Abhängigkeit ist eine fachärztliche psychiatrische Stellungnahme beizubringen, bei Verdacht auf psychische Erkrankung eine psychiatrische nach § 13 Abs 1 Satz 2.
    * @key p14/abs1/satz2, p13/abs1/satz2 -/
def psychiatrischeStellungnahmeNoetig (verdachtAbhaengigkeit verdachtPsychisch : Wertung) : Wertung :=
  oder verdachtAbhaengigkeit verdachtPsychisch

theorem psyche_stellungnahme :
    psychiatrischeStellungnahmeNoetig .ja .nein = .ja ∧ psychiatrischeStellungnahmeNoetig .nein .ja = .ja ∧
    psychiatrischeStellungnahmeNoetig .nein .nein = .nein ∧ psychiatrischeStellungnahmeNoetig .offen .nein = .offen := by
  decide

/-! ## § 15 Nieren -/

/-- § 15: Schwere Niereninsuffizienz. Gruppe 1 kann nach befürwortender Stellungnahme des Facharztes unter Auflage der Kontrolluntersuchungen erteilt werden; Gruppe 2 nur in außergewöhnlichen, durch die Stellungnahme begründeten Fällen.
    * @key p15/abs1, p15/abs2 -/
def niere (g : Gruppe) (stellungnahmeBefuerwortend aussergewoehnlichBegruendet : Wertung) : Ausgang :=
  match g with
  | .eins => nur stellungnahmeBefuerwortend { kontrollAuflage := true }
  | .zwei => nur (und stellungnahmeBefuerwortend aussergewoehnlichBegruendet) { kontrollAuflage := true, umfang := .nurAusnahmefall }

theorem niere_faelle :
    niere .eins .ja .nein = .unterBedingungen { kontrollAuflage := true } ∧ niere .eins .nein .ja = .nichtErteilbar ∧
    niere .zwei .ja .ja = .unterBedingungen { kontrollAuflage := true, umfang := .nurAusnahmefall } ∧ niere .zwei .ja .nein = .nichtErteilbar ∧
    niere .zwei .nein .ja = .nichtErteilbar ∧ niere .zwei .ja .offen = .offen := by
  decide

/-! ## § 16 Andere Leiden -/

/-- § 16 Abs 1: Organtransplantation oder Implantat, das sich auf die Fahrtüchtigkeit auswirken kann: nur nach befürwortender Stellungnahme des zuständigen Facharztes und gegebenenfalls Kontrolluntersuchungen. Sonst regelt der Satz nichts.
    * @key p16/abs1 -/
def implantat (transplantiertOderImplantat kannSichAuswirken stellungnahmeBefuerwortend : Wertung) : Ausgang :=
  match und transplantiertOderImplantat kannSichAuswirken with
  | .ja => nur stellungnahmeBefuerwortend { ermessen := .erforderlichenfalls }
  | _ => .offen

/-- § 16 Abs 2, Auffangregel: nicht genannte Krankheit, die eine funktionelle Untauglichkeit bedeuten oder zur Folge haben kann, sodass die Verkehrssicherheit gefährdet wird: nicht erteilbar. Ohne diese Gefährdung regelt der Satz nichts.
    * @key p16/abs2 -/
def anderesLeiden (nichtGenannt gefaehrdetVerkehrssicherheit : Wertung) : Ausgang :=
  match und nichtGenannt gefaehrdetVerkehrssicherheit with
  | .ja => .nichtErteilbar
  | _ => .offen

theorem andere_leiden :
    implantat .ja .ja .ja = .unterBedingungen { ermessen := .erforderlichenfalls } ∧ implantat .ja .ja .nein = .nichtErteilbar ∧
    implantat .ja .nein .nein = .offen ∧ implantat .nein .ja .nein = .offen ∧ implantat .ja .ja .offen = .offen ∧
    anderesLeiden .ja .ja = .nichtErteilbar ∧ anderesLeiden .ja .nein = .offen ∧ anderesLeiden .nein .ja = .offen ∧ anderesLeiden .ja .offen = .offen := by
  decide

end AustrianLawLean.FSGGV.Psyche13
