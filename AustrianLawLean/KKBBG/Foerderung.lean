import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# K-KBBG: Förderung von Kindergärten, Kindertagesstätten und Horten (§§ 36 bis 42d)

Wortlaut aus dem RIS, Fassung vom 26. Dezember 2026 (Gesetzesnummer 20000229), CC BY 4.0.

§ 37 Abs 1a, Dokumentnummer LKT40017887:

„Ist ein Kind weniger als 20 Stunden pro Woche in der Kinderbildungs- und -betreuungseinrichtung angemeldet, beträgt die
Höhe des Elternbeitragsersatzes die Hälfte des jeweiligen Betrages nach Abs. 1 lit. a Z 1 oder lit. b Z 1.“

§ 37 Abs 2, Dokumentnummer LKT40017887:

„Bei Anmeldung eines Kindes in eine Gruppe nach dem 15. eines Monats oder bei Abmeldung eines Kindes aus der Gruppe vor dem
15. eines Monats reduziert sich der nach Abs. 1 berechnete Elternbeitragsersatz für diesen Monat um die Hälfte.“

§ 39 Abs 3 in der Fassung ab 1. September 2027, Dokumentnummer LKT40021372:

„Eine Gruppe im Sinne des Abs. 1 liegt vor, wenn mindestens elf Kinder zu Beginn des Kindergartenjahres in der Gruppe betreut
werden. Umfasst die Gruppe zu Beginn des Kindergartenjahres zehn Kinder, ist die Förderung nach Abs. 1 iVm Abs. 2 um ein Drittel
zu kürzen.“

§ 42d Abs 8 Satz 1, Dokumentnummer LKT40019745:

„Die Hortförderung verringert sich für alle Gruppen der Trägerin eines Hortes am gleichen Standort um zwei Zwölftel, wenn die
Trägerin eines Hortes trotz Vorliegen eines Bedarfs während der Hauptferien im Sinne des Kärntner Schulgesetzes nicht
wenigstens eine Hortgruppe führt.“

Fassung: § 36 (`LKT40019739`), § 37 (`LKT40017887`), § 38 (`LKT40019740`), § 39 (`LKT40019741`, ab 1. September 2027
`LKT40021372`), § 40 (`LKT40019742`, ab 1. September 2027 `LKT40021373`), § 41 (`LKT40019743`), § 42b (`LKT40017863`),
§ 42a (`LKT40017893`, ab 1. September 2027 `LKT40021374`), § 42d (`LKT40019745`); Gesetzesnummer 20000229.

## Geltungsbeginn

Der Elternbeitragsersatz (§§ 37, 42b) lautet so seit 1. September 2023 (Art. II Abs. 1 LGBl. Nr. 13/2023). Die §§ 36, 38 bis
42 und 42d in dieser Fassung gelten seit 1. September 2024 (LGBl. Nr. 56/2024); der Zuschuss nach den §§ 38 und 39 wird seit
dem Kalenderjahr 2025 je Kalenderjahr gerechnet (Art. II Abs. 5 LGBl. Nr. 56/2024), davor je Kindergartenjahr und als
Personalkostenzuschuss (Fassung `LKT40017888`, nicht modelliert). Die §§ 39 Abs 3 und 40 Abs 3 treten am 1. September 2027
in Kraft (LGBl. Nr. 54/2026). `elternbeitragsersatz`, `pflichtjahrErsatz`, `zuschussKindergarten`, `zuschussTagesstaette`
und `foerderartAlterserweitert` antworten vor ihrem Beginn mit `none`; die übrigen, auch solche mit `stichtag`, prüfen keinen
Beginn und rechnen nur die Regel der genannten Fassung. Wird kein Antrag nach der neuen Förderung gestellt, wird die alte
Förderung nach Art. II Abs. 13 LGBl. Nr. 13/2023 längstens bis 31. Dezember 2026 weiter gewährt; diese ist nicht modelliert.

Die Beträge der §§ 38 bis 40 sind nach den §§ 38 Abs 2, 39 Abs 2 und 40 Abs 2 jährlich durch Verordnung an den
Verbraucherpreisindex anzupassen. Die Verordnung für 2026 (LGBl. Nr. 22/2026, Gesetzesnummer 20001033) ist mit ihren Beträgen
nicht gelesen. Deshalb sind Grundförderung und Faktor Eingaben; `gesetzlichKindergarten` und `gesetzlichTagesstaette` sind
die Zahlen des Gesetzestexts und **nicht** die Beträge für 2025 oder 2026.

## Rechtsprechung

Abgefragt am 26.12.2026 (Justiz, VwGH, VfGH, LVwG): ‚K-KBBG §36‘ und ‚K-KBBG §37‘ sowie das Suchwort ‚K-KBBG‘ in den Entscheidungstexten, je 0 Treffer. Die Förderung wird im Wege der Privatwirtschaftsverwaltung gewährt
(§ 36 Abs 6, § 42b Abs 3, § 42d Abs 1).

## Lesart

* **Nur öffentliche Einrichtungen.** § 36 Abs 1 fördert „öffentliche Kindergärten oder öffentliche Kindertagesstätten“; private
  Trägerinnen nur, wenn eine Gemeinde sie nach § 19a Abs 2 heranzieht (§ 36 Abs 3). Die Funktionen zu den §§ 36 bis 42a setzen das voraus (§ 42b gilt nach seinem Abs 1 unabhängig von § 36; für Horte steht
  § 42d).

* **Beträge.** Alle Beträge in Cent.
* **Stundengrenzen.** „höchstens sechs Stunden täglich“ und „mehr als sechs Stunden täglich“ sind als eine Tatsache
  (`mehrAlsSechsStunden`) geführt; wie bei ungleich langen Tagen zu zählen ist, sagt das Gesetz nicht.
* **Zehn Kinder und weniger.** § 39 Abs 3 nennt eine Gruppe ab elf Kindern und kürzt bei zehn. Unter zehn Kindern liegt nach
  dem Wortlaut keine Gruppe im Sinne des Abs 1 vor (`none`); die Nachsicht nach § 41 Abs 2 (fünf Kinder) und ihr Verhältnis zu
  § 39 Abs 3 sind nicht entschieden.
* **Rundung.** Das Gesetz sagt nicht, wie ein Drittel oder zwei Zwölftel auf Cent zu runden sind; das Modell rundet den
  Zuschussbetrag bei der Kürzung um ein Drittel ab; beim Ruhen (§ 41 Abs 3a) und bei den zwei Zwölfteln des § 42d Abs 8 wird
  der Abzug abgerundet, der verbleibende Betrag also aufgerundet.
* **Frist 30. Juni und 1. April.** Die Förderung wird privatwirtschaftlich vergeben; die Fristen rechnet das Modell nach der
  zivilrechtlichen Voreinstellung der Bibliothek (`Grundlagen.Fristende.Fristfunktion.zivilrecht`, Verschiebung an freien
  Tagen).
* **§ 39 Abs 3 und § 40 Abs 3 ab 1. September 2027.** Der Zuschuss wird je Kalenderjahr, die Kinderzahl zu Beginn des
  Kindergartenjahres gezählt; das Modell wendet die Regel nach dem Stichtag an. Ob und wie der sinngemäße Verweis des
  § 40 Abs 3 Kindergartengruppen trifft, sagt das Gesetz nicht (`none` unter elf Kindern).
* **Bedarf in den Hauptferien.** § 42d Abs 9 verpflichtet ab 15 Bedarfsmeldungen zu einer Gruppe. Bei weniger Meldungen sagt das
  Gesetz nicht, dass kein Bedarf besteht (`offen`).

## Befunde

* **An der Grenze von 20 Wochenstunden springt der Ersatz** (`sprung_bei_zwanzig_stunden`): Ein Kind mit langen Tagen bringt
  bei 19 Wochenstunden im Kindergarten die Hälfte des Betrags für kurze Tage (59,50 Euro), bei 20 Stunden den vollen Betrag
  für lange Tage (162 Euro). Unter 20 Stunden spielt die Tagesdauer keine Rolle (`unter_zwanzig_ohne_tagesdauer`).
* **Die Zahlen des Gesetzes sind nicht die Beträge des Jahres**, weil die §§ 38 bis 40 die jährliche Anpassung durch Verordnung
  vorsehen (siehe Geltungsbeginn).
* **Der Zuschuss wächst mit der Öffnungszeit nur bis 60 Stunden** (`zuschuss_deckel`, für alle Beträge).

## Nicht modelliert

* § 36 Abs 2 lit c, d, e, f und i (Betrieb nach Gesetz und Bewilligung, gleiche Aufnahmebedingungen, kein Entgelt, Entlohnung,
  Fortbildung) als eigene Prüfungen, § 36 Abs 2a, 3 und 4 (private Trägerinnen, Zählung der Feiertage), Abs 5 (Verordnung).
* § 37 Abs 3 und 4 (Hauptferien, Steuern), § 41 Abs 1 Sätze 2 und 3, Abs 2 Satz 1 und 2, Abs 3 (anteilige Gewährung), Abs 5 (Bonusantrag bis 30. Juni, Auszahlung im September).
* § 42 (besondere Kindergartenförderung: kein Anspruch), § 42c (Art-15a-Mittel).
* § 42d Abs 4, 5, 7, 9 Satz 1 und 3, 10 (Unterlagen, Anzeige, Bedarfserhebung).
* Die Verordnungen zu den Beträgen und die Höhe nach der Kindergartenjahr-Fassung bis 2024.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36 bis 42d K-KBBG (Kärnten): Elternbeitragsersatz, Landeszuschuss, Öffnungszeitenbonus, Hortförderung, Fristen | `sprung_bei_zwanzig_stunden`, `zuschuss_deckel`

namespace AustrianLawLean.KKBBG.Foerderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender)

/-! ## Elternbeitragsersatz (§ 37) -/

/-- Art der Einrichtung. -/
inductive Einrichtung where
  | kindergarten
  | kindertagesstaette
  deriving DecidableEq, Repr

/-- § 37 Abs 2: Fällt der Monat unter die Hälfteregel? `anmeldung` und `abmeldung` sind der Monatstag, wenn in diesem Monat an-
oder abgemeldet wird, sonst `none`. „nach dem 15.“ und „vor dem 15.“: der 15. selbst kürzt nicht. -/
def halberMonat (anmeldung abmeldung : Option Nat) : Bool :=
  anmeldung.any (15 < ·) || abmeldung.any (· < 15)

/-- § 37 Abs 1 und 1a: Monatsbetrag in Cent ohne die Kürzung des Abs 2. -/
def monatsbetrag (e : Einrichtung) (wochenStunden : Nat) (mehrAlsSechsStunden : Bool) : Nat :=
  let kurz := match e with | .kindergarten => 11900 | .kindertagesstaette => 17900
  let lang := match e with | .kindergarten => 16200 | .kindertagesstaette => 27200
  if wochenStunden < 20 then kurz / 2
  else if mehrAlsSechsStunden then lang else kurz

/-- Erster Tag der Fassung der §§ 37 und 42b. -/
def beginnElternbeitrag : Datum := ⟨2023, 9, 1⟩

/-- § 37 Abs 1 bis 2: Elternbeitragsersatz je angemeldetem Kind für den Monat, in dem `stichtag` liegt; `none` vor dem
1. September 2023. -/
def elternbeitragsersatz (stichtag : Datum) (e : Einrichtung) (wochenStunden : Nat) (mehrAlsSechsStunden halb : Bool) :
    Option Nat :=
  if Datum.lt stichtag beginnElternbeitrag then none
  else
    let b := monatsbetrag e wochenStunden mehrAlsSechsStunden
    some (if halb then b / 2 else b)

/-- § 37 Abs 1: die vier vollen Beträge und die beiden halben, an der Grenze von 20 Stunden. -/
theorem monatsbetrag_tabelle :
    monatsbetrag .kindergarten 20 false = 11900 ∧ monatsbetrag .kindergarten 20 true = 16200 ∧
      monatsbetrag .kindertagesstaette 20 false = 17900 ∧ monatsbetrag .kindertagesstaette 20 true = 27200 ∧
      monatsbetrag .kindergarten 19 false = 5950 ∧ monatsbetrag .kindertagesstaette 19 false = 8950 := by
  decide

/-- Unter 20 Wochenstunden hängt der Betrag nicht davon ab, wie lang die Tage sind (§ 37 Abs 1a). -/
theorem unter_zwanzig_ohne_tagesdauer (e : Einrichtung) (s : Nat) (h : s < 20) (a b : Bool) :
    monatsbetrag e s a = monatsbetrag e s b := by
  simp [monatsbetrag, h]

example : monatsbetrag .kindergarten 12 true = monatsbetrag .kindergarten 12 false := by decide

/-- Sprung bei 20 Wochenstunden für ein Kind mit langen Tagen. -/
theorem sprung_bei_zwanzig_stunden :
    monatsbetrag .kindergarten 19 true = 5950 ∧ monatsbetrag .kindergarten 20 true = 16200 := by
  decide

/-- § 37 Abs 2: Anmeldung am 16. oder Abmeldung am 14. kürzt, Anmeldung oder Abmeldung am 15. nicht. -/
theorem halberMonat_grenzen :
    halberMonat (some 16) none = true ∧ halberMonat (some 15) none = false ∧
      halberMonat none (some 14) = true ∧ halberMonat none (some 15) = false ∧ halberMonat none none = false := by
  decide

/-- Beispiele zum Beginn und zur Halbierung: am 31. August 2023 keine Antwort, am 1. September der halbe Kindergartenbetrag
bei Anmeldung nach dem 15. -/
theorem elternbeitragsersatz_beispiele :
    elternbeitragsersatz ⟨2023, 8, 31⟩ .kindergarten 25 false false = none ∧
      elternbeitragsersatz ⟨2023, 9, 1⟩ .kindergarten 25 false false = some 11900 ∧
      elternbeitragsersatz ⟨2027, 2, 1⟩ .kindergarten 25 false (halberMonat (some 20) none) = some 5950 := by
  decide

/-! ## Elternbeitragsersatz im verpflichtenden Kindergartenjahr (§ 42b) -/

/-- § 42b Abs 1 und 4: 85 Euro je angemeldetem Kind und Monat, „bis zu einem Ausmaß von 20 Stunden pro Woche“, höchstens
zwölf Monate, nur wenn keine Förderung nach § 37 bezogen wird; die Hälfteregel des § 37 Abs 2 gilt sinngemäß.
`bisherigeMonate` zählt die schon geleisteten Monate. Die Stunden über 20 sind keine Eingabe: Die Funktion gibt den Betrag
für den Besuch bis zu diesem Ausmaß. -/
def pflichtjahrErsatz (stichtag : Datum) (imPflichtjahr foerderungNach37 : Bool) (bisherigeMonate : Nat) (halb : Bool) :
    Option Nat :=
  if Datum.lt stichtag beginnElternbeitrag then none
  else if !imPflichtjahr || foerderungNach37 || decide (12 ≤ bisherigeMonate) then some 0
  else some (if halb then 4250 else 8500)

/-- § 42b: 85 Euro im zwölften Monat, im dreizehnten nichts; neben § 37 nichts; außerhalb des Pflichtjahrs nichts nach § 42b. -/
theorem pflichtjahrErsatz_grenzen :
    pflichtjahrErsatz ⟨2027, 1, 1⟩ true false 11 false = some 8500 ∧
      pflichtjahrErsatz ⟨2027, 1, 1⟩ true false 12 false = some 0 ∧
      pflichtjahrErsatz ⟨2027, 1, 1⟩ true true 0 false = some 0 ∧
      pflichtjahrErsatz ⟨2027, 1, 1⟩ false false 0 false = some 0 ∧
      pflichtjahrErsatz ⟨2027, 1, 1⟩ true false 0 true = some 4250 := by
  decide

/-! ## Voraussetzungen der Förderung (§ 36 Abs 2 lit a, b, g, h und j) -/

/-- Art der Gruppe für die Mindestzahl. -/
inductive Gruppe where
  | kindergarten
  | tagesstaette
  | foerderkindergarten
  deriving DecidableEq, Repr

/-- § 36 Abs 2 lit a und b: Mindestzahl der betreuten Kinder. -/
def mindestKinder : Gruppe → Nat
  | .kindergarten => 13
  | .tagesstaette => 10
  | .foerderkindergarten => 8

/-- § 36 Abs 2 lit a und b: die Mindestzahl ist erreicht. -/
def kinderzahlGenuegt (g : Gruppe) (kinder : Nat) : Bool := decide (mindestKinder g ≤ kinder)

theorem kinderzahl_grenzen :
    kinderzahlGenuegt .kindergarten 13 = true ∧ kinderzahlGenuegt .kindergarten 12 = false ∧
      kinderzahlGenuegt .tagesstaette 10 = true ∧ kinderzahlGenuegt .tagesstaette 9 = false ∧
      kinderzahlGenuegt .foerderkindergarten 8 = true ∧ kinderzahlGenuegt .foerderkindergarten 7 = false := by
  decide

/-- § 36 Abs 2 lit j: Tatsachen zu den Öffnungszeiten einer Gruppe. -/
structure Oeffnung where
  /-- Angebotene Öffnungszeit je Woche, Montag bis Freitag, in Stunden. -/
  wochenStunden : Nat
  /-- Kürzeste tägliche Öffnungszeit der fünf Tage in Stunden. -/
  kuerzesterTagStunden : Nat
  /-- Die Gruppe hat länger als bis 13 Uhr oder mehr als sechs Stunden am Tag geöffnet. -/
  langeTage : Bool
  /-- Es wird täglich ein Mittagessen angeboten. -/
  mittagessen : Bool
  /-- Bildungs- und Betreuungsangebot in Wochen je Kindergartenjahr. -/
  wochenImJahr : Nat

/-- § 36 Abs 2 lit j Z 1 bis 3. -/
def oeffnungGenuegt (o : Oeffnung) : Bool :=
  decide (25 ≤ o.wochenStunden) && decide (5 ≤ o.kuerzesterTagStunden) && (!o.langeTage || o.mittagessen) &&
    decide (42 ≤ o.wochenImJahr)

/-- Die Grenzen der lit j: 25 Stunden, fünf Stunden am Tag, Mittagessen bei langen Tagen, 42 Wochen. -/
theorem oeffnung_grenzen_kkbbg :
    oeffnungGenuegt ⟨25, 5, false, false, 42⟩ = true ∧ oeffnungGenuegt ⟨24, 5, false, false, 42⟩ = false ∧
      oeffnungGenuegt ⟨25, 4, false, false, 42⟩ = false ∧ oeffnungGenuegt ⟨25, 5, false, false, 41⟩ = false ∧
      oeffnungGenuegt ⟨40, 7, true, false, 42⟩ = false ∧ oeffnungGenuegt ⟨40, 7, true, true, 42⟩ = true := by
  decide

/-- § 36 Abs 2 lit g: Mindestzeit für die mittelbare pädagogische Tätigkeit in Minuten je Woche für die gruppenführende
Elementarpädagogin. Im Kindergarten (auch Förderkindergarten, § 1 Abs 2 lit b) bei Teilzeit zumindest die Hälfte („zumindest 2,5 Stunden“); für die Kindertagesstätte
nennt der Text nur eine Zahl. -/
def mittelbareMinuten (g : Gruppe) (teilzeit : Bool) : Nat :=
  match g with
  | .kindergarten | .foerderkindergarten => if teilzeit then 150 else 300
  | .tagesstaette => 150

theorem mittelbare_beispiele :
    mittelbareMinuten .kindergarten false = 300 ∧ mittelbareMinuten .kindergarten true = 150 ∧
      mittelbareMinuten .tagesstaette false = 150 ∧ mittelbareMinuten .foerderkindergarten false = 300 := by
  decide

/-- § 36 Abs 2 lit h: Freistellung der Leiterin, „der auch Aufgaben nach § 11 Abs. 1 zweiter und dritter Satz obliegen“, in
Minuten je Woche nach der Zahl der Gruppen (`mitGruppenaufgaben`; § 13 Abs 1 weist diese Aufgaben in Einrichtungen bis fünf
Gruppen zu, bei sechs oder mehr ist die Eingabe zu prüfen). `none` ohne Gruppe oder ohne diese Aufgaben: lit h regelt nichts. -/
def freistellungMinuten (gruppen : Nat) (mitGruppenaufgaben : Bool) : Option Nat :=
  if gruppen = 0 || !mitGruppenaufgaben then none
  else if gruppen ≤ 2 then some 120 else if gruppen ≤ 5 then some 300 else some 600

/-- § 36 Abs 2 lit h: der Vertretung gebührt bis zu einem Monat Vertretungszeit das halbe, darüber das ganze Ausmaß. -/
def vertretungMinuten (gruppen : Nat) (mitGruppenaufgaben laengerAlsEinMonat : Bool) : Option Nat :=
  (freistellungMinuten gruppen mitGruppenaufgaben).map fun m => if laengerAlsEinMonat then m else m / 2

theorem freistellung_grenzen_kkbbg :
    freistellungMinuten 2 true = some 120 ∧ freistellungMinuten 3 true = some 300 ∧ freistellungMinuten 5 true = some 300 ∧
      freistellungMinuten 6 true = some 600 ∧ freistellungMinuten 0 true = none ∧ freistellungMinuten 3 false = none ∧
      vertretungMinuten 4 true false = some 150 ∧ vertretungMinuten 4 true true = some 300 := by
  decide

/-- § 41 Abs 2 Satz 3: Darf das Land für zwei Jahre von der Mindestzahl absehen? Verlangt ist eine mindestens dreijährige
Förderung, die vorhersehbare Behebung des Mangels (Wertung) und die kleinere Mindestzahl (10 im Kindergarten, sonst 5).
`ja` heißt: das Absehen ist erlaubt, nicht dass es geschehen muss. -/
def nachsichtErlaubt (g : Gruppe) (foerderJahre kinder : Nat) (behebungVorhersehbar : Wertung) : Wertung :=
  if foerderJahre < 3 then .nein
  else if kinder < (match g with | .kindergarten => 10 | _ => 5) then .nein
  else behebungVorhersehbar

theorem nachsicht_grenzen :
    nachsichtErlaubt .kindergarten 3 10 .ja = .ja ∧ nachsichtErlaubt .kindergarten 2 12 .ja = .nein ∧
      nachsichtErlaubt .kindergarten 3 9 .ja = .nein ∧ nachsichtErlaubt .tagesstaette 3 5 .ja = .ja ∧
      nachsichtErlaubt .foerderkindergarten 4 4 .ja = .nein ∧ nachsichtErlaubt .kindergarten 3 11 .offen = .offen := by
  decide

/-! ## Landeszuschuss (§§ 38, 39) und Öffnungszeitenbonus (§ 40) -/

/-- Grundförderung und Faktor je Wochenstunde in Cent. -/
structure Satz where
  grund : Nat
  faktor : Nat

/-- § 38 Abs 1: die Zahlen des Gesetzestexts für Kindergärten (nicht die angepassten Jahresbeträge). -/
def gesetzlichKindergarten : Satz := ⟨4200000, 33000⟩

/-- § 39 Abs 1: die Zahlen des Gesetzestexts für Kindertagesstätten. -/
def gesetzlichTagesstaette : Satz := ⟨6000000, 164000⟩

/-- §§ 38 Abs 1 und 39 Abs 1: Grundförderung plus Wochenöffnungsstunden, höchstens 60, mal Faktor. -/
def grundbetrag (s : Satz) (wochenStunden : Nat) : Nat := s.grund + min wochenStunden 60 * s.faktor

/-- § 38: Zuschuss je Kindergartengruppe und Kalenderjahr ab 2025; mit Genehmigung nach § 10 Abs 5 um die Hälfte erhöht
(Abs 3). `none` vor 2025 (andere Fassung). -/
def zuschussKindergarten (kalenderjahr : Nat) (s : Satz) (wochenStunden : Nat) (genehmigungNach10Abs5 : Bool) : Option Nat :=
  if kalenderjahr < 2025 then none
  else
    let b := grundbetrag s wochenStunden
    some (if genehmigungNach10Abs5 then b + b / 2 else b)

/-- § 39: Zuschuss je Gruppe in Kindertagesstätten und Kalenderjahr, ohne die Kinderzahl des Abs 3. -/
def zuschussTagesstaette (kalenderjahr : Nat) (s : Satz) (wochenStunden : Nat) : Option Nat :=
  if kalenderjahr < 2025 then none else some (grundbetrag s wochenStunden)

/-- § 39 Abs 3 (ab 1. September 2027): Der Betrag nach der Kinderzahl zu Beginn des Kindergartenjahres. Ab elf Kindern voll,
bei zehn um ein Drittel gekürzt, darunter liegt keine Gruppe vor (`none`). Vor dem 1. September 2027 gibt es Abs 3 nicht und
der Betrag bleibt. -/
def nachKinderzahl (stichtag : Datum) (kinder betrag : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2027, 9, 1⟩ then some betrag
  else if 11 ≤ kinder then some betrag
  else if kinder = 10 then some (betrag * 2 / 3)
  else none

/-- § 40 Abs 1: Zahl der Wochen, für die ein Bonus geleistet wird: die Wochen über 42, höchstens acht. -/
def bonusWochen (offeneWochen : Nat) : Nat := min (offeneWochen - 42) 8

/-- § 40 Abs 1 lit a und b: Bonus für die weiteren Wochen; `faktorCent` ist der Multiplikator (im Gesetzestext 38 Euro für
Kindergärten, 58 Euro für Kindertagesstätten, jährlich anzupassen). -/
def bonus (offeneWochen wochenStunden faktorCent : Nat) : Nat :=
  bonusWochen offeneWochen * (min wochenStunden 60 * faktorCent)

theorem grundbetrag_beispiele_kkbbg :
    grundbetrag gesetzlichKindergarten 40 = 5520000 ∧ grundbetrag gesetzlichTagesstaette 40 = 12560000 ∧
      zuschussKindergarten 2025 gesetzlichKindergarten 40 true = some 8280000 ∧
      zuschussKindergarten 2024 gesetzlichKindergarten 40 false = none := by
  decide

/-- Über 60 Wochenstunden wächst der Zuschuss nicht, für jeden Satz (§§ 38 Abs 1 lit b, 39 Abs 1 lit b). -/
theorem zuschuss_deckel (s : Satz) (h : Nat) (hh : 60 ≤ h) : grundbetrag s h = grundbetrag s 60 := by
  simp [grundbetrag, Nat.min_eq_right hh]

example : grundbetrag gesetzlichKindergarten 70 = grundbetrag gesetzlichKindergarten 60 := by decide

/-- Der Bonus beginnt mit der 43. Woche und endet mit der 50. (§ 40 Abs 1), für jede Zahl von Stunden und jeden Faktor. -/
theorem bonus_grenzen (h f : Nat) :
    bonus 42 h f = 0 ∧ bonus 43 h f = min h 60 * f ∧ bonus 50 h f = 8 * (min h 60 * f) ∧ bonus 52 h f = bonus 50 h f := by
  simp [bonus, bonusWochen]

example : bonus 45 40 3800 = 456000 ∧ bonus 45 40 5800 = 696000 := by decide

/-- § 39 Abs 3: am 31. August 2027 ohne Kürzung, ab 1. September bei zehn Kindern zwei Drittel, bei neun keine Gruppe. -/
theorem nachKinderzahl_grenzen :
    nachKinderzahl ⟨2027, 8, 31⟩ 9 9000 = some 9000 ∧ nachKinderzahl ⟨2027, 9, 1⟩ 11 9000 = some 9000 ∧
      nachKinderzahl ⟨2027, 9, 1⟩ 10 9000 = some 6000 ∧ nachKinderzahl ⟨2027, 9, 1⟩ 9 9000 = none := by
  decide

/-! ## Alterserweiterte Kindergruppen (§ 42a) -/

/-- Kindergartenjahr eines Tages, als Jahr seines Beginns (§ 15 Abs 1: Beginn am 1. September). -/
def kindergartenjahr (d : Datum) : Nat := if 9 ≤ d.monat then d.jahr else d.jahr - 1

/-- Die Gruppenformen des § 1 Abs 2 lit f: Z 1 ab Vollendung des ersten Lebensjahres bis zum Schuleintritt, Z 2 ab dem
vollendeten dritten Lebensjahr bis zum Ende der Schulpflicht. -/
inductive Alterserweitert where
  | z1
  | z2
  deriving DecidableEq, Repr

/-- § 42a lit a und b: Wie welche Einrichtung wird die Gruppe gefördert? Bis 31. August 2027 die Z 1 wie eine
Kindertagesstätte, die Z 2 wie ein Kindergarten. Ab 1. September 2027 gilt die Z 1 nur dann als Kindertagesstätte, wenn zu
Beginn des Kindergartenjahres mindestens drei Kinder unter drei Jahren die Gruppe besuchen und mindestens 15 Kinder betreut
werden; sonst wie ein Kindergarten. `none` vor dem 1. September 2024. -/
def foerderartAlterserweitert (stichtag : Datum) (g : Alterserweitert) (unterDrei kinder : Nat) : Option Einrichtung :=
  if Datum.lt stichtag ⟨2024, 9, 1⟩ then none
  else some (match g with
    | .z2 => .kindergarten
    | .z1 =>
        if Datum.lt stichtag ⟨2027, 9, 1⟩ then .kindertagesstaette
        else if 3 ≤ unterDrei ∧ 15 ≤ kinder then .kindertagesstaette
        else .kindergarten)

/-- § 42a lit a: Ab wann wird für ein Kind in einer Z-1-Gruppe, die wie eine Kindertagesstätte gefördert wird, der
Elternbeitragsersatz nach dem Kindergartensatz (§ 37 Abs 1 lit a) geleistet? Bis 31. August 2027 „ab dem dem dritten
Geburtstag des Kindes folgenden Kindergartenjahr“, ab 1. September 2027 „ab dem dem dritten Geburtstag des Kindes folgenden
Monatsersten“. `dritterGeburtstag` ist Eingabe. -/
def kindergartensatzAb (stichtag dritterGeburtstag : Datum) : Bool :=
  if Datum.lt stichtag ⟨2027, 9, 1⟩ then decide (kindergartenjahr dritterGeburtstag < kindergartenjahr stichtag)
  else Datum.le
    (if dritterGeburtstag.monat = 12 then ⟨dritterGeburtstag.jahr + 1, 1, 1⟩
     else ⟨dritterGeburtstag.jahr, dritterGeburtstag.monat + 1, 1⟩) stichtag

/-- Beide Fassungen an der Grenze: dritter Geburtstag 10. Oktober 2026 bzw. 2027. -/
theorem alterserweitert_grenzen :
    foerderartAlterserweitert ⟨2027, 8, 31⟩ .z1 0 10 = some .kindertagesstaette ∧
      foerderartAlterserweitert ⟨2027, 9, 1⟩ .z1 2 15 = some .kindergarten ∧
      foerderartAlterserweitert ⟨2027, 9, 1⟩ .z1 3 14 = some .kindergarten ∧
      foerderartAlterserweitert ⟨2027, 9, 1⟩ .z1 3 15 = some .kindertagesstaette ∧
      foerderartAlterserweitert ⟨2027, 1, 1⟩ .z2 0 20 = some .kindergarten ∧
      foerderartAlterserweitert ⟨2024, 8, 31⟩ .z1 3 15 = none ∧
      kindergartensatzAb ⟨2027, 8, 31⟩ ⟨2026, 10, 10⟩ = false ∧
      kindergartensatzAb ⟨2027, 9, 1⟩ ⟨2026, 10, 10⟩ = true ∧
      kindergartensatzAb ⟨2027, 10, 31⟩ ⟨2027, 10, 10⟩ = false ∧
      kindergartensatzAb ⟨2027, 11, 1⟩ ⟨2027, 10, 10⟩ = true ∧
      kindergartensatzAb ⟨2027, 10, 31⟩ ⟨2027, 10, 1⟩ = false ∧ kindergartensatzAb ⟨2027, 11, 1⟩ ⟨2027, 10, 1⟩ = true := by
  decide

/-- § 40 Abs 3 mit § 39 Abs 3 (ab 1. September 2027): der Bonus nach der Kinderzahl. Für Kindertagesstätten wie der Zuschuss;
für Kindergartengruppen sagt der sinngemäße Verweis nichts Bestimmtes (`none` unter elf Kindern). -/
def bonusNachKinderzahl (stichtag : Datum) (e : Einrichtung) (kinder betrag : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2027, 9, 1⟩ then some betrag
  else match e with
    | .kindertagesstaette => nachKinderzahl stichtag kinder betrag
    | .kindergarten => if 11 ≤ kinder then some betrag else none

/-- Zehn Kinder in der Kindertagesstätte: ab September 2027 zwei Drittel, davor voll. -/
theorem bonusNachKinderzahl_grenzen :
    bonusNachKinderzahl ⟨2027, 8, 31⟩ .kindertagesstaette 10 9000 = some 9000 ∧
      bonusNachKinderzahl ⟨2027, 9, 1⟩ .kindertagesstaette 10 9000 = some 6000 ∧
      bonusNachKinderzahl ⟨2027, 9, 1⟩ .kindertagesstaette 9 9000 = none ∧
      bonusNachKinderzahl ⟨2027, 9, 1⟩ .kindergarten 11 9000 = some 9000 ∧
      bonusNachKinderzahl ⟨2027, 9, 1⟩ .kindergarten 10 9000 = none := by
  decide

/-! ## Auszahlung, Ruhen und Anträge (§ 41) -/

/-- § 41 Abs 4: die monatliche Zahlung: Elternbeitragsersatz und ein Zwölftel des Zuschusses. -/
def monatlich (ersatzCent zuschussCent : Nat) : Nat := ersatzCent + zuschussCent / 12

/-- § 41 Abs 3a: Ist die Frist nach § 18 Abs 4 letzter Satz ohne Behebung verstrichen, ruht der Zuschuss nach den §§ 38 oder 39
zur Hälfte. -/
def nachRuhen (zuschussCent : Nat) (fristOhneBehebungVerstrichen : Bool) : Nat :=
  if fristOhneBehebungVerstrichen then zuschussCent - zuschussCent / 2 else zuschussCent

theorem zahlung_beispiele_kkbbg :
    monatlich 11900 5520000 = 471900 ∧ nachRuhen 5520000 true = 2760000 ∧ nachRuhen 5520000 false = 5520000 := by
  decide

/-- § 41 Abs 1: Antrag „bis spätestens 30. Juni für das folgende Kalenderjahr“; `jahr` ist das geförderte Jahr. Für Jahre bis 2025 gilt die Fassung nicht oder mit Übergang (Art. II Abs. 5 LGBl. Nr. 56/2024):
`offen`. -/
def antragRechtzeitig (jahr : Nat) (antrag : Datum) : Wertung :=
  if jahr ≤ 2025 ∨ antrag.jahr < 2000 then .offen
  else (Fristfunktion.zivilrecht.ende (argKalender .offen) (Datum.toTag ⟨jahr - 1, 6, 30⟩)).rechtzeitig antrag.toTag

/-- 30. Juni 2027 ist ein Mittwoch: am selben Tag rechtzeitig, am 1. Juli nicht. -/
theorem antrag_grenzen_kkbbg :
    antragRechtzeitig 2028 ⟨2027, 6, 30⟩ = .ja ∧ antragRechtzeitig 2028 ⟨2027, 7, 1⟩ = .nein := by
  decide

/-! ## Hortförderung (§ 42d) -/

/-- § 42d Abs 2: Mindestzahl je Gruppe (15 im Hort, 6 im Förderhort). Notwendige Voraussetzung,
kein Anspruch: Die Förderung „kann“ geleistet werden. -/
def hortGruppeGenuegt (foerderhort : Bool) (kinder : Nat) : Bool :=
  decide ((if foerderhort then 6 else 15) ≤ kinder)

/-- § 42d Abs 3: Jahresbetrag für die Gruppe Nummer `nummer` (ab 1) in Cent. -/
def hortGruppenBetrag (nummer : Nat) : Nat := if nummer ≤ 2 then 2752204 else 1962442

/-- § 42d Abs 3: Summe für `gruppen` Gruppen. Höchstbetrag nach dem Gesetz, kein Anspruch:
Die Förderung „kann“ nach Abs 2 geleistet werden. -/
def hortSumme : Nat → Nat
  | 0 => 0
  | n + 1 => hortSumme n + hortGruppenBetrag (n + 1)

/-- § 42d Abs 6 zweiter Satz und Abs 8: die Teilbeträge am 1. Juli und am 1. Dezember. Wird trotz Bedarfs in den Hauptferien
keine Gruppe geführt, wird um zwei Zwölftel gekürzt, und zwar beim zweiten Teilbetrag. -/
def hortTeilbetraege (summe : Nat) (bedarfNichtGedeckt : Bool) : Nat × Nat :=
  let erster := summe / 2
  let zweiter := summe - erster
  (erster, if bedarfNichtGedeckt then zweiter - summe * 2 / 12 else zweiter)

/-- § 42d Abs 8 und 9: Ist die Kürzung anzuwenden? `ja`, wenn mindestens 15 Bedarfsmeldungen vorliegen und keine Gruppe in den
Hauptferien geführt wird; `nein`, wenn eine geführt wird; sonst `offen`. -/
def kuerzungAnzuwenden (bedarfsmeldungen : Nat) (gruppeInFerien : Bool) : Wertung :=
  if gruppeInFerien then .nein else if 15 ≤ bedarfsmeldungen then .ja else .offen

/-- § 42d Abs 6 Satz 1: Antrag bis spätestens 1. April des Jahres. -/
def hortAntragRechtzeitig (jahr : Nat) (antrag : Datum) : Wertung :=
  if jahr < 2000 ∨ antrag.jahr < 2000 then .offen
  else (Fristfunktion.zivilrecht.ende (argKalender .offen) (Datum.toTag ⟨jahr, 4, 1⟩)).rechtzeitig antrag.toTag

theorem hort_beispiele :
    hortSumme 2 = 5504408 ∧ hortSumme 3 = 7466850 ∧ hortGruppeGenuegt false 15 = true ∧
      hortGruppeGenuegt false 14 = false ∧ hortGruppeGenuegt true 6 = true ∧ hortGruppeGenuegt true 5 = false ∧
      hortTeilbetraege 5504408 false = (2752204, 2752204) ∧ hortTeilbetraege 5504408 true = (2752204, 1834803) ∧
      kuerzungAnzuwenden 15 false = .ja ∧ kuerzungAnzuwenden 14 false = .offen ∧ kuerzungAnzuwenden 20 true = .nein := by
  decide

/-- § 42d Abs 3: Ab der dritten Gruppe bringt jede weitere Gruppe den kleineren Betrag. -/
theorem hort_weitere_gruppe (n : Nat) (h : 2 ≤ n) : hortSumme (n + 1) = hortSumme n + 1962442 := by
  have h' : ¬ n + 1 ≤ 2 := by omega
  simp [hortSumme, hortGruppenBetrag, h']

example : hortSumme 4 = hortSumme 3 + 1962442 := by decide

/-- § 42d Abs 6: Der 1. April 2027 ist ein Donnerstag. -/
theorem hort_antrag_grenzen :
    hortAntragRechtzeitig 2027 ⟨2027, 4, 1⟩ = .ja ∧ hortAntragRechtzeitig 2027 ⟨2027, 4, 2⟩ = .nein := by
  decide

end AustrianLawLean.KKBBG.Foerderung
