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
* **Ab 18 Alkohol und Tabak überall frei (`darf_ab_18`, `darfAbgeben_ab_18`):** Für Alkohol und Tabak/Nikotin gibt es in
  keinem Land eine Beschränkung ab dem vollendeten 18. Lebensjahr (sonstige Rauschmittel sind
  ausgenommen: Tirol, beim Erwerb auch Burgenland und Niederösterreich, und bei der Abgabe fünf
  Länder modellieren sie nicht).
* **Stoffstufen (`spirituose_dann_bierWein`, `alkoholfrei_immer_erlaubt`, `nikotin_wie_spirituose`,
  `abgabe_spirituose_dann_bierWein`, `abgabe_nikotin_wie_spirituose`):**
  Wer in einem Land Spirituosen darf, darf dort auch Bier und Wein; Alkoholfreies ist im Modell nie beschränkt; Nikotin ist in allen neun Ländern wie Spirituosen gestellt (Modell, nicht
  Gesetzesaussage).
* **Genaue Schwelle auf der Straße (`strasse_erlaubt_gdw`, `strasse_abgabe_gdw`):** An einem allgemein
  zugänglichen Ort ist der Konsum von Bier und Wein in jedem Land genau ab 16 „erlaubt“ im Sinn des
  Modells, der von Spirituosen und Nikotin genau ab 18: die Altersschwelle ist ausgeschrieben, die
  Länder stimmen dort überein wie in `alkohol_tabak_oeffentlich_einheitlich`, mit denselben Vorbehalten.
  Nicht geprüft sind die Promille-, Berauschungs- und Alkoholisierungsgrenzen (K-JSG § 12 Abs 2,
  S.JG § 36 Abs 1, StJG § 18 Abs 2 Z 2, Vbg. KJG § 16 Abs 2 lit b); „erlaubt“ heißt daher nicht, dass
  alle Voraussetzungen des Gesetzes geprüft sind.
* **Privatwohnung (`privat_erlaubt_gdw`, `ort_egal_ausserhalb_ostregion`,
  `abgabe_ort_egal_ausserhalb_ostregion`):** In Wien, Niederösterreich
  und Burgenland (Ostregion) ist im Modell in der Privatwohnung jedes Alter für Alkohol und Nikotin erlaubt;
  in den übrigen sechs Ländern spielt der Ort überhaupt keine Rolle (der Konsum in der Wohnung ist
  wie auf der Straße beschränkt).
* **Ausgehzeiten (`aufenthalt_aelter_nie_strenger`, `eltern_begleitung_ausgehzeit_erlaubt`,
  `grund_nie_schaedlich`, `grund_ooe_stmk_ohne_wirkung`, `grund_auf_der_strasse`,
  `grund_beispiel_gdw`):** Mit höherem Alter ist
  ein Aufenthalt in keinem Land neu verboten; Eltern als Begleitung machen die Ausgehzeit im Modell überall
  erlaubt (außer bei Veranstaltungen in Tirol, § 14 Abs 1 TJG; Kino und Theater in Salzburg, § 28 S.JG, sind kein `Aufenthalt`), an allgemein zugänglichen Orten im Sinn der Ausgehzeiten und wenn keine behördliche Beschränkung
  besteht (Aufenthaltsverbote für bestimmte Lokale, die auch mit Eltern gelten, sind nicht modelliert, etwa
  § 8 Abs 3 und 4 K-JSG, § 5 Abs 2 Oö. JSchG, § 16 Abs 1 NÖ JG; ebenso nicht die Ziel- und Wohlklauseln
  einiger Länder); ein rechtfertigender Grund schadet nirgends; Oberösterreich und die Steiermark kennen im Modell keinen
  solchen Grund (Lesart der Module `OoeJSchG` und `StJG`: kein allgemeiner Heimweg-Tatbestand), und
  dort entscheidet er nie.

## Nicht modelliert

Alles, was die Querschnitte nicht modellieren: die 0,5-Vol-%-Schwelle bei Spirituosen (Burgenland,
Kärnten, Salzburg), Ausnahmen für Verheiratete, Zivildiener und Bundesheer, Promillegrenzen (Kärnten),
Berauschung (Salzburg, Steiermark), wesentliche Beeinträchtigung (Steiermark), Abgabe an offensichtlich
Alkoholisierte (Vorarlberg, § 16 Abs 2 lit b), Berufsausbildungsausnahmen (Oberösterreich, Steiermark), Veranstaltungen (außer in Salzburg und Tirol nach den
Regeln für Orte) und Lokale,
Strafen außer Wien, Aufenthaltsverbote für bestimmte Lokale (auch mit Eltern), sonstige Rauschmittel in
Tirol.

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

/-- **Alkoholfreies (Konsum), ausgewiesen:** Der Satz entfaltet nur die Definitionen (kein Schluss
    aus „Bier und Wein erlaubt“): Alkoholfreies ist im Modell in jedem Land, Alter, Ort und bei jeder
    Handlung unbeschränkt. -/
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

/-- **Genaue Altersschwelle auf der Straße (Konsum), im Modell:** An einem allgemein zugänglichen Ort ist
    Erwerb, Besitz und Konsum von Bier und Wein in jedem der neun Länder im Sinn des Modells genau ab 16
    erlaubt (`some true`), von Spirituosen und Nikotin genau ab 18, für jedes Alter. Ohne die
    Promille-, Berauschungs- und Alkoholisierungsgrenzen (K-JSG § 12 Abs 2, S.JG § 36 Abs 1,
    StJG § 18 Abs 2 Z 2, Vbg. KJG § 16 Abs 2 lit b): „erlaubt“ heißt nur, dass keine Altersgrenze entgegensteht. -/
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

/-- **Genaue Altersschwelle auf der Straße (Abgabe), im Modell:** Dieselbe Schwelle für die Abgabe:
    Bier und Wein genau ab 16, Spirituosen und Nikotin genau ab 18, ohne die Promille-, Berauschungs- und
    Alkoholisierungsgrenzen (insbesondere Vbg. KJG § 16 Abs 2 lit b: keine Abgabe an offensichtlich
    Alkoholisierte, auch nicht Bier und Wein). -/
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

/-- Beispiel zu `ort_egal_ausserhalb_ostregion` und `abgabe_ort_egal_ausserhalb_ostregion`: In
    Salzburg sind Konsum und Abgabe von Spirituosen an einen 17-Jährigen in der Privatwohnung wie auf
    der Straße zu beurteilen (beides verboten); in Wien (Ostregion) gilt das nicht. -/
example :
    darf .salzburg 17 .spirituose .konsumieren Ort.privat =
      darf .salzburg 17 .spirituose .konsumieren Ort.strasse ∧
    darfAbgeben .salzburg 17 .spirituose Ort.privat = darfAbgeben .salzburg 17 .spirituose Ort.strasse ∧
    darf .salzburg 17 .spirituose .konsumieren Ort.privat = some false ∧
    darf .wien 17 .spirituose .konsumieren Ort.privat ≠
      darf .wien 17 .spirituose .konsumieren Ort.strasse :=
  ⟨ort_egal_ausserhalb_ostregion .salzburg rfl 17 .spirituose .konsumieren _ _,
   abgabe_ort_egal_ausserhalb_ostregion .salzburg rfl 17 .spirituose _ _, by decide, by decide⟩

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

/-- Salzburg, Veranstaltungen (§ 33 S.JG): älter ist nie strenger. -/
private theorem sbg_veranstaltung_aelter {a n : Nat} (h : a ≤ n) (t : Uhrzeit) (b : Bool)
    (hd : SJG.veranstaltungErlaubt a t b = some true) : SJG.veranstaltungErlaubt n t b = some true := by
  unfold SJG.veranstaltungErlaubt SJG.erlaubteZeit Uhrzeit.zwischen Uhrzeit.um at hd ⊢
  cases b <;> grind

/-- Tirol, Veranstaltungen (§ 14 TJG): älter ist nie strenger. -/
private theorem tirol_veranstaltung_aelter {a n : Nat} (h : a ≤ n) (t : Uhrzeit) (b : Bool)
    (hd : TJG.veranstaltungErlaubt a t b = some true) : TJG.veranstaltungErlaubt n t b = some true := by
  unfold TJG.veranstaltungErlaubt Uhrzeit.zwischen Uhrzeit.um at hd ⊢
  cases b <;> grind

/-- **Älter nie strenger (Ausgehzeiten), alle neun Länder, jedes Alter und jede Uhrzeit:** Ist ein
    Aufenthalt erlaubt, so bleibt er es, wenn man bei sonst gleichen Umständen (Ort, Uhrzeit,
    Begleitung, Grund, behördliche Beschränkung) das Alter erhöht. Verallgemeinert Wiens eigenes
    `aelter_nie_strenger` auf alle Länder.
    Aussage über das Modell `aufenthaltErlaubt`. -/
theorem aufenthalt_aelter_nie_strenger (land : Bundesland) (a : Aufenthalt) {n : Nat}
    (hn : a.alter ≤ n) (hd : aufenthaltErlaubt land a = some true) :
    aufenthaltErlaubt land { a with alter := n } = some true := by
  have hsbg : SJG.aufenthaltErlaubt a = true → SJG.aufenthaltErlaubt { a with alter := n } = true := by
    simp only [SJG.aufenthaltErlaubt, SJG.erlaubteZeit, Uhrzeit.zwischen, Uhrzeit.um]
    grind
  have htir : TJG.aufenthaltErlaubt a = true → TJG.aufenthaltErlaubt { a with alter := n } = true := by
    simp only [TJG.aufenthaltErlaubt, TJG.erlaubteZeit, Uhrzeit.zwischen, Uhrzeit.um]
    grind
  cases land
  case salzburg =>
    simp only [aufenthaltErlaubt, SJG.aufenthaltErlaubtW] at hd ⊢
    by_cases hv : a.ort.oeffentlicheVeranstaltung = true
    · by_cases hs : SJG.aufenthaltErlaubt a = true
      · simp [hv, hs, hsbg hs] at hd ⊢
        by_cases hb : SJG.jung a.alter = true ∧ a.behoerdlichBeschraenkt = true
        · simp [hb] at hd
        · have hbn : ¬ (SJG.jung n = true ∧ a.behoerdlichBeschraenkt = true) := by
            simp only [SJG.jung, decide_eq_true_eq] at hb ⊢
            rintro ⟨h1, h2⟩
            exact hb ⟨by omega, h2⟩
          rw [ite_eq_right hb] at hd
          rw [ite_eq_right hbn]
          exact sbg_veranstaltung_aelter hn _ _ hd
      · simp [hv, hs] at hd
    · simp [hv] at hd ⊢
      exact hsbg hd
  case tirol =>
    simp only [aufenthaltErlaubt, TJG.aufenthaltErlaubtW] at hd ⊢
    by_cases hv : a.ort.oeffentlicheVeranstaltung = true
    · by_cases hs : TJG.aufenthaltErlaubt a = true
      · simp [hv, hs, htir hs] at hd ⊢
        by_cases hb : TJG.jung a.alter = true ∧ a.behoerdlichBeschraenkt = true
        · simp [hb] at hd
        · have hbn : ¬ (TJG.jung n = true ∧ a.behoerdlichBeschraenkt = true) := by
            simp only [TJG.jung, decide_eq_true_eq] at hb ⊢
            rintro ⟨h1, h2⟩
            exact hb ⟨by omega, h2⟩
          rw [ite_eq_right hb] at hd
          rw [ite_eq_right hbn]
          exact tirol_veranstaltung_aelter hn _ _ hd
      · simp [hv, hs] at hd
    · simp [hv] at hd ⊢
      exact htir hd
  all_goals
      simp_all [aufenthaltErlaubt,
        BgldJSchG.aufenthaltErlaubt, BgldJSchG.erlaubteZeit, BgldJSchG.istBegleitperson,
        KJSG.aufenthaltErlaubt, KJSG.erlaubteZeit, KJSG.istAufsichtsperson,
        NOeJG.aufenthaltErlaubt, NOeJG.erlaubteZeit, NOeJG.istBegleitperson,
        OoeJSchG.aufenthaltErlaubt, OoeJSchG.erlaubteZeit, OoeJSchG.istAufsichtsperson, OoeJSchG.jung,
        StJG.aufenthaltErlaubt, StJG.erlaubteZeit, StJG.istAufsichtsperson,
        VbgKJG.aufenthaltErlaubt, VbgKJG.erlaubteZeit, VbgKJG.istAufsichtsperson,
        WrJSchG.aufenthaltErlaubt, WrJSchG.erlaubteZeit, WrJSchG.begleitet, WrJSchG.istBegleitperson,
        WrJSchG.jung, Uhrzeit.zwischen, Uhrzeit.um] <;> grind

/-- **Eltern als Begleitung (alle neun Länder), nur die Ausgehzeit:** Begleitet ein Erziehungsberechtigter
    den jungen Menschen und gibt es keine behördliche Beschränkung, so ist der Aufenthalt im Sinn der
    Ausgehzeiten (`aufenthaltErlaubt`) in jedem Land, in jedem Alter und zu jeder Uhrzeit erlaubt; ausgenommen sind
    öffentliche Veranstaltungen in Tirol, die Kinder auch begleitet um 24 Uhr verlassen müssen (§ 14 Abs 1 TJG). Kino und Theater in
    Salzburg sind auch mit Eltern zeitlich begrenzt (§ 28 S.JG, `SJG.filmErlaubt`); `Aufenthalt` erfasst sie nicht. Aussage über das Modell, nicht „an jedem Ort“: Die
    Aufenthaltsverbote für bestimmte Lokale gelten auch mit Eltern (K-JSG § 8 Abs 3 und 4: Nachtlokale,
    Bordelle, Wettbüros; Oö. JSchG § 5 Abs 2: Nachtklubs und ähnliche Betriebe; NÖ JG § 16 Abs 1:
    Nachtlokale, Branntweinschenken) und sind nicht modelliert. Das Gesetz nennt in einigen Ländern
    weitere Voraussetzungen (Kindeswohl, Ziele des Jugendschutzes, etwa § 15 Abs 2 Z 2 StJG), die das
    Modell nicht abbildet. -/
theorem eltern_begleitung_ausgehzeit_erlaubt (land : Bundesland) (a : Aufenthalt) (b : Begleitung)
    (hb : a.begleitung = some b) (he : b.erziehungsberechtigt = true)
    (hr : a.behoerdlichBeschraenkt = false) (hv : land ≠ .tirol ∨ a.ort.oeffentlicheVeranstaltung = false) :
    aufenthaltErlaubt land a = some true := by
  cases land <;>
    simp_all [aufenthaltErlaubt,
      BgldJSchG.aufenthaltErlaubt, BgldJSchG.erlaubteZeit, BgldJSchG.istBegleitperson,
      KJSG.aufenthaltErlaubt, KJSG.erlaubteZeit, KJSG.istAufsichtsperson,
      NOeJG.aufenthaltErlaubt, NOeJG.erlaubteZeit, NOeJG.istBegleitperson,
      OoeJSchG.aufenthaltErlaubt, OoeJSchG.erlaubteZeit, OoeJSchG.istAufsichtsperson, OoeJSchG.jung,
      SJG.aufenthaltErlaubtW, SJG.aufenthaltErlaubt, SJG.veranstaltungErlaubt, SJG.erlaubteZeit, SJG.istAufsichtsperson,
      StJG.aufenthaltErlaubt, StJG.erlaubteZeit, StJG.istAufsichtsperson,
      TJG.aufenthaltErlaubtW, TJG.aufenthaltErlaubt, TJG.veranstaltungErlaubt, TJG.erlaubteZeit, TJG.istAufsichtsperson,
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
      SJG.aufenthaltErlaubtW, SJG.aufenthaltErlaubt, SJG.veranstaltungErlaubt, SJG.erlaubteZeit, SJG.istAufsichtsperson,
      StJG.aufenthaltErlaubt, StJG.erlaubteZeit, StJG.istAufsichtsperson,
      TJG.aufenthaltErlaubtW, TJG.aufenthaltErlaubt, TJG.veranstaltungErlaubt, TJG.erlaubteZeit, TJG.istAufsichtsperson,
      VbgKJG.aufenthaltErlaubt, VbgKJG.erlaubteZeit, VbgKJG.istAufsichtsperson,
      WrJSchG.aufenthaltErlaubt, WrJSchG.erlaubteZeit, WrJSchG.begleitet, WrJSchG.istBegleitperson,
      WrJSchG.jung, Uhrzeit.zwischen, Uhrzeit.um] <;> grind

/-- **Oberösterreich und Steiermark kennen im Modell keinen rechtfertigenden Grund:** Für jeden
    Aufenthalt macht der Grund dort keinen Unterschied. Das ist die Lesart der Module `OoeJSchG` (§ 5
    Abs 1: keine Heimweg-Ausnahme) und `StJG` (§ 15 Abs 2 Z 1: kein allgemeiner
    Heimweg-Tatbestand), keine zusätzliche Aussage über das Gesetz. Die beiden Ausnahmen im
    Schlussteil von § 15 Abs 2 Z 1 StJG (beaufsichtigter Bereich bei der Wohnung, Weg zum Betriebs-
    oder Ausbildungsort vor 5 Uhr) stehen in `StJG.aufenthaltErlaubtMitAusnahmen`, nicht in `aufenthaltErlaubt`; „ohne Wirkung“ gilt nur für den allgemeinen
    rechtfertigenden Grund des Modells. -/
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
      SJG.aufenthaltErlaubtW, SJG.aufenthaltErlaubt, SJG.veranstaltungErlaubt, SJG.erlaubteZeit, SJG.istAufsichtsperson,
      StJG.aufenthaltErlaubt, StJG.erlaubteZeit, StJG.istAufsichtsperson,
      TJG.aufenthaltErlaubtW, TJG.aufenthaltErlaubt, TJG.veranstaltungErlaubt, TJG.erlaubteZeit, TJG.istAufsichtsperson,
      VbgKJG.aufenthaltErlaubt, VbgKJG.erlaubteZeit, VbgKJG.istAufsichtsperson,
      WrJSchG.aufenthaltErlaubt, WrJSchG.erlaubteZeit, WrJSchG.begleitet, WrJSchG.istBegleitperson,
      WrJSchG.jung, Uhrzeit.zwischen, Uhrzeit.um]

/-- **Der Grund entscheidet an einem Beispiel genau in den sieben anderen Ländern** (Lesart der Module
    zu Oberösterreich und Steiermark, siehe `grund_ooe_stmk_ohne_wirkung`; „Grund“ steht für den
    rechtfertigenden, triftigen oder wichtigen Grund der Länder; den Heimweg nennt das Gesetz ausdrücklich nur in
    Burgenland (§ 8), Wien (§ 8 Abs 2) und
    Salzburg (§ 24 Abs 2 Z 1: rechtzeitig angetreten), in Kärnten, Niederösterreich, Tirol und Vorarlberg ist er erst eine Wertung als
    triftiger bzw. wichtiger Grund (hier als Eingabe `rechtfertigenderGrund := true` gesetzt);
    die steirische Ausnahme für den Arbeitsweg vor 5 Uhr steht in `StJG.aufenthaltErlaubtMitAusnahmen`): Eine
    15-Jährige, um 2:00 Uhr allein auf der Straße, mit rechtfertigendem Grund (Eingabe; Heimweg zählt dazu
    nach den drei genannten Ländern, in den übrigen eine Wertung): in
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

/-- Beispiel zu `aufenthalt_aelter_nie_strenger` und `eltern_begleitung_ausgehzeit_erlaubt`: Ein 13-Jähriger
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
