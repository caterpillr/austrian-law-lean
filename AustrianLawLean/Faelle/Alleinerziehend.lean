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
ist subsidiär Schutzberechtigte.

Wie viel Mindestsicherung und Mietbeihilfe bekommt Selma? Warum bekommt sie keine Wohnbeihilfe, Tamara aber
schon? Was ändert sich in Oberösterreich für Jonas, Daniel und Aylin?

## Was der Fall zeigt

Drei Ebenen greifen ineinander: das Sozialhilfe-Grundsatzgesetz des Bundes (Rahmen), die Landesgesetze
(Wien: WMG, WWBG; Oberösterreich: Oö. SOHAG) und die jährlich kundgemachten Beträge.

* **Mindestsicherung in Wien:** Mindeststandard Selma 1 229,89 Euro (Alleinerziehende, § 8 Abs 2 Z 1 lit b
  WMG), Jonas 332,07 Euro; Summe 1 561,96 Euro, minus 600 Euro Einkommen gleich 961,96 Euro
  (`selma_mindestsicherung`). Die Familienbeihilfe wird nicht angerechnet (§ 10 Abs 6 Z 1 WMG), die Ersparnisse
  von 3 000 Euro liegen unter dem Vermögensfreibetrag von 7 379,34 Euro.
* **Mietbeihilfe:** Die Restmiete von 800 Euro liegt über der Obergrenze für Alleinerziehende mit einem Kind
  (776,06 Euro, WMG-VO 2026); nach Abzug der Grundbeträge (307,47 plus 83,02 Euro) bleiben 385,57 Euro
  Mietbeihilfe (`selma_mietbeihilfe`).
* **Wohnbeihilfe nur ohne Mindestsicherung:** Selma bekommt keine Wohnbeihilfe, solange sie Leistungen nach
  dem WMG bezieht (§ 3 Abs 5 WWBG, `selma_keine_wohnbeihilfe`); Tamara bekommt 354,14 Euro im Modell
  (`tamara_wohnbeihilfe`: Mindesthaushaltseinkommen 1 561,96 Euro erreicht, anrechenbar 520,20 Euro,
  zumutbar 166,06 Euro).
* **Oberösterreich:** Jonas hätte dort 25 % statt 27 % (Annahme: gleicher Basiswert wie die Wiener
  Mindeststandards), 307,47 statt 332,07 Euro (`jonas_in_linz`). Daniels Freibetrag bei Erwerbsaufnahme ist 35 %
  von 400 Euro, also 140 Euro, unter der Grenze von 20 % des Basiswerts (`daniel_freibetrag`); von den 9 000 Euro
  sind 1 620,66 Euro über dem Schonvermögen (`daniel_vermoegen`). Aylin bekommt nach Landesrecht gar nichts,
  obwohl das Grundsatzgesetz Kernleistungen zuließe (`aylin_ausgeschlossen`).

## Stand 1. Jänner 2027

Der Fall rechnet das geltende Landesrecht. Seit 30. Dezember 2026 gibt es neue Grundsätze (`SHGG.Saetze2027`): Für Kinder sind
höchstens 25 % vorgesehen (Wien zahlt 27 %), für Alleinerziehende verpflichtende Zuschläge. Die Länder haben dafür zwölf Monate; bis
dahin ändert sich für Selma und Jonas nichts.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
Sozialhilfe-Grundsatzgesetz § 4 (`NOR40214603`), § 5 (`NOR40269821`), § 7 (`NOR40269822`); WMG § 4
(`LWI40012397`), § 8 (`LWI40017903`), § 9 (`LWI40017912`), § 10 (`LWI40017624`), § 12 (`LWI40017904`), WMG-VO 2026
Art. 1 §§ 1 bis 3 (`LWI40017914`, `LWI40017915`, `LWI40017916`); Wiener Wohnbeihilfegesetz §§ 3 bis 8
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

/-- Selmas Bedarfsgemeinschaft: Summe der Mindeststandards Selma (alleinerziehend, Z 1 lit b) und Jonas
    (Z 7). -/
def summeMindeststandards : Nat := vo2026 .alleinstehend + vo2026 .minderjaehrig

/-- Teil 1: Wiener Mindestsicherung. 1 229,89 plus 332,07 Euro gleich 1 561,96 Euro; Einkommen 600 Euro
    (Familienbeihilfe zählt nicht); Selma ist die einzige anspruchsberechtigte volljährige Person (ein
    Freibetrag von 7 379,34 Euro für 3 000 Euro Ersparnisse); die Monatsleistung beträgt 961,96 Euro. -/
theorem selma_mindestsicherung :
    summeMindeststandards = 156196 ∧
    anspruch {} summeMindeststandards 60000 1 300000 = .monatlich 96196 := by
  decide

/-- Teil 2: Mietbeihilfe. Die Restmiete 800 Euro übersteigt die Obergrenze 776,06 Euro (Alleinerziehende
    mit einem Kind); abzüglich der Grundbeträge 307,47 und 83,02 Euro bleiben 385,57 Euro. -/
theorem selma_mietbeihilfe :
    obergrenze (.alleinerziehend 1) = 77606 ∧ 77606 < 80000 ∧
    grundbetrag2026 .alleinstehend + grundbetrag2026 .minderjaehrig = 39049 ∧
    mietbeihilfe true 80000 2 2 39049 (obergrenze (.alleinerziehend 1)) = 38557 := by
  decide

/-- Teil 3: Selma bezieht Leistungen nach dem WMG, daher keine Wohnbeihilfe (§ 3 Abs 5 WWBG). -/
theorem selma_keine_wohnbeihilfe :
    wohnbeihilfe { keinHeimKeinMindestsicherungsbezug := false } { minderjaehrige := 1 }
      { aufwand := 80000, flaeche := 60 } 122989 667 200 60000 false = .nichtAnspruchsberechtigt := by
  decide +kernel

/-- Teil 4: Tamara (ein Erwachsener, ein Kind, 1 700 Euro netto, 700 Euro auf 60 Quadratmetern): Das
    Mindesthaushaltseinkommen von 1 561,96 Euro ist erreicht, das Höchsthaushaltseinkommen von 2 292,14 Euro
    nicht überschritten; angerechnet werden nur 60 mal 8,67 Euro gleich 520,20 Euro; zumutbar sind 166,06 Euro.
    Die Wohnbeihilfe beträgt 354,14 Euro (Annahme: Richtwert von 2023, 6,67 Euro, und Betriebskostenanteil zwei Euro;
    seit 1. April 2026 ist der Richtwert 6,74 Euro, das ist hier nicht nachgerechnet). -/
theorem tamara_wohnbeihilfe :
    mindestPromille { minderjaehrige := 1 } = 1270 ∧
    wohnbeihilfe {} { minderjaehrige := 1 } { aufwand := 70000, flaeche := 60 } 122989 667 200 170000 false
      = .beihilfe 35414 := by
  decide +kernel

/-- Teil 5a: Jonas in Linz (Annahme: Basiswert gleich dem Wiener Mindeststandard nach Z 1): 25 % statt 27 %,
    also 307,47 statt 332,07 Euro. -/
theorem jonas_in_linz :
    SOHAG.Richtsaetze.richtsatzKinder 122989 1 = 30747 ∧ 30747 < vo2026 .minderjaehrig := by
  decide

/-- Teil 5b: Daniels Freibetrag im ersten Monat der Erwerbsaufnahme in Oberösterreich: 35 % von 400 Euro,
    unter der Grenze von 20 % des Basiswerts (245,97 Euro). -/
theorem daniel_freibetrag :
    Sozialhilfe.erwerbsfreibetrag .oberoesterreich 122989 40000 1 = some 14000 ∧
    122989 * 200 / 1000 = 24597 := by
  decide

/-- Teil 5c: Daniels Ersparnisse von 9 000 Euro: Schonvermögen 7 379,34 Euro, anzurechnen im Modell die
    übersteigenden 1 620,66 Euro; in Wien gilt dieselbe Grenze. -/
theorem daniel_vermoegen :
    Sozialhilfe.schonvermoegen .oberoesterreich 122989 = some 737934 ∧
    Sozialhilfe.schonvermoegen .wien 122989 = some 737934 ∧
    SHGG.Anrechnung.anrechenbaresVermoegen 122989 900000 = 162066 := by
  decide

/-- Teil 5d: Aylin (subsidiär Schutzberechtigte) in Oberösterreich: ausgeschlossen nach § 5 Abs 5 Z 5 Oö.
    SOHAG, obwohl das Grundsatzgesetz Kernleistungen zuließe (§ 4 Abs 1 Satz 3 SHG-G). -/
theorem aylin_ausgeschlossen :
    Sozialhilfe.schliesstSubsidiaerSchutzAus .oberoesterreich = some true ∧
    SHGG.Bezugsberechtigung.pruefen { status := .subsidiaerSchutzberechtigter } = .nurKernleistungen := by
  decide

end AustrianLawLean.Faelle.Alleinerziehend
