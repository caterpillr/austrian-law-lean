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

* **Kein Auslandsfall in § 17 (`ktn_ohne_hauptwohnsitz_kein_wahlrecht`):** § 17 hat im abgerufenen Text nur zwei Absätze und
  nennt keinen Fall des Wohnsitzes im Ausland (anders als Salzburg § 20 Abs 1 Z 2 und Tirol § 2 Abs 1 lit b). Wer am Stichtag
  keinen Hauptwohnsitz in Kärnten hat, ist nach dem Modell nicht wahlberechtigt. Das liest die Aufzählung in § 17 Abs 1 als
  abschließend; ob eine andere Vorschrift etwas anderes regelt, ist nicht gelesen.
* **Wahlalter am Wahltag (`ktn_wahlalter_am_wahltag`, `ktn_wahlalter_gegenlesart`):** Vollendung mit Beginn des Geburtstags
  (Lesart).

## Annahmen (Lesarten)

(1) Das Wahlalter am Tag der Wahl wird nach dem Beginn des Geburtstags beurteilt (`Datum.vollendetAmAnfang`, § 903 ABGB).
(2) Für das Wahlrecht
gelten die Voraussetzungen außer dem Alter zum Stichtag (§ 17 Abs 2); für die Wählbarkeit ist beim Hauptwohnsitz offen,
ob der Stichtag oder der Wahltag zählt (`wohnsitzWaehlbar`, `ktn_zuzug_offen`). (3) Der Ausschluss vom Wahlrecht ist Tatsache. (4) Für den
Ausschluss von der Wählbarkeit nennt § 39 keinen Zeitpunkt; das Modell vergleicht Stichtag und Wahltag
(`ktn_ausschluss_endet_vor_wahl_offen`).

## Übergang

Art. XV Abs 2 LGBl 25/2017: Auf bis zum Inkrafttreten von Art. V Z 6 begangene Vorsatztaten ist § 39 in der Fassung LGBl
85/2013 anzuwenden. Diese Fassung liegt nicht vor; ein laufendes Urteil wegen einer solchen Tat ergibt `offen`.

## Nicht modelliert

Der Widerruf der Nachsicht (§ 39 Abs 2 Satz 2), wann Rechtsfolgen entfallen (§ 39 Abs 2 Satz 1, Eingabe), der Stichtag (§ 1 Abs 2, nicht gelesen), die Wählerevidenz (§§ 21 ff), das Begehren auf Aufnahme ins Wählerverzeichnis, wenn der Ausschluss vom Wahlrecht nach dem Stichtag endet (§ 18 Abs 2), die Wahlkarte (§§ 36 ff), die Unterstützungserklärungen
für Kreiswahlvorschläge (§ 40 Abs 2), der Hauptwohnsitz im Einzelnen (Art 6 B-VG, nicht als Gesetz modelliert).

-/

-- Modultabelle: §§ 17, 39 Kärntner Landtagswahlordnung: Wahlrecht und Wählbarkeit | `ktn_zuzug_offen`, `ktn_alte_tat_offen`

namespace AustrianLawLean.KtnLWO

open AustrianLawLean.Grundlagen
open AustrianLawLean.LTWO
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ein Urteil mit den Tatsachen, die § 39 dazu nennt. -/
structure Urteil where
  /-- Die Verurteilung. -/
  verurteilung : Verurteilung
  /-- Der Ausschluss für dieses Urteil besteht am Stichtag (Vollzug oder Sechs-Monats-Frist). -/
  laeuftAmStichtag : Bool
  /-- Der Ausschluss für dieses Urteil besteht am Tag der Wahl. -/
  laeuftAmWahltag : Bool
  /-- Eintritt der Rechtsfolgen nach anderen Gesetzen ausgeschlossen, erloschen oder nachgesehen (§ 39 Abs 2 Satz 1). -/
  rechtsfolgenEntfallen : Bool
  /-- Tat nach dem Tag des Inkrafttretens des Art. V Z 6 LGBl 25/2017 begangen? Sonst gilt nach Art. XV Abs 2 die
  Fassung LGBl 85/2013, die das Modell nicht kennt. -/
  tatNachNovelle : Bool

/-- § 39 Abs 2 Satz 1: Entfallen die Rechtsfolgen, schließt das Urteil auch nicht von der Wählbarkeit aus. -/
def urteilsListe (laeuft : Urteil → Bool) (urteile : List Urteil) : List (Verurteilung × Bool) :=
  urteile.map fun u => (u.verurteilung, laeuft u && !u.rechtsfolgenEntfallen)

/-- § 39 nennt für den Ausschluss keinen Zeitpunkt: Stichtag und Wahltag sind zwei Lesarten. -/
def ausschluss (urteile : List Urteil) : Wertung :=
  lesarten (amTag (·.laeuftAmStichtag)) (amTag (·.laeuftAmWahltag))
where
  /-- Ausschluss an einem der beiden Zeitpunkte: neue Taten nach § 39, ein laufendes Urteil wegen einer alten Tat
  (Art. XV Abs 2) ist `offen`. -/
  amTag (laeuft : Urteil → Bool) : Wertung :=
    oder (wahlbarkeitsAusschluss (urteilsListe laeuft (urteile.filter (·.tatNachNovelle))))
      (if urteile.any (fun u => !u.tatNachNovelle && laeuft u && !u.rechtsfolgenEntfallen) then .offen else .nein)

/-- Tatsachen über eine Person. Alle Felder sind Pflicht; es gibt keine stillen Voreinstellungen. -/
structure Person where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Österreichische Staatsbürgerschaft (§ 17 Abs 1, § 39 Abs 1). -/
  staatsbuergerschaft : Bool
  /-- Hauptwohnsitz in Kärnten im Sinne des Art 6 Abs 3 und 4 B-VG am Stichtag (§ 17 Abs 1, § 39 Abs 1, § 17 Abs 2). -/
  hauptwohnsitzKaernten : Bool
  /-- Hauptwohnsitz in Kärnten auch am Tag der Wahl? Wird nur für die Wählbarkeit gelesen (Annahme 2). -/
  hauptwohnsitzKaerntenAmWahltag : Bool
  /-- Ausschluss vom Wahlrecht nach § 18 Abs 1 (Tatsache). -/
  wahlrechtAusgeschlossen : Bool
  /-- Gerichtliche Verurteilungen (§ 39), je Urteil mit den Tatsachen zu Stichtag und Wahltag. Eingabe nur für Urteile mit
  Vorsatz, Offizialdelikt, inländischem Gericht und Rechtskraft, ohne Widerruf der Nachsicht. -/
  urteile : List Urteil

/-- § 17 Abs 1 (Wahlberechtigung): Staatsbürgerschaft, Wahlalter am Tag der Wahl, kein Ausschluss, Hauptwohnsitz in Kärnten. -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Bool :=
  p.staatsbuergerschaft && Datum.vollendetAmAnfang p.geburt wahltag 16 && !p.wahlrechtAusgeschlossen &&
    p.hauptwohnsitzKaernten

/-- § 39 Abs 1 Satz 1, Hauptwohnsitz: Der Text bindet an den Stichtag ausdrücklich die Staatsbürgerschaft; ob „am Stichtag“
auch den Hauptwohnsitz meint, ist offen. Stimmen beide Zeitpunkte überein, entscheidet das; sonst `offen`. -/
def wohnsitzWaehlbar (p : Person) : Wertung :=
  if p.hauptwohnsitzKaernten = p.hauptwohnsitzKaerntenAmWahltag then ofBool p.hauptwohnsitzKaernten else .offen

/-- § 39 Abs 1 (Wählbarkeit): Staatsbürgerschaft am Stichtag, 18 am Tag der Wahl, Hauptwohnsitz in Kärnten, kein Ausschluss. -/
def waehlbar (p : Person) (wahltag : Datum) : Wertung :=
  if Datum.vollendetAmAnfang p.geburt wahltag 18 && p.staatsbuergerschaft then
    und (wohnsitzWaehlbar p) (nicht (ausschluss p.urteile))
  else .nein

/-- Musterperson ohne Besonderheiten. -/
def mustPerson : Person where
  geburt := ⟨2000, 6, 1⟩
  staatsbuergerschaft := true
  hauptwohnsitzKaernten := true
  hauptwohnsitzKaerntenAmWahltag := true
  wahlrechtAusgeschlossen := false
  urteile := []

/-- Wahlalter: am Geburtstag ist man wahlberechtigt, am Tag davor nicht. -/
theorem ktn_wahlalter_am_wahltag :
    Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 15⟩ 16 = true ∧
      Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 14⟩ 16 = false := by decide

/-- (Ausgewiesen) Ohne Hauptwohnsitz in Kärnten am Stichtag ist niemand wahlberechtigt. -/
theorem ktn_ohne_hauptwohnsitz_kein_wahlrecht (p : Person) (wahltag : Datum) (h : p.hauptwohnsitzKaernten = false) :
    wahlberechtigt p wahltag = false := by
  simp [wahlberechtigt, h]

/-- Ohne Hauptwohnsitz in Kärnten am Stichtag und am Wahltag ist niemand wählbar. -/
theorem ktn_ohne_wohnsitz_nicht_waehlbar (p : Person) (wahltag : Datum) (h : p.hauptwohnsitzKaernten = false)
    (h2 : p.hauptwohnsitzKaerntenAmWahltag = false) : waehlbar p wahltag = .nein := by
  unfold waehlbar
  split
  · simp only [wohnsitzWaehlbar, h, h2]
    cases ausschluss p.urteile <;> rfl
  · rfl

/-- Nicht-Leerheit: die Musterperson am 1. 6. 2018 (18 Jahre) ist wahlberechtigt und wählbar. -/
theorem ktn_muster_wahlberechtigt_und_waehlbar :
    wahlberechtigt mustPerson ⟨2018, 6, 1⟩ = true ∧ waehlbar mustPerson ⟨2018, 6, 1⟩ = .ja := by decide

/-- Wahlberechtigt, aber nicht wählbar: wer 17 Jahre alt ist (am Tag der Wahl 17). -/
theorem ktn_siebzehnjaehrige_nicht_waehlbar :
    wahlberechtigt mustPerson ⟨2017, 6, 1⟩ = true ∧ waehlbar mustPerson ⟨2017, 6, 1⟩ = .nein := by decide

/-- Gegenlesart zu Annahme (1): Nach dem Ablauf des Geburtstags (`Datum.vollendetNachAblauf`) wäre das Alter am Wahltag, der
der 16. Geburtstag ist, noch nicht vollendet. -/
theorem ktn_wahlalter_gegenlesart :
    Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 15⟩ 16 = true ∧
      Datum.vollendetNachAblauf ⟨2010, 3, 15⟩ ⟨2026, 3, 15⟩ 16 = false := by decide

/-- Person mit einem Urteil, dessen Ausschluss noch läuft. -/
def verurteiltPerson (u : Verurteilung) : Person :=
  { mustPerson with urteile := [⟨u, true, true, false, true⟩] }

/-- Sechs Monate und ein Tag unbedingt machen bei laufendem Ausschluss unwählbar, sechs Monate nicht; teilbedingt
bleibt offen. -/
theorem ktn_ausschluss_beispiel :
    waehlbar (verurteiltPerson (strafe .unbedingt 6 1)) ⟨2026, 3, 15⟩ = .nein ∧
      waehlbar (verurteiltPerson (strafe .unbedingt 6)) ⟨2026, 3, 15⟩ = .ja ∧
      waehlbar (verurteiltPerson (strafe .teilbedingt 8)) ⟨2026, 3, 15⟩ = .offen := by
  decide

/-- Tat vor der Novelle (Art. XV Abs 2 LGBl 25/2017): offen, auch wenn die Strafe nach neuem Recht nicht ausschlösse. -/
theorem ktn_alte_tat_offen :
    waehlbar { mustPerson with urteile := [⟨strafe .unbedingt 2, true, true, false, false⟩] } ⟨2026, 3, 15⟩ = .offen := by decide

/-- Zuzug oder Wegzug zwischen Stichtag und Wahltag: offen. -/
theorem ktn_zuzug_offen :
    waehlbar { mustPerson with hauptwohnsitzKaernten := false } ⟨2026, 3, 15⟩ = .offen ∧
      waehlbar { mustPerson with hauptwohnsitzKaerntenAmWahltag := false } ⟨2026, 3, 15⟩ = .offen := by decide

/-- Entfallen die Rechtsfolgen (§ 39 Abs 2 Satz 1), ist die Person trotz der Strafe wählbar. -/
theorem ktn_rechtsfolgen_entfallen :
    waehlbar { mustPerson with urteile := [⟨strafe .unbedingt 8, true, true, true, true⟩] } ⟨2026, 3, 15⟩ = .ja := by decide
/-- Endet der Ausschluss zwischen Stichtag und Wahltag, hängt die Wählbarkeit an der Lesart: offen. -/
theorem ktn_ausschluss_endet_vor_wahl_offen :
    waehlbar { mustPerson with urteile := [⟨strafe .unbedingt 8, true, false, false, true⟩] } ⟨2026, 3, 15⟩ = .offen := by decide
/-- Am Tag vor dem 16. Geburtstag nicht wahlberechtigt, am Geburtstag schon; am Tag vor dem 18. nicht wählbar. -/
theorem ktn_wahlalter_entscheidung :
    wahlberechtigt mustPerson ⟨2016, 5, 31⟩ = false ∧ wahlberechtigt mustPerson ⟨2016, 6, 1⟩ = true ∧
      waehlbar mustPerson ⟨2018, 5, 31⟩ = .nein ∧ waehlbar mustPerson ⟨2018, 6, 1⟩ = .ja := by decide

end AustrianLawLean.KtnLWO
