import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zeitliche Geltung der Novellen 2022 und 2023 im UbG (§ 42 Abs 5 und 6)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 42 (`NOR40254154`).

Zitate:
* **§ 42 UbG:**
  * § 42 Abs 5 Z 2: „Die §§ 2, 4, 6, 8 bis 11, §§ 13 bis 16, §§ 32 bis 37a, §§ 40, 40a, 40c, 40d Abs. 1 bis 3 und 40e sind auf Unterbringungen, Beschränkungen und Behandlungen anzuwenden, die nach dem 30. Juni 2023 begonnen werden.“
  * § 42 Abs 5 Z 3: „Die §§ 12 bis 16a, §§ 18 bis 20, 22 bis 31, §§ 36a, 38, 38a und 40b, §§ 40d Abs. 4 sowie 40h sind auf Verfahren anzuwenden, die nach dem 30. Juni 2023 anhängig werden.“
  * § 42 Abs 5 Z 4: „Die §§ 39 bis 39f, §§ 40f und 40g sind auf Datenverarbeitungen nach dem 30. Juni 2023 anzuwenden.“
  * § 42 Abs 6: „§ 19 Abs. 4, § 25 Abs. 3, § 29 Abs. 2, § 38 Abs. 1 und 3, § 39c Abs. 3, § 40d Abs. 3 und 4 und § 40f Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2023 treten mit 14. Juli 2023 in Kraft und die Paragrafenüberschrift vor § 31 in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2023 tritt mit 14. Juli 2023 außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Wiedergegeben sind Abs 5 Z 2 bis Z 4 und Abs 6; die übrigen Teile des
§ 42 sind nicht in diesem Modul.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Zwei Anknüpfungen für die §§ 13 bis 16 und 36a.** Sie stehen in § 42 Abs 5 Z 2 (Unterbringungen, Beschränkungen und Behandlungen, die nach dem
  30. Juni 2023 begonnen werden) und in Z 3 (Verfahren, die nach dem 30. Juni 2023 anhängig werden). Gelesen wird: Jede der beiden Anordnungen
  genügt für sich (`regime .beides`, in beiden Richtungen gleich). Die Gegenlesart, dass jede Anordnung nur ihren eigenen Gegenstand erfasst, ließe
  den gemischten Fall offen (`ubgGeltung_vertretung_gemischt`).
* **§ 16a nur beim Verfahren.** Z 2 nennt „§§ 13 bis 16“, Z 3 dagegen „§§ 12 bis 16a“. Das Recht auf eine Vertrauensperson steht also nach dem
  Wortlaut nur in Z 3, obwohl es nicht von einem Verfahren abhängt.

## Befunde

* **Beginn vor dem Stichtag, Verfahren danach: die neue Fassung gilt** (`ubgGeltung_vertretung_gemischt`), ebenso im umgekehrten Fall. Das betrifft
  die Vertretung durch den Verein und die Entscheidung des Gerichts über eine Behandlung.

**Annahmen:**

* **§§ 6, 9, 11, 32b, 34, 34a, 35 und 36** knüpfen allein an den Beginn der Unterbringung, Beschränkung oder Behandlung an (Z 2),
  die **§§ 16a, 18, 22 bis 24, § 25 Abs 1 und 2, 27, 29 und 31** allein an das Anhängigwerden des Verfahrens (Z 3); die §§ 13 bis 16 und
  § 36a an beides.
* **§ 1 und § 17** stehen nicht in Z 2 und Z 3. **§ 29a** liegt im Bereich „22 bis 31“ der Z 3, hat aber seit 2010 denselben Text; seine
  Zeitgrenzen rechnet `UbG.Entscheidung` nach § 42 Abs 3.
* **§ 32a** hatte schon seit 1. Juli 2010 denselben Inhalt; `UbG.Entlassungsgespraech.abwaegung` rechnet ihn ab diesem Tag.
* **§ 25 Abs 3** (und § 29 Abs 2 Satz 3) stammt aus BGBl. I Nr. 77/2023; maßgeblich ist allein § 42 Abs 6 (`UbG.Verfahren.videoverhandlung`).
* **Minderjährige** (§§ 40 ff): Wo diese Bestimmungen eine Antwort ändern, gibt es in den älteren Modulen `.paragraf40ff` statt einer Antwort; die Regeln für
  Minderjährige rechnen `UbG.Minderjaehrige`, `UbG.MinderjaehrigeBehandlung` und `UbG.MinderjaehrigeDaten`.
* **§ 42 Abs 5 Z 4 knüpft an die Datenverarbeitung an** (`datenRegime`): Der Tag der Verarbeitung zählt, nicht der Beginn der Unterbringung; eine vor dem Stichtag begonnene Unterbringung
  führt daher bei späterer Verarbeitung zur neuen Fassung.
* **§ 42 Abs 6** (`inKraft2023`) gilt am 14. Juli 2023; zwischen 1. und 13. Juli 2023 ist für die genannten Absätze die Fassung des BGBl. I Nr. 147/2022 anzuwenden.
* Der Stichtag ist der 30. Juni 2023: „nach dem 30. Juni 2023“ heißt ab dem 1. Juli 2023.
* Die alte Fassung wird sonst nicht modelliert: Vor der Novelle gibt keine Funktion eine Antwort.

## Nicht modelliert

* Die Absätze 1 bis 4 und Abs 5 Z 1 des § 42 (frühere Novellen und das Inkrafttreten der Novelle 2022, das Z 2 bis Z 4 überholen); die alte Fassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 42 Abs 5 Z 2 bis Z 4 und Abs 6 UbG (Übergang der Novellen 2022 und 2023) | `ubgGeltung_grenztage`, `ubgGeltung_vertretung_gemischt`, `ubgGeltung_unbekannt_offen`, `ubgGeltung_nichtAnwendbar_keine_antwort`, `ubgGeltung_minderjaehrig_keine_antwort`, `ubgGeltung_weiche_beispiele`, `ubgGeltung_daten_grenztage`, `ubgGeltung_inKraft2023_grenztage`

namespace AustrianLawLean.UbG.Geltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Welche der beiden Anknüpfungen des § 42 Abs 5 für eine Bestimmung gilt. -/
inductive Anknuepfung where
  /-- Z 2: Beginn der Unterbringung, Beschränkung oder Behandlung. -/
  | ereignis
  /-- Z 3: Anhängigwerden des Verfahrens. -/
  | verfahren
  /-- Z 2 und Z 3 (§§ 13 bis 16 und 36a). -/
  | beides
  deriving DecidableEq, Repr

/-- Die Tatsachen, an die § 42 Abs 5 anknüpft. `none` heißt: nicht bekannt. -/
structure Lage where
  /-- Beginn der Unterbringung, Beschränkung oder Behandlung (Z 2). -/
  beginn : Option Datum
  /-- Tag, an dem das Verfahren anhängig wurde (Z 3). -/
  anhaengig : Option Datum
  deriving DecidableEq, Repr

/-- Der Stichtag des § 42 Abs 5 Z 2 und Z 3. -/
def stichtag : Datum := ⟨2023, 6, 30⟩

/-- „nach dem 30. Juni 2023“: unbekannt bleibt offen. -/
def nachStichtag : Option Datum → Wertung
  | none => .offen
  | some d => Wertung.ofBool (Datum.lt stichtag d)

/-- § 42 Abs 5 Z 2 und Z 3 UbG: Ist die neue Fassung anzuwenden? `.offen` heißt, dass es mit den bekannten Tatsachen und nach dem Wortlaut
    nicht entschieden ist.

    @key 10002936/p42/abs5/satz1
    @key 10002936/p42/abs5/z2
    @key 10002936/p42/abs5/z3 -/
def regime : Anknuepfung → Lage → Wertung
  | .ereignis, l => nachStichtag l.beginn
  | .verfahren, l => nachStichtag l.anhaengig
  | .beides, l => Wertung.oder (nachStichtag l.beginn) (nachStichtag l.anhaengig)

/-- Ergebnis einer Funktion, die nur die neue Fassung rechnet. -/
inductive Zeitlich (α : Type) where
  /-- Die neue Fassung ist anzuwenden, die Antwort ist `x`. -/
  | geprueft (x : α)
  /-- Die neue Fassung ist nicht anzuwenden; die alte ist nicht modelliert. -/
  | nichtNeueFassung
  /-- Ob die neue Fassung anzuwenden ist, ist offen. -/
  | uebergangOffen
  /-- Die Person ist minderjährig und die §§ 40 ff ändern die Antwort: Die Module für Minderjährige rechnen sie. -/
  | paragraf40ff
  deriving DecidableEq, Repr

/-- Die eine Weiche: Die Antwort `x` gibt es nur, wenn die neue Fassung anzuwenden ist. -/
def anwenden {α : Type} (a : Anknuepfung) (l : Lage) (x : α) : Zeitlich α :=
  match regime a l with
  | .ja => .geprueft x
  | .nein => .nichtNeueFassung
  | .offen => .uebergangOffen

/-- Wie `anwenden`, aber für Stellen, an denen die §§ 40 ff bei Minderjährigen eine andere Antwort verlangen: Ist die neue Fassung
    anzuwenden und die Person nicht volljährig, gibt es `.paragraf40ff`. -/
def anwendenVolljaehrig {α : Type} (a : Anknuepfung) (l : Lage) (volljaehrig : Bool) (x : α) : Zeitlich α :=
  match regime a l with
  | .ja => if volljaehrig = true then .geprueft x else .paragraf40ff
  | .nein => .nichtNeueFassung
  | .offen => .uebergangOffen

/-- § 42 Abs 5 Z 4: Die §§ 39 bis 39f, 40f und 40g sind auf Datenverarbeitungen nach dem 30. Juni 2023 anzuwenden; `verarbeitung` ist der Tag der
    Verarbeitung, `none` heißt unbekannt.

    @key 10002936/p42/abs5/z4 -/
def datenRegime (verarbeitung : Option Datum) : Wertung := nachStichtag verarbeitung

/-- Die Weiche für die Datenverarbeitung: die Antwort `x` nur, wenn die neue Fassung anzuwenden ist. -/
def anwendenDaten {α : Type} (verarbeitung : Option Datum) (x : α) : Zeitlich α :=
  match datenRegime verarbeitung with
  | .ja => .geprueft x
  | .nein => .nichtNeueFassung
  | .offen => .uebergangOffen

/-- § 42 Abs 6: Die in BGBl. I Nr. 77/2023 geänderten Absätze gelten ab dem 14. Juli 2023; `tag` ist der Tag der Verfahrenshandlung oder Datenverarbeitung.

    @key 10002936/p42/abs6 -/
def inKraft2023 (tag : Datum) : Bool := Datum.lt ⟨2023, 7, 13⟩ tag

/-- Eine Lage, in der Unterbringung und Verfahren nach dem Stichtag beginnen (für Beispiele). -/
def neu : Lage := ⟨some ⟨2024, 3, 4⟩, some ⟨2024, 3, 5⟩⟩

/-- § 42 Abs 5 Z 2: Am 30. Juni 2023 begonnen ist noch nicht „nach dem 30. Juni 2023“, am 1. Juli 2023 schon. -/
theorem ubgGeltung_grenztage :
    regime .ereignis ⟨some ⟨2023, 6, 30⟩, none⟩ = .nein ∧ regime .ereignis ⟨some ⟨2023, 7, 1⟩, none⟩ = .ja ∧
    regime .verfahren ⟨none, some ⟨2023, 6, 30⟩⟩ = .nein ∧ regime .verfahren ⟨none, some ⟨2023, 7, 1⟩⟩ = .ja := by
  decide

/-- § 42 Abs 5 Z 2 und Z 3: Für die §§ 13 bis 16 und 36a genügt jede der beiden Anknüpfungen, in beiden Richtungen; liegen beide vor dem
    Stichtag, gilt die alte Fassung; fehlt ein Datum und ist das andere vor dem Stichtag, ist es offen. -/
theorem ubgGeltung_vertretung_gemischt :
    regime .beides ⟨some ⟨2023, 6, 20⟩, some ⟨2023, 7, 3⟩⟩ = .ja ∧ regime .beides ⟨some ⟨2023, 7, 3⟩, some ⟨2023, 6, 20⟩⟩ = .ja ∧
    regime .beides ⟨some ⟨2023, 7, 3⟩, none⟩ = .ja ∧ regime .beides ⟨none, some ⟨2023, 7, 3⟩⟩ = .ja ∧
    regime .beides ⟨some ⟨2023, 6, 20⟩, some ⟨2023, 6, 21⟩⟩ = .nein ∧ regime .beides ⟨some ⟨2023, 6, 20⟩, none⟩ = .offen := by
  decide

/-- Ohne bekanntes Datum gibt es keine Antwort, weder ja noch nein. -/
theorem ubgGeltung_unbekannt_offen (a : Anknuepfung) : regime a ⟨none, none⟩ = .offen := by
  cases a <;> rfl

/-- § 42 Abs 5: Ist die neue Fassung nicht anzuwenden oder ist das offen, kommt die Antwort der neuen Fassung nicht heraus. -/
theorem ubgGeltung_nichtAnwendbar_keine_antwort {α : Type} (a : Anknuepfung) (l : Lage) (x : α) (h : regime a l ≠ .ja) :
    anwenden a l x ≠ .geprueft x := by
  cases hr : regime a l <;> simp_all [anwenden]

/-- §§ 40 ff: Bei Minderjährigen gibt es an diesen Stellen nie die Antwort für Volljährige. -/
theorem ubgGeltung_minderjaehrig_keine_antwort {α : Type} (a : Anknuepfung) (l : Lage) (x y : α) :
    anwendenVolljaehrig a l false x ≠ .geprueft y := by
  cases hr : regime a l <;> simp [anwendenVolljaehrig, hr]

/-- Die drei Ergebnisse der Weiche, je nach Lage. -/
theorem ubgGeltung_weiche_beispiele :
    anwenden .ereignis ⟨some ⟨2023, 7, 1⟩, none⟩ true = .geprueft true ∧
    anwenden .ereignis ⟨some ⟨2023, 6, 30⟩, none⟩ true = .nichtNeueFassung ∧
    anwenden .ereignis ⟨none, none⟩ true = .uebergangOffen ∧
    anwendenVolljaehrig .ereignis neu true true = .geprueft true ∧
    anwendenVolljaehrig .ereignis neu false true = .paragraf40ff ∧
    anwendenVolljaehrig .ereignis ⟨some ⟨2023, 6, 30⟩, none⟩ false true = .nichtNeueFassung ∧
    anwendenVolljaehrig .ereignis ⟨none, none⟩ false true = .uebergangOffen := by
  decide

/-- § 42 Abs 5 Z 4: Verarbeitet am 30. Juni 2023 ist noch nicht „nach dem 30. Juni 2023“, am 1. Juli 2023 schon; unbekannt bleibt offen. -/
theorem ubgGeltung_daten_grenztage :
    datenRegime (some ⟨2023, 6, 30⟩) = .nein ∧ datenRegime (some ⟨2023, 7, 1⟩) = .ja ∧ datenRegime none = .offen ∧
    anwendenDaten (some ⟨2023, 7, 1⟩) true = .geprueft true ∧ anwendenDaten (some ⟨2023, 6, 30⟩) true = .nichtNeueFassung ∧
    anwendenDaten none true = .uebergangOffen := by
  decide

/-- § 42 Abs 6: Am 13. Juli 2023 noch nicht, am 14. Juli 2023 schon in Kraft. -/
theorem ubgGeltung_inKraft2023_grenztage : inKraft2023 ⟨2023, 7, 13⟩ = false ∧ inKraft2023 ⟨2023, 7, 14⟩ = true := by
  decide

/- Die übrigen Übergangsvorschriften des § 42 rechnet dieses Modul nicht.

   @nicht-modelliert 10002936/p42/abs1: Inkrafttreten des Gesetzes 1991, alle Module rechnen nur jüngere Sachverhalte
   @nicht-modelliert 10002936/p42/abs2: Inkrafttreten 1997; für § 44 siehe UbG.Loeschung
   @nicht-modelliert 10002936/p42/abs3/satz1: Inkrafttreten der Novelle 2010
   @nicht-modelliert 10002936/p42/abs3/satz2: Wechsel der Vertretung 2010, abgeschlossener Vorgang
   @nicht-modelliert 10002936/p42/abs3/satz3: Übergang 2010 zu §§ 10 und 17; den Stichtag für § 17 prüft UbG.Verfahren, für § 10 rechnet kein Modul ihn (UbG.Aufnahme prüft kein Datum)
   @nicht-modelliert 10002936/p42/abs3/satz4: Übergang 2010 zur Ausfertigung des Beschlusses
   @nicht-modelliert 10002936/p42/abs3/satz5: Übergang 2010 zum Rekurs, rechnet UbG.Entscheidung
   @nicht-modelliert 10002936/p42/abs3/satz6: Übergang 2010 zur Unzulässigerklärung
   @nicht-modelliert 10002936/p42/abs3/satz7: Übergang 2010 zur Fristenberechnung des § 32
   @nicht-modelliert 10002936/p42/abs4/satz1: Einleitung zum 2. ErwSchG
   @nicht-modelliert 10002936/p42/abs4/z1: Inkrafttreten 2018, alle Module rechnen die heutige Fassung
   @nicht-modelliert 10002936/p42/abs4/z2: Übergang 2018, von Z 2 der Novelle 2022 überholt
   @nicht-modelliert 10002936/p42/abs4/z3: Übergang 2018 zu §§ 12 und 21, von Z 3 der Novelle 2022 überholt
   @nicht-modelliert 10002936/p42/abs4/z4: Übergang 2018 zu § 39a, von Z 4 der Novelle 2022 überholt
   @nicht-modelliert 10002936/p42/abs5/z1/satz1: Inkrafttretensliste, die Anwendung regeln Z 2 bis Z 4
   @nicht-modelliert 10002936/p42/abs5/z1/satz2: Fortsetzung der Inkrafttretensliste
   @nicht-modelliert 10002936/p42/abs5/z1/satz3: Außerkrafttreten der §§ 5, 13 Abs 3, 21 und 25 Abs 3
-/

end AustrianLawLean.UbG.Geltung
