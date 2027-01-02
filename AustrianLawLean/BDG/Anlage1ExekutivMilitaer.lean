import AustrianLawLean.BDG.Anlage1Schema
import AustrianLawLean.BDG.Anlage1Verwaltung

/-!
# Bundesbeamte: Ernennungserfordernisse des Exekutiv-, Militär- und Wachdienstes (Anlage 1 Z 8 bis 17c und 55 bis 59)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979),
Gesetzesnummer `10008470`: Anl 1 Z 8 (`NOR40265585`), Z 9 (`NOR40250426`), Z 10 (`NOR40133761`), Z 11 (`NOR40133762`),
Z 12 (`NOR40274231`), Z 13 (`NOR40270947`), Z 14 (`NOR40250429`), Z 16 und 16a (`NOR40171945`), Z 17 bis 17c
(`NOR40230127`), Z 55 (`NOR40103622`), Z 56 (`NOR40185530`), Z 58 (`NOR40047498`), Z 59 (`NOR40185531`).

Personenkreis: Beamtinnen und Beamte des Bundes im Exekutiv-, militärischen und Wachdienst. Für andere sagt das Modell
nichts.

Zitate:
* **Z 8.15:** „Der erfolgreiche Abschluss“ „der Grundausbildung für die Verwendungsgruppe E 2a und“ „der Grundausbildung für die
  Verwendungsgruppe E 1.“
* **Z 10.1:** „Die Erfüllung der Ernennungserfordernisse für die Verwendungsgruppe E 2c und der erfolgreiche Abschluß der
  Grundausbildung für den Exekutivdienst.“
* **Z 12.19 Satz 2:** „Sind die Gründe für das Fehlen der Voraussetzungen nach lit. a bis d nicht vom Bediensteten zu
  vertreten, so steht dieses Fehlen einer Definitivstellung nicht entgegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Wortlautfragen**
* Z 8.18 lit a verweist auf „Z 1.12 oder 1.13“. Z 1.13 ist aufgehoben (BGBl. I Nr. 65/2015), gilt aber nach § 284 Abs 85
  letzter Satz für Absolventen des Aufstiegskurses weiter; mit Aufstiegskurs ist dieser Weg im Modell offen.
* Z 13.13 Abs 1 verbindet lit a bis d mit „und“, obwohl lit a auch die Matura genügen lässt und lit b die
  Unteroffiziersausbildung verlangt. Liegt lit b nicht vor und alles andere schon, ist das Ergebnis offen.
* Z 8.17 verlangt für die Funktionsgruppe 12 „neben der Erfüllung der Voraussetzungen nach Z 8.16“ das Führungskräftetraining
  oder eine vergleichbare Ausbildung; die Ausbildung nach Z 8.15 bleibt nach Z 8.1 ohnehin nötig.

## Annahmen und Lesarten

* Z 8.18: „können … ersetzt werden“ fügt für den Allgemeinen Verwaltungsdienst einen Weg mit den Erfordernissen der lit a bis c
  hinzu, die Wege der Z 8.15 und 8.16 bleiben. Gegenlesart: Für diesen Dienst gilt nur Z 8.18.
* Z 8.18 lit c wird als „Grundausbildung und zwei Jahre Praxis, oder acht Jahre Erfahrung“ gelesen; ob die acht Jahre ohne die
  Grundausbildung genügen, ist offen. Gegenlesart: Die acht Jahre ersetzen auch die Grundausbildung.
* Z 12.19: Für die sechs Monate nach lit a oder c zählen die Zeiten nach lit a, b und c zusammen. Reichen Monate aus a und c
  nicht, Übungstage nach lit b aber dazu vorliegen, ist offen, wie Tage in Monate umzurechnen sind. „Nicht vom Bediensteten zu
  vertreten“ ist eine Beurteilung.

## Nicht modelliert

* Z 12.13 (aufgehoben), Richtverwendungen (Z 8.2 bis 8.12, 9.2 bis 9.9, 12.2 bis 12.11, 13.2 bis 13.11, 14.2 bis 14.9,
  17c.2): Katalog.
* Z 55.2 Abs 3 (Verordnung über die Art der praktischen Verwendung): nicht gelesen.
* Z 59.4 Abs 2 (Musikoffiziere, die vor dem 1. Juli 1988 verwendet wurden): Übergang für einen abgeschlossenen Personenkreis.

**Mutation:** `tools/mutiere.py`: 194 gültige Mutanten. Es überleben Änderungen an Testwerten (`alle`, `daheim`) und drei
Abänderungen der Schwellen in `ausland`, die gleichwertig sind, weil die Summe aus Einsatz und sonstiger Verwendung
schon ab sechs Monaten genügt. Die Wortlaut-Tabelle hält die Werte fest; sie prüft den Text nicht selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage 1 Z 8 bis 17c, 55 bis 59 BDG (Exekutiv-, Militär- und Wachdienst) | `bdg_anlage_exekutive_beispiele`, `bdg_anlage_militaer_beispiele`, `bdg_anlage_definitiv_militaer_beispiele`, `bdg_anlage_wache_beispiele`, `bdg_anlage_exekutivmilitaer_wortlaut`, `bdg_anlage_ausland_grenzen`, `bdg_anlage_exekutiv_nacharbeit`

namespace AustrianLawLean.BDG.Anlage1ExekutivMilitaer

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BDG.Anlage1Schema
open AustrianLawLean.BDG.Anlage1Verwaltung (hochschule matura)

/-! ## Exekutivdienst (Z 8 bis 11) -/

/-- Z 8.16: Zulassung zur Grundausbildung E 1: Matura nach Z 2.11 (auch Z 2.12) und ein Jahr Praxis als E 2a. -/
def zulassungE1 : Erfordernis := zusaetzlich matura [[.zeit .praktischE2a 12]]

/-- Z 8.15 bis 8.18, mit der Zulassung nach Z 8.16. `allgemeinerVerwaltungsdienst`: der Ersatz nach Z 8.18. -/
def e1 : Sonder → Option Erfordernis
  | .allgemein => some (zusaetzlich (weg [.grundausbildung .e2a, .grundausbildung .e1]) zulassungE1)
  | .funktionsgruppe12 => some (zusaetzlich (zusaetzlich (weg [.grundausbildung .e2a, .grundausbildung .e1]) zulassungE1)
      (weg [.fuehrungskraefteTraining]))
  -- Z 8.18 „können … ersetzt werden“: der Weg nach Z 8.15 und 8.16 bleibt daneben. Lit c: ob die acht Jahre ohne
  -- Grundausbildung für den Exekutivdienst genügen, ist offen.
  | .allgemeinerVerwaltungsdienst => some (zusaetzlich (weg [.grundausbildung .e2a, .grundausbildung .e1]) zulassungE1 ++
      zusaetzlich (zusaetzlich (hochschule ++ [[.m .aufstiegskurs, .offen]]) (weg [.grundausbildung .a1]))
        [[.m (.grundausbildung .exekutiv), .zeit .aussendienst 24], [.m (.grundausbildung .exekutiv), .zeit .einsatzFuehrung 96],
         [.zeit .einsatzFuehrung 96, .offen]])
  | _ => none

/-- Z 9.11: Zulassung zur Grundausbildung E 2a: drei Jahre Praxis im Exekutivdienst nach Ernennung in E 2b, bei mit
    Sondervertrag für Grenze und Fremdenpolizei Aufgenommenen fünf Jahre Gesamtdienstzeit mit 45 Monaten Praxis. -/
def zulassungE2a : Sonder → Erfordernis
  | .sondervertragGrenzdienst => [[.zeit .praktischE2b 36], [.zeit .gesamtdienstzeit 60, .zeit .exekutivPraktisch 45]]
  | _ => [[.zeit .praktischE2b 36]]

/-- Z 9.10 und 9.11 zusammen: Grundausbildungen und Zulassung. -/
def e2aMit (s : Sonder) : Erfordernis := zusaetzlich (weg [.grundausbildung .exekutiv, .grundausbildung .e2a]) (zulassungE2a s)

/-- Z 11: Aufnahmeprüfung, auf Verlangen der Dienstbehörde auch die Verpflichtung zur Kasernierung. -/
def e2c (kasernierungVerlangt : Bool) : Erfordernis :=
  weg (.aufnahmepruefung :: if kasernierungVerlangt then [.kasernierungVerpflichtung] else [])

/-- Z 10.1: Erfordernisse der E 2c und Grundausbildung für den Exekutivdienst. -/
def e2b (kasernierungVerlangt : Bool) : Erfordernis := zusaetzlich (e2c kasernierungVerlangt) (weg [.grundausbildung .exekutiv])

/-- Z 11, wenn nicht angegeben ist, ob die Dienstbehörde die Selbstverpflichtung verlangt: mit ihr ja, ohne sie offen. -/
def e2cOhneAngabe : Erfordernis := e2c true ++ zusaetzlich (e2c false) [[.offen]]

/-- Z 10.1, ohne Angabe zum Verlangen der Dienstbehörde. -/
def e2bOhneAngabe : Erfordernis := zusaetzlich e2cOhneAngabe (weg [.grundausbildung .exekutiv])

/-- Z 10.2: Ein Jahr praktische Verwendung in E 2b oder drei Jahre als Vertragsbedienstete im Exekutivdienst. -/
def definitivE2b : Erfordernis := [[.zeit .praktischE2b 12], [.zeit .vbExekutiv 36]]

/-- Beispiele zum Exekutivdienst. -/
theorem bdg_anlage_exekutive_beispiele :
    let p (m : List Merkmal) (z : List (Zeitart × Nat)) : Person := ⟨m, z, .offen, []⟩
    let ge : List Merkmal := [.grundausbildung .e2a, .grundausbildung .e1, .matura]
    pruefe (e1 .allgemein) (p ge [(.praktischE2a, 12)]) = .ja ∧ pruefe (e1 .allgemein) (p ge [(.praktischE2a, 11)]) = .nein ∧
    pruefe (e1 .allgemein) (p [.grundausbildung .e1, .matura] [(.praktischE2a, 12)]) = .nein ∧
    pruefe (e1 .funktionsgruppe12) (p ge [(.praktischE2a, 12)]) = .nein ∧
    pruefe (e1 .funktionsgruppe12) (p (.fuehrungskraefteTraining :: ge) [(.praktischE2a, 12)]) = .ja ∧
    pruefe (e1 .allgemeinerVerwaltungsdienst)
      (p [.hochschulbildung, .grundausbildung .a1, .grundausbildung .exekutiv] [(.aussendienst, 24)]) = .ja ∧
    pruefe (e1 .allgemeinerVerwaltungsdienst)
      (p [.hochschulbildung, .grundausbildung .a1, .grundausbildung .exekutiv] [(.einsatzFuehrung, 96)]) = .ja ∧
    pruefe (e1 .allgemeinerVerwaltungsdienst)
      (p [.hochschulbildung, .grundausbildung .a1, .grundausbildung .exekutiv] [(.aussendienst, 23), (.einsatzFuehrung, 95)]) = .nein ∧
    pruefe (e1 .sport) (p ge []) = .offen ∧
    wert (p [.grundausbildung .exekutiv, .grundausbildung .e2a] [(.praktischE2b, 36)]) (e2aMit .allgemein) = .ja ∧
    wert (p [.grundausbildung .exekutiv, .grundausbildung .e2a] [(.praktischE2b, 35)]) (e2aMit .allgemein) = .nein ∧
    wert (p [.grundausbildung .exekutiv, .grundausbildung .e2a] [(.gesamtdienstzeit, 60), (.exekutivPraktisch, 45)])
      (e2aMit .sondervertragGrenzdienst) = .ja ∧
    wert (p [.grundausbildung .exekutiv, .grundausbildung .e2a] [(.gesamtdienstzeit, 60), (.exekutivPraktisch, 44)])
      (e2aMit .sondervertragGrenzdienst) = .nein ∧
    wert (p [.grundausbildung .exekutiv, .grundausbildung .e2a] [(.gesamtdienstzeit, 60), (.exekutivPraktisch, 45)])
      (e2aMit .allgemein) = .nein ∧
    wert (p [.aufnahmepruefung] []) (e2c false) = .ja ∧ wert (p [.aufnahmepruefung] []) (e2c true) = .nein ∧
    wert (p [.aufnahmepruefung, .grundausbildung .exekutiv] []) (e2b false) = .ja ∧
    wert (p [.aufnahmepruefung] []) (e2b false) = .nein ∧
    wert (p [] [(.praktischE2b, 12)]) definitivE2b = .ja ∧ wert (p [] [(.praktischE2b, 11)]) definitivE2b = .nein ∧
    wert (p [] [(.vbExekutiv, 36)]) definitivE2b = .ja ∧ wert (p [] [(.vbExekutiv, 35)]) definitivE2b = .nein := by decide

/-! ## Militärischer Dienst (Z 12 bis 17c und 58, 59) -/

/-- Z 12.12 bis 12.18 (M BO 1 und M ZO 1); `dienstjahre`: Dienstzeit der Z 12.13a (8), 12.17 (2) und 12.18 (2), in der Gruppe
    H 1 um drei Jahre länger und als Berufsoffizier H 2 (Z 58.1). -/
def militaer1 (art : Zeitart) (zusatz : Nat) : Sonder → Option Erfordernis
  | .allgemein => some (zusaetzlich hochschule (weg [.praesenzdienst]))
  | .hoehereMilitaerischeFuehrung => some [[.m .fhMilitaerischeFuehrung, .zeit art (96 + zusatz), .m .praesenzdienst]]
  | .arzt _ => some (zusaetzlich (zusaetzlich hochschule (weg [.praesenzdienst])) (weg [.aerzteberechtigung]))
  | .apotheker _ => some (zusaetzlich (zusaetzlich hochschule (weg [.praesenzdienst])) (weg [.apothekerpruefung]))
  | .seelsorger _ => some (zusaetzlich hochschule (weg [.seelsorgeErmaechtigung]))
  | .intendanzdienst => some [[.zeit art (24 + zusatz), .m .rechtOderWirtschaftsstudium, .m .praesenzdienst]]
  | .militaerfachlicherDienst => some (zusaetzlich (zusaetzlich hochschule (weg [.praesenzdienst])) [[.zeit art (24 + zusatz)]])
  | _ => none

/-- Z 12 (M BO 1). -/
def mbo1 : Sonder → Option Erfordernis := militaer1 .berufsmilitaerMBO2 0

/-- Z 58.1 (H 1). -/
def h1 : Sonder → Option Erfordernis := militaer1 .berufsoffizierH2 36

/-- Z 13.13 (M BO 2 und M ZO 2): lit a (Matura, Studienberechtigung oder Zusatzprüfung), b (Unteroffiziersausbildung), c
    (Bachelor oder vor 2003 begonnene Ausbildung, Abs 2) und d. Fehlt nur lit b, ist es offen. -/
def mbo2Grund : Erfordernis :=
  zusaetzlich (matura ++ weg [.studienberechtigungMilitaer] ++ weg [.zulassungOhneMatura])
    (zusaetzlich (weg [.truppenoffiziersAuswahl] ++ [[.offen]])
      (zusaetzlich (weg [.fhBachelorMilitaer] ++ weg [.truppenoffizierAltBegonnen]) (weg [.truppenoffizierslehrgang])))

/-- Z 13.14: Musikoffiziere: Musikstudium statt lit a, Grundausbildung statt lit b bis d. -/
def mbo2 : Sonder → Option Erfordernis
  | .allgemein => some mbo2Grund
  | .musikoffizier => some (weg [.musikstudium, .grundausbildung .musikoffizier])
  | _ => none

/-- Z 14.10 und 14.11 (M BUO): Präsenzdienst oder dreijähriger Dienst in einer Einheit mit hohem Bereitschaftsgrad, dazu
    die Grundausbildung und 18 Monate Dienstleistung; Sanitätsunteroffiziere zusätzlich GuKG und entsprechender Arbeitsplatz. -/
def mbuo : Sonder → Option Erfordernis
  | .allgemein => some (zusaetzlich (weg [.praesenzdienst] ++ weg [.kioEinheit])
      [[.m (.grundausbildung .mbuo), .zeit .ausbildungsdienstUeberschuss 18]])
  | .sanitaetsunteroffizier => some (zusaetzlich (zusaetzlich (weg [.praesenzdienst] ++ weg [.kioEinheit])
      [[.m (.grundausbildung .mbuo), .zeit .ausbildungsdienstUeberschuss 18]]) (weg [.gukgBerechtigung, .sanitaetsArbeitsplatz]))
  | _ => none

/-- Z 17.2 und 17.3 (M ZO 3): Matura und Milizoffiziersausbildung mit Leutnant; Musikoffiziere mit Musikstudium. -/
def mzo3 : Sonder → Option Erfordernis
  | .allgemein => some (zusaetzlich matura (weg [.milizoffizierAusbildung, .leutnant]))
  | .musikoffizier => some (weg [.musikstudium, .milizoffizierAusbildung, .leutnant])
  | _ => none

/-- Z 17a.2 (M ZUO). -/
def mzuo : Sonder → Option Erfordernis
  | .allgemein => some (zusaetzlich (weg [.praesenzdienst] ++ weg [.kioEinheit])
      (weg [.grundausbildung .mbuo] ++ weg [.grundausbildung .milizunteroffizier]))
  | _ => none

/-- Z 17c.1 (M ZCh): Präsenzdienst, oder drei Jahre in der Einheit, oder Leistungssport mit Behinderungen. -/
def mzch : Sonder → Option Erfordernis
  | .allgemein => some (weg [.praesenzdienst] ++ weg [.kioEinheit] ++ weg [.leistungssportBehindert])
  | _ => none

/-- Z 59.3 und 59.4: Musikoffizier in der Dienstklasse `n`. -/
def h2Musik (n : Nat) : Erfordernis :=
  zusaetzlich (weg [.musikstudium]) (if n = 6 ∨ n = 7 then weg [.milizStabsoffizier]
    else if n = 8 then weg [.stabsoffizierAusbildung] else [[]])

/-- Z 59.2 bis 59.4 (H 2): Stabsoffiziersausbildung für die Dienstklassen VI bis VIII; Musikoffiziere mit Musikstudium und
    in den Dienstklassen VI und VII mit der Ausbildung zum Stabsoffizier des Milizstandes. Die Dienstklasse ist anzugeben. -/
def h2 : Sonder → Option Erfordernis
  | .dienstklasse n => some (if 6 ≤ n ∧ n ≤ 8 then weg [.stabsoffizierAusbildung] else [[]])
  -- Ohne Dienstklasse ist offen, ob auch eine Stabsoffiziersausbildung nötig ist.
  | .musikoffizier => some [[.m .musikstudium, .m .milizStabsoffizier, .m .stabsoffizierAusbildung], [.m .musikstudium, .offen]]
  | .musikoffizierDienstklasse n => some (h2Musik n)
  | _ => none

/-- Beispiele zum militärischen Dienst. -/
theorem bdg_anlage_militaer_beispiele :
    let p (m : List Merkmal) (z : List (Zeitart × Nat)) : Person := ⟨m, z, .offen, []⟩
    let h : List Merkmal := [.hochschulbildung, .praesenzdienst]
    pruefe (mbo1 .allgemein) (p h []) = .ja ∧ pruefe (mbo1 .allgemein) (p [.hochschulbildung] []) = .nein ∧
    pruefe (mbo1 .hoehereMilitaerischeFuehrung) (p [.fhMilitaerischeFuehrung, .praesenzdienst] [(.berufsmilitaerMBO2, 96)]) = .ja ∧
    pruefe (mbo1 .hoehereMilitaerischeFuehrung) (p [.fhMilitaerischeFuehrung, .praesenzdienst] [(.berufsmilitaerMBO2, 95)]) = .nein ∧
    pruefe (h1 .hoehereMilitaerischeFuehrung) (p [.fhMilitaerischeFuehrung, .praesenzdienst] [(.berufsoffizierH2, 132)]) = .ja ∧
    pruefe (h1 .hoehereMilitaerischeFuehrung) (p [.fhMilitaerischeFuehrung, .praesenzdienst] [(.berufsoffizierH2, 131)]) = .nein ∧
    pruefe (mbo1 (.arzt false)) (p h []) = .nein ∧ pruefe (mbo1 (.arzt false)) (p (.aerzteberechtigung :: h) []) = .ja ∧
    pruefe (mbo1 (.apotheker false)) (p (.apothekerpruefung :: h) []) = .ja ∧
    pruefe (mbo1 (.seelsorger false)) (p [.hochschulbildung, .seelsorgeErmaechtigung] []) = .ja ∧
    pruefe (mbo1 .intendanzdienst) (p [.rechtOderWirtschaftsstudium, .praesenzdienst] [(.berufsmilitaerMBO2, 24)]) = .ja ∧
    pruefe (mbo1 .intendanzdienst) (p [.rechtOderWirtschaftsstudium, .praesenzdienst] [(.berufsmilitaerMBO2, 23)]) = .nein ∧
    pruefe (h1 .intendanzdienst) (p [.rechtOderWirtschaftsstudium, .praesenzdienst] [(.berufsoffizierH2, 60)]) = .ja ∧
    pruefe (h1 .militaerfachlicherDienst) (p h [(.berufsoffizierH2, 59)]) = .nein ∧
    pruefe (mbo1 .militaerfachlicherDienst) (p h [(.berufsmilitaerMBO2, 24)]) = .ja ∧ pruefe (mbo1 .sport) (p h []) = .offen ∧
    pruefe (mbo2 .allgemein)
      (p [.matura, .truppenoffiziersAuswahl, .fhBachelorMilitaer, .truppenoffizierslehrgang] []) = .ja ∧
    pruefe (mbo2 .allgemein)
      (p [.zulassungOhneMatura, .truppenoffiziersAuswahl, .truppenoffizierAltBegonnen, .truppenoffizierslehrgang] []) = .ja ∧
    pruefe (mbo2 .allgemein) (p [.matura, .fhBachelorMilitaer, .truppenoffizierslehrgang] []) = .offen ∧
    pruefe (mbo2 .allgemein) (p [.matura, .truppenoffiziersAuswahl, .truppenoffizierslehrgang] []) = .nein ∧
    pruefe (mbo2 .musikoffizier) (p [.musikstudium, .grundausbildung .musikoffizier] []) = .ja ∧
    pruefe (mbuo .allgemein) (p [.praesenzdienst, .grundausbildung .mbuo] [(.ausbildungsdienstUeberschuss, 18)]) = .ja ∧
    pruefe (mbuo .allgemein) (p [.praesenzdienst, .grundausbildung .mbuo] [(.ausbildungsdienstUeberschuss, 17)]) = .nein ∧
    pruefe (mbuo .allgemein) (p [.kioEinheit, .grundausbildung .mbuo] [(.ausbildungsdienstUeberschuss, 18)]) = .ja ∧
    pruefe (mbuo .sanitaetsunteroffizier) (p [.praesenzdienst, .grundausbildung .mbuo] [(.ausbildungsdienstUeberschuss, 18)]) = .nein ∧
    pruefe (mbuo .sanitaetsunteroffizier)
      (p [.praesenzdienst, .grundausbildung .mbuo, .gukgBerechtigung, .sanitaetsArbeitsplatz] [(.ausbildungsdienstUeberschuss, 18)]) = .ja ∧
    pruefe (mzo3 .allgemein) (p [.matura, .milizoffizierAusbildung, .leutnant] []) = .ja ∧
    pruefe (mzo3 .allgemein) (p [.matura, .milizoffizierAusbildung] []) = .nein ∧
    pruefe (mzo3 .musikoffizier) (p [.musikstudium, .milizoffizierAusbildung, .leutnant] []) = .ja ∧
    pruefe (mzuo .allgemein) (p [.praesenzdienst, .grundausbildung .milizunteroffizier] []) = .ja ∧
    pruefe (mzuo .allgemein) (p [.kioEinheit] []) = .nein ∧ pruefe (mzch .allgemein) (p [.leistungssportBehindert] []) = .ja ∧
    pruefe (mzch .allgemein) (p [] []) = .nein ∧ pruefe (h2 (.dienstklasse 5)) (p [] []) = .ja ∧
    pruefe (h2 (.dienstklasse 6)) (p [] []) = .nein ∧ pruefe (h2 (.dienstklasse 8)) (p [] []) = .nein ∧
    pruefe (h2 (.dienstklasse 9)) (p [] []) = .ja ∧ pruefe (h2 (.dienstklasse 7)) (p [.stabsoffizierAusbildung] []) = .ja ∧
    wert (p [.musikstudium, .milizStabsoffizier] []) (h2Musik 6) = .ja ∧ wert (p [.musikstudium] []) (h2Musik 7) = .nein ∧
    wert (p [.musikstudium] []) (h2Musik 5) = .ja ∧ wert (p [.musikstudium] []) (h2Musik 8) = .nein ∧
    wert (p [.musikstudium, .stabsoffizierAusbildung] []) (h2Musik 8) = .ja ∧ pruefe (h2 .musikoffizier) (p [] []) = .nein ∧ pruefe (h2 .musikoffizier) (p [.musikstudium] []) = .offen := by decide

/-! ## Definitivstellung im militärischen Dienst (Z 12.19 bis 12.21) -/

/-- Auslandsverwendungen und Bereitschaft nach Z 12.19. -/
structure Ausland where
  /-- lit a: Monate in Auslandseinsätzen. -/
  einsatzMonate : Nat
  /-- Für die Dauer wurde ein Einsatzzuschlag bezogen oder der Einsatz fand unter vergleichbaren Umständen statt. -/
  zuschlag : Bool
  /-- lit b: Tage in Übungen und Ausbildungsmaßnahmen. -/
  uebungstage : Nat
  /-- lit c: Monate sonstiger militärischer Auslandsverwendungen. -/
  sonstigeMonate : Nat
  /-- lit d: Monate in der Auslandseinsatzbereitschaft. -/
  bereitschaftMonate : Nat
  /-- Sind die Gründe für das Fehlen vom Bediensteten nicht zu vertreten? -/
  unverschuldet : Wertung

/-- Z 12.19 (auch Z 13.15 und 14.12): Ist das Auslandserfordernis erfüllt oder steht sein Fehlen nicht entgegen? -/
def ausland (a : Ausland) : Wertung :=
  let schwelle := if a.zuschlag then 3 else 6
  if schwelle ≤ a.einsatzMonate ∨ 60 ≤ a.uebungstage ∨ 6 ≤ a.sonstigeMonate ∨ 36 ≤ a.bereitschaftMonate
      ∨ 6 ≤ a.einsatzMonate + a.sonstigeMonate then .ja
  else if a.unverschuldet = .ja then .ja
  else if a.uebungstage > 0 ∧ a.einsatzMonate + a.sonstigeMonate > 0 then .offen
  else a.unverschuldet

/-- Z 12.20 und 12.21 und Z 58.2: Militärseelsorger brauchen zwei Jahre in diesem Dienst, sonst die Grundausbildung `g`
    (nicht bei der Höheren Militärischen Führung). -/
def definitivMilitaer (g : GA) : Sonder → Erfordernis
  | .seelsorger _ => [[.zeit .militaerseelsorge 24]]
  | .hoehereMilitaerischeFuehrung => [[]]
  | _ => weg [.grundausbildung g]

/-- Z 12.19 mit 12.20 und 12.21 (M BO 1, M BO 2 und M BUO). Für H 1 nennt Z 58.2 nur Z 12.20 und 12.21, nicht Z 12.19:
    dort gilt `definitivMilitaer` allein. -/
def definitivMBO (g : GA) (s : Sonder) (a : Ausland) (p : Person) : Wertung :=
  Wertung.und (ausland a) (wert p (definitivMilitaer g s))

private def daheim : Ausland := ⟨0, false, 0, 0, 0, .nein⟩

/-- Beispiele zur Definitivstellung. -/
theorem bdg_anlage_definitiv_militaer_beispiele :
    ausland { daheim with einsatzMonate := 6 } = .ja ∧ ausland { daheim with einsatzMonate := 5 } = .nein ∧
    ausland { daheim with einsatzMonate := 3, zuschlag := true } = .ja ∧
    ausland { daheim with einsatzMonate := 2, zuschlag := true } = .nein ∧ ausland { daheim with uebungstage := 60 } = .ja ∧
    ausland { daheim with uebungstage := 59 } = .nein ∧ ausland { daheim with sonstigeMonate := 6 } = .ja ∧
    ausland { daheim with bereitschaftMonate := 36 } = .ja ∧ ausland { daheim with bereitschaftMonate := 35 } = .nein ∧
    ausland { daheim with einsatzMonate := 4, sonstigeMonate := 2 } = .ja ∧
    ausland { daheim with einsatzMonate := 4, uebungstage := 30 } = .offen ∧
    ausland { daheim with unverschuldet := .ja } = .ja ∧ ausland { daheim with unverschuldet := .offen } = .offen ∧
    definitivMBO .mbo1 .allgemein { daheim with einsatzMonate := 6 } ⟨[.grundausbildung .mbo1], [], .ja, []⟩ = .ja ∧
    definitivMBO .mbo1 .allgemein { daheim with einsatzMonate := 6 } ⟨[], [], .ja, []⟩ = .nein ∧
    definitivMBO .mbo1 .hoehereMilitaerischeFuehrung { daheim with einsatzMonate := 6 } ⟨[], [], .ja, []⟩ = .ja ∧
    definitivMBO .mbo1 (.seelsorger false) { daheim with einsatzMonate := 6 } ⟨[], [(.militaerseelsorge, 23)], .ja, []⟩ = .nein ∧
    definitivMBO .mbo1 (.seelsorger false) { daheim with einsatzMonate := 6 } ⟨[], [(.militaerseelsorge, 24)], .ja, []⟩ = .ja ∧
    definitivMBO .mbo1 .allgemein daheim ⟨[.grundausbildung .mbo1], [], .ja, []⟩ = .nein := by decide

/-! ## Wachdienst (Z 55 und 56) -/

/-- Z 55.2: Zulassung zur Grundausbildung W 1: Matura, höchstens 42 Jahre bei Beginn und ein Jahr praktische Verwendung als
    W 2. Die Matura entfällt, wenn diese Verwendung (Abs 1 lit c) vier Jahre (Kriminalbeamte) oder drei Jahre (übrige)
    beträgt. -/
def zulassungW1 (kriminalbeamter : Bool) (alterBeiBeginn : Nat) (p : Person) : Wertung :=
  if 42 < alterBeiBeginn then .nein
  else wert p (zusaetzlich matura [[.zeit .praktischW2 12]] ++ [[.zeit .praktischW2 (if kriminalbeamter then 48 else 36)]])

/-- Z 55.1: W 1 verlangt beide Grundausbildungen. -/
def w1 : Sonder → Option Erfordernis
  | .allgemein => some (weg [.grundausbildung .w2, .grundausbildung .w1])
  | _ => none

/-- Z 56.2: Für eine über der Grundstufe liegende Dienststufe die Grundausbildung für dienstführende Wachebeamte oder für
    Kriminalbeamte; für die Grundstufe nennt die Anlage nichts. -/
def w2 : Sonder → Option Erfordernis
  | .dienststufeUeberGrundstufe => some (weg [.grundausbildung .dienstfuehrende] ++ weg [.grundausbildung .kriminalbeamte])
  | .allgemein => some [[]]
  | _ => none

/-- Z 56.3: drei Jahre praktische Verwendung im Exekutivdienst nach der Grundausbildung. -/
def zulassungDienstfuehrend : Erfordernis := [[.zeit .exekutivPraktisch 36]]

/-- Beispiele zum Wachdienst. -/
theorem bdg_anlage_wache_beispiele :
    let p (m : List Merkmal) (z : List (Zeitart × Nat)) : Person := ⟨m, z, .offen, []⟩
    zulassungW1 false 42 (p [.matura] [(.praktischW2, 12)]) = .ja ∧ zulassungW1 false 43 (p [.matura] [(.praktischW2, 12)]) = .nein ∧
    zulassungW1 false 30 (p [] [(.praktischW2, 36)]) = .ja ∧
    zulassungW1 false 30 (p [] [(.praktischW2, 35)]) = .nein ∧
    zulassungW1 true 30 (p [] [(.praktischW2, 47)]) = .nein ∧
    zulassungW1 true 30 (p [] [(.praktischW2, 48)]) = .ja ∧
    zulassungW1 true 30 (p [.matura] [(.praktischW2, 11)]) = .nein ∧
    pruefe (w1 .allgemein) (p [.grundausbildung .w2, .grundausbildung .w1] []) = .ja ∧
    pruefe (w1 .allgemein) (p [.grundausbildung .w1] []) = .nein ∧ pruefe (w1 .sport) (p [] []) = .offen ∧
    pruefe (w2 .allgemein) (p [] []) = .ja ∧ pruefe (w2 .dienststufeUeberGrundstufe) (p [] []) = .nein ∧
    pruefe (w2 .dienststufeUeberGrundstufe) (p [.grundausbildung .kriminalbeamte] []) = .ja ∧ pruefe (w2 .sport) (p [] []) = .offen ∧
    wert (p [] [(.exekutivPraktisch, 36)]) zulassungDienstfuehrend = .ja ∧
    wert (p [] [(.exekutivPraktisch, 35)]) zulassungDienstfuehrend = .nein := by decide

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
theorem bdg_anlage_exekutivmilitaer_wortlaut :
    alle.filterMap (fun s => (e1 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m (.grundausbildung .e2a), .m (.grundausbildung .e1), .m .matura, .zeit .praktischE2a 12],
        [.m (.grundausbildung .e2a), .m (.grundausbildung .e1), .m .lehrabschluss, .m .fachakademie, .m
        .studienberechtigung, .zeit .praktischE2a 12]]), (.funktionsgruppe12, [[.m (.grundausbildung .e2a), .m
        (.grundausbildung .e1), .m .matura, .zeit .praktischE2a 12, .m .fuehrungskraefteTraining], [.m
        (.grundausbildung .e2a), .m (.grundausbildung .e1), .m .lehrabschluss, .m .fachakademie, .m
        .studienberechtigung, .zeit .praktischE2a 12, .m .fuehrungskraefteTraining]]), (.allgemeinerVerwaltungsdienst,
        [[.m (.grundausbildung .e2a), .m (.grundausbildung .e1), .m .matura, .zeit .praktischE2a 12], [.m
        (.grundausbildung .e2a), .m (.grundausbildung .e1), .m .lehrabschluss, .m .fachakademie, .m
        .studienberechtigung, .zeit .praktischE2a 12], [.m .hochschulbildung, .m (.grundausbildung .a1), .m
        (.grundausbildung .exekutiv), .zeit .aussendienst 24], [.m .hochschulbildung, .m (.grundausbildung .a1), .m
        (.grundausbildung .exekutiv), .zeit .einsatzFuehrung 96], [.m .hochschulbildung, .m (.grundausbildung .a1),
        .zeit .einsatzFuehrung 96, .offen], [.m .bachelor, .m (.grundausbildung .a1), .m (.grundausbildung .exekutiv),
        .zeit .aussendienst 24], [.m .bachelor, .m (.grundausbildung .a1), .m (.grundausbildung .exekutiv), .zeit
        .einsatzFuehrung 96], [.m .bachelor, .m (.grundausbildung .a1), .zeit .einsatzFuehrung 96, .offen], [.m
        .aufstiegskurs, .offen, .m (.grundausbildung .a1), .m (.grundausbildung .exekutiv), .zeit .aussendienst 24],
        [.m .aufstiegskurs, .offen, .m (.grundausbildung .a1), .m (.grundausbildung .exekutiv), .zeit .einsatzFuehrung
        96], [.m .aufstiegskurs, .offen, .m (.grundausbildung .a1), .zeit .einsatzFuehrung 96, .offen]])] ∧
    alle.filterMap (fun s => (militaer1 .berufsmilitaerMBO2 0 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .hochschulbildung, .m .praesenzdienst], [.m .bachelor, .m .praesenzdienst]]), (.apotheker
        false, [[.m .hochschulbildung, .m .praesenzdienst, .m .apothekerpruefung], [.m .bachelor, .m .praesenzdienst,
        .m .apothekerpruefung]]), (.apotheker true, [[.m .hochschulbildung, .m .praesenzdienst, .m
        .apothekerpruefung], [.m .bachelor, .m .praesenzdienst, .m .apothekerpruefung]]), (.arzt false, [[.m
        .hochschulbildung, .m .praesenzdienst, .m .aerzteberechtigung], [.m .bachelor, .m .praesenzdienst, .m
        .aerzteberechtigung]]), (.arzt true, [[.m .hochschulbildung, .m .praesenzdienst, .m .aerzteberechtigung], [.m
        .bachelor, .m .praesenzdienst, .m .aerzteberechtigung]]), (.seelsorger false, [[.m .hochschulbildung, .m
        .seelsorgeErmaechtigung], [.m .bachelor, .m .seelsorgeErmaechtigung]]), (.seelsorger true, [[.m
        .hochschulbildung, .m .seelsorgeErmaechtigung], [.m .bachelor, .m .seelsorgeErmaechtigung]]),
        (.hoehereMilitaerischeFuehrung, [[.m .fhMilitaerischeFuehrung, .zeit .berufsmilitaerMBO2 96, .m
        .praesenzdienst]]), (.intendanzdienst, [[.zeit .berufsmilitaerMBO2 24, .m .rechtOderWirtschaftsstudium, .m
        .praesenzdienst]]), (.militaerfachlicherDienst, [[.m .hochschulbildung, .m .praesenzdienst, .zeit
        .berufsmilitaerMBO2 24], [.m .bachelor, .m .praesenzdienst, .zeit .berufsmilitaerMBO2 24]])] ∧
    alle.filterMap (fun s => (mbo1 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .hochschulbildung, .m .praesenzdienst], [.m .bachelor, .m .praesenzdienst]]), (.apotheker
        false, [[.m .hochschulbildung, .m .praesenzdienst, .m .apothekerpruefung], [.m .bachelor, .m .praesenzdienst,
        .m .apothekerpruefung]]), (.apotheker true, [[.m .hochschulbildung, .m .praesenzdienst, .m
        .apothekerpruefung], [.m .bachelor, .m .praesenzdienst, .m .apothekerpruefung]]), (.arzt false, [[.m
        .hochschulbildung, .m .praesenzdienst, .m .aerzteberechtigung], [.m .bachelor, .m .praesenzdienst, .m
        .aerzteberechtigung]]), (.arzt true, [[.m .hochschulbildung, .m .praesenzdienst, .m .aerzteberechtigung], [.m
        .bachelor, .m .praesenzdienst, .m .aerzteberechtigung]]), (.seelsorger false, [[.m .hochschulbildung, .m
        .seelsorgeErmaechtigung], [.m .bachelor, .m .seelsorgeErmaechtigung]]), (.seelsorger true, [[.m
        .hochschulbildung, .m .seelsorgeErmaechtigung], [.m .bachelor, .m .seelsorgeErmaechtigung]]),
        (.hoehereMilitaerischeFuehrung, [[.m .fhMilitaerischeFuehrung, .zeit .berufsmilitaerMBO2 96, .m
        .praesenzdienst]]), (.intendanzdienst, [[.zeit .berufsmilitaerMBO2 24, .m .rechtOderWirtschaftsstudium, .m
        .praesenzdienst]]), (.militaerfachlicherDienst, [[.m .hochschulbildung, .m .praesenzdienst, .zeit
        .berufsmilitaerMBO2 24], [.m .bachelor, .m .praesenzdienst, .zeit .berufsmilitaerMBO2 24]])] ∧
    alle.filterMap (fun s => (h1 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .hochschulbildung, .m .praesenzdienst], [.m .bachelor, .m .praesenzdienst]]), (.apotheker
        false, [[.m .hochschulbildung, .m .praesenzdienst, .m .apothekerpruefung], [.m .bachelor, .m .praesenzdienst,
        .m .apothekerpruefung]]), (.apotheker true, [[.m .hochschulbildung, .m .praesenzdienst, .m
        .apothekerpruefung], [.m .bachelor, .m .praesenzdienst, .m .apothekerpruefung]]), (.arzt false, [[.m
        .hochschulbildung, .m .praesenzdienst, .m .aerzteberechtigung], [.m .bachelor, .m .praesenzdienst, .m
        .aerzteberechtigung]]), (.arzt true, [[.m .hochschulbildung, .m .praesenzdienst, .m .aerzteberechtigung], [.m
        .bachelor, .m .praesenzdienst, .m .aerzteberechtigung]]), (.seelsorger false, [[.m .hochschulbildung, .m
        .seelsorgeErmaechtigung], [.m .bachelor, .m .seelsorgeErmaechtigung]]), (.seelsorger true, [[.m
        .hochschulbildung, .m .seelsorgeErmaechtigung], [.m .bachelor, .m .seelsorgeErmaechtigung]]),
        (.hoehereMilitaerischeFuehrung, [[.m .fhMilitaerischeFuehrung, .zeit .berufsoffizierH2 132, .m
        .praesenzdienst]]), (.intendanzdienst, [[.zeit .berufsoffizierH2 60, .m .rechtOderWirtschaftsstudium, .m
        .praesenzdienst]]), (.militaerfachlicherDienst, [[.m .hochschulbildung, .m .praesenzdienst, .zeit
        .berufsoffizierH2 60], [.m .bachelor, .m .praesenzdienst, .zeit .berufsoffizierH2 60]])] ∧
    alle.filterMap (fun s => (mbo2 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .matura, .m .truppenoffiziersAuswahl, .m .fhBachelorMilitaer, .m
        .truppenoffizierslehrgang], [.m .matura, .m .truppenoffiziersAuswahl, .m .truppenoffizierAltBegonnen, .m
        .truppenoffizierslehrgang], [.m .matura, .offen, .m .fhBachelorMilitaer, .m .truppenoffizierslehrgang], [.m
        .matura, .offen, .m .truppenoffizierAltBegonnen, .m .truppenoffizierslehrgang], [.m .lehrabschluss, .m
        .fachakademie, .m .studienberechtigung, .m .truppenoffiziersAuswahl, .m .fhBachelorMilitaer, .m
        .truppenoffizierslehrgang], [.m .lehrabschluss, .m .fachakademie, .m .studienberechtigung, .m
        .truppenoffiziersAuswahl, .m .truppenoffizierAltBegonnen, .m .truppenoffizierslehrgang], [.m .lehrabschluss,
        .m .fachakademie, .m .studienberechtigung, .offen, .m .fhBachelorMilitaer, .m .truppenoffizierslehrgang], [.m
        .lehrabschluss, .m .fachakademie, .m .studienberechtigung, .offen, .m .truppenoffizierAltBegonnen, .m
        .truppenoffizierslehrgang], [.m .studienberechtigungMilitaer, .m .truppenoffiziersAuswahl, .m
        .fhBachelorMilitaer, .m .truppenoffizierslehrgang], [.m .studienberechtigungMilitaer, .m
        .truppenoffiziersAuswahl, .m .truppenoffizierAltBegonnen, .m .truppenoffizierslehrgang], [.m
        .studienberechtigungMilitaer, .offen, .m .fhBachelorMilitaer, .m .truppenoffizierslehrgang], [.m
        .studienberechtigungMilitaer, .offen, .m .truppenoffizierAltBegonnen, .m .truppenoffizierslehrgang], [.m
        .zulassungOhneMatura, .m .truppenoffiziersAuswahl, .m .fhBachelorMilitaer, .m .truppenoffizierslehrgang], [.m
        .zulassungOhneMatura, .m .truppenoffiziersAuswahl, .m .truppenoffizierAltBegonnen, .m
        .truppenoffizierslehrgang], [.m .zulassungOhneMatura, .offen, .m .fhBachelorMilitaer, .m
        .truppenoffizierslehrgang], [.m .zulassungOhneMatura, .offen, .m .truppenoffizierAltBegonnen, .m
        .truppenoffizierslehrgang]]), (.musikoffizier, [[.m .musikstudium, .m (.grundausbildung .musikoffizier)]])] ∧
    alle.filterMap (fun s => (mbuo s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .praesenzdienst, .m (.grundausbildung .mbuo), .zeit .ausbildungsdienstUeberschuss 18], [.m
        .kioEinheit, .m (.grundausbildung .mbuo), .zeit .ausbildungsdienstUeberschuss 18]]), (.sanitaetsunteroffizier,
        [[.m .praesenzdienst, .m (.grundausbildung .mbuo), .zeit .ausbildungsdienstUeberschuss 18, .m
        .gukgBerechtigung, .m .sanitaetsArbeitsplatz], [.m .kioEinheit, .m (.grundausbildung .mbuo), .zeit
        .ausbildungsdienstUeberschuss 18, .m .gukgBerechtigung, .m .sanitaetsArbeitsplatz]])] ∧
    alle.filterMap (fun s => (mzo3 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .matura, .m .milizoffizierAusbildung, .m .leutnant], [.m .lehrabschluss, .m .fachakademie, .m
        .studienberechtigung, .m .milizoffizierAusbildung, .m .leutnant]]), (.musikoffizier, [[.m .musikstudium, .m
        .milizoffizierAusbildung, .m .leutnant]])] ∧
    alle.filterMap (fun s => (mzuo s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .praesenzdienst, .m (.grundausbildung .mbuo)], [.m .praesenzdienst, .m (.grundausbildung
        .milizunteroffizier)], [.m .kioEinheit, .m (.grundausbildung .mbuo)], [.m .kioEinheit, .m (.grundausbildung
        .milizunteroffizier)]])] ∧
    alle.filterMap (fun s => (mzch s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .praesenzdienst], [.m .kioEinheit], [.m .leistungssportBehindert]])] ∧
    alle.filterMap (fun s => (h2 s).map (fun e => (s, e))) =
      [(.dienstklasse 0, [[]]), (.dienstklasse 1, [[]]), (.dienstklasse 2, [[]]), (.dienstklasse 3, [[]]),
        (.dienstklasse 4, [[]]), (.dienstklasse 5, [[]]), (.dienstklasse 6, [[.m .stabsoffizierAusbildung]]),
        (.dienstklasse 7, [[.m .stabsoffizierAusbildung]]), (.dienstklasse 8, [[.m .stabsoffizierAusbildung]]),
        (.musikoffizier, [[.m .musikstudium, .m .milizStabsoffizier, .m .stabsoffizierAusbildung], [.m .musikstudium,
        .offen]]), (.musikoffizierDienstklasse 5, [[.m .musikstudium]]), (.musikoffizierDienstklasse 6, [[.m
        .musikstudium, .m .milizStabsoffizier]]), (.musikoffizierDienstklasse 8, [[.m .musikstudium, .m
        .stabsoffizierAusbildung]])] ∧
    alle.filterMap (fun s => (w1 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m (.grundausbildung .w2), .m (.grundausbildung .w1)]])] ∧
    alle.filterMap (fun s => (w2 s).map (fun e => (s, e))) =
      [(.allgemein, [[]]), (.dienststufeUeberGrundstufe, [[.m (.grundausbildung .dienstfuehrende)], [.m
        (.grundausbildung .kriminalbeamte)]])] ∧
    (alle.map (fun s => (s, zulassungE2a s))).filter (fun x => x.2 != zulassungE2a .allgemein) =
      [(.sondervertragGrenzdienst, [[.zeit .praktischE2b 36], [.zeit .gesamtdienstzeit 60, .zeit .exekutivPraktisch
        45]])] ∧
    zulassungE2a .allgemein = [[.zeit .praktischE2b 36]] ∧
    (alle.map (fun s => (s, e2aMit s))).filter (fun x => x.2 != e2aMit .allgemein) =
      [(.sondervertragGrenzdienst, [[.m (.grundausbildung .exekutiv), .m (.grundausbildung .e2a), .zeit .praktischE2b
        36], [.m (.grundausbildung .exekutiv), .m (.grundausbildung .e2a), .zeit .gesamtdienstzeit 60, .zeit
        .exekutivPraktisch 45]])] ∧
    e2aMit .allgemein = [[.m (.grundausbildung .exekutiv), .m (.grundausbildung .e2a), .zeit .praktischE2b 36]] ∧
    (alle.map (fun s => (s, definitivMilitaer .mbo1 s))).filter (fun x => x.2 != definitivMilitaer .mbo1 .allgemein) =
      [(.seelsorger false, [[.zeit .militaerseelsorge 24]]), (.seelsorger true, [[.zeit .militaerseelsorge 24]]),
        (.hoehereMilitaerischeFuehrung, [[]])] ∧
    definitivMilitaer .mbo1 .allgemein = [[.m (.grundausbildung .mbo1)]] ∧
    (alle.map (fun s => (s, definitivMilitaer .h1 s))).filter (fun x => x.2 != definitivMilitaer .h1 .allgemein) =
      [(.seelsorger false, [[.zeit .militaerseelsorge 24]]), (.seelsorger true, [[.zeit .militaerseelsorge 24]]),
        (.hoehereMilitaerischeFuehrung, [[]])] ∧
    definitivMilitaer .h1 .allgemein = [[.m (.grundausbildung .h1)]] ∧
    zulassungE1 = [[.m .matura, .zeit .praktischE2a 12], [.m .lehrabschluss, .m .fachakademie, .m .studienberechtigung,
        .zeit .praktischE2a 12]] ∧
    e2c true = [[.m .aufnahmepruefung, .m .kasernierungVerpflichtung]] ∧
    e2c false = [[.m .aufnahmepruefung]] ∧
    e2b true = [[.m .aufnahmepruefung, .m .kasernierungVerpflichtung, .m (.grundausbildung .exekutiv)]] ∧
    e2b false = [[.m .aufnahmepruefung, .m (.grundausbildung .exekutiv)]] ∧
    definitivE2b = [[.zeit .praktischE2b 12], [.zeit .vbExekutiv 36]] ∧
    mbo2Grund =
      [[.m .matura, .m .truppenoffiziersAuswahl, .m .fhBachelorMilitaer, .m .truppenoffizierslehrgang], [.m .matura,
        .m .truppenoffiziersAuswahl, .m .truppenoffizierAltBegonnen, .m .truppenoffizierslehrgang], [.m .matura,
        .offen, .m .fhBachelorMilitaer, .m .truppenoffizierslehrgang], [.m .matura, .offen, .m
        .truppenoffizierAltBegonnen, .m .truppenoffizierslehrgang], [.m .lehrabschluss, .m .fachakademie, .m
        .studienberechtigung, .m .truppenoffiziersAuswahl, .m .fhBachelorMilitaer, .m .truppenoffizierslehrgang], [.m
        .lehrabschluss, .m .fachakademie, .m .studienberechtigung, .m .truppenoffiziersAuswahl, .m
        .truppenoffizierAltBegonnen, .m .truppenoffizierslehrgang], [.m .lehrabschluss, .m .fachakademie, .m
        .studienberechtigung, .offen, .m .fhBachelorMilitaer, .m .truppenoffizierslehrgang], [.m .lehrabschluss, .m
        .fachakademie, .m .studienberechtigung, .offen, .m .truppenoffizierAltBegonnen, .m .truppenoffizierslehrgang],
        [.m .studienberechtigungMilitaer, .m .truppenoffiziersAuswahl, .m .fhBachelorMilitaer, .m
        .truppenoffizierslehrgang], [.m .studienberechtigungMilitaer, .m .truppenoffiziersAuswahl, .m
        .truppenoffizierAltBegonnen, .m .truppenoffizierslehrgang], [.m .studienberechtigungMilitaer, .offen, .m
        .fhBachelorMilitaer, .m .truppenoffizierslehrgang], [.m .studienberechtigungMilitaer, .offen, .m
        .truppenoffizierAltBegonnen, .m .truppenoffizierslehrgang], [.m .zulassungOhneMatura, .m
        .truppenoffiziersAuswahl, .m .fhBachelorMilitaer, .m .truppenoffizierslehrgang], [.m .zulassungOhneMatura, .m
        .truppenoffiziersAuswahl, .m .truppenoffizierAltBegonnen, .m .truppenoffizierslehrgang], [.m
        .zulassungOhneMatura, .offen, .m .fhBachelorMilitaer, .m .truppenoffizierslehrgang], [.m .zulassungOhneMatura,
        .offen, .m .truppenoffizierAltBegonnen, .m .truppenoffizierslehrgang]] ∧
    h2Musik 60 = [[.m .musikstudium]] ∧
    zulassungDienstfuehrend = [[.zeit .exekutivPraktisch 36]] := by
  repeat' apply And.intro
  all_goals rfl

/-- Grenzfälle zu Z 12.19 und 59.3. -/
theorem bdg_anlage_ausland_grenzen :
    ausland ⟨0, false, 0, 5, 0, .nein⟩ = .nein ∧ ausland ⟨0, false, 30, 2, 0, .nein⟩ = .offen ∧ ausland ⟨1, false, 1, 0, 0, .nein⟩ = .offen ∧
    ausland ⟨5, false, 0, 0, 0, .nein⟩ = .nein ∧ ausland ⟨2, true, 0, 0, 0, .nein⟩ = .nein ∧
    ausland ⟨3, true, 0, 0, 0, .nein⟩ = .ja ∧ ausland ⟨0, false, 59, 0, 35, .nein⟩ = .nein ∧
    h2Musik 6 = h2Musik 7 ∧ h2Musik 6 ≠ h2Musik 5 ∧ h2Musik 7 ≠ h2Musik 8 := by decide

/-- Nacharbeit nach dem Review: je Fund ein Fall aus dem Gesetzestext mit Gegenfall. -/
theorem bdg_anlage_exekutiv_nacharbeit :
    let p (m : List Merkmal) (z : List (Zeitart × Nat)) : Person := ⟨m, z, .ja, []⟩
    -- Z 55.2 Abs 2: ohne die Schulbildung reichen 48 Monate praktische Verwendung (Kriminalbeamte) bzw. 36 (übrige)
    zulassungW1 true 30 (p [] [(.praktischW2, 48)]) = .ja ∧
    zulassungW1 true 30 (p [] [(.praktischW2, 47)]) = .nein ∧
    zulassungW1 false 30 (p [] [(.praktischW2, 36)]) = .ja ∧
    zulassungW1 false 30 (p [.matura] [(.praktischW2, 12)]) = .ja ∧
    -- Z 12.20: „eine zweijährige Verwendung in diesem Dienst“, nicht irgendeine Bundesdienstzeit
    wert (p [] [(.militaerseelsorge, 24)]) (definitivMilitaer .h1 (.seelsorger false)) = .ja ∧
    wert (p [] [(.bundesdienst, 24)]) (definitivMilitaer .h1 (.seelsorger false)) = .nein ∧
    -- Z 59.4 Abs 1: Dienstklasse VI verlangt die Ausbildung zum Stabsoffizier des Milizstandes
    pruefe (h2 (.musikoffizierDienstklasse 6)) (p [.musikstudium] []) = .nein ∧
    pruefe (h2 (.musikoffizierDienstklasse 5)) (p [.musikstudium] []) = .ja ∧
    pruefe (h2 .musikoffizier) (p [.musikstudium] []) = .offen ∧
    -- Z 8.18 lit c: ob die acht Jahre ohne die Grundausbildung für den Exekutivdienst genügen, ist offen
    pruefe (e1 .allgemeinerVerwaltungsdienst)
      (p [.hochschulbildung, .grundausbildung .a1] [(.einsatzFuehrung, 96)]) = .offen ∧
    pruefe (e1 .allgemeinerVerwaltungsdienst) (p [.hochschulbildung, .grundausbildung .a1] [(.einsatzFuehrung, 95)]) = .nein ∧
    -- Z 13.13 Abs 1 lit a bb: nur die Studienberechtigung für die genannten Studienrichtungen
    pruefe (mbo2 .allgemein) (p [.studienberechtigung, .truppenoffiziersAuswahl, .fhBachelorMilitaer,
      .truppenoffizierslehrgang] []) = .nein ∧
    pruefe (mbo2 .allgemein) (p [.studienberechtigungMilitaer, .truppenoffiziersAuswahl, .fhBachelorMilitaer,
      .truppenoffizierslehrgang] []) = .ja := by decide

end AustrianLawLean.BDG.Anlage1ExekutivMilitaer
