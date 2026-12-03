import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Jugendschutz
import AustrianLawLean.BgldJSchG.Querschnitt
import AustrianLawLean.KJSG.Querschnitt
import AustrianLawLean.NOeJG.Querschnitt
import AustrianLawLean.OoeJSchG.Querschnitt
import AustrianLawLean.SJG.Querschnitt
import AustrianLawLean.StJG.Querschnitt
import AustrianLawLean.TJG.Querschnitt
import AustrianLawLean.VbgKJG.Querschnitt
import AustrianLawLean.WrJSchG.Ausgehzeiten
import AustrianLawLean.WrJSchG.Verbote
import AustrianLawLean.WrJSchG.Strafen

/-!
# Jugendschutz nach Bundesland (alle neun Länder im Vergleich)

Jugendschutz ist Landesrecht: Jedes der neun Länder hat ein eigenes Gesetz. Wien (`WrJSchG`) ist
vollständig erfasst; die übrigen acht Länder sind im Querschnitt für **Ausgehzeiten, Alkohol und
Tabak** modelliert (`BgldJSchG`, `KJSG`, `NOeJG`, `OoeJSchG`, `SJG`, `StJG`, `TJG`, `VbgKJG`).
Die Strafbestimmungen (`strafen`) sind bisher nur für Wien modelliert und liefern für die anderen
acht Länder weiterhin `none`.

## Befunde über alle neun Länder

* **Einheitliche Altersgrenzen bei Alkohol und Tabak im öffentlichen Raum (`alkohol_tabak_oeffentlich_einheitlich`):**
  An allgemein zugänglichen Orten stimmen seit der Harmonisierung 2019 alle neun Bundesländer überein:
  Bier und Wein ab 16, gebrannter Alkohol (Spirituosen) ab 18, Tabak und Nikotin ab 18 — für Erwerb,
  Besitz, Konsum und Abgabe.
* **Scharfer Unterschied zu Hause (`privat_ostregion_vs_rest`):** Die drei Gesetze der Ostregion
  (Wien, Niederösterreich, Burgenland) beschränken die Alkohol- und Tabakverbote ausdrücklich auf
  öffentliche Orte bzw. Veranstaltungen — zu Hause greifen diese Verbote nicht. Die übrigen sechs
  Länder (Kärnten, Oberösterreich, Salzburg, Steiermark, Tirol, Vorarlberg) enthalten keine solche
  Ortsbeschränkung: Nach ihrem Wortlaut sind Erwerb, Besitz, Konsum und Abgabe auch in einer
  Privatwohnung verboten.
* **Ausgehzeiten ab 16 überall frei (`ab_16_ueberall_keine_ausgehzeit`):** In allen neun Ländern
  enden die gesetzlichen Ausgehzeiten mit dem vollendeten 16. Lebensjahr.
* **Ausreißer bei den Ausgehzeiten unter 16:**
  - **Salzburg** ist das einzige Bundesland mit einer eigenen Altersgrenze 12 Jahre und einem
    Ausgehverbot schon ab **21:00 Uhr** für Kinder unter 12 (`salzburg_einziges_land_ab_21_uhr`).
  - **Oberösterreich** ist für 12- bis 13-Jährige (bis **22:00 Uhr**) und 14- bis 15-Jährige (bis
    **24:00 Uhr**) um jeweils eine Stunde strenger als die übrigen Länder
    (`oberoesterreich_einziges_land_13_um_2230`, `oberoesterreich_einziges_land_15_um_0030`).
  - Auf der Straße allein ist Wien in keinem Alter und zu keiner Uhrzeit strenger als Oberösterreich
    oder Salzburg (`wien_nie_strenger_als_ooe_ausgehzeit`, `wien_nie_strenger_als_salzburg_ausgehzeit`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Jugendschutz

open Grundlagen

/-- Darf ein junger Mensch dieses Alters den Stoff an diesem Ort erwerben, besitzen oder
    konsumieren? (Alle neun Länder im Querschnitt für Alkohol, Tabak und Rauschmittel.) -/
def darf (land : Bundesland) (alter : Nat) (s : Stoff) (h : Handlung) (o : Ort) : Option Bool :=
  match land with
  | .burgenland       => some (!BgldJSchG.stoffVerboten alter s h o false)
  | .kaernten         => some (!KJSG.stoffVerboten alter s h o false)
  | .niederoesterreich => some (!NOeJG.stoffVerboten alter s h o false)
  | .oberoesterreich  => some (!OoeJSchG.stoffVerboten alter s h o false)
  | .salzburg         => some (!SJG.stoffVerboten alter s h o false)
  | .steiermark       => some (!StJG.stoffVerboten alter s h o false)
  | .tirol            => some (!TJG.stoffVerboten alter s h o false)
  | .vorarlberg       => some (!VbgKJG.stoffVerboten alter s h o false)
  | .wien             => some (!WrJSchG.stoffVerboten alter s h o false)

/-- Darf man einem Menschen dieses Alters den Stoff an diesem Ort abgeben (verkaufen, schenken …)? -/
def darfAbgeben (land : Bundesland) (alter : Nat) (s : Stoff) (o : Ort) : Option Bool :=
  match land with
  | .burgenland       => some (!BgldJSchG.abgabeVerboten alter s o)
  | .kaernten         => some (!KJSG.abgabeVerboten alter s o)
  | .niederoesterreich => some (!NOeJG.abgabeVerboten alter s o)
  | .oberoesterreich  => some (!OoeJSchG.abgabeVerboten alter s o)
  | .salzburg         => some (!SJG.abgabeVerboten alter s o)
  | .steiermark       => some (!StJG.abgabeVerboten alter s o)
  | .tirol            => some (!TJG.abgabeVerboten alter s o)
  | .vorarlberg       => some (!VbgKJG.abgabeVerboten alter s o)
  | .wien             => some (!WrJSchG.abgabeVerboten alter s o)

/-- Ist der Aufenthalt erlaubt (Ausgehzeiten)? -/
def aufenthaltErlaubt (land : Bundesland) (a : Aufenthalt) : Option Bool :=
  match land with
  | .burgenland       => some (BgldJSchG.aufenthaltErlaubt a)
  | .kaernten         => some (KJSG.aufenthaltErlaubt a)
  | .niederoesterreich => some (NOeJG.aufenthaltErlaubt a)
  | .oberoesterreich  => some (OoeJSchG.aufenthaltErlaubt a)
  | .salzburg         => some (SJG.aufenthaltErlaubt a)
  | .steiermark       => some (StJG.aufenthaltErlaubt a)
  | .tirol            => some (TJG.aufenthaltErlaubt a)
  | .vorarlberg       => some (VbgKJG.aufenthaltErlaubt a)
  | .wien             => some (WrJSchG.aufenthaltErlaubt a)

/-- Welche Strafrahmen drohen bei einer Übertretung? Bisher nur für Wien modelliert. -/
def strafen (land : Bundesland) (t : WrJSchG.Taeter) : Option (List WrJSchG.Folge) :=
  match land with
  | .wien => some (WrJSchG.strafen t)
  | _ => none

/-- Die drei Länder der Ostregion, deren Gesetze Alkohol- und Tabakverbote ausdrücklich auf
    öffentliche Orte bzw. Veranstaltungen beschränken. -/
def istOstregion : Bundesland → Bool
  | .burgenland | .niederoesterreich | .wien => true
  | _ => false

/-- Für alle neun Bundesländer liefern Ausgehzeiten sowie Alkohol- und Tabakregeln ein Ergebnis. -/
theorem alle_laender_erfasst (land : Bundesland) (alter : Nat) (s : Stoff) (h : Handlung)
    (o : Ort) (a : Aufenthalt) :
    (darf land alter s h o).isSome = true ∧
    (darfAbgeben land alter s o).isSome = true ∧
    (aufenthaltErlaubt land a).isSome = true := by
  cases land <;> simp [darf, darfAbgeben, aufenthaltErlaubt]

/-- Strafen sind bisher nur für Wien modelliert; für die übrigen acht Länder antwortet das Modell
    ehrlich mit `none`. -/
theorem strafen_nur_wien (land : Bundesland) (h : land ≠ .wien) (t : WrJSchG.Taeter) :
    strafen land t = none := by
  cases land <;> simp_all [strafen]

/-- An allgemein zugänglichen Orten (`Ort.strasse`) stimmen alle neun Bundesländer bei Bier und Wein,
    Spirituosen und Tabak/Nikotin vollständig überein — sowohl für junge Menschen als auch für die
    Abgabe. -/
theorem alkohol_tabak_oeffentlich_einheitlich (l1 l2 : Bundesland) (alter : Nat) (s : Stoff)
    (hs : s = .bierWein ∨ s = .spirituose ∨ s = .nikotin) (h : Handlung) :
    darf l1 alter s h Ort.strasse = darf l2 alter s h Ort.strasse ∧
    darfAbgeben l1 alter s Ort.strasse = darfAbgeben l2 alter s Ort.strasse := by
  rcases hs with rfl | rfl | rfl <;>
    cases l1 <;> cases l2 <;>
    simp [darf, darfAbgeben, Ort.strasse, Ort.oeffentlich,
      BgldJSchG.stoffVerboten, BgldJSchG.abgabeVerboten, BgldJSchG.jung,
      KJSG.stoffVerboten, KJSG.abgabeVerboten, KJSG.jung,
      NOeJG.stoffVerboten, NOeJG.abgabeVerboten, NOeJG.jung,
      OoeJSchG.stoffVerboten, OoeJSchG.abgabeVerboten, OoeJSchG.jung,
      SJG.stoffVerboten, SJG.abgabeVerboten, SJG.jung,
      StJG.stoffVerboten, StJG.abgabeVerboten, StJG.jung,
      TJG.stoffVerboten, TJG.abgabeVerboten, TJG.jung,
      VbgKJG.stoffVerboten, VbgKJG.abgabeVerboten, VbgKJG.jung,
      WrJSchG.stoffVerboten, WrJSchG.abgabeVerboten, WrJSchG.jung]

/-- Scharfer Unterschied im privaten Raum (`Ort.privat`): Für einen 15-Jährigen bei Bier/Wein (oder
    einen 17-Jährigen bei Spirituosen oder Tabak) verbieten Wien, Niederösterreich und Burgenland
    zu Hause nichts; die übrigen sechs Länder verbieten es nach dem Wortlaut auch privat. -/
theorem privat_ostregion_vs_rest (land : Bundesland) :
    darf land 15 .bierWein .konsumieren Ort.privat = some (istOstregion land) ∧
    darfAbgeben land 15 .bierWein Ort.privat = some (istOstregion land) ∧
    darf land 17 .spirituose .konsumieren Ort.privat = some (istOstregion land) ∧
    darf land 17 .nikotin .konsumieren Ort.privat = some (istOstregion land) := by
  cases land <;> decide

/-- Ab 16 Jahren gibt es in keinem der neun Bundesländer mehr eine gesetzliche Ausgehzeit
    (vorbehaltlich behördlicher Beschränkungen). -/
theorem ab_16_ueberall_keine_ausgehzeit (land : Bundesland) (a : Aufenthalt) (h16 : 16 ≤ a.alter)
    (hb : a.behoerdlichBeschraenkt = false) :
    aufenthaltErlaubt land a = some true := by
  cases land
  · simp [aufenthaltErlaubt, BgldJSchG.ab_16_keine_ausgehzeit a h16]
  · simp [aufenthaltErlaubt, KJSG.ab_16_keine_ausgehzeit a h16]
  · simp [aufenthaltErlaubt, NOeJG.ab_16_keine_ausgehzeit a h16]
  · simp [aufenthaltErlaubt, OoeJSchG.ab_16_keine_ausgehzeit a h16 hb]
  · simp [aufenthaltErlaubt, SJG.ab_16_keine_ausgehzeit a h16]
  · simp [aufenthaltErlaubt, StJG.ab_16_keine_ausgehzeit a h16]
  · simp [aufenthaltErlaubt, TJG.ab_16_keine_ausgehzeit a h16]
  · simp [aufenthaltErlaubt, VbgKJG.ab_16_keine_ausgehzeit a h16]
  · simp [aufenthaltErlaubt, WrJSchG.ab_16_keine_ausgehzeit a h16 hb]

/-- Ein 11-Jähriger um 21:30 Uhr allein und ohne Grund auf der Straße: Salzburg ist das einzige
    Bundesland, in dem das verboten ist. -/
theorem salzburg_einziges_land_ab_21_uhr (land : Bundesland) :
    aufenthaltErlaubt land
      { alter := 11, ort := Ort.strasse, zeit := Uhrzeit.um 21 30, begleitung := none,
        rechtfertigenderGrund := false, behoerdlichBeschraenkt := false } = some false ↔
      land = .salzburg := by
  cases land <;> decide

/-- Ein 13-Jähriger um 22:30 Uhr allein und ohne Grund auf der Straße: Oberösterreich ist das einzige
    Bundesland, in dem das verboten ist. -/
theorem oberoesterreich_einziges_land_13_um_2230 (land : Bundesland) :
    aufenthaltErlaubt land
      { alter := 13, ort := Ort.strasse, zeit := Uhrzeit.um 22 30, begleitung := none,
        rechtfertigenderGrund := false, behoerdlichBeschraenkt := false } = some false ↔
      land = .oberoesterreich := by
  cases land <;> decide

/-- Eine 15-Jährige um 0:30 Uhr allein und ohne Grund auf der Straße: Oberösterreich ist das einzige
    Bundesland, in dem das verboten ist. -/
theorem oberoesterreich_einziges_land_15_um_0030 (land : Bundesland) :
    aufenthaltErlaubt land
      { alter := 15, ort := Ort.strasse, zeit := Uhrzeit.um 0 30, begleitung := none,
        rechtfertigenderGrund := false, behoerdlichBeschraenkt := false } = some false ↔
      land = .oberoesterreich := by
  cases land <;> decide

/-- Auf der Straße allein (ohne Grund) ist Wien bei den Ausgehzeiten in keinem Alter und zu keiner
    Uhrzeit strenger als Oberösterreich. -/
theorem wien_nie_strenger_als_ooe_ausgehzeit (alter : Nat) (t : Uhrzeit)
    (h : OoeJSchG.erlaubteZeit alter t = true) : WrJSchG.erlaubteZeit alter t = true := by
  unfold OoeJSchG.erlaubteZeit Uhrzeit.zwischen Uhrzeit.um at h
  unfold WrJSchG.erlaubteZeit Uhrzeit.zwischen Uhrzeit.um
  by_cases h14 : alter < 14
  · simp [h14] at h ⊢; omega
  · by_cases h16 : alter < 16
    · simp [h14, h16] at h ⊢; omega
    · simp [h14, h16]

/-- Auf der Straße allein (ohne Grund) ist Wien bei den Ausgehzeiten in keinem Alter und zu keiner
    Uhrzeit strenger als Salzburg. -/
theorem wien_nie_strenger_als_salzburg_ausgehzeit (alter : Nat) (t : Uhrzeit)
    (h : SJG.erlaubteZeit alter t = true) : WrJSchG.erlaubteZeit alter t = true := by
  unfold SJG.erlaubteZeit Uhrzeit.zwischen Uhrzeit.um at h
  unfold WrJSchG.erlaubteZeit Uhrzeit.zwischen Uhrzeit.um
  by_cases h12 : alter < 12
  · have h14 : alter < 14 := by omega
    simp [h12, h14] at h ⊢; omega
  · by_cases h14 : alter < 14
    · simp [h12, h14] at h ⊢; omega
    · by_cases h16 : alter < 16
      · simp [h12, h14, h16] at h ⊢; omega
      · simp [h14, h16]

end AustrianLawLean.Jugendschutz
