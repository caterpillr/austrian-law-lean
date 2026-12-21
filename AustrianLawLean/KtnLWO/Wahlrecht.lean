import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.LTWO.Ausschluss

/-!
# Kärntner Landtagswahlordnung (K-LTWO): Wahlrecht (§ 17) und Wählbarkeit (§ 39)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 21. Dezember 2026 (Gesamtfassung), CC BY 4.0. Kärntner
Landtagswahlordnung – K-LTWO, LGBl Nr 191/1974 (Gesetzesnummer `20000022`). Dokumentnummern (NOR): § 17 `LKT40014935`,
§ 18 `LKT40016815` (Ausschluss vom Wahlrecht). § 39 (Wählbarkeit) `LKT40018439`. § 1 (Stichtag) wurde nicht gelesen.

Zitate (wörtlich):
* **§ 17 Abs 1 (Satz 1):** „Wahlberechtigt sind alle österreichischen Staatsbürger, die am Tag der Wahl das 16. Lebensjahr vollendet haben, vom Wahlrecht nicht ausgeschlossen sind und in Kärnten den Hauptwohnsitz im Sinne des Art. 6 Abs. 3 und 4 B-VG haben.“
* **§ 17 Abs 2:** „Ob die Voraussetzungen nach Abs. 1 zutreffen, ist, abgesehen vom Wahlalter, nach dem Stichtag (§ 1 Abs. 2) zu beurteilen.“
* **§ 39 Abs 1 (Satz 1):** „Wählbar sind alle Personen, die am Stichtag die österreichische Staatsbürgerschaft besitzen, am Tag der Wahl das 18. Lebensjahr vollendet haben und in Kärnten den Hauptwohnsitz im Sinne des Art. 6 Abs. 3 und 4 B-VG haben.“
  Ausschluss: siehe `AustrianLawLean.LTWO.Ausschluss` (§ 39 Abs 1 Satz 2 bis Z 3; Frist „endet nach sechs Monaten“).
* **§ 18 Abs 1 (Wahlrecht):** „Vom Wahlrecht ist ausgeschlossen, wer durch ein inländisches Gericht vom Wahlrecht nach § 22 Abs. 1 NRWO ausgeschlossen wurde.“ (Tatsache als Eingabe.)

## Rechtsprechung

Abgefragt im RIS (Vfgh, Suchworte ‚Landtagswahl Wahlberechtigung‘): keine Entscheidung, die § 17 oder § 39 dieser
Ordnung auslegt. Die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Kein Auslandsfall in § 17 (`ohne_hauptwohnsitz_kein_wahlrecht`):** § 17 hat im abgerufenen Text nur zwei Absätze und
  nennt keinen Fall des Wohnsitzes im Ausland (anders als Salzburg § 20 Abs 1 Z 2 und Tirol § 2 Abs 1 lit b). Nach dem Wortlaut
  verliert ein Kärntner mit dem Wegzug aus dem Hauptwohnsitz das Wahlrecht. Das Modell folgt dem Wortlaut; ob eine andere
  Vorschrift etwas anderes regelt, ist nicht gelesen.
* **Wahlalter am Wahltag (`wahlalter_am_wahltag`):** Vollendung mit Beginn des Geburtstags (Annahme, siehe unten).

## Annahmen (Lesarten)

(1) Das Wahlalter am Tag der Wahl wird nach dem Beginn des Geburtstags beurteilt (`Datum.vollendetAmAnfang`, § 903 ABGB).
(2) Die übrigen Voraussetzungen sind Tatsachen zum Stichtag. (3) Der Ausschluss vom Wahlrecht ist Tatsache.

## Nicht modelliert

Die Folgen nach § 39 Abs 2 (Satz 1 Vorrang anderer Rechtsfolgen, Satz 2 Widerruf der Nachsicht), der Stichtag (§ 1 Abs 2, nicht gelesen), die Wählerevidenz (§§ 19 ff), die Wahlkarte (§§ 36 ff), die Unterstützungserklärungen
für Kreiswahlvorschläge (§ 40 Abs 2), der Hauptwohnsitz im Einzelnen (Art 6 B-VG, nicht als Gesetz modelliert).

-/

namespace AustrianLawLean.KtnLWO

open AustrianLawLean.Grundlagen
open AustrianLawLean.LTWO

/-- Tatsachen über eine Person. Alle Felder sind Pflicht; es gibt keine stillen Voreinstellungen. -/
structure Person where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Österreichische Staatsbürgerschaft (§ 17 Abs 1, § 39 Abs 1). -/
  staatsbuergerschaft : Bool
  /-- Hauptwohnsitz in Kärnten im Sinne des Art 6 Abs 3 und 4 B-VG am Stichtag (§ 17 Abs 1, § 39 Abs 1, § 17 Abs 2). -/
  hauptwohnsitzKaernten : Bool
  /-- Ausschluss vom Wahlrecht nach § 18 Abs 1 (Tatsache). -/
  wahlrechtAusgeschlossen : Bool
  /-- Gerichtliche Verurteilungen (§ 39 Abs 1), je Urteil mit der Tatsache, dass sein Ausschluss am Tag der Wahl noch läuft.
  Eingabe nur für Urteile mit Vorsatz, Offizialdelikt, inländischem Gericht und Rechtskraft. -/
  urteile : List (Verurteilung × Bool)

/-- § 17 Abs 1 (Wahlberechtigung): Staatsbürgerschaft, Wahlalter am Tag der Wahl, kein Ausschluss, Hauptwohnsitz in Kärnten. -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Bool :=
  p.staatsbuergerschaft && Datum.vollendetAmAnfang p.geburt wahltag 16 && !p.wahlrechtAusgeschlossen &&
    p.hauptwohnsitzKaernten

/-- § 39 Abs 1 (Wählbarkeit): Staatsbürgerschaft am Stichtag, 18 am Tag der Wahl, Hauptwohnsitz in Kärnten, kein Ausschluss. -/
def waehlbar (p : Person) (wahltag : Datum) : Bool :=
  p.staatsbuergerschaft && p.hauptwohnsitzKaernten && Datum.vollendetAmAnfang p.geburt wahltag 18 &&
    !wahlbarkeitsAusschluss p.urteile

/-- Musterperson ohne Besonderheiten. -/
def mustPerson : Person where
  geburt := ⟨2000, 6, 1⟩
  staatsbuergerschaft := true
  hauptwohnsitzKaernten := true
  wahlrechtAusgeschlossen := false
  urteile := []

/-- Wahlalter: am Geburtstag ist man wahlberechtigt, am Tag davor nicht. -/
theorem wahlalter_am_wahltag :
    Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 15⟩ 16 = true ∧
      Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 14⟩ 16 = false := by decide

/-- Ohne Hauptwohnsitz in Kärnten ist niemand wahlberechtigt oder wählbar. -/
theorem ohne_hauptwohnsitz_kein_wahlrecht (p : Person) (wahltag : Datum) (h : p.hauptwohnsitzKaernten = false) :
    wahlberechtigt p wahltag = false ∧ waehlbar p wahltag = false := by
  simp [wahlberechtigt, waehlbar, h]

/-- Nicht-Leerheit: die Musterperson am 1. 6. 2018 (18 Jahre) ist wahlberechtigt und wählbar. -/
theorem muster_wahlberechtigt_und_waehlbar :
    wahlberechtigt mustPerson ⟨2018, 6, 1⟩ = true ∧ waehlbar mustPerson ⟨2018, 6, 1⟩ = true := by decide

/-- Wahlberechtigt, aber nicht wählbar: wer 17 Jahre alt ist (am Tag der Wahl 17). -/
theorem siebzehnjaehrige_nicht_waehlbar :
    wahlberechtigt mustPerson ⟨2017, 6, 1⟩ = true ∧ waehlbar mustPerson ⟨2017, 6, 1⟩ = false := by decide

/-- Person mit einem Urteil, dessen Ausschluss noch läuft. -/
def verurteiltPerson (u : Verurteilung) : Person :=
  { mustPerson with urteile := [(u, true)] }

/-- Gegenbeispiel: 7 unbedingte Monate mit laufendem Ausschluss machen unwählbar; 6 Monate nicht. -/
theorem ausschluss_beispiel :
    waehlbar (verurteiltPerson (.unbedingt 7)) ⟨2026, 3, 15⟩ = false ∧
      waehlbar (verurteiltPerson (.unbedingt 6)) ⟨2026, 3, 15⟩ = true := by
  decide

end AustrianLawLean.KtnLWO
