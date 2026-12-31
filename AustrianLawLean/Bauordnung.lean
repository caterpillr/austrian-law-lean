import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Bauen
import AustrianLawLean.WrBO.Querschnitt
import AustrianLawLean.NOeBO.Querschnitt
import AustrianLawLean.OoeBauO.Querschnitt
import AustrianLawLean.SbgBauPolG.Querschnitt
import AustrianLawLean.StmkBauG.Querschnitt
import AustrianLawLean.TBO.Querschnitt
import AustrianLawLean.VbgBauG.Querschnitt
import AustrianLawLean.KBO.Querschnitt
import AustrianLawLean.BgldBauG.Querschnitt

/-!
# Bauen am eigenen Grund nach Bundesland (alle neun Bauordnungen im Vergleich)

Das Baurecht ist Landesrecht: Jedes der neun Länder hat eine eigene Bauordnung. Dieses Modul legt die
neun Querschnitte nebeneinander (`WrBO`, `NOeBO`, `OoeBauO`, `SbgBauPolG`, `StmkBauG`, `TBO`, `VbgBauG`,
`KBO`, `BgldBauG`) und beantwortet für fünf Vorhaben auf dem eigenen Grundstück (Gartenhaus,
Schwimmbecken, Photovoltaikanlage, Carport, Einfriedung), was das Baurecht verlangt: Baubewilligung
(auch im vereinfachten Verfahren), Bauanzeige, Mitteilung oder nichts (`Verfahren`). Wien ist für diese
Vorhaben vollständig modelliert (§§ 60, 62, 62a BO für Wien), die übrigen acht Länder im Querschnitt.

**Ehrlichkeit:** `none` heißt „das Modell weiß es nicht“ (das Gesetz regelt es anders oder gar nicht,
oder die Abgrenzung ist ein unbestimmter Rechtsbegriff). `some .frei` heißt dagegen ausdrücklich: nach
der Bauordnung weder Bewilligung noch Anzeige noch Mitteilung. Raumordnung, Naturschutz,
Elektrizitätsrecht, Nachbarrechte und die inhaltlichen Bauvorschriften (Abstände, Höhen, Bebauungsplan)
gelten auch bei „frei“ weiter. **Photovoltaik:** `verfahren` und die Befunde unten rechnen die Rechtslage bis
31. Dezember 2026. Ab 1. Jänner 2027 entscheidet bundesweit das Erneuerbaren-Ausbau-Beschleunigungsgesetz
(`EABG.Verfahren.verfahren`; die Dachanlage am Haus ist frei); `verfahrenAm` gibt dann für Photovoltaik keine Antwort
der Länder mehr. In Kärnten hat zusätzlich LGBl. Nr. 96/2026 die Bauordnung selbst geändert (`KBO.verfahrenAm`).
Schutzzonen und Ortsbild sind keine Rechenwerte, sondern der Parameter
`Lage.schutzzone`; wo ein Querschnitt sie nicht abbildet, ist die Antwort `none`.

## Befunde über alle neun Länder

* **Ein Gartenhaus mit 10 m² und 2,50 m Höhe braucht nirgends eine Baubewilligung
  (`gartenhaus_10qm_nie_bewilligung`):** Frei ist es in Wien, Niederösterreich, Oberösterreich,
  Salzburg und Tirol; mitgeteilt wird es in der Steiermark, in Kärnten und im Burgenland, angezeigt in
  Vorarlberg (`gartenhaus_10qm_frei_nur_in`). Das gilt für die Annahmen des Modells: Hausgarten im
  Bauland, ein einziges Häuschen, nicht Wohnzwecken dienend, freistehend (also an mindestens drei Seiten
  von außen zugänglich, Tirol), längste Seite höchstens 4 m (Salzburg: ein 5 m langes und 2 m breites
  Häuschen mit 10 m² ist dort bewilligungspflichtig, `gartenhaus_sbg_laengste_seite`), keine
  Schutzzone, Abstände eingehalten.
* **Die Grenzen liegen verschieden (`gartenhaus_wien_12_noe_10`, `gartenhaus_noe_3m_wien_2_5m`):**
  Wien befreit Gartenhäuser bis 12 m², aber nur bis 2,50 m Höhe; Niederösterreich nur bis 10 m², dafür bis
  3 m Höhe. Ein 11 m² großes Häuschen mit 2,40 m ist in Wien frei, in Niederösterreich
  bewilligungspflichtig; ein 9 m² großes mit 2,80 m ist es umgekehrt.
* **Schwimmbecken (`pool_40m3`, `pool_55m3_wien_noe`, `pool_nahe_grenze_noe_wien`):** Ein Becken mit
  40 m³ (20 m² Wasserfläche, 1,40 m Tiefe, geländegleich, 5 m von der Grenze) ist in Wien,
  Niederösterreich und Oberösterreich frei; Steiermark, Kärnten und Burgenland verlangen eine Mitteilung,
  Vorarlberg eine Anzeige; Salzburg und Tirol sind nicht modelliert (`none`). Bei 55 m³ ist es in Wien
  (Grenze 60 m³) frei, in Niederösterreich (Grenze 50 m³) bewilligungspflichtig; bei nur 2 m Abstand zur
  Nachbargrenze ist es in Niederösterreich frei, in Wien nicht.
* **Photovoltaik auf dem Dach (`pv_8kw_dach`):** Eine dachparallele Anlage mit 8 kW auf einem
  Dach im Hausgarten ist in Wien, Niederösterreich, Oberösterreich, Salzburg und Vorarlberg frei, in der
  Steiermark und in Kärnten (dort bis 31. Dezember 2026) mitteilungspflichtig; Tirol und Burgenland sind nicht modelliert.
* **Schutzzone nie „frei“ bei Photovoltaik (`pv_schutzzone_nie_frei`):** In einer einsehbaren Schutzzone
  ohne elektrizitätsrechtliche Pflicht ist die Antwort in keinem Land „frei“: Wien verlangt die
  Baubewilligung, Niederösterreich das vereinfachte Verfahren, Salzburg bei freistehenden Anlagen die
  Baubewilligung; die übrigen Länder sind in der Schutzzone nicht modelliert (`none`).
* **Einfriedung und Carport (`einfriedung_120_zaun`, `carport_20qm`):** Ein 1,20 m hoher Zaun gegen den
  Nachbarn ist in Wien, Oberösterreich, Salzburg, Tirol und Vorarlberg frei, in Niederösterreich im
  vereinfachten Verfahren, in Steiermark, Kärnten und Burgenland mitteilungspflichtig. Ein Carport mit 20 m²
  und 2,50 m ist in Wien frei, in Oberösterreich anzeigepflichtig, in der Steiermark, in Kärnten und im
  Burgenland mitteilungspflichtig; Niederösterreich, Salzburg, Tirol und Vorarlberg sind `none`.
* **Alle neun Länder beantworten das 10-m²-Gartenhaus (`gartenhaus_alle_laender_erfasst`):** Für dieses
  Gartenhaus im Hausgarten liefert jedes Land ein Ergebnis; bei Schwimmbecken, Photovoltaik und Carport
  bleibt es in einzelnen Ländern `none` (`pool_sbg_tirol_nicht_modelliert`).

## Nicht modelliert

* Steiermark: Das vereinfachte Verfahren setzt die Zustimmung der angrenzenden Grundstückseigentümer voraus, auch
  jener, die nur durch ein schmales Grundstück bis zu 6 m Breite getrennt sind (§ 33 Abs 2 Z 1 und Abs 5 Stmk. BauG); ein
  Gartenhaus im Bauland mit höchstens 40 m² und mehr als 5,0 m Firsthöhe bleibt ohne Antwort.
* Alles, was in den Dateiköpfen der Länder steht (Schutzzonen außer in Wien, Niederösterreich und
  Salzburg, Ortsbild, Wohnnutzung, mehrere Vorhaben je Wohnung, Verordnungen der Gemeinden).
* Strafen und Folgen eines Schwarzbaus, Nachbarrechte, Fristen der Anzeigeverfahren, Bauführerpflichten.
* Die übrigen Vorhaben der Bauordnungen (Zubauten, Umbauten, Abbruch, Heizungen, Werbung …).
* Die Annahmen der Typen in `Grundlagen.Bauen` (zum Beispiel: das Gartenhaus ist ein freistehendes,
  ebenerdiges, eingeschossiges Gebäude ohne Wohnnutzung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Ländervergleich der neun Bauordnungen (Gartenhaus, Pool, PV, Carport, Einfriedung) | `gartenhaus_10qm_nie_bewilligung`, `gartenhaus_10qm_frei_nur_in`, `pool_40m3`, `pv_schutzzone_nie_frei`

namespace AustrianLawLean.Bauordnung

open Grundlagen Grundlagen.Bauen

/-- Was verlangt das Baurecht des Landes für das Vorhaben? `none`: Das Modell weiß es nicht. -/
def verfahren (land : Bundesland) (v : Vorhaben) (l : Lage) : Option Verfahren :=
  match land with
  | .burgenland        => BgldBauG.verfahren v l
  | .kaernten          => KBO.verfahren v l
  | .niederoesterreich => NOeBO.verfahren v l
  | .oberoesterreich   => OoeBauO.verfahren v l
  | .salzburg          => SbgBauPolG.verfahren v l
  | .steiermark        => StmkBauG.verfahren v l
  | .tirol             => TBO.verfahren v l
  | .vorarlberg        => VbgBauG.verfahren v l
  | .wien              => WrBO.verfahren v l

/-- Ein Gartenhaus mit 10 m², 2,50 m Höhe, 3 m längster Seite, freistehend (von außen an allen Seiten zugänglich) im Hausgarten. -/
def gartenhaus10 : Vorhaben := .gartenhaus (qm 10) 250 300 true

/-- Eine dachparallele Photovoltaikanlage mit 8 kW auf einem Bauwerk. -/
def pv8 : Vorhaben := .photovoltaik ⟨kilowatt 8, true, 100, true⟩

/-- Was verlangt das Baurecht des Landes am Tag `d`? Ab 1. Jänner 2027 (`EABG.Verfahren.inkrafttreten`) gibt es für
    Photovoltaik keine Antwort der Bauordnungen mehr: Dann entscheidet `EABG.Verfahren.verfahren`. Übergangsfälle
    (vor 2027 eingeleitet, § 63 Abs 1 EABG) rechnen mit dem Tag der Einleitung. Kärnten: `KBO.verfahrenAm`. -/
def verfahrenAm (d : Datum) (land : Bundesland) (v : Vorhaben) (l : Lage) : Option Verfahren :=
  match land, v with
  | .kaernten, v => KBO.verfahrenAm d v l
  | land, .photovoltaik p =>
      if d.lt EABG.Verfahren.inkrafttreten then verfahren land (.photovoltaik p) l else none
  | land, v => verfahren land v l

/-- Ab 2027 antwortet keine der neun Bauordnungen zu einer Photovoltaikanlage. -/
theorem pv_ab_2027_keine_landesantwort (d : Datum) (h : d.lt EABG.Verfahren.inkrafttreten = false) (land : Bundesland)
    (p : Photovoltaik) (l : Lage) : verfahrenAm d land (.photovoltaik p) l = none := by
  cases land
  case kaernten => exact KBO.pv_ab_2027 d h p l
  all_goals simp [verfahrenAm, h]

/-- Bis 31. Dezember 2026 gilt für Wien und die Steiermark der Vergleich; am 1. Jänner 2027 nicht mehr. -/
theorem pv_jahreswechsel_laender :
    verfahrenAm ⟨2026, 12, 31⟩ .wien pv8 Lage.hausgarten = some .frei ∧
    verfahrenAm ⟨2027, 1, 1⟩ .wien pv8 Lage.hausgarten = none ∧
    verfahrenAm ⟨2026, 12, 31⟩ .steiermark pv8 Lage.hausgarten = some .mitteilung ∧
    verfahrenAm ⟨2027, 1, 1⟩ .steiermark pv8 Lage.hausgarten = none ∧
    verfahrenAm ⟨2027, 1, 1⟩ .wien gartenhaus10 Lage.hausgarten = some .frei := by
  decide

/-- In keinem der neun Länder braucht ein solches Gartenhaus eine Baubewilligung (auch keine im
    vereinfachten Verfahren). Gilt für den Hausgarten des Modells (siehe Dateikopf). -/
theorem gartenhaus_10qm_nie_bewilligung (land : Bundesland) :
    (verfahren land gartenhaus10 Lage.hausgarten).map Verfahren.istBewilligung = some false := by
  cases land <;> decide

/-- Frei ist dieses Gartenhaus genau in Wien, Niederösterreich, Oberösterreich, Salzburg und Tirol. -/
theorem gartenhaus_10qm_frei_nur_in (land : Bundesland) :
    verfahren land gartenhaus10 Lage.hausgarten = some .frei ↔
      (land = .wien ∨ land = .niederoesterreich ∨ land = .oberoesterreich ∨ land = .salzburg ∨
        land = .tirol) := by
  cases land <;> decide

/-- Für das 10-m²-Gartenhaus im Hausgarten antwortet jedes der neun Länder (nie `none`). -/
theorem gartenhaus_alle_laender_erfasst (land : Bundesland) :
    (verfahren land gartenhaus10 Lage.hausgarten).isSome = true := by
  cases land <;> decide

/-- Salzburg begrenzt die Seitenlänge auf 4 m: Ein Gartenhaus mit 10 m² (5 m mal 2 m) und 2,50 m ist
    dort bewilligungspflichtig, während es in Wien und Niederösterreich frei ist. -/
theorem gartenhaus_sbg_laengste_seite :
    verfahren .salzburg (.gartenhaus (qm 10) 250 500 true) Lage.hausgarten = some .bewilligung ∧
    verfahren .wien (.gartenhaus (qm 10) 250 500 true) Lage.hausgarten = some .frei ∧
    verfahren .niederoesterreich (.gartenhaus (qm 10) 250 500 true) Lage.hausgarten = some .frei := by
  decide

/-- Wien befreit Gartenhäuser bis 12 m² (2,50 m hoch), Niederösterreich nur bis 10 m²: Ein Häuschen mit
    11 m² und 2,40 m ist in Wien frei, in Niederösterreich bewilligungspflichtig. -/
theorem gartenhaus_wien_12_noe_10 :
    verfahren .wien (.gartenhaus (qm 11) 240 300 true) Lage.hausgarten = some .frei ∧
    verfahren .niederoesterreich (.gartenhaus (qm 11) 240 300 true) Lage.hausgarten
      = some .bewilligung := by
  decide

/-- Dafür erlaubt Niederösterreich 3 m Höhe, Wien nur 2,50 m: Ein Häuschen mit 9 m² und 2,80 m ist in
    Niederösterreich frei, in Wien bewilligungspflichtig. -/
theorem gartenhaus_noe_3m_wien_2_5m :
    verfahren .niederoesterreich (.gartenhaus (qm 9) 280 300 true) Lage.hausgarten = some .frei ∧
    verfahren .wien (.gartenhaus (qm 9) 280 300 true) Lage.hausgarten = some .bewilligung := by
  decide

/-- Ein Becken mit 40 m³, 20 m² Wasserfläche und 1,40 m Tiefe, geländegleich. -/
def pool40 : Vorhaben := .schwimmbecken (kubikmeter 40) (qm 20) 140 0

/-- Das 40-m³-Becken im Hausgarten: frei in Wien, Niederösterreich und Oberösterreich; Mitteilung in
    der Steiermark, in Kärnten und im Burgenland; Anzeige in Vorarlberg; Salzburg und Tirol `none`. -/
theorem pool_40m3 :
    verfahren .wien pool40 Lage.hausgarten = some .frei ∧
    verfahren .niederoesterreich pool40 Lage.hausgarten = some .frei ∧
    verfahren .oberoesterreich pool40 Lage.hausgarten = some .frei ∧
    verfahren .steiermark pool40 Lage.hausgarten = some .mitteilung ∧
    verfahren .kaernten pool40 Lage.hausgarten = some .mitteilung ∧
    verfahren .burgenland pool40 Lage.hausgarten = some .mitteilung ∧
    verfahren .vorarlberg pool40 Lage.hausgarten = some .anzeige ∧
    verfahren .salzburg pool40 Lage.hausgarten = none ∧
    verfahren .tirol pool40 Lage.hausgarten = none := by
  decide

/-- Bei 55 m³ ist das Becken in Wien (Grenze 60 m³) frei, in Niederösterreich (Grenze 50 m³)
    bewilligungspflichtig. -/
theorem pool_55m3_wien_noe :
    verfahren .wien (.schwimmbecken (kubikmeter 55) (qm 25) 140 0) Lage.hausgarten = some .frei ∧
    verfahren .niederoesterreich (.schwimmbecken (kubikmeter 55) (qm 25) 140 0) Lage.hausgarten
      = some .bewilligung := by
  decide

/-- Bei nur 2 m Abstand zur Nachbargrenze ist das 40-m³-Becken in Niederösterreich frei, in Wien
    bewilligungspflichtig (Wien verlangt mindestens 3 m). -/
theorem pool_nahe_grenze_noe_wien :
    verfahren .niederoesterreich pool40 { Lage.hausgarten with nachbarabstand := meter 2 }
      = some .frei ∧
    verfahren .wien pool40 { Lage.hausgarten with nachbarabstand := meter 2 }
      = some .bewilligung := by
  decide

/-- Für Schwimmbecken sind Salzburg und Tirol nicht modelliert: `none`, nie „frei“. -/
theorem pool_sbg_tirol_nicht_modelliert (v w t h : Nat) (l : Lage) :
    verfahren .salzburg (.schwimmbecken v w t h) l = none ∧
    verfahren .tirol (.schwimmbecken v w t h) l = none := by
  simp [verfahren, SbgBauPolG.verfahren, TBO.verfahren]

/-- Die 8-kW-Dachanlage im Hausgarten: frei in Wien, Niederösterreich, Oberösterreich, Salzburg und
    Vorarlberg; Mitteilung in der Steiermark und in Kärnten (dort bis 31. Dezember 2026); Tirol und Burgenland `none`. -/
theorem pv_8kw_dach :
    verfahren .wien pv8 Lage.hausgarten = some .frei ∧
    verfahren .niederoesterreich pv8 Lage.hausgarten = some .frei ∧
    verfahren .oberoesterreich pv8 Lage.hausgarten = some .frei ∧
    verfahren .salzburg pv8 Lage.hausgarten = some .frei ∧
    verfahren .vorarlberg pv8 Lage.hausgarten = some .frei ∧
    verfahren .steiermark pv8 Lage.hausgarten = some .mitteilung ∧
    verfahren .kaernten pv8 Lage.hausgarten = some .mitteilung ∧
    verfahren .tirol pv8 Lage.hausgarten = none ∧
    verfahren .burgenland pv8 Lage.hausgarten = none := by
  decide

/-- In einer einsehbaren Schutzzone ohne elektrizitätsrechtliche Pflicht ist eine Photovoltaikanlage
    in keinem Land „frei“. -/
theorem pv_schutzzone_nie_frei (land : Bundesland) (p : Photovoltaik) (l : Lage)
    (hs : l.schutzzone = true) (he : l.elektrizitaetsrecht = false) (hn : l.einsehbar = true) :
    verfahren land (.photovoltaik p) l ≠ some .frei := by
  cases land <;> simp [verfahren, WrBO.verfahren, NOeBO.verfahren, OoeBauO.verfahren,
    SbgBauPolG.verfahren, StmkBauG.verfahren, TBO.verfahren, VbgBauG.verfahren, KBO.verfahren,
    BgldBauG.verfahren, WrBO.pvBewilligungspflichtig, NOeBO.pvOrtsbild, hs, he, hn]
  <;> split <;> simp

/-- Ein 1,20 m hoher Zaun (Leichtbau, 30 cm Sockel) gegen den Nachbarn. -/
def zaun120 : Vorhaben := .einfriedung 120 30 false

/-- Der 1,20-m-Zaun gegen den Nachbarn: frei in Wien, Oberösterreich, Salzburg, Tirol und Vorarlberg;
    vereinfachtes Verfahren in Niederösterreich; Mitteilung in Steiermark, Kärnten und Burgenland. -/
theorem einfriedung_120_zaun :
    verfahren .wien zaun120 Lage.hausgarten = some .frei ∧
    verfahren .oberoesterreich zaun120 Lage.hausgarten = some .frei ∧
    verfahren .salzburg zaun120 Lage.hausgarten = some .frei ∧
    verfahren .tirol zaun120 Lage.hausgarten = some .frei ∧
    verfahren .vorarlberg zaun120 Lage.hausgarten = some .frei ∧
    verfahren .niederoesterreich zaun120 Lage.hausgarten = some .bewilligungVereinfacht ∧
    verfahren .steiermark zaun120 Lage.hausgarten = some .mitteilung ∧
    verfahren .kaernten zaun120 Lage.hausgarten = some .mitteilung ∧
    verfahren .burgenland zaun120 Lage.hausgarten = some .mitteilung := by
  decide

/-- Ein Carport mit 20 m² und 2,50 m. -/
def carport20 : Vorhaben := .carport (qm 20) 250

/-- Der 20-m²-Carport im Hausgarten: frei in Wien; Anzeige in Oberösterreich; Mitteilung in der
    Steiermark, in Kärnten und im Burgenland; Niederösterreich, Salzburg, Tirol und Vorarlberg `none`. -/
theorem carport_20qm :
    verfahren .wien carport20 Lage.hausgarten = some .frei ∧
    verfahren .oberoesterreich carport20 Lage.hausgarten = some .anzeige ∧
    verfahren .steiermark carport20 Lage.hausgarten = some .mitteilung ∧
    verfahren .kaernten carport20 Lage.hausgarten = some .mitteilung ∧
    verfahren .burgenland carport20 Lage.hausgarten = some .mitteilung ∧
    verfahren .niederoesterreich carport20 Lage.hausgarten = none ∧
    verfahren .salzburg carport20 Lage.hausgarten = none ∧
    verfahren .tirol carport20 Lage.hausgarten = none ∧
    verfahren .vorarlberg carport20 Lage.hausgarten = none := by
  decide

end AustrianLawLean.Bauordnung
