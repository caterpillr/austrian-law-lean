import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Jugendschutz
import AustrianLawLean.BgldJSchG.Querschnitt
import AustrianLawLean.KJSG.Querschnitt
import AustrianLawLean.NOeJG.Querschnitt
import AustrianLawLean.OoeJSchG.Querschnitt
import AustrianLawLean.SJG.Aufenthalt
import AustrianLawLean.StJG.Querschnitt
import AustrianLawLean.TJG.Aufenthalt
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

* **Einheitliche Grund-Altersgrenzen bei Alkohol und Tabak im öffentlichen Raum
  (`alkohol_tabak_oeffentlich_einheitlich`):** In den modellierten Grundregeln stimmen alle neun
  Bundesländer an allgemein zugänglichen Orten überein (Bier/Wein ab 16, Spirituosen ab 18,
  Tabak/Nikotin ab 18). **Im Gesetzestext bestehen aber darüber hinaus echte Landesunterschiede**,
  die im Querschnitt nicht in den einheitlichen Typ `darf` einfließen: Kärnten kennt ab 16 eine
  0,5-Promille-Grenze (§ 12 Abs 2 K-JSG), Salzburg verbietet offenkundige Berauschung (§ 36 Abs 1
  S.JG), die Steiermark wesentliche Beeinträchtigung (§ 18 Abs 2 StJG), Vorarlberg die Abgabe an
  offensichtlich Alkoholisierte (§ 16 Abs 2 lit b Vbg. KJG); Oberösterreich (§ 8 Abs 3) und die
  Steiermark (§ 18 Abs 5) kennen Ausnahmen in der Berufsausbildung, und Burgenland, Kärnten und
  Salzburg ziehen bei Spirituosen eine 0,5-Vol-%-Schwelle.
* **Sonstige Rauschmittel (`tirol_rauschmittel_unmodelliert`, `rauschmittel_abgabe_unmodelliert`):**
  Weil sonstige Rauschmittel im Tiroler Querschnitt nicht modelliert sind, antworten `darf` und
  `darfAbgeben` dort ehrlich mit `none` („weiß das Modell nicht“) statt mit `some true`. Dasselbe gilt
  für die Abgabe sonstiger Rauschmittel in Burgenland, Niederösterreich, Oberösterreich und Salzburg
  (nicht modelliert). Den **Erwerb** sonstiger Rauschmittel regeln Burgenland (§ 11 Abs 2) und
  Niederösterreich (§ 18 Abs 4) nach ihrem Wortlaut nicht (nur Besitz und Konsum); `darf` liefert
  dort `none` (`rauschmittel_erwerb_ungeregelt`). Oberösterreich und Salzburg schließen den Erwerb
  in ihr Verbot ein.
* **Scharfer Unterschied zu Hause (`privat_ostregion_vs_rest`):** Die drei Gesetze der Ostregion
  (Wien, Niederösterreich, Burgenland) beschränken die Alkohol- und Tabakverbote ausdrücklich auf
  öffentliche Orte bzw. Veranstaltungen — zu Hause greifen diese Verbote nicht. Die übrigen sechs
  Länder (Kärnten, Oberösterreich, Salzburg, Steiermark, Tirol, Vorarlberg) enthalten keine solche
  Ortsbeschränkung: Nach ihrem Wortlaut sind Erwerb, Besitz, Konsum und Abgabe auch in einer
  Privatwohnung verboten.
* **Öffentliche Veranstaltungen:** Salzburg (§ 33 S.JG) und Tirol (§ 14 TJG) regeln sie eigens; dort rechnet
  `aufenthaltErlaubt` mit `SJG.aufenthaltErlaubtW` und `TJG.aufenthaltErlaubtW`. In Tirol müssen Kinder auch mit
  Eltern um 24 Uhr gehen (`TJG.kinder_begleitet_bis_24`).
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

-- Modultabelle: Ländervergleich über alle neun Bundesländer | `alkohol_tabak_oeffentlich_einheitlich`, `privat_ostregion_vs_rest`, `salzburg_einziges_land_ab_21_uhr`, `oberoesterreich_einziges_land_15_um_0030`, `rauschmittel_erwerb_ungeregelt`

namespace AustrianLawLean.Jugendschutz

open Grundlagen

/-- Regelt das Landesgesetz den **Erwerb** sonstiger Rauschmittel durch junge Menschen? Burgenland
    (§ 11 Abs 2: „nicht besitzen oder zu sich nehmen“) und Niederösterreich (§ 18 Abs 4: „nicht
    besitzen, verwenden oder zu sich nehmen“) nennen den Erwerb nicht; das Modell weiß es dort nicht
    und antwortet mit `none`, nicht mit „erlaubt“. -/
def erwerbRauschmittelUngeregelt (land : Bundesland) (s : Stoff) (h : Handlung) : Bool :=
  match land, s, h with
  | .burgenland, .rauschmittel, .erwerben | .niederoesterreich, .rauschmittel, .erwerben => true
  | _, _, _ => false

/-- Darf ein junger Mensch dieses Alters den Stoff an diesem Ort erwerben, besitzen oder
    konsumieren? (Alle neun Länder im Querschnitt für Alkohol, Tabak und Rauschmittel.)
    `none`: Das Modell weiß es nicht (sonstige Rauschmittel in Tirol, Erwerb sonstiger Rauschmittel
    in Burgenland und Niederösterreich). -/
def darf (land : Bundesland) (alter : Nat) (s : Stoff) (h : Handlung) (o : Ort) : Option Bool :=
  if erwerbRauschmittelUngeregelt land s h then none else
  match land with
  | .burgenland       => some (!BgldJSchG.stoffVerboten alter s h o false)
  | .kaernten         => some (!KJSG.stoffVerboten alter s h o false)
  | .niederoesterreich => some (!NOeJG.stoffVerboten alter s h o false)
  | .oberoesterreich  => some (!OoeJSchG.stoffVerboten alter s h o false)
  | .salzburg         => some (!SJG.stoffVerboten alter s h o false)
  | .steiermark       => some (!StJG.stoffVerboten alter s h o false)
  | .tirol            => (TJG.stoffVerboten alter s h o false).map (!·)
  | .vorarlberg       => some (!VbgKJG.stoffVerboten alter s h o false)
  | .wien             => some (!WrJSchG.stoffVerboten alter s h o false)

/-- Ist die Abgabe dieses Stoffes im Querschnitt des Landes modelliert? Die Abgabe sonstiger
    Rauschmittel ist in Burgenland, Niederösterreich, Oberösterreich und Salzburg nicht modelliert
    (die Querschnitte geben dort nur einen Platzhalter `false` zurück), in Tirol gar keine Regel zu
    sonstigen Rauschmitteln. -/
def abgabeModelliert (land : Bundesland) (s : Stoff) : Bool :=
  match land, s with
  | .burgenland, .rauschmittel | .niederoesterreich, .rauschmittel
  | .oberoesterreich, .rauschmittel | .salzburg, .rauschmittel | .tirol, .rauschmittel => false
  | _, _ => true

/-- Darf man einem Menschen dieses Alters den Stoff an diesem Ort abgeben (verkaufen, schenken …)?
    `none`: Das Modell weiß es nicht (Abgabe sonstiger Rauschmittel in Burgenland,
    Niederösterreich, Oberösterreich, Salzburg und Tirol). -/
def darfAbgeben (land : Bundesland) (alter : Nat) (s : Stoff) (o : Ort) : Option Bool :=
  if !abgabeModelliert land s then none else
  match land with
  | .burgenland       => some (!BgldJSchG.abgabeVerboten alter s o)
  | .kaernten         => some (!KJSG.abgabeVerboten alter s o)
  | .niederoesterreich => some (!NOeJG.abgabeVerboten alter s o)
  | .oberoesterreich  => some (!OoeJSchG.abgabeVerboten alter s o)
  | .salzburg         => some (!SJG.abgabeVerboten alter s o)
  | .steiermark       => some (!StJG.abgabeVerboten alter s o)
  | .tirol            => (TJG.abgabeVerboten alter s o).map (!·)
  | .vorarlberg       => some (!VbgKJG.abgabeVerboten alter s o)
  | .wien             => some (!WrJSchG.abgabeVerboten alter s o)

/-- Ist der Aufenthalt erlaubt (Ausgehzeiten)? `none`: In Salzburg und Tirol kommt es bei manchen öffentlichen
    Veranstaltungen auf den Veranstalter an (§ 33 Abs 3 S.JG, § 14 Abs 2 TJG). -/
def aufenthaltErlaubt (land : Bundesland) (a : Aufenthalt) : Option Bool :=
  match land with
  | .burgenland       => some (BgldJSchG.aufenthaltErlaubt a)
  | .kaernten         => some (KJSG.aufenthaltErlaubt a)
  | .niederoesterreich => some (NOeJG.aufenthaltErlaubt a)
  | .oberoesterreich  => some (OoeJSchG.aufenthaltErlaubt a)
  | .salzburg         => SJG.aufenthaltErlaubtW a
  | .steiermark       => some (StJG.aufenthaltErlaubt a)
  | .tirol            => TJG.aufenthaltErlaubtW a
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

/-- Für alle neun Bundesländer liefern Ausgehzeiten (außerhalb öffentlicher Veranstaltungen) sowie Alkohol- und Tabakregeln ein Ergebnis
    (sonstige Rauschmittel sind teils noch `none`, siehe `rauschmittel_abgabe_unmodelliert`). -/
theorem alle_laender_erfasst (land : Bundesland) (alter : Nat) (s : Stoff) (hs : s ≠ .rauschmittel)
    (h : Handlung) (o : Ort) (a : Aufenthalt) (hv : a.ort.oeffentlicheVeranstaltung = false) :
    (darf land alter s h o).isSome = true ∧
    (darfAbgeben land alter s o).isSome = true ∧
    (aufenthaltErlaubt land a).isSome = true := by
  cases land <;> cases s <;> simp_all [darf, darfAbgeben, abgabeModelliert, erwerbRauschmittelUngeregelt, aufenthaltErlaubt,
    TJG.stoffVerboten, TJG.abgabeVerboten, TJG.aufenthaltErlaubtW, SJG.aufenthaltErlaubtW]

/-- Grundsatz „weiß das Modell nicht“ statt „erlaubt“: Für sonstige Rauschmittel in Tirol liefert
    das Modell ehrlich `none`. -/
theorem tirol_rauschmittel_unmodelliert (alter : Nat) (h : Handlung) (o : Ort) :
    darf .tirol alter .rauschmittel h o = none ∧
    darfAbgeben .tirol alter .rauschmittel o = none := by
  simp [darf, darfAbgeben, abgabeModelliert, TJG.stoffVerboten]

/-- Ebenso für die Abgabe sonstiger Rauschmittel in Burgenland, Niederösterreich, Oberösterreich,
    Salzburg und Tirol: nicht modelliert, also `none` statt „erlaubt“. Modelliert ist sie in Kärnten, der
    Steiermark, Vorarlberg und Wien (dort jeweils mit Ergebnis). -/
theorem rauschmittel_abgabe_unmodelliert (land : Bundesland) (alter : Nat) (o : Ort) :
    darfAbgeben land alter .rauschmittel o = none ↔
      land = .burgenland ∨ land = .niederoesterreich ∨ land = .oberoesterreich ∨
      land = .salzburg ∨ land = .tirol := by
  cases land <;> simp [darfAbgeben, abgabeModelliert]

/-- Den Erwerb sonstiger Rauschmittel regeln Burgenland und Niederösterreich nicht: `darf` liefert
    dort `none` (nicht „erlaubt“), in Kärnten, Oberösterreich, Salzburg und Wien dagegen ein
    Ergebnis (Verbot für unter 18, ohne ärztliche Anordnung). Besitz und Konsum bleiben in
    Burgenland und Niederösterreich modelliert. -/
theorem rauschmittel_erwerb_ungeregelt :
    darf .burgenland 16 .rauschmittel .erwerben Ort.strasse = none ∧
    darf .niederoesterreich 16 .rauschmittel .erwerben Ort.strasse = none ∧
    darf .burgenland 16 .rauschmittel .besitzen Ort.strasse = some false ∧
    darf .niederoesterreich 16 .rauschmittel .konsumieren Ort.strasse = some false ∧
    darf .oberoesterreich 16 .rauschmittel .erwerben Ort.strasse = some false ∧
    darf .salzburg 16 .rauschmittel .erwerben Ort.strasse = some false := by
  decide

/-- Strafen sind bisher nur für Wien modelliert; für die übrigen acht Länder antwortet das Modell
    ehrlich mit `none`. -/
theorem strafen_nur_wien (land : Bundesland) (h : land ≠ .wien) (t : WrJSchG.Taeter) :
    strafen land t = none := by
  cases land <;> simp_all [strafen]

/-- In den modellierten Grundregeln (Altersgrenzen 16/18 ohne Sonderregeln wie Promillegrenze,
    Rauschverbot oder Berufsausbildungsausnahmen) stimmen alle neun Bundesländer an allgemein
    zugänglichen Orten (`Ort.strasse`) bei Bier/Wein, Spirituosen und Tabak/Nikotin überein. -/
theorem alkohol_tabak_oeffentlich_einheitlich (l1 l2 : Bundesland) (alter : Nat) (s : Stoff)
    (hs : s = .bierWein ∨ s = .spirituose ∨ s = .nikotin) (h : Handlung) :
    darf l1 alter s h Ort.strasse = darf l2 alter s h Ort.strasse ∧
    darfAbgeben l1 alter s Ort.strasse = darfAbgeben l2 alter s Ort.strasse := by
  rcases hs with rfl | rfl | rfl <;>
    cases l1 <;> cases l2 <;>
    simp [darf, darfAbgeben, abgabeModelliert, erwerbRauschmittelUngeregelt, Ort.strasse,
      Ort.oeffentlich,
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
  · simp [aufenthaltErlaubt, SJG.aufenthaltErlaubtW, SJG.veranstaltungErlaubt, h16, SJG.ab_16_keine_ausgehzeit a h16, hb]
  · simp [aufenthaltErlaubt, StJG.ab_16_keine_ausgehzeit a h16]
  · simp [aufenthaltErlaubt, TJG.aufenthaltErlaubtW, TJG.veranstaltungErlaubt, h16, TJG.ab_16_keine_ausgehzeit a h16, hb]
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
