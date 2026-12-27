import AustrianLawLean.ForstG.Wald

/-!
# Forstgesetz 1975: Allaussagen zu Waldbegriff und Neubewaldung (§ 1a, § 4)

Fassung: wie `ForstG.Wald` (RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0; am 13. Dezember 2026 erneut abgefragt: dieselben Dokumentnummern). Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975: § 1a (`NOR40256546`), § 4 (`NOR40054054`), unverändert gegenüber dem Modul
`ForstG.Wald`, auf dessen Definitionen dieses Modul aufbaut (keine Definition dort wird geändert). `ForstG.Wald` prüft nur einzelne Werte (999 und 1 000 m², 59 und 60 Jahre, ein Datum 2020/2030);
hier stehen die Aussagen für **alle** Eingaben.

Zitate (wie in `ForstG.Wald`, dort mit weiteren Absätzen):
* **§ 1a Abs 1 ForstG:** „Wald im Sinne dieses Bundesgesetzes sind mit Holzgewächsen der im Anhang oder in der Verordnung gemäß Abs. 1a angeführten Arten (forstlicher Bewuchs) bestockte Grundflächen, soweit die Bestockung
  mindestens eine Fläche von 1 000 m 2 und eine durchschnittliche Breite von 10 m erreicht.“
* **§ 1a Abs 4 lit a ForstG:** „Nicht als Wald im Sinne des Abs. 1 gelten a) unbeschadet anderer Bestimmungen dieses Bundesgesetzes Grundflächen, die anders als forstlich genutzt werden und deren Bewuchs mit einem Alter von
  wenigstens 60 Jahren eine Überschirmung von drei Zehntel nicht erreicht hat, […]“
* **§ 1a Abs 5 Satz 1 ForstG:** „Nicht als Wald im Sinne des Abs. 1 gelten auch Flächen, die im Kurzumtrieb mit einer Umtriebszeit bis zu 30 Jahren genutzt werden, sowie Forstgärten, […] soweit sie nicht auf Waldboden angelegt wurden und
  ihre Inhaber die beabsichtigte Betriebsform der Behörde binnen 10 Jahren nach Durchführung der Aufforstung oder Errichtung dieser Anlagen gemeldet haben. Erfolgt eine solche Meldung nicht, findet § 4 Anwendung.“
* **§ 4 Abs 1 ForstG:** „Grundflächen, die bisher nicht Wald waren, unterliegen den Bestimmungen dieses Bundesgesetzes im Fall 1. der Aufforstung (Saat oder Pflanzung) nach Ablauf von zehn Jahren ab der Durchführung, 2. der
  Naturverjüngung nach Erreichen einer Überschirmung von fünf Zehnteln ihrer Fläche mit einem Bewuchs von wenigstens 3 m Höhe. […]“
* **§ 4 Abs 2 und 3 ForstG:** „Grundflächen, auf denen eine Ersatzaufforstung (§ 18 Abs. 2) durchgeführt wurde, gelten ab Sicherung der Kultur im Sinne des § 13 Abs. 8 als Wald.“ „Grundflächen, zu deren Aufforstung Förderungsmittel
  gemäß den Bestimmungen des X. Abschnittes gewährt wurden, gelten mit dem Zeitpunkt der Auszahlung der Förderungsmittel als Waldboden; im Falle von Aufforstungen in Hochlagen, […] gilt dies jedoch erst ab Sicherung der Kultur im Sinne des § 13 Abs. 8.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Die Aussagen folgen aus den Zahlen des Wortlauts und aus den Definitionen von `ForstG.Wald`. Die Rechtsprechung zu § 1a (VwGH Ro 2014/10/0047, Rechtssatz J01, Einbeziehung der angrenzenden Bestockung) steht im Kopf von `ForstG.Wald`
und ist dort im Parameter `angrenzendeWaldflaecheM2` umgesetzt; hier wird nur bewiesen, dass er sich wie eine Fläche verhält (`mindestmass_gdw`). Zur Berechnung der Zehnjahresfrist nach § 4 Abs 1 Z 1 wurde am 13. 12. 2026 `ris.py judikatur "ForstG 1975 §4" --gericht Vwgh` abgefragt (56 Treffer, die ersten zehn Rechtssätze nach Normenkette angesehen: Feststellung der Waldeigenschaft nach § 4 Abs 1 Z 2 und § 5, keiner zur Fristrechnung der Aufforstung); gelesen wurden sie nicht im Volltext, "nicht gefunden" heißt hier nicht "gibt es nicht".

## Modellannahmen

* **Zehnjahresfrist (Lesart, wie in `ForstG.Wald`):** Das Ende der Zehnjahresfrist ist der Tag der Durchführung plus zehn Jahre nach der Klemmregel (`Datum.plusJahre`); „nach Ablauf“ heißt, dass die Grundfläche dem Gesetz ab dem Tag danach unterliegt.
  Das Gesetz ordnet diese Rechnung nicht ausdrücklich an; die Sätze `aufforstung_gdw` und `aufforstung_erster_tag` gelten für sie. Daten ab dem Jahr 2000 (Grenze der Tageszählung `Datum.toTag`).
* **Ausnahmen:** Wie in `ForstG.Wald`: Nur lit a und Abs 5 haben eine Rechenregel. Die Aussagen über `waldeigenschaft` gelten für jede Eingabe `ausnahme`, auch wenn die Ausnahme sachlich nicht vorliegt (Eingabe, nicht geprüft).
* **Keine Wertung:** Alle Größen (Fläche, Breite, Alter, Überschirmung, Höhe) sind Eingaben; wie sie gemessen werden, regelt das Modul nicht.

## Befunde

*Ausgewiesen:* `mindestmass_gdw`, `ausnahmeLitA_gdw`, `ausnahmeKurzumtrieb_gdw`, `waldeigenschaft_keinWald_gdw`, `naturverjuengung_gdw`, `ersatzaufforstung_gdw` und `gefoerdert_*_gdw` entfalten die Definitionen in `ForstG.Wald` (Definitionssätze); nicht trivial sind `aufforstung_gdw`, `aufforstung_erster_tag`, `aufforstung_monoton` (Tageszählung) und die `*_mono`-Sätze.

* **Mindestmaß genau bei 1 000 m² (samt angrenzender Fläche) und 10 m (`mindestmass_gdw`, `mindestmass_fehlende_flaeche`, `angrenzend_mono` in `ForstG.Wald`):** Das Mindestmaß ist erreicht genau dann, wenn eigene und angrenzende Fläche zusammen mindestens 1 000 m² haben und die
  Breite mindestens 10 m beträgt; fehlt der eigenen Fläche auch nur ein Quadratmeter an `1 000 - angrenzend`, fehlt das Mindestmaß. Es wird mit mehr Fläche, mehr angrenzender Fläche und mehr Breite nie schwerer erreicht.
* **Ausnahmen genau an ihren Zahlen (`ausnahmeLitA_gdw`, `ausnahmeKurzumtrieb_gdw`; "gemeldet" ist nur ein `Bool`, die Frist von zehn Jahren ist nicht gerechnet, und kein Satz verbindet diese Funktionen mit `waldeigenschaft`, wo die Ausnahme Eingabe ist):** Lit a trifft genau bei anderer Nutzung, einem Bewuchsalter ab 60 Jahren und einer Überschirmung unter 30 % zu; älterer Bewuchs und geringere Überschirmung
  halten sie aufrecht (`ausnahmeLitA_mono`). Der Kurzumtrieb trifft genau bei Umtriebszeit bis 30 Jahre, nicht auf Waldboden und fristgerechter Meldung zu; eine kürzere Umtriebszeit hält ihn aufrecht (`ausnahmeKurzumtrieb_mono`).
* **Wald heißt: keine Ausnahme, Bewuchs, Mindestmaß (`waldeigenschaft_wald_gdw`, `waldeigenschaft_keinWald_gdw`):** Das Modell liefert genau dann „Wald“, wenn keine Ausnahme eingegeben ist, forstlicher Bewuchs vorliegt und das Mindestmaß erreicht ist (nicht modelliert: die Flächen, die nach Abs 2 und 3 auch Wald sind, ohne bestockt zu sein);
  das Ergebnis `.keinWald` mit einer Ausnahme genau dann, wenn diese Ausnahme eingegeben ist.
* **Aufforstung: Frist und erster Tag (`aufforstung_gdw`, `aufforstung_erster_tag`, `aufforstung_monoton`):** Für jedes gültige Datum ab 2000 unterliegt die Aufforstung dem Gesetz (im Modell von `neubewaldungUnterliegt`, ohne die Vorverlagerung des IV. Abschnitts nach § 4 Abs 1 Satz 2, siehe „Nicht modelliert“) genau an den Tagen nach dem Ende der Zehnjahresfrist; der Tag des
  Fristendes selbst noch nicht, der Folgetag ja, und was einmal gilt, gilt an jedem späteren Tag. Das Fristende liegt im selben Monat zehn Jahre später, höchstens am selben Tag, und fällt bei einer Durchführung am 29. Februar auf den
  28. Februar, wenn das Zieljahr kein Schaltjahr ist (`aufforstung_fristende`, `aufforstung_fristende_gueltig`).
* **Naturverjüngung genau bei 50 % und der Mindesthöhe (`naturverjuengung_gdw`, `naturverjuengung_mono`):** Beide Bedingungen sind „mindestens“; eine abweichend festgelegte, niedrigere Mindesthöhe (Abs 1a; der Wortlaut des Abs 1a ist hier nicht zitiert, der Satz setzt nur `m2 ≤ m1` voraus) lässt das Gesetz nie später gelten.
* **Ersatz- und geförderte Aufforstung (`ersatzaufforstung_gdw`, `gefoerdert_ohne_hochlage_gdw`, `gefoerdert_hochlage_gdw`, `hochlage_nie_frueher`):** Die Ersatzaufforstung gilt genau mit gesicherter Kultur. Die geförderte Aufforstung
  gilt außerhalb der Hochlage genau mit der Auszahlung, in der Hochlage genau mit Auszahlung und gesicherter Kultur; die Hochlage macht die Geltung nie früher.

## Nicht modelliert

Wie in `ForstG.Wald`. Zusätzlich: § 4 Abs 1 Satz 2 ForstG (die Bestimmungen des IV. Abschnitts, Waldschutz, sind „jedoch bereits ab dem Vorhandensein des Bewuchses anzuwenden“): Die Sätze über das Ende der Zehnjahresfrist und die Naturverjüngung (`aufforstung_gdw`, `aufforstung_erster_tag`, `naturverjuengung_gdw`) betreffen nur den Eintritt der Anwendung des Gesetzes im Übrigen, nicht diese frühere Anwendung des IV. Abschnitts; ferner, ob die Zehnjahresfrist des Abs 1 Z 1 nach der Klemmregel gerechnet wird (Lesart, siehe Modellannahmen); Daten vor 2000 (Tageszählung) in den Sätzen zur Zehnjahresfrist. Stichtage vor dem Geltungsbeginn (1976, für die Naturverjüngung mit 3 m 1. Juni 2002) ergeben `none` (`geltungsbeginn_neubewaldung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1a, § 4 ForstG (Allaussagen) | `mindestmass_gdw`, `waldeigenschaft_wald_gdw`, `aufforstung_gdw`, `aufforstung_erster_tag`, `hochlage_nie_frueher`

namespace AustrianLawLean.ForstG.WaldAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.ForstG.Wald

/-! ## Mindestmaß (§ 1a Abs 1) -/

/-- § 1a Abs 1 ForstG: Das Mindestmaß ist erreicht genau dann, wenn eigene und angrenzende Fläche zusammen mindestens 1 000 m² haben und die durchschnittliche Breite mindestens 10 m beträgt. -/
theorem mindestmass_gdw (e a b : Nat) :
    mindestmassErreicht e a b = true ↔ 1000 ≤ e + a ∧ 10 ≤ b := by
  simp [mindestmassErreicht]

/-- Bei angrenzender Fläche `a` unter 1 000 m² und Breite ab 10 m genügt die eigene Fläche `1 000 - a`, ein Quadratmeter weniger genügt nicht (beide Seiten der Grenze; die vollständige Aussage ist `mindestmass_gdw`). -/
theorem mindestmass_fehlende_flaeche (a b : Nat) (ha : a < 1000) (hb : 10 ≤ b) :
    mindestmassErreicht (1000 - a) a b = true ∧ mindestmassErreicht (999 - a) a b = false := by
  constructor
  · simp only [mindestmass_gdw]; omega
  · cases h : mindestmassErreicht (999 - a) a b with
    | false => rfl
    | true => simp only [mindestmass_gdw] at h; omega

/-- Mehr eigene Fläche macht das Mindestmaß nie schwerer erreichbar. -/
theorem mindestmass_mono_eigene (e1 e2 a b : Nat) (h : e1 ≤ e2) (m : mindestmassErreicht e1 a b = true) :
    mindestmassErreicht e2 a b = true := by
  simp only [mindestmass_gdw] at *; omega

/-- Mehr Breite macht das Mindestmaß nie schwerer erreichbar. -/
theorem mindestmass_mono_breite (e a b1 b2 : Nat) (h : b1 ≤ b2) (m : mindestmassErreicht e a b1 = true) :
    mindestmassErreicht e a b2 = true := by
  simp only [mindestmass_gdw] at *; omega

/-- Beispiele: 600 m² eigene und 400 m² angrenzende Fläche bei 10 m Breite genügen; 599 m² nicht; mit 9 m Breite genügt auch eine große Fläche nicht. -/
example :
    mindestmassErreicht 600 400 10 = true ∧ mindestmassErreicht 599 400 10 = false ∧
    mindestmassErreicht 5000 0 9 = false := by decide

/-! ## Die Ausnahmen mit Rechenregel (§ 1a Abs 4 lit a, Abs 5) -/

/-- § 1a Abs 4 lit a ForstG: Die Ausnahme trifft genau bei anderer als forstlicher Nutzung, einem Bewuchsalter von mindestens 60 Jahren und einer Überschirmung unter 30 % zu. -/
theorem ausnahmeLitA_gdw (n : Bool) (alter ue : Nat) :
    ausnahmeLitA n alter ue = true ↔ n = true ∧ 60 ≤ alter ∧ ue < 30 := by
  simp [ausnahmeLitA, and_assoc]

/-- Älterer Bewuchs und geringere Überschirmung halten die Ausnahme des Abs 4 lit a aufrecht. -/
theorem ausnahmeLitA_mono (n : Bool) (a1 a2 u1 u2 : Nat) (ha : a1 ≤ a2) (hu : u2 ≤ u1)
    (h : ausnahmeLitA n a1 u1 = true) : ausnahmeLitA n a2 u2 = true := by
  rw [ausnahmeLitA_gdw] at *
  obtain ⟨hn, h1, h2⟩ := h
  exact ⟨hn, by omega, by omega⟩

/-- § 1a Abs 5 ForstG: Die Ausnahme für den Kurzumtrieb trifft genau bei einer Umtriebszeit bis 30 Jahre, Anlage nicht auf Waldboden und Meldung zu. -/
theorem ausnahmeKurzumtrieb_gdw (u : Nat) (w g : Bool) :
    ausnahmeKurzumtrieb u w g = true ↔ u ≤ 30 ∧ w = true ∧ g = true := by
  simp [ausnahmeKurzumtrieb, and_assoc]

/-- Eine kürzere Umtriebszeit hält die Ausnahme des Abs 5 aufrecht. -/
theorem ausnahmeKurzumtrieb_mono (u1 u2 : Nat) (w g : Bool) (h : u2 ≤ u1)
    (a : ausnahmeKurzumtrieb u1 w g = true) : ausnahmeKurzumtrieb u2 w g = true := by
  rw [ausnahmeKurzumtrieb_gdw] at *
  obtain ⟨h1, hw, hg⟩ := a
  exact ⟨by omega, hw, hg⟩

/-- Beispiel: 80 Jahre alter Bewuchs mit 20 % Überschirmung, anders als forstlich genutzt: Ausnahme; mit 30 % Überschirmung nicht. Ein Kurzumtrieb mit 25 Jahren, gemeldet, nicht auf Waldboden: Ausnahme. -/
example :
    ausnahmeLitA true 80 20 = true ∧ ausnahmeLitA true 80 30 = false ∧
    ausnahmeKurzumtrieb 25 true true = true := by decide

/-- Beispiele zur Monotonie: 60 Jahre alter Bewuchs mit 29 % Überschirmung genügt, 80 Jahre mit 10 % erst recht; Umtriebszeit 30 genügt, 20 erst recht; 600 m² eigene Fläche genügen mit 400 angrenzenden, 900 erst recht; Breite 10, 12. -/
example :
    ausnahmeLitA true 60 29 = true ∧ ausnahmeLitA true 80 10 = true ∧
    ausnahmeKurzumtrieb 30 true true = true ∧ ausnahmeKurzumtrieb 20 true true = true ∧
    mindestmassErreicht 600 400 10 = true ∧ mindestmassErreicht 900 400 12 = true := by decide

/-! ## Waldeigenschaft (§ 1a Abs 1, 4, 5) -/

/-- Das Modell liefert genau dann „Wald“, wenn keine Ausnahme eingegeben ist, forstlicher Bewuchs vorliegt und das Mindestmaß erreicht ist. (Die Richtung „Wald ⇒ keine Ausnahme“ ist die Rangfolge des Modells:
    eine eingegebene Ausnahme geht vor; Lesart wie in `ForstG.Wald`.) -/
theorem waldeigenschaft_wald_gdw (b : Bool) (e a w : Nat) (x : Option Ausnahme) :
    waldeigenschaft b e a w x = .wald ↔
      x = none ∧ b = true ∧ 1000 ≤ e + a ∧ 10 ≤ w := by
  cases x with
  | some g => simp [waldeigenschaft]
  | none =>
    by_cases h : b = true ∧ mindestmassErreicht e a w = true
    · simp [waldeigenschaft, h.1, h.2]
      have := (mindestmass_gdw e a w).1 h.2
      exact this
    · have h' : ¬ (b = true ∧ 1000 ≤ e + a ∧ 10 ≤ w) := by
        intro hh; exact h ⟨hh.1, (mindestmass_gdw e a w).2 hh.2⟩
      simp only [waldeigenschaft, Bool.and_eq_true] at *
      simp [h, h'] at *

/-- Das Ergebnis `.keinWald g` (keine Waldeigenschaft wegen der Ausnahme `g`) liefert das Modell genau dann, wenn die Ausnahme `g` eingegeben ist, gleich welche Fläche und welches Mindestmaß. -/
theorem waldeigenschaft_keinWald_gdw (b : Bool) (e a w : Nat) (x : Option Ausnahme) (g : Ausnahme) :
    waldeigenschaft b e a w x = .keinWald g ↔ x = some g := by
  cases x with
  | some h => simp [waldeigenschaft]
  | none =>
    simp only [waldeigenschaft]
    split <;> simp

/-- Beispiel: Eine 2 000 m² große, 20 m breite Bestockung ist Wald; mit der Eingabe `baumreihe` wird sie `.keinWald .baumreihe` (Ausnahme Baumreihe), ohne Bewuchs `.keinWaldMindestmassOderBewuchs`. -/
example :
    waldeigenschaft true 2000 0 20 none = .wald ∧
    waldeigenschaft true 2000 0 20 (some .baumreihe) = .keinWald .baumreihe ∧
    waldeigenschaft false 2000 0 20 none = .keinWaldMindestmassOderBewuchs := by decide

/-! ## Aufforstung (§ 4 Abs 1 Z 1) -/

/-- Die Zehnjahresfrist hat ein gültiges Ende im selben Monat zehn Jahre später; der Tag wird nach der Klemmregel auf `min` des Tages und der Tage des Zielmonats gekürzt (das betrifft nur den 29. Februar vor einem Nicht-Schaltjahr; belegt durch die Beispiele, nicht durch einen eigenen Satz). -/
theorem aufforstung_fristende (d : Datum) (hd : d.gueltig = true) :
    Datum.plusJahre d 10 = ⟨d.jahr + 10, d.monat, min d.tag (Datum.tageImMonat (d.jahr + 10) d.monat)⟩ := by
  have hd' := hd
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd'
  simp only [Datum.plusJahre, Datum.plusMonate, Datum.mk.injEq]
  refine ⟨by omega, by omega, ?_⟩
  rw [show d.jahr + (d.monat - 1 + 12 * 10) / 12 = d.jahr + 10 by omega,
    show (d.monat - 1 + 12 * 10) % 12 + 1 = d.monat by omega]

/-- Das Ende der Zehnjahresfrist ist ein gültiges Datum, dessen Tag nicht größer ist als der Tag der Durchführung. -/
theorem aufforstung_fristende_gueltig (d : Datum) (hd : d.gueltig = true) :
    (Datum.plusJahre d 10).gueltig = true ∧ (Datum.plusJahre d 10).tag ≤ d.tag :=
  Datum.plusMonate_klemmt d (12 * 10) hd

/-- Beispiele: Durchführung am 29. Februar 2020: Fristende am 28. Februar 2030 (2030 ist kein Schaltjahr); am 15. April 2020: 15. April 2030; am 29. Februar 2096: 28. Februar 2106 (2106 ist kein Schaltjahr). -/
example :
    Datum.plusJahre ⟨2020, 2, 29⟩ 10 = ⟨2030, 2, 28⟩ ∧ Datum.plusJahre ⟨2020, 4, 15⟩ 10 = ⟨2030, 4, 15⟩ ∧
    Datum.plusJahre ⟨2096, 2, 29⟩ 10 = ⟨2106, 2, 28⟩ := by decide

/-- § 4 Abs 1 Z 1 ForstG (Lesart der Frist, siehe Modellannahmen): Für gültige Daten ab 2000 unterliegt die Aufforstung dem Gesetz genau dann, wenn der Tag `heute` nach dem Ende der Zehnjahresfrist liegt
    (Tageszählung: `toTag (plusJahre d 10) < toTag heute`). Die Höhe `mh` der Naturverjüngung spielt hier keine Rolle. Die Vorverlagerung des IV. Abschnitts (§ 4 Abs 1 Satz 2) ist nicht modelliert. -/
theorem aufforstung_gdw (d heute : Datum) (mh : Nat) (hd : d.gueltig = true) (hh : heute.gueltig = true)
    (h2000 : 2000 ≤ d.jahr) (hh2000 : 2000 ≤ heute.jahr) :
    neubewaldungUnterliegt (.aufforstung d) mh heute = some true ↔
      Datum.toTag (Datum.plusJahre d 10) < Datum.toTag heute := by
  have h76 : Datum.lt heute ⟨1976, 1, 1⟩ = false := by
    simp [Datum.lt]; omega
  have hp : (Datum.plusJahre d 10).gueltig = true := (Datum.plusMonate_klemmt d (12 * 10) hd).1
  have hj : 2000 ≤ (Datum.plusJahre d 10).jahr := by
    simp only [Datum.plusJahre, Datum.plusMonate]; omega
  have e : neubewaldungUnterliegt (.aufforstung d) mh heute = some (Datum.lt (Datum.plusJahre d 10) heute) := by
    simp [neubewaldungUnterliegt, h76]
  rw [e, Option.some.injEq]
  constructor
  · intro h
    exact Datum.toTag_lt _ _ hp hh (Datum.ab1600 hj) h
  · intro h
    exact Datum.lt_of_toTag_lt _ _ hp hh (Datum.ab1600 hh2000) h

/-- Was einmal dem Gesetz unterliegt (Aufforstung), unterliegt ihm an jedem späteren Tag: Aus `toTag h1 ≤ toTag h2` folgt die Geltung an `h2`. -/
theorem aufforstung_monoton (d h1 h2 : Datum) (mh : Nat) (hd : d.gueltig = true) (h1g : h1.gueltig = true)
    (h2g : h2.gueltig = true) (h2000 : 2000 ≤ d.jahr) (h1y : 2000 ≤ h1.jahr) (h2y : 2000 ≤ h2.jahr)
    (hle : Datum.toTag h1 ≤ Datum.toTag h2)
    (h : neubewaldungUnterliegt (.aufforstung d) mh h1 = some true) :
    neubewaldungUnterliegt (.aufforstung d) mh h2 = some true := by
  rw [aufforstung_gdw d h1 mh hd h1g h2000 h1y] at h
  rw [aufforstung_gdw d h2 mh hd h2g h2000 h2y]
  omega

/-- Das Ende der Zehnjahresfrist selbst unterliegt dem Gesetz noch nicht, der Tag danach (`plusTage … 1`) schon (für jedes gültige Datum ab 2000). -/
theorem aufforstung_erster_tag (d : Datum) (mh : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    neubewaldungUnterliegt (.aufforstung d) mh (Datum.plusJahre d 10) = some false ∧
    neubewaldungUnterliegt (.aufforstung d) mh (Datum.plusTage (Datum.plusJahre d 10) 1) = some true := by
  have hp : (Datum.plusJahre d 10).gueltig = true := (Datum.plusMonate_klemmt d (12 * 10) hd).1
  have hj : 2000 ≤ (Datum.plusJahre d 10).jahr := by
    simp only [Datum.plusJahre, Datum.plusMonate]; omega
  constructor
  · have h76 : Datum.lt (Datum.plusJahre d 10) ⟨1976, 1, 1⟩ = false := by
      simp [Datum.lt]; omega
    have e : neubewaldungUnterliegt (.aufforstung d) mh (Datum.plusJahre d 10) = some (Datum.lt (Datum.plusJahre d 10) (Datum.plusJahre d 10)) := by
      simp [neubewaldungUnterliegt, h76]
    have irr : Datum.lt (Datum.plusJahre d 10) (Datum.plusJahre d 10) = false := by simp [Datum.lt]
    rw [e, irr]
  · have hy : 2000 ≤ (Datum.plusTage (Datum.plusJahre d 10) 1).jahr := by
      exact Nat.le_trans hj (Datum.jahr_le_plusTage _ 1 hp)
    rw [aufforstung_gdw d _ mh hd (Datum.plusTage_gueltig _ _) h2000 hy, Datum.toTag_plusTage]
    omega

/-- Beispiele: Bei einer Aufforstung am 29. Februar 2020 unterliegt die Fläche dem Gesetz am 28. Februar 2030 noch nicht, am 1. März 2030 schon; bei einer Aufforstung am 15. April 2020 am 16. April 2030 ja, am 15. April 2030 nein;
    eine Aufforstung am 15. April 2024 unterliegt dem Gesetz am 16. April 2030 noch nicht. -/
example :
    neubewaldungUnterliegt (.aufforstung ⟨2020, 2, 29⟩) 300 ⟨2030, 2, 28⟩ = some false ∧
    neubewaldungUnterliegt (.aufforstung ⟨2020, 2, 29⟩) 300 ⟨2030, 3, 1⟩ = some true ∧
    neubewaldungUnterliegt (.aufforstung ⟨2020, 4, 15⟩) 300 ⟨2030, 4, 16⟩ = some true ∧
    neubewaldungUnterliegt (.aufforstung ⟨2020, 4, 15⟩) 300 ⟨2030, 4, 15⟩ = some false ∧
    neubewaldungUnterliegt (.aufforstung ⟨2024, 4, 15⟩) 300 ⟨2030, 4, 16⟩ = some false := by decide

/-- Beispiel zur Monotonie und zu `aufforstung_fristende_gueltig`: Aufforstung am 15. April 2020: gilt am 16. April 2030 und am 1. Jänner 2031; der Tag des Fristendes (29. Februar 2020 → 28. Februar 2030) ist kleiner als 29. -/
example :
    neubewaldungUnterliegt (.aufforstung ⟨2020, 4, 15⟩) 300 ⟨2030, 4, 16⟩ = some true ∧
    neubewaldungUnterliegt (.aufforstung ⟨2020, 4, 15⟩) 300 ⟨2031, 1, 1⟩ = some true ∧
    (Datum.plusJahre ⟨2020, 2, 29⟩ 10).tag = 28 := by decide

/-! ## Naturverjüngung, Ersatz- und geförderte Aufforstung (§ 4 Abs 1 Z 2, Abs 2, Abs 3) -/

/-- § 4 Abs 1 Z 2 ForstG: Die Naturverjüngung unterliegt dem Gesetz genau bei mindestens 50 % Überschirmung und mindestens der Mindesthöhe `mh` (Zentimeter). -/
theorem naturverjuengung_gdw (u h mh : Nat) (heute : Datum) (hg : Datum.lt heute ⟨2002, 6, 1⟩ = false) :
    neubewaldungUnterliegt (.naturverjuengung u h) mh heute = some true ↔ 50 ≤ u ∧ mh ≤ h := by
  simp [neubewaldungUnterliegt, hg]

/-- Mehr Überschirmung, mehr Höhe und eine niedrigere Mindesthöhe (als Eingabe, siehe Abs 1a in `ForstG.Wald`) lassen die Naturverjüngung nie später dem Gesetz unterliegen. -/
theorem naturverjuengung_mono (u1 u2 h1 h2 m1 m2 : Nat) (heute : Datum) (hg : Datum.lt heute ⟨2002, 6, 1⟩ = false) (hu : u1 ≤ u2) (hh : h1 ≤ h2) (hm : m2 ≤ m1)
    (a : neubewaldungUnterliegt (.naturverjuengung u1 h1) m1 heute = some true) :
    neubewaldungUnterliegt (.naturverjuengung u2 h2) m2 heute = some true := by
  rw [naturverjuengung_gdw _ _ _ _ hg] at *; omega

/-- § 4 Abs 2 ForstG: Die Ersatzaufforstung gilt genau mit gesicherter Kultur (drei Wachstumsperioden, ausreichende Pflanzenzahl, keine erkennbare Gefährdung, § 13 Abs 8). -/
theorem ersatzaufforstung_gdw (w : Nat) (p g : Bool) (mh : Nat) (heute : Datum) (hg : Datum.lt heute ⟨1976, 1, 1⟩ = false) :
    neubewaldungUnterliegt (.ersatzaufforstung w p g) mh heute = some true ↔ 3 ≤ w ∧ p = true ∧ g = true := by
  simp [neubewaldungUnterliegt, hg, Wiederbewaldung.verjuengungGesichert, and_assoc]

/-- § 4 Abs 3 ForstG, außerhalb der Hochlage: Die geförderte Aufforstung gilt genau mit der Auszahlung. -/
theorem gefoerdert_ohne_hochlage_gdw (z : Bool) (w : Nat) (p g : Bool) (mh : Nat) (heute : Datum) (hg : Datum.lt heute ⟨1976, 1, 1⟩ = false) :
    neubewaldungUnterliegt (.gefoerderteAufforstung z false w p g) mh heute = some true ↔ z = true := by
  simp [neubewaldungUnterliegt, hg]

/-- § 4 Abs 3 ForstG, in der Hochlage: Die geförderte Aufforstung gilt genau mit der Auszahlung und gesicherter Kultur. -/
theorem gefoerdert_hochlage_gdw (z : Bool) (w : Nat) (p g : Bool) (mh : Nat) (heute : Datum) (hg : Datum.lt heute ⟨1976, 1, 1⟩ = false) :
    neubewaldungUnterliegt (.gefoerderteAufforstung z true w p g) mh heute = some true ↔
      z = true ∧ 3 ≤ w ∧ p = true ∧ g = true := by
  simp [neubewaldungUnterliegt, hg, Wiederbewaldung.verjuengungGesichert, and_assoc]

/-- Die Hochlage macht die Geltung nie früher: Gilt die geförderte Aufforstung in der Hochlage, gilt sie bei sonst gleichen Eingaben auch außerhalb. -/
theorem hochlage_nie_frueher (z : Bool) (w : Nat) (p g : Bool) (mh : Nat) (heute : Datum) (hg : Datum.lt heute ⟨1976, 1, 1⟩ = false)
    (h : neubewaldungUnterliegt (.gefoerderteAufforstung z true w p g) mh heute = some true) :
    neubewaldungUnterliegt (.gefoerderteAufforstung z false w p g) mh heute = some true := by
  rw [gefoerdert_hochlage_gdw _ _ _ _ _ _ hg] at h
  rw [gefoerdert_ohne_hochlage_gdw _ _ _ _ _ _ hg]
  exact h.1

/-- Grenztests zum Geltungsbeginn: Aufforstung und Ersatzaufforstung ab dem 1. Jänner 1976, die Naturverjüngung mit 3 m Höhe ab dem 1. Juni 2002; davor gibt es keine Antwort. -/
theorem geltungsbeginn_neubewaldung :
    neubewaldungUnterliegt (.ersatzaufforstung 3 true true) 300 ⟨1975, 12, 31⟩ = none ∧
    neubewaldungUnterliegt (.ersatzaufforstung 3 true true) 300 ⟨1976, 1, 1⟩ = some true ∧
    neubewaldungUnterliegt (.aufforstung ⟨1960, 1, 1⟩) 300 ⟨1975, 12, 31⟩ = none ∧
    neubewaldungUnterliegt (.aufforstung ⟨1960, 1, 1⟩) 300 ⟨1976, 1, 1⟩ = some true ∧
    neubewaldungUnterliegt (.naturverjuengung 50 300) 300 ⟨2002, 5, 31⟩ = none ∧
    neubewaldungUnterliegt (.naturverjuengung 50 300) 300 ⟨2002, 6, 1⟩ = some true := by decide

/-- Beispiele: Naturverjüngung mit 50 % und 300 cm: Geltung, mit einer festgelegten Mindesthöhe von 200 cm auch bei 250 cm, mit 49 % nicht. Ersatzaufforstung: nach drei Perioden mit ausreichender Pflanzenzahl ja, nach zwei nein.
    Geförderte Aufforstung nach Auszahlung: außerhalb der Hochlage sofort, in der Hochlage nach einer Periode nicht, nach drei Perioden ja; die Hochlage zeigt hier den Unterschied zur Aufforstung außerhalb. -/
example :
    neubewaldungUnterliegt (.naturverjuengung 50 300) 300 ⟨2026, 12, 13⟩ = some true ∧
    neubewaldungUnterliegt (.naturverjuengung 50 250) 200 ⟨2026, 12, 13⟩ = some true ∧
    neubewaldungUnterliegt (.naturverjuengung 49 300) 300 ⟨2026, 12, 13⟩ = some false ∧
    neubewaldungUnterliegt (.ersatzaufforstung 3 true true) 300 ⟨2026, 12, 13⟩ = some true ∧
    neubewaldungUnterliegt (.ersatzaufforstung 2 true true) 300 ⟨2026, 12, 13⟩ = some false ∧
    neubewaldungUnterliegt (.gefoerderteAufforstung true false 1 true true) 300 ⟨2026, 12, 13⟩ = some true ∧
    neubewaldungUnterliegt (.gefoerderteAufforstung true true 1 true true) 300 ⟨2026, 12, 13⟩ = some false ∧
    neubewaldungUnterliegt (.gefoerderteAufforstung true true 3 true true) 300 ⟨2026, 12, 13⟩ = some true := by decide

end AustrianLawLean.ForstG.WaldAllaussagen
