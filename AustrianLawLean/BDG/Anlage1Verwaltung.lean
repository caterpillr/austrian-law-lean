import AustrianLawLean.BDG.Anlage1Schema
import AustrianLawLean.BDG.Verwaltungsdienst

/-!
# Bundesbeamte: Ernennungserfordernisse des Allgemeinen Verwaltungsdienstes (Anlage 1 Z 1 bis 7 BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979),
Gesetzesnummer `10008470`: Anl 1 Z 1 (`NOR40274230`), Z 2 (`NOR40265582`), Z 3 (`NOR40265583`), Z 4 (`NOR40250423`), Z 5
(`NOR40265584`), Z 6 (`NOR40066701`), Z 7 (`NOR40066702`).

Personenkreis: Beamtinnen und Beamte des Bundes der Verwendungsgruppen A 1 bis A 7. Für andere sagt das Modell nichts.

Zitate:
* **Z 1.12:** „Eine der Verwendung auf dem Arbeitsplatz entsprechende abgeschlossene Hochschulbildung.“
* **Z 1.20:** „Für alle Verwendungen (ausgenommen Ärzte an Kranken- und Justizanstalten, Seelsorger an Justizanstalten und
  Apotheker) der erfolgreiche Abschluß der Grundausbildung für die Verwendungsgruppe A 1.“
* **Z 2.11 Abs 1:** „Die erfolgreiche Ablegung der Reife- und Diplomprüfung, Reifeprüfung bzw. Berufsreifeprüfung.“
* **Z 3.11:** „Eine im Dienst einer inländischen Gebietskörperschaft zurückgelegte Verwendung von vier Jahren, die zumindest dem
  Mittleren Dienst oder einer vergleichbaren Verwendungsgruppe einer anderen Besoldungsgruppe entspricht, und“ … „der erfolgreiche
  Abschluß der Grundausbildung für die Verwendungsgruppe A 3.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Z 1.12a und Sonderverwendungen**
* Z 1.12a lässt den einschlägigen Bachelor genügen, wo nicht „ausdrücklich“ ein Grad nach Z 1.12 lit a bis c vorgesehen ist.
  Das Modell nimmt das für alle Verwendungen an, die auf Z 1.12 verweisen. Gegenlesart: Der Verweis auf „das Erfordernis der
  Z 1.12“ (Apotheker, Ärzte, Finanzprokuratur, Seelsorger) ist ein solcher ausdrücklicher Verweis; dann genügt dort der Bachelor
  nicht.

**Wortlautfragen**
* Die Überschrift „Definitivstellungserfordernisse“ steht nach Z 1.19, 2.24 und 3.34: die Grundausbildung für A 1 und A 2 ist
  Definitivstellungs-, nicht Ernennungserfordernis, jene für A 3 nach Z 3.11 lit b dagegen Ernennungserfordernis (nur Z 3.35 betrifft
  die Definitivstellung).
* Z 3.17 spricht von den „Erfordernissen der Z 3.23“ als Ersetztem, obwohl Z 3.23 selbst Z 3.11 ersetzt; das Modell führt die
  Befähigung als eigenen Weg. In der Gruppe C (Z 47.1), wo Z 3.23 nicht gilt, ist die Befähigung allein offen.
* Bei den Kraftwagenlenkern (Z 3.21) sagt der Text weder „zusätzlich“ noch „an Stelle“: erfüllt sie beides, ist es ein Ja, erfüllt
  sie nur Z 3.21, ist es offen.

## Annahmen und Lesarten

* Die besonderen Verwendungen („Besondere Bestimmungen“) ohne „zusätzlich“ oder „an Stelle“ (Z 4.7, 4.9, 4.10 und die
  entsprechenden Ziffern der A 5) treten zu den gemeinsamen Erfordernissen hinzu.
* „Fähigkeiten“ und „Kenntnisse“ (Z 4.5, 5.5, 7.1) sind die Eingabe Eignung.
* Der Arbeitsaufwand der Wissensgebiete nach Z 1.19 Abs 2 zählt das ganze Studium; „angemessener Umfang“ je Gebiet ist eine
  Beurteilung.

* „Wird ersetzt“ und „kann … ersetzt werden“ fügen einen Weg hinzu, die bisherigen bleiben (Z 2.23, 3.18). Gegenlesart:
  Der bisherige Weg fällt weg.
* „An Stelle“ einer anderen Ziffer in einer besonderen Bestimmung lässt nur den neuen Weg: Das ersetzte Erfordernis
  entfällt, und was diese Ziffer anderswo ersetzt (Z 3.12, 3.23), hat nichts zu ersetzen (Z 3.28, 3.32). Gegenlesart: Die Ersatzwege
  bleiben daneben.
* Z 3.16 ersetzt nur Z 3.11 lit b und 3.12 lit c: ob im Badebetrieb der Meisterweg der Z 3.23 bleibt, ist offen.
* Z 4.14 sagt weder „zusätzlich“ noch „an Stelle“ der Z 4.9: mit beidem ja, mit Patent und Funkzeugnis allein offen.
* Die qualifizierte Betriebspraxis und die Zeiten im Inspektionsdienst (Z 2.15 Abs 2, 2.23a Abs 2) sind getrennte Wege; ob
  beide zusammengerechnet werden können, ist offen.

## Nicht modelliert

* Z 3.33 (leitende Facharbeiter in der Wasserbauverwaltung) und Z 4.15 (Spezialarbeiter in der Wasserbauverwaltung): Listen
  einzelner Posten; das Ergebnis ist offen.
* Z 4.8 Abs 3 (Berufskraftfahrer, die vor dem 1. Jänner 1993 das 50. Lebensjahr vollendet hatten): wer so alt war, ist heute
  im Ruhestand.
* Richtverwendungen (Z 1.2 bis 1.11.4, 2.2 bis 2.10.3, 3.2 bis 3.10.4, 4.2 bis 4.4.4, 5.2 bis 5.4.7, 6.2, 7.2): Katalog.

**Mutation:** `tools/mutiere.py`: 254 gültige Mutanten. Es überleben nur Änderungen an den Testlisten (`alle`, `voll`),
die nichts vom Recht sagen. Die Wortlaut-Tabelle hält die Werte fest; sie prüft den Text nicht selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage 1 Z 1 bis 7 BDG (Ausbildung, Praxis und Grundausbildung in A 1 bis A 7, Ersatz) | `bdg_anlage_a1_beispiele`, `bdg_anlage_a2_beispiele`, `bdg_anlage_a3_beispiele`, `bdg_anlage_a4_bis_7_beispiele`, `bdg_anlage_rechtsstudium_beispiele`, `bdg_anlage_verwaltung_wortlaut`, `bdg_anlage_pflichtgebiete`, `bdg_anlage_verwaltung_nacharbeit`

namespace AustrianLawLean.BDG.Anlage1Verwaltung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BDG.Anlage1Schema

/-! ## Rechtskundiger Dienst (Z 1.19) -/

/-- Die sieben Wissensgebiete der Z 1.19 Abs 2. -/
inductive Gebiet
  | buergerlich | straf | verfassungVerwaltung | unternehmenArbeitSteuer | europaVoelker | sonstigeRecht | grundlagen
  deriving DecidableEq, Repr

/-- Ein Studium des Rechts. -/
structure Studium where
  /-- An einer Universität zurückgelegt, mit rechtswissenschaftlichem akademischem Grad abgeschlossen. -/
  universitaetRechtsgrad : Bool
  /-- Regelstudiendauer in Jahren. -/
  jahre : Nat
  /-- ECTS insgesamt. -/
  ects : Nat
  /-- ECTS für die Wissensgebiete des Abs 2. -/
  ectsWissen : Nat
  /-- davon rechtswissenschaftlich. -/
  ectsRecht : Nat
  /-- Nachgewiesene Kenntnisse durch positive Prüfungen oder Arbeiten. -/
  nachgewiesen : List Gebiet
  /-- Positiv beurteilte schriftliche Arbeit mit rechtswissenschaftlichem Schwerpunkt (Abs 3). -/
  arbeit : Bool
  /-- Ist der Umfang der Wissensgebiete angemessen? -/
  angemessen : Wertung

/-- Die Gebiete, die nachzuweisen sind; Z 6 („erforderlichenfalls sonstige“) ist keine feste Pflicht. -/
def pflichtGebiete : List Gebiet :=
  [.buergerlich, .straf, .verfassungVerwaltung, .unternehmenArbeitSteuer, .europaVoelker, .grundlagen]

/-- Z 1.19 Abs 1 bis 3: Studium des österreichischen Rechts für den rechtskundigen Dienst. -/
def studiumRecht (s : Studium) : Wertung :=
  if s.universitaetRechtsgrad && 4 ≤ s.jahre && 240 ≤ s.ects && 200 ≤ s.ectsWissen && 150 ≤ s.ectsRecht
      && pflichtGebiete.all (s.nachgewiesen.contains ·) && s.arbeit
  then s.angemessen else .nein

/-- Z 1.19 Abs 4: Das alte Diplomstudium (Mag. iur.) oder die juristischen Staatsprüfungen erfüllen das Erfordernis auch. -/
def rechtsstudium (s : Option Studium) (altesStudium : Bool) : Wertung :=
  if altesStudium then .ja else
    match s with
    | none => .nein
    | some s => studiumRecht s

private def voll : Studium := ⟨true, 4, 240, 200, 150, pflichtGebiete, true, .ja⟩

/-- Beispiele zu Z 1.19 mit jeder Grenze. -/
theorem bdg_anlage_rechtsstudium_beispiele :
    studiumRecht voll = .ja ∧ studiumRecht { voll with jahre := 3 } = .nein ∧ studiumRecht { voll with ects := 239 } = .nein ∧
    studiumRecht { voll with ectsWissen := 199 } = .nein ∧ studiumRecht { voll with ectsRecht := 149 } = .nein ∧
    studiumRecht { voll with nachgewiesen := [.buergerlich, .straf] } = .nein ∧ studiumRecht { voll with arbeit := false } = .nein ∧
    studiumRecht { voll with universitaetRechtsgrad := false } = .nein ∧ studiumRecht { voll with angemessen := .offen } = .offen ∧
    rechtsstudium none true = .ja ∧ rechtsstudium none false = .nein ∧ rechtsstudium (some voll) false = .ja := by decide

/-! ## Verwendungsgruppe A 1 (Z 1) -/

/-- Z 1.12 mit Z 1.12a: Hochschulbildung oder einschlägiger Bachelor (Lesart, siehe Kopf). -/
def hochschule : Erfordernis := weg [.hochschulbildung] ++ weg [.bachelor]

/-- Z 1.12 bis 1.19. Das Studium nach Z 1.19 ist das Merkmal rechtsstudium (`rechtsstudium`). -/
def a1 : Sonder → Option Erfordernis
  | .allgemein => some hochschule
  | .apotheker leiter => some (zusaetzlich hochschule (weg (.apothekerpruefung :: if leiter then [.apothekenleitung] else [])))
  | .arzt _ => some (zusaetzlich hochschule (weg [.aerzteberechtigung]))
  | .auswaertigerDienst => some (weg [.hochschulbildung] ++ weg [.bachelor, .diplomatischeAkademie])
  | .finanzprokuratur stufe => some (zusaetzlich hochschule
      [[.zeit .rechtsberuflich 5] ++ if 2 ≤ stufe then [.m .rechtsanwaltspruefung] else []])
  | .seelsorger _ => some (zusaetzlich hochschule (weg [.seelsorgeErmaechtigung]))
  | .rechtskundig => some (weg [.rechtsstudium])
  | _ => none

/-- Z 1.20: Definitivstellung verlangt die Grundausbildung A 1, außer bei Apothekern, Ärzten an Kranken- und
    Justizanstalten und Seelsorgern an Justizanstalten. -/
def definitivA1 : Sonder → Erfordernis
  | .apotheker _ => [[]]
  | .arzt an => if an then [[]] else weg [.grundausbildung .a1]
  | .seelsorger an => if an then [[]] else weg [.grundausbildung .a1]
  | _ => weg [.grundausbildung .a1]

/-- Beispiele zu A 1. -/
theorem bdg_anlage_a1_beispiele :
    let p (m : List Merkmal) (z : Nat) : Person := ⟨m, [(.rechtsberuflich, z)], .offen, []⟩
    pruefe (a1 .allgemein) (p [.bachelor] 0) = .ja ∧ pruefe (a1 .allgemein) (p [] 0) = .nein ∧
    pruefe (a1 (.apotheker false)) (p [.hochschulbildung, .apothekerpruefung] 0) = .ja ∧
    pruefe (a1 (.apotheker true)) (p [.hochschulbildung, .apothekerpruefung] 0) = .nein ∧
    pruefe (a1 (.arzt true)) (p [.hochschulbildung] 0) = .nein ∧
    pruefe (a1 (.arzt true)) (p [.hochschulbildung, .aerzteberechtigung] 0) = .ja ∧
    pruefe (a1 .auswaertigerDienst) (p [.bachelor] 0) = .nein ∧
    pruefe (a1 .auswaertigerDienst) (p [.bachelor, .diplomatischeAkademie] 0) = .ja ∧
    pruefe (a1 .auswaertigerDienst) (p [.hochschulbildung] 0) = .ja ∧
    pruefe (a1 (.finanzprokuratur 1)) (p [.hochschulbildung] 5) = .ja ∧
    pruefe (a1 (.finanzprokuratur 1)) (p [.hochschulbildung] 4) = .nein ∧
    pruefe (a1 (.finanzprokuratur 2)) (p [.hochschulbildung] 5) = .nein ∧
    pruefe (a1 (.finanzprokuratur 2)) (p [.hochschulbildung, .rechtsanwaltspruefung] 5) = .ja ∧
    pruefe (a1 (.seelsorger false)) (p [.hochschulbildung] 0) = .nein ∧
    pruefe (a1 .rechtskundig) (p [.rechtsstudium] 0) = .ja ∧ pruefe (a1 .rechtskundig) (p [.hochschulbildung] 0) = .nein ∧
    pruefe (a1 .sport) (p [.hochschulbildung] 0) = .offen ∧
    wert (p [] 0) (definitivA1 (.apotheker false)) = .ja ∧ wert (p [] 0) (definitivA1 (.arzt true)) = .ja ∧
    wert (p [] 0) (definitivA1 (.arzt false)) = .nein ∧ wert (p [] 0) (definitivA1 (.seelsorger true)) = .ja ∧
    wert (p [] 0) (definitivA1 (.seelsorger false)) = .nein ∧
    wert (p [.grundausbildung .a1] 0) (definitivA1 .allgemein) = .ja ∧ wert (p [] 0) (definitivA1 .allgemein) = .nein := by decide

/-! ## Verwendungsgruppe A 2 (Z 2) -/

/-- Z 2.11 und 2.12: Matura, oder Lehrabschluss mit Fachakademie und Studienberechtigungsprüfung. -/
def matura : Erfordernis := weg [.matura] ++ weg [.lehrabschluss, .fachakademie, .studienberechtigung]

/-- Z 2.14 bis 2.24; `g` ist die Grundausbildung, die an die Stelle von A 2 tritt (Gruppe B: Z 46.1). -/
def a2Mit (g : GA) : Sonder → Option Erfordernis
  | .allgemein => some matura
  | .arbeitsmarktverwaltung => some (matura ++ [[.zeit .amvFachdienst 72, .zeit .amvProbeGehoben 36]])
  | .arbeitsinspektion => some (zusaetzlich matura ([[.zeit .praxisBetrieb 24]] ++ weg [.htl])
      ++ [[.zeit .arbeitsinspektion 96, .m (.grundausbildung g)],
        [.zeit .qualifiziertePraxisBetrieb 96, .m (.grundausbildung g)],
        [.zeitMit .arbeitsinspektion .qualifiziertePraxisBetrieb 96 96, .m (.grundausbildung g), .offen]])
  | .graveur => some [[.m .graveurkunst, .zeit .hauptmuenzamt 96]]
  | .kellereiinspektor => some (zusaetzlich matura [[.zeit .praxis 60]])
  | .landwirtschaft => some (zusaetzlich matura [[.zeit .praxis 24]])
  | .rechnungsdienst => some (zusaetzlich matura (weg [.haushaltsrechtKenntnisse]))
  | .reitschule => some [[.m .hoheSchule, .zeit .reitschuleDienst 96]]
  | .sozialerBetreuungsdienst => some (matura ++ weg [.sozialeLehranstalt])
  | .staatsdruckerei => some (matura ++ [[.zeit .staatsdruckereiFachdienst 72]] ++
      [[.m .fachschuleReproDruck, .zeit .staatsdruckereiFachdienst 48],
       [.m .fachschuleReproDruck, .urteil .gleichzuwertendePraxisDruck], [.urteil .gleichzuwertendePraxisDruck, .offen]])
  | .verkehrsArbeitsinspektion => some (zusaetzlich matura ([[.zeit .praxisVerkehrsbetrieb 24]] ++ [[.m .htl, .zeit .praxisNachHtl 24]])
      ++ [[.zeit .verkehrsInspektion 96, .m (.grundausbildung g)],
        [.zeit .qualifiziertePraxisVerkehr 96, .m (.grundausbildung g)],
        [.zeitMit .verkehrsInspektion .qualifiziertePraxisVerkehr 96 96, .m (.grundausbildung g), .offen]])
  | .veterinaer => some (zusaetzlich matura (weg [.veterinaerLehrgang]))
  | _ => none

/-- Z 2.25: Grundausbildung A 2, außer bei Graveuren, dem reitenden Personal und dem veterinärmedizinisch-technischen Dienst. -/
def definitivA2 : Sonder → Erfordernis
  | .graveur | .reitschule | .veterinaer => [[]]
  | _ => weg [.grundausbildung .a2]

/-- Beispiele zu A 2. -/
theorem bdg_anlage_a2_beispiele :
    let p (m : List Merkmal) (z : List (Zeitart × Nat)) : Person := ⟨m, z, .offen, []⟩
    pruefe (a2Mit .a2 .allgemein) (p [.matura] []) = .ja ∧
    pruefe (a2Mit .a2 .allgemein) (p [.lehrabschluss, .fachakademie, .studienberechtigung] []) = .ja ∧
    pruefe (a2Mit .a2 .allgemein) (p [.lehrabschluss, .fachakademie] []) = .nein ∧
    pruefe (a2Mit .a2 .arbeitsmarktverwaltung) (p [] [(.amvFachdienst, 72), (.amvProbeGehoben, 36)]) = .ja ∧
    pruefe (a2Mit .a2 .arbeitsmarktverwaltung) (p [] [(.amvFachdienst, 72), (.amvProbeGehoben, 35)]) = .nein ∧
    pruefe (a2Mit .a2 .arbeitsinspektion) (p [.matura, .htl] []) = .ja ∧
    pruefe (a2Mit .a2 .arbeitsinspektion) (p [.matura] [(.praxisBetrieb, 23)]) = .nein ∧
    pruefe (a2Mit .a2 .arbeitsinspektion) (p [.matura] [(.praxisBetrieb, 24)]) = .ja ∧
    pruefe (a2Mit .a2 .arbeitsinspektion) (p [.grundausbildung .a2] [(.arbeitsinspektion, 96)]) = .ja ∧
    pruefe (a2Mit .b .arbeitsinspektion) (p [.grundausbildung .a2] [(.arbeitsinspektion, 96)]) = .nein ∧
    pruefe (a2Mit .a2 .graveur) (p [.matura] []) = .nein ∧
    pruefe (a2Mit .a2 .graveur) (p [.graveurkunst] [(.hauptmuenzamt, 96)]) = .ja ∧
    pruefe (a2Mit .a2 .kellereiinspektor) (p [.matura] [(.praxis, 59)]) = .nein ∧
    pruefe (a2Mit .a2 .kellereiinspektor) (p [.matura] [(.praxis, 60)]) = .ja ∧
    pruefe (a2Mit .a2 .landwirtschaft) (p [.matura] [(.praxis, 24)]) = .ja ∧
    pruefe (a2Mit .a2 .rechnungsdienst) (p [.matura] []) = .nein ∧
    pruefe (a2Mit .a2 .reitschule) (p [.hoheSchule] [(.reitschuleDienst, 95)]) = .nein ∧
    pruefe (a2Mit .a2 .sozialerBetreuungsdienst) (p [.sozialeLehranstalt] []) = .ja ∧
    pruefe (a2Mit .a2 .staatsdruckerei) (p [.fachschuleReproDruck] [(.staatsdruckereiFachdienst, 48)]) = .ja ∧
    pruefe (a2Mit .a2 .staatsdruckerei) (p [] [(.staatsdruckereiFachdienst, 72)]) = .ja ∧
    pruefe (a2Mit .a2 .staatsdruckerei) (p [] [(.staatsdruckereiFachdienst, 71)]) = .offen ∧
    pruefe (a2Mit .a2 .verkehrsArbeitsinspektion) (p [.matura, .htl] []) = .nein ∧
    pruefe (a2Mit .a2 .verkehrsArbeitsinspektion) (p [.matura, .htl] [(.praxisNachHtl, 24)]) = .ja ∧
    pruefe (a2Mit .a2 .veterinaer) (p [.matura, .veterinaerLehrgang] []) = .ja ∧ pruefe (a2Mit .a2 .sport) (p [] []) = .offen ∧
    wert (p [] []) (definitivA2 .graveur) = .ja ∧ wert (p [] []) (definitivA2 .allgemein) = .nein := by decide

/-! ## Verwendungsgruppe A 3 (Z 3) -/

/-- Z 3.13: Erlernung eines Lehrberufes (Berufsausbildungsgesetz, Land- und Forstwirtschaft oder Facharbeiter-Aufstieg). -/
def lehrberuf : Erfordernis := weg [.lehrberufErlernt] ++ weg [.facharbeiterAufstieg]

/-- Z 3.11: vier Jahre und Grundausbildung `g` (A 3, in der alten Gruppe C: Z 47.1); im Bereich der Landesverteidigung zählen
    die Zeiten nach Z 3.22 mit. -/
def a311 (g : GA) : Erfordernis :=
  [[.zeit .mittlererDienst 48, .m (.grundausbildung g)],
   [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung g)]]

/-- Z 3.12: Lehrabschluss, Meisterprüfung und Grundausbildung. -/
def a312 (g : GA) : Erfordernis := [[.m .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung g)]]

/-- Z 3.23: Meisterprüfung im erlernten Lehrberuf (Z 3.13) und Leitungs- oder besonders qualifizierte Funktion. -/
def a323 : Erfordernis :=
  zusaetzlich [[.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf],
    [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf]] lehrberuf

/-- Z 3.11, 3.12 und 3.23. -/
def a3Grund (g : GA) : Erfordernis := a311 g ++ a312 g ++ a323

/-- Z 3.11 bis 3.34. „An Stelle“ ist der einzige Weg, „wird ersetzt“ ein weiterer (siehe Kopf). -/
def a3Mit (g : GA) : Sonder → Option Erfordernis
  | .allgemein => some (a3Grund g)
  | .arbeitsmarktverwaltung => some (a3Grund g ++
      [[.zeit .lehreNachVerwendung 48, .zeit .bundVerwendung 24, .m .lehrberufEinschlaegig, .m (.grundausbildung g)]])
  -- Z 3.16 ersetzt nur die Grundausbildung der Z 3.11 und 3.12; ob Z 3.23 daneben bleibt, sagt der Text nicht.
  | .badebetrieb => some ([[.zeit .mittlererDienst 48, .m .sportlehrerAusbildung],
      [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m .sportlehrerAusbildung],
      [.m .lehrabschluss, .m .meisterpruefung, .m .sportlehrerAusbildung]] ++ zusaetzlich a323 [[.offen]])
  -- Z 3.17: an Stelle der Z 3.23 der Befähigungsnachweis.
  | .militaerLuftfahrt => some (a311 g ++ a312 g ++ weg [.militaerLuftfahrtWart])
  | .ehemaligerExekutivdienst => some (a3Grund g ++ [[.m .ausgeschiedenNurGesundheit, .zeit .mittlererDienst 72,
      .m (.grundausbildung .wachebeamte), .m .fachdienstArbeitsplatz]])
  | .gebaeudeaufsichtLeiter => some (zusaetzlich (a3Grund g) (weg [.lehrberufEinschlaegig]))
  | .kraftfahrerPraesidentschaft => some (zusaetzlich
      (weg [.lenkerberechtigung, .kurierErfordernisse, .kraftfahrerUeberwiegend, .sicherheitsEignung]) (a3Grund g ++ [[.offen]]))
  | .kraftfahrerBezuegeG => some (zusaetzlich
      (weg [.lenkerberechtigung, .kraftfahrerUeberwiegend, .sicherheitsAusbildung]) (a3Grund g ++ [[.offen]]))
  | .rechnungsdienst => some (zusaetzlich (a3Grund g) (weg [.haushaltsrechtKenntnisse]))
  | .schifffahrtsaufsicht => some (zusaetzlich (a3Grund g)
      (weg [.schifffahrtsaufsichtsorgan, .schiffsfuehrerPatent20m, .ukwSprechfunkzeugnis]))
  -- Z 3.28: „an Stelle der Erfordernisse der Z 3.11“.
  | .spezialarbeiter => some (zusaetzlich lehrberuf (weg [.arbeitsplatzDerGruppeImLehrberuf, .keineMeisterpruefungVorgesehen]))
  | .spezialarbeiterSchifffahrt => some (zusaetzlich lehrberuf
      (weg [.arbeitsplatzDerGruppeImLehrberuf, .schiffsfuehrerPatentA, .funkZeugnis]))
  | .strassenmeister => some (zusaetzlich (a3Grund g)
      ([[.m .fachschuleBauMaschinen, .m .lenkerberechtigung]] ++
       [[.m .lehrberufStrassenbau, .zeit .strassenbauZusaetzlich 48, .m .lenkerberechtigung]]))
  | .technischerDienst | .wirtschaftsdienst => some (a3Grund g ++
      [[.zeitMit .mittlererDienst .mittlereLehranstalt 24 48, .m (.grundausbildung g)]])
  | .verhandlungsschriftfuehrer => some (zusaetzlich (a3Grund g)
      [[.zeit .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung]])
  | .geraetekommandant => some ([[.m .fachschuleMechElektro, .m .geraetekommandantVerwendung, .m (.grundausbildung g)],
      [.zeit .wasserbauVerwendung 96, .m .motorenwaerterpruefung, .m .geraetekommandantVerwendung, .m (.grundausbildung g)]])
  | .kapitaenWasserbau => some (weg [.motorschiffBerechtigung, .kapitaenVerwendung, .grundausbildung g])
  | _ => none

/-- Z 3.35: Für den Leiter eines Badebetriebes verlangt die Definitivstellung die Grundausbildung A 3; sonst verlangt die
    Anlage zur Definitivstellung nichts. -/
def definitivA3 : Sonder → Erfordernis
  | .badebetrieb => weg [.grundausbildung .a3]
  | _ => [[]]

/-- § 139 Abs 1 bis 3: Gilt eine Verwendungszeit als mindestens Mittlerer Dienst (A 5)? Gezählt werden nur die Zeiten, die
    als erbracht gelten; mit den ungeklärten ist das Ergebnis offen. Ergebnis: ob die verlangten Monate erreicht sind. -/
def mittlererDienstErreicht (zeiten : List (Verwaltungsdienst.Zeit × Nat)) (verlangtMonate : Nat) : Wertung :=
  let summe (f : Wertung → Bool) : Nat :=
    (zeiten.filterMap (fun z => if f (Verwaltungsdienst.zeitAlsErbracht .a5 z.1) then some z.2 else none)).sum
  if verlangtMonate ≤ summe (· = .ja) then .ja
  else if verlangtMonate ≤ summe (· ≠ .nein) then .offen else .nein

example : mittlererDienstErreicht [(.verwendungsgruppe .a4, 48)] 48 = .ja ∧
    mittlererDienstErreicht [(.verwendungsgruppe .a4, 47)] 48 = .nein ∧
    mittlererDienstErreicht [(.verwendungsgruppe .a4, 40), (.vertragsbediensteter .offen, 8)] 48 = .offen ∧
    mittlererDienstErreicht [(.vertragsbediensteter .ja, 20), (.alteGruppe .d, 28)] 48 = .ja ∧
    mittlererDienstErreicht [(.andereBesoldungsgruppe .nein, 60)] 48 = .nein := by decide

/-- Beispiele zu A 3. -/
theorem bdg_anlage_a3_beispiele :
    let p (m : List Merkmal) (z : List (Zeitart × Nat)) : Person := ⟨m, z, .offen, []⟩
    let g : Merkmal := .grundausbildung .a3
    pruefe (a3Mit .a3 .allgemein) (p [g] [(.mittlererDienst, 48)]) = .ja ∧
    pruefe (a3Mit .a3 .allgemein) (p [g] [(.mittlererDienst, 47)]) = .nein ∧
    pruefe (a3Mit .a3 .allgemein) (p [] [(.mittlererDienst, 60)]) = .nein ∧
    pruefe (a3Mit .a3 .allgemein) (p [g, .lehrabschluss, .meisterpruefung] []) = .ja ∧
    pruefe (a3Mit .a3 .allgemein)
      (p [.meisterpruefung, .lehrberufErlernt, .leitungsfunktion, .arbeitsplatzDerGruppeImLehrberuf] []) = .ja ∧
    pruefe (a3Mit .a3 .allgemein)
      (p [.meisterpruefung, .lehrberufErlernt, .besondersQualifiziert, .arbeitsplatzDerGruppeImLehrberuf] []) = .ja ∧
    pruefe (a3Mit .a3 .arbeitsmarktverwaltung)
      (p [g, .lehrberufEinschlaegig] [(.lehreNachVerwendung, 48), (.bundVerwendung, 24)]) = .ja ∧
    pruefe (a3Mit .a3 .badebetrieb) (p [g] [(.mittlererDienst, 48)]) = .nein ∧
    pruefe (a3Mit .a3 .badebetrieb) (p [.sportlehrerAusbildung] [(.mittlererDienst, 48)]) = .ja ∧
    pruefe (a3Mit .a3 .militaerLuftfahrt) (p [.militaerLuftfahrtWart] []) = .ja ∧
    pruefe (a3Mit .a3 .ehemaligerExekutivdienst)
      (p [.ausgeschiedenNurGesundheit, .grundausbildung .wachebeamte, .fachdienstArbeitsplatz] [(.mittlererDienst, 72)]) = .ja ∧
    pruefe (a3Mit .a3 .gebaeudeaufsichtLeiter) (p [g] [(.mittlererDienst, 48)]) = .nein ∧
    pruefe (a3Mit .a3 .kraftfahrerPraesidentschaft)
      (p [.lenkerberechtigung, .kurierErfordernisse, .kraftfahrerUeberwiegend, .sicherheitsEignung] []) = .offen ∧
    pruefe (a3Mit .a3 .kraftfahrerBezuegeG)
      (p [.lenkerberechtigung, .kraftfahrerUeberwiegend, .sicherheitsAusbildung, g] [(.mittlererDienst, 48)]) = .ja ∧
    pruefe (a3Mit .a3 .kraftfahrerBezuegeG) (p [g] [(.mittlererDienst, 48)]) = .nein ∧
    pruefe (a3Mit .a3 .rechnungsdienst) (p [g] [(.mittlererDienst, 48)]) = .nein ∧
    pruefe (a3Mit .a3 .schifffahrtsaufsicht)
      (p [g, .schifffahrtsaufsichtsorgan, .schiffsfuehrerPatent20m, .ukwSprechfunkzeugnis] [(.mittlererDienst, 48)]) = .ja ∧
    pruefe (a3Mit .a3 .spezialarbeiter)
      (p [.lehrberufErlernt, .arbeitsplatzDerGruppeImLehrberuf, .keineMeisterpruefungVorgesehen] []) = .ja ∧
    pruefe (a3Mit .a3 .spezialarbeiterSchifffahrt)
      (p [.lehrberufErlernt, .arbeitsplatzDerGruppeImLehrberuf, .schiffsfuehrerPatentA, .funkZeugnis] []) = .ja ∧
    pruefe (a3Mit .a3 .strassenmeister) (p [g, .fachschuleBauMaschinen, .lenkerberechtigung] [(.mittlererDienst, 48)]) = .ja ∧
    pruefe (a3Mit .a3 .strassenmeister)
      (p [g, .lehrberufStrassenbau, .lenkerberechtigung] [(.mittlererDienst, 48), (.strassenbauZusaetzlich, 47)]) = .nein ∧
    pruefe (a3Mit .a3 .technischerDienst) (p [g] [(.mittlererDienst, 24), (.mittlereLehranstalt, 36)]) = .ja ∧
    pruefe (a3Mit .a3 .wirtschaftsdienst) (p [g] [(.mittlererDienst, 23), (.mittlereLehranstalt, 36)]) = .nein ∧
    pruefe (a3Mit .a3 .verhandlungsschriftfuehrer)
      (p [g, .stenotypiepruefung] [(.mittlererDienst, 48), (.verhandlungsschriftfuehrer, 48)]) = .ja ∧
    pruefe (a3Mit .a3 .geraetekommandant)
      (p [g, .geraetekommandantVerwendung, .motorenwaerterpruefung] [(.wasserbauVerwendung, 96)]) = .ja ∧
    pruefe (a3Mit .a3 .geraetekommandant) (p [g, .fachschuleMechElektro] []) = .nein ∧
    pruefe (a3Mit .a3 .kapitaenWasserbau) (p [g, .motorschiffBerechtigung, .kapitaenVerwendung] []) = .ja ∧
    pruefe (a3Mit .a3 .leitenderFacharbeiterWasserbau) (p [g] []) = .offen ∧
    wert (p [] []) (definitivA3 .badebetrieb) = .nein ∧ wert (p [] []) (definitivA3 .allgemein) = .ja := by decide

/-! ## Verwendungsgruppen A 4 bis A 7 (Z 4 bis 7) -/

/-- Z 4.5 bis 4.14: Eignung, dazu die besonderen Erfordernisse der Verwendung. -/
def a4 : Sonder → Option Erfordernis
  | .allgemein => some [[.eignung]]
  | .gebaeudeaufsicht => some [[.eignung, .m .lehrberufEinschlaegig]]
  | .berufskraftfahrer => some (zusaetzlich [[.eignung]] (weg [.fuehrerscheinC, .lehrberufBerufskraftfahrer, .berufskraftfahrerVerwendung]))
  | .facharbeiter => some (zusaetzlich [[.eignung, .m .verwendungImLehrberuf]] lehrberuf)
  -- Z 4.10: „im erlernten Lehrberuf“.
  | .leitenderFacharbeiter => some (zusaetzlich
      [[.eignung, .m .verwendungImLehrberuf, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf],
       [.eignung, .m .verwendungImLehrberuf, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf]] lehrberuf)
  | .militaerLuftfahrt => some (weg [.militaerLuftfahrtAssistent])
  -- Z 4.12 gilt nur, wenn das Berufsausbildungsgesetz die Tätigkeit nicht erfasst.
  | .munitionsfacharbeiter => some [[.eignung, .m .taetigkeitNichtVomBAG, .m .munitionsLehrgang, .m .facharbeiterAufstieg,
      .m .verwendungMunitionsfacharbeiter], [.eignung, .m .taetigkeitVomBAG, .offen]]
  -- Z 4.14 sagt weder „zusätzlich“ noch „an Stelle“ der Z 4.9.
  | .facharbeiterSchifffahrt => some (zusaetzlich
      [[.eignung, .m .schiffsfuehrerPatentA, .m .funkZeugnis, .m .verwendungImLehrberuf]] lehrberuf ++
      [[.eignung, .m .schiffsfuehrerPatentA, .m .funkZeugnis, .offen]])
  | _ => none

/-- Z 4.16: Grundausbildung A 4, außer bei den Verwendungen der Z 4.8 bis 4.15. -/
def definitivA4 : Sonder → Erfordernis
  | .berufskraftfahrer | .facharbeiter | .leitenderFacharbeiter | .militaerLuftfahrt | .munitionsfacharbeiter
  | .facharbeiterSchifffahrt | .spezialarbeiterWasserbau => [[]]
  | _ => weg [.grundausbildung .a4]

/-- Z 5.5 bis 5.15. -/
def a5Mit (g : GA) : Sonder → Option Erfordernis
  | .allgemein => some [[.eignung]]
  | .facharbeiter => some (zusaetzlich [[.eignung]] lehrberuf)
  | .hilfsdienstHoehererArt => some [[.eignung, .zeit .hilfsdienstGebietskoerperschaft 48, .m (.grundausbildung g)]]
  | .kraftwagenlenker => some [[.eignung, .m .kraftfahrerUeberwiegend, .m .lenkerberechtigung]]
  | .militaerhundefuehrer => some [[.eignung, .m (.grundausbildung g), .m .militaerhundeVerwendung]]
  | .spezialfahrzeug => some [[.eignung, .m .spezialfahrzeugBerechtigung]]
  | .strassenwaerter => some [[.eignung, .m (.grundausbildung g), .m .strassenwaerterVerwendung]]
  | .taucher => some [[.eignung, .m .sprengberechtigung, .m .unterwasserSprengen, .m .taucherVerwendung]]
  | _ => none

/-- Z 5.17: Grundausbildung A 5, außer bei den Verwendungen der Z 5.7 bis 5.15 und Kurieren der Präsidentschaftskanzlei. -/
def definitivA5 : Sonder → Erfordernis
  | .facharbeiter | .hilfsdienstHoehererArt | .kraftwagenlenker | .militaerhundefuehrer | .spezialfahrzeug
  | .strassenwaerter | .taucher | .kurierPraesidentschaft => [[]]
  | _ => weg [.grundausbildung .a5]

/-- Z 6.1: Anlernfähigkeit und dauernde Ausübung der Verwendung. -/
def a6 : Sonder → Option Erfordernis
  | .allgemein => some (weg [.anlernFaehigkeit, .dauerndeVerwendung])
  | _ => none

/-- Z 7.1: die für die Verwendung erforderliche Eignung. -/
def a7 : Sonder → Option Erfordernis
  | .allgemein => some [[.eignung]]
  | _ => none

/-- Beispiele zu A 4 bis A 7. -/
theorem bdg_anlage_a4_bis_7_beispiele :
    let p (m : List Merkmal) (z : List (Zeitart × Nat)) (e : Wertung) : Person := ⟨m, z, e, []⟩
    pruefe (a4 .allgemein) (p [] [] .ja) = .ja ∧ pruefe (a4 .allgemein) (p [] [] .offen) = .offen ∧
    pruefe (a4 .gebaeudeaufsicht) (p [] [] .ja) = .nein ∧
    pruefe (a4 .berufskraftfahrer) (p [.fuehrerscheinC, .lehrberufBerufskraftfahrer, .berufskraftfahrerVerwendung] [] .ja) = .ja ∧
    pruefe (a4 .berufskraftfahrer) (p [.fuehrerscheinC, .lehrberufBerufskraftfahrer, .berufskraftfahrerVerwendung] [] .nein) = .nein ∧
    pruefe (a4 .berufskraftfahrer) (p [.fuehrerscheinC] [] .ja) = .nein ∧
    pruefe (a4 .facharbeiter) (p [.verwendungImLehrberuf, .facharbeiterAufstieg] [] .ja) = .ja ∧
    pruefe (a4 .facharbeiter) (p [.verwendungImLehrberuf, .lehrberufErlernt] [] .nein) = .nein ∧
    pruefe (a4 .leitenderFacharbeiter)
      (p [.verwendungImLehrberuf, .leitungsfunktion, .arbeitsplatzDerGruppeImLehrberuf, .lehrberufErlernt] [] .ja) = .ja ∧
    pruefe (a4 .leitenderFacharbeiter)
      (p [.verwendungImLehrberuf, .besondersQualifiziert, .arbeitsplatzDerGruppeImLehrberuf, .lehrberufErlernt] [] .ja) = .ja ∧
    pruefe (a4 .militaerLuftfahrt) (p [.militaerLuftfahrtAssistent] [] .nein) = .ja ∧
    pruefe (a4 .munitionsfacharbeiter)
      (p [.taetigkeitNichtVomBAG, .munitionsLehrgang, .facharbeiterAufstieg, .verwendungMunitionsfacharbeiter] [] .ja) = .ja ∧
    pruefe (a4 .facharbeiterSchifffahrt) (p [.schiffsfuehrerPatentA, .funkZeugnis, .verwendungImLehrberuf, .lehrberufErlernt] [] .ja) = .ja ∧
    pruefe (a4 .spezialarbeiterWasserbau) (p [] [] .ja) = .offen ∧
    pruefe (a5Mit .a5 .allgemein) (p [] [] .ja) = .ja ∧ pruefe (a5Mit .a5 .facharbeiter) (p [] [] .ja) = .nein ∧
    pruefe (a5Mit .a5 .hilfsdienstHoehererArt) (p [.grundausbildung .a5] [(.hilfsdienstGebietskoerperschaft, 48)] .ja) = .ja ∧
    pruefe (a5Mit .a5 .hilfsdienstHoehererArt) (p [.grundausbildung .a5] [(.hilfsdienstGebietskoerperschaft, 47)] .ja) = .nein ∧
    pruefe (a5Mit .a5 .kraftwagenlenker) (p [.kraftfahrerUeberwiegend, .lenkerberechtigung] [] .ja) = .ja ∧
    pruefe (a5Mit .a5 .militaerhundefuehrer) (p [.grundausbildung .a5, .militaerhundeVerwendung] [] .ja) = .ja ∧
    pruefe (a5Mit .p3 .militaerhundefuehrer) (p [.grundausbildung .a5, .militaerhundeVerwendung] [] .ja) = .nein ∧
    pruefe (a5Mit .a5 .spezialfahrzeug) (p [] [] .ja) = .nein ∧
    pruefe (a5Mit .a5 .strassenwaerter) (p [.grundausbildung .a5, .strassenwaerterVerwendung] [] .ja) = .ja ∧
    pruefe (a5Mit .a5 .taucher) (p [.sprengberechtigung, .unterwasserSprengen, .taucherVerwendung] [] .ja) = .ja ∧
    pruefe (a6 .allgemein) (p [.anlernFaehigkeit, .dauerndeVerwendung] [] .nein) = .ja ∧
    pruefe (a6 .allgemein) (p [.anlernFaehigkeit] [] .ja) = .nein ∧ pruefe (a7 .allgemein) (p [] [] .nein) = .nein ∧
    pruefe (a6 .sport) (p [] [] .ja) = .offen ∧ pruefe (a7 .sport) (p [] [] .ja) = .offen ∧
    wert (p [] [] .ja) (definitivA4 .berufskraftfahrer) = .ja ∧ wert (p [] [] .ja) (definitivA4 .allgemein) = .nein ∧
    wert (p [] [] .ja) (definitivA5 .kurierPraesidentschaft) = .ja ∧ wert (p [] [] .ja) (definitivA5 .allgemein) = .nein := by decide

/-- Die Sonderfälle, über die die Anlage unterscheidet (für die Wortlaut-Tabelle). -/
private def alle : List Sonder :=
  [.allgemein, .apotheker false, .apotheker true, .arzt false, .arzt true, .seelsorger false, .seelsorger true,
    .finanzprokuratur 0, .finanzprokuratur 1, .finanzprokuratur 2, .finanzprokuratur 3, .verkehrsleiter 0,
    .verkehrsleiter 1, .verkehrsleiter 2, .verkehrsleiter 3, .verkehrsleiter 4, .verkehrsleiter 5, .verkehrsleiter
    6, .verkehrsleiter 7, .verkehrsleiter 8, .dienstklasse 0, .dienstklasse 1, .dienstklasse 2, .dienstklasse 3,
    .dienstklasse 4, .dienstklasse 5, .dienstklasse 6, .dienstklasse 7, .dienstklasse 8, .auswaertigerDienst,
    .rechtskundig, .arbeitsmarktverwaltung, .arbeitsinspektion, .graveur, .kellereiinspektor, .landwirtschaft,
    .rechnungsdienst, .reitschule, .sozialerBetreuungsdienst, .staatsdruckerei, .verkehrsArbeitsinspektion,
    .veterinaer, .medizinischTechnisch, .ptaDienst, .ptaTechnik, .badebetrieb, .militaerLuftfahrt,
    .ehemaligerExekutivdienst, .gebaeudeaufsichtLeiter, .kraftfahrerPraesidentschaft, .kraftfahrerBezuegeG,
    .schifffahrtsaufsicht, .spezialarbeiter, .spezialarbeiterSchifffahrt, .strassenmeister, .technischerDienst,
    .verhandlungsschriftfuehrer, .geraetekommandant, .kapitaenWasserbau, .leitenderFacharbeiterWasserbau,
    .wirtschaftsdienst, .gebaeudeaufsicht, .berufskraftfahrer, .facharbeiter, .leitenderFacharbeiter,
    .munitionsfacharbeiter, .facharbeiterSchifffahrt, .spezialarbeiterWasserbau, .hilfsdienstHoehererArt,
    .kraftwagenlenker, .militaerhundefuehrer, .spezialfahrzeug, .strassenwaerter, .taucher, .kurierPraesidentschaft,
    .hoehereMilitaerischeFuehrung, .intendanzdienst, .militaerfachlicherDienst, .musikoffizier,
    .sanitaetsunteroffizier, .garageWerkmeister, .unteroffiziersfunktion, .funktionsgruppe12,
    .allgemeinerVerwaltungsdienst, .sondervertragGrenzdienst, .dienststufeUeberGrundstufe, .kunstfach, .facharzt,
    .religion, .lebendeFremdsprache, .keinLehramtVorgesehen, .wirtschaftspaedagogik, .haushaltsoekonomie,
    .allgemeinbildend, .sozialfach, .musikfach, .bildnerisch, .kindergartenPraxis, .sport,
    .fachpraktisch, .landForstFachunterricht, .pflichtschulPraxisschule, .bundessportakademie, .landForstPraktisch,
    .werkerziehung, .pt2Gehoben, .mitLehrberuf, .fernmeldebauOderPostautowerkstaette, .oberin, .staendigeVertretung,
    .lehrhebamme, .kinderpflege, .psychiatrisch, .sanitaetshilfsdienst, .pflegehilfe, .kunstUniversitaet, .hortHeimPraxis,
    .minderheitenschulwesen, .kasernierungVerlangt, .kasernierungNichtVerlangt, .musikoffizierDienstklasse 5,
    .musikoffizierDienstklasse 6, .musikoffizierDienstklasse 8]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 2000000 in
/-- Wortlaut-Tabelle: alle Wege jeder Verwendung, Ziffer für Ziffer. Eine Verwendung, die hier fehlt, ist offen. -/
theorem bdg_anlage_verwaltung_wortlaut :
    alle.filterMap (fun s => (a1 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .hochschulbildung], [.m .bachelor]]), (.apotheker false, [[.m .hochschulbildung, .m
        .apothekerpruefung], [.m .bachelor, .m .apothekerpruefung]]), (.apotheker true, [[.m .hochschulbildung, .m
        .apothekerpruefung, .m .apothekenleitung], [.m .bachelor, .m .apothekerpruefung, .m .apothekenleitung]]),
        (.arzt false, [[.m .hochschulbildung, .m .aerzteberechtigung], [.m .bachelor, .m .aerzteberechtigung]]),
        (.arzt true, [[.m .hochschulbildung, .m .aerzteberechtigung], [.m .bachelor, .m .aerzteberechtigung]]),
        (.seelsorger false, [[.m .hochschulbildung, .m .seelsorgeErmaechtigung], [.m .bachelor, .m
        .seelsorgeErmaechtigung]]), (.seelsorger true, [[.m .hochschulbildung, .m .seelsorgeErmaechtigung], [.m
        .bachelor, .m .seelsorgeErmaechtigung]]), (.finanzprokuratur 0, [[.m .hochschulbildung, .zeit .rechtsberuflich
        5], [.m .bachelor, .zeit .rechtsberuflich 5]]), (.finanzprokuratur 1, [[.m .hochschulbildung, .zeit
        .rechtsberuflich 5], [.m .bachelor, .zeit .rechtsberuflich 5]]), (.finanzprokuratur 2, [[.m .hochschulbildung,
        .zeit .rechtsberuflich 5, .m .rechtsanwaltspruefung], [.m .bachelor, .zeit .rechtsberuflich 5, .m
        .rechtsanwaltspruefung]]), (.finanzprokuratur 3, [[.m .hochschulbildung, .zeit .rechtsberuflich 5, .m
        .rechtsanwaltspruefung], [.m .bachelor, .zeit .rechtsberuflich 5, .m .rechtsanwaltspruefung]]),
        (.auswaertigerDienst, [[.m .hochschulbildung], [.m .bachelor, .m .diplomatischeAkademie]]), (.rechtskundig,
        [[.m .rechtsstudium]])] ∧
    alle.filterMap (fun s => (a2Mit .a2 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .matura], [.m .lehrabschluss, .m .fachakademie, .m .studienberechtigung]]),
        (.arbeitsmarktverwaltung, [[.m .matura], [.m .lehrabschluss, .m .fachakademie, .m .studienberechtigung],
        [.zeit .amvFachdienst 72, .zeit .amvProbeGehoben 36]]), (.arbeitsinspektion, [[.m .matura, .zeit
        .praxisBetrieb 24], [.m .matura, .m .htl], [.m .lehrabschluss, .m .fachakademie, .m .studienberechtigung,
        .zeit .praxisBetrieb 24], [.m .lehrabschluss, .m .fachakademie, .m .studienberechtigung, .m .htl], [.zeit
        .arbeitsinspektion 96, .m (.grundausbildung .a2)], [.zeit .qualifiziertePraxisBetrieb 96, .m (.grundausbildung
        .a2)], [.zeitMit .arbeitsinspektion .qualifiziertePraxisBetrieb 96 96, .m (.grundausbildung .a2), .offen]]),
        (.graveur, [[.m .graveurkunst, .zeit .hauptmuenzamt 96]]), (.kellereiinspektor, [[.m .matura, .zeit .praxis
        60], [.m .lehrabschluss, .m .fachakademie, .m .studienberechtigung, .zeit .praxis 60]]), (.landwirtschaft,
        [[.m .matura, .zeit .praxis 24], [.m .lehrabschluss, .m .fachakademie, .m .studienberechtigung, .zeit .praxis
        24]]), (.rechnungsdienst, [[.m .matura, .m .haushaltsrechtKenntnisse], [.m .lehrabschluss, .m .fachakademie,
        .m .studienberechtigung, .m .haushaltsrechtKenntnisse]]), (.reitschule, [[.m .hoheSchule, .zeit
        .reitschuleDienst 96]]), (.sozialerBetreuungsdienst, [[.m .matura], [.m .lehrabschluss, .m .fachakademie, .m
        .studienberechtigung], [.m .sozialeLehranstalt]]), (.staatsdruckerei, [[.m .matura], [.m .lehrabschluss, .m
        .fachakademie, .m .studienberechtigung], [.zeit .staatsdruckereiFachdienst 72], [.m .fachschuleReproDruck,
        .zeit .staatsdruckereiFachdienst 48], [.m .fachschuleReproDruck, .urteil .gleichzuwertendePraxisDruck],
        [.urteil .gleichzuwertendePraxisDruck, .offen]]), (.verkehrsArbeitsinspektion, [[.m .matura, .zeit
        .praxisVerkehrsbetrieb 24], [.m .matura, .m .htl, .zeit .praxisNachHtl 24], [.m .lehrabschluss, .m
        .fachakademie, .m .studienberechtigung, .zeit .praxisVerkehrsbetrieb 24], [.m .lehrabschluss, .m
        .fachakademie, .m .studienberechtigung, .m .htl, .zeit .praxisNachHtl 24], [.zeit .verkehrsInspektion 96, .m
        (.grundausbildung .a2)], [.zeit .qualifiziertePraxisVerkehr 96, .m (.grundausbildung .a2)], [.zeitMit
        .verkehrsInspektion .qualifiziertePraxisVerkehr 96 96, .m (.grundausbildung .a2), .offen]]), (.veterinaer,
        [[.m .matura, .m .veterinaerLehrgang], [.m .lehrabschluss, .m .fachakademie, .m .studienberechtigung, .m
        .veterinaerLehrgang]])] ∧
    alle.filterMap (fun s => (a3Mit .a3 s).map (fun e => (s, e))) =
      [(.allgemein, [[.zeit .mittlererDienst 48, .m (.grundausbildung .a3)], [.m .bereichLandesverteidigung,
        .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .a3)], [.m .lehrabschluss, .m
        .meisterpruefung, .m (.grundausbildung .a3)], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .meisterpruefung, .m .besondersQualifiziert,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .meisterpruefung, .m .besondersQualifiziert,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg]]), (.arbeitsmarktverwaltung, [[.zeit
        .mittlererDienst 48, .m (.grundausbildung .a3)], [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst
        .wehrdienst322 48 48, .m (.grundausbildung .a3)], [.m .lehrabschluss, .m .meisterpruefung, .m
        (.grundausbildung .a3)], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .lehrberufErlernt], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .facharbeiterAufstieg], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .lehrberufErlernt], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .facharbeiterAufstieg], [.zeit .lehreNachVerwendung 48, .zeit .bundVerwendung 24, .m
        .lehrberufEinschlaegig, .m (.grundausbildung .a3)]]), (.rechnungsdienst, [[.zeit .mittlererDienst 48, .m
        (.grundausbildung .a3), .m .haushaltsrechtKenntnisse], [.m .bereichLandesverteidigung, .zeitMit
        .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .a3), .m .haushaltsrechtKenntnisse], [.m
        .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .a3), .m .haushaltsrechtKenntnisse], [.m
        .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m
        .haushaltsrechtKenntnisse], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .facharbeiterAufstieg, .m .haushaltsrechtKenntnisse], [.m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m .haushaltsrechtKenntnisse], [.m .meisterpruefung,
        .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m
        .haushaltsrechtKenntnisse]]), (.badebetrieb, [[.zeit .mittlererDienst 48, .m .sportlehrerAusbildung], [.m
        .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m .sportlehrerAusbildung], [.m
        .lehrabschluss, .m .meisterpruefung, .m .sportlehrerAusbildung], [.m .meisterpruefung, .m .leitungsfunktion,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .offen], [.m .meisterpruefung, .m
        .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .offen], [.m
        .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt,
        .offen], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .facharbeiterAufstieg, .offen]]), (.militaerLuftfahrt, [[.zeit .mittlererDienst 48, .m (.grundausbildung
        .a3)], [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung
        .a3)], [.m .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .a3)], [.m .militaerLuftfahrtWart]]),
        (.ehemaligerExekutivdienst, [[.zeit .mittlererDienst 48, .m (.grundausbildung .a3)], [.m
        .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .a3)], [.m
        .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .a3)], [.m .meisterpruefung, .m .leitungsfunktion,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .meisterpruefung, .m .besondersQualifiziert,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .meisterpruefung, .m .besondersQualifiziert,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .ausgeschiedenNurGesundheit, .zeit
        .mittlererDienst 72, .m (.grundausbildung .wachebeamte), .m .fachdienstArbeitsplatz]]),
        (.gebaeudeaufsichtLeiter, [[.zeit .mittlererDienst 48, .m (.grundausbildung .a3), .m .lehrberufEinschlaegig],
        [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .a3), .m
        .lehrberufEinschlaegig], [.m .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .a3), .m
        .lehrberufEinschlaegig], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .lehrberufErlernt, .m .lehrberufEinschlaegig], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m .lehrberufEinschlaegig], [.m .meisterpruefung,
        .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m
        .lehrberufEinschlaegig], [.m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m .lehrberufEinschlaegig]]),
        (.kraftfahrerPraesidentschaft, [[.m .lenkerberechtigung, .m .kurierErfordernisse, .m .kraftfahrerUeberwiegend,
        .m .sicherheitsEignung, .zeit .mittlererDienst 48, .m (.grundausbildung .a3)], [.m .lenkerberechtigung, .m
        .kurierErfordernisse, .m .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .m .bereichLandesverteidigung,
        .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .a3)], [.m .lenkerberechtigung, .m
        .kurierErfordernisse, .m .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .m .lehrabschluss, .m
        .meisterpruefung, .m (.grundausbildung .a3)], [.m .lenkerberechtigung, .m .kurierErfordernisse, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .lenkerberechtigung, .m .kurierErfordernisse, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .lenkerberechtigung, .m
        .kurierErfordernisse, .m .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .m .meisterpruefung, .m
        .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .lenkerberechtigung,
        .m .kurierErfordernisse, .m .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .m .meisterpruefung, .m
        .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m
        .lenkerberechtigung, .m .kurierErfordernisse, .m .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .offen]]),
        (.kraftfahrerBezuegeG, [[.m .lenkerberechtigung, .m .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .zeit
        .mittlererDienst 48, .m (.grundausbildung .a3)], [.m .lenkerberechtigung, .m .kraftfahrerUeberwiegend, .m
        .sicherheitsAusbildung, .m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m
        (.grundausbildung .a3)], [.m .lenkerberechtigung, .m .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .m
        .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .a3)], [.m .lenkerberechtigung, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .lenkerberechtigung, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .lenkerberechtigung, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .lenkerberechtigung, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .lenkerberechtigung, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .offen]]), (.schifffahrtsaufsicht, [[.zeit
        .mittlererDienst 48, .m (.grundausbildung .a3), .m .schifffahrtsaufsichtsorgan, .m .schiffsfuehrerPatent20m,
        .m .ukwSprechfunkzeugnis], [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m
        (.grundausbildung .a3), .m .schifffahrtsaufsichtsorgan, .m .schiffsfuehrerPatent20m, .m
        .ukwSprechfunkzeugnis], [.m .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .a3), .m
        .schifffahrtsaufsichtsorgan, .m .schiffsfuehrerPatent20m, .m .ukwSprechfunkzeugnis], [.m .meisterpruefung, .m
        .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m .schifffahrtsaufsichtsorgan,
        .m .schiffsfuehrerPatent20m, .m .ukwSprechfunkzeugnis], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m .schifffahrtsaufsichtsorgan, .m
        .schiffsfuehrerPatent20m, .m .ukwSprechfunkzeugnis], [.m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m .schifffahrtsaufsichtsorgan, .m
        .schiffsfuehrerPatent20m, .m .ukwSprechfunkzeugnis], [.m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m .schifffahrtsaufsichtsorgan, .m
        .schiffsfuehrerPatent20m, .m .ukwSprechfunkzeugnis]]), (.spezialarbeiter, [[.m .lehrberufErlernt, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .keineMeisterpruefungVorgesehen], [.m .facharbeiterAufstieg, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .keineMeisterpruefungVorgesehen]]), (.spezialarbeiterSchifffahrt, [[.m
        .lehrberufErlernt, .m .arbeitsplatzDerGruppeImLehrberuf, .m .schiffsfuehrerPatentA, .m .funkZeugnis], [.m
        .facharbeiterAufstieg, .m .arbeitsplatzDerGruppeImLehrberuf, .m .schiffsfuehrerPatentA, .m .funkZeugnis]]),
        (.strassenmeister, [[.zeit .mittlererDienst 48, .m (.grundausbildung .a3), .m .fachschuleBauMaschinen, .m
        .lenkerberechtigung], [.zeit .mittlererDienst 48, .m (.grundausbildung .a3), .m .lehrberufStrassenbau, .zeit
        .strassenbauZusaetzlich 48, .m .lenkerberechtigung], [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst
        .wehrdienst322 48 48, .m (.grundausbildung .a3), .m .fachschuleBauMaschinen, .m .lenkerberechtigung], [.m
        .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .a3), .m
        .lehrberufStrassenbau, .zeit .strassenbauZusaetzlich 48, .m .lenkerberechtigung], [.m .lehrabschluss, .m
        .meisterpruefung, .m (.grundausbildung .a3), .m .fachschuleBauMaschinen, .m .lenkerberechtigung], [.m
        .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .a3), .m .lehrberufStrassenbau, .zeit
        .strassenbauZusaetzlich 48, .m .lenkerberechtigung], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m .fachschuleBauMaschinen, .m .lenkerberechtigung],
        [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m
        .lehrberufStrassenbau, .zeit .strassenbauZusaetzlich 48, .m .lenkerberechtigung], [.m .meisterpruefung, .m
        .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m .fachschuleBauMaschinen,
        .m .lenkerberechtigung], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .facharbeiterAufstieg, .m .lehrberufStrassenbau, .zeit .strassenbauZusaetzlich 48, .m .lenkerberechtigung],
        [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt,
        .m .fachschuleBauMaschinen, .m .lenkerberechtigung], [.m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m .lehrberufStrassenbau, .zeit
        .strassenbauZusaetzlich 48, .m .lenkerberechtigung], [.m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m .fachschuleBauMaschinen, .m
        .lenkerberechtigung], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .facharbeiterAufstieg, .m .lehrberufStrassenbau, .zeit .strassenbauZusaetzlich 48, .m
        .lenkerberechtigung]]), (.technischerDienst, [[.zeit .mittlererDienst 48, .m (.grundausbildung .a3)], [.m
        .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .a3)], [.m
        .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .a3)], [.m .meisterpruefung, .m .leitungsfunktion,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .meisterpruefung, .m .besondersQualifiziert,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .meisterpruefung, .m .besondersQualifiziert,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.zeitMit .mittlererDienst
        .mittlereLehranstalt 24 48, .m (.grundausbildung .a3)]]), (.verhandlungsschriftfuehrer, [[.zeit
        .mittlererDienst 48, .m (.grundausbildung .a3), .zeit .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung],
        [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .a3),
        .zeit .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung], [.m .lehrabschluss, .m .meisterpruefung, .m
        (.grundausbildung .a3), .zeit .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung], [.m .meisterpruefung,
        .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .zeit
        .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .zeit .verhandlungsschriftfuehrer 48, .m
        .stenotypiepruefung], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .lehrberufErlernt, .zeit .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung], [.m .meisterpruefung, .m
        .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .zeit
        .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung]]), (.geraetekommandant, [[.m .fachschuleMechElektro,
        .m .geraetekommandantVerwendung, .m (.grundausbildung .a3)], [.zeit .wasserbauVerwendung 96, .m
        .motorenwaerterpruefung, .m .geraetekommandantVerwendung, .m (.grundausbildung .a3)]]), (.kapitaenWasserbau,
        [[.m .motorschiffBerechtigung, .m .kapitaenVerwendung, .m (.grundausbildung .a3)]]), (.wirtschaftsdienst,
        [[.zeit .mittlererDienst 48, .m (.grundausbildung .a3)], [.m .bereichLandesverteidigung, .zeitMit
        .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .a3)], [.m .lehrabschluss, .m .meisterpruefung, .m
        (.grundausbildung .a3)], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .lehrberufErlernt], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .facharbeiterAufstieg], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .lehrberufErlernt], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .facharbeiterAufstieg], [.zeitMit .mittlererDienst .mittlereLehranstalt 24 48, .m (.grundausbildung
        .a3)]])] ∧
    alle.filterMap (fun s => (a3Mit .c s).map (fun e => (s, e))) =
      [(.allgemein, [[.zeit .mittlererDienst 48, .m (.grundausbildung .c)], [.m .bereichLandesverteidigung, .zeitMit
        .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .c)], [.m .lehrabschluss, .m .meisterpruefung, .m
        (.grundausbildung .c)], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .lehrberufErlernt], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .facharbeiterAufstieg], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .lehrberufErlernt], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .facharbeiterAufstieg]]), (.arbeitsmarktverwaltung, [[.zeit .mittlererDienst 48, .m (.grundausbildung .c)],
        [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .c)], [.m
        .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .c)], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .meisterpruefung, .m .besondersQualifiziert,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .meisterpruefung, .m .besondersQualifiziert,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.zeit .lehreNachVerwendung 48, .zeit
        .bundVerwendung 24, .m .lehrberufEinschlaegig, .m (.grundausbildung .c)]]), (.rechnungsdienst, [[.zeit
        .mittlererDienst 48, .m (.grundausbildung .c), .m .haushaltsrechtKenntnisse], [.m .bereichLandesverteidigung,
        .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .c), .m .haushaltsrechtKenntnisse], [.m
        .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .c), .m .haushaltsrechtKenntnisse], [.m
        .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m
        .haushaltsrechtKenntnisse], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .facharbeiterAufstieg, .m .haushaltsrechtKenntnisse], [.m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m .haushaltsrechtKenntnisse], [.m .meisterpruefung,
        .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m
        .haushaltsrechtKenntnisse]]), (.badebetrieb, [[.zeit .mittlererDienst 48, .m .sportlehrerAusbildung], [.m
        .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m .sportlehrerAusbildung], [.m
        .lehrabschluss, .m .meisterpruefung, .m .sportlehrerAusbildung], [.m .meisterpruefung, .m .leitungsfunktion,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .offen], [.m .meisterpruefung, .m
        .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .offen], [.m
        .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt,
        .offen], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .facharbeiterAufstieg, .offen]]), (.militaerLuftfahrt, [[.zeit .mittlererDienst 48, .m (.grundausbildung .c)],
        [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .c)], [.m
        .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .c)], [.m .militaerLuftfahrtWart]]),
        (.ehemaligerExekutivdienst, [[.zeit .mittlererDienst 48, .m (.grundausbildung .c)], [.m
        .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .c)], [.m
        .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .c)], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .meisterpruefung, .m .besondersQualifiziert,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .meisterpruefung, .m .besondersQualifiziert,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .ausgeschiedenNurGesundheit, .zeit
        .mittlererDienst 72, .m (.grundausbildung .wachebeamte), .m .fachdienstArbeitsplatz]]),
        (.gebaeudeaufsichtLeiter, [[.zeit .mittlererDienst 48, .m (.grundausbildung .c), .m .lehrberufEinschlaegig],
        [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .c), .m
        .lehrberufEinschlaegig], [.m .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .c), .m
        .lehrberufEinschlaegig], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .lehrberufErlernt, .m .lehrberufEinschlaegig], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m .lehrberufEinschlaegig], [.m .meisterpruefung,
        .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m
        .lehrberufEinschlaegig], [.m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m .lehrberufEinschlaegig]]),
        (.kraftfahrerPraesidentschaft, [[.m .lenkerberechtigung, .m .kurierErfordernisse, .m .kraftfahrerUeberwiegend,
        .m .sicherheitsEignung, .zeit .mittlererDienst 48, .m (.grundausbildung .c)], [.m .lenkerberechtigung, .m
        .kurierErfordernisse, .m .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .m .bereichLandesverteidigung,
        .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .c)], [.m .lenkerberechtigung, .m
        .kurierErfordernisse, .m .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .m .lehrabschluss, .m
        .meisterpruefung, .m (.grundausbildung .c)], [.m .lenkerberechtigung, .m .kurierErfordernisse, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .lenkerberechtigung, .m .kurierErfordernisse, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .lenkerberechtigung, .m
        .kurierErfordernisse, .m .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .m .meisterpruefung, .m
        .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .lenkerberechtigung,
        .m .kurierErfordernisse, .m .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .m .meisterpruefung, .m
        .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m
        .lenkerberechtigung, .m .kurierErfordernisse, .m .kraftfahrerUeberwiegend, .m .sicherheitsEignung, .offen]]),
        (.kraftfahrerBezuegeG, [[.m .lenkerberechtigung, .m .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .zeit
        .mittlererDienst 48, .m (.grundausbildung .c)], [.m .lenkerberechtigung, .m .kraftfahrerUeberwiegend, .m
        .sicherheitsAusbildung, .m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m
        (.grundausbildung .c)], [.m .lenkerberechtigung, .m .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .m
        .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .c)], [.m .lenkerberechtigung, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .lenkerberechtigung, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .lenkerberechtigung, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .lenkerberechtigung, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .lenkerberechtigung, .m
        .kraftfahrerUeberwiegend, .m .sicherheitsAusbildung, .offen]]), (.schifffahrtsaufsicht, [[.zeit
        .mittlererDienst 48, .m (.grundausbildung .c), .m .schifffahrtsaufsichtsorgan, .m .schiffsfuehrerPatent20m, .m
        .ukwSprechfunkzeugnis], [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m
        (.grundausbildung .c), .m .schifffahrtsaufsichtsorgan, .m .schiffsfuehrerPatent20m, .m .ukwSprechfunkzeugnis],
        [.m .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .c), .m .schifffahrtsaufsichtsorgan, .m
        .schiffsfuehrerPatent20m, .m .ukwSprechfunkzeugnis], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m .schifffahrtsaufsichtsorgan, .m
        .schiffsfuehrerPatent20m, .m .ukwSprechfunkzeugnis], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m .schifffahrtsaufsichtsorgan, .m
        .schiffsfuehrerPatent20m, .m .ukwSprechfunkzeugnis], [.m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m .schifffahrtsaufsichtsorgan, .m
        .schiffsfuehrerPatent20m, .m .ukwSprechfunkzeugnis], [.m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m .schifffahrtsaufsichtsorgan, .m
        .schiffsfuehrerPatent20m, .m .ukwSprechfunkzeugnis]]), (.spezialarbeiter, [[.m .lehrberufErlernt, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .keineMeisterpruefungVorgesehen], [.m .facharbeiterAufstieg, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .keineMeisterpruefungVorgesehen]]), (.spezialarbeiterSchifffahrt, [[.m
        .lehrberufErlernt, .m .arbeitsplatzDerGruppeImLehrberuf, .m .schiffsfuehrerPatentA, .m .funkZeugnis], [.m
        .facharbeiterAufstieg, .m .arbeitsplatzDerGruppeImLehrberuf, .m .schiffsfuehrerPatentA, .m .funkZeugnis]]),
        (.strassenmeister, [[.zeit .mittlererDienst 48, .m (.grundausbildung .c), .m .fachschuleBauMaschinen, .m
        .lenkerberechtigung], [.zeit .mittlererDienst 48, .m (.grundausbildung .c), .m .lehrberufStrassenbau, .zeit
        .strassenbauZusaetzlich 48, .m .lenkerberechtigung], [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst
        .wehrdienst322 48 48, .m (.grundausbildung .c), .m .fachschuleBauMaschinen, .m .lenkerberechtigung], [.m
        .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .c), .m
        .lehrberufStrassenbau, .zeit .strassenbauZusaetzlich 48, .m .lenkerberechtigung], [.m .lehrabschluss, .m
        .meisterpruefung, .m (.grundausbildung .c), .m .fachschuleBauMaschinen, .m .lenkerberechtigung], [.m
        .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .c), .m .lehrberufStrassenbau, .zeit
        .strassenbauZusaetzlich 48, .m .lenkerberechtigung], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m .fachschuleBauMaschinen, .m .lenkerberechtigung],
        [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m
        .lehrberufStrassenbau, .zeit .strassenbauZusaetzlich 48, .m .lenkerberechtigung], [.m .meisterpruefung, .m
        .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m .fachschuleBauMaschinen,
        .m .lenkerberechtigung], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .facharbeiterAufstieg, .m .lehrberufStrassenbau, .zeit .strassenbauZusaetzlich 48, .m .lenkerberechtigung],
        [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt,
        .m .fachschuleBauMaschinen, .m .lenkerberechtigung], [.m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .m .lehrberufStrassenbau, .zeit
        .strassenbauZusaetzlich 48, .m .lenkerberechtigung], [.m .meisterpruefung, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .m .fachschuleBauMaschinen, .m
        .lenkerberechtigung], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .facharbeiterAufstieg, .m .lehrberufStrassenbau, .zeit .strassenbauZusaetzlich 48, .m
        .lenkerberechtigung]]), (.technischerDienst, [[.zeit .mittlererDienst 48, .m (.grundausbildung .c)], [.m
        .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .c)], [.m
        .lehrabschluss, .m .meisterpruefung, .m (.grundausbildung .c)], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.m .meisterpruefung, .m .besondersQualifiziert,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.m .meisterpruefung, .m .besondersQualifiziert,
        .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg], [.zeitMit .mittlererDienst
        .mittlereLehranstalt 24 48, .m (.grundausbildung .c)]]), (.verhandlungsschriftfuehrer, [[.zeit
        .mittlererDienst 48, .m (.grundausbildung .c), .zeit .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung],
        [.m .bereichLandesverteidigung, .zeitMit .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .c),
        .zeit .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung], [.m .lehrabschluss, .m .meisterpruefung, .m
        (.grundausbildung .c), .zeit .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung], [.m .meisterpruefung, .m
        .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt, .zeit
        .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung], [.m .meisterpruefung, .m .leitungsfunktion, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .zeit .verhandlungsschriftfuehrer 48, .m
        .stenotypiepruefung], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .lehrberufErlernt, .zeit .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung], [.m .meisterpruefung, .m
        .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg, .zeit
        .verhandlungsschriftfuehrer 48, .m .stenotypiepruefung]]), (.geraetekommandant, [[.m .fachschuleMechElektro,
        .m .geraetekommandantVerwendung, .m (.grundausbildung .c)], [.zeit .wasserbauVerwendung 96, .m
        .motorenwaerterpruefung, .m .geraetekommandantVerwendung, .m (.grundausbildung .c)]]), (.kapitaenWasserbau,
        [[.m .motorschiffBerechtigung, .m .kapitaenVerwendung, .m (.grundausbildung .c)]]), (.wirtschaftsdienst,
        [[.zeit .mittlererDienst 48, .m (.grundausbildung .c)], [.m .bereichLandesverteidigung, .zeitMit
        .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .c)], [.m .lehrabschluss, .m .meisterpruefung, .m
        (.grundausbildung .c)], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .lehrberufErlernt], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .facharbeiterAufstieg], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .lehrberufErlernt], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .facharbeiterAufstieg], [.zeitMit .mittlererDienst .mittlereLehranstalt 24 48, .m (.grundausbildung .c)]])] ∧
    alle.filterMap (fun s => (a4 s).map (fun e => (s, e))) =
      [(.allgemein, [[.eignung]]), (.militaerLuftfahrt, [[.m .militaerLuftfahrtAssistent]]), (.gebaeudeaufsicht,
        [[.eignung, .m .lehrberufEinschlaegig]]), (.berufskraftfahrer, [[.eignung, .m .fuehrerscheinC, .m
        .lehrberufBerufskraftfahrer, .m .berufskraftfahrerVerwendung]]), (.facharbeiter, [[.eignung, .m
        .verwendungImLehrberuf, .m .lehrberufErlernt], [.eignung, .m .verwendungImLehrberuf, .m
        .facharbeiterAufstieg]]), (.leitenderFacharbeiter, [[.eignung, .m .verwendungImLehrberuf, .m
        .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .lehrberufErlernt], [.eignung, .m
        .verwendungImLehrberuf, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg],
        [.eignung, .m .verwendungImLehrberuf, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .lehrberufErlernt], [.eignung, .m .verwendungImLehrberuf, .m .besondersQualifiziert, .m
        .arbeitsplatzDerGruppeImLehrberuf, .m .facharbeiterAufstieg]]), (.munitionsfacharbeiter, [[.eignung, .m
        .taetigkeitNichtVomBAG, .m .munitionsLehrgang, .m .facharbeiterAufstieg, .m .verwendungMunitionsfacharbeiter],
        [.eignung, .m .taetigkeitVomBAG, .offen]]), (.facharbeiterSchifffahrt, [[.eignung, .m .schiffsfuehrerPatentA,
        .m .funkZeugnis, .m .verwendungImLehrberuf, .m .lehrberufErlernt], [.eignung, .m .schiffsfuehrerPatentA, .m
        .funkZeugnis, .m .verwendungImLehrberuf, .m .facharbeiterAufstieg], [.eignung, .m .schiffsfuehrerPatentA, .m
        .funkZeugnis, .offen]])] ∧
    alle.filterMap (fun s => (a5Mit .a5 s).map (fun e => (s, e))) =
      [(.allgemein, [[.eignung]]), (.facharbeiter, [[.eignung, .m .lehrberufErlernt], [.eignung, .m
        .facharbeiterAufstieg]]), (.hilfsdienstHoehererArt, [[.eignung, .zeit .hilfsdienstGebietskoerperschaft 48, .m
        (.grundausbildung .a5)]]), (.kraftwagenlenker, [[.eignung, .m .kraftfahrerUeberwiegend, .m
        .lenkerberechtigung]]), (.militaerhundefuehrer, [[.eignung, .m (.grundausbildung .a5), .m
        .militaerhundeVerwendung]]), (.spezialfahrzeug, [[.eignung, .m .spezialfahrzeugBerechtigung]]),
        (.strassenwaerter, [[.eignung, .m (.grundausbildung .a5), .m .strassenwaerterVerwendung]]), (.taucher,
        [[.eignung, .m .sprengberechtigung, .m .unterwasserSprengen, .m .taucherVerwendung]])] ∧
    alle.filterMap (fun s => (a6 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .anlernFaehigkeit, .m .dauerndeVerwendung]])] ∧
    alle.filterMap (fun s => (a7 s).map (fun e => (s, e))) =
      [(.allgemein, [[.eignung]])] ∧
    (alle.map (fun s => (s, definitivA1 s))).filter (fun x => x.2 != definitivA1 .allgemein) =
      [(.apotheker false, [[]]), (.apotheker true, [[]]), (.arzt true, [[]]), (.seelsorger true, [[]])] ∧
    definitivA1 .allgemein = [[.m (.grundausbildung .a1)]] ∧
    (alle.map (fun s => (s, definitivA2 s))).filter (fun x => x.2 != definitivA2 .allgemein) =
      [(.graveur, [[]]), (.reitschule, [[]]), (.veterinaer, [[]])] ∧
    definitivA2 .allgemein = [[.m (.grundausbildung .a2)]] ∧
    (alle.map (fun s => (s, definitivA3 s))).filter (fun x => x.2 != definitivA3 .allgemein) =
      [(.badebetrieb, [[.m (.grundausbildung .a3)]])] ∧
    definitivA3 .allgemein = [[]] ∧
    (alle.map (fun s => (s, definitivA4 s))).filter (fun x => x.2 != definitivA4 .allgemein) =
      [(.militaerLuftfahrt, [[]]), (.berufskraftfahrer, [[]]), (.facharbeiter, [[]]), (.leitenderFacharbeiter, [[]]),
        (.munitionsfacharbeiter, [[]]), (.facharbeiterSchifffahrt, [[]]), (.spezialarbeiterWasserbau, [[]])] ∧
    definitivA4 .allgemein = [[.m (.grundausbildung .a4)]] ∧
    (alle.map (fun s => (s, definitivA5 s))).filter (fun x => x.2 != definitivA5 .allgemein) =
      [(.facharbeiter, [[]]), (.hilfsdienstHoehererArt, [[]]), (.kraftwagenlenker, [[]]), (.militaerhundefuehrer,
        [[]]), (.spezialfahrzeug, [[]]), (.strassenwaerter, [[]]), (.taucher, [[]]), (.kurierPraesidentschaft, [[]])] ∧
    definitivA5 .allgemein = [[.m (.grundausbildung .a5)]] ∧
    hochschule = [[.m .hochschulbildung], [.m .bachelor]] ∧
    matura = [[.m .matura], [.m .lehrabschluss, .m .fachakademie, .m .studienberechtigung]] ∧
    lehrberuf = [[.m .lehrberufErlernt], [.m .facharbeiterAufstieg]] ∧
    a3Grund .a3 =
      [[.zeit .mittlererDienst 48, .m (.grundausbildung .a3)], [.m .bereichLandesverteidigung, .zeitMit
        .mittlererDienst .wehrdienst322 48 48, .m (.grundausbildung .a3)], [.m .lehrabschluss, .m .meisterpruefung, .m
        (.grundausbildung .a3)], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .lehrberufErlernt], [.m .meisterpruefung, .m .leitungsfunktion, .m .arbeitsplatzDerGruppeImLehrberuf, .m
        .facharbeiterAufstieg], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .lehrberufErlernt], [.m .meisterpruefung, .m .besondersQualifiziert, .m .arbeitsplatzDerGruppeImLehrberuf,
        .m .facharbeiterAufstieg]] := by
  repeat' apply And.intro
  all_goals rfl

/-- Z 1.19 Abs 2: sechs Wissensgebiete sind immer Pflicht; die sonstigen (Z 6) nur „erforderlichenfalls“. -/
theorem bdg_anlage_pflichtgebiete :
    pflichtGebiete = [.buergerlich, .straf, .verfassungVerwaltung, .unternehmenArbeitSteuer, .europaVoelker, .grundlagen] := by rfl

/-- Nacharbeit nach dem Review: je Fund ein Fall aus dem Gesetzestext mit Gegenfall. -/
theorem bdg_anlage_verwaltung_nacharbeit :
    let p (m : List Merkmal) (z : List (Zeitart × Nat)) : Person := ⟨m, z, .ja, []⟩
    let g2 : Merkmal := .grundausbildung .a2
    let g3 : Merkmal := .grundausbildung .a3
    -- Z 2.15 Abs 2 und 2.23a Abs 2: acht Jahre qualifizierte Betriebspraxis mit der Grundausbildung
    pruefe (a2Mit .a2 .arbeitsinspektion) (p [g2] [(.qualifiziertePraxisBetrieb, 96)]) = .ja ∧
    pruefe (a2Mit .a2 .arbeitsinspektion) (p [g2] [(.qualifiziertePraxisBetrieb, 95)]) = .nein ∧
    pruefe (a2Mit .a2 .verkehrsArbeitsinspektion) (p [g2] [(.qualifiziertePraxisVerkehr, 96)]) = .ja ∧
    pruefe (a2Mit .a2 .verkehrsArbeitsinspektion) (p [g2] [(.qualifiziertePraxisBetrieb, 96)]) = .nein ∧
    -- Z 2.23 lit a: „oder eine gleichzuwertende Praxis in einem einschlägigen Betrieb“ ist eine Beurteilung
    pruefe (a2Mit .a2 .staatsdruckerei) ⟨[.fachschuleReproDruck], [], .offen, [(.gleichzuwertendePraxisDruck, .ja)]⟩ = .ja ∧
    pruefe (a2Mit .a2 .staatsdruckerei) (p [.fachschuleReproDruck] []) = .offen ∧
    -- Z 3.13 lit c: die Facharbeiter-Aufstiegsausbildung ersetzt die Erlernung (Wege nach Z 3.23 und 3.28)
    pruefe (a3Mit .a3 .allgemein)
      (p [.meisterpruefung, .facharbeiterAufstieg, .leitungsfunktion, .arbeitsplatzDerGruppeImLehrberuf] []) = .ja ∧
    pruefe (a3Mit .a3 .spezialarbeiter)
      (p [.facharbeiterAufstieg, .arbeitsplatzDerGruppeImLehrberuf, .keineMeisterpruefungVorgesehen] []) = .ja ∧
    pruefe (a3Mit .a3 .spezialarbeiter)
      (p [.arbeitsplatzDerGruppeImLehrberuf, .keineMeisterpruefungVorgesehen] []) = .nein ∧
    -- Z 3.16 ersetzt nur Z 3.11 lit b und 3.12 lit c: ob der Meisterweg der Z 3.23 bleibt, ist offen
    pruefe (a3Mit .a3 .badebetrieb)
      (p [.meisterpruefung, .lehrberufErlernt, .leitungsfunktion, .arbeitsplatzDerGruppeImLehrberuf] []) = .offen ∧
    pruefe (a3Mit .a3 .badebetrieb) (p [.meisterpruefung, .lehrberufErlernt] []) = .nein ∧
    -- Z 3.29 Abs 2 lit b: „eine zusätzliche vierjährige Verwendung“ im Straßenbau
    pruefe (a3Mit .a3 .strassenmeister)
      (p [g3, .lehrberufStrassenbau, .lenkerberechtigung] [(.mittlererDienst, 48), (.strassenbauZusaetzlich, 48)]) = .ja ∧
    pruefe (a3Mit .a3 .strassenmeister)
      (p [g3, .lehrberufStrassenbau, .lenkerberechtigung] [(.mittlererDienst, 48)]) = .nein ∧
    -- Z 4.14: ob neben Patent und Funkzeugnis die Z 4.9 gilt, sagt der Text nicht
    pruefe (a4 .facharbeiterSchifffahrt) (p [.schiffsfuehrerPatentA, .funkZeugnis] []) = .offen ∧
    pruefe (a4 .facharbeiterSchifffahrt) (p [.schiffsfuehrerPatentA] []) = .nein ∧
    -- Z 4.12: nur für Tätigkeiten, die das Berufsausbildungsgesetz nicht erfasst
    pruefe (a4 .munitionsfacharbeiter)
      (p [.taetigkeitVomBAG, .munitionsLehrgang, .facharbeiterAufstieg, .verwendungMunitionsfacharbeiter] []) = .offen ∧
    pruefe (a4 .munitionsfacharbeiter)
      (p [.munitionsLehrgang, .facharbeiterAufstieg, .verwendungImLehrberuf] []) = .nein ∧
    -- Z 3.18, 3.28 und 3.32: „an Stelle“ lässt nur den genannten Weg
    pruefe (a3Mit .a3 .spezialarbeiter) (p [g3] [(.mittlererDienst, 48)]) = .nein ∧
    -- Z 2.23, 3.32, 3.17, 4.11, 3.16: verschiedene Nachweise sind verschiedene Angaben
    pruefe (a3Mit .a3 .geraetekommandant) (p [g3, .fachschuleReproDruck, .geraetekommandantVerwendung] []) = .nein ∧
    pruefe (a3Mit .a3 .geraetekommandant) (p [g3, .fachschuleMechElektro, .geraetekommandantVerwendung] []) = .ja ∧
    pruefe (a3Mit .a3 .militaerLuftfahrt) (p [.militaerLuftfahrtAssistent] []) = .nein ∧
    pruefe (a4 .militaerLuftfahrt) (p [.militaerLuftfahrtWart] []) = .nein ∧
    pruefe (a3Mit .a3 .badebetrieb) (p [.sportlehrerLeibeserziehungSchulen] [(.mittlererDienst, 48)]) = .nein := by decide

end AustrianLawLean.BDG.Anlage1Verwaltung
