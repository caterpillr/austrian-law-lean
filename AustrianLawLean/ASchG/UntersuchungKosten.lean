import AustrianLawLean.ASchG.UntersuchungBeurteilung

/-!
# Untersuchungen: wer zahlt, wer untersucht, was aufzubewahren ist (§§ 56 bis 59 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 56 (`NOR40196057`), § 57 (`NOR40210308`), § 58 (`NOR40149487`), § 59 (`NOR40144400`).

Dazu aus der Verordnung über die Gesundheitsüberwachung (BGBl. II Nr. 27/1997): § 3a (`NOR40035721`), § 5 (`NOR40274797`).

* **Kosten:** Pflichtuntersuchungen und Hörtests zahlt der Arbeitgeber. Untersuchungen auf eigenen Wunsch zahlt er, soweit sie keine Versicherung übernimmt.
* **Ersatz für den Betrieb:** Kann die Tätigkeit eine Berufskrankheit verursachen, bekommt er die Kosten von der Unfallversicherung ersetzt.
* **Zeit:** Findet die Untersuchung während der Arbeitszeit des Betriebs statt, gibt es dafür bezahlt frei.
* **Aufzeichnungen:** Bei Pflichtuntersuchungen muss der Betrieb Unterlagen führen und behalten, bis die Person ausscheidet. Dann bekommt sie die Unfallversicherung und bewahrt sie mindestens 40 Jahre auf.
* **Eigene Unterlagen:** Beschäftigte dürfen sie ansehen und bekommen auf Verlangen Kopien.
* **Seit wann:** § 56 gilt in dieser Fassung seit 1. August 2017, § 57 seit 1. Jänner 2020, § 58 seit 1. Jänner 2014. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §56` bis `§59`. Treffer gibt es nur beim VwGH zu § 56.

* **VwGH 25. 11. 2005, 2005/02/0206:** Beim Entzug der Ermächtigung eines Arztes ist ein strenger Maßstab zugunsten der Beschäftigten anzulegen. Das betraf eine frühere Fassung.
* **VwGH 5. 4. 2023, Ra 2022/12/0173:** Die Beschränkung auf ermächtigte Ärzte gilt nicht für Untersuchungen von Beamten nach § 52 BDG 1979.

## Zweifel

* **Untersuchung außerhalb der Arbeitszeit:** Das Gesetz sagt nur etwas über die betriebliche Arbeitszeit. Ob die Zeit sonst zu bezahlen ist, ist `offen`.
* **Wiederkehrender Hörtest:** § 56 verlangt ermächtigte Ärzte nur für Eignungs- und Folgeuntersuchungen. Für andere Ärzte ist das Ergebnis `offen`.
* **Beginn der 40 Jahre:** Das Gesetz nennt ihn nicht. Das Modell zählt ab der Übermittlung an die Unfallversicherung.

## Nicht modelliert

* @nicht-modelliert 10008910/p56/abs2: Meldungen des Arztes an das Ministerium.
* @nicht-modelliert 10008910/p56/abs3: Prüfung der Voraussetzungen.
* @nicht-modelliert 10008910/p56/abs4: Qualitätssicherung.
* @nicht-modelliert 10008910/p56/abs5: Qualitätssicherung bei beigezogenen Ärzten und Labors.
* @nicht-modelliert 10008910/p56/abs6: Liste der ermächtigten Ärzte.
* @nicht-modelliert 10008910/p56/abs7/s1: Stellungnahme und Bescheid bei der Streichung.
* @nicht-modelliert 10008910/p57/abs4: Vertrag über die Höhe des Ersatzes.
* @nicht-modelliert 10008910/p57/abs5: direkte Verrechnung.
* @nicht-modelliert 10008910/p57/abs6: Kontrolle der Rechnungen.
* @nicht-modelliert 10008910/p57/abs7: Datenschutz bei der Kontrolle.
* @nicht-modelliert 10008910/p58/abs1: Zugang des Arztes zum Arbeitsplatz.
* @nicht-modelliert 10008910/p59: Ermächtigung für eine Verordnung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 56 bis 59 ASchG: Kosten der Untersuchung, ermächtigte Ärzte, bezahlte Freizeit, Unterlagen 40 Jahre | `nie_auf_eigene_kosten`, `bezahlt_frei_fuer_untersuchung`, `unterlagen_vierzig_jahre`

namespace AustrianLawLean.ASchG.UntersuchungKosten

open Grundlagen Grundlagen.Wertung
open UntersuchungBeurteilung (Untersuchung)

/-- Wer zahlt. -/
inductive Zahler where
  | arbeitgeber
  | versicherung
  deriving DecidableEq, Repr

/-- § 57 Abs 1, 2 und 8: Wer zahlt die Untersuchung? `versicherungUebernimmt`: Ein Versicherungsträger übernimmt die Kosten. Das zählt nur bei besonderen Untersuchungen auf eigenen Wunsch.
    * @key 10008910/p57/abs1
    * @key 10008910/p57/abs2
    * @key 10008910/p57/abs8 -/
def zahlt (u : Untersuchung) (versicherungUebernimmt : Bool) : Zahler :=
  match u with
  | .eignung | .hoertest => .arbeitgeber
  | .besondere => if versicherungUebernimmt then .versicherung else .arbeitgeber

/-- Wann die Untersuchung stattfindet. -/
inductive Zeitpunkt where
  | waehrendDerBeschaeftigung
  /-- Unmittelbar vor Beginn. `loestVersicherungAus`: Mit der Tätigkeit beginnt die Pflichtversicherung in der Unfallversicherung. -/
  | unmittelbarVorher (loestVersicherungAus : Bool)
  deriving DecidableEq, Repr

/-- § 57 Abs 3: Hat der Arbeitgeber Anspruch auf Ersatz durch die Unfallversicherung? `berufskrankheitMoeglich`: Die Tätigkeit kann eine Berufskrankheit verursachen.
    * @key 10008910/p57/abs3 -/
def ersatzFuerBetrieb (berufskrankheitMoeglich : Bool) (z : Zeitpunkt) : Bool :=
  berufskrankheitMoeglich && match z with
    | .waehrendDerBeschaeftigung => true
    | .unmittelbarVorher v => v

/-- § 58 Abs 2: Muss der Arbeitgeber für die Untersuchung bezahlt freigeben?
    * @key 10008910/p58/abs2/satz1 -/
def bezahltFrei (waehrendBetrieblicherArbeitszeit : Bool) : Wertung := if waehrendBetrieblicherArbeitszeit then .ja else .offen

/-- Wer untersucht. -/
inductive Arzt where
  /-- Mit allen Voraussetzungen des § 56 Abs 1 und in der Liste eingetragen. -/
  | ermaechtigt
  /-- Arbeitsmediziner ohne Eintragung in der Liste. -/
  | arbeitsmediziner
  | anderer
  deriving DecidableEq, Repr

/-- § 56 Abs 1: Gilt ein Arzt als ermächtigt?
    * @key 10008910/p56/abs1/satz2
    * @key 10008910/p56/abs1/z1
    * @key 10008910/p56/abs1/z2
    * @key 10008910/p56/abs1/z3 -/
def giltAlsErmaechtigt (selbstaendigerArzt arbeitsmedizinischeAusbildung ausstattung inDerListe : Bool) : Bool :=
  selbstaendigerArzt && arbeitsmedizinischeAusbildung && ausstattung && inDerListe

/-- § 56 Abs 1 mit § 3a Abs 3 und § 5 Abs 4 der Verordnung: Darf dieser Arzt die Untersuchung machen? `nurUnter21ImBergbau`: Die Untersuchung ist nur wegen Arbeit unter Tage vor dem 21. Geburtstag nötig.
    * @key 10008910/p56/abs1/satz1 -/
def darfUntersuchen (u : Untersuchung) (a : Arzt) (nurUnter21ImBergbau : Bool) : Wertung :=
  match u, a with
  | _, .ermaechtigt => .ja
  | .eignung, .arbeitsmediziner => Wertung.ofBool nurUnter21ImBergbau
  | .eignung, .anderer => .nein
  | .besondere, .arbeitsmediziner => .ja
  | .besondere, .anderer => .nein
  | .hoertest, _ => .offen

/-- § 56 Abs 7: Ist der Arzt von der Liste zu streichen? `jahreOhne`: Jahre ohne eine solche Untersuchung.
    * @key 10008910/p56/abs7/satz1
    * @key 10008910/p56/abs7/z1
    * @key 10008910/p56/abs7/z2
    * @key 10008910/p56/abs7/z3 -/
def streichen (voraussetzungFehlt verstoss : Bool) (jahreOhne : Nat) : Bool := voraussetzungFehlt || verstoss || jahreOhne ≥ 5

/-- § 58 Abs 4 und 5: Muss der Betrieb über diese Untersuchung Aufzeichnungen führen, mit allen Beurteilungen und Bescheiden?
    * @key 10008910/p58/abs4
    * @key 10008910/p58/abs5 -/
def aufzeichnen : Untersuchung → Bool
  | .eignung => true
  | .hoertest | .besondere => false

/-- Wer die Unterlagen haben muss. -/
inductive Verbleib where
  | betrieb
  | unfallversicherung
  deriving DecidableEq, Repr

/-- § 58 Abs 6: Wo gehören die Unterlagen an diesem Tag hin? `ausgeschieden`: letzter Tag im Betrieb.
    * @key 10008910/p58/abs6/satz1
    * @key 10008910/p58/abs6/satz2 -/
def unterlagenBei (ausgeschieden : Option Datum) (tag : Datum) : Verbleib :=
  if ausgeschieden.any (·.lt tag) then .unfallversicherung else .betrieb

/-- § 58 Abs 6 letzter Satz: Bis zu welchem Tag muss die Unfallversicherung die Unterlagen mindestens aufbewahren?
    * @key 10008910/p58/abs6/satz3 -/
def mindestensBis (uebermittelt : Datum) : Datum := uebermittelt.plusJahre 40

/-- § 58 Abs 7: Was der Betrieb bei Unterlagen über eine Person tun muss.
    * @key 10008910/p58/abs7 -/
def kopieGeben (eigeneUnterlagen verlangt : Bool) : Bool := eigeneUnterlagen && verlangt

/-- **Nie auf eigene Kosten:** Beschäftigte zahlen keine dieser Untersuchungen. -/
theorem nie_auf_eigene_kosten :
    zahlt .eignung true = .arbeitgeber ∧ zahlt .hoertest true = .arbeitgeber ∧ zahlt .besondere false = .arbeitgeber ∧ zahlt .besondere true = .versicherung := by decide

/-- **Ersatz für den Betrieb:** Er bekommt das Geld zurück, wenn die Tätigkeit eine Berufskrankheit verursachen kann. Das gilt auch für die Untersuchung unmittelbar vor dem ersten Arbeitstag. -/
theorem ersatz_bei_berufskrankheit :
    ersatzFuerBetrieb true .waehrendDerBeschaeftigung = true ∧ ersatzFuerBetrieb true (.unmittelbarVorher true) = true ∧ ersatzFuerBetrieb true (.unmittelbarVorher false) = false ∧ ersatzFuerBetrieb false .waehrendDerBeschaeftigung = false := by decide

/-- **Bezahlt frei:** In der Arbeitszeit des Betriebs ist das sicher. Außerhalb davon sagt das Gesetz nichts. -/
theorem bezahlt_frei_fuer_untersuchung : bezahltFrei true = .ja ∧ bezahltFrei false = .offen := by decide

/-- **Wer untersucht:** Pflichtuntersuchungen macht nur ein ermächtigter Arzt, der Hausarzt genügt nicht. Auf Wunsch untersucht auch der Arbeitsmediziner. -/
theorem hausarzt_genuegt_nicht :
    darfUntersuchen .eignung .ermaechtigt false = .ja ∧ darfUntersuchen .eignung .anderer true = .nein ∧ darfUntersuchen .eignung .arbeitsmediziner false = .nein ∧ darfUntersuchen .eignung .arbeitsmediziner true = .ja ∧
    darfUntersuchen .besondere .arbeitsmediziner false = .ja ∧ darfUntersuchen .besondere .anderer false = .nein ∧ darfUntersuchen .hoertest .anderer false = .offen ∧ darfUntersuchen .hoertest .ermaechtigt false = .ja := by decide

/-- **Ermächtigter Arzt:** Alle drei Voraussetzungen und der Eintrag in der Liste müssen vorliegen. -/
theorem ermaechtigt_nur_mit_eintrag :
    giltAlsErmaechtigt true true true true = true ∧ giltAlsErmaechtigt false true true true = false ∧ giltAlsErmaechtigt true false true true = false ∧ giltAlsErmaechtigt true true false true = false ∧ giltAlsErmaechtigt true true true false = false := by decide

/-- **Streichung:** nach fünf Jahren ohne solche Untersuchung, bei Verstößen oder wenn eine Voraussetzung fehlt. -/
theorem streichung_nach_fuenf_jahren : streichen false false 5 = true ∧ streichen false false 4 = false ∧ streichen true false 0 = true ∧ streichen false true 0 = true := by decide

/-- **Aufzeichnungen:** nur bei Eignungs- und Folgeuntersuchungen. -/
theorem aufzeichnungen_nur_bei_pflichtuntersuchung : aufzeichnen .eignung = true ∧ aufzeichnen .hoertest = false ∧ aufzeichnen .besondere = false := by decide

/-- **40 Jahre:** Wer am 30. Juni 2027 geht, dessen Unterlagen gehören ab 1. Juli 2027 zur Unfallversicherung. Kommen sie dort am 5. Juli 2027 an, bleiben sie mindestens bis 5. Juli 2067. -/
theorem unterlagen_vierzig_jahre :
    unterlagenBei none ⟨2027, 7, 1⟩ = .betrieb ∧ unterlagenBei (some ⟨2027, 6, 30⟩) ⟨2027, 6, 30⟩ = .betrieb ∧ unterlagenBei (some ⟨2027, 6, 30⟩) ⟨2027, 7, 1⟩ = .unfallversicherung ∧ mindestensBis ⟨2027, 7, 5⟩ = ⟨2067, 7, 5⟩ := by decide +kernel

/-- **Kopien:** Von den eigenen Unterlagen gibt es sie auf Verlangen. -/
theorem kopie_der_eigenen_unterlagen : kopieGeben true true = true ∧ kopieGeben true false = false ∧ kopieGeben false true = false := by decide

end AustrianLawLean.ASchG.UntersuchungKosten
