import AustrianLawLean.Fischerei.Altersgrenze
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Kärntner Fischereigesetz (K-FG): Jahresfischerkarte und Aufsichtsfischen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 17. Dezember 2026, § 25 (`LKT40011424`), § 26 (`LKT40016969`), § 27 (`LKT40001754`), § 30 (`LKT40016972`), § 34 (`LKT40001761`); Gesetzesnummer
20000023, ‚Gesetz vom 12. Juli 2000, betreffend die Fischerei im Land Kärnten (Kärntner Fischereigesetz-K-FG)‘,
LGBl Nr 62/2000. Letzte Änderung in der Liste: LGBl Nr 47/2025.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 25 Abs 1 lit a:** „Zur Ausübung des Fischfanges ist berechtigt, wer Inhaber einer gültigen Jahresfischerkarte
  (§ 26) oder einer gültigen Fischergastkarte (§ 30) ist und …“
* **§ 25 Abs 2:** „Personen, die das 7. Lebensjahr vollendet, aber das 10. Lebensjahr noch nicht vollendet haben,
  dürfen den Fischfang ohne Jahresfischerkarte (Fischergastkarte) unter der Aufsicht einer voll handlungsfähigen
  Person, die Inhaber einer gültigen Jahresfischerkarte oder Fischergastkarte und eines Fischereierlaubnisscheines
  ist, ausüben, wenn sie einen Fischereierlaubnisschein haben.“
* **§ 25 Abs 2a:** „Personen, die das 10. Lebensjahr vollendet, aber das 14. Lebensjahr noch nicht vollendet haben,
  dürfen den Fischfang nur mit einer gültigen Jahresfischerkarte (Fischergastkarte) und einem Fischereierlaubnisschein
  sowie unter der Aufsicht einer voll handlungsfähigen Person ausüben.“ Für die Aufsichtsperson verlangt Abs 2a
  keine Karte; das verlangt nur Abs 2 (7 bis unter 10).
* **§ 27 lit a:** „Die Ausstellung einer Jahresfischerkarte ist zu verweigern: Minderjährigen, die das 10. Lebensjahr
  noch nicht vollendet haben;“
* **§ 27 lit b:** „Minderjährigen vom vollendeten 10. Lebensjahr bis zum vollendeten 14. Lebensjahr, die die
  Ausstellung einer Jahresfischerkarte ohne Zustimmung ihres gesetzlichen Vertreters beantragen;“
* **§ 34 Abs 1:** „Die Landesregierung hat … mit Verordnung Schonzeiten und Mindestfangmaße (Brittelmaße)
  festzulegen.“ Die Schonzeiten selbst stehen nicht im Gesetz und sind hier nicht modelliert.

## Rechtsprechung

Kein Rechtssatz des VwGH zu §§ 25, 27 K-FG gefunden (RIS-Abfragen am 17. 12. 2026: Volltext „Fischerkarte“, ‚Fischereiberechtigter‘, ‚Schonzeit‘). Die Rechtssätze VwGH 87/03/0014 und 85/03/0055 betreffen die Durchführungsverordnung zum Kärntner Fischereigesetz von 1931 (Vorgängerrecht), nicht das K-FG 2000.

## Befunde

* **Unter 10 keine Karte (`kartePruefungLitAB_unter_zehn`):** Ein Kind unter 10 Jahren bekommt nach § 27 lit a keine
  Jahresfischerkarte, auch mit Zustimmung der Eltern. Eine Fischergastkarte darf nach § 30 Abs 1 ebenfalls nur
  weitergegeben werden, wenn kein Verweigerungsgrund nach § 27 lit a oder lit b vorliegt (die Gastkarte ist nicht modelliert).
* **Zehn bis dreizehn nur mit Zustimmung (`kartePruefungLitAB_zehn_bis_13_ohne_zustimmung`, `kartePruefungLitAB_zehn_bis_13_mit_zustimmung`):**
  § 27 lit b verweigert nur den Antrag *ohne* Zustimmung; mit Zustimmung greift die Verweigerung nicht. Das Modell
  prüft nur die Altersgrenze und die Zustimmung; die übrigen Voraussetzungen der Ausstellung (§ 26) sind nicht geprüft.
* **Aufsichtsfischen (`aufsichtAbs2Abs2aErfuellt`):** Von 7 bis unter 10 fischt ein Kind mit Aufsicht ohne eigene Karte, wenn § 25 Abs 2 erfüllt ist
  (die Aufsichtsperson muss voll handlungsfähig sein sowie Karte und Erlaubnisschein haben), von 10 bis unter 14 nur mit eigener
  Karte (§ 25 Abs 2a: die Aufsichtsperson muss nach dem Wortlaut nur voll handlungsfähig sein; das ist eine Lesart des Schweigens,
  denn Abs 2 verlangt die Karte ausdrücklich). `some true` heißt nur, dass Abs 2 oder 2a (Alter, Erlaubnisschein, Aufsicht, Karte) dem Fischen
  nicht entgegenstehen; nicht geprüft sind etwa der Erlaubnisschein des Fischereiausübungsberechtigten für das Revier (Abs 1 lit b),
  Abs 3 (Mitführen) und Schonzeiten. Unter 7 und ab 14 bildet die Funktion keine
  dieser Ausnahmen ab und gibt `none` zurück (`aufsichtAbs2Abs2aErfuellt_unter_sieben`, `aufsichtAbs2Abs2aErfuellt_ab_vierzehn`). Dort gilt § 25 Abs 1 (gültige
  Jahresfischerkarte oder Fischergastkarte); unter 10 schließen § 27 lit a und § 30 Abs 1 beide Karten aus. Die Begleitung
  von Personen mit Behinderung ohne Karte (§ 25 Abs 2b) ist nicht modelliert; für sie kann `some false` zu streng sein.

**Lesart („vollendet“):** Alle Altersgrenzen des Moduls hängen daran, wann ein Lebensjahr „vollendet“ ist: die Untergrenzen von § 25 Abs 2
und 2a und § 27 lit a („vollendet“, „noch nicht vollendet“) und die Obergrenze von § 27 lit b („bis zum vollendeten 14. Lebensjahr“).
Das Repo hat dafür eine Konvention (`Grundlagen/Lebensalter.lean`: Das Alter gilt am Geburtstag schon, `Datum.vollendetAmAnfang`;
eine Höchstgrenze endet am Geburtstag), und die Rechtsprechung ist dazu gespalten: VwGH 95/08/0240 rechnet das Alter als Dauerzustand
mit Ablauf des Vortags, VwGH 84/03/0354 lässt einen an die Vollendung anknüpfenden Rechtsverlust erst mit dem Ende des Geburtstags
eintreten (Spannung `vwgh_84_03_0354_ne_95_08_0240`; zum K-FG gibt es keine Entscheidung). Das Modell folgt der Konvention: Mit
`alter` gleich `Datum.lebensalter geb stichtag` (`kartePruefungLitABAm`) verweigert lit b ab dem 14. Geburtstag nicht mehr
(`kartePruefungLitAB_ab_vierzehn`; 13 ohne Zustimmung verweigert, 14 ohne Zustimmung nicht). Nach der Ablaufregel (`Datum.vollendetNachAblauf`)
wäre das 14. Lebensjahr am 14. Geburtstag noch nicht vollendet und ein Antrag an diesem Tag ohne Zustimmung zu verweigern;
`kartePruefungLitABAm_geburtstag` zeigt den Unterschied am Beispiel. `litABVerweigernW` legt keine der beiden Regeln fest und
gibt genau am maßgeblichen Geburtstag `offen` (`litABVerweigernW_offen_gdw`).

**Karte und Erlaubnisschein der Aufsichtsperson (§ 25 Abs 2a):** `aufsichtAbs2aErfuellt` führt die Frage als Eingabe mit der Voreinstellung
`.offen`; `aufsichtAbs2Abs2aErfuellt` rechnet weiter nach dem Wortlaut.

## Nicht modelliert

* § 25 Abs 2b (Fischen in Begleitung bei Behinderung ohne Karte), § 25 Abs 3 (Mitführen der Karte), § 26 Abs 3 bis 9
  (Verlässlichkeit, fachliche Eignung, Zuständigkeit, Abgabe), § 27 ab lit c, § 30 (Gastkarte) und Schonzeiten (§ 34).
-/

-- Modultabelle: K-FG §§ 25, 27 (Jahresfischerkarte, Aufsichtsfischen) | `kartePruefungLitAB`, `aufsichtAbs2Abs2aErfuellt`

namespace AustrianLawLean.KtnFischG

/-- Ergebnis der Prüfung nach § 27 lit a und b: die Ausstellung ist nach diesen beiden litterae zu verweigern oder nicht. -/
inductive KarteAusstellung where
  /-- § 27 lit a oder lit b verweigert die Ausstellung. -/
  | verweigert
  /-- § 27 lit a und b verweigern nicht (nicht: die Karte wird ausgestellt); lit c und d und die Voraussetzungen des § 26 sind nicht
  geprüft. -/
  | litABVerweigernNicht
  deriving DecidableEq, Repr

/-- § 27 lit a und b: unter 10 Jahren wird die Karte verweigert (lit a); von 10 bis unter 14 wird sie verweigert,
wenn ohne Zustimmung des gesetzlichen Vertreters beantragt (lit b). `alter` in vollendeten Jahren nach der Konvention des Repos
(`Datum.lebensalter`: gilt am Geburtstag schon); die Obergrenze „bis zum vollendeten 14. Lebensjahr“ ist als `alter < 14` gelesen
(Lesart, siehe Dateikopf und `kartePruefungLitABAm_geburtstag`). Ab 14 verweigern lit a und b nicht (lit c und d sind nicht modelliert;
`litABVerweigernNicht` heißt nicht, dass die Karte ausgestellt wird). `zustimmung` ist eine Tatsache (Pflichtfeld, keine
Voreinstellung). -/
def kartePruefungLitAB (alter : Nat) (zustimmung : Bool) : KarteAusstellung :=
  if alter < 10 then .verweigert
  else if alter < 14 then (if zustimmung then .litABVerweigernNicht else .verweigert)
  else .litABVerweigernNicht

/-- § 27 lit a: unter 10 Jahren wird die Karte in jedem Fall verweigert (ausgewiesen: entfaltet die Definition). -/
theorem kartePruefungLitAB_unter_zehn (alter : Nat) (zustimmung : Bool) (h : alter < 10) :
    kartePruefungLitAB alter zustimmung = .verweigert := by
  simp [kartePruefungLitAB, h]

/-- § 27 lit b: von 10 bis unter 14 wird ohne Zustimmung verweigert (ausgewiesen: entfaltet die Definition). -/
theorem kartePruefungLitAB_zehn_bis_13_ohne_zustimmung (alter : Nat) (h1 : 10 ≤ alter) (h2 : alter < 14) :
    kartePruefungLitAB alter false = .verweigert := by
  have h3 : ¬ alter < 10 := by omega
  simp [kartePruefungLitAB, h3, h2]

/-- § 27 lit b: von 10 bis unter 14 greift die Verweigerung mit Zustimmung nicht (ausgewiesen: entfaltet die Definition). -/
theorem kartePruefungLitAB_zehn_bis_13_mit_zustimmung (alter : Nat) (h1 : 10 ≤ alter) (h2 : alter < 14) :
    kartePruefungLitAB alter true = .litABVerweigernNicht := by
  have h3 : ¬ alter < 10 := by omega
  simp [kartePruefungLitAB, h3, h2]

/-- § 27 lit a und b: ab 14 Jahren (Lesart der Obergrenze, siehe Dateikopf) verweigern diese beiden litterae nicht; lit c und d sind nicht
modelliert (ausgewiesen: entfaltet die Definition). -/
theorem kartePruefungLitAB_ab_vierzehn (alter : Nat) (zustimmung : Bool) (h : 14 ≤ alter) :
    kartePruefungLitAB alter zustimmung = .litABVerweigernNicht := by
  have h3 : ¬ alter < 10 := by omega
  have h4 : ¬ alter < 14 := by omega
  simp [kartePruefungLitAB, h3, h4]

example : kartePruefungLitAB 9 true = .verweigert := by decide
example : kartePruefungLitAB 12 true = .litABVerweigernNicht := by decide
example : kartePruefungLitAB 12 false = .verweigert := by decide
example : kartePruefungLitAB 15 false = .litABVerweigernNicht := by decide
example : kartePruefungLitAB 13 false = .verweigert := by decide
example : kartePruefungLitAB 14 false = .litABVerweigernNicht := by decide

open AustrianLawLean.Grundlagen in
/-- § 27 lit a und b mit Geburtsdatum und Stichtag: Das Alter ist `Datum.lebensalter` (Konvention des Repos, `Grundlagen/Lebensalter.lean`:
das Lebensjahr gilt mit dem Anfang des Geburtstags als vollendet). Die Obergrenze „bis zum vollendeten 14. Lebensjahr“ endet damit am
14. Geburtstag; die Spannung VwGH 84/03/0354 gegen VwGH 95/08/0240 ist nicht entschieden (siehe Dateikopf). -/
def kartePruefungLitABAm (geb stichtag : Datum) (zustimmung : Bool) : KarteAusstellung :=
  kartePruefungLitAB (Datum.lebensalter geb stichtag) zustimmung

open AustrianLawLean.Grundlagen in
/-- Die Obergrenze von § 27 lit b folgt der Konvention: Ist das 14. Lebensjahr nach `Datum.vollendetAmAnfang` vollendet (für gültige Daten mit
Geburt vor oder am Stichtag), verweigern lit a und b nicht (ausgewiesen: entfaltet die Definition und die Konvention). -/
theorem kartePruefungLitABAm_ab_vierzehn (geb stichtag : Datum) (zustimmung : Bool) (hg : geb.gueltig = true)
    (hle : Datum.le geb stichtag = true) (h : Datum.vollendetAmAnfang geb stichtag 14 = true) :
    kartePruefungLitABAm geb stichtag zustimmung = .litABVerweigernNicht := by
  have h1 := (Datum.lebensalter_charakterisierung geb stichtag 14 hg hle).mp h
  have h3 : ¬ Datum.lebensalter geb stichtag < 10 := by omega
  have h4 : ¬ Datum.lebensalter geb stichtag < 14 := by omega
  simp [kartePruefungLitABAm, kartePruefungLitAB, h3, h4]

open AustrianLawLean.Grundlagen in
/-- Ist das 10. Lebensjahr nach `Datum.vollendetAmAnfang` vollendet, das 14. aber nicht, verweigert lit b ohne Zustimmung (ausgewiesen: entfaltet
die Definition und die Konvention). -/
theorem kartePruefungLitABAm_zehn_bis_13_ohne_zustimmung (geb stichtag : Datum) (hg : geb.gueltig = true)
    (hle : Datum.le geb stichtag = true) (h10 : Datum.vollendetAmAnfang geb stichtag 10 = true)
    (h14 : Datum.vollendetAmAnfang geb stichtag 14 = false) :
    kartePruefungLitABAm geb stichtag false = .verweigert := by
  have h1 := (Datum.lebensalter_charakterisierung geb stichtag 10 hg hle).mp h10
  have h2 : ¬ 14 ≤ Datum.lebensalter geb stichtag := fun h =>
    absurd ((Datum.lebensalter_charakterisierung geb stichtag 14 hg hle).mpr h) (by simp [h14])
  have h3 : ¬ Datum.lebensalter geb stichtag < 10 := by omega
  have h4 : Datum.lebensalter geb stichtag < 14 := by omega
  simp [kartePruefungLitABAm, kartePruefungLitAB, h3, h4]

open AustrianLawLean.Grundlagen in
/-- Der Unterschied der Lesarten am Beispiel (14. Geburtstag am 15. Mai 2026, Antrag ohne Zustimmung): Nach der Konvention
(`Datum.vollendetAmAnfang`) verweigern lit a und b an diesem Tag nicht mehr; nach der Ablaufregel (`Datum.vollendetNachAblauf`, VwGH 84/03/0354)
wäre das 14. Lebensjahr an diesem Tag noch nicht vollendet, und lit b würde noch verweigern. Diese Funktion rechnet nur die erste
Lesart; `litABVerweigernW` lässt den Tag offen. -/
theorem kartePruefungLitABAm_geburtstag :
    kartePruefungLitABAm ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ false = .litABVerweigernNicht ∧
    kartePruefungLitABAm ⟨2012, 5, 16⟩ ⟨2026, 5, 15⟩ false = .verweigert ∧
    Datum.vollendetAmAnfang ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = true ∧
    Datum.vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = false := by
  decide

/-- Steht § 25 Abs 2 (7 bis unter 10, ohne eigene Karte) oder Abs 2a (10 bis unter 14, mit eigener Karte) dem Fischen nicht entgegen?
`some true` heißt nur das: Alter, Erlaubnisschein, Aufsicht und Karte stimmen nach Abs 2 bzw. 2a; nicht geprüft sind der Erlaubnisschein
des Fischereiausübungsberechtigten für das Revier (Abs 1 lit b), Abs 3 (Mitführen) und Schonzeiten. `erlaubnisschein`,
`aufsichtsperson` (Karte und Erlaubnisschein, nur Abs 2), `aufsichtHandlungsfaehig` (voll handlungsfähig, Abs 2 und Abs 2a) und
`eigeneKarte` (Jahresfischerkarte oder Fischergastkarte) sind Tatsachen ohne Voreinstellung. **Lesart:** Für die Aufsichtsperson nach
Abs 2a verlangt der Wortlaut keine Karte (Abs 2 verlangt sie ausdrücklich); das Modell folgt dem Wortlaut und liest das Schweigen
nicht als Karte. `none` heißt: keine der Ausnahmen nach Abs 2 und 2a betrifft dieses Alter; es gilt Abs 1, den die Funktion nicht
abbildet. § 25 Abs 2b (Personen mit Behinderung) ist nicht modelliert. `alter` in vollendeten Jahren (Konvention, siehe Dateikopf). -/
def aufsichtAbs2Abs2aErfuellt (alter : Nat) (erlaubnisschein aufsichtsperson aufsichtHandlungsfaehig eigeneKarte : Bool) :
    Option Bool :=
  if alter < 7 then none
  else if alter < 10 then some (erlaubnisschein && aufsichtsperson && aufsichtHandlungsfaehig)
  else if alter < 14 then some (eigeneKarte && erlaubnisschein && aufsichtHandlungsfaehig)
  else none

/-- § 25 Abs 2 bis unter 10: ohne Karte, wenn das Kind einen Erlaubnisschein hat und die Aufsichtsperson voll handlungsfähig
ist sowie Karte und Erlaubnisschein hat (ausgewiesen: entfaltet die Definition). -/
theorem aufsichtAbs2Abs2aErfuellt_sieben_bis_neun (alter : Nat) (e a h k : Bool) (h1 : 7 ≤ alter) (h2 : alter < 10) :
    aufsichtAbs2Abs2aErfuellt alter e a h k = some (e && a && h) := by
  have h3 : ¬ alter < 7 := by omega
  simp [aufsichtAbs2Abs2aErfuellt, h3, h2]

/-- § 25 Abs 2a von 10 bis unter 14: eigene Karte, Erlaubnisschein und voll handlungsfähige Aufsicht (ausgewiesen: entfaltet die
Definition). -/
theorem aufsichtAbs2Abs2aErfuellt_zehn_bis_13 (alter : Nat) (e a ha k : Bool) (h1 : 10 ≤ alter) (h2 : alter < 14) :
    aufsichtAbs2Abs2aErfuellt alter e a ha k = some (k && e && ha) := by
  have h3 : ¬ alter < 7 := by omega
  have h4 : ¬ alter < 10 := by omega
  simp [aufsichtAbs2Abs2aErfuellt, h3, h4, h2]

/-- Unter 7 greift weder Abs 2 noch Abs 2a; die Funktion gibt `none` zurück (es gilt Abs 1; ausgewiesen: entfaltet die Definition). -/
theorem aufsichtAbs2Abs2aErfuellt_unter_sieben (alter : Nat) (e a ha k : Bool) (h : alter < 7) :
    aufsichtAbs2Abs2aErfuellt alter e a ha k = none := by
  simp [aufsichtAbs2Abs2aErfuellt, h]

/-- Ab 14 greift weder Abs 2 noch Abs 2a; die Funktion gibt `none` zurück (es gilt Abs 1; ausgewiesen: entfaltet die Definition). -/
theorem aufsichtAbs2Abs2aErfuellt_ab_vierzehn (alter : Nat) (e a ha k : Bool) (h : 14 ≤ alter) :
    aufsichtAbs2Abs2aErfuellt alter e a ha k = none := by
  have h3 : ¬ alter < 7 := by omega
  have h4 : ¬ alter < 10 := by omega
  have h5 : ¬ alter < 14 := by omega
  simp [aufsichtAbs2Abs2aErfuellt, h3, h4, h5]

example : aufsichtAbs2Abs2aErfuellt 8 true true true false = some true := by decide
example : aufsichtAbs2Abs2aErfuellt 8 false true true false = some false := by decide
example : aufsichtAbs2Abs2aErfuellt 8 true true false false = some false := by decide
example : aufsichtAbs2Abs2aErfuellt 12 true true true false = some false := by decide
example : aufsichtAbs2Abs2aErfuellt 12 true true true true = some true := by decide
example : aufsichtAbs2Abs2aErfuellt 5 true true true true = none := by decide
example : aufsichtAbs2Abs2aErfuellt 14 true true true true = none := by decide
example : aufsichtAbs2Abs2aErfuellt 13 true true true true = some true := by decide

/-! ## Dieselben Grenzen mit offenem Geburtstag und die Karte der Aufsichtsperson als Eingabe -/

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Fischerei

/-- § 27 lit a und b mit Geburtsdatum und Stichtag, ohne die Vollendungsregel festzulegen: Verweigern die beiden litterae?
Lit a: das 10. Lebensjahr noch nicht vollendet; lit b: vom vollendeten 10. bis zum vollendeten 14. Lebensjahr ohne Zustimmung
(beides zusammen: unter 10, oder unter 14 ohne Zustimmung). `nein` heißt nicht, dass die Karte ausgestellt wird. -/
def litABVerweigernW (geb stichtag : Datum) (zustimmung : Bool) : Wertung :=
  oder (unterBisVollendet geb stichtag 10) (und (unterBisVollendet geb stichtag 14) (ofBool (!zustimmung)))

/-- Offen ist mit Zustimmung nur der 10. Geburtstag, ohne Zustimmung nur der 14. Geburtstag. -/
theorem litABVerweigernW_offen_gdw (geb stichtag : Datum) (zustimmung : Bool) :
    litABVerweigernW geb stichtag zustimmung = offen ↔
      stichtag = Datum.geburtstag geb (if zustimmung then 10 else 14) := by
  cases zustimmung
  · have h14 := unterBisVollendet_offen_gdw geb stichtag 14
    have key : litABVerweigernW geb stichtag false = offen ↔ unterBisVollendet geb stichtag 14 = offen := by
      unfold litABVerweigernW
      constructor
      · intro h
        cases h2 : unterBisVollendet geb stichtag 14 <;> cases h1 : unterBisVollendet geb stichtag 10 <;>
          simp [h1, h2, oder, und, ofBool] at h ⊢
        have e := (unterBisVollendet_offen_gdw geb stichtag 10).mp h1
        rw [e, unterBisVollendet_hoeher geb 10 14 (by decide)] at h2
        exact absurd h2 (by simp)
      · intro h
        have e := h14.mp h
        have h1 : unterBisVollendet geb stichtag 10 = nein := e ▸ unterBisVollendet_niedriger geb 10 14 (by decide)
        simp [h, h1, oder, und, ofBool]
    simpa using key.trans h14
  · have key : litABVerweigernW geb stichtag true = unterBisVollendet geb stichtag 10 := by
      unfold litABVerweigernW
      cases unterBisVollendet geb stichtag 10 <;> cases unterBisVollendet geb stichtag 14 <;> rfl
    rw [key]
    simpa using unterBisVollendet_offen_gdw geb stichtag 10

example : litABVerweigernW ⟨2012, 5, 15⟩ ⟨2026, 5, 14⟩ false = ja := by decide
example : litABVerweigernW ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ false = offen := by decide
example : litABVerweigernW ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ false = nein := by decide
example : litABVerweigernW ⟨2016, 5, 15⟩ ⟨2026, 5, 15⟩ true = offen := by decide
example : litABVerweigernW ⟨2016, 5, 15⟩ ⟨2026, 5, 15⟩ false = ja := by decide
example : litABVerweigernW ⟨2016, 5, 15⟩ ⟨2026, 5, 16⟩ true = nein := by decide

/-- § 25 Abs 2a (10 bis unter 14) mit der Frage als Eingabe, ob auch die Aufsichtsperson Karte und Erlaubnisschein braucht: Abs 2
verlangt beides ausdrücklich, Abs 2a sagt dazu nichts. `eigeneKarte`, `erlaubnisschein`, `aufsichtHandlungsfaehig` und `aufsichtPapiere`
sind Tatsachen; das Alter ist hier nicht geprüft. -/
def aufsichtAbs2aErfuellt (eigeneKarte erlaubnisschein aufsichtHandlungsfaehig aufsichtPapiere : Bool)
    (aufsichtPapiereNoetig : Wertung := .offen) : Wertung :=
  und (ofBool (eigeneKarte && erlaubnisschein && aufsichtHandlungsfaehig))
    (oder (ofBool aufsichtPapiere) (nicht aufsichtPapiereNoetig))

/-- Offen ist nur der Fall, dass alles andere stimmt, der Aufsichtsperson Karte oder Erlaubnisschein fehlen und die Frage nicht entschieden
ist. -/
theorem aufsichtAbs2aErfuellt_offen_gdw (k e h a : Bool) (n : Wertung) :
    aufsichtAbs2aErfuellt k e h a n = offen ↔ (k && e && h) = true ∧ a = false ∧ n = offen := by
  cases k <;> cases e <;> cases h <;> cases a <;> cases n <;> decide

/-- Verneint man das Erfordernis für die Aufsichtsperson, ergibt sich die bisherige Rechnung nach dem Wortlaut
(`aufsichtAbs2Abs2aErfuellt`) für das Alter von 10 bis unter 14 (ausgewiesen: entfaltet die Definitionen). -/
theorem aufsichtAbs2aErfuellt_wortlaut (alter : Nat) (e a h k ak : Bool) (h1 : 10 ≤ alter) (h2 : alter < 14) :
    aufsichtAbs2Abs2aErfuellt alter e a h k = some (decide (aufsichtAbs2aErfuellt k e h ak .nein = ja)) := by
  rw [aufsichtAbs2Abs2aErfuellt_zehn_bis_13 alter e a h k h1 h2]
  cases k <;> cases e <;> cases h <;> cases ak <;> decide

example : aufsichtAbs2aErfuellt true true true false = offen := by decide
example : aufsichtAbs2aErfuellt true true true true = ja := by decide
example : aufsichtAbs2aErfuellt true true true false .ja = nein := by decide
example : aufsichtAbs2aErfuellt false true true true = nein := by decide
example : aufsichtAbs2Abs2aErfuellt 12 true false true true = some true :=
  aufsichtAbs2aErfuellt_wortlaut 12 true false true true false (by decide) (by decide)

end AustrianLawLean.KtnFischG
