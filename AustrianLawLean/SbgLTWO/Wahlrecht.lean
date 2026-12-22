import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.LTWO.Ausschluss

/-!
# Salzburger Landtagswahlordnung 1998: Wahlrecht (§ 20) und Wählbarkeit (§ 37)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 21. Dezember 2026 (Gesamtfassung, `GeltendeFassung`), CC BY 4.0.
Salzburger Landtagswahlordnung 1998 – LTWO 1998, LGBl Nr 116/1998 (Gesetzesnummer `10001107`). Dokumentnummern (NOR):
§ 20 `LSB40026587`, § 37 `LSB40027533`. § 4 ist der Stichtag (§ 20 Abs 2). Der Ausschluss vom Wahlrecht steht in § 22 Abs 1 (`LSB40014234`, nach § 446a StPO).

Zitate (wörtlich):
* **§ 20 Abs 1 (Einleitung und Z 1, 2):** „Wahlberechtigt sind alle österreichischen Staatsbürger, die spätestens am Tag der Wahl das 16. Lebensjahr vollendet haben, vom Wahlrecht nicht ausgeschlossen sind und 1. in einer Gemeinde des Landes Salzburg ihren Hauptwohnsitz haben oder 2. vor der Verlegung ihres Hauptwohnsitzes in das Ausland in einer Gemeinde des Landes Salzburg ihren Hauptwohnsitz hatten.“ Und: „Im Fall der Z 2 besteht die Wahlberechtigung für die Dauer des Aufenthaltes im Ausland, längstens aber für zehn Jahre.“
* **§ 20 Abs 2:** „Ob, das Wahlalter ausgenommen, die Voraussetzungen gemäß Abs. 1 vorliegen, ist nach dem Stichtag (§ 4) zu beurteilen.“
* **§ 37 Abs 1 Satz 1:** „Wählbar sind alle Personen, die am Stichtag die österreichische Staatsbürgerschaft besitzen, in einer Gemeinde des Landes Salzburg ihren Hauptwohnsitz haben und am Tag der Wahl das 18. Lebensjahr vollendet haben.“
  Ausschluss: siehe `AustrianLawLean.LTWO.Ausschluss` (gemeinsame Quelle für § 37 Abs 1 Satz 2 bis 4 und Abs 2).

## Rechtsprechung

Abgefragt im RIS (Vfgh, Suchworte ‚Landtagswahl Wahlberechtigung‘, elf Treffer): keine Entscheidung, die § 20 oder § 37
dieser Ordnung auslegt. Die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Wahlrecht ohne Wählbarkeit (`sbg_auslaender_wahlberechtigt_nicht_waehlbar`):** Ein Auslandsfall nach § 20 Abs 1 Z 2 bleibt
  wahlberechtigt, ist aber nicht wählbar, wenn weder am Stichtag noch am Wahltag ein Hauptwohnsitz im Land besteht
  (Beispiel; der Allsatz zur Wählbarkeit ist `sbg_ohne_wohnsitz_nicht_waehlbar`).
* **Die Grenze der zehn Jahre (`sbg_auslandszeit_grenze`):** 120 Monate sind noch zulässig, ein Tag mehr nicht (Lesart:
  gezählt seit der Verlegung des Hauptwohnsitzes).
* **Wahlalter am Wahltag selbst (`sbg_wahlalter_am_wahltag`, `sbg_wahlalter_gegenlesart`):** Nach der Lesart des Modells ist
  das 16. Lebensjahr am Geburtstag vollendet, nach der Gegenlesart erst mit dessen Ablauf.

## Annahmen (Lesarten)

(1) Das Wahlalter wird nach der Lesart des Beginns des Geburtstags beurteilt (`Datum.vollendetAmAnfang`, § 903 ABGB); die
Gegenlesart des Ablaufs zeigt `sbg_wahlalter_gegenlesart`. (2) Für das Wahlrecht sind die Voraussetzungen außer dem Alter zum
Stichtag zu beurteilen (§ 20 Abs 2). Für die Wählbarkeit nennt § 37 Abs 1 den Stichtag bei der Staatsbürgerschaft; ob er auch
für den Hauptwohnsitz gilt, ist offen (`wohnsitzWaehlbar`, `sbg_zuzug_offen`). (3) Die Auslandszeit zählt seit der Verlegung
des Hauptwohnsitzes, in Monaten und Tagen. (4) „Ausschluss vom Wahlrecht“ (§ 20 Abs 1 Einleitung) ist Tatsache. (5) Für den Ausschluss von der Wählbarkeit nennt
§ 37 keinen Zeitpunkt; das Modell vergleicht Stichtag und Wahltag (`sbg_ausschluss_endet_vor_wahl_offen`). (6) Der Satz
zum Ende nach sechs Monaten steht in Abs 1; dass er auch für Abs 2 Z 3 gilt, liegt in der Tatsache je Urteil (Lesart).

## Nicht modelliert

Der Stichtag (§ 4) und die Wählerevidenz (§§ 22a bis 30), das Begehren auf Aufnahme ins Wählerverzeichnis, wenn der Ausschluss vom Wahlrecht nach dem Stichtag endet (§ 22 Abs 2), die Wahlkarte (§§ 34 bis 36), die Voraussetzungen des Ausschlusses
vom Wahlrecht (§ 22), die Sechs-Monats-Frist des § 37 Abs 1 (Tatsache als Eingabe).

-/

-- Modultabelle: §§ 20, 37 Salzburger Landtagswahlordnung 1998: Wahlrecht und Wählbarkeit | `sbg_ohne_wohnsitz_nicht_waehlbar`, `sbg_zuzug_offen`

namespace AustrianLawLean.SbgLTWO

open AustrianLawLean.Grundlagen
open AustrianLawLean.LTWO
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ein Urteil mit den Tatsachen, die § 37 dazu nennt. -/
structure Urteil where
  /-- Die Verurteilung. -/
  verurteilung : Verurteilung
  /-- Der Ausschluss für dieses Urteil besteht am Stichtag (Vollzug oder Sechs-Monats-Frist). -/
  laeuftAmStichtag : Bool
  /-- Der Ausschluss für dieses Urteil besteht am Tag der Wahl. -/
  laeuftAmWahltag : Bool
  /-- Eintritt der Rechtsfolgen nach anderen Gesetzen ausgeschlossen, erloschen oder nachgesehen (§ 37 Abs 2 Satz 1). -/
  rechtsfolgenEntfallen : Bool

/-- § 37 Abs 2 Satz 1: Entfallen die Rechtsfolgen, schließt das Urteil auch nicht von der Wählbarkeit aus. -/
def urteilsListe (laeuft : Urteil → Bool) (urteile : List Urteil) : List (Verurteilung × Bool) :=
  urteile.map fun u => (u.verurteilung, laeuft u && !u.rechtsfolgenEntfallen)

/-- § 37 nennt für den Ausschluss keinen Zeitpunkt: Stichtag und Wahltag sind zwei Lesarten. -/
def ausschluss (urteile : List Urteil) : Wertung :=
  lesarten (wahlbarkeitsAusschluss (urteilsListe (·.laeuftAmStichtag) urteile))
    (wahlbarkeitsAusschluss (urteilsListe (·.laeuftAmWahltag) urteile))

/-- Tatsachen über eine Person. Alle Felder sind Pflicht; es gibt keine stillen Voreinstellungen. -/
structure Person where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Österreichische Staatsbürgerschaft am Stichtag. -/
  staatsbuergerschaft : Bool
  /-- Hauptwohnsitz in einer Gemeinde des Landes Salzburg am Stichtag (§ 20 Abs 1 Z 1, § 37 Abs 1; § 20 Abs 2 zum Stichtag). -/
  hauptwohnsitzSbg : Bool
  /-- Hauptwohnsitz in Salzburg auch am Tag der Wahl? Wird nur für die Wählbarkeit gelesen (Annahme 2). -/
  hauptwohnsitzSbgAmWahltag : Bool
  /-- Vor der Verlegung des Hauptwohnsitzes ins Ausland in Salzburg (§ 20 Abs 1 Z 2). -/
  auslandVorher : Bool
  /-- Der Aufenthalt im Ausland dauert noch an. -/
  aufenthaltImAusland : Bool
  /-- Dauer seit der Verlegung des Hauptwohnsitzes ins Ausland bis zum Stichtag. -/
  auslandDauer : Dauer
  /-- Ausschluss vom Wahlrecht (Tatsache, nicht modelliert im Einzelnen). -/
  wahlrechtAusgeschlossen : Bool
  /-- Gerichtliche Verurteilungen (§ 37), je Urteil mit den Tatsachen zu Stichtag und Wahltag. Eingabe nur für Urteile mit
  Vorsatz, Offizialdelikt, inländischem Gericht und Rechtskraft, ohne Widerruf der Nachsicht. -/
  urteile : List Urteil

/-- § 20 Abs 1 Z 2 Satz 2: Auslandsfall besteht für die Dauer des Aufenthaltes, längstens zehn Jahre (120 Monate, kein Tag mehr). -/
def auslandWahlberechtigt (p : Person) : Bool :=
  p.auslandVorher && p.aufenthaltImAusland && !p.auslandDauer.uebersteigt 120

/-- § 20 Abs 1 (Wahlberechtigung): Wahlalter am Tag der Wahl, Staatsbürgerschaft, kein Ausschluss, und Z 1 oder Z 2.
Das Wahlalter ist nach § 20 Abs 2 vom Stichtag ausgenommen; das Modell prüft es am Tag der Wahl (siehe Annahme 1). -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Bool :=
  Datum.vollendetAmAnfang p.geburt wahltag 16 && p.staatsbuergerschaft && !p.wahlrechtAusgeschlossen &&
    (p.hauptwohnsitzSbg || auslandWahlberechtigt p)

/-- § 37 Abs 1 Satz 1, Hauptwohnsitz: Der Text bindet an den Stichtag ausdrücklich die Staatsbürgerschaft; ob „am Stichtag“
auch den Hauptwohnsitz meint, ist offen. Stimmen beide Zeitpunkte überein, entscheidet das; sonst `offen`. -/
def wohnsitzWaehlbar (p : Person) : Wertung :=
  if p.hauptwohnsitzSbg = p.hauptwohnsitzSbgAmWahltag then ofBool p.hauptwohnsitzSbg else .offen

/-- § 37 Abs 1 Satz 1 und 2 bis 4 (Wählbarkeit): Staatsbürgerschaft am Stichtag, Hauptwohnsitz in Salzburg, 18 am Tag der
Wahl, und kein Ausschluss durch Verurteilung. Die Auslandsregel des § 20 gilt hier nicht. -/
def waehlbar (p : Person) (wahltag : Datum) : Wertung :=
  if Datum.vollendetAmAnfang p.geburt wahltag 18 && p.staatsbuergerschaft then
    und (wohnsitzWaehlbar p) (nicht (ausschluss p.urteile))
  else .nein

/-- Beispielperson ohne Besonderheiten (Muster für Sätze und Fragen). -/
def mustPerson : Person where
  geburt := ⟨2000, 6, 1⟩
  staatsbuergerschaft := true
  hauptwohnsitzSbg := true
  hauptwohnsitzSbgAmWahltag := true
  auslandVorher := false
  aufenthaltImAusland := false
  auslandDauer := ⟨0, 0⟩
  wahlrechtAusgeschlossen := false
  urteile := []

/-- Wahlalter: am Geburtstag, dem 16. Jahr, ist man wahlberechtigt; am Tag davor nicht (`vollendetAmAnfang`). -/
theorem sbg_wahlalter_am_wahltag :
    Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 15⟩ 16 = true ∧
      Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 14⟩ 16 = false := by decide

/-- Gegenlesart zu Annahme (1): Nach dem Ablauf des Geburtstags (`Datum.vollendetNachAblauf`) wäre das Alter am Wahltag, der
der 16. Geburtstag ist, noch nicht vollendet. -/
theorem sbg_wahlalter_gegenlesart :
    Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 15⟩ 16 = true ∧
      Datum.vollendetNachAblauf ⟨2010, 3, 15⟩ ⟨2026, 3, 15⟩ 16 = false := by decide

/-- Person mit Auslandsfall, `m` Monate und `t` Tage im Ausland, sonst wie `mustPerson` (ohne Hauptwohnsitz in Salzburg). -/
def auslandPerson (m : Nat) (t : Fin 31 := 0) : Person :=
  { mustPerson with hauptwohnsitzSbg := false, hauptwohnsitzSbgAmWahltag := false, auslandVorher := true, aufenthaltImAusland := true, auslandDauer := ⟨m, t⟩ }

/-- Auslandszeit: 120 Monate sind noch zulässig, ein Tag mehr nicht. -/
theorem sbg_auslandszeit_grenze :
    auslandWahlberechtigt (auslandPerson 120) = true ∧ auslandWahlberechtigt (auslandPerson 120 1) = false := by
  decide

/-- Nicht-Leerheit: Die Musterperson ist am 1. 6. 2018 (18 Jahre) wahlberechtigt und wählbar. -/
theorem sbg_muster_wahlberechtigt_und_waehlbar :
    wahlberechtigt mustPerson ⟨2018, 6, 1⟩ = true ∧ waehlbar mustPerson ⟨2018, 6, 1⟩ = .ja := by decide

/-- Im Ausland Wohnende bleiben wahlberechtigt, aber nicht wählbar (§ 20 Abs 1 Z 2 gegenüber § 37 Abs 1). -/
theorem sbg_auslaender_wahlberechtigt_nicht_waehlbar :
    wahlberechtigt (auslandPerson 24) ⟨2026, 3, 15⟩ = true ∧ waehlbar (auslandPerson 24) ⟨2026, 3, 15⟩ = .nein := by
  decide

/-- Wählbarkeit mit 18: am 18. Geburtstag wählbar, am Tag davor nicht (Musterperson, Geburt 1. 6. 2000). -/
theorem sbg_wahlbar_alter_18_grenze :
    waehlbar mustPerson ⟨2018, 6, 1⟩ = .ja ∧ waehlbar mustPerson ⟨2018, 5, 31⟩ = .nein := by decide

/-- Ohne Hauptwohnsitz in Salzburg und ohne Auslandsfall ist niemand wahlberechtigt. -/
theorem sbg_ohne_wohnsitz_kein_wahlrecht (p : Person) (wahltag : Datum)
    (h1 : p.hauptwohnsitzSbg = false) (h2 : p.auslandVorher = false) :
    wahlberechtigt p wahltag = false := by
  simp [wahlberechtigt, auslandWahlberechtigt, h1, h2]

/-- Ohne Hauptwohnsitz in Salzburg (am Stichtag und am Wahltag) ist niemand wählbar. -/
theorem sbg_ohne_wohnsitz_nicht_waehlbar (p : Person) (wahltag : Datum) (h1 : p.hauptwohnsitzSbg = false)
    (h2 : p.hauptwohnsitzSbgAmWahltag = false) : waehlbar p wahltag = .nein := by
  unfold waehlbar
  split
  · simp only [wohnsitzWaehlbar, h1, h2]
    cases ausschluss p.urteile <;> rfl
  · rfl

/-- Person mit einem Urteil, dessen Ausschluss noch läuft. -/
def verurteiltPerson (u : Verurteilung) : Person :=
  { mustPerson with urteile := [⟨u, true, true, false⟩] }

/-- Sechs Monate und ein Tag unbedingt machen bei laufendem Ausschluss unwählbar, sechs Monate nicht; teilbedingt
bleibt offen. -/
theorem sbg_ausschluss_beispiel :
    waehlbar (verurteiltPerson (strafe .unbedingt 6 1)) ⟨2026, 3, 15⟩ = .nein ∧
      waehlbar (verurteiltPerson (strafe .unbedingt 6)) ⟨2026, 3, 15⟩ = .ja ∧
      waehlbar (verurteiltPerson (strafe .teilbedingt 8)) ⟨2026, 3, 15⟩ = .offen := by
  decide

/-- Zuzug oder Wegzug zwischen Stichtag und Wahltag: offen. -/
theorem sbg_zuzug_offen :
    waehlbar { mustPerson with hauptwohnsitzSbg := false } ⟨2026, 3, 15⟩ = .offen ∧
      waehlbar { mustPerson with hauptwohnsitzSbgAmWahltag := false } ⟨2026, 3, 15⟩ = .offen := by decide

/-- Entfallen die Rechtsfolgen (§ 37 Abs 2 Satz 1), ist die Person trotz der Strafe wählbar. -/
theorem sbg_rechtsfolgen_entfallen :
    waehlbar { mustPerson with urteile := [⟨strafe .unbedingt 8, true, true, true⟩] } ⟨2026, 3, 15⟩ = .ja := by decide
/-- Endet der Ausschluss zwischen Stichtag und Wahltag, hängt die Wählbarkeit an der Lesart: offen. -/
theorem sbg_ausschluss_endet_vor_wahl_offen :
    waehlbar { mustPerson with urteile := [⟨strafe .unbedingt 8, true, false, false⟩] } ⟨2026, 3, 15⟩ = .offen := by decide
/-- Am Tag vor dem 16. Geburtstag nicht wahlberechtigt, am Geburtstag schon; am Tag vor dem 18. nicht wählbar. -/
theorem sbg_wahlalter_entscheidung :
    wahlberechtigt mustPerson ⟨2016, 5, 31⟩ = false ∧ wahlberechtigt mustPerson ⟨2016, 6, 1⟩ = true ∧
      waehlbar mustPerson ⟨2018, 5, 31⟩ = .nein ∧ waehlbar mustPerson ⟨2018, 6, 1⟩ = .ja := by decide

end AustrianLawLean.SbgLTWO
