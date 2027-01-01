import AustrianLawLean.UrhG.Briefschutz

/-!
# Bildnisschutz (§ 78 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 78 (`NOR12024485`).

Ergänzend gelesen: § 77 Abs 2 (`NOR40108953`) und § 41 (`NOR40041614`). Wer überhaupt geschützt ist (§§ 97 bis 99c), ist nicht gerechnet.

Zitat:
* **§ 78 Abs 1 UrhG:** „Bildnisse von Personen dürfen weder öffentlich ausgestellt noch auf eine andere
  Art, wodurch sie der Öffentlichkeit zugänglich gemacht werden, verbreitet werden, wenn dadurch
  berechtigte Interessen des Abgebildeten oder, falls er gestorben ist, ohne die Veröffentlichung
  gestattet oder angeordnet zu haben, eines nahen Angehörigen verletzt würden.“
* **§ 78 Abs 2 UrhG:** „Die Vorschriften der §§ 41 und 77, Absatz 2 und 4, gelten entsprechend.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "UrhG §78" --gericht Justiz` (152 Treffer; 100 davon nach Stichwörtern durchsucht, zehn gelesen, dazu RS0129339 im Volltext):
* **RS0078128:** »Die Berufung auf den Schutz berechtigter Interessen ist demjenigen versagt, der einer
  Veröffentlichung ausdrücklich oder stillschweigend zugestimmt hat, wobei allerdings auch zu
  berücksichtigen ist, für welchen Zweck und innerhalb welchen Rahmens diese Zustimmung erteilt
  wurde«. Im Modell: Parameter `zustimmungDeckt`.
* **RS0122148:** »Der höchstpersönliche Lebensbereich stellt den Kernbereich der geschützten
  Privatsphäre dar und ist daher einer den Eingriff rechtfertigenden Interessenabwägung regelmäßig
  nicht zugänglich.« (Rechtssatz zu § 78 UrhG, auch zu § 7 MedienG.) Das Modell trifft die
  Interessenabwägung nicht, sondern übernimmt ihr Ergebnis als Parameter; der Rechtssatz wirkt
  also nur auf diesen Parameter.
* **RS0129339** (6 Ob 61/17i): »In der Regel sind die Interessen der klagenden Angehörigen schon dann beeinträchtigt, wenn die Interessenabwägung zu Lebzeiten des Betroffenen zu dessen Gunsten ausgegangen wäre«. Im Modell:
  Anhalt für die Wertung `interessenAngehoerigerVerletzt`, kein eigener Parameter.
* **RS0077903:** »Auch Politiker oder sonst allgemein bekannte Personen haben Anspruch darauf, dass die Allgemeinheit Rücksicht auf ihre Persönlichkeit nimmt.«
* **RS0128659:** Schon die Herstellung eines Bildnisses ohne Einwilligung kann ein unzulässiger Eingriff
  in das allgemeine Persönlichkeitsrecht sein, auch in öffentlich zugänglichen Bereichen und ohne
  Verbreitungsabsicht. Das ist nicht § 78 UrhG, der nur das Ausstellen und Verbreiten erfasst; das
  Modell regelt das nicht (siehe „Nicht modelliert“).

## Befunde

* **Zwei Voraussetzungen, eine davon unbestimmt (`verboten_gdw`):** Verboten ist im Modell, was der
  Öffentlichkeit zugänglich gemacht wird, nicht unter § 41 fällt und berechtigte Interessen verletzt. Wer lebt, schützt sich
  selbst; die Interessen naher Angehöriger zählen nur, wenn der Abgebildete gestorben ist, ohne die
  Veröffentlichung gestattet oder angeordnet zu haben und ein nach § 77 Abs 2 noch geschützter
  Angehöriger da ist (`lebender_angehoerige_egal`, `gestattung_beendet_schutz`).
* **Kein Verbot nach § 78 ist keine Erlaubnis (`BildnisSchutz`):** Das Modell unterscheidet
  `keineVerletzungBerechtigterInteressen` von einer Erlaubnis; andere Rechtsgrundlagen (allgemeines Persönlichkeitsrecht, siehe RS0128659,
  Datenschutzrecht, MedienG) bleiben unberührt.

## Nicht modelliert

* Wann berechtigte Interessen verletzt werden (Parameter, Interessenabwägung),
  Ansprüche (§§ 81 ff, § 87 Abs 2 UrhG), Bildnisse im Rahmen der Berichterstattung und Kunstfreiheit,
  die Herstellung des Bildnisses und die Datenschutzfragen (RS0128659), Einwilligung durch
  Minderjährige.

Mutation: der überlebende Mutant vertauscht zwei Glieder einer symmetrischen Verknüpfung und ist gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 78 UrhG, OGH RS0078128, RS0122148, RS0077903 | `bildnis_abs2`, `verboten_gdw`, `lebender_angehoerige_egal`, `gestattung_beendet_schutz`, `zustimmung_kein_verbot`, `verbot_setzt_oeffentlichkeit_voraus`

namespace AustrianLawLean.UrhG.Bildnis

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG.Vervielfaeltigung (verfahrensnutzungGreift)
open AustrianLawLean.UrhG.Briefschutz (Angehoeriger angehoerigerGeschuetzt)

/-- Ein Bildnis und die Umstände seiner Verwendung. Die „berechtigten Interessen“ sind unbestimmte
    Rechtsbegriffe; ihre Verletzung wird als Parameter übergeben. -/
structure Verwendung where
  /-- Das Bildnis wird öffentlich ausgestellt oder sonst der Öffentlichkeit zugänglich gemacht
      (verbreitet). -/
  oeffentlich : Bool
  /-- Der Abgebildete lebt. -/
  abgebildeterLebt : Bool
  /-- § 78 Abs 2 mit § 41: dient die Verwendung der öffentlichen Sicherheit oder einem Verfahren (Ergebnis von `verfahrensverwendungFrei`)? -/
  verfahrensverwendung : Wertung
  /-- Berechtigte Interessen des Abgebildeten würden verletzt (Parameter). -/
  interessenAbgebildeterVerletzt : Bool
  /-- Berechtigte Interessen eines nahen Angehörigen würden verletzt (Parameter). -/
  interessenAngehoerigerVerletzt : Bool := false
  /-- Nur bei Verstorbenen: es gibt einen nach § 77 Abs 2 noch geschützten nahen Angehörigen (`angehoerigerSchutz`). -/
  geschuetzterAngehoeriger : Bool
  /-- Der Verstorbene hat die Veröffentlichung gestattet oder angeordnet. -/
  verstorbenerHatGestattetOderAngeordnet : Bool := false
  /-- Der Abgebildete hat zugestimmt und die Zustimmung deckt Zweck und Rahmen (RS0078128). -/
  zustimmungDeckt : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von § 78 Abs 1. „Nicht verboten nach § 78“ ist keine Erlaubnis. -/
inductive BildnisSchutz where
  /-- § 78 Abs 1: das Bildnis darf so nicht verwendet werden. -/
  | verboten
  /-- Keine öffentliche Zugänglichmachung: § 78 Abs 1 greift nicht. -/
  | keineOeffentlichkeit
  /-- Zustimmung des Lebenden, die Zweck und Rahmen deckt (RS0078128). -/
  | zugestimmt
  /-- Der Verstorbene hat die Veröffentlichung gestattet oder angeordnet: kein Schutz der
      Angehörigen nach Abs 1. -/
  | verstorbenerHatGestattet
  /-- Keine berechtigten Interessen verletzt (Parameter), oder kein geschützter Angehöriger mehr. -/
  | keineVerletzungBerechtigterInteressen
  /-- § 78 Abs 2 mit § 41: zur öffentlichen Sicherheit oder im Verfahren frei. -/
  | frei41
  /-- Ein Verbot hinge davon ab, ob § 41 greift. -/
  | offen
  deriving DecidableEq, Repr

/-- § 78 Abs 1 UrhG ohne die Ausnahme des § 41. -/
def pruefeAbs1 (v : Verwendung) : BildnisSchutz :=
  if v.abgebildeterLebt then
    (if v.zustimmungDeckt then .zugestimmt
     else if v.interessenAbgebildeterVerletzt then .verboten
     else .keineVerletzungBerechtigterInteressen)
  else
    (if v.verstorbenerHatGestattetOderAngeordnet then .verstorbenerHatGestattet
     else if v.geschuetzterAngehoeriger && v.interessenAngehoerigerVerletzt then .verboten
     else .keineVerletzungBerechtigterInteressen)

/-- § 78 Abs 1 und 2 UrhG: Öffentlich? Fällt die Verwendung unter § 41 (`verfahrensverwendung`)? Sonst Zustimmung, Tod, Gestattung, Angehörige und Interessen.
    * @key 10001848/p78/abs1 -/
def pruefe (v : Verwendung) : BildnisSchutz :=
  if !v.oeffentlich then .keineOeffentlichkeit
  else match v.verfahrensverwendung with
    | .ja => .frei41
    | .nein => pruefeAbs1 v
    | .offen => if pruefeAbs1 v = .verboten then .offen else pruefeAbs1 v

/-- Verboten ist es genau dann, wenn öffentlich gemacht wird, § 41 nicht greift und (bei Lebenden) ohne deckende Zustimmung die Interessen des Abgebildeten, (bei Verstorbenen) ohne Gestattung die Interessen eines noch
    geschützten nahen Angehörigen verletzt würden. -/
theorem verboten_gdw (v : Verwendung) :
    pruefe v = .verboten ↔
      v.oeffentlich = true ∧ v.verfahrensverwendung = nein ∧
        ((v.abgebildeterLebt = true ∧ v.zustimmungDeckt = false ∧
            v.interessenAbgebildeterVerletzt = true) ∨
         (v.abgebildeterLebt = false ∧ v.verstorbenerHatGestattetOderAngeordnet = false ∧
            v.geschuetzterAngehoeriger = true ∧ v.interessenAngehoerigerVerletzt = true)) := by
  cases v with
  | mk a b c d e f g h => cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> cases h <;>
    decide

/-- Bei einem lebenden Abgebildeten sind die Interessen naher Angehöriger gleichgültig. -/
theorem lebender_angehoerige_egal (v : Verwendung) (h : v.abgebildeterLebt = true) :
    pruefe v = pruefe { v with interessenAngehoerigerVerletzt := !v.interessenAngehoerigerVerletzt } := by
  simp [pruefe, pruefeAbs1, h]

/-- Hat der Verstorbene die Veröffentlichung gestattet oder angeordnet, ist sie nie nach § 78 Abs 1
    verboten. -/
theorem gestattung_beendet_schutz (v : Verwendung) (h : v.abgebildeterLebt = false)
    (hg : v.verstorbenerHatGestattetOderAngeordnet = true) : pruefe v ≠ .verboten := by
  intro hv
  rcases (verboten_gdw v).mp hv with ⟨-, -, ⟨h1, -⟩ | ⟨-, h2, -⟩⟩
  · simp [h] at h1
  · simp [hg] at h2

/-- Ein Lebender, der zugestimmt hat (Zweck und Rahmen gedeckt), kann sich nicht auf § 78 berufen. -/
theorem zustimmung_kein_verbot (v : Verwendung) (h : v.abgebildeterLebt = true)
    (hz : v.zustimmungDeckt = true) : pruefe v ≠ .verboten := by
  intro hv
  rcases (verboten_gdw v).mp hv with ⟨-, -, ⟨-, h1, -⟩ | ⟨h2, -⟩⟩
  · simp [hz] at h1
  · simp [h] at h2

/-- Ein Verbot setzt immer eine öffentliche Zugänglichmachung voraus. -/
theorem verbot_setzt_oeffentlichkeit_voraus (v : Verwendung) (h : pruefe v = .verboten) :
    v.oeffentlich = true := ((verboten_gdw v).mp h).1

/-- Das Foto einer Passantin auf einer Werbetafel, die dadurch bloßgestellt wird. -/
def werbefoto : Verwendung :=
  { oeffentlich := true, abgebildeterLebt := true, verfahrensverwendung := nein, interessenAbgebildeterVerletzt := true, geschuetzterAngehoeriger := false }

/-- Nicht-Leerheit: jeder Ausgang kommt vor. -/
example :
    pruefe werbefoto = .verboten ∧
    pruefe { werbefoto with oeffentlich := false } = .keineOeffentlichkeit ∧
    pruefe { werbefoto with zustimmungDeckt := true } = .zugestimmt ∧
    pruefe { werbefoto with abgebildeterLebt := false, verstorbenerHatGestattetOderAngeordnet := true }
      = .verstorbenerHatGestattet ∧
    pruefe { werbefoto with interessenAbgebildeterVerletzt := false }
      = .keineVerletzungBerechtigterInteressen ∧
    pruefe { werbefoto with abgebildeterLebt := false, geschuetzterAngehoeriger := true, interessenAngehoerigerVerletzt := true }
      = .verboten ∧
    pruefe { werbefoto with abgebildeterLebt := false, interessenAngehoerigerVerletzt := true }
      = .keineVerletzungBerechtigterInteressen ∧
    pruefe { werbefoto with verfahrensverwendung := ja } = .frei41 ∧
    pruefe { werbefoto with verfahrensverwendung := Wertung.offen } = .offen ∧
    pruefe { werbefoto with verfahrensverwendung := Wertung.offen, zustimmungDeckt := true } = .zugestimmt := by
  decide

/-! ## § 78 Abs 2: Angehörige und Verfahren -/

/-- § 78 Abs 2 mit § 77 Abs 2: Genießt dieser Angehörige des verstorbenen Abgebildeten den Bildnisschutz im Jahr `jahr`? Kinder, Eltern, Ehegatte oder Lebensgefährte ein Leben lang, Enkel und Großeltern nur
    bis zum Ablauf von zehn Jahren nach dem Todesjahr.
    * @key 10001848/p78/abs2 -/
def angehoerigerSchutz (a : Angehoeriger) (todesjahr jahr : Nat) : Bool := angehoerigerGeschuetzt a todesjahr jahr

/-- § 78 Abs 2 mit § 41: Steht § 78 einer Verwendung zu Zwecken der öffentlichen Sicherheit oder eines Verfahrens entgegen? `ja` = sie ist frei. `nein` heißt nur: diese Ausnahme hilft nicht.
    * @key 10001848/p78/abs2 -/
def verfahrensverwendungFrei (sicherheit verfahren : Wertung) : Wertung := verfahrensnutzungGreift sicherheit verfahren

/-- **Fahndung und Enkel:** Das Fahndungsfoto ist frei; der Enkel kann sich nach zehn Jahren nicht mehr berufen, das Kind schon. -/
theorem bildnis_abs2 :
    verfahrensverwendungFrei ja nein = ja ∧ verfahrensverwendungFrei nein nein = nein ∧ angehoerigerSchutz .ersterGrad 2000 2027 = true ∧
    angehoerigerSchutz .weitereGeradeLinie 2016 2027 = false ∧ angehoerigerSchutz .weitereGeradeLinie 2017 2027 = true := by decide

end AustrianLawLean.UrhG.Bildnis
