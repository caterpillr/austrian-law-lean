import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.Jahresabschluss
import AustrianLawLean.UGB.Rechnungslegung

/-! # Geschäftsjahr und Größenklassen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UGB § 193 (NOR40069930), UGB § 221 (NOR40275559), UGB-Schwellenwerte-Verordnung § 1 (NOR40266328) und § 3 (NOR40266330).

§ 193 Abs 3 (Auszug): „Die Dauer des Geschäftsjahrs darf zwölf Monate nicht überschreiten.“

§ 221 Abs 6 (Auszug): „Der Durchschnitt der Arbeitnehmeranzahl bestimmt sich nach der Arbeitnehmeranzahl an den jeweiligen Monatsletzten innerhalb des Geschäftsjahrs.“

Das Modul hat zwei Teile. Der erste prüft die Dauer eines Geschäftsjahrs (`zeitraum`), der zweite schreibt die Größenklasse aus zwei Beobachtungsjahren fort (`groessenklasseJeJahr`, `folgejahr`). Das ältere Modell derselben Dauerregel (`ueberschreitetZwoelfMonate` in `UGB.Jahresabschluss`) rechnet mit einer Tageszahl; `zeitraum_wie_altes_modell` zeigt, dass beide außer am 28. Februar nach einem 29. Februar gleich ausgehen.

## Rechtsprechung

Für den 29. Februar fehlt ein direkt einschlägiger Beleg. Eine Analogie zu § 902 Abs. 2 ABGB wird nicht vorausgesetzt.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10001702/p193/abs1: Das Zeitintervall ermittelt weder Aufstellungspflicht noch Abschlussbestandteile.
@nicht-modelliert 10001702/p193/abs2: Das Zeitintervall ermittelt weder Aufstellungspflicht noch Abschlussbestandteile.
@nicht-modelliert 10001702/p193/abs4: Das Zeitintervall ermittelt weder Aufstellungspflicht noch Abschlussbestandteile.
@nicht-modelliert 10001702/p221/abs4/satz2: Neugründung und Umgründung brauchen die Tatbestände (Verschmelzung, Umwandlung, Einbringung, Zusammenschluss, Realteilung, Spaltung, Rechtsformwechsel, Halbierung der Größenmerkmale) als Eingaben; das Modul rechnet nur mit zwei regulären Beobachtungsjahren und gibt ohne zweites Jahr `Fortschreibung.beobachtungUnvollstaendig`.
@nicht-modelliert 10001702/p221/abs4a: Die konsolidierte oder aggregierte Berechnung der Mutter-AG braucht Konzerndaten; das Modul gibt dafür `Fortschreibung.konsolidierteDatenNoetig`.
@nicht-modelliert 10001702/p221/abs5: Rechtsform und Einordnung der Personengesellschaft sind nicht Gegenstand dieses Zeitraum- und Größenvergleichs; Satz 3 (Kennzahlen der Personengesellschaft selbst) ändert die Rechnung nicht.
@nicht-modelliert 10001702/p221/abs7: Ermächtigung zur Verordnung; die Verordnung selbst ist in `groessenklasseJeJahr` über § 1 und § 3 der Schwellenwerte-Verordnung abgebildet.
@nicht-modelliert 20012736/p1/t1/satz1: Einleitungssatz der Verordnung; die sechs Beträge stehen unter Z 1 bis 6.
@nicht-modelliert 20012736/p3/t1/satz1: Inkrafttreten ohne Rechenfolge; es gilt ihr Satz 2 für den Beginn der Geschäftsjahre.

## Befunde

* **Modellgrenze** (`folgejahr`) — UGB § 221 Abs. 1a und 4. Ein Wechsel des Investment- oder Beteiligungsstatus liefert keine Klasse, sondern `Fortschreibung.statuswechsel`. Zwei reguläre Jahre sind vorab zu bestätigen. Die Dauerprüfung ist nicht automatisch vorgeschaltet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Wortlautfrage** (`zeitraum`) — UGB § 193 Abs. 3. Zählt der 28. Februar 2029 bei Beginn am 29. Februar 2028 noch zum ersten Geschäftsjahr? Das ältere Modell `ueberschreitetZwoelfMonate` meldet eine Überschreitung. Hier bleibt genau dieser Grenztag offen (`Dauer.grenzfall`); `zeitraum_wie_altes_modell` zeigt, dass beide Modelle sonst gleich ausgehen.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 55 Mutanten, 53 gültig, 53 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: `vortag_gueltig_hilf`, `rundung_cent_gdw`, `durchschnitt_aufgerundet_gdw`, `wirksam_gleich`, `investment_nie_kleinst_jahr`, `wirksam_nie_kleinst` (Hilfssätze und Zwischenschritte; die Definitionen töten andere Sätze und Beispiele). Definitionen ohne Killer: keine. Nicht mutiert: `beispielGrenze`, `beispielMikro`.


## Nicht modelliert

* Neugründungen, Umgründungen, konsolidierte Daten der Mutter-AG und eine automatische Verbindung von Rumpfjahr und Größenprüfung.
* Die Größenklasse vor dem Jahr 2024 (alte Schwellenwerte): `Fortschreibung.zielVor2024`.
-/
-- Modultabelle: § 193 Abs 3, § 221 UGB, UGB-Schwellenwerte-Verordnung §§ 1, 3 | `zeitraum_wie_altes_modell`, `groessenklasse_kleinst_gdw`, `folgejahr_zwei_gleiche_jahre`, `folgejahr_investment_nie_kleinst`

/- UGB § 193 Abs. 3, RIS 10001702. Nur Dauerprüfung. Anwendbarkeit gemäß
   §§ 189 ff. bzw. § 251 ist vorgelagert. Gregorianischer Kalender,
   keine Aussage über das Inkrafttreten in historischen Zeiträumen. -/
namespace AustrianLawLean.UGB.Jahresabschluss
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.UGB.RechnungslegungFristen

/-- Ergebnis der Dauerprüfung eines Geschäftsjahrs. -/
inductive Dauer where
  /-- Beginn oder Ende ist kein gültiger Kalendertag, oder das Ende liegt vor dem Beginn. -/
  | ungueltig
  /-- Das Ende liegt vor dem ersten Jahrestag des Beginns. -/
  | eingehalten
  /-- Das Ende liegt am oder nach dem ersten Jahrestag des Beginns. -/
  | zuLang
  /-- Beginn am 29. Februar und Ende am 28. Februar des Folgejahres: Der Wortlaut lässt offen, ob dieser Tag noch zum ersten Jahr zählt. -/
  | grenzfall
  deriving DecidableEq, Repr

/-- Inklusives Ende vor dem ersten Jahrestag. Keine Tageszählung ab 2000.
    Beim 29. Februar nur den strittigen 28. Februar des Folgejahrs offenlassen.

    Wortlautfrage — UGB § 193 Abs. 3. Zählt der 28. Februar 2029 bei Beginn am 29. Februar 2028 noch
    zum ersten Geschäftsjahr? Das ältere Modell meldet eine Überschreitung. Hier bleibt genau
    dieser Grenztag offen.
    @key 10001702/p193/abs3 -/
def zeitraum (beginn ende : Datum) : Dauer :=
  if !(beginn.gueltig && ende.gueltig && beginn.le ende) then .ungueltig
  else if beginn.monat = 2 ∧ beginn.tag = 29 ∧ ende.jahr = beginn.jahr + 1 ∧
      ende.monat = 2 ∧ ende.tag = 28 then .grenzfall
  else if ende.lt (beginn.plusJahre 1) then .eingehalten else .zuLang

/-- Ein Vortag eines gültigen Datums ist gültig (Hilfssatz für `zeitraum_wie_altes_modell`). -/
theorem vortag_gueltig_hilf (p : Datum) (hp : p.gueltig = true) : p.vortag.gueltig = true := by
  have hp' := hp
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hp'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hp'
  unfold Datum.vortag
  split
  · simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]; omega
  · split
    · have := tageImMonat_pos p.jahr (p.monat - 1) (by omega) (by omega)
      simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]
      refine ⟨⟨⟨by omega, by omega⟩, by omega⟩, Nat.le_refl _⟩
    · simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq, Datum.tageImMonat]
      omega

/-- Das ältere Modell derselben Regel (`ueberschreitetZwoelfMonate`, Tageszahl des letzten Tages der zwölf Monate gegen
    die Tageszahl des Endes) und `zeitraum` gehen für gültige Tage ab dem Jahr 2000 gleich aus, außer im Grenzfall (Beginn am
    29. Februar, Ende am 28. Februar des Folgejahres): Dort meldet das ältere Modell eine Überschreitung, `zeitraum` lässt den
    Tag offen. Der Satz ist die Äquivalenz der beiden Modelle (zweite Formulierung nach AGENTS.md, Abschnitt 3).
    @key 10001702/p193/abs3 -/
theorem zeitraum_wie_altes_modell (b e : Datum) (hb : b.gueltig = true) (he : e.gueltig = true)
    (hb2 : 2000 ≤ b.jahr) (hbe : b.le e = true)
    (hf : ¬(b.monat = 2 ∧ b.tag = 29 ∧ e.jahr = b.jahr + 1 ∧ e.monat = 2 ∧ e.tag = 28)) :
    ueberschreitetZwoelfMonate b e = true ↔ zeitraum b e = .zuLang := by
  have hp := (plusMonate_klemmt b 12 hb).1
  have hpd : plusMonate b 12 = ⟨b.jahr + 1, b.monat, min b.tag (tageImMonat (b.jahr + 1) b.monat)⟩ := by
    have hb' := hb
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hb'
    simp only [plusMonate]
    have h1 : (b.monat - 1 + 12) / 12 = 1 := by omega
    have h2 : (b.monat - 1 + 12) % 12 + 1 = b.monat := by omega
    rw [h1, h2]
  have hv := vortag_gueltig_hilf _ hp
  have he2 : 2000 ≤ e.jahr := by
    simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hbe
    omega
  have hp2 : 2000 ≤ (plusMonate b 12).vortag.jahr := by
    rw [hpd]
    by_cases c1 : 1 < min b.tag (tageImMonat (b.jahr + 1) b.monat)
    · simp [Datum.vortag, c1]; omega
    · by_cases c2 : 1 < b.monat
      · simp [Datum.vortag, c1, c2]; omega
      · simp [Datum.vortag, c1, c2]; omega
  have hz : zeitraum b e = if e.lt (b.plusJahre 1) = true then .eingehalten else .zuLang := by
    simp [zeitraum, hb, he, hbe, hf]
  rw [hz]
  unfold ueberschreitetZwoelfMonate monateAbBeginn plusJahre
  have h1 : (decide ((plusMonate b 12).vortag.toTag < e.toTag) = true) ↔
      lt (plusMonate b 12).vortag e = true := by
    rw [decide_eq_true_iff]
    exact ⟨fun h => lt_of_toTag_lt _ _ hv he he2 h, fun h => toTag_lt _ _ hv he hp2 h⟩
  have h12 : b.plusMonate (12 * 1) = plusMonate b 12 := rfl
  rw [h12, h1]
  have key : (plusMonate b 12).vortag.schluessel < e.schluessel ↔
      ¬ e.schluessel < (plusMonate b 12).schluessel := by
    have he' := he
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at he'
    obtain ⟨⟨⟨e1, e2⟩, e3⟩, e4⟩ := he'
    have hpt := tag_le_31 _ hp
    have e31 := tag_le_31 e he
    rw [hpd] at hpt hp
    rw [hpd]
    have hb' := hb
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hb'
    obtain ⟨⟨⟨b1, b2⟩, b3⟩, b4⟩ := hb'
    have hD := fun (_ : 1 < b.monat) =>
      tageImMonat_28_31 (b.jahr + 1) (b.monat - 1) (by omega) (by omega)
    have hpos := tageImMonat_pos (b.jahr + 1) b.monat b1 b2
    have hc : e.jahr < b.jahr + 1 ∨ e.jahr = b.jahr + 1 ∨ b.jahr + 1 < e.jahr := by omega
    by_cases c1 : 1 < min b.tag (tageImMonat (b.jahr + 1) b.monat)
    · have hq : Datum.vortag ⟨b.jahr + 1, b.monat, min b.tag (tageImMonat (b.jahr + 1) b.monat)⟩ =
          ⟨b.jahr + 1, b.monat, min b.tag (tageImMonat (b.jahr + 1) b.monat) - 1⟩ := by
        simp [Datum.vortag, c1]
      rw [hq]; simp only [Datum.schluessel]; omega
    · by_cases c2 : 1 < b.monat
      · have hq : Datum.vortag ⟨b.jahr + 1, b.monat, min b.tag (tageImMonat (b.jahr + 1) b.monat)⟩ =
            ⟨b.jahr + 1, b.monat - 1, tageImMonat (b.jahr + 1) (b.monat - 1)⟩ := by
          simp [Datum.vortag, c1, c2]
        rw [hq]; simp only [Datum.schluessel]
        have hD' := hD c2
        rcases hc with hc | hc | hc
        · omega
        · by_cases hm : e.monat = b.monat - 1
          · rw [hc, hm] at e4
            omega
          · omega
        · omega
      · have hq : Datum.vortag ⟨b.jahr + 1, b.monat, min b.tag (tageImMonat (b.jahr + 1) b.monat)⟩ =
            ⟨b.jahr, 12, 31⟩ := by
          simp [Datum.vortag, c1, c2]
        rw [hq]; simp only [Datum.schluessel]
        rcases hc with hc | hc | hc
        · have : e.jahr = b.jahr ∨ e.jahr < b.jahr := by omega
          rcases this with h | h <;> omega
        · omega
        · omega
  rw [lt_iff_schluessel _ _ hv he]
  by_cases hl : e.lt (plusMonate b 12) = true
  · have := (lt_iff_schluessel _ _ he hp).1 hl
    simp only [hl, ite_true]
    constructor
    · intro h; exact absurd (key.1 h) (by omega)
    · intro h; cases h
  · have hl' : ¬ e.schluessel < (plusMonate b 12).schluessel :=
      fun h => hl ((lt_iff_schluessel _ _ he hp).2 h)
    simp only [hl]
    exact ⟨fun _ => rfl, fun _ => key.2 hl'⟩

example : zeitraum ⟨1990,1,1⟩ ⟨1999,12,31⟩ = .zuLang ∧
    zeitraum ⟨1999,7,1⟩ ⟨1999,12,31⟩ = .eingehalten ∧
    zeitraum ⟨2026,7,1⟩ ⟨2027,6,30⟩ = .eingehalten ∧
    zeitraum ⟨2026,7,1⟩ ⟨2027,7,1⟩ = .zuLang ∧
    zeitraum ⟨2026,7,1⟩ ⟨2026,6,30⟩ = .ungueltig ∧
    zeitraum ⟨2028,2,29⟩ ⟨2029,2,27⟩ = .eingehalten ∧
    zeitraum ⟨2028,2,29⟩ ⟨2029,2,28⟩ = .grenzfall ∧
    zeitraum ⟨2028,2,29⟩ ⟨2029,3,1⟩ = .zuLang := by decide
end AustrianLawLean.UGB.Jahresabschluss

namespace AustrianLawLean.Groessenvergleich

open AustrianLawLean.UGB.Rechnungslegung
/- UGB 10001702 § 221 Abs. 1–4 und 6, VO 20012736 §§ 1,3.
   Zwei reguläre Beobachtungsjahre vor Zieljahr ab 2024. Monatsletzte
   vollständig und geordnet vorgegeben. Aufrundung ausschließlich als
   Vergleichsschlüssel für strikte ganzzahlige Grenzen. -/

/-- Die Merkmale eines Beobachtungsjahrs in Cent und je Monatsletztem (§ 221 Abs 1 bis 3 und 6 UGB). -/
structure Beobachtung where
  /-- Bilanzsumme in Cent. -/
  bilanzCent : Nat
  /-- Umsatzerlöse der zwölf Monate vor dem Abschlussstichtag in Cent. -/
  umsatzCent : Nat
  /-- Arbeitnehmeranzahl an den Monatsletzten des Geschäftsjahrs (genau zwölf Werte). -/
  monatsletzte : List Nat
  /-- Investmentunternehmen oder Beteiligungsgesellschaft (§ 221 Abs. 1a). -/
  investment : Bool
  /-- Unternehmen von öffentlichem Interesse (§ 221 Abs. 3 Satz 2). -/
  oeffentlich : Bool

/-- Ergebnis der Fortschreibung der Größenklasse (§ 221 Abs 4 Satz 1 UGB). Jeder Grund, aus dem das Modell keine Klasse nennt, ist ein eigener Ausgang;
    keiner steht für „unmöglich“ oder „nicht geregelt“. -/
inductive Fortschreibung where
  /-- Die wirksame Klasse im Zieljahr. -/
  | klasse (k : Klasse)
  /-- Das Zieljahr ist kein gültiger Kalendertag. -/
  | zielUngueltig
  /-- Das Zieljahr beginnt vor 2024: Dafür gelten die alten Schwellenwerte, die das Modell nicht führt. -/
  | zielVor2024
  /-- Mutter-AG im Sinn des § 189a Z 6: Die Schwellenwerte werden auf konsolidierter oder aggregierter Basis berechnet (Abs 4a). -/
  | konsolidierteDatenNoetig
  /-- In einem Beobachtungsjahr galt das öffentliche Interesse: Der Wechsel ist gesondert zu klären. -/
  | oeffentlichesInteresseWechsel
  /-- Der Investment- oder Beteiligungsstatus hat gewechselt (Abs 1a). -/
  | statuswechsel
  /-- Es liegen nicht zwölf Monatsletzte je Beobachtungsjahr vor (Abs 6). -/
  | beobachtungUnvollstaendig
  deriving DecidableEq

/-- Größenklasse eines Beobachtungsjahrs. Die Cent-Beträge werden zum Vergleich auf ganze Euro aufgerundet, der Durchschnitt der Arbeitnehmeranzahl
    auf eine ganze Zahl (Abs 6); `groessenklasse_kleinst_gdw` zeigt, dass das die Grenzen („überschreiten“) nicht verschiebt.
    `none` heißt genau: Es liegen nicht zwölf Monatsletzte vor.

    @key 10001702/p221/abs1 10001702/p221/abs1a 10001702/p221/abs2 10001702/p221/abs3/satz1 10001702/p221/abs6
    @key 20012736/p1/z1 20012736/p1/z2 20012736/p1/z3 20012736/p1/z4 20012736/p1/z5 20012736/p1/z6 -/
def groessenklasseJeJahr (x : Beobachtung) : Option Klasse :=
  if x.monatsletzte.length ≠ 12 then none else
    some (klasse ⟨(x.bilanzCent+99)/100,(x.umsatzCent+99)/100,
      (x.monatsletzte.sum+11)/12,x.investment,x.oeffentlich⟩)

/-- Beginn des Zielgeschäftsjahrs. Keine Neugründung, Umgründung oder Aufgabe
    eines Teilbetriebs. Wechsel aus öffentlichem Interesse gesondert klären.
    Mutter-AG nach Abs. 4a benötigt konsolidierte Daten.
    Statuswechsel nach Abs. 1a bleiben offen. Bei Investmentstatus in beiden Jahren und im Zieljahr
    ist die fortgeschriebene Klasse nie kleinst (`folgejahr_investment_nie_kleinst`).
    Ein Unternehmen von öffentlichem Interesse im Zieljahr (`pieJetzt`) ist stets groß (Abs 3 Satz 2).
    Die wirksame Klasse ändert sich nur, wenn zwei aufeinanderfolgende Jahre sie überschreiten oder nicht mehr überschreiten
    (Abs 4 Satz 1, `wirksam`). Beobachtungsjahre vor 2024 werden mit den neuen Werten gerechnet, wenn das Zieljahr 2024 oder später beginnt
    (Schwellenwerte-Verordnung § 3 Satz 3).

    Modellgrenze — UGB § 221 Abs. 1a und 4. Ein Wechsel des Investment- oder Beteiligungsstatus liefert keine Klasse,
    sondern `Fortschreibung.statuswechsel`. Zwei reguläre Jahre sind vorab zu bestätigen. Die Dauerprüfung ist
    nicht automatisch vorgeschaltet.

    @key 10001702/p221/abs3/satz2 10001702/p221/abs4/satz1
    @key 20012736/p3/t1/satz2 20012736/p3/t1/satz3 -/
def folgejahr (ziel : AustrianLawLean.Grundlagen.Datum) (pieJetzt mutterAG investmentJetzt : Bool) (alt : Klasse)
    (a b : Beobachtung) : Fortschreibung :=
  if !ziel.gueltig then .zielUngueltig
  else if ziel.jahr < 2024 then .zielVor2024
  else if pieJetzt then .klasse .gross
  else if mutterAG then .konsolidierteDatenNoetig
  else if a.oeffentlich || b.oeffentlich then .oeffentlichesInteresseWechsel
  else if a.investment != b.investment || b.investment != investmentJetzt then .statuswechsel
  else match groessenklasseJeJahr a, groessenklasseJeJahr b with
    | some ka, some kb => .klasse (wirksam alt ka kb)
    | _, _ => .beobachtungUnvollstaendig

/-- Rundung und Durchschnitt verschieben die Grenzen nicht: Ein Betrag in Cent überschreitet eine Euro-Grenze genau dann, wenn der aufgerundete Euro-Betrag sie überschreitet. -/
theorem rundung_cent_gdw (c g : Nat) : g < (c + 99) / 100 ↔ g * 100 < c := by omega

/-- Ebenso der aufgerundete Durchschnitt der zwölf Monatsletzten: Er überschreitet eine Grenze genau dann, wenn die Summe sie mal zwölf überschreitet (Abs 6). -/
theorem durchschnitt_aufgerundet_gdw (s g : Nat) : g < (s + 11) / 12 ↔ g * 12 < s := by omega

/-- Kleinstkapitalgesellschaft (ohne Investment, ohne öffentliches Interesse): Die Klasse `kleinst` gilt genau dann, wenn höchstens eines der drei Merkmale
    überschritten ist („mindestens zwei … nicht überschreiten“). Die Grenzen sind in Cent und Summe der Monatsletzten
    ausgedrückt: 450 000,00 Euro, 900 000,00 Euro und im Durchschnitt zehn Arbeitnehmer; 450 000,01 Euro überschreiten.
    @key 10001702/p221/abs1a/satz1 -/
theorem groessenklasse_kleinst_gdw (x : Beobachtung) (h12 : x.monatsletzte.length = 12)
    (hi : x.investment = false) (ho : x.oeffentlich = false) :
    groessenklasseJeJahr x = some .kleinst ↔
      (if 45000000 < x.bilanzCent then 1 else 0) + (if 90000000 < x.umsatzCent then 1 else 0) +
        (if 120 < x.monatsletzte.sum then 1 else 0) ≤ 1 := by
  have q1 : 450000 < (x.bilanzCent + 99) / 100 ↔ 45000000 < x.bilanzCent := by omega
  have q2 : 900000 < (x.umsatzCent + 99) / 100 ↔ 90000000 < x.umsatzCent := by omega
  have q3 : 10 < (x.monatsletzte.sum + 11) / 12 ↔ 120 < x.monatsletzte.sum := by omega
  simp only [groessenklasseJeJahr, h12, ne_eq, not_true_eq_false, ↓reduceIte, klasse, klasseAus, zaehlKleinst,
    ueberschritten, hi, ho, q1, q2, q3]
  have hne : ∀ c1 c2 : Nat, (if c1 ≤ 1 then Klasse.klein else if c2 ≤ 1 then Klasse.mittel else Klasse.gross) ≠
      Klasse.kleinst := by
    intro c1 c2
    by_cases h1 : c1 ≤ 1 <;> by_cases h2 : c2 ≤ 1 <;> simp [h1, h2]
  by_cases p1 : 45000000 < x.bilanzCent <;> by_cases p2 : 90000000 < x.umsatzCent <;>
    by_cases p3 : 120 < x.monatsletzte.sum <;> simp [p1, p2, p3, hne]

private theorem wirksam_gleich (alt k : Klasse) : wirksam alt k k = k := by
  cases alt <;> cases k <;> decide

/-- Zwei aufeinanderfolgende Beobachtungsjahre mit derselben Klasse `k` bestimmen die wirksame Klasse im Zieljahr, ob höher, niedriger oder
    gleich der bisherigen (§ 221 Abs 4 Satz 1: „… an den Abschlussstichtagen von zwei aufeinanderfolgenden Geschäftsjahren überschritten beziehungsweise nicht mehr überschritten“).
    Gilt für ein Zieljahr ab 2024, ohne öffentliches Interesse, Mutter-AG oder Investmentstatus.
    @key 10001702/p221/abs4/satz1 -/
theorem folgejahr_zwei_gleiche_jahre (ziel : AustrianLawLean.Grundlagen.Datum) (hg : ziel.gueltig = true)
    (h24 : 2024 ≤ ziel.jahr) (alt k : Klasse) (a b : Beobachtung)
    (hai : a.investment = false) (hbi : b.investment = false) (hao : a.oeffentlich = false)
    (hbo : b.oeffentlich = false) (hka : groessenklasseJeJahr a = some k)
    (hkb : groessenklasseJeJahr b = some k) :
    folgejahr ziel false false false alt a b = .klasse k := by
  have h : ¬ ziel.jahr < 2024 := by omega
  simp [folgejahr, hg, h, hai, hbi, hao, hbo, hka, hkb, wirksam_gleich]

/-- Ein einzelnes Beobachtungsjahr in der bisherigen Klasse ändert nichts: Das andere Jahr mag höher oder niedriger liegen, die wirksame Klasse bleibt die bisherige
    (§ 221 Abs 4 Satz 1: erst zwei aufeinanderfolgende Jahre wirken). Gilt für ein Zieljahr ab 2024, ohne öffentliches Interesse, Mutter-AG oder Investmentstatus.
    @key 10001702/p221/abs4/satz1 -/
theorem folgejahr_ein_jahr_bleibt (ziel : AustrianLawLean.Grundlagen.Datum) (hg : ziel.gueltig = true)
    (h24 : 2024 ≤ ziel.jahr) (alt kb : Klasse) (a b : Beobachtung)
    (hai : a.investment = false) (hbi : b.investment = false) (hao : a.oeffentlich = false)
    (hbo : b.oeffentlich = false) (hka : groessenklasseJeJahr a = some alt)
    (hkb : groessenklasseJeJahr b = some kb) :
    folgejahr ziel false false false alt a b = .klasse alt := by
  have h : ¬ ziel.jahr < 2024 := by omega
  simp [folgejahr, hg, h, hai, hbi, hao, hbo, hka, hkb, ausreisser_aendert_nichts]

/-- Ein Beobachtungsjahr mit Investmentstatus ist nie `kleinst` (§ 221 Abs 1a Satz 1: Kleinstkapitalgesellschaften sind keine Investmentunternehmen oder Beteiligungsgesellschaften). -/
private theorem investment_nie_kleinst_jahr (x : Beobachtung) (hi : x.investment = true) :
    groessenklasseJeJahr x ≠ some .kleinst := by
  have hne : ∀ c1 c2 : Nat, (if c1 ≤ 1 then Klasse.klein else if c2 ≤ 1 then Klasse.mittel else Klasse.gross) ≠
      Klasse.kleinst := by
    intro c1 c2
    by_cases h1 : c1 ≤ 1 <;> by_cases h2 : c2 ≤ 1 <;> simp [h1, h2]
  intro h
  unfold groessenklasseJeJahr at h
  split at h
  · simp at h
  · simp only [klasse, klasseAus, hi] at h
    by_cases ho : x.oeffentlich = true <;> simp [ho, hne] at h

private theorem wirksam_nie_kleinst (alt ka kb : Klasse) (ha : ka ≠ .kleinst) (hb : kb ≠ .kleinst) :
    wirksam alt ka kb ≠ .kleinst := by
  cases alt <;> cases ka <;> cases kb <;> simp_all [wirksam, Klasse.rang]

/-- Ein Investmentunternehmen oder eine Beteiligungsgesellschaft ist nie Kleinstkapitalgesellschaft: Liefert die Fortschreibung für den Status „Investment“
    eine Klasse, ist sie nicht `kleinst`, auch wenn die bisherige Klasse `kleinst` war.
    @key 10001702/p221/abs1a/satz1 -/
theorem folgejahr_investment_nie_kleinst (ziel : AustrianLawLean.Grundlagen.Datum) (pie mutter : Bool)
    (alt k : Klasse) (a b : Beobachtung)
    (h : folgejahr ziel pie mutter true alt a b = .klasse k) : k ≠ .kleinst := by
  intro hk
  subst hk
  unfold folgejahr at h
  repeat' split at h
  all_goals first | (exfalso; simp at h; done) | skip
  rename_i hst _ _ ka kb hka hkb
  have hbb : b.investment = true ∧ a.investment = true := by
    revert hst; cases a.investment <;> cases b.investment <;> simp
  obtain ⟨hbi, hai⟩ := hbb
  have h1 := investment_nie_kleinst_jahr a hai
  have h2 := investment_nie_kleinst_jahr b hbi
  have hw : wirksam alt ka kb = .kleinst := Fortschreibung.klasse.inj h
  exact wirksam_nie_kleinst alt ka kb (fun e => h1 (by rw [hka, e])) (fun e => h2 (by rw [hkb, e])) hw

/-- Ein Unternehmen von öffentlichem Interesse im Zieljahr gilt stets als große Kapitalgesellschaft (§ 221 Abs 3 Satz 2), unabhängig von den Beobachtungsjahren und der bisherigen Klasse.
    @key 10001702/p221/abs3/satz2 -/
theorem folgejahr_oeffentliches_interesse_gross (ziel : AustrianLawLean.Grundlagen.Datum)
    (hg : ziel.gueltig = true) (h24 : 2024 ≤ ziel.jahr) (mutter inv : Bool) (alt : Klasse)
    (a b : Beobachtung) : folgejahr ziel true mutter inv alt a b = .klasse .gross := by
  have h : ¬ ziel.jahr < 2024 := by omega
  simp [folgejahr, hg, h]

/-- Beginnt das Zieljahr vor 2024, nennt das Modell keine Klasse: Dafür gelten die alten Schwellenwerte (Schwellenwerte-Verordnung § 3 Satz 2), die es nicht führt.
    @key 20012736/p3/t1/satz2 -/
theorem folgejahr_vor_2024 (ziel : AustrianLawLean.Grundlagen.Datum) (hg : ziel.gueltig = true)
    (h : ziel.jahr < 2024) (pie mutter inv : Bool) (alt : Klasse) (a b : Beobachtung) :
    folgejahr ziel pie mutter inv alt a b = .zielVor2024 := by
  simp [folgejahr, hg, h]

private def beispielGrenze (x : Nat) : Beobachtung := ⟨45000001,90000000,x :: List.replicate 11 10,false,false⟩
example : folgejahr ⟨2023,7,1⟩ false false false .klein (beispielGrenze 10) (beispielGrenze 10) = .zielVor2024 ∧
  folgejahr ⟨2024,1,1⟩ true false false .klein (beispielGrenze 10) (beispielGrenze 10) = .klasse .gross ∧
  folgejahr ⟨2024,1,1⟩ false true false .klein (beispielGrenze 10) (beispielGrenze 10) = .konsolidierteDatenNoetig := by decide
example : folgejahr ⟨2023,12,31⟩ false false false .klein (beispielGrenze 10) (beispielGrenze 10) = .zielVor2024 ∧
  folgejahr ⟨2024,1,1⟩ false false false .klein (beispielGrenze 10) (beispielGrenze 10) = .klasse .kleinst ∧
  folgejahr ⟨2024,2,30⟩ false false false .klein (beispielGrenze 10) (beispielGrenze 10) = .zielUngueltig ∧
  folgejahr ⟨2024,1,1⟩ false false false .klein (beispielGrenze 10) (⟨1,1,[],false,false⟩) = .beobachtungUnvollstaendig ∧
  folgejahr ⟨2024,1,1⟩ false false false .klein ⟨1,1,List.replicate 12 1,false,true⟩ (beispielGrenze 10) = .oeffentlichesInteresseWechsel := by decide
example : groessenklasseJeJahr (beispielGrenze 10) = some .kleinst ∧ groessenklasseJeJahr (beispielGrenze 11) = some .klein ∧
  folgejahr ⟨2024,1,1⟩ false false false .kleinst (beispielGrenze 11) (beispielGrenze 11) = .klasse .klein ∧
  folgejahr ⟨2024,1,1⟩ false false false .kleinst (beispielGrenze 10) (beispielGrenze 11) = .klasse .kleinst := by decide
private def beispielMikro (inv : Bool) : Beobachtung :=
  ⟨10000000,10000000,List.replicate 12 5,inv,false⟩
example : folgejahr ⟨2024,1,1⟩ false false true .kleinst (beispielMikro false) (beispielMikro true) = .statuswechsel ∧
  folgejahr ⟨2024,1,1⟩ false false true .kleinst (beispielMikro false) (beispielMikro false) = .statuswechsel ∧
  folgejahr ⟨2024,1,1⟩ false false true .klein (beispielMikro true) (beispielMikro true) = .klasse .klein ∧
  folgejahr ⟨2024,1,1⟩ false false false .kleinst (beispielMikro false) (beispielMikro false) = .klasse .kleinst := by decide
end AustrianLawLean.Groessenvergleich
