/-!
# Salzburger Campingplatzgesetz (S.CampG): Begriff „Campingplatz“ und Erlöschen (§ 2 Z 2, § 7 Abs 2, § 12 S.CampG)

Fassung: RIS, Landesrecht Salzburg, Fassung vom 14. Dezember 2026, CC BY 4.0. Gesetz vom 24. April 2013 über das Campingplatzwesen im Land Salzburg (Salzburger Campingplatzgesetz – S.CampG), LGBl Nr 44/2013 (Gesetzesnummer `20000849`). Dokumentnummern: § 2 (`LSB40031099`, ab 1. August 2026), § 7 (`LSB40014882`, ab 1. Juli 2013), § 12 (`LSB40014887`, ab 1. Juli 2013), § 16 (`LSB40031106`, ab 16. Juli 2026). Das Gesetz hat die Fassung LGBl Nr 64/2026; § 2 in dieser Fassung gilt nach § 16 Abs 10 ab dem auf die Kundmachung folgenden Monatsersten (1. August 2026). Das Außerkrafttreten des Gesetzes von 1966 regelt § 16 Abs 1; ein Außerkrafttreten des S.CampG selbst steht nicht im Text.

Zitate:
* **§ 2 Z 2 S.CampG (Auszug):** „Campingplatz: Grundstück(e) oder Grundstücksteil(e), die im Rahmen des Tourismus für Zwecke des Aufstellens von Zelten, Wohnmobilen, Wohnwagen oder Mobilheimen oder des Überlassens aufgestellter Wohnwagen oder Mobilheime … bereitgestellt oder genutzt werden. Eine Bereitstellung bzw Nutzung muss länger als eine Woche im Kalenderjahr erfolgen, auf mindestens zehn Gäste ausgerichtet sein und mindestens sechs Stellplätze umfassen; beim Aufstellen oder Überlassen von Mobilheimen gilt diese Voraussetzung bereits ab dem ersten Stellplatz mit Mobilheim als erfüllt.“
* **§ 7 Abs 2 S.CampG:** „Die Bewilligung erlischt, wenn das Vorhaben nicht binnen fünf Jahren nach Eintritt der Rechtkraft verwirklicht ist.“
* **§ 12 Abs 1 lit c S.CampG:** „… der Betrieb über mehr als drei Jahre nicht mehr ausgeübt worden ist und dies von der Behörde mit Bescheid festgestellt wird.“
* **§ 12 Abs 2 S.CampG:** „Die Einrichtungen sind binnen angemessener Frist, längstens jedoch binnen drei Jahren ab Erlöschen des Betriebsrechts zu beseitigen.“
* **§ 12 Abs 3 S.CampG:** „Die Fristen gemäß Abs 1 lit c und Abs 2 können über Ansuchen einmalig um zwei Jahre verlängert werden, wenn dafür besonders berücksichtigungswürdige Gründe glaubhaft gemacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 14. Dezember 2026 im RIS (VwGH, Suchwort ‚Campingplatz‘, Treffer zum Salzburger Gesetz):
* **VwGH 14. August 2020, Ro 2020/06/0006 (ECLI:AT:VWGH:2020:RO2020060006.J01):** »Dem eindeutigen Wortlaut des § 2 Z 2 Slbg CampingplatzG 2013 nach ist ein Campingplatz ein Grundstück oder Grundstücksteil oder mehrere Grundstücke, das bzw. die zum Campen für wenigstens zehn Gäste länger als eine Woche bereitgestellt wird bzw. werden. … das Erfordernis ‚länger als eine Woche‘ bezieht sich aber auf die Bereitstellung und nicht auf die Dauer des Aufenthaltes der Gäste.« Das Modell folgt dieser Auslegung: die Woche ist eine Dauer der Bereitstellung im Kalenderjahr.
* **VwGH 30. September 2019, Ra 2019/01/0312 (ECLI:AT:VWGH:2019:RA2019010312.L10):** Die Definitionen von Campingplatz, Campieren und Stellplatz zeigen gemeinsam, dass auch das Aufstellen von Wohnmobilen als Zweck eines Campingplatzes gilt. Das Modell hat diesen Satz nicht übernommen, weil es Wohnmobile hier nicht unterscheidet.

Zu § 7 Abs 2 und § 12 keine Entscheidung gefunden.

## Befunde

* **Die Woche ist die Dauer der Bereitstellung, nicht des Aufenthalts (`woche_grenze`):** Bei zehn Gästen und sechs Stellplätzen erfüllt eine Bereitstellung an acht Tagen im Jahr die Mengen-Voraussetzungen des § 2 Z 2 zweiter Satz, eine an sieben Tagen nicht. Die Aufenthaltsdauer der Gäste kommt im Modell nicht vor (VwGH Ro 2020/06/0006).
* **Die Stellplatz-Grenze fällt bei Mobilheimen weg (`sechs_grenze`, `mobilheim_ab_erstem`):** Mit Mobilheimen genügt ein Stellplatz für die Mengen-Voraussetzungen, die Gästezahl bleibt bei zehn (Lesart, siehe unten).
* **Die Bewilligung erlischt nach fünf Jahren, wenn das Vorhaben nicht verwirklicht ist (`erlischt_grenze`, `erlischt_vor_ablauf_nie`):** Nach genau fünf Jahren besteht sie noch, nach sechs ganzen Jahren ist sie erloschen; bis fünf Jahre erlischt sie nie, und ist das Vorhaben verwirklicht, erlischt sie nach § 7 Abs 2 gar nicht (`erlischt_verwirklicht_nie`). Bruchteile von Jahren (zwischen fünf und sechs Jahren ist die Frist schon abgelaufen) kennt das Modell nicht.
* **Das Betriebsrecht erlischt nach mehr als drei Jahren Stillstand, wenn die Behörde das mit Bescheid feststellt (`leerstand_grenze`):** Das Modell verknüpft die Schwelle mit der Feststellung durch Bescheid (`&& festgestellt`). Ist die Frist um zwei Jahre verlängert, liegt die Schwelle bei fünf Jahren (`leerstand_verlaengert`). Gezählt werden ganze, genau abgelaufene Jahre (Lesart 3).
* **Die Beseitigungsfrist ist höchstens fünf Jahre (`beseitigung_hoechstens_fuenf`):** Drei Jahre, und einmal zwei weitere, wenn die Behörde verlängert.

**Annahmen (Lesarten):** (0) `mengenErfuellt` prüft nur den zweiten Satz von § 2 Z 2 (Dauer, Gäste, Stellplätze, Mobilheime). Der erste Satz (Bereitstellung oder Nutzung im Rahmen des Tourismus für die genannten Zwecke) ist vorausgesetzt, nicht geprüft; ein `true` heißt daher nicht schon „Campingplatz“, ein `false` aber „kein Campingplatz“ (bei Mobilheimen unter Lesart 2). Die Stellplätze benachbarter Grundstücke im räumlichen Naheverhältnis zählt der Anwender selbst zusammen (dritter Satz). (1) „länger als eine Woche“ ist ein Zeitraum von mehr als sieben Tagen im Kalenderjahr. (2) „diese Voraussetzung“ im Mobilheim-Satz meint die Zahl von sechs Stellplätzen; die Gästezahl von zehn bleibt. (3) Jahre sind ganze, genau abgelaufene Jahre; die Zeitberechnung ist nicht modelliert. (4) Die Verlängerung nach § 12 Abs 3 ist eine Entscheidung der Behörde, die das Modell als Tatsache (`verlaengert`) übernimmt; die Glaubhaftmachung ist eine Wertung und nicht modelliert. (5) Die Bewilligung erlischt nach § 7 Abs 2 nur, wenn das Vorhaben nicht verwirklicht ist; das Modell nimmt die Verwirklichung als Tatsache (`verwirklicht`) auf.

## Nicht modelliert

Der erste Satz von § 2 Z 2 (Tourismus, Zwecke, Abstellen von Kraftfahrzeugen), der dritte (Zusammenzählen der Stellplätze bei räumlichem Naheverhältnis, unabhängig vom Eigentümer) und der vierte (entgeltlich oder unentgeltlich, öffentlich oder für geladene Gäste: gleichgültig), die Übergangsregel des § 16 Abs 12 (vier Monate für Anlagen, die erst nach § 2 Z 2 idF LGBl Nr 64/2026 bewilligungspflichtig sind). Die übrigen Begriffe in § 2 (Campieren, Zelt, Wohnmobil, Wohnwagen, Zubehör, Einrichtung, wesentliche Änderung), die Wohnmobil-Campingplätze in § 2 Z 2a und § 12a, die Ausnahmen in § 1 Abs 2, das Ansuchen und die Verhandlung (§§ 3 bis 6), die Bestandrechte nach § 8a, die Aufsicht nach § 10 und das Campieren außerhalb nach § 13. Erlöschen, Einstellung, Wohnmobil-Campingplätze und Übergang stehen in `SbgCampG.Verfahren`, die Strafen in `SbgCampG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Z 2, 7 Abs 2, 12 S.CampG, VwGH Ro 2020/06/0006 | `woche_grenze`, `gaeste_grenze`, `sechs_grenze`, `mobilheim_ab_erstem`, `erlischt_grenze`, `leerstand_grenze`, `erlischt_verwirklicht_nie`, `beseitigung_hoechstens_fuenf`

namespace AustrianLawLean.SbgCampG.Begriff

/-! ## Begriff „Campingplatz“ (§ 2 Z 2) -/

/-- Die für den Begriff nötigen Tatsachen einer Bereitstellung. Alle Felder ohne Voreinstellung. -/
structure Bereitstellung where
  tageImJahr : Nat
  gaeste : Nat
  stellplaetze : Nat
  mobilheimStellplaetze : Nat

/-- § 2 Z 2 zweiter Satz (nur die Mengen-Voraussetzungen): mehr als eine Woche (Lesart: mehr als sieben Tage) im Kalenderjahr, mindestens zehn Gäste, mindestens sechs Stellplätze; mit Mobilheimen genügt ein Stellplatz für die Stellplatz-Zahl (Lesart). Der erste Satz (im Rahmen des Tourismus, für die genannten Zwecke) ist nicht geprüft: `false` heißt „kein Campingplatz“, `true` nur „Mengen erfüllt“. -/
def mengenErfuellt (b : Bereitstellung) : Bool :=
  decide (7 < b.tageImJahr) && decide (10 ≤ b.gaeste) &&
    (decide (6 ≤ b.stellplaetze) || decide (1 ≤ b.mobilheimStellplaetze))

theorem woche_grenze :
    mengenErfuellt ⟨7, 10, 6, 0⟩ = false ∧ mengenErfuellt ⟨8, 10, 6, 0⟩ = true := by
  decide

theorem gaeste_grenze :
    mengenErfuellt ⟨8, 9, 6, 0⟩ = false ∧ mengenErfuellt ⟨8, 10, 6, 0⟩ = true := by
  decide

theorem sechs_grenze :
    mengenErfuellt ⟨8, 10, 5, 0⟩ = false ∧ mengenErfuellt ⟨8, 10, 6, 0⟩ = true := by
  decide

theorem mobilheim_ab_erstem :
    mengenErfuellt ⟨8, 10, 0, 1⟩ = true ∧ mengenErfuellt ⟨8, 9, 0, 1⟩ = false := by
  decide

theorem mobilheim_schwelle :
    mengenErfuellt ⟨8, 10, 0, 0⟩ = false ∧ mengenErfuellt ⟨8, 10, 0, 1⟩ = true := by
  decide

/-! ## Erlöschen der Bewilligung (§ 7 Abs 2) -/

/-- § 7 Abs 2: die Bewilligung erlischt, wenn das Vorhaben nicht binnen fünf Jahren nach Rechtskraft verwirklicht ist (Lesart: ganze Jahre). Die Verwirklichung ist eine Tatsache (`verwirklicht`). -/
def bewilligungErlischt (jahreSeitRechtskraft : Nat) (verwirklicht : Bool) : Bool :=
  !verwirklicht && decide (5 < jahreSeitRechtskraft)

theorem erlischt_grenze :
    bewilligungErlischt 5 false = false ∧ bewilligungErlischt 6 false = true := by
  decide

/-- Ist das Vorhaben verwirklicht, erlischt die Bewilligung nach § 7 Abs 2 nie, gleich wie viele Jahre vergangen sind. -/
theorem erlischt_verwirklicht_nie (j : Nat) :
    bewilligungErlischt j true = false := by
  simp [bewilligungErlischt]

theorem erlischt_vor_ablauf_nie (j : Nat) (h : j ≤ 5) : bewilligungErlischt j false = false := by
  unfold bewilligungErlischt
  simp only [Bool.not_false, Bool.true_and, decide_eq_false_iff_not]
  omega

/-! ## Erlöschen des Betriebsrechts und Beseitigung (§ 12) -/

/-- § 12 Abs 1 lit c: mehr als drei Jahre ohne Betrieb, festgestellt mit Bescheid; die Frist kann nach § 12 Abs 3 einmal um zwei Jahre verlängert sein (Tatsache `verlaengert`). -/
def leerstandErloeschen (jahreOhneBetrieb : Nat) (verlaengert festgestellt : Bool) : Bool :=
  decide ((if verlaengert then 5 else 3) < jahreOhneBetrieb) && festgestellt

theorem leerstand_grenze :
    leerstandErloeschen 3 false true = false ∧ leerstandErloeschen 4 false true = true ∧
      leerstandErloeschen 4 false false = false := by
  decide

theorem leerstand_verlaengert :
    leerstandErloeschen 4 true true = false ∧ leerstandErloeschen 5 true true = false ∧
      leerstandErloeschen 6 true true = true := by
  decide

/-- § 12 Abs 2 und 3: die Einrichtungen sind längstens drei Jahre nach Erlöschen zu beseitigen, einmal um zwei Jahre verlängert, wenn die Behörde verlängert hat. -/
def beseitigungsFristJahre (verlaengert : Bool) : Nat :=
  if verlaengert then 5 else 3

theorem beseitigung_ohne_verlaengerung : beseitigungsFristJahre false = 3 := by
  decide

theorem beseitigung_mit_verlaengerung : beseitigungsFristJahre true = 5 := by
  decide

theorem beseitigung_hoechstens_fuenf (v : Bool) : beseitigungsFristJahre v ≤ 5 := by
  cases v <;> decide

/-! ## Die allgemeinen Sätze an Zahlen -/

/-- Drei Jahre nach Rechtskraft ist die nicht verwirklichte Bewilligung nicht erloschen (`erlischt_vor_ablauf_nie`), eine verwirklichte nach zwölf Jahren auch nicht (`erlischt_verwirklicht_nie`), und die Beseitigungsfrist mit Verlängerung bleibt bei höchstens fünf Jahren (`beseitigung_hoechstens_fuenf`). -/
example : bewilligungErlischt 3 false = false ∧ bewilligungErlischt 12 true = false ∧
    beseitigungsFristJahre true ≤ 5 :=
  ⟨erlischt_vor_ablauf_nie 3 (by decide), erlischt_verwirklicht_nie 12, beseitigung_hoechstens_fuenf true⟩

end AustrianLawLean.SbgCampG.Begriff
