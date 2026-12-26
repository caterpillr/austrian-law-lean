import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.LTWO.Ausschluss
import AustrianLawLean.Landesverfassung.Wahlrecht

/-!
# Kärntner Landtagswahlordnung (K-LTWO): Wahlrecht (§ 17) und Wählbarkeit (§ 39)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 21. Dezember 2026 (Gesamtfassung), CC BY 4.0. Kärntner
Landtagswahlordnung – K-LTWO, LGBl Nr 191/1974 (Gesetzesnummer `20000022`). Dokumentnummern (NOR): § 17 `LKT40014935`,
§ 18 `LKT40016815` (Ausschluss vom Wahlrecht). § 39 (Wählbarkeit) `LKT40018439`, § 1 (Stichtag) `LKT40021234`. Übergang:
Art XV der Novelle LGBl 25/2017, `LKT40021295` (Anlage 6); frühere Fassung des § 39 (bis 30. Juni 2017) `LKT40009467`.

Zitate (wörtlich):
* **§ 1 Abs 2 (letzter Satz):** „Nach dem Stichtag bestimmen sich die in den §§ 9, 10, 12 und 24 dieses Gesetzes festgesetzten Fristen sowie die Voraussetzungen des Wahlrechts (§ 17 Abs. 1) und der Wählbarkeit (§ 39).“ Der Stichtag „muss am zweiundachtzigsten Tag vor dem Wahltag liegen“.
* **§ 17 Abs 1 (Satz 1):** „Wahlberechtigt sind alle österreichischen Staatsbürger, die am Tag der Wahl das 16. Lebensjahr vollendet haben, vom Wahlrecht nicht ausgeschlossen sind und in Kärnten den Hauptwohnsitz im Sinne des Art. 6 Abs. 3 und 4 B-VG haben.“
* **§ 17 Abs 2:** „Ob die Voraussetzungen nach Abs. 1 zutreffen, ist, abgesehen vom Wahlalter, nach dem Stichtag (§ 1 Abs. 2) zu beurteilen.“
* **§ 39 Abs 1 (Satz 1):** „Wählbar sind alle Personen, die am Stichtag die österreichische Staatsbürgerschaft besitzen, am Tag der Wahl das 18. Lebensjahr vollendet haben und in Kärnten den Hauptwohnsitz im Sinne des Art. 6 Abs. 3 und 4 B-VG haben.“
  Ausschluss: siehe `AustrianLawLean.LTWO.Ausschluss` (§ 39 Abs 1 Satz 2 bis Z 3; Frist „endet nach sechs Monaten“).
* **§ 18 Abs 1 (Wahlrecht):** „Vom Wahlrecht ist ausgeschlossen, wer durch ein inländisches Gericht vom Wahlrecht nach § 22 Abs. 1 NRWO ausgeschlossen wurde.“ (Tatsache als Eingabe.)
* **§ 39 Abs 1 in der Fassung LGBl 85/2013 (Auszug):** „[…] und nicht durch ein inländisches ordentliches Gericht wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen zu einer mehr als einjährigen Freiheitsstrafe rechtskräftig verurteilt worden sind. Der Ausschluss von der Wählbarkeit endet nach sechs Monaten.“ Abs 2: „Der Ausschluss von der Wählbarkeit tritt ferner nicht ein, soweit das ordentliche Gericht die Strafe bedingt nachgesehen hat.“
* **Art XV Abs 2 LGBl 25/2017:** „§ 39 K-LTWO in der Fassung des Gesetzes LGBl. Nr. 85/2013 ist auf bis zum Tag des Inkrafttretens des Art. V Z 6 mit Vorsatz begangene und von Amts wegen zu verfolgende gerichtlich strafbare Handlungen anzuwenden.“
* **Art 26 Abs 4 und Art 95 Abs 2 B-VG:** siehe `AustrianLawLean.Landesverfassung.Wahlrecht`.

## Rechtsprechung

Abgefragt im RIS (Vfgh, Suchworte ‚Landtagswahl Wahlberechtigung‘): keine Entscheidung, die § 17 oder § 39 dieser
Ordnung auslegt. Die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Zuzug nach dem Stichtag macht nicht wählbar (`ktn_zuzug_nach_stichtag`):** Nach § 1 Abs 2 bestimmen sich die
  Voraussetzungen der Wählbarkeit (§ 39) nach dem Stichtag, das Alter nach § 39 am Tag der Wahl.
* **Kein Auslandsfall in § 17 (`ktn_ohne_hauptwohnsitz_kein_wahlrecht`):** § 17 hat im abgerufenen Text nur zwei Absätze und
  nennt keinen Fall des Wohnsitzes im Ausland (anders als Salzburg § 20 Abs 1 Z 2 und Tirol § 2 Abs 1 lit b). Wer am Stichtag
  keinen Hauptwohnsitz in Kärnten hat, ist nach dem Modell nicht wahlberechtigt. Das liest die Aufzählung in § 17 Abs 1 als
  abschließend; ob eine andere Vorschrift etwas anderes regelt, ist nicht gelesen.
* **Vom Wahlrecht Ausgeschlossene sind nie sicher wählbar (`ktn_waehlbar_ja_wahlberechtigt`):** § 39 nennt den Ausschluss
  vom Wahlrecht nicht, und Art 9 K-LVG überlässt das Wahlrecht dem Landesgesetz. Nach Art 95 Abs 2 B-VG darf die Wählbarkeit
  aber nicht weiter gezogen sein als für den Nationalrat, wo nach Art 26 Abs 4 B-VG nur Wahlberechtigte wählbar sind. Ob
  daraus für Kärnten unmittelbar ein „nein“ folgt, entscheidet das Modell nicht: Ergebnis `offen` (`ktn_ausgeschlossen_offen`).
* **Alte Taten (`ktn_alte_tat`):** Für bis zum 1. Juli 2017 (Inkrafttreten) begangene Taten gilt § 39 in der Fassung LGBl
  85/2013: mehr als ein Jahr, bedingte Nachsicht schließt nicht aus.
* **Wahlalter am Wahltag (`ktn_wahlalter_am_wahltag`, `ktn_wahlalter_gegenlesart`):** Vollendung mit Beginn des Geburtstags
  (Lesart).

## Annahmen (Lesarten)

(1) Das Wahlalter am Tag der Wahl wird nach dem Beginn des Geburtstags beurteilt (`Datum.vollendetAmAnfang`, § 903 ABGB).
(2) Alle übrigen Voraussetzungen, auch Hauptwohnsitz und Ausschluss, sind Tatsachen zum Stichtag (§ 1 Abs 2, § 17 Abs 2).
(3) Der Ausschluss vom Wahlrecht ist Tatsache. (4) Teilbedingte Strafen: nach der alten Fassung ist bei mehr als einem Jahr
Gesamtdauer offen, welcher Teil zählt.

## Übergang

Art XV Abs 2 LGBl 25/2017: Auf bis zum Inkrafttreten von Art V Z 6 (1. Juli 2017) begangene Vorsatztaten ist § 39 in der
Fassung LGBl 85/2013 anzuwenden (`schliesstAusAlt`).

## Nicht modelliert

Der Widerruf der Nachsicht (§ 39 Abs 2 Satz 2), wann Rechtsfolgen entfallen (§ 39 Abs 2 Satz 1, Eingabe), die Berechnung des
Stichtags aus dem Wahltag, die Wählerevidenz (§§ 21 ff), das Begehren auf Aufnahme ins Wählerverzeichnis, wenn der
Ausschluss vom Wahlrecht nach dem Stichtag endet (§ 18 Abs 2), die Wahlkarte (§§ 36 ff), die Unterstützungserklärungen
für Kreiswahlvorschläge (§ 40 Abs 2), der Hauptwohnsitz im Einzelnen (Art 6 B-VG, nicht als Gesetz modelliert).

-/

-- Modultabelle: §§ 1, 17, 39 Kärntner Landtagswahlordnung: Wahlrecht und Wählbarkeit, Stichtag, Übergang | `ktn_zuzug_nach_stichtag`, `ktn_alte_tat`, `ktn_waehlbar_ja_wahlberechtigt`

namespace AustrianLawLean.KtnLWO

open AustrianLawLean.Grundlagen
open AustrianLawLean.LTWO
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ein Urteil mit den Tatsachen, die § 39 dazu nennt. -/
structure Urteil where
  /-- Die Verurteilung. -/
  verurteilung : Verurteilung
  /-- Der Ausschluss für dieses Urteil besteht am Stichtag (§ 1 Abs 2; Vollzug oder Sechs-Monats-Frist). -/
  laeuftAmStichtag : Bool
  /-- Eintritt der Rechtsfolgen nach anderen Gesetzen ausgeschlossen, erloschen oder nachgesehen (§ 39 Abs 2 Satz 1). -/
  rechtsfolgenEntfallen : Bool
  /-- Tat nach dem Tag des Inkrafttretens des Art V Z 6 LGBl 25/2017 (1. Juli 2017) begangen? Sonst gilt nach Art XV
  Abs 2 die Fassung LGBl 85/2013 (`schliesstAusAlt`). -/
  tatNachNovelle : Bool

/-- § 39 Abs 2 Satz 1: Entfallen die Rechtsfolgen, schließt das Urteil auch nicht von der Wählbarkeit aus. -/
def urteilsListe (urteile : List Urteil) : List (Verurteilung × Bool) :=
  urteile.map fun u => (u.verurteilung, u.laeuftAmStichtag && !u.rechtsfolgenEntfallen)

/-- § 39 Abs 1 und 2 in der Fassung LGBl 85/2013 (Art XV Abs 2 LGBl 25/2017): Ausschluss nur bei mehr als einem Jahr
Freiheitsstrafe, soweit sie nicht bedingt nachgesehen ist; die Regel zu §§ 304 bis 307b StGB gab es nicht. Teilbedingt
über ein Jahr: offen. -/
def schliesstAusAlt (v : Verurteilung) : Wertung :=
  match v.nachsicht with
  | .unbedingt => ofBool (v.dauer.uebersteigt 12)
  | .bedingt => .nein
  | .teilbedingt => if v.dauer.uebersteigt 12 then .offen else .nein

/-- Die alten Taten: jedes am Stichtag laufende Urteil wird an der alten Fassung gemessen. -/
def ausschlussAlt : List (Verurteilung × Bool) → Wertung
  | [] => .nein
  | u :: rest => oder (if u.2 then schliesstAusAlt u.1 else .nein) (ausschlussAlt rest)

/-- § 39 Abs 1 (neue Taten) und Art XV Abs 2 (alte Taten), beurteilt am Stichtag (§ 1 Abs 2). -/
def ausschluss (urteile : List Urteil) : Wertung :=
  oder (wahlbarkeitsAusschluss (urteilsListe (urteile.filter (·.tatNachNovelle))))
    (ausschlussAlt (urteilsListe (urteile.filter fun u => !u.tatNachNovelle)))

/-- Tatsachen über eine Person. Alle Felder sind Pflicht; es gibt keine stillen Voreinstellungen. -/
structure Person where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Österreichische Staatsbürgerschaft (§ 17 Abs 1, § 39 Abs 1). -/
  staatsbuergerschaft : Bool
  /-- Hauptwohnsitz in Kärnten im Sinne des Art 6 Abs 3 und 4 B-VG am Stichtag (§ 1 Abs 2, § 17 Abs 1 und 2, § 39 Abs 1). -/
  hauptwohnsitzKaernten : Bool
  /-- Ausschluss vom Wahlrecht nach § 18 Abs 1 (Tatsache). -/
  wahlrechtAusgeschlossen : Bool
  /-- Gerichtliche Verurteilungen (§ 39), je Urteil mit den Tatsachen zum Stichtag. Eingabe nur für Urteile mit
  Vorsatz, Offizialdelikt, inländischem Gericht und Rechtskraft, ohne Widerruf der Nachsicht. -/
  urteile : List Urteil

/-- § 17 Abs 1 (Wahlberechtigung): Staatsbürgerschaft, Wahlalter am Tag der Wahl, kein Ausschluss, Hauptwohnsitz in Kärnten. -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Bool :=
  p.staatsbuergerschaft && Datum.vollendetAmAnfang p.geburt wahltag 16 && !p.wahlrechtAusgeschlossen &&
    p.hauptwohnsitzKaernten

/-- § 1 Abs 2: Der Stichtag liegt am 82. Tag vor dem Wahltag. -/
def stichtagTageVorWahl : Nat := 82

/-- § 39 Abs 1 (Wählbarkeit): Staatsbürgerschaft, Hauptwohnsitz und Ausschluss am Stichtag (§ 1 Abs 2), 18 am Tag der
Wahl. Ist die Person vom Wahlrecht ausgeschlossen, ohne dass § 39 sie ausschließt, ist das Ergebnis `offen` (Art 95 Abs 2
mit Art 26 Abs 4 B-VG). -/
def waehlbar (p : Person) (wahltag : Datum) : Wertung :=
  if Datum.vollendetAmAnfang p.geburt wahltag 18 && p.staatsbuergerschaft && p.hauptwohnsitzKaernten then
    und (nicht (ausschluss p.urteile)) (if p.wahlrechtAusgeschlossen then .offen else .ja)
  else .nein

/-- Musterperson ohne Besonderheiten. -/
def mustPerson : Person where
  geburt := ⟨2000, 6, 1⟩
  staatsbuergerschaft := true
  hauptwohnsitzKaernten := true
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

/-- Ohne Hauptwohnsitz in Kärnten am Stichtag ist niemand wählbar. -/
theorem ktn_ohne_wohnsitz_nicht_waehlbar (p : Person) (wahltag : Datum) (h : p.hauptwohnsitzKaernten = false) :
    waehlbar p wahltag = .nein := by
  simp [waehlbar, h]

/-- **Satz (wählbar heißt wahlberechtigt):** Wer nach dem Modell sicher wählbar ist, ist auch wahlberechtigt. -/
theorem ktn_waehlbar_ja_wahlberechtigt (p : Person) (wahltag : Datum) (h : waehlbar p wahltag = .ja) :
    wahlberechtigt p wahltag = true := by
  unfold waehlbar at h
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true] at hc
    obtain ⟨⟨h18, hs⟩, hw⟩ := hc
    have h16 := Landesverfassung.Wahlrecht.vollendet_monoton p.geburt wahltag 16 18 (by omega) h18
    cases ha : p.wahlrechtAusgeschlossen
    · simp [wahlberechtigt, hs, hw, h16, ha]
    · rw [ha] at h
      revert h
      cases ausschluss p.urteile <;> simp [und, nicht]
  · simp at h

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
  { mustPerson with urteile := [⟨u, true, false, true⟩] }

/-- Sechs Monate und ein Tag unbedingt machen bei laufendem Ausschluss unwählbar, sechs Monate nicht; teilbedingt
bleibt offen. -/
theorem ktn_ausschluss_beispiel :
    waehlbar (verurteiltPerson (strafe .unbedingt 6 1)) ⟨2026, 3, 15⟩ = .nein ∧
      waehlbar (verurteiltPerson (strafe .unbedingt 6)) ⟨2026, 3, 15⟩ = .ja ∧
      waehlbar (verurteiltPerson (strafe .teilbedingt 8)) ⟨2026, 3, 15⟩ = .offen := by
  decide

/-- Tat vor der Novelle (Art XV Abs 2 LGBl 25/2017): Es gilt die Fassung LGBl 85/2013. Acht Monate unbedingt schließen
nicht aus (nach neuem Recht schon), zwölf Monate und ein Tag schon; bedingte 24 Monate nicht; teilbedingt über ein Jahr
ist offen. -/
theorem ktn_alte_tat :
    let alt := fun v : Verurteilung => { mustPerson with urteile := [⟨v, true, false, false⟩] }
    waehlbar (alt (strafe .unbedingt 8)) ⟨2026, 3, 15⟩ = .ja ∧
    waehlbar (alt (strafe .unbedingt 12)) ⟨2026, 3, 15⟩ = .ja ∧
    waehlbar (alt (strafe .unbedingt 12 1)) ⟨2026, 3, 15⟩ = .nein ∧
    waehlbar (alt (strafe .bedingt 24)) ⟨2026, 3, 15⟩ = .ja ∧
    waehlbar (alt (korruptionsStrafe .bedingt 8)) ⟨2026, 3, 15⟩ = .ja ∧
    waehlbar (alt (strafe .teilbedingt 12)) ⟨2026, 3, 15⟩ = .ja ∧
    waehlbar (alt (strafe .teilbedingt 12 1)) ⟨2026, 3, 15⟩ = .offen := by
  decide

/-- Zuzug nach dem Stichtag (am Stichtag kein Hauptwohnsitz in Kärnten): nicht wählbar und nicht wahlberechtigt. -/
theorem ktn_zuzug_nach_stichtag :
    waehlbar { mustPerson with hauptwohnsitzKaernten := false } ⟨2026, 3, 15⟩ = .nein ∧
      wahlberechtigt { mustPerson with hauptwohnsitzKaernten := false } ⟨2026, 3, 15⟩ = false := by decide

/-- Vom Wahlrecht ausgeschlossen: nicht wahlberechtigt, Wählbarkeit offen (nie `ja`). -/
theorem ktn_ausgeschlossen_offen :
    wahlberechtigt { mustPerson with wahlrechtAusgeschlossen := true } ⟨2026, 3, 15⟩ = false ∧
      waehlbar { mustPerson with wahlrechtAusgeschlossen := true } ⟨2026, 3, 15⟩ = .offen := by decide

/-- Entfallen die Rechtsfolgen (§ 39 Abs 2 Satz 1), ist die Person trotz der Strafe wählbar. -/
theorem ktn_rechtsfolgen_entfallen :
    waehlbar { mustPerson with urteile := [⟨strafe .unbedingt 8, true, true, true⟩] } ⟨2026, 3, 15⟩ = .ja := by decide
/-- Besteht der Ausschluss am Stichtag nicht mehr, ist die Person wählbar. -/
theorem ktn_ausschluss_vor_stichtag_beendet :
    waehlbar { mustPerson with urteile := [⟨strafe .unbedingt 8, false, false, true⟩] } ⟨2026, 3, 15⟩ = .ja := by decide
/-- Am Tag vor dem 16. Geburtstag nicht wahlberechtigt, am Geburtstag schon; am Tag vor dem 18. nicht wählbar. -/
theorem ktn_wahlalter_entscheidung :
    wahlberechtigt mustPerson ⟨2016, 5, 31⟩ = false ∧ wahlberechtigt mustPerson ⟨2016, 6, 1⟩ = true ∧
      waehlbar mustPerson ⟨2018, 5, 31⟩ = .nein ∧ waehlbar mustPerson ⟨2018, 6, 1⟩ = .ja := by decide

/-- Ein Urteil wegen einer alten Tat, dessen Ausschluss am Stichtag nicht mehr besteht, schließt nicht aus. -/
theorem ktn_alt_nicht_laufend : ausschlussAlt [(strafe .unbedingt 24, false)] = .nein := by decide

end AustrianLawLean.KtnLWO
