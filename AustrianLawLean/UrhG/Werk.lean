/-!
# Werk, Urheber und Urheberschaftsvermutung (§§ 1, 3, 10, 12 UrhG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. UrhG § 1 (`NOR12024402`), § 3
(`NOR12038391`), § 10 (`NOR12024411`), § 12 (`NOR40041607`).

Zitate:
* **§ 1 Abs 1 UrhG:** „Werke im Sinne dieses Gesetzes sind eigentümliche geistige Schöpfungen auf den
  Gebieten der Literatur, der Tonkunst, der bildenden Künste und der Filmkunst.“
* **§ 1 Abs 2 UrhG:** „Ein Werk genießt als Ganzes und in seinen Teilen urheberrechtlichen Schutz nach
  den Vorschriften dieses Gesetzes.“
* **§ 3 Abs 1 UrhG:** „Zu den Werken der bildenden Künste im Sinne dieses Gesetzes gehören auch die
  Werke der Lichtbildkunst (Lichtbildwerke), der Baukunst und der angewandten Kunst (des
  Kunstgewerbes).“
* **§ 10 Abs 1 UrhG:** „Urheber eines Werkes ist, wer es geschaffen hat.“
* **§ 10 Abs 2 UrhG:** „In diesem Gesetz umfaßt der Ausdruck „Urheber“, wenn sich nicht aus dem
  Hinweis auf die Bestimmung des Absatzes 1 das Gegenteil ergibt, außer dem Schöpfer des Werkes auch
  die Personen, auf die das Urheberrecht nach seinem Tode übergegangen ist.“
* **§ 12 Abs 1 UrhG:** „Wer auf den Vervielfältigungsstücken eines erschienenen Werkes oder auf einem
  Urstück eines Werkes der bildenden Künste in der üblichen Weise als Urheber bezeichnet wird, gilt
  bis zum Beweis des Gegenteils als Urheber (§ 10, Absatz 1) des Werkes, wenn die Bezeichnung in der
  Angabe seines wahren Namens oder eines von ihm bekanntermaßen gebrauchten Decknamens oder - bei
  Werken der bildenden Künste - in einem solchen Künstlerzeichen besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "UrhG §1" --gericht Justiz` (Rechtssätze des OGH):
* **RS0076367:** „Auf dem Gebiet der bildenden Kunst muss die schöpferische Gestaltung begrifflich mit
  einem gewissen Maß an Originalität verbunden sein; hier ist eine entsprechende Werkhöhe
  erforderlich, also eine Gestalt gewordene Idee, die den Stempel der persönlichen Eigenart ihres
  Schöpfers trägt oder sich zumindest durch eine persönliche Note von anderen Erzeugnissen ähnlicher
  Art abhebt.“ Das Modell hat dafür den Parameter `eigentuemlich`; die Schwelle selbst legt es nicht
  fest.
* **RS0076587:** Die konkrete Ausgestaltung eines menschlichen Erzeugnisses, aus der sich erst sein
  Werkcharakter ergibt, hat als Tatfrage zu behaupten und zu beweisen (bescheinigen), wer für ein
  bestimmtes Erzeugnis urheberrechtlichen Schutz in Anspruch nimmt. (Anwendung im Modell: Wer Schutz
  beansprucht, muss `eigentuemlich = true` belegen.)

## Befunde

* **Eigentümlichkeit entscheidet (`werk_gdw`):** Ein Erzeugnis ist im Modell genau dann ein Werk, wenn
  es auf einem der vier Gebiete liegt und die eigentümliche geistige Schöpfung bejaht wird. Fehlt
  eine der beiden Voraussetzungen, kommt nie ein Werk heraus.
* **Nicht „kein Schutz“, sondern „kein Werkschutz“ (`Werkschutz`):** Ein Foto ohne Eigentümlichkeit ist
  kein Werk, aber meist ein Lichtbild nach § 74 UrhG; das Modell trennt die Ergebnisse
  `keinWerkNichtEigentuemlich` und `keinWerkAnderesGebiet`.
* **Vermutung ist widerlegbar (`vermutung_widerlegbar`):** Die Bezeichnung als Urheber begründet nur
  eine Vermutung; mit Gegenbeweis fällt sie.

## Nicht modelliert

* Wann ein Erzeugnis eigentümlich ist (Parameter), Werke zweiter Hand (§ 5), Miturheber (§ 11),
  Computerprogramme und Datenbankwerke (§§ 40a ff), Urheberpersönlichkeitsrecht (§§ 19 ff),
  Verwertungsrechte (§§ 14 ff). Wer „schafft“, wenn Software mitwirkt (§ 10 Abs 1), regelt der
  Wortlaut nicht; das Modell nimmt ihn nicht auf. Schutz wegen Gebiet „angewandte Kunst“ und
  „Baukunst“ gehört nach § 3 Abs 1 zu den bildenden Künsten und ist im Gebiet `bildendeKuenste`
  enthalten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UrhG.Werk

/-- Die Gebiete des § 1 Abs 1 UrhG sowie „etwas anderes“ (kein Gebiet des § 1 Abs 1). -/
inductive Gebiet where
  | literatur
  | tonkunst
  | bildendeKuenste
  | filmkunst
  | anderes
  deriving DecidableEq, Repr

/-- Ein menschliches Erzeugnis. `eigentuemlich` ist der unbestimmte Rechtsbegriff „eigentümliche
    geistige Schöpfung“ (§ 1 Abs 1), den der Aufrufer beurteilt (Parameter). -/
structure Erzeugnis where
  gebiet : Gebiet
  eigentuemlich : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Werkprüfung. „Kein Werk“ heißt nicht „kein Schutz“ (andere Schutzrechte, etwa § 74
    UrhG, bleiben möglich). -/
inductive Werkschutz where
  /-- Werk nach § 1 Abs 1 UrhG: Schutz als Ganzes und in seinen Teilen (§ 1 Abs 2). -/
  | werk
  /-- Auf einem Gebiet des § 1 Abs 1, aber nicht eigentümlich. -/
  | keinWerkNichtEigentuemlich
  /-- Kein Gebiet des § 1 Abs 1. -/
  | keinWerkAnderesGebiet
  deriving DecidableEq, Repr

/-- § 1 Abs 1 UrhG: ein Werk ist eine eigentümliche geistige Schöpfung auf einem der vier Gebiete. -/
def pruefe (e : Erzeugnis) : Werkschutz :=
  match e.gebiet with
  | .anderes => .keinWerkAnderesGebiet
  | _ => if e.eigentuemlich then .werk else .keinWerkNichtEigentuemlich

/-- Der Satz „Werk“ nach § 1 Abs 1. -/
def istWerk (e : Erzeugnis) : Bool := pruefe e == .werk

/-- Ein Werk ist es genau dann, wenn ein Gebiet des § 1 Abs 1 vorliegt und die Eigentümlichkeit
    bejaht wird. -/
theorem werk_gdw (e : Erzeugnis) :
    istWerk e = true ↔ e.gebiet ≠ .anderes ∧ e.eigentuemlich = true := by
  cases e with
  | mk g b => cases g <;> cases b <;> simp [istWerk, pruefe]

/-- Ohne Eigentümlichkeit nie ein Werk, gleich auf welchem Gebiet. -/
theorem nicht_eigentuemlich_kein_werk (g : Gebiet) :
    istWerk { gebiet := g, eigentuemlich := false } = false := by
  cases g <;> rfl

/-- Nicht-Leerheit: jeder Ausgang kommt vor. Ein Roman (Literatur, eigentümlich) ist ein Werk; ein
    Foto einer Speisekarte ohne Eigentümlichkeit auf dem Gebiet der bildenden Künste nicht; ein
    Algorithmus als bloße Idee liegt auf keinem Gebiet. -/
example :
    pruefe { gebiet := .literatur, eigentuemlich := true } = .werk ∧
    pruefe { gebiet := .bildendeKuenste, eigentuemlich := false } = .keinWerkNichtEigentuemlich ∧
    pruefe { gebiet := .anderes, eigentuemlich := true } = .keinWerkAnderesGebiet := by
  decide

/-- Ein Werk, auf das das Urheberrecht nach dem Tod übergegangen ist, hat nach § 10 Abs 2 UrhG
    „Urheber“ im weiteren Sinn: Schöpfer oder Rechtsnachfolger. `schoepfer` ist § 10 Abs 1. -/
structure Person where
  schoepfer : Bool
  rechtsnachfolgerNachTod : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 1: Urheber ist, wer das Werk geschaffen hat. -/
def urheberEngerSinn (p : Person) : Bool := p.schoepfer

/-- § 10 Abs 2: der Ausdruck „Urheber“ umfasst, wenn nicht aus dem Hinweis auf Abs 1 das Gegenteil
    folgt, auch die Rechtsnachfolger nach dem Tod. -/
def urheberWeiterSinn (p : Person) : Bool := p.schoepfer || p.rechtsnachfolgerNachTod

/-- Wer Urheber im engen Sinn ist, ist es auch im weiten Sinn. -/
theorem eng_impliziert_weit (p : Person) :
    urheberEngerSinn p = true → urheberWeiterSinn p = true := by
  cases p with
  | mk a b => cases a <;> simp [urheberEngerSinn, urheberWeiterSinn]

/-- Die Bezeichnung auf einem Werkstück (§ 12 Abs 1). -/
structure Bezeichnung where
  /-- in der üblichen Weise als Urheber bezeichnet -/
  alsUrheberBezeichnet : Bool
  /-- Wahrer Name, bekanntermaßen gebrauchter Deckname oder (bildende Künste) Künstlerzeichen. -/
  nameDecknameOderKuenstlerzeichen : Bool
  /-- Vervielfältigungsstücke eines erschienenen Werkes oder Urstück eines Werkes der bildenden
      Künste. -/
  erschienenOderUrstueck : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Vermutung nach § 12 Abs 1. -/
inductive Urheberschaft where
  /-- Gilt „bis zum Beweis des Gegenteils“ als Urheber. -/
  | vermutet
  /-- Vermutung durch Beweis des Gegenteils widerlegt. -/
  | widerlegt
  /-- § 12 Abs 1 begründet keine Vermutung (Voraussetzungen fehlen); das sagt nichts über die
      tatsächliche Urheberschaft. -/
  | keineVermutung
  deriving DecidableEq, Repr

/-- § 12 Abs 1 UrhG: Vermutung der Urheberschaft; `gegenbeweis` ist der „Beweis des Gegenteils“. -/
def vermutung (b : Bezeichnung) (gegenbeweis : Bool) : Urheberschaft :=
  if b.alsUrheberBezeichnet && b.nameDecknameOderKuenstlerzeichen && b.erschienenOderUrstueck then
    (if gegenbeweis then .widerlegt else .vermutet)
  else .keineVermutung

/-- Die Vermutung ist widerlegbar: Mit Gegenbeweis bleibt sie nie bestehen. -/
theorem vermutung_widerlegbar (b : Bezeichnung) :
    vermutung b true ≠ .vermutet := by
  unfold vermutung
  split <;> simp

/-- Nicht-Leerheit: alle drei Ausgänge kommen vor. -/
example :
    vermutung ⟨true, true, true⟩ false = .vermutet ∧
    vermutung ⟨true, true, true⟩ true = .widerlegt ∧
    vermutung ⟨true, false, true⟩ false = .keineVermutung := by
  decide

end AustrianLawLean.UrhG.Werk
