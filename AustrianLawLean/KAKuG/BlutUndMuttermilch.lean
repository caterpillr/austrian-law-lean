import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Blutdepot und Muttermilch im Spital (§§ 8f, 8g KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 8f (`NOR40060867`), § 8g (`NOR40179642`).

* **Blutdepot:** Spitäler mit Betten, für die es nach Art und Angebot in Betracht kommt, brauchen ein eigenes Blutdepot. Ein geeigneter Facharzt leitet es.
* **Unterlagen:** Jeder Eingang und jede Abgabe von Blut ist zu dokumentieren. Die Unterlagen sind mindestens 30 Jahre aufzuheben.
* **Handbücher:** Sie sind mindestens einmal im Jahr zu aktualisieren, bei Bedarf früher.
* **Muttermilch:** Spitäler mit einer Geburtenabteilung dürfen Stellen betreiben, die Muttermilch sammeln und abgeben.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 8f gilt in dieser Fassung seit 31. Dezember 2004, § 8g seit 24. Februar 2016. Frühere Zeiten sind nicht geprüft.

Regeln für Blutspendeeinrichtungen stehen unter `BSG/`.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §8f` und `§8g`. Kein Treffer.

## Zweifel

* **Beginn der 30 Jahre:** Das Gesetz nennt ihn nicht. `blutunterlagenAufheben` rechnet ab dem Tag, den man eingibt. Vorsichtig ist der Tag des letzten Eintrags.
* **Nach 30 Jahren:** Das Gesetz sagt „mindestens“. Ob danach weiter aufzuheben ist, ist `offen`.
* **„mindestens einmal jährlich oder bei Bedarf“:** Das Modell versteht das so: spätestens nach einem Jahr, bei Bedarf schon früher.

## Nicht modelliert

* @nicht-modelliert 10010285/p8f/abs1/satz2: Beschreibung der Aufgaben des Blutdepots.
* @nicht-modelliert 10010285/p8f/abs1/satz4: Fortbildung „rechtzeitig und regelmäßig“, ohne Zeitabstand.
* @nicht-modelliert 10010285/p8f/abs2/satz1: Inhalt des Qualitätssicherungssystems.
* @nicht-modelliert 10010285/p8f/abs3/satz2: lückenlose Nachvollziehbarkeit nach dem Stand der Wissenschaft.
* @nicht-modelliert 10010285/p8f/abs4: Auftrag an die Länder, eine Richtlinie der EU umzusetzen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 8f, 8g KAKuG: Blutdepot, Unterlagen über Blut 30 Jahre, Sammelstellen für Muttermilch | `blutunterlagen_30_jahre`, `blutdepot_im_spital`, `muttermilch_sammeln`

namespace AustrianLawLean.KAKuG.BlutUndMuttermilch

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- § 8f Abs 1 Satz 1: Muss das Spital ein Blutdepot haben? `inBetracht`: Art und Leistungsangebot des Spitals sprechen dafür. `nein` heißt nur, dass § 8f es nicht verlangt.
    * @key 10010285/p8f/abs1/satz1 -/
def blutdepotNoetig (betten : Bool) (inBetracht : Wertung) : Wertung := und (ofBool betten) inBetracht

/-- § 8f Abs 1 Satz 3: Ist das Blutdepot richtig besetzt?
    * @key 10010285/p8f/abs1/satz3 -/
def richtigBesetzt (leiterIstFacharzt : Bool) (leiterGeeignet personalGenuegt : Wertung) : Wertung :=
  und (ofBool leiterIstFacharzt) (und leiterGeeignet personalGenuegt)

/-- **Blutdepot:** Nur Spitäler mit Betten müssen eines haben, und nur wenn ihr Angebot dafür in Betracht kommt. Leiten muss es ein geeigneter Facharzt. -/
theorem blutdepot_im_spital :
    blutdepotNoetig true .ja = .ja ∧ blutdepotNoetig false .ja = .nein ∧ blutdepotNoetig true .nein = .nein ∧
    richtigBesetzt true .ja .ja = .ja ∧ richtigBesetzt false .ja .ja = .nein ∧ richtigBesetzt true .nein .ja = .nein ∧ richtigBesetzt true .ja .nein = .nein := by decide

/-- § 8f Abs 3: Müssen die Unterlagen über Eingang und Abgabe von Blut an diesem Tag noch aufgehoben werden? `ab`: Tag, ab dem man rechnet.
    * @key 10010285/p8f/abs3/satz1
    * @key 10010285/p8f/abs3/satz3 -/
def blutunterlagenAufheben (ab heute : Datum) : Wertung := if heute.le (ab.plusJahre 30) then .ja else .offen

/-- **Unterlagen über Blut:** mindestens 30 Jahre. Was danach gilt, sagt das Gesetz nicht. -/
theorem blutunterlagen_30_jahre :
    blutunterlagenAufheben ⟨2026, 3, 10⟩ ⟨2056, 3, 10⟩ = .ja ∧ blutunterlagenAufheben ⟨2026, 3, 10⟩ ⟨2056, 3, 11⟩ = .offen := by decide

/-- § 8f Abs 2 Satz 2: Müssen die Handbücher und Arbeitsanweisungen jetzt aktualisiert werden?
    * @key 10010285/p8f/abs2/satz2 -/
def aktualisieren (zuletzt heute : Datum) (bedarf : Wertung) : Wertung :=
  if (zuletzt.plusJahre 1).le heute then .ja else bedarf

/-- **Handbücher:** spätestens nach einem Jahr, bei Bedarf früher. -/
theorem handbuecher_jaehrlich :
    aktualisieren ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ .nein = .ja ∧ aktualisieren ⟨2026, 3, 10⟩ ⟨2027, 3, 9⟩ .nein = .nein ∧ aktualisieren ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ .ja = .ja := by decide

/-- Art des Spitals für die Sammelstelle. -/
inductive Spital where
  /-- Allgemeine Krankenanstalt. `geburtenabteilung`: mit Abteilung für Frauenheilkunde und Geburtshilfe. -/
  | allgemein (geburtenabteilung : Bool)
  /-- Sonderkrankenanstalt. `frauenheilkunde`: für Frauenheilkunde und Geburtshilfe. -/
  | sonder (frauenheilkunde : Bool)
  | andere
  deriving DecidableEq, Repr

/-- § 8g: Darf das Spital Muttermilch sammeln und abgeben? Für andere Häuser sagt § 8g nichts.
    * @key 10010285/p8g/t1 -/
def muttermilchstelle : Spital → Wertung
  | .allgemein true | .sonder true => .ja
  | .allgemein false | .sonder false | .andere => .offen

/-- **Muttermilch:** Spitäler mit Geburtenabteilung und Frauenkliniken dürfen sie sammeln und abgeben. Sie müssen es nicht. -/
theorem muttermilch_sammeln :
    muttermilchstelle (.allgemein true) = .ja ∧ muttermilchstelle (.sonder true) = .ja ∧
    [Spital.allgemein false, .sonder false, .andere].all (fun s => muttermilchstelle s == .offen) = true := by decide

end AustrianLawLean.KAKuG.BlutUndMuttermilch
