import AustrianLawLean.ArbVG.Wahlrecht
import AustrianLawLean.Grundlagen.Pflichtschablone

/-!
# Betriebsratswahl: Allaussagen statt Einzelwerte (§§ 52, 53, 55, 62 ArbVG)

Fassung: wie `ArbVG.Wahlrecht` (RIS, geltende Fassung am 10. Dezember 2026; Arbeitsverfassungsgesetz, Gesetzesnummer `10008329`:
§ 52 `NOR40229115`, § 53 `NOR40123091`, § 55 `NOR40123092`, § 62 `NOR12097030`). Der Wortlaut steht im Kopf von `ArbVG.Wahlrecht`; dieses Modul
ändert dort nichts, es beweist nur mehr über dieselben Definitionen.

`ArbVG.Wahlrecht` prüft die Grenzen an einzelnen Werten (`decide` an 15/16 Jahren, 5/9/10 Arbeitnehmern, einem Beschäftigungsbeginn). Hier stehen die
Aussagen für **alle** Eingaben:

* **Aktives Wahlrecht (§ 52 Abs 1):** `aktiv_unter_sechzehn`, `aktiv_nicht_am_wahltag`, `aktiv_nicht_am_stichtag`, `aktiv_ab_sechzehn`.
* **Unterstützungsunterschriften (§ 55 Abs 4 ArbVG, § 20 Abs 2 BRWO 1974):** `unterschriften_doppelte_mitgliederzahl` (5 bis 100 Arbeitnehmer), `unterschriften_mono` (ab 5 Arbeitnehmern), `unterschriften_none_iff` (genau unter 5);
  für Betriebe von 5 bis 100 Arbeitnehmern: `wahlvorschlag_iff` (gültig genau dann, wenn mindestens so viele Nicht-Wahlwerber unterschrieben haben, wie Mitglieder zu wählen sind, und alle
  Unterschriften zusammen die doppelte Mitgliederzahl erreichen), `wahlvorschlag_wahlwerber_allein`, `wahlvorschlag_wahlwerber_deckel`,
  `wahlvorschlag_mono`.
* **Sechs Monate (§ 53 Abs 1 Z 2, Lesart des Moduls `ArbVG.Wahlrecht`; alle Sätze für gültige Daten ab dem Jahr 1600):** `sechsMonate_iff_tage` (Tageszahlen), `sechsMonate_mono_ausschreibung`,
  `sechsMonate_mono_beginn`, `sechsMonate_unter_181`, `sechsMonate_ab_184`; die Schranken 181 und 184 Tage folgen aus `Grundlagen.Datum.monate_laenge`,
  sind dort für sechs Monate scharf (`Grundlagen.Datum.monate_untergrenze_erreicht`, `Grundlagen.Datum.monate_obergrenze_erreicht`).
* **Wählbarkeit (§ 53 Abs 1 und Abs 3):** `wahlbar_unter_achtzehn`, `wahlbar_ausgeschlossen`, `wahlbar_kein_arbeitnehmer`, `wahlbar_arbeitnehmer_offen_nie_ja`.
* **Beendigung (§ 62):** `endetVorzeitig_ja_iff`, `endetVorzeitig_nein_iff` (Rechenregel der Verknüpfung), `indiz_ja_iff`, `indiz_sonst_offen`,
  `indiz_ab_drei_mitgliedern`, `indiz_ein_ausscheiden`.

Alle Sätze betreffen die Funktionen von `ArbVG.Wahlrecht` und damit die dort genannten **Lesarten** (Stichtag der Sechsmonatsfrist; Datum sechs Monate
nach Beginn wie in § 32 Abs 2 AVG, dieser Tag selbst gilt aber schon als erfüllt, nicht erst nach seinem Ablauf; Anwendung von RS0050976 auf § 62 Z 2). Was dort Lesart ist, bleibt es hier; ein Satz über `sechsMonateBeschaeftigt` sagt
nichts darüber, ob das Gesetz die Frist so zählt.

## Nicht modelliert

* Alles, was in `ArbVG.Wahlrecht` unter »Nicht modelliert« steht (Ersatzmitglieder, Wahlverfahren).
* Allaussagen zu `wahlvorschlagGueltig` ab 101 Arbeitnehmern (die Einzelgrenzen und `unterschriften_ab_51_gleich_vier_plus_mitglieder` stehen in `ArbVG.Wahlrecht`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52, 53, 55, 62 ArbVG (Ergänzung zu `ArbVG/Wahlrecht.lean`; Rechtsprechung dort) | `wahlvorschlag_iff`, `wahlvorschlag_wahlwerber_allein`, `sechsMonate_unter_181`, `sechsMonate_ab_184`, `endetVorzeitig_ja_iff`, `indiz_ab_drei_mitgliedern`

namespace AustrianLawLean.ArbVG.WahlrechtAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Betriebsrat
open AustrianLawLean.ArbVG.Wahlrecht

/-! ## Aktives Wahlrecht (§ 52 Abs 1) -/

/-- **Satz (§ 52 Abs 1, für jeden Wähler unter 16):** Wer am Tag der Betriebsversammlung das 16. Lebensjahr nicht vollendet hat, ist nicht wahlberechtigt,
gleich was sonst feststeht (auch bei offener Arbeitnehmereigenschaft: feststehend schlägt offen). -/
theorem aktiv_unter_sechzehn (w : Waehler) (h : w.alterAmStichtag < 16) : aktivWahlberechtigt w = nein := by
  have h' : decide (16 ≤ w.alterAmStichtag) = false := by simp; omega
  simp [aktivWahlberechtigt, h', ofBool, und]

/-- **Satz (§ 52 Abs 1, Wahltag):** Wer am Tag der Wahl nicht im Betrieb beschäftigt ist, ist nicht wahlberechtigt, für jedes Alter und jede Arbeitnehmereigenschaft. -/
theorem aktiv_nicht_am_wahltag (w : Waehler) (h : w.beschaeftigtAmWahltag = false) : aktivWahlberechtigt w = nein := by
  simp [aktivWahlberechtigt, h, ofBool, und]

/-- **Satz (§ 52 Abs 1, Stichtag):** Wer am Tag der Betriebsversammlung nicht beschäftigt ist, ist nicht wahlberechtigt. -/
theorem aktiv_nicht_am_stichtag (w : Waehler) (h : w.beschaeftigtAmStichtag = false) : aktivWahlberechtigt w = nein := by
  simp [aktivWahlberechtigt, h, ofBool, und]

/-- **Satz (§ 52 Abs 1, ab 16):** Ab vollendetem 16. Lebensjahr und bei Beschäftigung an beiden Tagen hängt die Wahlberechtigung nur noch an der
Arbeitnehmereigenschaft: Sie ist genau so entschieden wie diese (`ja`, `nein` oder `offen`). -/
theorem aktiv_ab_sechzehn (w : Waehler) (h16 : 16 ≤ w.alterAmStichtag) (h1 : w.beschaeftigtAmStichtag = true)
    (h2 : w.beschaeftigtAmWahltag = true) : aktivWahlberechtigt w = w.arbeitnehmer := by
  have h' : decide (16 ≤ w.alterAmStichtag) = true := by simpa using h16
  simp only [aktivWahlberechtigt, h', h1, h2, Bool.and_self, ofBool]
  cases w.arbeitnehmer <;> rfl

/-- Beispiel zu `aktiv_unter_sechzehn` und `aktiv_ab_sechzehn`: 15 Jahre nicht, 16 Jahre bei offener Arbeitnehmereigenschaft offen, bei `ja` ja. -/
example :
    aktivWahlberechtigt ⟨15, true, true, offen⟩ = nein ∧ aktivWahlberechtigt ⟨16, true, true, offen⟩ = offen ∧
    aktivWahlberechtigt ⟨16, true, true, ja⟩ = ja := by
  decide

/-! ## Unterstützungsunterschriften (§ 55 Abs 4) -/

/-- **Satz (§ 55 Abs 4 Satz 2, für alle Betriebe von 5 bis 100 Arbeitnehmern):** Nötig sind doppelt so viele Unterschriften, wie Betriebsratsmitglieder zu
wählen sind, also 2 bis 8, immer eine gerade Zahl. Das erste Glied entfaltet die Definition `unterschriftenNoetig` (**ausgewiesen**), neu sind die Schranken 2 und 8. -/
theorem unterschriften_doppelte_mitgliederzahl (n : Nat) (h1 : 5 ≤ n) (h2 : n ≤ 100) :
    unterschriftenNoetig n = some (2 * mitgliederzahl n) ∧
    2 ≤ 2 * mitgliederzahl n ∧ 2 * mitgliederzahl n ≤ 8 := by
  have hm : 1 ≤ mitgliederzahl n ∧ mitgliederzahl n ≤ 4 := by
    unfold mitgliederzahl
    repeat' split
    all_goals omega
  refine ⟨?_, by omega, by omega⟩
  simp only [unterschriftenNoetig]
  split
  · omega
  · split
    · rfl
    · omega

/-- **Ausgewiesen (Bereich der Funktion, entfaltet die Definition):** `unterschriftenNoetig` hat genau dann keinen Wert, wenn unter fünf Arbeitnehmer (kein Betriebsrat) vorliegen. -/
theorem unterschriften_none_iff (n : Nat) : unterschriftenNoetig n = none ↔ n < 5 := by
  unfold unterschriftenNoetig
  repeat' split
  all_goals simp; omega

/-- **Satz (Monotonie, für alle Betriebe ab 5 Arbeitnehmern):** Mehr Arbeitnehmer verlangen nie weniger Unterschriften. -/
theorem unterschriften_mono (n m u v : Nat) (h : n ≤ m) (h1 : 5 ≤ n)
    (hu : unterschriftenNoetig n = some u) (hv : unterschriftenNoetig m = some v) : u ≤ v := by
  unfold unterschriftenNoetig at hu hv
  have hm := mitgliederzahl_mono h
  unfold mitgliederzahl at hu hv hm
  repeat' split at hu <;> repeat' split at hv
  all_goals cases hu
  all_goals cases hv
  all_goals omega

/-- Beispiel zu `unterschriften_doppelte_mitgliederzahl`: 20 Arbeitnehmer wählen drei Mitglieder, nötig sind sechs Unterschriften; 100 Arbeitnehmer: vier
Mitglieder, acht Unterschriften. -/
example : unterschriftenNoetig 20 = some (2 * mitgliederzahl 20) ∧ unterschriftenNoetig 20 = some 6 ∧
    unterschriftenNoetig 100 = some (2 * mitgliederzahl 100) ∧ unterschriftenNoetig 100 = some 8 := by
  decide

/-- **Satz (§ 55 Abs 4 Satz 2, 4 und 5, genau wann ein Wahlvorschlag gilt; für alle Betriebe von 5 bis 100 Arbeitnehmern):** Mit `m` Mitgliedern (`mitgliederzahl`)
gilt der Wahlvorschlag genau dann, wenn mindestens `m` Unterschriften von anderen Arbeitnehmern kommen (`u` zählt nur Unterschriften wahlberechtigter Arbeitnehmer; die Wahlberechtigung prüft der Satz nicht, das ist Eingabe-Annahme) (Wahlwerber werden nur bis zur Hälfte
der nötigen `2 m` angerechnet) und alle Unterschriften zusammen mindestens `2 m` ergeben. Die Hälftezahl ist hier immer ganz (`2 m` ist gerade), die
Abrundung des Gesetzes spielt für Betriebe bis 100 Arbeitnehmer keine Rolle. -/
theorem wahlvorschlag_iff (a u w : Nat) (h1 : 5 ≤ a) (h2 : a ≤ 100) :
    wahlvorschlagGueltig a u w = some true ↔ mitgliederzahl a ≤ u ∧ 2 * mitgliederzahl a ≤ u + w := by
  have hn := (unterschriften_doppelte_mitgliederzahl a h1 h2).1
  simp only [wahlvorschlagGueltig, hn]
  have e : 2 * mitgliederzahl a / 2 = mitgliederzahl a := by omega
  rw [e]
  simp only [Option.some.injEq, decide_eq_true_eq]
  omega

/-- **Satz (Wahlwerber allein genügen nie):** Ohne die Unterschrift mindestens eines anderen wahlberechtigten Arbeitnehmers ist kein Wahlvorschlag
(5 bis 100 Arbeitnehmer) gültig, auch wenn beliebig viele Wahlwerber unterschreiben. -/
theorem wahlvorschlag_wahlwerber_allein (a w : Nat) (h1 : 5 ≤ a) (h2 : a ≤ 100) :
    wahlvorschlagGueltig a 0 w = some false := by
  have hm : 1 ≤ mitgliederzahl a := (mitgliederzahl_pos_iff a).2 h1
  have hn := (unterschriften_doppelte_mitgliederzahl a h1 h2).1
  simp only [wahlvorschlagGueltig, hn]
  have e : 2 * mitgliederzahl a / 2 = mitgliederzahl a := by omega
  rw [e]
  simp only [Option.some.injEq, decide_eq_false_iff_not]
  omega

/-- **Satz (Deckel):** Mehr Wahlwerber-Unterschriften, als angerechnet werden (die Hälfte der nötigen Zahl, `mitgliederzahl a`), ändern das Ergebnis nicht:
Für jedes `w` ab der Hälfte gilt dasselbe wie für genau die Hälfte. -/
theorem wahlvorschlag_wahlwerber_deckel (a u w : Nat) (h1 : 5 ≤ a) (h2 : a ≤ 100) (hw : mitgliederzahl a ≤ w) :
    wahlvorschlagGueltig a u w = wahlvorschlagGueltig a u (mitgliederzahl a) := by
  have hn := (unterschriften_doppelte_mitgliederzahl a h1 h2).1
  simp only [wahlvorschlagGueltig, hn]
  have e : 2 * mitgliederzahl a / 2 = mitgliederzahl a := by omega
  rw [e]
  simp only [Option.some.injEq, decide_eq_decide]
  omega

/-- **Satz (Monotonie, 5 bis 100 Arbeitnehmer):** Wer mehr Unterschriften (anderer Arbeitnehmer oder von Wahlwerbern) beibringt, macht einen gültigen Wahlvorschlag nicht ungültig. -/
theorem wahlvorschlag_mono (a u w u' w' : Nat) (h1 : 5 ≤ a) (h2 : a ≤ 100) (hu : u ≤ u') (hw : w ≤ w')
    (h : wahlvorschlagGueltig a u w = some true) : wahlvorschlagGueltig a u' w' = some true := by
  rw [wahlvorschlag_iff a u w h1 h2] at h
  rw [wahlvorschlag_iff a u' w' h1 h2]
  omega

/-- Beispiel zu `wahlvorschlag_iff` und `wahlvorschlag_wahlwerber_deckel` (20 Arbeitnehmer, 3 Mitglieder, 6 Unterschriften): drei Unterstützer und drei Wahlwerber
genügen, zwei Unterstützer und vier Wahlwerber nicht (nur drei werden angerechnet, also 5), und zehn Wahlwerber ändern gegenüber drei nichts. -/
example :
    wahlvorschlagGueltig 20 3 3 = some true ∧ wahlvorschlagGueltig 20 2 4 = some false ∧
    wahlvorschlagGueltig 20 3 10 = wahlvorschlagGueltig 20 3 3 ∧ wahlvorschlagGueltig 20 0 10 = some false := by
  decide

/-! ## Sechs Monate Beschäftigung (§ 53 Abs 1 Z 2) -/

/-- Das Jahr der Monatsrechnung liegt nicht vor dem Jahr des Beginns (Hilfssatz). -/
theorem jahr_plusMonate (d : Datum) (n : Nat) : d.jahr ≤ (Datum.plusMonate d n).jahr := by
  simp only [Datum.plusMonate]
  omega

/-- **Satz (§ 53 Abs 1 Z 2, in Tageszahlen):** Für gültige Daten ab 1600 ist ein Kandidat seit sechs Monaten beschäftigt (im Sinn des Moduls
`ArbVG.Wahlrecht`) genau dann, wenn die Tageszahl des Tages sechs Monate nach Beginn (Klemmregel) nicht nach der Tageszahl der Ausschreibung liegt. -/
theorem sechsMonate_iff_tage (k : Kandidat) (h1 : k.beschaeftigtSeit.gueltig = true) (h2 : k.ausschreibung.gueltig = true)
    (h3 : 1600 ≤ k.beschaeftigtSeit.jahr) (h4 : 1600 ≤ k.ausschreibung.jahr) :
    sechsMonateBeschaeftigt k = true ↔
      Datum.toTag (k.beschaeftigtSeit.plusMonate 6) ≤ Datum.toTag k.ausschreibung := by
  unfold sechsMonateBeschaeftigt
  exact AustrianLawLean.Grundlagen.Pflichtschablone.Pflicht.le_iff_toTag _ _ (Datum.plusMonate_klemmt _ _ h1).1 h2 (by have := jahr_plusMonate k.beschaeftigtSeit 6; omega) h4

/-- **Satz (kürzer als 181 Tage reicht nie):** Liegt die Ausschreibung weniger als 181 Tage nach Beginn der Beschäftigung, ist die Sechsmonatsfrist
(Lesart des Moduls `ArbVG.Wahlrecht`) nie erfüllt, für jedes gültige Datum ab 1600. Genau 181 Tage liegen etwa zwischen einem Beginn am 31. Jänner und
einer Ausschreibung am 31. Juli eines Gemeinjahres (`Grundlagen.Datum.monate_untergrenze_erreicht`). -/
theorem sechsMonate_unter_181 (k : Kandidat) (h1 : k.beschaeftigtSeit.gueltig = true) (h2 : k.ausschreibung.gueltig = true)
    (h3 : 1600 ≤ k.beschaeftigtSeit.jahr) (h4 : 1600 ≤ k.ausschreibung.jahr)
    (h : Datum.toTag k.ausschreibung < Datum.toTag k.beschaeftigtSeit + 181) : sechsMonateBeschaeftigt k = false := by
  have hl := (Datum.monate_laenge k.beschaeftigtSeit 6 h1 h3).1
  have hu : Datum.monateUntergrenze 6 = 181 := by decide
  have hiff := sechsMonate_iff_tage k h1 h2 h3 h4
  cases hb : sechsMonateBeschaeftigt k
  · rfl
  · have := hiff.1 hb
    omega

/-- **Satz (184 Tage genügen immer):** Liegt die Ausschreibung mindestens 184 Tage nach Beginn der Beschäftigung, ist die Sechsmonatsfrist (Lesart) erfüllt,
für jedes gültige Datum ab 1600. 184 Tage braucht es etwa bei einem Beginn am 1. März (Ausschreibung 1. September, `Grundlagen.Datum.monate_obergrenze_erreicht`). -/
theorem sechsMonate_ab_184 (k : Kandidat) (h1 : k.beschaeftigtSeit.gueltig = true) (h2 : k.ausschreibung.gueltig = true)
    (h3 : 1600 ≤ k.beschaeftigtSeit.jahr) (h4 : 1600 ≤ k.ausschreibung.jahr)
    (h : Datum.toTag k.beschaeftigtSeit + 184 ≤ Datum.toTag k.ausschreibung) : sechsMonateBeschaeftigt k = true := by
  have hl := (Datum.monate_laenge k.beschaeftigtSeit 6 h1 h3).2
  have hu : Datum.monateObergrenze 6 = 184 := by decide
  exact (sechsMonate_iff_tage k h1 h2 h3 h4).2 (by omega)

/-- **Satz (spätere Ausschreibung):** Wer bei einer Ausschreibung seit sechs Monaten beschäftigt ist, ist es bei jeder späteren auch (gleicher Beginn,
gültige Daten ab 1600). -/
theorem sechsMonate_mono_ausschreibung (k : Kandidat) (a' : Datum) (h1 : k.beschaeftigtSeit.gueltig = true)
    (h2 : k.ausschreibung.gueltig = true) (h2' : a'.gueltig = true) (h3 : 1600 ≤ k.beschaeftigtSeit.jahr)
    (h4 : 1600 ≤ k.ausschreibung.jahr) (h4' : 1600 ≤ a'.jahr) (hle : Datum.le k.ausschreibung a' = true)
    (h : sechsMonateBeschaeftigt k = true) : sechsMonateBeschaeftigt { k with ausschreibung := a' } = true := by
  have e := (AustrianLawLean.Grundlagen.Pflichtschablone.Pflicht.le_iff_toTag _ _ h2 h2' h4 h4').1 hle
  have := (sechsMonate_iff_tage k h1 h2 h3 h4).1 h
  exact (sechsMonate_iff_tage { k with ausschreibung := a' } h1 h2' h3 h4').2 (by simp only; omega)

/-- **Satz (früherer Beginn):** Wer früher zu arbeiten begonnen hat, hat die sechs Monate bei derselben Ausschreibung nicht später erreicht: Ist der
Kandidat mit Beginn `b` seit sechs Monaten beschäftigt und liegt `b'` nicht nach `b`, ist er es mit Beginn `b'` auch (gültige Daten ab 1600). -/
theorem sechsMonate_mono_beginn (k : Kandidat) (b' : Datum) (h1 : k.beschaeftigtSeit.gueltig = true) (h1' : b'.gueltig = true)
    (h2 : k.ausschreibung.gueltig = true) (h3' : 1600 ≤ b'.jahr) (h3 : 1600 ≤ k.beschaeftigtSeit.jahr)
    (h4 : 1600 ≤ k.ausschreibung.jahr) (hle : Datum.le b' k.beschaeftigtSeit = true)
    (h : sechsMonateBeschaeftigt k = true) : sechsMonateBeschaeftigt { k with beschaeftigtSeit := b' } = true := by
  have m := Datum.plusMonate_mono b' k.beschaeftigtSeit 6 h1' h1 h3' hle
  have := (sechsMonate_iff_tage k h1 h2 h3 h4).1 h
  exact (sechsMonate_iff_tage { k with beschaeftigtSeit := b' } h1' h2 h3' h4).2 (by simp only; omega)

/-- Beispiel zu `sechsMonate_unter_181` und `sechsMonate_ab_184`: Beginn 31. Jänner 2026, Ausschreibung am 30. Juli 2026 (180 Tage): nicht; am 31. Juli 2026
(181 Tage): ja. Beginn 1. März 2027, Ausschreibung am 1. September 2027 (184 Tage): ja. -/
example :
    sechsMonateBeschaeftigt { beispielKandidat with beschaeftigtSeit := ⟨2026, 1, 31⟩, ausschreibung := ⟨2026, 7, 30⟩ } = false ∧
    sechsMonateBeschaeftigt { beispielKandidat with beschaeftigtSeit := ⟨2026, 1, 31⟩, ausschreibung := ⟨2026, 7, 31⟩ } = true ∧
    sechsMonateBeschaeftigt { beispielKandidat with beschaeftigtSeit := ⟨2027, 3, 1⟩, ausschreibung := ⟨2027, 9, 1⟩ } = true ∧
    Datum.toTag ⟨2027, 9, 1⟩ = Datum.toTag ⟨2027, 3, 1⟩ + 184 := by
  decide

/-- Gegenbeispiel zur Schärfe von `sechsMonate_ab_184`: Beginn 1. März 2027, Ausschreibung am 31. August 2027 (183 Tage): noch nicht erfüllt; einen Tag
später (184 Tage) erfüllt, siehe das Beispiel davor (1. September 2027). -/
example :
    sechsMonateBeschaeftigt { beispielKandidat with beschaeftigtSeit := ⟨2027, 3, 1⟩, ausschreibung := ⟨2027, 8, 31⟩ } = false ∧
    Datum.toTag ⟨2027, 8, 31⟩ = Datum.toTag ⟨2027, 3, 1⟩ + 183 := by
  decide

/-! ## Wählbarkeit (§ 53 Abs 1 und 3) -/

/-- **Satz (§ 53 Abs 1 Z 1, für jeden Kandidaten unter 18):** Wer am Tag der Ausschreibung das 18. Lebensjahr nicht vollendet hat, ist nicht wählbar, gleich was
sonst feststeht oder offen ist. -/
theorem wahlbar_unter_achtzehn (k : Kandidat) (h : k.alterAmTagDerAusschreibung < 18) : wahlbar k = nein := by
  have h' : decide (18 ≤ k.alterAmTagDerAusschreibung) = false := by simp; omega
  simp [wahlbar, h', ofBool, und]

/-- **Satz (§ 53 Abs 3, für jeden Kandidaten):** Wer Angehöriger des Betriebsinhabers oder eines Organmitglieds oder Heimarbeiter ist, ist nicht wählbar, gleich
welches Alter, welche Beschäftigungsdauer und ob der Betrieb neuerrichtet ist (Abs 3 geht Abs 5 vor, weil Abs 5 nur die Sechsmonatsfrist des Abs 1 Z 2 betrifft). -/
theorem wahlbar_ausgeschlossen (k : Kandidat)
    (h : k.angehoerigerDesBetriebsinhabers = true ∨ k.angehoerigerEinesOrganmitglieds = true ∨ k.heimarbeiter = true) : wahlbar k = nein := by
  rcases h with h | h | h <;> simp [wahlbar, h, ofBool, und]

/-- **Satz (§ 53 Abs 1, Arbeitnehmereigenschaft; im Review ergänzt):** Wer weder Arbeitnehmer noch Funktionär nach Abs 4 ist, ist nicht wählbar, gleich was sonst zutrifft. -/
theorem wahlbar_kein_arbeitnehmer (k : Kandidat) (h : k.arbeitnehmer = nein) (hf : k.funktionaerNachAbs4 = nein) : wahlbar k = nein := by
  unfold wahlbar
  rw [h, hf]
  cases (18 ≤ k.alterAmTagDerAusschreibung && !k.angehoerigerDesBetriebsinhabers && !k.angehoerigerEinesOrganmitglieds && !k.heimarbeiter) <;>
    simp [ofBool, und, oder]

/-- **Satz (§ 53 Abs 1, offene Arbeitnehmereigenschaft; im Review ergänzt):** Ist die Arbeitnehmereigenschaft offen und die Person kein Funktionär nach Abs 4, ist die
Wählbarkeit nie `ja` (sie ist `nein`, wenn ein Ausschlussgrund feststeht, sonst `offen`). -/
theorem wahlbar_arbeitnehmer_offen_nie_ja (k : Kandidat) (h : k.arbeitnehmer = offen) (hf : k.funktionaerNachAbs4 = nein) : wahlbar k ≠ ja := by
  unfold wahlbar
  rw [h, hf]
  cases (18 ≤ k.alterAmTagDerAusschreibung && !k.angehoerigerDesBetriebsinhabers && !k.angehoerigerEinesOrganmitglieds && !k.heimarbeiter) <;>
    cases sechsMonateBeschaeftigt k <;> cases k.neuerrichtetOderSaisonbetrieb <;> simp [ofBool, und, oder]

/-- Beispiel zu `wahlbar_unter_achtzehn` und `wahlbar_ausgeschlossen`: Ein 17-Jähriger mit offener Arbeitnehmereigenschaft ist nicht wählbar; eine
Heimarbeiterin im neuerrichteten Betrieb auch nicht. Zu `wahlbar_kein_arbeitnehmer` und `wahlbar_arbeitnehmer_offen_nie_ja`: Wer sonst alles erfüllt, aber kein
Arbeitnehmer ist, ist nicht wählbar; bei offener Arbeitnehmereigenschaft ist die Wählbarkeit offen. -/
example :
    wahlbar { beispielKandidat with alterAmTagDerAusschreibung := 17, arbeitnehmer := offen } = nein ∧
    wahlbar { beispielKandidat with heimarbeiter := true, neuerrichtetOderSaisonbetrieb := ja } = nein ∧
    wahlbar { beispielKandidat with arbeitnehmer := nein } = nein ∧
    wahlbar { beispielKandidat with arbeitnehmer := offen } = offen := by
  decide

/-! ## Beendigung der Tätigkeitsdauer (§ 62) -/

/-- Rechenregel: Ein Oder von Wertungen ist `ja` genau dann, wenn eine Seite `ja` ist (Hilfssatz). -/
theorem oder_eq_ja (a b : Wertung) : oder a b = ja ↔ a = ja ∨ b = ja := by
  cases a <;> cases b <;> simp [oder]

/-- Rechenregel: Ein Oder von Wertungen ist `nein` genau dann, wenn beide Seiten `nein` sind (Hilfssatz). -/
theorem oder_eq_nein (a b : Wertung) : oder a b = nein ↔ a = nein ∧ b = nein := by
  cases a <;> cases b <;> simp [oder]

/-- **Ausgewiesen (Rechenregel der Verknüpfung `oder`, § 62 Z 1 bis 7, für alle Sachverhalte):** Die Tätigkeitsdauer endet vorzeitig (`ja`) genau dann, wenn mindestens ein Beendigungsgrund
feststeht. Ein offener Grund ändert daran nichts, wenn ein anderer feststeht (»feststehend schlägt offen«). -/
theorem endetVorzeitig_ja_iff (g : Beendigungsgruende) :
    endetVorzeitig g = ja ↔
      g.betriebEingestellt = ja ∨ g.funktionsunfaehig = ja ∨ g.enthoben = ja ∨ g.ruecktritt = ja ∨ g.wahlFuerUngueltig = ja ∨
      g.gleichstellungBeendet = ja ∨ g.nachAbweisungDerAnfechtung = ja := by
  simp [endetVorzeitig, oder_eq_ja]

/-- **Ausgewiesen (Rechenregel der Verknüpfung `oder`, § 62, für alle Sachverhalte):** Die Tätigkeitsdauer endet nicht vorzeitig (`nein`) genau dann, wenn alle sieben Gründe verneint sind; sonst
ist das Ergebnis `ja` oder `offen`, nie `nein`. -/
theorem endetVorzeitig_nein_iff (g : Beendigungsgruende) :
    endetVorzeitig g = nein ↔
      g.betriebEingestellt = nein ∧ g.funktionsunfaehig = nein ∧ g.enthoben = nein ∧ g.ruecktritt = nein ∧ g.wahlFuerUngueltig = nein ∧
      g.gleichstellungBeendet = nein ∧ g.nachAbweisungDerAnfechtung = nein := by
  simp [endetVorzeitig, oder_eq_nein]

/-- Beispiel zu `endetVorzeitig_ja_iff` und `endetVorzeitig_nein_iff`: Rücktritt neben einem offenen Grund: `ja`; ein offener Grund allein: weder `ja` noch
`nein`. -/
example :
    endetVorzeitig { keinGrund with ruecktritt := ja, enthoben := offen } = ja ∧
    endetVorzeitig { keinGrund with enthoben := offen } ≠ ja ∧ endetVorzeitig { keinGrund with enthoben := offen } ≠ nein ∧
    endetVorzeitig keinGrund = nein := by
  decide

/-- **Ausgewiesen (§ 62 Z 2, entfaltet die Bedingung der Definition; wann das Indiz `ja` ist, für alle Zahlen):** Das Indiz `funktionsunfaehigkeitsIndiz` ist genau dann `ja`, wenn weniger als die Hälfte der
Sollzahl verbleibt (Wortlaut: `2 * verbleibend < soll`) oder bei zwei Sollmitgliedern weniger als zwei verbleiben (RS0050976, **Lesart** laut `ArbVG.Wahlrecht`). -/
theorem indiz_ja_iff (soll v : Nat) :
    funktionsunfaehigkeitsIndiz soll v = ja ↔ 2 * v < soll ∨ (soll = 2 ∧ v < 2) := by
  unfold funktionsunfaehigkeitsIndiz
  split
  · rename_i hc
    simp only [Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq] at hc
    simp only [true_iff]
    omega
  · rename_i hc
    simp only [Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq] at hc
    constructor
    · intro h
      exact absurd h (by decide)
    · intro h
      omega

/-- **Ausgewiesen (sonst `offen`, entfaltet die Definition):** In allen anderen Fällen ist das Ergebnis `offen`, nie `nein`: Die Zahl der Mitglieder allein verneint die Funktionsunfähigkeit nie. -/
theorem indiz_sonst_offen (soll v : Nat) (h : ¬ (2 * v < soll ∨ (soll = 2 ∧ v < 2))) :
    funktionsunfaehigkeitsIndiz soll v = offen := by
  unfold funktionsunfaehigkeitsIndiz
  split
  · rename_i hc
    simp only [Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq] at hc
    omega
  · rfl

/-- **Satz (ab drei Sollmitgliedern, Wortlaut genau):** Für jede Sollzahl ab 3 ist das Indiz `offen` genau dann, wenn mindestens die Hälfte verbleibt
(`soll ≤ 2 * verbleibend`), sonst `ja`; die Sonderregel für zwei Mitglieder greift nicht. -/
theorem indiz_ab_drei_mitgliedern (soll v : Nat) (h : 3 ≤ soll) :
    (funktionsunfaehigkeitsIndiz soll v = offen ↔ soll ≤ 2 * v) ∧ (funktionsunfaehigkeitsIndiz soll v = ja ↔ 2 * v < soll) := by
  constructor
  · by_cases hv : 2 * v < soll
    · have : funktionsunfaehigkeitsIndiz soll v = ja := (indiz_ja_iff soll v).2 (Or.inl hv)
      simp [this]; omega
    · have := indiz_sonst_offen soll v (by omega)
      simp [this]; omega
  · rw [indiz_ja_iff]; omega

/-- **Satz (ein einziges Ausscheiden):** Scheidet genau ein Mitglied aus (`verbleibend = soll - 1`), ist das Indiz bei einer Sollzahl von 1 und 2 `ja`, ab 3
Mitgliedern nie. Das Indiz liefert also bei Betriebsräten mit einem Mitglied (5 bis 9 Arbeitnehmer; nach dem Wortlaut, null ist unter der Hälfte) und mit zwei
Mitgliedern (10 bis 19 Arbeitnehmer; nach der Lesart des Moduls `ArbVG.Wahlrecht`, RS0050976 auf § 62 Z 2 angewandt) nach dem Ausscheiden eines Mitglieds `ja`,
bei größeren Betriebsräten nicht allein deswegen
(der Satz selbst handelt von der Sollzahl; die Verbindung zur Arbeitnehmerzahl ist `ArbVG.Betriebsrat.mitgliederzahl`). -/
theorem indiz_ein_ausscheiden (soll : Nat) (h : 1 ≤ soll) :
    funktionsunfaehigkeitsIndiz soll (soll - 1) = ja ↔ soll ≤ 2 := by
  rw [indiz_ja_iff]
  omega

/-- Beispiel zu `indiz_ein_ausscheiden`: Bei einem, zwei, drei und vier Sollmitgliedern führt das Ausscheiden eines Mitglieds zu `ja`, `ja`, `offen`, `offen`. -/
example :
    funktionsunfaehigkeitsIndiz 1 0 = ja ∧ funktionsunfaehigkeitsIndiz 2 1 = ja ∧
    funktionsunfaehigkeitsIndiz 3 2 = offen ∧ funktionsunfaehigkeitsIndiz 4 3 = offen := by
  decide

end AustrianLawLean.ArbVG.WahlrechtAllaussagen
