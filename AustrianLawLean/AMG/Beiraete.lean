import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneimittelbeirat und Abgrenzungsbeirat (§§ 49, 49a AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 49 (`NOR40107406`), § 49a (`NOR40143538`).

* **Stimmrecht:** Mitglieder, Vorsitz und Stellvertreter haben beschließende Stimme, Stellvertreter nur bei Verhinderung der vertretenen Person (§ 49 Abs 7, § 49a Abs 6).
* **Medizinprodukte:** Abgrenzungsfragen zu Medizinprodukten behandelt der Abgrenzungsbeirat in gemeinsamer Sitzung mit dem Beirat nach § 5b Medizinproduktegesetz (§ 49a Abs 1a).
* **Dauer:** Bestellung auf fünf Jahre (§ 49 Abs 4, § 49a Abs 2).
* **Entschädigung:** Für Gutachten, mit denen das Bundesamt Mitglieder des Arzneimittelbeirats betraut, zahlt der Antragsteller (§ 49 Abs 11).

## Rechtsprechung

Nur die Rechtssätze gelesen (RIS, 1. Jänner 2027, Justiz und VwGH, `AMG §N` und `AMG 1983 §N`).

* **VwGH 2008/10/0277, 29. 1. 2010:** Der Abgrenzungsbeirat ist zur Beratung eingerichtet; seine Beiziehung im Verfahren nach § 77 ist nicht zwingend. Das Modell rechnet keine Beiziehungspflicht.

## Spannungen

Keine.

## Annahmen

* Am fünften Jahrestag der Bestellung selbst ist das Ende der Periode `offen`.

## Nicht modelliert

* @nicht-modelliert p49/abs1: Einrichtung und Aufgaben der Kommission.
* @nicht-modelliert p49/abs2: Fachgebiete der ständigen Mitglieder.
* @nicht-modelliert p49/abs3: Beiziehung nicht ständiger Mitglieder.
* @nicht-modelliert p49/abs5: Vorsitz durch einen Bediensteten des Ministeriums.
* @nicht-modelliert p49/abs6: Bestellung von Stellvertretern.
* @nicht-modelliert p49/abs8: Ausschüsse.
* @nicht-modelliert p49/abs9: Geschäftsordnung.
* @nicht-modelliert p49/abs10: Ehrenamt und Reisekosten.
* @nicht-modelliert p49a/abs1: Einrichtung und Aufgaben der Kommission.
* @nicht-modelliert p49a/abs2/satz2: Ausgewogene Besetzung.
* @nicht-modelliert p49a/abs3: Beiziehung nicht ständiger Mitglieder.
* @nicht-modelliert p49a/abs4: Vorsitz durch einen Bediensteten des Ministeriums.
* @nicht-modelliert p49a/abs5: Bestellung von Stellvertretern.
* @nicht-modelliert p49a/abs7: Geschäftsordnung.
* @nicht-modelliert p49a/abs8: Ehrenamt und Reisekosten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49, 49a AMG: Stimmrecht, Bestellungsdauer, gemeinsame Sitzung, Entschädigung für Gutachten | `amg_beirat_stimmrecht`

namespace AustrianLawLean.AMG.Beiraete

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Stellung in der Kommission. -/
inductive Funktion where
  | mitglied
  | vorsitz
  | stellvertreter
  | beigezogen
  deriving DecidableEq, Repr

/-- § 49 Abs 7, § 49a Abs 6: Hat die Person beschließende Stimme? `verhindert`: Die vertretene Person ist verhindert (nur für Stellvertreter von Bedeutung). Beigezogene nicht ständige Personen nennt das Gesetz dort nicht.
    * @key p49/abs7/satz1
    * @key p49/abs7/satz2
    * @key p49a/abs6/satz1
    * @key p49a/abs6/satz2 -/
def beschliessendeStimme (f : Funktion) (verhindert : Bool) : Bool :=
  match f with
  | .mitglied => true
  | .vorsitz => true
  | .stellvertreter => verhindert
  | .beigezogen => false

/-- § 49a Abs 1a: Ist die Sitzung zur Abgrenzungsfrage richtig zusammengesetzt? Bei Fragen zu Medizinprodukten muss sie gemeinsam mit dem Beirat nach § 5b MPG stattfinden.
    * @key p49a/abs1a -/
def sitzungRichtig (frageZuMedizinprodukt gemeinsamMitBeiratMpg : Bool) : Bool := !frageZuMedizinprodukt || gemeinsamMitBeiratMpg

/-- § 49 Abs 4, § 49a Abs 2: Läuft die fünfjährige Bestellung am Tag `heute`? `offen` am fünften Jahrestag.
    * @key p49/abs4
    * @key p49a/abs2/satz1 -/
def bestellungLaeuft (bestelltAm heute : Datum) : Wertung :=
  if Datum.lt heute bestelltAm then .nein
  else if Datum.lt heute (Datum.plusJahre bestelltAm 5) then .ja
  else if heute = Datum.plusJahre bestelltAm 5 then .offen
  else .nein

/-- § 49 Abs 11: Muss der Antragsteller eine Entschädigung für das Gutachten tragen? Wenn ein Mitglied des Arzneimittelbeirats vom Bundesamt mit dem Gutachten in einem Verfahren nach dem AMG betraut wurde.
    * @key p49/abs11 -/
def entschaedigungZuTragen (mitgliedDesBeirats vomBasgBetraut : Bool) : Bool := mitgliedDesBeirats && vomBasgBetraut

/-- **Stimmrecht:** Stellvertreter stimmen nur bei Verhinderung. -/
theorem amg_beirat_stimmrecht :
    beschliessendeStimme .mitglied false = true ∧ beschliessendeStimme .vorsitz false = true ∧ beschliessendeStimme .stellvertreter true = true ∧
    beschliessendeStimme .stellvertreter false = false ∧ beschliessendeStimme .beigezogen true = false ∧
    sitzungRichtig false false = true ∧ sitzungRichtig true false = false ∧ sitzungRichtig true true = true ∧
    bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .nein ∧ bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2032, 2, 29⟩ = .ja ∧ bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = .offen ∧ bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = .nein ∧
    entschaedigungZuTragen true true = true ∧ entschaedigungZuTragen true false = false ∧ entschaedigungZuTragen false true = false := by
  decide

end AustrianLawLean.AMG.Beiraete
