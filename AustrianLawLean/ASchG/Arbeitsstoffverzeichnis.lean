import AustrianLawLean.ASchG.ArbeitsstoffeErsetzen

/-!
# Verzeichnis der Beschäftigten mit Kontakt zu besonders gefährlichen Stoffen (§§ 47, 48 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 47 (`NOR40170196`), § 48 (`NOR40144399`).

Dazu aus der Verordnung biologische Arbeitsstoffe (BGBl. II Nr. 237/1998): § 12a (`NOR40266071`).

* **Wer hineinkommt:** alle Beschäftigten, die krebserzeugenden, erbgutverändernden, fortpflanzungsgefährdenden oder biologischen Stoffen der Gruppen 3 und 4 ausgesetzt sind. Für manche Keime der Gruppe 2 gilt das auch.
* **Aufheben:** der Betrieb bis zum Ende der Einwirkung. Danach geht das Verzeichnis an die Unfallversicherung, die es mindestens 40 Jahre aufhebt.
* **Eigene Daten:** Jeder darf sehen, was über ihn darin steht, und bekommt auf Verlangen eine Kopie.
* **Warum das zählt:** Krebs kann erst Jahrzehnte später ausbrechen. Das Verzeichnis hilft, eine Berufskrankheit zu belegen.
* **Seit wann:** § 47 gilt in dieser Fassung seit 1. Juni 2015.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §47` und `§48`. Keine Treffer.

## Zweifel

* **Krebsverdacht (Kategorie 2):** § 11 der Grenzwerteverordnung nimmt diese Stoffe von mehreren Pflichten aus, aber nicht vom Verzeichnis. Das Modell verlangt es daher.
* **Beginn der 40 Jahre:** Den Beginn nennt das Gesetz nicht. Das Modell zählt ab der Übermittlung. Am gleich benannten Tag nach 40 Jahren ist das Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert 10008910/p47/abs2: Inhalt des Verzeichnisses (Name, Stoff, Dauer, Messungen, Unfälle und mehr).
* @nicht-modelliert 10008910/p48: Ermächtigung zu Verordnungen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 47, 48 ASchG: Verzeichnis der Beschäftigten mit Kontakt zu krebserzeugenden Stoffen, 40 Jahre bei der Unfallversicherung | `verzeichnis_bei_krebserzeugenden_stoffen`, `verzeichnis_vierzig_jahre`

namespace AustrianLawLean.ASchG.Arbeitsstoffverzeichnis

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open ArbeitsstoffeErsetzen (Stoffart)

/-- Hinweis zu einem Keim der Gruppe 2 in der Organismenliste (§ 12a der Verordnung). -/
inductive Hinweis where
  /-- „D“: Verzeichnis immer. -/
  | D
  /-- „D*“: Verzeichnis nur bei direktem Kontakt. -/
  | DStern
  | keiner
  deriving DecidableEq, Repr

/-- § 47 Abs 1 mit § 12a der Verordnung: Muss jemand, der dem Stoff ausgesetzt ist, in das Verzeichnis? `hinweis` und `direkterKontakt` zählen nur bei Gruppe 2.
    * @key 10008910/p47/abs1 -/
def insVerzeichnis (s : Stoffart) (hinweis : Hinweis) (direkterKontakt : Bool) : Bool :=
  match s with
  | .krebserzeugend | .krebsverdacht | .erbgutveraendernd | .fortpflanzungsgefaehrdend | .biologisch .drei | .biologisch .vier => true
  | .biologisch .zwei => hinweis == .D || (hinweis == .DStern && direkterKontakt)
  | .biologisch .eins | .andererGefaehrlicher => false

/-- Wer das Verzeichnis gerade haben muss. -/
inductive Verwahrer where
  | arbeitgeber
  | unfallversicherung
  deriving DecidableEq, Repr

/-- § 47 Abs 3 Satz 1 und 2: Wer hat das Verzeichnis zu verwahren? `ausgesetzt`: Die Einwirkung dauert noch an.
    * @key 10008910/p47/abs3/satz1
    * @key 10008910/p47/abs3/satz2 -/
def verwahrer (ausgesetzt : Bool) : Verwahrer := if ausgesetzt then .arbeitgeber else .unfallversicherung

/-- § 47 Abs 3 Satz 3: Muss die Unfallversicherung das Verzeichnis an diesem Tag noch haben? Vor der Übermittlung gibt es keine Antwort.
    * @key 10008910/p47/abs3/satz3 -/
def nochBeiUnfallversicherung (uebermittelt heute : Datum) : Option Wertung :=
  if heute.lt uebermittelt then none
  else if heute.lt (uebermittelt.plusJahre 40) then some .ja
  else if heute.le (uebermittelt.plusJahre 40) then some .offen else some .nein

/-- § 47 Abs 4: Hat jemand Anspruch auf eine Kopie dieser Angaben?
    * @key 10008910/p47/abs4 -/
def kopieGeben (eigeneAngaben verlangt : Bool) : Bool := eigeneAngaben && verlangt

/-- **Verzeichnis:** Pflicht bei krebserzeugenden Stoffen, auch bei bloßem Verdacht, und bei gefährlichen Keimen. Nicht bei gewöhnlichen Reinigern. -/
theorem verzeichnis_bei_krebserzeugenden_stoffen :
    [Stoffart.krebserzeugend, .krebsverdacht, .erbgutveraendernd, .fortpflanzungsgefaehrdend, .biologisch .drei, .biologisch .vier].all (fun s => insVerzeichnis s .keiner false) = true ∧
    insVerzeichnis .andererGefaehrlicher .D true = false ∧ insVerzeichnis (.biologisch .eins) .D true = false := by decide

/-- **Keime der Gruppe 2:** nur mit dem Hinweis „D“, bei „D*“ nur bei direktem Kontakt. -/
theorem verzeichnis_bei_manchen_keimen :
    insVerzeichnis (.biologisch .zwei) .D false = true ∧ insVerzeichnis (.biologisch .zwei) .DStern true = true ∧ insVerzeichnis (.biologisch .zwei) .DStern false = false ∧ insVerzeichnis (.biologisch .zwei) .keiner true = false := by decide

/-- **40 Jahre:** Der Betrieb gibt das Verzeichnis nach dem Ende der Einwirkung an die Unfallversicherung. Wurde es am 10. März 2027 übermittelt, muss sie es bis 9. März 2067 aufheben. -/
theorem verzeichnis_vierzig_jahre :
    verwahrer true = .arbeitgeber ∧ verwahrer false = .unfallversicherung ∧
    nochBeiUnfallversicherung ⟨2027, 3, 10⟩ ⟨2067, 3, 9⟩ = some .ja ∧ nochBeiUnfallversicherung ⟨2027, 3, 10⟩ ⟨2067, 3, 10⟩ = some .offen ∧ nochBeiUnfallversicherung ⟨2027, 3, 10⟩ ⟨2067, 3, 11⟩ = some .nein ∧
    nochBeiUnfallversicherung ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = none ∧ nochBeiUnfallversicherung ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = some .ja := by decide +kernel

/-- **Eigene Kopie:** Jeder bekommt auf Verlangen eine Kopie der Angaben über sich, nicht über Kollegen. -/
theorem kopie_der_eigenen_angaben : kopieGeben true true = true ∧ kopieGeben false true = false ∧ kopieGeben true false = false := by decide

end AustrianLawLean.ASchG.Arbeitsstoffverzeichnis
