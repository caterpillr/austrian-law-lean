import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.LTWO.Ausschluss

/-!
# Tiroler Landtagswahlordnung 2017: Wahlrecht (§ 2) und Wählbarkeit (§ 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 21. Dezember 2026 (Gesamtfassung), CC BY 4.0. Tiroler
Landtagswahlordnung 2017 – TLWO 2017, LGBl. Nr. 74/2017 (Gesetzesnummer `20000686`). Dokumentnummern (NOR): § 2 `LTI40039983`,
§ 3 `LTI40039984`, § 4 `LTI40055492`. Für § 2 Abs 2 und § 4 Abs 1 keine eigene Dokumentnummer geprüft.

Zitate (wörtlich):
* **§ 2 Abs 1 lit a und b:** „a) österreichische Staatsbürger, die in Tirol ihren Hauptwohnsitz haben, spätestens am Tag der Wahl das 16. Lebensjahr vollendet haben und vom Wahlrecht nicht ausgeschlossen sind, und b) österreichische Staatsbürger, die vor der Verlegung ihres Hauptwohnsitzes in das Ausland diesen in Tirol hatten, spätestens am Tag der Wahl das 16. Lebensjahr vollendet haben und vom Wahlrecht nicht ausgeschlossen sind, für die Dauer ihres Aufenthaltes im Ausland, längstens aber für zehn Jahre.“
* **§ 2 Abs 2:** „Das Vorliegen der Voraussetzungen nach Abs. 1 ist, abgesehen vom Wahlalter, nach dem Stichtag zu beurteilen.“
* **§ 3:** „Zum Landtag wählbar sind österreichische Staatsbürger, die in Tirol ihren Hauptwohnsitz haben, spätestens am Tag der Wahl das 18. Lebensjahr vollendet haben und von der Wählbarkeit nicht ausgeschlossen sind. Das Vorliegen dieser Voraussetzungen ist, abgesehen vom Wahlalter, nach dem Stichtag zu beurteilen.“
* **§ 4 Abs 3 und 4:** Ausschluss von der Wählbarkeit, Wortlaut siehe `AustrianLawLean.LTWO.Ausschluss`. Frist: „Der Ausschluss nach Abs. 3 endet nach sechs Monaten.“

## Rechtsprechung

Abgefragt im RIS (Vfgh, Suchworte ‚Landtagswahl Wahlberechtigung‘): keine Entscheidung, die § 2 oder § 3 dieser Ordnung
auslegt. Die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Auslandsfall wie in Salzburg (`tirol_auslaender_wahlberechtigt`):** Ein Auslandstiroler bleibt zehn Jahre lang
  wahlberechtigt, aber nicht wählbar (§ 3 verlangt den Hauptwohnsitz in Tirol; Beispiel, der Allsatz ist
  `ohne_wohnsitz_nicht_waehlbar`).
* **Die Grenze der zehn Jahre (`auslandszeit_grenze`):** 120 Monate zulässig, 121 nicht (Lesart wie in Salzburg).
* **Wahlalter am Wahltag (`wahlalter_am_wahltag`):** Vollendung mit Beginn des Geburtstags (Annahme, siehe unten).

## Annahmen (Lesarten)

(1) Das Wahlalter am Tag der Wahl wird nach dem Beginn des Geburtstags beurteilt (`Datum.vollendetAmAnfang`, § 903 ABGB).
(2) Die übrigen Voraussetzungen sind Tatsachen zum Stichtag. (3) Die Auslandsmonate sind ganze Zahlen, gezählt seit der
Verlegung des Hauptwohnsitzes. (4) Der Ausschluss vom Wahlrecht nach § 4 Abs 1 (über § 22 NRWO) ist Tatsache.

## Nicht modelliert

Der Stichtag selbst (nicht gelesen), die
Wählerevidenz für Wahlberechtigte im Ausland (§ 5 ff), die Wahlkarte, der Widerruf der bedingten Nachsicht (§ 4 Abs 4
letzter Satz), die Vorhaft-Regel (Tatsache als Eingabe).

-/

namespace AustrianLawLean.TirLTWO

open AustrianLawLean.Grundlagen
open AustrianLawLean.LTWO

/-- Tatsachen über eine Person. Alle Felder sind Pflicht; es gibt keine stillen Voreinstellungen. -/
structure Person where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Österreichische Staatsbürgerschaft (§ 2 Abs 1 lit a und b, § 3). -/
  staatsbuergerschaft : Bool
  /-- Hauptwohnsitz in Tirol am Stichtag (§ 2 Abs 1 lit a, § 3). -/
  hauptwohnsitzTirol : Bool
  /-- Vor der Verlegung des Hauptwohnsitzes ins Ausland in Tirol (§ 2 Abs 1 lit b). -/
  auslandVorher : Bool
  /-- Der Aufenthalt im Ausland dauert noch an. -/
  aufenthaltImAusland : Bool
  /-- Monate seit der Verlegung des Hauptwohnsitzes ins Ausland. -/
  auslandMonate : Nat
  /-- Ausschluss vom Wahlrecht nach § 4 Abs 1 (Tatsache). -/
  wahlrechtAusgeschlossen : Bool
  /-- Gerichtliche Verurteilungen (§ 4 Abs 3), je Urteil mit der Tatsache, dass sein Ausschluss am Tag der Wahl noch läuft
  (§ 4 Abs 4). Eingabe nur für Urteile mit Vorsatz, Offizialdelikt, inländischem Gericht und Rechtskraft. -/
  urteile : List (Verurteilung × Bool)

/-- § 2 Abs 1 lit b: Auslandsfall für die Dauer des Aufenthaltes, längstens zehn Jahre (120 Monate). -/
def auslandWahlberechtigt (p : Person) : Bool :=
  p.auslandVorher && p.aufenthaltImAusland && decide (p.auslandMonate ≤ 120)

/-- § 2 Abs 1 (Wahlberechtigung): Staatsbürgerschaft, Wahlalter am Tag der Wahl, kein Ausschluss, und lit a oder lit b. -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Bool :=
  p.staatsbuergerschaft && Datum.vollendetAmAnfang p.geburt wahltag 16 && !p.wahlrechtAusgeschlossen &&
    (p.hauptwohnsitzTirol || auslandWahlberechtigt p)

/-- § 3 (Wählbarkeit): Staatsbürgerschaft, Hauptwohnsitz in Tirol, 18 am Tag der Wahl, und kein Ausschluss nach § 4 Abs 3. -/
def waehlbar (p : Person) (wahltag : Datum) : Bool :=
  p.staatsbuergerschaft && p.hauptwohnsitzTirol && Datum.vollendetAmAnfang p.geburt wahltag 18 &&
    !wahlbarkeitsAusschluss p.urteile

/-- Musterperson ohne Besonderheiten. -/
def mustPerson : Person where
  geburt := ⟨2000, 6, 1⟩
  staatsbuergerschaft := true
  hauptwohnsitzTirol := true
  auslandVorher := false
  aufenthaltImAusland := false
  auslandMonate := 0
  wahlrechtAusgeschlossen := false
  urteile := []

/-- Wahlalter: am Geburtstag ist man wahlberechtigt, am Tag davor nicht. -/
theorem wahlalter_am_wahltag :
    Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 15⟩ 16 = true ∧
      Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 14⟩ 16 = false := by decide

/-- Person mit Auslandsfall, `m` Monate im Ausland, ohne Hauptwohnsitz in Tirol. -/
def auslandPerson (m : Nat) : Person :=
  { mustPerson with hauptwohnsitzTirol := false, auslandVorher := true, aufenthaltImAusland := true, auslandMonate := m }

/-- Auslandszeit: 120 Monate zulässig, 121 nicht. -/
theorem auslandszeit_grenze :
    auslandWahlberechtigt (auslandPerson 120) = true ∧ auslandWahlberechtigt (auslandPerson 121) = false := by
  decide

/-- Auslandstiroler: wahlberechtigt, aber nicht wählbar. -/
theorem tirol_auslaender_wahlberechtigt :
    wahlberechtigt (auslandPerson 24) ⟨2026, 3, 15⟩ = true ∧ waehlbar (auslandPerson 24) ⟨2026, 3, 15⟩ = false := by
  decide

/-- Nicht-Leerheit: die Musterperson am 1. 6. 2018 (18 Jahre) ist wahlberechtigt und wählbar. -/
theorem muster_wahlberechtigt_und_waehlbar :
    wahlberechtigt mustPerson ⟨2018, 6, 1⟩ = true ∧ waehlbar mustPerson ⟨2018, 6, 1⟩ = true := by decide

/-- Wählbarkeit mit 18: am 18. Geburtstag wählbar, am Tag davor nicht (Musterperson, Geburt 1. 6. 2000). -/
theorem wahlbar_alter_18_grenze :
    waehlbar mustPerson ⟨2018, 6, 1⟩ = true ∧ waehlbar mustPerson ⟨2018, 5, 31⟩ = false := by decide

/-- Ohne Hauptwohnsitz in Tirol und ohne Auslandsfall ist niemand wahlberechtigt. -/
theorem ohne_wohnsitz_kein_wahlrecht (p : Person) (wahltag : Datum)
    (h1 : p.hauptwohnsitzTirol = false) (h2 : p.auslandVorher = false) :
    wahlberechtigt p wahltag = false := by
  simp [wahlberechtigt, auslandWahlberechtigt, h1, h2]

/-- Ohne Hauptwohnsitz in Tirol ist niemand wählbar. -/
theorem ohne_wohnsitz_nicht_waehlbar (p : Person) (wahltag : Datum) (h1 : p.hauptwohnsitzTirol = false) :
    waehlbar p wahltag = false := by
  simp [waehlbar, h1]

/-- Person mit einem Urteil, dessen Ausschluss noch läuft. -/
def verurteiltPerson (u : Verurteilung) : Person :=
  { mustPerson with urteile := [(u, true)] }

/-- Gegenbeispiel: 7 unbedingte Monate mit laufendem Ausschluss machen unwählbar; 6 Monate nicht. -/
theorem ausschluss_beispiel :
    waehlbar (verurteiltPerson (.unbedingt 7)) ⟨2026, 3, 15⟩ = false ∧
      waehlbar (verurteiltPerson (.unbedingt 6)) ⟨2026, 3, 15⟩ = true := by
  decide

end AustrianLawLean.TirLTWO
