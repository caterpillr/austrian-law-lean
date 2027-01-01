import AustrianLawLean.Sozialhilfe

/-!
# Fall 2.7: Selma allein mit Kind in Wien

## Sachverhalt

Selma (34) lebt in Wien allein mit ihrem Sohn Jonas (8), österreichische Staatsbürgerin, Hauptwohnsitz in der
gemeinsamen Mietwohnung. Sie arbeitet in Teilzeit und verdient 600 Euro netto im Monat; Familienbeihilfe
und Kinderabsetzbetrag kommen dazu. Ihr Sparbuch hat 3 000 Euro. Die Wohnung kostet 800 Euro im Monat
(Restmiete nach Abzug sonstiger Leistungen, alle zwei Personen in der Bedarfsgemeinschaft, niemand sonst im
Haushalt). Sie beantragt die Wiener Mindestsicherung samt Mietbeihilfe. Ihre Nachbarin Tamara (ebenfalls
alleinerziehend mit einem Kind) verdient 1 700 Euro netto und zahlt für ihre 60 Quadratmeter 700 Euro
Wohnungsaufwand; sie fragt nach Wohnbeihilfe. Selmas Bruder Daniel lebt in Linz, ist allein, verdient 400 Euro
netto in einem neuen Minijob neben der Sozialhilfe und hat 9 000 Euro Erspartes. Ihre Cousine Aylin in Linz
ist subsidiär Schutzberechtigte. Niemand von ihnen hat einen Behindertenpass. Selma stellt den Antrag am
15. Jänner 2027; die Beträge richten sich nach diesem Tag.

Wie viel Mindestsicherung und Mietbeihilfe bekommt Selma? Warum bekommt sie keine Wohnbeihilfe, Tamara aber
schon? Was ändert sich in Oberösterreich für Jonas, Daniel und Aylin?

## Was der Fall zeigt

Drei Ebenen greifen ineinander: das Sozialhilfe-Grundsatzgesetz des Bundes (Rahmen), die Landesgesetze
(Wien: WMG, WWBG; Oberösterreich: Oö. SOHAG) und die jährlich kundgemachten Beträge.

* **Mindestsicherung in Wien:** Mindeststandard Selma 1 270,48 Euro (Alleinerziehende, § 8 Abs 2 Z 1 lit b
  WMG), Jonas 343,03 Euro; Summe 1 613,51 Euro, minus 600 Euro Einkommen gleich 1 013,51 Euro
  (`selma_mindestsicherung`). Die Familienbeihilfe wird nicht angerechnet (§ 10 Abs 6 Z 1 WMG), die Ersparnisse
  von 3 000 Euro liegen unter dem Vermögensfreibetrag von 7 622,88 Euro.
* **Mietbeihilfe:** Die Restmiete von 800 Euro liegt knapp unter der Obergrenze für Alleinerziehende mit einem Kind
  (801,67 Euro, WMG-VO 2027); nach Abzug der Grundbeträge (317,62 plus 85,76 Euro) bleiben 396,62 Euro
  Mietbeihilfe (`selma_mietbeihilfe`). Im Dezember 2026 hätte die Obergrenze von 776,06 Euro gedeckelt und es wären
  385,57 Euro gewesen (`selma_mietbeihilfe_2026`).
* **Wohnbeihilfe nur ohne Mindestsicherung:** Selma bekommt keine Wohnbeihilfe, solange sie Leistungen nach
  dem WMG bezieht (§ 3 Abs 5 WWBG, `selma_keine_wohnbeihilfe`); Tamara bekommt 384,85 Euro im Modell
  (`tamara_wohnbeihilfe`: Mindesthaushaltseinkommen 1 613,50 Euro erreicht, anrechenbar 520,20 Euro,
  zumutbar 135,35 Euro).
* **Oberösterreich:** Jonas hätte dort 25 % statt 27 % (Annahme: gleicher Basiswert wie die Wiener
  Mindeststandards), 317,62 statt 343,03 Euro (`jonas_in_linz`). Daniels Freibetrag bei Erwerbsaufnahme ist 35 %
  von 400 Euro, also 140 Euro, unter der Grenze von 20 % des Basiswerts (`daniel_freibetrag`); von den 9 000 Euro
  sind 1 377,12 Euro über dem Schonvermögen (`daniel_vermoegen`). Aylin bekommt nach Landesrecht gar nichts,
  obwohl das Grundsatzgesetz Kernleistungen zuließe (`aylin_ausgeschlossen`).

## Stand 1. Jänner 2027

Der Fall rechnet das geltende Landesrecht. Seit 30. Dezember 2026 gibt es neue Grundsätze (`SHGG.Saetze2027`): Für Kinder sind
höchstens 25 % vorgesehen (Wien zahlt 27 %), für Alleinerziehende verpflichtende Zuschläge. Die Länder haben dafür zwölf Monate; bis
dahin ändert sich für Selma und Jonas nichts.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, für die WMG-VO 2027 am 1. Jänner 2027, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
Sozialhilfe-Grundsatzgesetz § 4 (`NOR40214603`), § 5 (`NOR40269821`), § 7 (`NOR40269822`); WMG § 4
(`LWI40012397`), § 8 (`LWI40017903`), § 9 (`LWI40017912`), § 10 (`LWI40017624`), § 12 (`LWI40017904`), WMG-VO 2026
Art. 1 §§ 1 bis 3 (`LWI40017914`, `LWI40017915`, `LWI40017916`), WMG-VO 2027 Art. 1 §§ 1 bis 3 (`LWI40018500`,
`LWI40018501`, `LWI40018502`); Wiener Wohnbeihilfegesetz §§ 3 bis 8
(`LWI40017897`, `LWI40017898`, `LWI40017471`, `LWI40017472`, `LWI40017899`, `LWI40017474`); Oö. SOHAG § 5
(`LOO40020507`), § 7 (`LOO40026608`), § 15 (`LOO40023705`), § 16 (`LOO40020518`).

## Nicht modelliert

* Der Basiswert in Oberösterreich (Netto-Ausgleichszulagen-Richtsatz) wird hier nur **angenommen**; er ist
  nicht aus einer oberösterreichischen Kundmachung belegt. Der Wiener Richtwert 6,67 Euro stammt aus der
  letzten im RIS kundgemachten Verordnung (BGBl. II Nr. 81/2023); seit 1. April 2026 liegt er nach § 5
  Abs 2 RichtWG um höchstens ein Prozent höher (höchstens 6,74 Euro, Verlautbarung der Statistik
  Österreich, nicht im RIS). Tamaras Wohnbeihilfe ist daher um einen kleinen Betrag zu niedrig
  angesetzt.
* Zurechnung zur Bedarfsgemeinschaft nach § 7 Abs 2 WMG, Mitwirkungspflichten (Einsatz der Arbeitskraft),
  Kürzungen, Einkommen im Einzelnen, Unterhaltsansprüche von Jonas (§ 7 Abs 3 und 4 WMG), Verfahren.
* Ob in Wien ein Prozent-Freibetrag bei Erwerbsaufnahme besteht (`Sozialhilfe.erwerbsfreibetrag` gibt für
  Wien `none`). Der Rest von Landesrecht in sieben Ländern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 2.7: Selma allein mit Kind in Wien (Mindestsicherung, Mietbeihilfe, Wohnbeihilfe, Oberösterreich) | `selma_mindestsicherung`, `selma_mietbeihilfe`, `tamara_wohnbeihilfe`, `aylin_ausgeschlossen`

namespace AustrianLawLean.Faelle.Alleinerziehend

open WMG.Mindeststandards WMG.Anrechnung WMG.Mietbeihilfe WWBG.Wohnbeihilfe

/-- Tag des Antrags; aus ihm folgen die Beträge der Verordnung. -/
def antragstag : Grundlagen.Datum := ⟨2027, 1, 15⟩

/-- Selmas Bedarfsgemeinschaft: Selma (alleinerziehend, Z 1 lit b) und Jonas (Z 7). -/
def bedarfsgemeinschaft : List Konstellation := [.alleinstehend, .minderjaehrig]

/-- Teil 1: Wiener Mindestsicherung. 1 270,48 plus 343,03 Euro gleich 1 613,51 Euro; Einkommen 600 Euro
    (Familienbeihilfe zählt nicht); der Freibetrag von 7 622,88 Euro zählt einmal, weil nur Selma volljährig und
    damit anspruchsberechtigt ist (§ 7 Abs 1 WMG), 3 000 Euro Ersparnisse liegen darunter;
    die Monatsleistung beträgt 1 013,51 Euro. -/
theorem selma_mindestsicherung :
    mindeststandardSummeAm antragstag bedarfsgemeinschaft = some 161351 ∧
    anspruchAm antragstag {} bedarfsgemeinschaft 0 60000 300000 = some (.monatlich 101351) := by
  decide

/-- Teil 2: Mietbeihilfe. Die Restmiete 800 Euro liegt unter der Obergrenze 801,67 Euro (Alleinerziehende
    mit einem Kind); abzüglich der Grundbeträge 317,62 und 85,76 Euro bleiben 396,62 Euro. -/
theorem selma_mietbeihilfe :
    obergrenzeAm antragstag (.alleinerziehend 1) = some 80167 ∧ 80000 < 80167 ∧
    grundbetragSummeAm antragstag bedarfsgemeinschaft = some 40338 ∧
    mietbeihilfeAm antragstag true 80000 2 (.alleinerziehend 1) bedarfsgemeinschaft = some 39662 := by
  decide

/-- Teil 2, Vergleich: Im Dezember 2026 übersteigt die Restmiete die Obergrenze 776,06 Euro; es wären 385,57 Euro. -/
theorem selma_mietbeihilfe_2026 :
    obergrenzeAm ⟨2026, 12, 15⟩ (.alleinerziehend 1) = some 77606 ∧ 77606 < 80000 ∧
    mietbeihilfeAm ⟨2026, 12, 15⟩ true 80000 2 (.alleinerziehend 1) bedarfsgemeinschaft = some 38557 := by
  decide

/-- Teil 3: Selma bezieht Leistungen nach dem WMG, daher keine Wohnbeihilfe (§ 3 Abs 5 WWBG). -/
theorem selma_keine_wohnbeihilfe :
    (mindeststandardAm antragstag .alleinstehend).map (fun ms =>
      wohnbeihilfe { keinHeimKeinMindestsicherungsbezug := false } { minderjaehrige := 1 }
        { aufwand := 80000, flaeche := 60 } ms 667 200 60000 false) = some .nichtAnspruchsberechtigt := by
  decide +kernel

/-- Teil 4: Tamara (ein Erwachsener, ein Kind, 1 700 Euro netto, 700 Euro auf 60 Quadratmetern): Das
    Mindesthaushaltseinkommen von 1 613,50 Euro ist erreicht, das Höchsthaushaltseinkommen von 2 346,34 Euro
    nicht überschritten; angerechnet werden nur 60 mal 8,67 Euro gleich 520,20 Euro; zumutbar sind 135,35 Euro.
    Die Wohnbeihilfe beträgt 384,85 Euro (Annahme: Richtwert von 2023, 6,67 Euro, und Betriebskostenanteil zwei Euro;
    ob seit 1. April 2026 der verlautbarte Wert 6,74 Euro gilt, ist wegen des statischen Verweises in § 17 Abs 2 WWBG offen
    und hier nicht nachgerechnet). -/
theorem tamara_wohnbeihilfe :
    mindestPromille { minderjaehrige := 1 } = 1270 ∧
    (mindeststandardAm antragstag .alleinstehend).map (fun ms =>
      wohnbeihilfe {} { minderjaehrige := 1 } { aufwand := 70000, flaeche := 60 } ms 667 200 170000 false)
      = some (.beihilfe 38485) := by
  decide +kernel

/-- Teil 5a: Jonas in Linz (Annahme: Basiswert gleich dem Wiener Mindeststandard nach Z 1): 25 % statt 27 %,
    also 317,62 statt 343,03 Euro. -/
theorem jonas_in_linz :
    SOHAG.Richtsaetze.richtsatzKinder 127048 1 = 31762 ∧
    mindeststandardAm antragstag .minderjaehrig = some 34303 ∧ 31762 < 34303 := by
  decide

/-- Teil 5b: Daniels Freibetrag im ersten Monat der Erwerbsaufnahme in Oberösterreich: 35 % von 400 Euro,
    unter der Grenze von 20 % des Basiswerts (254,09 Euro). -/
theorem daniel_freibetrag :
    Sozialhilfe.erwerbsfreibetrag .oberoesterreich 127048 40000 1 = some 14000 ∧
    127048 * 200 / 1000 = 25409 := by
  decide

/-- Teil 5c: Daniels Ersparnisse von 9 000 Euro: Schonvermögen 7 622,88 Euro, anzurechnen im Modell die
    übersteigenden 1 377,12 Euro; in Wien gilt dieselbe Grenze. -/
theorem daniel_vermoegen :
    Sozialhilfe.schonvermoegen .oberoesterreich 127048 = some 762288 ∧
    Sozialhilfe.schonvermoegen .wien 127048 = some 762288 ∧
    SHGG.Anrechnung.anrechenbaresVermoegen 127048 900000 = 137712 := by
  decide

/-- Teil 5d: Aylin (subsidiär Schutzberechtigte) in Oberösterreich: ausgeschlossen nach § 5 Abs 5 Z 5 Oö.
    SOHAG, obwohl das Grundsatzgesetz Kernleistungen zuließe (§ 4 Abs 1 Satz 3 SHG-G). -/
theorem aylin_ausgeschlossen :
    Sozialhilfe.schliesstSubsidiaerSchutzAus .oberoesterreich = some true ∧
    SHGG.Bezugsberechtigung.pruefen { status := .subsidiaerSchutzberechtigter } = .nurKernleistungen := by
  decide

end AustrianLawLean.Faelle.Alleinerziehend
