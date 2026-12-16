import AustrianLawLean.Jugendschutz

/-!
# Jugendschutz aller neun Länder: Aussagen für jedes Alter, jeden Stoff und jedes Land

Ergänzung zu `Jugendschutz` (Ländervergleich) und zu den Querschnitten `BgldJSchG`, `KJSG`, `NOeJG`,
`OoeJSchG`, `SJG`, `StJG`, `TJG`, `VbgKJG` und `WrJSchG`. Der Vergleich prüft dort Einzelwerte
(`decide` an einem Alter, einem Stoff, einer Uhrzeit) und einige Sätze über ein Land. Hier stehen
Aussagen, die **im Modell für alle neun Länder zugleich und für alle Alter** gelten. Neue Gesetzestexte
kommen nicht dazu: Alle Aussagen betreffen das Modell der genannten Module, deren Köpfe den Wortlaut
(§ 11 BgldJSchG, § 12 K-JSG, § 18 NÖ JG, § 8 OÖ JSchG, § 36 S.JG, § 18 StJG, §§ 18 bis 18b TJG,
§ 16 Vbg. KJG, §§ 11 und 11a WrJSchG; für die Ausgehzeiten § 8 WrJSchG, § 8 BgldJSchG, § 8 K-JSG, § 15 NÖ JG, § 5 OÖ JSchG, § 24 S.JG, § 15 StJG, § 13 TJG, § 12 Vbg. KJG, jeweils mit RIS-Nummer) und die Lesarten nennen. Hinzu
kommt nichts, was dort nicht steht.

## Sätze

* **Älter nie strenger (`darf_aelter_nie_strenger`, `darfAbgeben_aelter_nie_strenger`):** Was einem
  Menschen in einem Land erlaubt ist, ist ihm mit höherem Alter in demselben Land weiter erlaubt
  (Erwerb, Besitz, Konsum und Abgabe, jeder Stoff, jeder Ort).
* **Ab 18 überall alles (`darf_ab_18`, `darfAbgeben_ab_18`):** Für Alkohol und Tabak/Nikotin gibt es in
  keinem Land eine Beschränkung ab dem vollendeten 18. Lebensjahr (sonstige Rauschmittel sind
  ausgenommen: Tirol, beim Erwerb auch Burgenland und Niederösterreich, und bei der Abgabe fünf
  Länder modellieren sie nicht).
* **Stoffstufen (`spirituose_dann_bierWein`, `alkoholfrei_immer_erlaubt`, `nikotin_wie_spirituose`,
  `abgabe_spirituose_dann_bierWein`, `abgabe_nikotin_wie_spirituose`):**
  Wer in einem Land Spirituosen darf, darf dort auch Bier und Wein; Alkoholfreies ist im Modell nie beschränkt; Nikotin ist in allen neun Ländern wie Spirituosen gestellt (Modell, nicht
  Gesetzesaussage).
* **Genaue Schwelle auf der Straße (`strasse_erlaubt_gdw`, `strasse_abgabe_gdw`):** An einem allgemein
  zugänglichen Ort ist der Konsum von Bier und Wein in jedem Land genau ab 16 erlaubt, der von
  Spirituosen und Nikotin genau ab 18 (im Modell; die Schwelle ist ausgeschrieben, die Länder
  stimmen dort überein wie in `alkohol_tabak_oeffentlich_einheitlich`, mit denselben Vorbehalten).
* **Privatwohnung (`privat_erlaubt_gdw`, `ort_egal_ausserhalb_ostregion`,
  `abgabe_ort_egal_ausserhalb_ostregion`):** In Wien, Niederösterreich
  und Burgenland (Ostregion) ist in der Privatwohnung jedes Alter für Alkohol und Nikotin erlaubt;
  in den übrigen sechs Ländern spielt der Ort überhaupt keine Rolle (der Konsum in der Wohnung ist
  wie auf der Straße beschränkt).
* **Ausgehzeiten (`aufenthalt_aelter_nie_strenger`, `eltern_begleitung_nie_verboten`,
  `grund_nie_schaedlich`, `grund_ooe_stmk_ohne_wirkung`, `grund_auf_der_strasse`,
  `grund_beispiel_gdw`):** Mit höherem Alter ist
  ein Aufenthalt in keinem Land neu verboten; Eltern als Begleitung machen ihn im Modell überall erlaubt; ein
  rechtfertigender Grund schadet nirgends; Oberösterreich und die Steiermark kennen im Modell keinen
  solchen Grund (Lesart der Module `OoeJSchG` und `StJG`: kein allgemeiner Heimweg-Tatbestand), und
  dort entscheidet er nie.

## Nicht modelliert

Alles, was die Querschnitte nicht modellieren: die 0,5-Vol-%-Schwelle bei Spirituosen (Burgenland,
Kärnten, Salzburg), Ausnahmen für Verheiratete, Zivildiener und Bundesheer, Promillegrenzen (Kärnten), Berauschung (Salzburg,
Steiermark), Berufsausbildungsausnahmen (Oberösterreich, Steiermark), Veranstaltungen und Lokale,
Strafen außer Wien, sonstige Rauschmittel in Tirol.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Ländervergleich Jugendschutz: Aussagen für jedes Alter | `darf_aelter_nie_strenger`, `strasse_erlaubt_gdw`, `privat_erlaubt_gdw`, `grund_beispiel_gdw`

namespace AustrianLawLean.Jugendschutz

open Grundlagen

-- Die Beweise entfalten die Verbote aller neun Länder auf einmal; je Fall bleibt ein Teil der Definitionen ungenutzt.
set_option linter.unusedSimpArgs false

/-- **Älter nie strenger (Konsum), alle neun Länder, jedes Alter:** Ist Erwerb, Besitz oder Konsum
    einem Menschen des Alters `a` erlaubt (`some true`), so auch einem älteren. Aussage über das
    Modell `darf`; kein Gesetzessatz. -/
theorem darf_aelter_nie_strenger (land : Bundesland) {a b : Nat} (hab : a ≤ b) (s : Stoff)
    (h : Handlung) (o : Ort) (hd : darf land a s h o = some true) :
    darf land b s h o = some true := by
  cases land <;> cases s <;>
    simp_all [darf, erwerbRauschmittelUngeregelt,
      BgldJSchG.stoffVerboten, BgldJSchG.jung, KJSG.stoffVerboten, KJSG.jung,
      NOeJG.stoffVerboten, NOeJG.jung, OoeJSchG.stoffVerboten, OoeJSchG.jung,
      SJG.stoffVerboten, SJG.jung, StJG.stoffVerboten, StJG.jung,
      TJG.stoffVerboten, TJG.jung, VbgKJG.stoffVerboten, VbgKJG.jung,
      WrJSchG.stoffVerboten, WrJSchG.jung] <;> grind

/-- **Älter nie strenger (Abgabe), alle neun Länder, jedes Alter:** Darf man einem Menschen des
    Alters `a` den Stoff abgeben (`some true`), so auch einem älteren. Aussage über das Modell
    `darfAbgeben`. -/
theorem darfAbgeben_aelter_nie_strenger (land : Bundesland) {a b : Nat} (hab : a ≤ b) (s : Stoff)
    (o : Ort) (hd : darfAbgeben land a s o = some true) :
    darfAbgeben land b s o = some true := by
  cases land <;> cases s <;>
    simp_all [darfAbgeben, abgabeModelliert,
      BgldJSchG.abgabeVerboten, BgldJSchG.jung, KJSG.abgabeVerboten, KJSG.jung,
      NOeJG.abgabeVerboten, NOeJG.jung, OoeJSchG.abgabeVerboten, OoeJSchG.jung,
      SJG.abgabeVerboten, SJG.jung, StJG.abgabeVerboten, StJG.jung,
      TJG.abgabeVerboten, TJG.jung, VbgKJG.abgabeVerboten, VbgKJG.jung,
      WrJSchG.abgabeVerboten, WrJSchG.jung] <;> grind

/-- **Ab 18 überall erlaubt (Konsum):** Für Alkohol, Tabak und Nikotin (alle Stoffe außer sonstigen
    Rauschmitteln) gibt es in keinem der neun Länder eine Beschränkung für Volljährige, an keinem Ort. -/
theorem darf_ab_18 (land : Bundesland) {a : Nat} (ha : 18 ≤ a) (s : Stoff) (hs : s ≠ .rauschmittel)
    (h : Handlung) (o : Ort) : darf land a s h o = some true := by
  cases land <;> cases s <;>
    simp_all [darf, erwerbRauschmittelUngeregelt,
      BgldJSchG.stoffVerboten, BgldJSchG.jung, KJSG.stoffVerboten, KJSG.jung,
      NOeJG.stoffVerboten, NOeJG.jung, OoeJSchG.stoffVerboten, OoeJSchG.jung,
      SJG.stoffVerboten, SJG.jung, StJG.stoffVerboten, StJG.jung,
      TJG.stoffVerboten, TJG.jung, VbgKJG.stoffVerboten, VbgKJG.jung,
      WrJSchG.stoffVerboten, WrJSchG.jung] <;> grind

/-- **Ab 18 überall erlaubt (Abgabe):** Die Abgabe von Alkohol, Tabak und Nikotin an Volljährige ist in
    keinem Land beschränkt. -/
theorem darfAbgeben_ab_18 (land : Bundesland) {a : Nat} (ha : 18 ≤ a) (s : Stoff)
    (hs : s ≠ .rauschmittel) (o : Ort) : darfAbgeben land a s o = some true := by
  cases land <;> cases s <;>
    simp_all [darfAbgeben, abgabeModelliert,
      BgldJSchG.abgabeVerboten, BgldJSchG.jung, KJSG.abgabeVerboten, KJSG.jung,
      NOeJG.abgabeVerboten, NOeJG.jung, OoeJSchG.abgabeVerboten, OoeJSchG.jung,
      SJG.abgabeVerboten, SJG.jung, StJG.abgabeVerboten, StJG.jung,
      TJG.abgabeVerboten, TJG.jung, VbgKJG.abgabeVerboten, VbgKJG.jung,
      WrJSchG.abgabeVerboten, WrJSchG.jung] <;> grind

/-- Beispiel zu `darf_aelter_nie_strenger` und `darf_ab_18`: Eine 15-Jährige darf in Wien Bier (auf
    der Straße) nicht trinken, ein 16-Jähriger darf es in allen Ländern, und eine 18-Jährige darf
    auch Spirituosen. -/
example :
    darf .wien 15 .bierWein .konsumieren Ort.strasse = some false ∧
    darf .wien 16 .bierWein .konsumieren Ort.strasse = some true ∧
    darf .tirol 18 .spirituose .konsumieren Ort.strasse = some true ∧
    darfAbgeben .salzburg 17 .spirituose Ort.strasse = some false ∧
    darfAbgeben .salzburg 18 .spirituose Ort.strasse = some true := by
  decide

/-- **Stoffstufe 1 (Konsum):** Wer in einem Land Spirituosen erwerben, besitzen oder konsumieren
    darf, darf dort auch Bier und Wein. Aussage über das Modell `darf`. -/
theorem spirituose_dann_bierWein (land : Bundesland) (a : Nat) (h : Handlung) (o : Ort)
    (hd : darf land a .spirituose h o = some true) : darf land a .bierWein h o = some true := by
  cases land <;>
    simp_all [darf, erwerbRauschmittelUngeregelt,
      BgldJSchG.stoffVerboten, BgldJSchG.jung, KJSG.stoffVerboten, KJSG.jung,
      NOeJG.stoffVerboten, NOeJG.jung, OoeJSchG.stoffVerboten, OoeJSchG.jung,
      SJG.stoffVerboten, SJG.jung, StJG.stoffVerboten, StJG.jung,
      TJG.stoffVerboten, TJG.jung, VbgKJG.stoffVerboten, VbgKJG.jung,
      WrJSchG.stoffVerboten, WrJSchG.jung] <;> grind

/-- **Stoffstufe 2 (Konsum):** Wer Bier und Wein darf, darf Alkoholfreies (in jedem Land und
    Alter; Alkoholfreies ist im Modell nirgends beschränkt). -/
theorem alkoholfrei_immer_erlaubt (land : Bundesland) (a : Nat) (h : Handlung) (o : Ort) :
    darf land a .alkoholfrei h o = some true := by
  cases land <;>
    simp_all [darf, erwerbRauschmittelUngeregelt,
      BgldJSchG.stoffVerboten, BgldJSchG.jung, KJSG.stoffVerboten, KJSG.jung,
      NOeJG.stoffVerboten, NOeJG.jung, OoeJSchG.stoffVerboten, OoeJSchG.jung,
      SJG.stoffVerboten, SJG.jung, StJG.stoffVerboten, StJG.jung,
      TJG.stoffVerboten, TJG.jung, VbgKJG.stoffVerboten, VbgKJG.jung,
      WrJSchG.stoffVerboten, WrJSchG.jung]

/-- **Nikotin wie Spirituosen (Konsum):** In allen neun Ländern ist Erwerb, Besitz und Konsum von
    Nikotinwaren im Modell genau wie der von Spirituosen gestellt (für jedes Alter, jeden Ort, jede
    Handlung). Das ist eine Aussage über das Modell; im Wortlaut stehen Tabak (§ 18a TJG) und
    Nikotinwaren (§ 18b TJG) in eigenen Paragraphen, die Altersgrenze ist dieselbe. -/
theorem nikotin_wie_spirituose (land : Bundesland) (a : Nat) (h : Handlung) (o : Ort) :
    darf land a .nikotin h o = darf land a .spirituose h o := by
  cases land <;>
    simp_all [darf, erwerbRauschmittelUngeregelt,
      BgldJSchG.stoffVerboten, BgldJSchG.jung, KJSG.stoffVerboten, KJSG.jung,
      NOeJG.stoffVerboten, NOeJG.jung, OoeJSchG.stoffVerboten, OoeJSchG.jung,
      SJG.stoffVerboten, SJG.jung, StJG.stoffVerboten, StJG.jung,
      TJG.stoffVerboten, TJG.jung, VbgKJG.stoffVerboten, VbgKJG.jung,
      WrJSchG.stoffVerboten, WrJSchG.jung]

/-- **Stoffstufe 1 (Abgabe):** Darf man einem Menschen Spirituosen abgeben, so auch Bier und Wein. -/
theorem abgabe_spirituose_dann_bierWein (land : Bundesland) (a : Nat) (o : Ort)
    (hd : darfAbgeben land a .spirituose o = some true) :
    darfAbgeben land a .bierWein o = some true := by
  cases land <;>
    simp_all [darfAbgeben, abgabeModelliert,
      BgldJSchG.abgabeVerboten, BgldJSchG.jung, KJSG.abgabeVerboten, KJSG.jung,
      NOeJG.abgabeVerboten, NOeJG.jung, OoeJSchG.abgabeVerboten, OoeJSchG.jung,
      SJG.abgabeVerboten, SJG.jung, StJG.abgabeVerboten, StJG.jung,
      TJG.abgabeVerboten, TJG.jung, VbgKJG.abgabeVerboten, VbgKJG.jung,
      WrJSchG.abgabeVerboten, WrJSchG.jung] <;> grind

/-- **Nikotin wie Spirituosen (Abgabe).** -/
theorem abgabe_nikotin_wie_spirituose (land : Bundesland) (a : Nat) (o : Ort) :
    darfAbgeben land a .nikotin o = darfAbgeben land a .spirituose o := by
  cases land <;>
    simp_all [darfAbgeben, abgabeModelliert,
      BgldJSchG.abgabeVerboten, BgldJSchG.jung, KJSG.abgabeVerboten, KJSG.jung,
      NOeJG.abgabeVerboten, NOeJG.jung, OoeJSchG.abgabeVerboten, OoeJSchG.jung,
      SJG.abgabeVerboten, SJG.jung, StJG.abgabeVerboten, StJG.jung,
      TJG.abgabeVerboten, TJG.jung, VbgKJG.abgabeVerboten, VbgKJG.jung,
      WrJSchG.abgabeVerboten, WrJSchG.jung]

/-- **Genaue Schwelle auf der Straße (Konsum):** An einem allgemein zugänglichen Ort ist Erwerb,
    Besitz und Konsum von Bier und Wein in jedem der neun Länder genau ab 16 erlaubt, von
    Spirituosen und Nikotin genau ab 18, und für jedes Alter dazwischen und darunter. -/
theorem strasse_erlaubt_gdw (land : Bundesland) (a : Nat) (h : Handlung) :
    (darf land a .bierWein h Ort.strasse = some true ↔ 16 ≤ a) ∧
    (darf land a .spirituose h Ort.strasse = some true ↔ 18 ≤ a) ∧
    (darf land a .nikotin h Ort.strasse = some true ↔ 18 ≤ a) := by
  cases land <;>
    simp [darf, erwerbRauschmittelUngeregelt, Ort.strasse, Ort.oeffentlich,
      BgldJSchG.stoffVerboten, BgldJSchG.jung, KJSG.stoffVerboten, KJSG.jung,
      NOeJG.stoffVerboten, NOeJG.jung, OoeJSchG.stoffVerboten, OoeJSchG.jung,
      SJG.stoffVerboten, SJG.jung, StJG.stoffVerboten, StJG.jung,
      TJG.stoffVerboten, TJG.jung, VbgKJG.stoffVerboten, VbgKJG.jung,
      WrJSchG.stoffVerboten, WrJSchG.jung] <;> omega

/-- **Genaue Schwelle auf der Straße (Abgabe):** Dieselbe Schwelle für die Abgabe: Bier und Wein
    genau ab 16, Spirituosen und Nikotin genau ab 18. -/
theorem strasse_abgabe_gdw (land : Bundesland) (a : Nat) :
    (darfAbgeben land a .bierWein Ort.strasse = some true ↔ 16 ≤ a) ∧
    (darfAbgeben land a .spirituose Ort.strasse = some true ↔ 18 ≤ a) ∧
    (darfAbgeben land a .nikotin Ort.strasse = some true ↔ 18 ≤ a) := by
  cases land <;>
    simp [darfAbgeben, abgabeModelliert, Ort.strasse, Ort.oeffentlich,
      BgldJSchG.abgabeVerboten, BgldJSchG.jung, KJSG.abgabeVerboten, KJSG.jung,
      NOeJG.abgabeVerboten, NOeJG.jung, OoeJSchG.abgabeVerboten, OoeJSchG.jung,
      SJG.abgabeVerboten, SJG.jung, StJG.abgabeVerboten, StJG.jung,
      TJG.abgabeVerboten, TJG.jung, VbgKJG.abgabeVerboten, VbgKJG.jung,
      WrJSchG.abgabeVerboten, WrJSchG.jung] <;> omega

/-- **Privatwohnung, genau:** In der Privatwohnung (`Ort.privat`) ist der Konsum von Bier und Wein
    genau dann erlaubt, wenn der Mensch mindestens 16 ist **oder** das Land zur Ostregion zählt;
    Spirituosen und Nikotin genau dann, wenn er mindestens 18 ist oder das Land zur Ostregion zählt.
    Das verallgemeinert `privat_ostregion_vs_rest` für den Konsum von zwei Altern auf alle. -/
theorem privat_erlaubt_gdw (land : Bundesland) (a : Nat) (h : Handlung) :
    (darf land a .bierWein h Ort.privat = some true ↔ 16 ≤ a ∨ istOstregion land = true) ∧
    (darf land a .spirituose h Ort.privat = some true ↔ 18 ≤ a ∨ istOstregion land = true) ∧
    (darf land a .nikotin h Ort.privat = some true ↔ 18 ≤ a ∨ istOstregion land = true) := by
  cases land <;>
    simp [darf, erwerbRauschmittelUngeregelt, Ort.privat, Ort.oeffentlich, istOstregion,
      BgldJSchG.stoffVerboten, BgldJSchG.jung, KJSG.stoffVerboten, KJSG.jung,
      NOeJG.stoffVerboten, NOeJG.jung, OoeJSchG.stoffVerboten, OoeJSchG.jung,
      SJG.stoffVerboten, SJG.jung, StJG.stoffVerboten, StJG.jung,
      TJG.stoffVerboten, TJG.jung, VbgKJG.stoffVerboten, VbgKJG.jung,
      WrJSchG.stoffVerboten, WrJSchG.jung] <;> omega

/-- **Außerhalb der Ostregion spielt der Ort keine Rolle (Konsum):** In Kärnten, Oberösterreich,
    Salzburg, Steiermark, Tirol und Vorarlberg hängt das Ergebnis von `darf` nicht vom Ort ab. -/
theorem ort_egal_ausserhalb_ostregion (land : Bundesland) (hl : istOstregion land = false)
    (a : Nat) (s : Stoff) (h : Handlung) (o o' : Ort) : darf land a s h o = darf land a s h o' := by
  cases land <;> simp_all [darf, istOstregion, erwerbRauschmittelUngeregelt,
    BgldJSchG.stoffVerboten, BgldJSchG.jung, KJSG.stoffVerboten, KJSG.jung,
      NOeJG.stoffVerboten, NOeJG.jung, OoeJSchG.stoffVerboten, OoeJSchG.jung,
      SJG.stoffVerboten, SJG.jung, StJG.stoffVerboten, StJG.jung,
      TJG.stoffVerboten, TJG.jung, VbgKJG.stoffVerboten, VbgKJG.jung,
      WrJSchG.stoffVerboten, WrJSchG.jung]

/-- **Außerhalb der Ostregion spielt der Ort keine Rolle (Abgabe).** -/
theorem abgabe_ort_egal_ausserhalb_ostregion (land : Bundesland) (hl : istOstregion land = false)
    (a : Nat) (s : Stoff) (o o' : Ort) : darfAbgeben land a s o = darfAbgeben land a s o' := by
  cases land <;> simp_all [darfAbgeben, abgabeModelliert, istOstregion,
    BgldJSchG.abgabeVerboten, BgldJSchG.jung, KJSG.abgabeVerboten, KJSG.jung,
      NOeJG.abgabeVerboten, NOeJG.jung, OoeJSchG.abgabeVerboten, OoeJSchG.jung,
      SJG.abgabeVerboten, SJG.jung, StJG.abgabeVerboten, StJG.jung,
      TJG.abgabeVerboten, TJG.jung, VbgKJG.abgabeVerboten, VbgKJG.jung,
      WrJSchG.abgabeVerboten, WrJSchG.jung]

/-- Beispiel zu den Schwellen: Ein 15-Jähriger darf in der Privatwohnung Bier nur in der Ostregion
    (Wien), nicht in Tirol; ein 17-Jähriger Spirituosen nur in der Ostregion (Burgenland), nicht in
    Salzburg; ein 16-Jähriger darf Bier auf der Straße überall. -/
example :
    darf .wien 15 .bierWein .konsumieren Ort.privat = some true ∧
    darf .tirol 15 .bierWein .konsumieren Ort.privat = some false ∧
    darf .burgenland 17 .spirituose .konsumieren Ort.privat = some true ∧
    darf .salzburg 17 .spirituose .konsumieren Ort.privat = some false ∧
    darf .kaernten 16 .bierWein .konsumieren Ort.strasse = some true := by
  decide

/-- **Älter nie strenger (Ausgehzeiten), alle neun Länder, jedes Alter und jede Uhrzeit:** Ist ein
    Aufenthalt erlaubt, so bleibt er es, wenn man bei sonst gleichen Umständen (Ort, Uhrzeit,
    Begleitung, Grund, behördliche Beschränkung) das Alter erhöht. Verallgemeinert Wiens eigenes
    `aelter_nie_strenger` auf alle Länder.
    Aussage über das Modell `aufenthaltErlaubt`. -/
theorem aufenthalt_aelter_nie_strenger (land : Bundesland) (a : Aufenthalt) {n : Nat}
    (hn : a.alter ≤ n) (hd : aufenthaltErlaubt land a = some true) :
    aufenthaltErlaubt land { a with alter := n } = some true := by
  cases land <;>
    simp_all [aufenthaltErlaubt,
      BgldJSchG.aufenthaltErlaubt, BgldJSchG.erlaubteZeit, BgldJSchG.istBegleitperson,
      KJSG.aufenthaltErlaubt, KJSG.erlaubteZeit, KJSG.istAufsichtsperson,
      NOeJG.aufenthaltErlaubt, NOeJG.erlaubteZeit, NOeJG.istBegleitperson,
      OoeJSchG.aufenthaltErlaubt, OoeJSchG.erlaubteZeit, OoeJSchG.istAufsichtsperson, OoeJSchG.jung,
      SJG.aufenthaltErlaubt, SJG.erlaubteZeit, SJG.istAufsichtsperson,
      StJG.aufenthaltErlaubt, StJG.erlaubteZeit, StJG.istAufsichtsperson,
      TJG.aufenthaltErlaubt, TJG.erlaubteZeit, TJG.istAufsichtsperson,
      VbgKJG.aufenthaltErlaubt, VbgKJG.erlaubteZeit, VbgKJG.istAufsichtsperson,
      WrJSchG.aufenthaltErlaubt, WrJSchG.erlaubteZeit, WrJSchG.begleitet, WrJSchG.istBegleitperson,
      WrJSchG.jung, Uhrzeit.zwischen, Uhrzeit.um] <;> grind

/-- **Eltern als Begleitung (alle neun Länder):** Begleitet ein Erziehungsberechtigter den jungen
    Menschen und gibt es keine behördliche Beschränkung, so ist der Aufenthalt in jedem Land, in
    jedem Alter, zu jeder Uhrzeit und an jedem Ort erlaubt. Aussage über das Modell; das Gesetz
    nennt in einigen Ländern weitere Voraussetzungen (Kindeswohl, Ziele des Jugendschutzes, etwa
    § 15 Abs 2 Z 2 StJG), die das Modell nicht abbildet. -/
theorem eltern_begleitung_nie_verboten (land : Bundesland) (a : Aufenthalt) (b : Begleitung)
    (hb : a.begleitung = some b) (he : b.erziehungsberechtigt = true)
    (hr : a.behoerdlichBeschraenkt = false) : aufenthaltErlaubt land a = some true := by
  cases land <;>
    simp_all [aufenthaltErlaubt,
      BgldJSchG.aufenthaltErlaubt, BgldJSchG.erlaubteZeit, BgldJSchG.istBegleitperson,
      KJSG.aufenthaltErlaubt, KJSG.erlaubteZeit, KJSG.istAufsichtsperson,
      NOeJG.aufenthaltErlaubt, NOeJG.erlaubteZeit, NOeJG.istBegleitperson,
      OoeJSchG.aufenthaltErlaubt, OoeJSchG.erlaubteZeit, OoeJSchG.istAufsichtsperson, OoeJSchG.jung,
      SJG.aufenthaltErlaubt, SJG.erlaubteZeit, SJG.istAufsichtsperson,
      StJG.aufenthaltErlaubt, StJG.erlaubteZeit, StJG.istAufsichtsperson,
      TJG.aufenthaltErlaubt, TJG.erlaubteZeit, TJG.istAufsichtsperson,
      VbgKJG.aufenthaltErlaubt, VbgKJG.erlaubteZeit, VbgKJG.istAufsichtsperson,
      WrJSchG.aufenthaltErlaubt, WrJSchG.erlaubteZeit, WrJSchG.begleitet, WrJSchG.istBegleitperson,
      WrJSchG.jung, Uhrzeit.zwischen, Uhrzeit.um]

/-- **Ein rechtfertigender Grund schadet nirgends:** Ist ein Aufenthalt in einem Land erlaubt, so bleibt
    er es, wenn ein rechtfertigender Grund (Heimweg und Ähnliches) hinzukommt. -/
theorem grund_nie_schaedlich (land : Bundesland) (a : Aufenthalt)
    (hd : aufenthaltErlaubt land a = some true) :
    aufenthaltErlaubt land { a with rechtfertigenderGrund := true } = some true := by
  cases land <;>
    simp_all [aufenthaltErlaubt,
      BgldJSchG.aufenthaltErlaubt, BgldJSchG.erlaubteZeit, BgldJSchG.istBegleitperson,
      KJSG.aufenthaltErlaubt, KJSG.erlaubteZeit, KJSG.istAufsichtsperson,
      NOeJG.aufenthaltErlaubt, NOeJG.erlaubteZeit, NOeJG.istBegleitperson,
      OoeJSchG.aufenthaltErlaubt, OoeJSchG.erlaubteZeit, OoeJSchG.istAufsichtsperson, OoeJSchG.jung,
      SJG.aufenthaltErlaubt, SJG.erlaubteZeit, SJG.istAufsichtsperson,
      StJG.aufenthaltErlaubt, StJG.erlaubteZeit, StJG.istAufsichtsperson,
      TJG.aufenthaltErlaubt, TJG.erlaubteZeit, TJG.istAufsichtsperson,
      VbgKJG.aufenthaltErlaubt, VbgKJG.erlaubteZeit, VbgKJG.istAufsichtsperson,
      WrJSchG.aufenthaltErlaubt, WrJSchG.erlaubteZeit, WrJSchG.begleitet, WrJSchG.istBegleitperson,
      WrJSchG.jung, Uhrzeit.zwischen, Uhrzeit.um] <;> grind

/-- **Oberösterreich und Steiermark kennen im Modell keinen rechtfertigenden Grund:** Für jeden
    Aufenthalt macht der Grund dort keinen Unterschied. Das ist die Lesart der Module `OoeJSchG` (§ 5
    Abs 1: keine Heimweg-Ausnahme) und `StJG` (§ 15 Abs 2 Z 1: kein allgemeiner
    Heimweg-Tatbestand), keine zusätzliche Aussage über das Gesetz. -/
theorem grund_ooe_stmk_ohne_wirkung (land : Bundesland)
    (hl : land = .oberoesterreich ∨ land = .steiermark) (a : Aufenthalt) :
    aufenthaltErlaubt land { a with rechtfertigenderGrund := true } =
      aufenthaltErlaubt land { a with rechtfertigenderGrund := false } := by
  rcases hl with rfl | rfl <;>
    simp [aufenthaltErlaubt, OoeJSchG.aufenthaltErlaubt, StJG.aufenthaltErlaubt]

/-- **Wo der Grund auf der Straße wirkt** (Lesart der Module, siehe `grund_ooe_stmk_ohne_wirkung`): Auf der Straße (`Ort.strasse`) rettet der rechtfertigende
    Grund den Aufenthalt in allen Ländern außer Oberösterreich und der Steiermark, in jedem Alter,
    zu jeder Uhrzeit und ohne Begleitung. -/
theorem grund_auf_der_strasse (land : Bundesland) (hl1 : land ≠ .oberoesterreich)
    (hl2 : land ≠ .steiermark) (a : Aufenthalt) (ho : a.ort = Ort.strasse) :
    aufenthaltErlaubt land { a with rechtfertigenderGrund := true } = some true := by
  cases land <;>
    simp_all [aufenthaltErlaubt, Ort.strasse,
      BgldJSchG.aufenthaltErlaubt, BgldJSchG.erlaubteZeit, BgldJSchG.istBegleitperson,
      KJSG.aufenthaltErlaubt, KJSG.erlaubteZeit, KJSG.istAufsichtsperson,
      NOeJG.aufenthaltErlaubt, NOeJG.erlaubteZeit, NOeJG.istBegleitperson,
      OoeJSchG.aufenthaltErlaubt, OoeJSchG.erlaubteZeit, OoeJSchG.istAufsichtsperson, OoeJSchG.jung,
      SJG.aufenthaltErlaubt, SJG.erlaubteZeit, SJG.istAufsichtsperson,
      StJG.aufenthaltErlaubt, StJG.erlaubteZeit, StJG.istAufsichtsperson,
      TJG.aufenthaltErlaubt, TJG.erlaubteZeit, TJG.istAufsichtsperson,
      VbgKJG.aufenthaltErlaubt, VbgKJG.erlaubteZeit, VbgKJG.istAufsichtsperson,
      WrJSchG.aufenthaltErlaubt, WrJSchG.erlaubteZeit, WrJSchG.begleitet, WrJSchG.istBegleitperson,
      WrJSchG.jung, Uhrzeit.zwischen, Uhrzeit.um]

/-- **Der Grund entscheidet an einem Beispiel genau in den sieben anderen Ländern** (Lesart der Module
    zu Oberösterreich und Steiermark, siehe `grund_ooe_stmk_ohne_wirkung`; „Grund“ steht für den
    rechtfertigenden, triftigen oder wichtigen Grund der Länder, in Salzburg mit rechtzeitigem Heimweg;
    die steirische Ausnahme für den Arbeitsweg vor 5 Uhr ist nicht modelliert): Eine
    15-Jährige, um 2:00 Uhr allein auf der Straße, mit rechtfertigendem Grund (etwa Heimweg): in
    Oberösterreich und der Steiermark nicht erlaubt, in den übrigen sieben Ländern erlaubt. -/
theorem grund_beispiel_gdw (land : Bundesland) :
    aufenthaltErlaubt land
      { alter := 15, ort := Ort.strasse, zeit := Uhrzeit.um 2 0, begleitung := none,
        rechtfertigenderGrund := true, behoerdlichBeschraenkt := false } = some true ↔
      (land ≠ .oberoesterreich ∧ land ≠ .steiermark) := by
  cases land <;> decide

/-- Gegenstück zu `grund_beispiel_gdw` ohne Grund: in keinem Land erlaubt. -/
theorem ohne_grund_beispiel_nirgends (land : Bundesland) :
    aufenthaltErlaubt land
      { alter := 15, ort := Ort.strasse, zeit := Uhrzeit.um 2 0, begleitung := none,
        rechtfertigenderGrund := false, behoerdlichBeschraenkt := false } = some false := by
  cases land <;> decide

/-- Beispiel zu `aufenthalt_aelter_nie_strenger` und `eltern_begleitung_nie_verboten`: Ein 13-Jähriger
    um 23:30 Uhr allein auf der Straße ist in Wien verboten, mit 14 erlaubt; mit der Mutter als
    Begleitung ist er es schon mit 13. -/
example :
    aufenthaltErlaubt .wien
      { alter := 13, ort := Ort.strasse, zeit := Uhrzeit.um 23 30, begleitung := none,
        rechtfertigenderGrund := false, behoerdlichBeschraenkt := false } = some false ∧
    aufenthaltErlaubt .wien
      { alter := 14, ort := Ort.strasse, zeit := Uhrzeit.um 23 30, begleitung := none,
        rechtfertigenderGrund := false, behoerdlichBeschraenkt := false } = some true ∧
    aufenthaltErlaubt .wien
      { alter := 13, ort := Ort.strasse, zeit := Uhrzeit.um 23 30,
        begleitung := some ⟨40, true, false, false⟩,
        rechtfertigenderGrund := false, behoerdlichBeschraenkt := false } = some true := by
  decide

end AustrianLawLean.Jugendschutz
