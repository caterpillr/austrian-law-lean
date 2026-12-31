import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.LTWO.Ausschluss
import AustrianLawLean.Landesverfassung.Wahlrecht

/-!
# Salzburger Landtagswahlordnung 1998: Wahlrecht (§ 20) und Wählbarkeit (§ 37)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 21. Dezember 2026 (Gesamtfassung), CC BY 4.0.
Salzburger Landtagswahlordnung 1998 – LTWO 1998, LGBl Nr 116/1998 (Gesetzesnummer `10001107`). Dokumentnummern (NOR):
§ 20 `LSB40026587`, § 37 `LSB40027533`, § 22 `LSB40014234`; Landes-Verfassungsgesetz 1999 Art 6 `LSB40026410`. § 4 ist der Stichtag
(§ 20 Abs 2). Der Ausschluss vom Wahlrecht steht in § 22 Abs 1 (nach § 446a StPO).

Zitate (wörtlich):
* **§ 20 Abs 1 (Einleitung und Z 1, 2):** „Wahlberechtigt sind alle österreichischen Staatsbürger, die spätestens am Tag der Wahl das 16. Lebensjahr vollendet haben, vom Wahlrecht nicht ausgeschlossen sind und 1. in einer Gemeinde des Landes Salzburg ihren Hauptwohnsitz haben oder 2. vor der Verlegung ihres Hauptwohnsitzes in das Ausland in einer Gemeinde des Landes Salzburg ihren Hauptwohnsitz hatten.“ Und: „Im Fall der Z 2 besteht die Wahlberechtigung für die Dauer des Aufenthaltes im Ausland, längstens aber für zehn Jahre.“
* **§ 20 Abs 2:** „Ob, das Wahlalter ausgenommen, die Voraussetzungen gemäß Abs. 1 vorliegen, ist nach dem Stichtag (§ 4) zu beurteilen.“
* **§ 37 Abs 1 Satz 1:** „Wählbar sind alle Personen, die am Stichtag die österreichische Staatsbürgerschaft besitzen, in einer Gemeinde des Landes Salzburg ihren Hauptwohnsitz haben und am Tag der Wahl das 18. Lebensjahr vollendet haben.“
  Ausschluss: siehe `AustrianLawLean.LTWO.Ausschluss` (gemeinsame Quelle für § 37 Abs 1 Satz 2 bis 4 und Abs 2).
* **Art 6 Abs 3 Sbg. L-VG 1999:** „Wählbar sind alle Wahlberechtigten gemäß Art 6 Abs 2 Z 1, die am Tag der Wahl das 18. Lebensjahr vollendet haben.“ (Z 1: Hauptwohnsitz in einer Gemeinde des Landes.)

## Rechtsprechung

Abgefragt im RIS (Vfgh, Suchworte ‚Landtagswahl Wahlberechtigung‘, elf Treffer): keine Entscheidung, die § 20 oder § 37
dieser Ordnung auslegt. Die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Wahlrecht ohne Wählbarkeit (`sbg_auslaender_wahlberechtigt_nicht_waehlbar`):** Ein Auslandsfall nach § 20 Abs 1 Z 2 bleibt
  wahlberechtigt, ist aber nicht wählbar (§ 37 Abs 1, Art 6 Abs 3 L-VG: Hauptwohnsitz im Land; Beispiel, der Allsatz zur
  Wählbarkeit ist `sbg_ohne_wohnsitz_nicht_waehlbar`).
* **Wählbar heißt wahlberechtigt (`sbg_waehlbar_ja_wahlberechtigt`):** Nach Art 6 Abs 3 L-VG sind nur Wahlberechtigte mit
  Hauptwohnsitz im Land wählbar; wer vom Wahlrecht ausgeschlossen ist, ist es nicht.
* **Die Grenze der zehn Jahre (`sbg_auslandszeit_grenze`):** 120 Monate sind noch zulässig, ein Tag mehr nicht (Lesart:
  gezählt seit der Verlegung des Hauptwohnsitzes).
* **Wahlalter am Wahltag selbst (`sbg_wahlalter_am_wahltag`, `sbg_wahlalter_gegenlesart`):** Nach der Lesart des Modells ist
  das 16. Lebensjahr am Geburtstag vollendet, nach der Gegenlesart erst mit dessen Ablauf.

## Fassung ab 1. Jänner 2027 (LGBl. Nr. 142/2026)

§ 37 Abs 1 nennt ab 2027 die drei Fälle des Ausschlusses in einem Satz (bisher Abs 1 Satz 2 und Abs 2): `AustrianLawLean.LTWO.schliesstAus`
rechnet unverändert. Abs 2 Satz 2 ordnet neu den Ausschluss mit dem Widerruf der bedingten Nachsicht an
(`ausschlussNachWiderrufEingetreten`); `waehlbar` berücksichtigt diesen Ausschluss nicht, er ist daneben zu prüfen. § 20 ist nicht geändert. Die Wahlbezirke heißen nun Stimmbezirke und Wahlkreise. Der konsolidierte RIS-Text von § 37 (`LSB40027533`) enthielt am 31. Dezember 2026 die neue Fassung noch nicht; zitiert ist die
Kundmachung. Nicht
gerechnet: die übrigen Änderungen (Wahlkarte, Briefwahl, Wählerverzeichnis, §§ 91a und 91b).

## Annahmen (Lesarten)

(1) Das Wahlalter wird nach der Lesart des Beginns des Geburtstags beurteilt (`Datum.vollendetAmAnfang`, § 903 ABGB); die
Gegenlesart des Ablaufs zeigt `sbg_wahlalter_gegenlesart`. (2) Für das Wahlrecht sind die Voraussetzungen außer dem Alter zum
Stichtag zu beurteilen (§ 20 Abs 2). Für die Wählbarkeit liest das Modell „am Stichtag“ in § 37 Abs 1 Satz 1 auf die
Staatsbürgerschaft und den Hauptwohnsitz; dazu Art 6 Abs 3 L-VG (wählbar sind die Wahlberechtigten) mit § 20 Abs 2 (deren
Voraussetzungen nach dem Stichtag). Wer erst nach dem Stichtag zuzieht, ist nicht wählbar (`sbg_zuzug_nach_stichtag`). (3) Die Auslandszeit zählt seit der Verlegung
des Hauptwohnsitzes, in Monaten und Tagen. (4) „Ausschluss vom Wahlrecht“ (§ 20 Abs 1 Einleitung) ist Tatsache. (5) Für den Ausschluss von der Wählbarkeit nennt
§ 37 keinen Zeitpunkt; das Modell vergleicht Stichtag und Wahltag (`sbg_ausschluss_endet_vor_wahl_offen`). (6) Der Satz
zum Ende nach sechs Monaten steht in Abs 1; dass er auch für Abs 2 Z 3 gilt, liegt in der Tatsache je Urteil (Lesart).

## Nicht modelliert

Der Stichtag (§ 4) und die Wählerevidenz (§§ 22a bis 30), das Begehren auf Aufnahme ins Wählerverzeichnis, wenn der Ausschluss vom Wahlrecht nach dem Stichtag endet (§ 22 Abs 2), die Wahlkarte (§§ 34 bis 36), die Voraussetzungen des Ausschlusses
vom Wahlrecht (§ 22), die Sechs-Monats-Frist des § 37 Abs 1 (Tatsache als Eingabe).

-/

-- Modultabelle: §§ 20, 37 Salzburger Landtagswahlordnung 1998, Art 6 L-VG: Wahlrecht und Wählbarkeit | `sbg_ohne_wohnsitz_nicht_waehlbar`, `sbg_zuzug_nach_stichtag`, `sbg_waehlbar_ja_wahlberechtigt`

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
  /-- Hauptwohnsitz in einer Gemeinde des Landes Salzburg am Stichtag (§ 20 Abs 1 Z 1 und Abs 2, § 37 Abs 1, Annahme 2). -/
  hauptwohnsitzSbg : Bool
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

/-- § 37 Abs 1 Satz 1 bis 4 und Art 6 Abs 3 L-VG (Wählbarkeit): Staatsbürgerschaft und Hauptwohnsitz am Stichtag, kein
Ausschluss vom Wahlrecht, 18 am Tag der Wahl, und kein Ausschluss durch Verurteilung. Die Auslandsregel des § 20 gilt hier
nicht. -/
def waehlbar (p : Person) (wahltag : Datum) : Wertung :=
  if Datum.vollendetAmAnfang p.geburt wahltag 18 && p.staatsbuergerschaft && p.hauptwohnsitzSbg &&
      !p.wahlrechtAusgeschlossen then
    nicht (ausschluss p.urteile)
  else .nein

/-- Beispielperson ohne Besonderheiten (Muster für Sätze und Fragen). -/
def mustPerson : Person where
  geburt := ⟨2000, 6, 1⟩
  staatsbuergerschaft := true
  hauptwohnsitzSbg := true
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
  { mustPerson with hauptwohnsitzSbg := false, auslandVorher := true, aufenthaltImAusland := true, auslandDauer := ⟨m, t⟩ }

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

/-- Ohne Hauptwohnsitz in Salzburg am Stichtag ist niemand wählbar. -/
theorem sbg_ohne_wohnsitz_nicht_waehlbar (p : Person) (wahltag : Datum) (h : p.hauptwohnsitzSbg = false) :
    waehlbar p wahltag = .nein := by
  simp [waehlbar, h]

/-- **Satz (wählbar heißt wahlberechtigt):** Wer nach dem Modell wählbar ist, ist auch wahlberechtigt. -/
theorem sbg_waehlbar_ja_wahlberechtigt (p : Person) (wahltag : Datum) (h : waehlbar p wahltag = .ja) :
    wahlberechtigt p wahltag = true := by
  unfold waehlbar at h
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true] at hc
    obtain ⟨⟨⟨h18, hs⟩, hw⟩, ha⟩ := hc
    have h16 := Landesverfassung.Wahlrecht.vollendet_monoton p.geburt wahltag 16 18 (by omega) h18
    simp [wahlberechtigt, hs, hw, h16, ha]
  · simp at h

/-- **Satz (Altersgrenze der Landesverfassung):** Wer wählbar ist, erfüllt das passive Wahlalter des Art 6 Abs 3 L-VG
(`Landesverfassung.Wahlrecht`; dort ist nur das Alter geprüft). -/
theorem sbg_waehlbar_ja_alter_verfassung (p : Person) (wahltag : Datum) (h : waehlbar p wahltag = .ja) :
    Landesverfassung.Wahlrecht.passivesWahlrecht .salzburg p.geburt wahltag = .ja := by
  unfold waehlbar at h
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true] at hc
    simp [Landesverfassung.Wahlrecht.passivesWahlrecht, Landesverfassung.Wahlrecht.passivesWahlalter,
      Landesverfassung.Wahlrecht.urteil, Landesverfassung.Tabelle.zelle, hc.1.1.1]
  · simp at h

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

/-- Zuzug nach dem Stichtag (am Stichtag kein Hauptwohnsitz im Land): nicht wählbar und nicht wahlberechtigt. -/
theorem sbg_zuzug_nach_stichtag :
    waehlbar { mustPerson with hauptwohnsitzSbg := false } ⟨2026, 3, 15⟩ = .nein ∧
      wahlberechtigt { mustPerson with hauptwohnsitzSbg := false } ⟨2026, 3, 15⟩ = false := by decide

/-- Vom Wahlrecht ausgeschlossen: weder wahlberechtigt noch wählbar. -/
theorem sbg_ausgeschlossen_nicht_waehlbar :
    wahlberechtigt { mustPerson with wahlrechtAusgeschlossen := true } ⟨2026, 3, 15⟩ = false ∧
      waehlbar { mustPerson with wahlrechtAusgeschlossen := true } ⟨2026, 3, 15⟩ = .nein := by decide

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

/-! ## Widerruf der bedingten Nachsicht (§ 37 Abs 2 Satz 2, ab 1. Jänner 2027) -/

/-- § 37 Abs 2 Satz 2 in der Fassung LGBl. Nr. 142/2026: ‚Wird die bedingte Nachsicht widerrufen, so tritt mit dem Tag der
Rechtskraft dieses Beschlusses der Ausschluss von der Wählbarkeit ein.‘ Ist durch den Widerruf am Tag `tag` der Ausschluss
eingetreten? Ob er später wieder endet (§ 37 Abs 1), rechnet die Funktion nicht. Sie antwortet `ja` nur für Strafen über
sechs Monaten; bei kürzeren ist offen, ob der Satz sie meint (Lesart: die Grenzen des Abs 1 für unbedingte Strafen).
Beschlüsse, die vor 2027 rechtskräftig wurden: `offen`. Sind die Rechtsfolgen nach anderen Gesetzen ausgeschlossen, erloschen
oder nachgesehen (Abs 2 Satz 1, `rechtsfolgenEntfallen`), schließt auch der Widerruf nicht aus. `none` für Tage vor 2027. -/
def ausschlussNachWiderrufEingetreten (tag rechtskraftWiderruf : Datum) (v : Verurteilung)
    (rechtsfolgenEntfallen : Bool) : Option Wertung :=
  if Datum.lt tag ⟨2027, 1, 1⟩ then none
  else some (
    if rechtsfolgenEntfallen || v.nachsicht = .unbedingt then .nein
    else if Datum.lt tag rechtskraftWiderruf then .nein
    else if Datum.lt rechtskraftWiderruf ⟨2027, 1, 1⟩ then .offen
    else if v.dauer.uebersteigt 6 then .ja else .offen)

theorem sbg_widerruf_grenze :
    ausschlussNachWiderrufEingetreten ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ (strafe .bedingt 8) false = some .ja ∧
    ausschlussNachWiderrufEingetreten ⟨2027, 2, 28⟩ ⟨2027, 3, 1⟩ (strafe .bedingt 8) false = some .nein ∧
    ausschlussNachWiderrufEingetreten ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ (strafe .bedingt 6) false = some .offen ∧
    ausschlussNachWiderrufEingetreten ⟨2027, 3, 1⟩ ⟨2026, 12, 31⟩ (strafe .bedingt 8) false = some .offen ∧
    ausschlussNachWiderrufEingetreten ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ (strafe .unbedingt 8) false = some .nein ∧
    ausschlussNachWiderrufEingetreten ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ (strafe .bedingt 8) true = some .nein ∧
    ausschlussNachWiderrufEingetreten ⟨2026, 12, 31⟩ ⟨2026, 12, 1⟩ (strafe .bedingt 8) false = none := by decide

end AustrianLawLean.SbgLTWO
