import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Schischulgesetz: Bewilligungspflicht, Entgelt, Ausnahmen und Dienstleistungsfreiheit (§§ 1, 1a, 2)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10000216. Dokumentnummern: § 1
`LKT40016786` und § 2 `LKT40016787` (ab 9. 8. 2022), § 1a `LKT40009553` (ab 1. 1. 2014), § 2a `LKT40005351`
(ab 11. 6. 2010).

* **§ 1 Abs 1 K-SSchG:** „Der selbständige erwerbsmäßige Unterricht im Schilaufen (Betrieb einer Schischule) bedarf der Bewilligung der Landesregierung.“
* **§ 1 Abs 1b K-SSchG:** „Als Entgelt gilt jede Geld- und Sachleistung, auch wenn eine solche freiwillig geleistet wird.“ Leistungen „als Ausgleich für tatsächliche Aufwendungen, ausgenommen für die Unterweisung, Führung und Begleitung, gelten nicht als Entgelt.“
* **§ 1a Abs 4 K-SSchG:** Dienstleistungsfreiheit ist „die vorübergehende und gelegentliche Ausübung“; sie liegt „insbesondere dann vor“, wenn der Aufenthalt „im Einzelfall 14 Tage nicht überschreitet“ und „während einer Schisaison insgesamt 28 Tage nicht überschreitet.“
* **§ 2 Abs 1 lit d K-SSchG:** Ausgenommen sind Jugendorganisationen, Sportvereine und alpine Vereine, wenn die Schilehrtätigkeit „ausschließlich durch Mitglieder für Mitglieder“ ausgeübt wird und „ein den Aufwand übersteigendes Entgelt“ niemandem zukommt.

## Geltungsbeginn

Die Funktionen geben für einen Tag vor der Fassung ihrer Bestimmung `none` aus (§§ 1, 2: 9. 8. 2022; § 1a: 1. 1. 2014). Die
früheren Fassungen sind nicht gelesen.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 (Normsuche ‚SchischulG Krnt‘ bei Vwgh, Lvwg und Justiz).

* LVwG Kärnten KUVS-1926/8/2013, 17. 7. 2014 (ECLI:AT:LVWGKA:2014:KUVS.1926.8.2013), zum Verein nach § 2 Abs 1 lit d: Eine
  Aufwandsentschädigung von 10 Euro je Tag war dort kein den Aufwand übersteigendes Entgelt. Im Modell ist das die Eingabe
  `keinUeberschuss`; ein allgemeiner Betrag folgt daraus nicht.
* Die Rechtssätze des VwGH betreffen ältere Fassungen oder andere Gesetze (etwa 2004/09/0135 zur Ausländerbeschäftigung).
Zu § 1 siehe `KtnSSchG.Schischulbewilligung`.

## Befunde

* **Eine Spende für Unterricht ist Entgelt (`ktn_entgelt_grenze`):** auch freiwillige Leistungen; der Ersatz echter Auslagen
  nicht, außer wenn er die Unterweisung selbst abgilt.
* **Die 14 und 28 Tage sind ein hinreichendes Regelbeispiel (`ktn_dienstleistung_grenze`):** Werden sie eingehalten, liegt die
  Dienstleistungsfreiheit vor; wird eine überschritten, ist das Ergebnis `offen`, nicht `nein`.

## Nicht modelliert

* § 1 Abs 2 bis 5 (Anspruch auf Bewilligung in `KtnSSchG.Schischulbewilligung`; Standorte und Schigebiet, Interessenverband),
  § 1a Abs 1 und 2 (Gleichstellung), § 2 Abs 3 bis 4 (Auskunftspflicht und Pflichten der Ausgenommenen; den Strafrahmen nennt
  `KtnSSchG.Strafen`), § 2a (Dienstleistungsfreiheit im Einzelnen).
* Ob eine ausländische Schule mit inländischen Einrichtungen vergleichbar ist (§ 2 Abs 1 lit b): Eingabe.
* Bergführer: § 2 nennt für sie keine Ausnahme (anders als § 3 Abs 5 des Salzburger Gesetzes); ob das Kärntner Berg- und
  Schiführerrecht eigene Befugnisse zum Schiunterricht gibt, ist nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a, 2 Kärntner Schischulgesetz (Entgelt, Ausnahmen, Dienstleistungsfreiheit) | `ktn_entgelt_grenze`, `ktn_dienstleistung_grenze`

namespace AustrianLawLean.KtnSSchG.Befugnis

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Was der Lehrende bekommt (§ 1 Abs 1b). -/
inductive Leistung where
  /-- Nichts. -/
  | keine
  /-- Geld oder Sachen, ob vereinbart oder freiwillig. -/
  | geldOderSache
  /-- Ersatz tatsächlicher Aufwendungen; `fuerUnterricht`: sie gelten die Unterweisung, Führung oder Begleitung ab. -/
  | aufwandsersatz (fuerUnterricht : Bool)
  deriving DecidableEq, Repr

/-- § 1 Abs 1b: Ist der Unterricht erwerbsmäßig? -/
def erwerbsmaessig : Leistung → Bool
  | .keine => false
  | .geldOderSache => true
  | .aufwandsersatz fuerUnterricht => fuerUnterricht

/-- Die Ausnahmen des § 2 Abs 1. -/
inductive Ausnahme where
  /-- lit a: Dienst des Bundesheeres, der Bundespolizei und der Zollorgane. -/
  | dienst
  /-- lit b: Unterricht inländischer Schulen und Universitäten oder vergleichbarer ausländischer. -/
  | schuleOderUni
  /-- lit c: Ausbildung einer Körperschaft öffentlichen Rechts in ihrem Aufgabenbereich. -/
  | koerperschaft
  /-- lit d: Jugendorganisation, Sportverein oder alpiner Verein (`jugendSportOderAlpin`) im satzungsgemäßen Zweck, `nurMitglieder` (Lehrende und Lernende) und kein den Aufwand übersteigendes Entgelt. -/
  | verein (jugendSportOderAlpin satzungsgemaess nurMitglieder keinUeberschuss : Bool)
  /-- lit e: Trainingskurse von Nationalmannschaften, Kadern und wettkampfmäßige Kurse von Schivereinen. -/
  | training
  /-- § 2a: Ausübung im Rahmen der Dienstleistungsfreiheit (nach dem K-BQAG, hier nicht modelliert). -/
  | dienstleistungsfreiheit
  /-- Keine Ausnahme. -/
  | keine
  deriving DecidableEq, Repr

/-- § 2 Abs 1: Gilt das Gesetz für diese Schilehrtätigkeit nicht? -/
def ausgenommen : Ausnahme → Bool
  | .dienst | .schuleOderUni | .koerperschaft | .training => true
  | .verein art satzung mitglieder keinUeberschuss => art && satzung && mitglieder && keinUeberschuss
  | .dienstleistungsfreiheit | .keine => false

/-- Inkrafttreten der Fassungen der §§ 1 und 2. -/
def inkraft2022 : Datum := ⟨2022, 8, 9⟩

/-- Inkrafttreten der Fassung des § 1a. -/
def inkraft2014 : Datum := ⟨2014, 1, 1⟩

/-- §§ 1, 2: Braucht die selbständige Schilehrtätigkeit eine Bewilligung? `none` vor dem 9. 8. 2022 und für
    erwerbsmäßigen Unterricht im Rahmen der Dienstleistungsfreiheit (§ 2a verweist auf das K-BQAG). -/
def bewilligungNoetig (tag : Datum) (l : Leistung) (a : Ausnahme) : Option Bool :=
  if Datum.lt tag inkraft2022 then none
  else if erwerbsmaessig l && a = .dienstleistungsfreiheit then none
  else some (erwerbsmaessig l && !ausgenommen a)

/-- § 1a Abs 4: Liegt Dienstleistungsfreiheit vor? Höchstens 14 Tage im Einzelfall und 28 in der Saison: `ja` (Regelbeispiel);
    sonst Beurteilung nach Dauer, Häufigkeit, Wiederkehr und Kontinuität (`beurteilung`). `none` vor dem 1. 1. 2014. -/
def voruebergehend (tag : Datum) (tageEinzelfall tageSaison : Nat) (beurteilung : Wertung) : Option Wertung :=
  if Datum.lt tag inkraft2014 then none
  else some (if tageEinzelfall ≤ 14 ∧ tageSaison ≤ 28 then ja else beurteilung)

/-! ## Sätze und Beispiele -/

/-- Freiwillige Spende zählt als Entgelt; echter Aufwandsersatz nicht, außer er gilt den Unterricht ab. -/
theorem ktn_entgelt_grenze :
    bewilligungNoetig ⟨2026, 1, 1⟩ .geldOderSache .keine = some true ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ (.aufwandsersatz false) .keine = some false ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ (.aufwandsersatz true) .keine = some true ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ .keine .keine = some false ∧
    bewilligungNoetig ⟨2022, 8, 8⟩ .geldOderSache .keine = none ∧
    bewilligungNoetig ⟨2022, 8, 9⟩ .geldOderSache .keine = some true := by
  decide

/-- Der Verein ist nur mit allen vier Voraussetzungen ausgenommen. -/
theorem ktn_verein_beispiele :
    bewilligungNoetig ⟨2026, 1, 1⟩ .geldOderSache (.verein true true true true) = some false ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ .geldOderSache (.verein true true false true) = some true ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ .geldOderSache (.verein true true true false) = some true ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ .geldOderSache (.verein true false true true) = some true ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ .geldOderSache (.verein false true true true) = some true ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ .geldOderSache .dienst = some false ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ .geldOderSache .dienstleistungsfreiheit = none := by
  decide

/-- 14 Tage und 28 Tage: beide eingehalten `ja`; 15 oder 29 Tage sind nicht schon ein Nein. -/
theorem ktn_dienstleistung_grenze :
    voruebergehend ⟨2026, 1, 1⟩ 14 28 offen = some ja ∧
    voruebergehend ⟨2026, 1, 1⟩ 15 28 offen = some offen ∧
    voruebergehend ⟨2026, 1, 1⟩ 14 29 offen = some offen ∧
    voruebergehend ⟨2026, 1, 1⟩ 15 29 ja = some ja ∧
    voruebergehend ⟨2013, 12, 31⟩ 1 1 ja = none := by
  decide

end AustrianLawLean.KtnSSchG.Befugnis
