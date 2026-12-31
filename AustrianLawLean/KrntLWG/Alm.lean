import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärnten: Kärntner Landwirtschaftsgesetz (K-LWG), Almdefinition und Almkataster (§ 6b Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000242, geltende Fassung am 30. Dezember 2026. Dokumentnummer des § 6b:
`LKT40015134` (ab 16. Dezember 2020, LGBl. Nr. 106/2020). Die Fassung vom 1. Dezember 2018 bis 15. Dezember 2020 (`LKT40012691`) enthält
keine Mindestfläche (geprüft: das Wort „Hektar“ kommt in ihr nicht vor). Davor ist die Fassung nicht gelesen.

Wortlaut § 6b Abs 3 (wörtlich, Auszug): Almen sind landwirtschaftliche Kulturflächen im Sinne des § 2 Abs 3 und 4 des Kärntner
Kulturflächenschutzgesetzes, „die sich wegen ihrer Entfernung zum Heimatgut und zur Siedlungszone und wegen ihrer Höhenlage und der
durch die klimatischen Verhältnisse verkürzten Vegetationsperioden zur weidewirtschaftlichen Nutzung oder zur Mahd eignen und zumindest
eine Gesamtfläche von fünf Hektar oder zumindest eine Futterfläche von drei Hektar aufweisen“.

## Annahmen (Lesarten)

* „Zumindest“ macht die Grenzen inklusiv: genau fünf Hektar Gesamtfläche oder genau drei Hektar Futterfläche genügen.
* Die beiden Flächen sind Alternativen („oder“): eine davon genügt. Das Flächenmerkmal ist aber notwendig: Fehlt es, ist es nein,
  unabhängig von der Eignung.
* Flächen in Quadratmetern (fünf Hektar = 50 000 m², drei Hektar = 30 000 m²), damit keine Rundung nötig ist.
* Die Flächenmerkmale gelten für die Kulturfläche der Alm selbst. Was § 6b Abs 3 als „sonstige dazugehörige Grundflächen, Gebäude und andere Anlagen“
  nennt, zählt nicht zu den fünf bzw. drei Hektar und wird nicht als eigene Alm geprüft; die Eingabe `gesamtM2` ist die
  Kulturfläche ohne sie.
* Die Eigenschaft als Kulturfläche (Kärntner Kulturflächenschutzgesetz § 2 Abs 3 und 4) und die Eignung (Entfernung, Höhenlage,
  Vegetationsperiode) sind Wertungseingaben, je ohne Voreinstellung. Das Kulturflächenschutzgesetz ist nicht modelliert.

## Rechtsprechung

RIS-Suche am 30. Dezember 2026: Volltextsuche ‚Almkataster‘ beim Lvwg (4 Treffer, zum Flurverfassungs- und
Grundverkehrsrecht) und beim Vwgh (8 Treffer, zu Agrarbeihilfen und Weidewirtschaft); nach den Trefferlisten keiner zu § 6b K-LWG,
die Texte sind nicht gelesen. Keine Rechtssätze eingebunden.

## Befunde

* Eine Kulturfläche unter fünf Hektar Gesamtfläche und unter drei Hektar Futterfläche ist keine Alm im Sinne des § 6b Abs 3, auch wenn
  Kulturfläche und Eignung feststehen.
* An beiden Grenzen entscheidet der Wert: 49 999 m² Gesamtfläche (mit Futterfläche 29 999 m²) genügen nicht, 50 000 m² genügen
  (`alm_grenze_gesamt`, `alm_grenze_gesamt_unter`, `alm_grenze_futter`). Die Grenze gilt nur seit 16. Dezember 2020; für frühere Tage gibt `almNachAm` `none`.

## Nicht modelliert

* § 6b Abs 1, 2, 4 bis 8 (Führung des Almkatasters, Inhalt, Auskunftspflicht des Eigentümers nach Abs 5, Einsicht und Übermittlung nach Abs 6 und 7 lit a für Eigentümer und Nutzungsberechtigte, Aufbewahrung, Verordnung). Nicht modelliert, weil sie keine Fläche und keine Frist rechnen; Auskunfts- und Einsichtsrechte stehen aus.
* § 6a (Förderung der Almwirtschaft, Maßnahmen „insbesondere“): eine Befugnis des Landes, keine Pflicht und kein Anspruch.
* § 2 Abs 3 und 4 des Kärntner Kulturflächenschutzgesetzes: als Wertungseingabe `kulturflaeche`.
* Die Fassung vor dem 16. Dezember 2020 (ohne Mindestfläche) ist nicht als Rechtsfolge gerechnet.

## Geltungsbeginn

Die Mindestfläche gilt seit 16. Dezember 2020 (LGBl. Nr. 106/2020). Für Tage davor antwortet `almNachAm` mit `none`.

Suche am 31. Dezember 2026 im RIS (Landesrecht konsolidiert, Stand 15. Jänner 2027) nach Verordnungen und späteren Gesetzen, die an dieser Regel etwas ändern: nichts gefunden.

## Stellen

@nicht-modelliert 10000242/p6b/abs1-2: Führung des Almkatasters; Verwaltungsaufgabe.
@key 10000242/p6b/abs3
@nicht-modelliert 10000242/p6b/abs4: Eintragung und Inhalt des Katasters; Datenverzeichnis ohne Rechenfolge.
@nicht-modelliert 10000242/p6b/abs5: Auskunftspflicht; Pflicht ohne Frist.
@nicht-modelliert 10000242/p6b/abs6-7: Einsicht und Übermittlung; Datenschutz- und Verfahrensrecht.
@nicht-modelliert 10000242/p6b/abs8: Verordnungsermächtigung.

-/

namespace AustrianLawLean.KrntLWG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Mindestgesamtfläche einer Alm: fünf Hektar, in Quadratmetern. -/
def mindestGesamtM2 : Nat := 50000

/-- Mindestfutterfläche einer Alm: drei Hektar, in Quadratmetern. -/
def mindestFutterM2 : Nat := 30000

/-- Flächenmerkmal des § 6b Abs 3: Gesamtfläche mindestens fünf Hektar oder Futterfläche mindestens drei Hektar. -/
def flaecheReicht (gesamtM2 futterM2 : Nat) : Bool :=
  decide (mindestGesamtM2 ≤ gesamtM2 ∨ mindestFutterM2 ≤ futterM2)

/-- Almdefinition nach § 6b Abs 3 (Fassung ab 16. Dezember 2020): Kulturfläche und Eignung müssen beide vorliegen, und das Flächenmerkmal
    ist notwendig. -/
def almNach (kulturflaeche eignung : Wertung) (gesamtM2 futterM2 : Nat) : Wertung :=
  if flaecheReicht gesamtM2 futterM2 then Wertung.und kulturflaeche eignung else nein

/-- Die Fassung ab 16. Dezember 2020 (`LKT40015134`); davor nicht gelesen. -/
def almNachAm (stichtag : Datum) (kulturflaeche eignung : Wertung) (gesamtM2 futterM2 : Nat) : Option Wertung :=
  if Datum.lt stichtag ⟨2020, 12, 16⟩ then none else some (almNach kulturflaeche eignung gesamtM2 futterM2)

/-- Ausgewiesen (entfaltet die Definition): Fehlt das Flächenmerkmal, ist es nein, auch wenn Kulturfläche und Eignung offen sind. -/
theorem alm_flaeche_fehlt_nein (k e : Wertung) (g f : Nat) (h : flaecheReicht g f = false) :
    almNach k e g f = nein := by
  unfold almNach
  simp [h]

/-- Grenze Gesamtfläche: genau fünf Hektar genügen. -/
theorem alm_grenze_gesamt : almNach ja ja 50000 0 = ja := by decide

/-- Grenze Gesamtfläche: 49 999 Quadratmeter genügen nicht (Futterfläche auch zu klein). -/
theorem alm_grenze_gesamt_unter : almNach ja ja 49999 29999 = nein := by decide

/-- Grenze Futterfläche: genau drei Hektar genügen. -/
theorem alm_grenze_futter : almNach ja ja 30000 30000 = ja := by decide

/-- Beispiel: Kulturfläche ja, Eignung noch nicht geprüft, Gesamtfläche fünf Hektar: offen. -/
theorem beispiel_alm_eignung_offen : almNach ja offen 50000 0 = offen := by decide

/-- Beispiel: Fläche zu klein schlägt die offene Eignung: nein, nicht offen. -/
theorem beispiel_alm_nein_schlaegt_offen : almNach offen offen 49999 29999 = nein := by decide

/-- Die Flächenbedingung ist monoton: größere Flächen genügen, wenn kleinere genügten. -/
theorem alm_flaeche_monoton {g g' f f' : Nat} (hg : g ≤ g') (hf : f ≤ f') (h : flaecheReicht g f = true) :
    flaecheReicht g' f' = true := by
  unfold flaecheReicht at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Beispiel: 50 000 m² Gesamtfläche genügen, also auch 60 000 m². -/
theorem beispiel_alm_flaeche_monoton : flaecheReicht 60000 0 = true :=
  alm_flaeche_monoton (g := 50000) (g' := 60000) (f := 0) (f' := 0) (by decide) (by decide) (by decide)

/-- Beispiel Stichtag: 2018 gab es keine Mindestfläche im Text, hier `none`. -/
theorem beispiel_alm_stichtag_vorher : almNachAm ⟨2018, 6, 1⟩ ja ja 0 0 = none := by decide

/-- Beispiel Stichtag: ab 2021 gilt die Fläche; 0 m² genügen nicht, also nein. -/
theorem beispiel_alm_stichtag_nachher : almNachAm ⟨2021, 1, 1⟩ ja ja 0 0 = some nein := by decide

/-- Grenztag: am 15. Dezember 2020 gilt noch die Fassung ohne Mindestfläche (`none`). -/
theorem beispiel_alm_stichtag_vorabend : almNachAm ⟨2020, 12, 15⟩ ja ja 0 0 = none := by decide

/-- Grenztag: am 16. Dezember 2020 gilt die Mindestfläche (`some nein` bei 0 m²). -/
theorem beispiel_alm_stichtag_grenztag : almNachAm ⟨2020, 12, 16⟩ ja ja 0 0 = some nein := by decide

end AustrianLawLean.KrntLWG
