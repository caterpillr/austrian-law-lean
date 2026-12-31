import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ausschreibung, Kündigungsschutz wegen Auffassung, öffentliches Amt (§§ 107, 113, 114 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 107 (`NOR40261583`), § 113 (`NOR40034007`), § 114 (`NOR40034008`).

Zitate:
* **§ 107 UG:**
  * § 107 Abs 1 Satz 1: „Alle zur Besetzung offen stehenden Stellen sind vom Rektorat öffentlich auszuschreiben.“
  * § 107 Abs 1 Satz 2: „Stellen für das wissenschaftliche und künstlerische Personal gemäß § 94 Abs. 1 Z 4 sind international, zumindest EU-weit auszuschreiben.“
  * § 107 Abs 1 Satz 3: „Im Rahmen einer Ausschreibung können auch alternative Zuordnungen zu einer Personalgruppe vorgesehen werden.“
  * § 107 Abs 1 Satz 4: „Die Ausschreibungsfrist hat zumindest zehn Tage, für Arbeitsverhältnisse gemäß § 94 Abs. 2 Z 1 jedoch mindestens drei Wochen zu betragen.“
  * § 107 Abs 2 Satz 1: „In folgenden Fällen kann von einer Ausschreibung abgesehen werden:“
  * § 107 Abs 2 Z 1: „bei der Besetzung von Stellen, die ausschließlich für Aufgaben in der Lehre und mit geringem Stundenausmaß (Lehrauftrag) vorgesehen sind, und“
  * § 107 Abs 2 Z 2: „bei Stellen für zeitlich befristete Drittmittelprojekte, denen ein qualifiziertes Auswahlverfahren vorausgegangen ist, wenn die Bestimmungen des Geldgebers dem nicht entgegenstehen;“
  * § 107 Abs 2 Z 3: „bei Stellen, die gemäß § 99a besetzt werden.“
  * § 107 Abs 3: „Arbeitsverträge sind von der Rektorin oder vom Rektor auf Vorschlag oder nach Anhörung der Leiterin oder des Leiters der Organisationseinheit und der oder des unmittelbaren Vorgesetzten, der oder dem die zu besetzende Stelle zugeordnet ist, abzuschließen.“
  * § 107 Abs 4: „Arbeitsverträge für Mitarbeiterinnen und Mitarbeiter an Vorhaben gemäß § 27 Abs. 1 Z 3 sowie für Mitarbeiterinnen und Mitarbeiter, die aus zweckgebundenen Mitteln der Forschungsförderung finanziert werden, sind von der Rektorin oder vom Rektor auf Vorschlag der oder des unmittelbaren Vorgesetzten, der oder dem die zu besetzende Stelle zugeordnet ist, abzuschließen.“
  * § 107 Abs 5: „Arbeitsverträge von Universitätsprofessorinnen und Universitätsprofessoren sind von der Rektorin oder vom Rektor nach Durchführung des Berufungsverfahrens gemäß §§ 98 oder 99 abzuschließen.“
* **§ 113 UG:**
  * § 113: „Eine Kündigung oder Entlassung einer oder eines Angehörigen des wissenschaftlichen oder künstlerischen Universitätspersonals ist unwirksam, wenn die Kündigung wegen einer von ihr oder ihm in Forschung (Entwicklung und Erschließung der Künste) oder Lehre vertretenen Auffassung oder Methode erfolgt.“
* **§ 114 UG:**
  * § 114 Abs 1: „Die Übernahme eines öffentlichen Amtes bedarf keiner Bewilligung durch die Universität, ist jedoch dem Rektorat unverzüglich zu melden.“
  * § 114 Abs 2: „Ist eine Ausübung des öffentlichen Amtes neben der Erfüllung der Pflichten aus dem Arbeitsverhältnis zur Universität nicht möglich, ist die Arbeitnehmerin oder der Arbeitnehmer auf Antrag gänzlich oder teilweise bei entsprechender Kürzung oder Entfall des Entgelts freizustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 107 Abs 1 in der heutigen Fassung seit 1. Mai 2024 (§ 143 Abs 95); § 143 Abs 105 lässt bei Personen mit Forschungsmittelpunkt in den USA (1. Juli 2025 bis 30. September 2026) von der Ausschreibung absehen. §§ 113, 114 in der Fassung vom 31. Dezember 2026.

## Rechtsprechung

Abgefragt am 31. Dezember 2026. VwGH mit `UniversitätsG 2002 §107` und `§113`, Justiz mit `UG 2002 §107` und `§113` (je 0 Treffer). `§114` nur bei Justiz abgefragt (0 Treffer).

## Spannungen

Keine belegte Spannung.

## Befunde

* **Eine Kündigung wegen der in Forschung oder Lehre vertretenen Auffassung ist unwirksam (`uni_kuendigungsschutz`).**

## Annahmen

* Die Ausschreibungsfrist: Ende mindestens zehn bzw. 21 Tage nach der Veröffentlichung (Lesart).
* „Unbedingt“ und „nicht möglich“ sind Wertungen.

## Nicht modelliert

* @nicht-modelliert 20002128/p107/abs1/satz3: Alternative Zuordnung zu Personalgruppen („können“).
* @nicht-modelliert 20002128/p107/abs3: Vorschlags- und Anhörungsrecht vor Vertragsabschluss.
* @nicht-modelliert 20002128/p107/abs4: Vorschlagsrecht bei Drittmittelstellen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 107, 113, 114 UG: Ausschreibung, Kündigungsschutz, öffentliches Amt | `uni_ausschreibung`, `uni_ohne_ausschreibung`, `uni_kuendigungsschutz`

set_option autoImplicit false

namespace AustrianLawLean.UG.Dienstverhaeltnis

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 143 Abs 95: § 107 Abs 1 in der heutigen Fassung seit Mai 2024. -/
def ab : Datum := ⟨2024, 5, 1⟩

/-- § 107 Abs 1 Satz 2: Stellen für wissenschaftliches und künstlerisches Personal sind international, zumindest EU-weit
    auszuschreiben; § 143 Abs 105 lässt bei Personen mit Forschungsmittelpunkt in den USA (1. Juli 2025 bis 30. September
    2026) davon absehen. `ausnahmeAbs2`: Es liegt ein Fall vor, in dem nach § 107 Abs 2 von der Ausschreibung abgesehen
    werden kann (siehe `ohneAusschreibung`); dann `offen`.
    * @key 20002128/p107/abs1/satz1
    * @key 20002128/p107/abs1/satz2 -/
def euWeitAuszuschreiben (abschluss : Datum) (wissenschaftlich usaPersonengruppe ausnahmeAbs2 : Bool) : Wertung :=
  if !ab.le abschluss || ausnahmeAbs2 then .offen
  else if !wissenschaftlich then .offen
  else if usaPersonengruppe && (⟨2025, 7, 1⟩ : Datum).le abschluss && abschluss.le ⟨2026, 9, 30⟩ then .offen
  else .ja

/-- § 107 Abs 1 Satz 4: Die Ausschreibungsfrist beträgt mindestens zehn Tage, für Universitätsprofessorinnen und
    -professoren (§ 94 Abs 2 Z 1) mindestens drei Wochen. Die Frist läuft von der Veröffentlichung bis zum Ende
    (Lesart: Ende mindestens zehn bzw. 21 Tage nach dem Tag der Veröffentlichung).
    * @key 20002128/p107/abs1/satz4 -/
def ausschreibungsfristGenuegt (professur : Bool) (veroeffentlicht ende : Datum) : Wertung :=
  if !ab.le veroeffentlicht then .offen
  else ofBool ((veroeffentlicht.plusTage (if professur then 21 else 10)).le ende)

/-- § 107 Abs 2: Von der Ausschreibung kann abgesehen werden bei Lehraufträgen mit geringem Stundenausmaß, bei befristeten
    Drittmittelprojekten nach qualifiziertem Auswahlverfahren (wenn der Geldgeber nicht widerspricht) und bei § 99a.
    * @key 20002128/p107/abs2/satz1
    * @key 20002128/p107/abs2/z1
    * @key 20002128/p107/abs2/z2
    * @key 20002128/p107/abs2/z3 -/
def ohneAusschreibung (lehrauftragGeringesAusmass befristetesDrittmittelprojekt qualifiziertesAuswahlverfahren geldgeberDagegen stelle99a : Bool) : Wertung :=
  if lehrauftragGeringesAusmass || (befristetesDrittmittelprojekt && qualifiziertesAuswahlverfahren && !geldgeberDagegen) || stelle99a then .ja
  else .offen

/-- § 107 Abs 5: Arbeitsverträge mit Professorinnen und Professoren werden nach dem Berufungsverfahren nach §§ 98 oder 99
    geschlossen. Bei Stellen nach § 99a (`stelle99a`), die Abs 5 nicht nennt, ist es `offen`.
    * @key 20002128/p107/abs5 -/
def professurVertragNachVerfahren (verfahren98Oder99 stelle99a : Bool) : Wertung :=
  if verfahren98Oder99 || stelle99a then .offen else .nein

/-- § 113: Kündigung oder Entlassung von wissenschaftlichem oder künstlerischem Personal wegen einer in Forschung oder
    Lehre vertretenen Auffassung oder Methode ist unwirksam. Ein anderer Grund wird nicht geprüft.
    * @key 20002128/p113/t1 -/
def beendigungUnwirksam (wissenschaftlich : Bool) (wegenAuffassungOderMethode : Wertung) : Wertung :=
  if wissenschaftlich && wegenAuffassungOderMethode == .ja then .ja else .offen

/-- § 114 Abs 1: Ein öffentliches Amt braucht keine Bewilligung; es ist dem Rektorat unverzüglich zu melden.
    Ergebnis: ob eine Meldung ohne Verzug geschehen ist. `unverzueglich`: Wertung.
    * @key 20002128/p114/abs1 -/
def amtOrdnungsgemaess (gemeldet unverzueglich : Wertung) : Wertung := und gemeldet unverzueglich

/-- § 114 Abs 2: Ist das Amt neben den Pflichten nicht möglich, ist auf Antrag ganz oder teilweise freizustellen, bei
    entsprechender Kürzung oder Entfall des Entgelts.
    * @key 20002128/p114/abs2 -/
def freistellungsanspruch (antrag : Bool) (nebenPflichtenUnmoeglich : Wertung) : Wertung :=
  if antrag && nebenPflichtenUnmoeglich == .ja then .ja else .offen

/-- **Ausschreibung:** EU-weit für Wissenschaft, mindestens zehn Tage bzw. drei Wochen. -/
theorem uni_ausschreibung :
    euWeitAuszuschreiben ⟨2027, 1, 1⟩ true false false = .ja ∧ euWeitAuszuschreiben ⟨2027, 1, 1⟩ false false false = .offen ∧
    euWeitAuszuschreiben ⟨2027, 1, 1⟩ true false true = .offen ∧
    euWeitAuszuschreiben ⟨2026, 9, 30⟩ true true false = .offen ∧ euWeitAuszuschreiben ⟨2026, 10, 1⟩ true true false = .ja ∧
    euWeitAuszuschreiben ⟨2025, 6, 30⟩ true true false = .ja ∧ euWeitAuszuschreiben ⟨2025, 7, 1⟩ true true false = .offen ∧
    euWeitAuszuschreiben ⟨2024, 4, 30⟩ true false false = .offen ∧ euWeitAuszuschreiben ⟨2024, 5, 1⟩ true false false = .ja ∧
    ausschreibungsfristGenuegt false ⟨2027, 3, 1⟩ ⟨2027, 3, 11⟩ = .ja ∧ ausschreibungsfristGenuegt false ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ = .nein ∧
    ausschreibungsfristGenuegt true ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja ∧ ausschreibungsfristGenuegt true ⟨2027, 3, 1⟩ ⟨2027, 3, 21⟩ = .nein ∧
    ausschreibungsfristGenuegt true ⟨2024, 4, 1⟩ ⟨2024, 6, 1⟩ = .offen := by decide +kernel

/-- **Absehen von der Ausschreibung.** -/
theorem uni_ohne_ausschreibung :
    ohneAusschreibung true false false false false = .ja ∧ ohneAusschreibung false true true false false = .ja ∧
    ohneAusschreibung false true true true false = .offen ∧ ohneAusschreibung false true false false false = .offen ∧
    ohneAusschreibung false false true false false = .offen ∧ ohneAusschreibung false false false false true = .ja ∧
    professurVertragNachVerfahren false false = .nein ∧ professurVertragNachVerfahren true false = .offen ∧ professurVertragNachVerfahren false true = .offen := by decide

/-- **Kündigungsschutz und öffentliches Amt.** -/
theorem uni_kuendigungsschutz :
    beendigungUnwirksam true .ja = .ja ∧ beendigungUnwirksam true .nein = .offen ∧ beendigungUnwirksam false .ja = .offen ∧
    amtOrdnungsgemaess .ja .ja = .ja ∧ amtOrdnungsgemaess .ja .nein = .nein ∧ amtOrdnungsgemaess .nein .ja = .nein ∧
    freistellungsanspruch true .ja = .ja ∧ freistellungsanspruch true .nein = .offen ∧ freistellungsanspruch false .ja = .offen := by decide

end AustrianLawLean.UG.Dienstverhaeltnis
