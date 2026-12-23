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
  geprüft, `false` heißt also nicht, dass die Karte ausgestellt wird). **Lesart („vollendet“):** „bis zum vollendeten 14. Lebensjahr“ ist eine
  Höchstgrenze; der Wortlaut lässt offen, ob der Tag der Vollendung noch mitgemeint ist, und die Rechtsprechung ist dazu gespalten:
  Nach VwGH 95/08/0240 endet das Alter mit Ablauf des Vortags (so auch die Konvention aus `Grundlagen/Lebensalter.lean`), VwGH 84/03/0354
  lässt einen an die Vollendung anknüpfenden Rechtsverlust erst mit dem Ende des Geburtstags eintreten (Spannung
  `vwgh_84_03_0354_ne_95_08_0240`; zum Wiener Fischereigesetz gibt es keine Entscheidung). `litAVerweigertW` (mit Geburtsdatum) gibt am
  14. Geburtstag `offen`; `karteVerweigertLitA` mit ganzen Jahren liest `alter < 14`; an allen anderen Tagen stimmen beide überein
  (`litAVerweigertW_eq_karteVerweigert`, Unterschied am Beispiel `litAVerweigertW_geburtstag`).
* **Stand ab 14. Dezember 2021 (`wrVorStand`):** Die gelesene Fassung von § 30 gilt seit diesem Tag; für frühere Tage und für einen
  Stichtag vor der Geburt ist `litAVerweigertW` `offen`.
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

/-! ## Dieselbe Obergrenze mit offenem Geburtstag -/

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Fischerei

/-- Liegt der Tag vor dem gelesenen Stand von § 30 (14. Dezember 2021)? -/
def wrVorStand (d : Datum) : Bool := Datum.lt d ⟨2021, 12, 14⟩

/-- § 30 lit a mit Geburtsdatum und Stichtag, ohne die Vollendungsregel festzulegen: Verweigert lit a („bis zum vollendeten
14. Lebensjahr“)? `offen` vor dem 14. Dezember 2021 und für einen Stichtag vor der Geburt. -/
def litAVerweigertW (geb stichtag : Datum) : Wertung :=
  if wrVorStand stichtag || Datum.lt stichtag geb then offen else unterBisVollendet geb stichtag 14

/-- Im gelesenen Stand ist lit a genau am 14. Geburtstag offen (ausgewiesen: folgt aus `unterBisVollendet_offen_gdw`). -/
theorem litAVerweigertW_offen_gdw (geb stichtag : Datum) (h0 : (wrVorStand stichtag || Datum.lt stichtag geb) = false) :
    litAVerweigertW geb stichtag = offen ↔ stichtag = Datum.geburtstag geb 14 := by
  unfold litAVerweigertW
  rw [h0]
  exact unterBisVollendet_offen_gdw geb stichtag 14

/-- Außer am 14. Geburtstag stimmt `litAVerweigertW` mit `karteVerweigertLitA` überein (gültige Daten, Geburt vor oder am
Stichtag, im gelesenen Stand). -/
theorem litAVerweigertW_eq_karteVerweigert (geb stichtag : Datum) (hg : geb.gueltig = true)
    (hle : Datum.le geb stichtag = true) (hs : wrVorStand stichtag = false) (h : stichtag ≠ Datum.geburtstag geb 14) :
    litAVerweigertW geb stichtag = ofBool (karteVerweigertLitA (Datum.lebensalter geb stichtag)) := by
  unfold litAVerweigertW
  rw [hs, Datum.lt_eq_false_of_le stichtag geb hle]
  simp only [Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  cases hu : unterBisVollendet geb stichtag 14 with
  | ja =>
    rw [karteVerweigertLitA_unter_vierzehn _ (unterBisVollendet_ja_lebensalter geb stichtag 14 hg hle hu)]
    rfl
  | nein =>
    rw [karteVerweigertLitA_ab_vierzehn _ (unterBisVollendet_nein_lebensalter geb stichtag 14 hg hle hu)]
    rfl
  | offen => exact absurd ((unterBisVollendet_offen_gdw geb stichtag 14).mp hu) h

/-- Am 14. Geburtstag gehen die Lesarten auseinander (15. Mai 2026): `litAVerweigertW` lässt den Tag offen, `karteVerweigertLitA`
mit dem Alter nach der Konvention verweigert nicht mehr. -/
theorem litAVerweigertW_geburtstag :
    litAVerweigertW ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ = offen ∧
    karteVerweigertLitA (Datum.lebensalter ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩) = false ∧
    Datum.vollendetAmAnfang ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = true ∧
    Datum.vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = false := by
  decide

example : litAVerweigertW ⟨2012, 5, 15⟩ ⟨2026, 5, 14⟩ = ja := by decide
example : litAVerweigertW ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ = offen := by decide
example : litAVerweigertW ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ = nein := by decide
-- Stand 14. Dezember 2021, beidseitig, und Stichtag vor der Geburt.
example : litAVerweigertW ⟨2010, 5, 15⟩ ⟨2021, 12, 13⟩ = offen := by decide
example : litAVerweigertW ⟨2010, 5, 15⟩ ⟨2021, 12, 14⟩ = ja := by decide
example : litAVerweigertW ⟨2025, 5, 15⟩ ⟨2025, 5, 14⟩ = offen := by decide
example : litAVerweigertW ⟨2025, 5, 15⟩ ⟨2025, 5, 15⟩ = ja := by decide
example : litAVerweigertW ⟨2012, 5, 15⟩ ⟨2025, 1, 1⟩ =
    ofBool (karteVerweigertLitA (Datum.lebensalter ⟨2012, 5, 15⟩ ⟨2025, 1, 1⟩)) :=
  litAVerweigertW_eq_karteVerweigert _ _ (by decide) (by decide) (by decide) (by decide)

end AustrianLawLean.WrFischG
