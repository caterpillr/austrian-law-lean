import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.Revisionsrekurs526

/-!
# Parteiantrag auf Normenkontrolle (§ 80a AußStrG)

**Ab wann:** seit dem 1. Jänner 2015 (`AustrianLawLean.AussStrG.Geltung` führt den Tag als `fassungAb80a1`). Die Fassung bis zum 22. Mai 2019 nannte in Abs 2 § 283 ABGB statt § 254 ABGB.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 80a (`NOR40214095`).

Zitate:
* **§ 80a AußStrG:**
  * § 80a Abs 1: „§ 528b ZPO ist sinngemäß anzuwenden.“
  * § 80a Abs 2: „Das Gericht zweiter Instanz hat in dem bei ihm anhängigen Verfahren über pflegschaftsgerichtliche Entscheidungen nach § 254 ABGB sowie nach den §§ 28, 29 und 38 UbG und nach den §§ 16 und 17 HeimAufG auch im Fall der Einbringung des Parteiantrages zu entscheiden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text (§ 80a: 2 Treffer); VfGH zu § 80a abgefragt. Die Rechtssätze sind nur im Wortlaut gelesen.
* § 80a, OGH **RS0142753** (`ECLI:AT:OGH0002:2025:RS0142753`, 9Ob68/25b; 4Ob96/25h; 2025-09-11): »Wenn eine Partei aus Anlass eines rechtzeitigen und zulässigen Rechtsmittels eine Gesetzesbeschwerde erhebt und das Rechtsmittelgericht durch eine entsprechende Mitteilung des Verfassungsgerichtshofs Kenntnis davon hat, hat dieses das Rechtsmittelverfahren – funktionell als Erstgericht – zu unterbrechen.« Einordnung: Unterbrechung nach Mitteilung des VfGH: in `ZPO.Revisionsrekurs526.unterbrechungspflicht528b`.
* § 80a, OGH **RS0131020** (`ECLI:AT:OGH0002:2016:RS0131020`, 6Ob150/16a; 2018-12-20): »Wird ein Antrag an den Verfassungsgerichtshof erst gleichzeitig mit einem Rechtsmittel gegen eine Entscheidung eines ordentlichen Gerichts zweiter Instanz gestellt, dann liegt gar kein Anwendungsfall des § 62a VfGG vor. Aus diesem Grund ist der OGH auch nicht verpflichtet, mit dem bei ihm anhängigen Rechtsmittelverfahren innezuhalten.« Einordnung: ein Antrag gleichzeitig mit dem Rechtsmittel löst keine Unterbrechung aus: in `ZPO.Revisionsrekurs526.unterbrechungspflicht528b`.

## Befunde

* **In den Pflegschafts-, Unterbringungs- und Heimaufenthaltssachen entscheidet die zweite Instanz trotz Antrags weiter (`ausstr_parteiantrag80a`).**

## Annahmen

* Die Wirkungen nach § 528b ZPO werden über `ZPO.Revisionsrekurs526` geprüft.

## Nicht modelliert

* Von **§ 80a Abs 1** ist nur die Befugnis nach § 528b Abs 2 Satz 3 ZPO wiedergegeben, die übrigen Regeln stehen in `ZPO.Revisionsrekurs526`; die Ausschlüsse des § 62a VfGG (`VfGG.VerordnungspruefungVfGH.antragUnzulaessig`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 80a AußStrG, § 528b ZPO, OGH RS0142753 (Parteiantrag auf Normenkontrolle) | `ausstr_parteiantrag80a`

namespace AustrianLawLean.AussStrG.Parteiantrag

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionsrekurs526 (Handlung528b vornahmeTrotzAntrag528b)

/-- Die Verfahrensart des § 80a Abs 2. -/
inductive Verfahren80a where
  /-- Pflegschaftsgerichtliche Entscheidung nach § 254 ABGB (bis 22. Mai 2019 § 283 ABGB). -/
  | pflegschaftsgerichtlich
  /-- Verfahren nach den §§ 28, 29 und 38 UbG. -/
  | unterbringung
  /-- Verfahren nach den §§ 16 und 17 HeimAufG. -/
  | heimaufenthalt
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 80a Abs 2:** Hat das Gericht zweiter Instanz auch bei einem Parteiantrag zu entscheiden? In den drei genannten Verfahren ja; zu anderen sagt Abs 2 nichts, und vor dem 1. Jänner 2015 gab es die Vorschrift nicht.
    * @key 20003047/p80a/abs2 -/
def zweiteInstanzEntscheidetTrotzAntrag80a (v : Verfahren80a) (tag : Tag) : Ausgang :=
  if tag < tagNr 2015 1 1 then .nichtGeregelt
  else match v with
    | .sonstiges => .nichtGeregelt
    | _ => .besteht

/-- **§ 80a Abs 1 mit § 528b Abs 2 Satz 3 ZPO:** Darf trotz Parteiantrags über vorläufige Verbindlichkeit, Rechtsgestaltungswirkung oder Vollstreckbarkeit gehandelt werden? Sinngemäß nach § 528b ZPO, seit dem 1. Jänner 2015.
    * @key 20003047/p80a/abs1 -/
def vornahmeTrotzAntrag80a (parteiantragGestellt : Bool) (h : Handlung528b) (tag : Tag) : Ausgang :=
  if tag < tagNr 2015 1 1 then .nichtGeregelt else vornahmeTrotzAntrag528b parteiantragGestellt h

theorem ausstr_vornahme80a :
    vornahmeTrotzAntrag80a true .vollstreckbarkeit (tagNr 2015 1 1) = .besteht ∧ vornahmeTrotzAntrag80a true .sonstige (tagNr 2026 1 1) = .nichtGeregelt ∧
    vornahmeTrotzAntrag80a false .vollstreckbarkeit (tagNr 2026 1 1) = .nichtGeregelt ∧ vornahmeTrotzAntrag80a true .vollstreckbarkeit (tagNr 2014 12 31) = .nichtGeregelt := by decide

theorem ausstr_parteiantrag80a :
    zweiteInstanzEntscheidetTrotzAntrag80a .pflegschaftsgerichtlich (tagNr 2026 1 1) = .besteht ∧
    zweiteInstanzEntscheidetTrotzAntrag80a .unterbringung (tagNr 2015 1 1) = .besteht ∧
    zweiteInstanzEntscheidetTrotzAntrag80a .heimaufenthalt (tagNr 2015 1 1) = .besteht ∧
    zweiteInstanzEntscheidetTrotzAntrag80a .sonstiges (tagNr 2026 1 1) = .nichtGeregelt ∧
    zweiteInstanzEntscheidetTrotzAntrag80a .unterbringung (tagNr 2014 12 31) = .nichtGeregelt := by decide

end AustrianLawLean.AussStrG.Parteiantrag
