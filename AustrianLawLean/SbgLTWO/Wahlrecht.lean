import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.LTWO.Ausschluss

/-!
# Salzburger Landtagswahlordnung 1998: Wahlrecht (§ 20) und Wählbarkeit (§ 37)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 21. Dezember 2026 (Gesamtfassung, `GeltendeFassung`), CC BY 4.0.
Salzburger Landtagswahlordnung 1998 – LTWO 1998, LGBl Nr 116/1998 (Gesetzesnummer `10001107`). Dokumentnummern (NOR):
§ 20 `LSB40026587`, § 37 `LSB40027533`. § 4 ist der Stichtag (§ 20 Abs 2). Der Ausschluss vom Wahlrecht steht in § 22 Abs 1 (Dokumentnummer nicht abgerufen).

Zitate (wörtlich):
* **§ 20 Abs 1 (Einleitung und Z 1, 2):** „Wahlberechtigt sind alle österreichischen Staatsbürger, die spätestens am Tag der Wahl das 16. Lebensjahr vollendet haben, vom Wahlrecht nicht ausgeschlossen sind und 1. in einer Gemeinde des Landes Salzburg ihren Hauptwohnsitz haben oder 2. vor der Verlegung ihres Hauptwohnsitzes in das Ausland in einer Gemeinde des Landes Salzburg ihren Hauptwohnsitz hatten.“ Und: „Im Fall der Z 2 besteht die Wahlberechtigung für die Dauer des Aufenthaltes im Ausland, längstens aber für zehn Jahre.“
* **§ 20 Abs 2:** „Ob, das Wahlalter ausgenommen, die Voraussetzungen gemäß Abs. 1 vorliegen, ist nach dem Stichtag (§ 4) zu beurteilen.“
* **§ 37 Abs 1 Satz 1:** „Wählbar sind alle Personen, die am Stichtag die österreichische Staatsbürgerschaft besitzen, in einer Gemeinde des Landes Salzburg ihren Hauptwohnsitz haben und am Tag der Wahl das 18. Lebensjahr vollendet haben.“
  Ausschluss: siehe `AustrianLawLean.LTWO.Ausschluss` (gemeinsame Quelle für § 37 Abs 1 Satz 2 bis 4 und Abs 2).

## Rechtsprechung

Abgefragt im RIS (Vfgh, Suchworte ‚Landtagswahl Wahlberechtigung‘, elf Treffer): keine Entscheidung, die § 20 oder § 37
dieser Ordnung auslegt. Die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Wahlrecht ohne Wählbarkeit (`auslaender_wahlberechtigt_nicht_waehlbar`):** Ein Auslandsfall nach § 20 Abs 1 Z 2 bleibt
  wahlberechtigt, ist aber nicht wählbar, weil § 37 Abs 1 einen Hauptwohnsitz im Land verlangt (Beispiel; der Allsatz zur
  Wählbarkeit ist `ohne_wohnsitz_nicht_waehlbar`).
* **Die Grenze der zehn Jahre (`auslandszeit_grenze`):** 120 Monate sind noch zulässig, 121 nicht (Lesart: Monate gezählt
  seit der Verlegung des Hauptwohnsitzes).
* **Wahlalter am Wahltag selbst (`wahlalter_am_wahltag`):** Das 16. Lebensjahr ist am Geburtstag vollendet, der Vortag reicht
  nicht (Vollendung mit Beginn des Geburtstags, § 903 Satz 1 ABGB; Annahme, siehe unten).

## Annahmen (Lesarten)

(1) Das Wahlalter wird nach der Lesart des Beginns des Geburtstags beurteilt (`Lebensalter.vollendetAmAnfang`); die
Gegenlesart des Ablaufs (VwGH 95/08/0240) ist im Dateikopf von `Grundlagen/Lebensalter` vermerkt. (2) Alle übrigen
Voraussetzungen sind Tatsachen zum Stichtag; das Modell nimmt sie als Eingabe. (3) Die Monate der Auslandszeit sind ganze
Zahlen, gezählt seit der Verlegung. (4) „Ausschluss vom Wahlrecht“ (§ 20 Abs 1 Einleitung) ist Tatsache.

## Nicht modelliert

Der Stichtag (§ 4) und die Wählerevidenz (§§ 19 bis 30), die Wahlkarte (§§ 34 bis 36), der Ausschluss vom Wahlrecht
(Verweis in § 20 Abs 1 auf die Wahlrechtsausschlussnorm, nicht abgerufen), die Sechs-Monats-Frist des § 37 Abs 1 Satz 3 (Tatsache als Eingabe), die Wählbarkeit ohne Staatsbürgerschaft
am Stichtag (nicht vorgesehen).

-/

namespace AustrianLawLean.SbgLTWO

open AustrianLawLean.Grundlagen
open AustrianLawLean.LTWO

/-- Tatsachen über eine Person. Alle Felder sind Pflicht; es gibt keine stillen Voreinstellungen. -/
structure Person where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Österreichische Staatsbürgerschaft am Stichtag. -/
  staatsbuergerschaft : Bool
  /-- Hauptwohnsitz in einer Gemeinde des Landes Salzburg am Stichtag (§ 20 Abs 1 Z 1, § 37 Abs 1; § 20 Abs 2 zum Stichtag). -/
  hauptwohnsitzSbg : Bool
  /-- Vor der Verlegung des Hauptwohnsitzes ins Ausland in Salzburg (§ 20 Abs 1 Z 2). -/
  auslandVorher : Bool
  /-- Der Aufenthalt im Ausland dauert noch an. -/
  aufenthaltImAusland : Bool
  /-- Monate seit der Verlegung des Hauptwohnsitzes ins Ausland. -/
  auslandMonate : Nat
  /-- Ausschluss vom Wahlrecht (Tatsache, nicht modelliert im Einzelnen). -/
  wahlrechtAusgeschlossen : Bool
  /-- Gerichtliche Verurteilungen (§ 37 Abs 1 Satz 2, Abs 2), je Urteil mit der Tatsache, dass sein Ausschluss am Tag der
  Wahl noch läuft. Eingabe nur für Urteile mit Vorsatz, Offizialdelikt, inländischem Gericht und Rechtskraft. -/
  urteile : List (Verurteilung × Bool)

/-- § 20 Abs 1 Z 2 Satz 2: Auslandsfall besteht für die Dauer des Aufenthaltes, längstens zehn Jahre (120 Monate). -/
def auslandWahlberechtigt (p : Person) : Bool :=
  p.auslandVorher && p.aufenthaltImAusland && decide (p.auslandMonate ≤ 120)

/-- § 20 Abs 1 (Wahlberechtigung): Wahlalter am Tag der Wahl, Staatsbürgerschaft, kein Ausschluss, und Z 1 oder Z 2.
Das Wahlalter ist nach § 20 Abs 2 vom Stichtag ausgenommen; das Modell prüft es am Tag der Wahl (siehe Annahme 1). -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Bool :=
  Datum.vollendetAmAnfang p.geburt wahltag 16 && p.staatsbuergerschaft && !p.wahlrechtAusgeschlossen &&
    (p.hauptwohnsitzSbg || auslandWahlberechtigt p)

/-- § 37 Abs 1 Satz 1 und 2 bis 4 (Wählbarkeit): Staatsbürgerschaft am Stichtag, Hauptwohnsitz in Salzburg, 18 am Tag der
Wahl, und kein Ausschluss durch Verurteilung. Die Auslandsregel des § 20 gilt hier nicht. -/
def waehlbar (p : Person) (wahltag : Datum) : Bool :=
  Datum.vollendetAmAnfang p.geburt wahltag 18 && p.staatsbuergerschaft && p.hauptwohnsitzSbg &&
    !wahlbarkeitsAusschluss p.urteile

/-- Beispielperson ohne Besonderheiten (Muster für Sätze und Fragen). -/
def mustPerson : Person where
  geburt := ⟨2000, 6, 1⟩
  staatsbuergerschaft := true
  hauptwohnsitzSbg := true
  auslandVorher := false
  aufenthaltImAusland := false
  auslandMonate := 0
  wahlrechtAusgeschlossen := false
  urteile := []

/-- Wahlalter: am Geburtstag, dem 16. Jahr, ist man wahlberechtigt; am Tag davor nicht (`vollendetAmAnfang`). -/
theorem wahlalter_am_wahltag :
    Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 15⟩ 16 = true ∧
      Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 14⟩ 16 = false := by decide

/-- Person mit Auslandsfall, `m` Monate im Ausland, sonst wie `mustPerson` (ohne Hauptwohnsitz in Salzburg). -/
def auslandPerson (m : Nat) : Person :=
  { mustPerson with hauptwohnsitzSbg := false, auslandVorher := true, aufenthaltImAusland := true, auslandMonate := m }

/-- Auslandszeit: 120 Monate sind noch zulässig, 121 nicht. -/
theorem auslandszeit_grenze :
    auslandWahlberechtigt (auslandPerson 120) = true ∧ auslandWahlberechtigt (auslandPerson 121) = false := by
  decide

/-- Nicht-Leerheit: Die Musterperson ist am 1. 6. 2018 (18 Jahre) wahlberechtigt und wählbar. -/
theorem muster_wahlberechtigt_und_waehlbar :
    wahlberechtigt mustPerson ⟨2018, 6, 1⟩ = true ∧ waehlbar mustPerson ⟨2018, 6, 1⟩ = true := by decide

/-- Im Ausland Wohnende bleiben wahlberechtigt, aber nicht wählbar (§ 20 Abs 1 Z 2 gegenüber § 37 Abs 1). -/
theorem auslaender_wahlberechtigt_nicht_waehlbar :
    wahlberechtigt (auslandPerson 24) ⟨2026, 3, 15⟩ = true ∧ waehlbar (auslandPerson 24) ⟨2026, 3, 15⟩ = false := by
  decide

/-- Wählbarkeit mit 18: am 18. Geburtstag wählbar, am Tag davor nicht (Musterperson, Geburt 1. 6. 2000). -/
theorem wahlbar_alter_18_grenze :
    waehlbar mustPerson ⟨2018, 6, 1⟩ = true ∧ waehlbar mustPerson ⟨2018, 5, 31⟩ = false := by decide

/-- Ohne Hauptwohnsitz in Salzburg und ohne Auslandsfall ist niemand wahlberechtigt. -/
theorem ohne_wohnsitz_kein_wahlrecht (p : Person) (wahltag : Datum)
    (h1 : p.hauptwohnsitzSbg = false) (h2 : p.auslandVorher = false) :
    wahlberechtigt p wahltag = false := by
  simp [wahlberechtigt, auslandWahlberechtigt, h1, h2]

/-- Ohne Hauptwohnsitz in Salzburg ist niemand wählbar. -/
theorem ohne_wohnsitz_nicht_waehlbar (p : Person) (wahltag : Datum) (h1 : p.hauptwohnsitzSbg = false) :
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

end AustrianLawLean.SbgLTWO
