import AustrianLawLean.Fischerei.Altersgrenze
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Wiener Fischereigesetz: Unmündige, Fischerkarte und Verweigerung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 17. Dezember 2026, § 27 (`LWI40015034`), § 27a (`LWI40012565`), § 28a (`LWI40016219`), § 28b (`LWI40009797`), § 30 (`LWI40015037`), § 45 (`LWI40013523`); Gesetzesnummer
20000446, ‚Gesetz betreffend das Fischereiwesen im Gebiete der Stadt Wien (Wiener Fischereigesetz)‘, LGBl Nr 1/1948.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 27 Abs 2:** „Fischereiausübungsberechtigte können Unmündigen zwischen dem vollendeten sechsten und dem
  vollendeten vierzehnten Lebensjahr das Fischen gestatten, sofern dies unter Aufsicht einer volljährigen, zur
  Ausübung der Fischerei berechtigten Person (Abs. 1) geschieht.“
* **§ 30 lit a:** „Die Ausstellung einer Fischerkarte oder Ausfolgung einer Fischergastkarte ist zu verweigern:
  a) Personen bis zum vollendeten 14. Lebensjahr;“
* **§ 28a Abs 1 und 2:** Die Fischerkarte ist Personen auszustellen, auf die keine Verweigerungsgründe des § 30
  zutreffen und die einen Nachweis der fischereifachlichen Eignung erbringen (Abs 1); die Eignung wird bei erstmaliger
  Bewerbung durch die Wiener Fischereiprüfung (§ 28b) nachgewiesen (Abs 2).
* **§ 45 Abs 1 und 3:** Schonzeiten stellt die Verordnung fest; Fische, die während der Schonzeit oder unter dem
  Mindestmaß gefangen werden, sind sofort zurückzusetzen (§ 45 Abs 3). Die Schonzeiten selbst sind hier nicht
  modelliert.

## Rechtsprechung

Kein Rechtssatz des VwGH oder eines Landesverwaltungsgerichts zum Wiener Fischereigesetz gefunden (RIS-Abfragen am 17. 12. 2026: Volltext „Fischerkarte“, ‚Fischereiberechtigter‘, ‚Schonzeit‘).

## Befunde

* **Verweigerung bis 14 (`karteVerweigertLitA_unter_vierzehn`):** Nach § 30 lit a wird keine Fischerkarte an Personen bis
  zum vollendeten 14. Lebensjahr ausgestellt (`karteVerweigertLitA` prüft nur lit a; lit b und c und der Nachweis der Eignung sind nicht
  geprüft, `false` heißt also nicht, dass die Karte ausgestellt wird). **Lesart („vollendet“):** „bis zum vollendeten 14. Lebensjahr“ setzt das
  Modell als `alter < 14` an; wer das 14. Lebensjahr vollendet hat, ist nicht mehr erfasst. Der Wortlaut lässt offen, ob der Tag der
  Vollendung noch mitgemeint ist, und die Rechtsprechung ist dazu gespalten: Das Repo folgt der Konvention aus `Grundlagen/Lebensalter.lean`
  (das Alter gilt am Geburtstag schon, `Datum.vollendetAmAnfang`; eine Höchstgrenze endet am Geburtstag; VwGH 95/08/0240), während VwGH 84/03/0354 einen an die
  Vollendung anknüpfenden Rechtsverlust erst mit dem Ende des Geburtstags eintreten lässt (Spannung `vwgh_84_03_0354_ne_95_08_0240`; zum Wiener
  Fischereigesetz gibt es keine Entscheidung). Mit `alter` gleich `Datum.lebensalter geb stichtag` (`karteVerweigertLitAAm`) endet die
  Verweigerung am 14. Geburtstag; nach der Ablaufregel gälte sie an diesem Tag noch (`karteVerweigertLitAAm_geburtstag` zeigt den
  Unterschied am Beispiel). `litAVerweigertW` legt keine der beiden Regeln fest und gibt am
  14. Geburtstag `offen`.
* **Unmündige 6 bis unter 14 mit Aufsicht (`unmuendigFischenGestattet`):** Nach § 27 Abs 2 kann ein
  Fischereiausübungsberechtigter (§ 27 Abs 1: Eigentümer, Pächter oder Bewirtschafter) das Fischen in dieser
  Altersspanne gestatten, und zwar unter Aufsicht einer volljährigen, zur Fischerei berechtigten Person. Ein bloßer
  Lizenznehmer kann nach dem Wortlaut nicht gestatten. Die Obergrenze `alter < 14` trägt hier schon der Begriff ‚Unmündige‘
  (wer das vierzehnte Lebensjahr noch nicht vollendet hat, § 21 Abs 2 ABGB).
* **Nicht modelliert:** Befreiung von der Fischerkartenpflicht für Menschen mit Behinderung (§ 27a Abs 1), Fischerprüfung
  (§ 28b) und Schonzeiten (§ 45).
-/

-- Modultabelle: Wiener Fischereigesetz §§ 27, 30 (Unmündige, Verweigerung) | `unmuendigFischenGestattet`, `karteVerweigertLitA`

namespace AustrianLawLean.WrFischG

/-- § 27 Abs 2: Unmündigen von 6 bis unter 14 Jahren darf das Fischen unter Aufsicht gestattet werden (die Obergrenze trägt
der Begriff ‚Unmündige‘, siehe Dateikopf). `gestattet` (Tatsache): ein Fischereiausübungsberechtigter nach § 27 Abs 1 hat es
gestattet; `aufsicht` (Tatsache): volljährige, zur Fischerei berechtigte Aufsichtsperson. Ohne Voreinstellung.
`false` heißt nur: § 27 Abs 2 greift nicht; ob die Person nach Abs 1 oder § 27a fischen darf, sagt das Modell nicht. -/
def unmuendigFischenGestattet (alter : Nat) (gestattet aufsicht : Bool) : Bool :=
  decide (6 ≤ alter) && decide (alter < 14) && gestattet && aufsicht

/-- § 30 lit a: bis zum vollendeten 14. Lebensjahr wird keine Fischerkarte ausgestellt. `alter` in vollendeten Jahren nach der Konvention des Repos
(`Datum.lebensalter`); „bis zum vollendeten 14. Lebensjahr“ ist als `alter < 14` gelesen (Lesart, siehe Dateikopf). `false` heißt nur, dass
lit a nicht greift (nicht: dass die Karte ausgestellt wird); lit b und c und der Nachweis der Eignung (§ 28a) sind nicht geprüft. -/
def karteVerweigertLitA (alter : Nat) : Bool :=
  decide (alter < 14)

/-- § 30 lit a: unter 14 wird verweigert (ausgewiesen: entfaltet die Definition). -/
theorem karteVerweigertLitA_unter_vierzehn (alter : Nat) (h : alter < 14) :
    karteVerweigertLitA alter = true := by
  simp [karteVerweigertLitA, h]

/-- § 30 lit a: ab 14 wird nach dieser Vorschrift nicht verweigert (Lesart der Obergrenze, siehe Dateikopf; ausgewiesen: entfaltet die
Definition). -/
theorem karteVerweigertLitA_ab_vierzehn (alter : Nat) (h : 14 ≤ alter) :
    karteVerweigertLitA alter = false := by
  have h3 : ¬ alter < 14 := by omega
  simp [karteVerweigertLitA, h3]

/-- § 27 Abs 2: unter 6 Jahren ist das Gestatten nicht vorgesehen (ausgewiesen: entfaltet die Definition). -/
theorem unmuendigFischenGestattet_unter_sechs (alter : Nat) (g a : Bool) (h : alter < 6) :
    unmuendigFischenGestattet alter g a = false := by
  have h3 : ¬ 6 ≤ alter := by omega
  simp [unmuendigFischenGestattet, h3]

/-- § 27 Abs 2: von 6 bis unter 14, gestattet und unter Aufsicht, ist das Fischen gestattet (ausgewiesen: entfaltet die Definition). -/
theorem unmuendigFischenGestattet_sechs_bis_dreizehn (alter : Nat) (h1 : 6 ≤ alter) (h2 : alter < 14) :
    unmuendigFischenGestattet alter true true = true := by
  simp [unmuendigFischenGestattet, h1, h2]

/-- § 27 Abs 2: ab 14 (nicht mehr unmündig) greift die Gestattung nicht mehr (ausgewiesen: entfaltet die Definition). -/
theorem unmuendigFischenGestattet_ab_vierzehn (alter : Nat) (g a : Bool) (h : 14 ≤ alter) :
    unmuendigFischenGestattet alter g a = false := by
  have h3 : ¬ alter < 14 := by omega
  simp [unmuendigFischenGestattet, h3]

example : unmuendigFischenGestattet 10 true true = true := by decide
example : unmuendigFischenGestattet 10 true false = false := by decide
example : unmuendigFischenGestattet 10 false true = false := by decide
example : unmuendigFischenGestattet 5 true true = false := by decide
example : unmuendigFischenGestattet 14 true true = false := by decide
example : karteVerweigertLitA 10 = true := by decide
example : karteVerweigertLitA 14 = false := by decide

open AustrianLawLean.Grundlagen in
/-- § 30 lit a mit Geburtsdatum und Stichtag: Das Alter ist `Datum.lebensalter` (Konvention des Repos, `Grundlagen/Lebensalter.lean`: das
Lebensjahr gilt mit dem Anfang des Geburtstags als vollendet). „Bis zum vollendeten 14. Lebensjahr“ endet damit am 14. Geburtstag; die Spannung
VwGH 84/03/0354 gegen VwGH 95/08/0240 ist nicht entschieden (siehe Dateikopf). -/
def karteVerweigertLitAAm (geb stichtag : Datum) : Bool :=
  karteVerweigertLitA (Datum.lebensalter geb stichtag)

open AustrianLawLean.Grundlagen in
/-- Die Obergrenze von § 30 lit a folgt der Konvention: Ist das 14. Lebensjahr nach `Datum.vollendetAmAnfang` vollendet (für gültige Daten mit
Geburt vor oder am Stichtag), verweigert lit a nicht (ausgewiesen: entfaltet die Definition und die Konvention). -/
theorem karteVerweigertLitAAm_ab_vierzehn (geb stichtag : Datum) (hg : geb.gueltig = true)
    (hle : Datum.le geb stichtag = true) (h : Datum.vollendetAmAnfang geb stichtag 14 = true) :
    karteVerweigertLitAAm geb stichtag = false :=
  karteVerweigertLitA_ab_vierzehn _ ((Datum.lebensalter_charakterisierung geb stichtag 14 hg hle).mp h)

open AustrianLawLean.Grundlagen in
/-- Ist das 14. Lebensjahr nach `Datum.vollendetAmAnfang` noch nicht vollendet, verweigert lit a (ausgewiesen: entfaltet die Definition und die
Konvention). -/
theorem karteVerweigertLitAAm_unter_vierzehn (geb stichtag : Datum) (hg : geb.gueltig = true)
    (hle : Datum.le geb stichtag = true) (h : Datum.vollendetAmAnfang geb stichtag 14 = false) :
    karteVerweigertLitAAm geb stichtag = true := by
  have h2 : ¬ 14 ≤ Datum.lebensalter geb stichtag := fun h' =>
    absurd ((Datum.lebensalter_charakterisierung geb stichtag 14 hg hle).mpr h') (by simp [h])
  exact karteVerweigertLitA_unter_vierzehn _ (by omega)

open AustrianLawLean.Grundlagen in
/-- Der Unterschied der Lesarten am Beispiel (14. Geburtstag am 15. Mai 2026): Nach der Konvention (`Datum.vollendetAmAnfang`) verweigert
lit a an diesem Tag nicht mehr; nach der Ablaufregel (`Datum.vollendetNachAblauf`, VwGH 84/03/0354) wäre das 14. Lebensjahr an diesem Tag noch
nicht vollendet, und lit a würde noch verweigern. Diese Funktion rechnet nur die erste Lesart (`litAVerweigertW` lässt den Tag offen); die zweite ist hier nur als Unterschied der beiden
Vollendungsregeln gezeigt, nicht als Ergebnis der Prüfung. -/
theorem karteVerweigertLitAAm_geburtstag :
    karteVerweigertLitAAm ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ = false ∧
    karteVerweigertLitAAm ⟨2012, 5, 16⟩ ⟨2026, 5, 15⟩ = true ∧
    Datum.vollendetAmAnfang ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = true ∧
    Datum.vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = false := by
  decide

/-! ## Dieselbe Obergrenze mit offenem Geburtstag -/

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Fischerei

/-- § 30 lit a mit Geburtsdatum und Stichtag, ohne die Vollendungsregel festzulegen: Verweigert lit a („bis zum vollendeten
14. Lebensjahr“)? -/
def litAVerweigertW (geb stichtag : Datum) : Wertung := unterBisVollendet geb stichtag 14

/-- Offen ist lit a genau am 14. Geburtstag (ausgewiesen: folgt aus `unterBisVollendet_offen_gdw`). -/
theorem litAVerweigertW_offen_gdw (geb stichtag : Datum) :
    litAVerweigertW geb stichtag = offen ↔ stichtag = Datum.geburtstag geb 14 :=
  unterBisVollendet_offen_gdw geb stichtag 14

example : litAVerweigertW ⟨2012, 5, 15⟩ ⟨2026, 5, 14⟩ = ja := by decide
example : litAVerweigertW ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ = offen := by decide
example : litAVerweigertW ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ = nein := by decide

end AustrianLawLean.WrFischG
