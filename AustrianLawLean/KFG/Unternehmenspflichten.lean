import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KFG.VorDerFahrt

/-!
# Firmenfahrzeuge: Ausrüstung, Schutzkleidung, Busprüfung, Risikoeinstufung (§ 103 Abs 1 Z 2, Abs 3, 5a, 7, § 103c KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 103 (`NOR40253991`), § 103c (`NOR40279596`).

* **Jeder Halter:** Verbandzeug, Pannendreieck, Warntafel und Unterlegkeile muss der Zulassungsbesitzer bereitstellen, nicht nur Unternehmen. Die Warnweste nennt das Gesetz bei ihm nicht.
* **Arbeitgeber:** Er gibt dem Lenker Schutzkleidung gegen Kälte und Regen, bei schweren Lastwagen und Bussen auch Warnkleidung und am Motorrad einen Helm. Er darf den Lenker nicht so belasten, dass sicheres Fahren unmöglich wird.
* **Busse:** Bremsen, Lenkung und Reifen sind jedes halbe Jahr zu prüfen, mit einem Monat Spielraum in beide Richtungen.
* **Risikoeinstufung:** Verkehrsunternehmen mit vielen oder schweren Verstößen werden strenger und häufiger geprüft. Auf Anfrage erfährt ein Unternehmen seine Einstufung.
* **Seit wann:** § 103 gilt in dieser Fassung seit 1. März 2024, § 103c seit 30. Juli 2026. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 beim VwGH (nur Rechtssätze): `KFG 1967 §103 Abs3` 2 Treffer, beide zu einem anderen Thema, `§103c` keine. Zu § 103 Abs 1 Z 2 nur über `§102 Abs10`.

* **VwGH Ra 2020/02/0191, 24. 6. 2021** (Rechtssatz `JWR_2020020191_20210624L01`): Verbandzeug muss der Zulassungsbesitzer »für Fahrten« bereitstellen. Die Pflicht kann daher »nicht uneingeschränkt gesehen werden«. Der Einwand, ein nicht mehr fahrbereites Auto sei nur zur Begutachtung auf Privatgrund übergeben worden, ist »geeignet«, den Vorwurf zu entkräften. Ob es so war, hatte das Verwaltungsgericht nicht festgestellt.

## Befunde

* **Warnweste:** Der Lenker muss sie mitführen (§ 102 Abs 10), der Zulassungsbesitzer muss sie nach § 103 Abs 1 Z 2 nicht bereitstellen (`warnweste_nicht_vom_halter`). Er muss aber nach Z 1 für ein vorschriftsmäßiges Fahrzeug sorgen. Ob das die Weste umfasst, ist hier nicht entschieden.

## Zweifel

* **Zu viel Arbeit für den Lenker:** Wann sicheres Lenken nicht mehr möglich ist, sagt Abs 3 nicht. Die Lenk- und Ruhezeiten sind nicht geprüft.

## Nicht modelliert

* @nicht-modelliert 10011384/p103/abs3/satz1: allgemeiner Schutz von Leben und Gesundheit.
* @nicht-modelliert 10011384/p103/abs3/satz3: Überlastung des Lenkers.
* @nicht-modelliert 10011384/p103/abs3/satz4: Abs 3a und 3b sind aufgehoben.
* @nicht-modelliert 10011384/p103/abs5a/satz5: Abs 6 ist aufgehoben.
* @nicht-modelliert 10011384/p103/abs7: Unterlagen für Statistiken.
* @nicht-modelliert 10011384/p103c/abs3: Anwendung im Verkehrsunternehmensregister.
* @nicht-modelliert 10011384/p103c/abs4: Berechnung der Einstufung.
* @nicht-modelliert 10011384/p103c/abs5: Eintragen der Verstöße.
* @nicht-modelliert 10011384/p103c/abs6: Daten der Arbeitsinspektion.
* @nicht-modelliert 10011384/p103c/abs7: Abfrage der Einstufung.
* Winterreifen und Schneeketten bereitstellen: `KFG.Zulassungsbesitzer`. Fahrtschreiber: `KFG.Fahrtschreiber`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 103 Abs 1 Z 2, Abs 3, 5a, § 103c KFG: was der Zulassungsbesitzer bereitstellt, Schutzkleidung vom Arbeitgeber, halbjährliche Busprüfung, Risikoeinstufung | `warnweste_nicht_vom_halter`, `dienstgeber_schutzkleidung`, `bus_halbjahrespruefung`

namespace AustrianLawLean.KFG.Unternehmenspflichten

open AustrianLawLean.Grundlagen (Datum)
open VorDerFahrt (Gegenstand)

/-- § 103 Abs 1 Z 2 lit a, b und d: Was muss der Zulassungsbesitzer für Fahrten bereitstellen? `gesamtgewicht`: höchstes zulässiges in Kilogramm. `pkw`: Klasse M1. `schwereAnhaenger`: Zahl der Anhänger, die keine leichten sind.
    * @key 10011384/p103/abs1/z2/satz1
    * @key 10011384/p103/abs1/z2/lita
    * @key 10011384/p103/abs1/z2/litb
    * @key 10011384/p103/abs1/z2/litd
    * @key 10011384/p103/abs1/z2/s1 -/
def bereitstellen (fuerFahrt mehrspurig pkw : Bool) (gesamtgewicht schwereAnhaenger : Nat) : List Gegenstand :=
  if !fuerFahrt then [] else
  [.verbandzeug] ++ (if mehrspurig then [.warneinrichtung] else []) ++ List.replicate ((if 3500 < gesamtgewicht ∧ pkw = false then 1 else 0) + schwereAnhaenger) .unterlegkeil

/-- § 103 Abs 1 Z 2 lit c: Muss er die Warntafel bereitstellen? Genau dann, wenn der Lenker sie nach § 102 Abs 10a bis 10c braucht.
    * @key 10011384/p103/abs1/z2/litc -/
def warntafelBereitstellen (fuerFahrt : Bool) (f : VorDerFahrt.Lastfahrzeug) (gesamtgewicht : Nat) (a : Option VorDerFahrt.Ausnahme) (gleichwertig : Bool) : Bool := fuerFahrt && VorDerFahrt.warntafel f gesamtgewicht a gleichwertig

/-- Was der Lenker von seinem Arbeitgeber bekommt. -/
inductive Kleidung where
  | kaelteUndRegenschutz
  | warnkleidung
  | helm
  deriving DecidableEq, Repr

/-- § 103 Abs 3 Satz 2: Was muss der Zulassungsbesitzer als Arbeitgeber dem Lenker geben? `schwer`: Lastwagen, Sattelzugfahrzeug oder Bus mit mehr als 3.500 kg höchstem Gesamtgewicht. `stadtlinie`: innerstädtischer Linienverkehr. `helmpflicht`: Das Fahrzeug fällt unter die Helmpflicht. Dann bekommt auch einen Helm, wer im Interesse des Betriebs mitfährt.
    * @key 10011384/p103/abs3/satz2 -/
def schutzkleidung (arbeitgeber schwer stadtlinie helmpflicht : Bool) : List Kleidung :=
  if !arbeitgeber then [] else [.kaelteUndRegenschutz] ++ (if schwer && !stadtlinie then [.warnkleidung] else []) ++ (if helmpflicht then [.helm] else [])

/-- § 103 Abs 5a: In welchem Zeitraum ist die `n`-te Halbjahresprüfung des Busses fällig? Der Termin liegt `6 * n` Monate nach der ersten Zulassung, mit einem Monat Spielraum. Für `n = 0` gibt es keine Prüfung.
    * @key 10011384/p103/abs5a/satz1
    * @key 10011384/p103/abs5a/satz2
    * @key 10011384/p103/abs5a/satz3 -/
def busPruefung (ersteZulassung : Datum) (n : Nat) : Option (Datum × Datum) :=
  if n = 0 then none else some (ersteZulassung.plusMonate (6 * n - 1), ersteZulassung.plusMonate (6 * n + 1))

/-- Prüfungen, die zum selben Termin stattfinden können. -/
inductive ErsatzPruefung where
  | pickerl
  | besondereUeberpruefung
  | zwischenpruefungLinie
  /-- Eine Prüfung ohne diese Wirkung, etwa ein Service in der Werkstatt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 103 Abs 5a letzter Satz: Ersetzt diese Prüfung zum selben Termin die Halbjahresprüfung?
    * @key 10011384/p103/abs5a/satz4 -/
def busPruefungEntfaellt (e : ErsatzPruefung) : Bool := e != .andere

/-- Verstöße und Mängel, die für die Risikoeinstufung zählen können. -/
inductive Verstoss where
  /-- Lenk- und Ruhezeiten, Fahrtschreiber. -/
  | lenkzeitOderFahrtschreiber
  /-- Schwerer Verstoß aus der EU-Liste zur Zuverlässigkeit. -/
  | euListe
  /-- Mangel oder schlechte Ladungssicherung bei einer Unterwegskontrolle. `schwereKlasse`: Klasse M2, M3, N2, N3, O3 oder O4. -/
  | unterwegskontrolle (schwereKlasse : Bool)
  | parkstrafe
  deriving DecidableEq, Repr

/-- § 103c Abs 1: Zählt der Verstoß für die Risikoeinstufung? `erfasst`: Das Unternehmen setzt Fahrzeuge ein, die unter die EU-Regeln über Lenkzeiten fallen.
    * @key 10011384/p103c/abs1/satz1
    * @key 10011384/p103c/abs1/satz2
    * @key 10011384/p103c/abs1/z1
    * @key 10011384/p103c/abs1/z2
    * @key 10011384/p103c/abs1/z3 -/
def zaehltFuerRisiko (erfasst : Bool) (v : Verstoss) : Bool :=
  erfasst && match v with
    | .lenkzeitOderFahrtschreiber | .euListe => true
    | .unterwegskontrolle schwereKlasse => schwereKlasse
    | .parkstrafe => false

inductive Risiko where
  | gering
  | mittel
  | hoch
  deriving DecidableEq, Repr

/-- § 103c Abs 2: Wird das Unternehmen strenger und häufiger geprüft?
    * @key 10011384/p103c/abs2 -/
def strengerGeprueft (r : Risiko) : Bool := r == .hoch

/-! ### Sätze -/

/-- **Befund:** Der Lenker braucht im Auto eine Warnweste, der Halter muss sie nach Z 2 nicht bereitstellen. -/
theorem warnweste_nicht_vom_halter :
    Gegenstand.warnweste ∈ VorDerFahrt.ausruestung true true 1900 0 ∧ bereitstellen true true true 1900 0 = [.verbandzeug, .warneinrichtung] := by decide

/-- **Bereitstellen:** Beispiele. Für ein Auto, das nicht fährt, nichts. -/
theorem halter_bereitstellen :
    bereitstellen true false false 400 0 = [.verbandzeug] ∧ bereitstellen true true false 3501 1 = [.verbandzeug, .warneinrichtung, .unterlegkeil, .unterlegkeil] ∧ bereitstellen true true false 3500 0 = [.verbandzeug, .warneinrichtung] ∧ bereitstellen true true true 3600 0 = [.verbandzeug, .warneinrichtung] ∧ bereitstellen false true true 1900 0 = [] ∧
    warntafelBereitstellen true .lastkraftwagen 3501 none false = true ∧ warntafelBereitstellen false .lastkraftwagen 3501 none false = false ∧ warntafelBereitstellen true .lastkraftwagen 3501 (some .feuerwehr) false = false := by decide

/-- **Schutzkleidung vom Arbeitgeber:** Beispiele für Pkw, Lastwagen, Stadtbus und Motorrad. -/
theorem dienstgeber_schutzkleidung :
    schutzkleidung true false false false = [.kaelteUndRegenschutz] ∧ schutzkleidung true true false false = [.kaelteUndRegenschutz, .warnkleidung] ∧ schutzkleidung true true true false = [.kaelteUndRegenschutz] ∧ schutzkleidung true false false true = [.kaelteUndRegenschutz, .helm] ∧ schutzkleidung false true false true = [] := by decide

/-- **Busprüfung:** Bei Zulassung am 15. Jänner 2027 liegt die erste Prüfung zwischen 15. Juni und 15. August 2027. Eine Pickerlprüfung zum selben Termin ersetzt sie. -/
theorem bus_halbjahrespruefung :
    busPruefung ⟨2027, 1, 15⟩ 1 = some (⟨2027, 6, 15⟩, ⟨2027, 8, 15⟩) ∧ busPruefung ⟨2027, 1, 15⟩ 2 = some (⟨2027, 12, 15⟩, ⟨2028, 2, 15⟩) ∧ busPruefung ⟨2027, 1, 15⟩ 0 = none ∧
    busPruefungEntfaellt .pickerl = true ∧ busPruefungEntfaellt .besondereUeberpruefung = true ∧ busPruefungEntfaellt .zwischenpruefungLinie = true ∧ busPruefungEntfaellt .andere = false := by decide +kernel

/-- **Risikoeinstufung:** Beispiele, was zählt. -/
theorem risikoeinstufung_verstoesse :
    zaehltFuerRisiko true .lenkzeitOderFahrtschreiber = true ∧ zaehltFuerRisiko true .euListe = true ∧ zaehltFuerRisiko true (.unterwegskontrolle true) = true ∧ zaehltFuerRisiko true (.unterwegskontrolle false) = false ∧ zaehltFuerRisiko true .parkstrafe = false ∧ zaehltFuerRisiko false .euListe = false ∧
    strengerGeprueft .hoch = true ∧ strengerGeprueft .mittel = false ∧ strengerGeprueft .gering = false := by decide

end AustrianLawLean.KFG.Unternehmenspflichten
