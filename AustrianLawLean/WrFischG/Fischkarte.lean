/-!
# Wiener Fischereigesetz: Unmündige, Fischerkarte und Verweigerung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 15. Dezember 2026 (Abruf über den Leser, `RIS-WEB.md`), Gesetzesnummer
20000446, „Gesetz betreffend das Fischereiwesen im Gebiete der Stadt Wien (Wiener Fischereigesetz)“, LGBl Nr 1/1948.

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

## Befunde

* **Verweigerung bis 14 (`karteVerweigert_unter_vierzehn`):** Nach § 30 lit a wird keine Fischerkarte an Personen bis
  zum vollendeten 14. Lebensjahr ausgestellt. **Lesart:** „bis zum vollendeten 14. Lebensjahr“ heißt, dass das
  Modell die Verweigerung für `alter < 14` ansetzt; wer das 14. Lebensjahr vollendet hat, ist nicht mehr erfasst.
  Der Wortlaut lässt offen, ob der Tag der Vollendung noch mitgemeint ist. Das ist eine Lesart, kein Befund aus dem
  Gesetz.
* **Unmündige 6 bis unter 14 mit Aufsicht (`unmuendigFischenGestattet`):** Nach § 27 Abs 2 kann ein
  Fischereiausübungsberechtigter (§ 27 Abs 1: Eigentümer, Pächter oder Bewirtschafter) das Fischen in dieser
  Altersspanne gestatten, und zwar unter Aufsicht einer volljährigen, zur Fischerei berechtigten Person. Ein bloßer
  Lizenznehmer kann nach dem Wortlaut nicht gestatten. Die Obergrenze trägt dieselbe Lesart wie oben.
* **Nicht modelliert:** Befreiung von der Fischerkartenpflicht für Menschen mit Behinderung (§ 27a Abs 1), Fischerprüfung
  (§ 28b) und Schonzeiten (§ 45).
-/

namespace AustrianLawLean.WrFischG

/-- § 27 Abs 2: Unmündigen von 6 bis unter 14 Jahren darf das Fischen unter Aufsicht gestattet werden (Lesart
der Obergrenze, siehe Dateikopf). `gestattet` (Tatsache): ein Fischereiausübungsberechtigter nach § 27 Abs 1 hat es
gestattet; `aufsicht` (Tatsache): volljährige, zur Fischerei berechtigte Aufsichtsperson. Ohne Voreinstellung. -/
def unmuendigFischenGestattet (alter : Nat) (gestattet aufsicht : Bool) : Bool :=
  decide (6 ≤ alter) && decide (alter < 14) && gestattet && aufsicht

/-- § 30 lit a: bis zum vollendeten 14. Lebensjahr wird keine Fischerkarte ausgestellt (Lesart, siehe Dateikopf). -/
def karteVerweigert (alter : Nat) : Bool :=
  decide (alter < 14)

/-- § 30 lit a: unter 14 wird verweigert. -/
theorem karteVerweigert_unter_vierzehn (alter : Nat) (h : alter < 14) :
    karteVerweigert alter = true := by
  simp [karteVerweigert, h]

/-- § 30 lit a: ab 14 wird nach dieser Vorschrift nicht verweigert. -/
theorem karteVerweigert_ab_vierzehn (alter : Nat) (h : 14 ≤ alter) :
    karteVerweigert alter = false := by
  have h3 : ¬ alter < 14 := by omega
  simp [karteVerweigert, h3]

/-- § 27 Abs 2: unter 6 Jahren ist das Gestatten nicht vorgesehen. -/
theorem unmuendigFischenGestattet_unter_sechs (alter : Nat) (g a : Bool) (h : alter < 6) :
    unmuendigFischenGestattet alter g a = false := by
  have h3 : ¬ 6 ≤ alter := by omega
  simp [unmuendigFischenGestattet, h3]

/-- § 27 Abs 2: von 6 bis unter 14, gestattet und unter Aufsicht, ist das Fischen gestattet (Lesart der Obergrenze). -/
theorem unmuendigFischenGestattet_sechs_bis_dreizehn (alter : Nat) (h1 : 6 ≤ alter) (h2 : alter < 14) :
    unmuendigFischenGestattet alter true true = true := by
  simp [unmuendigFischenGestattet, h1, h2]

/-- § 27 Abs 2: ab 14 greift die Gestattung nicht mehr (Lesart der Obergrenze). -/
theorem unmuendigFischenGestattet_ab_vierzehn (alter : Nat) (g a : Bool) (h : 14 ≤ alter) :
    unmuendigFischenGestattet alter g a = false := by
  have h3 : ¬ alter < 14 := by omega
  simp [unmuendigFischenGestattet, h3]

example : unmuendigFischenGestattet 10 true true = true := by decide
example : unmuendigFischenGestattet 10 true false = false := by decide
example : unmuendigFischenGestattet 10 false true = false := by decide
example : unmuendigFischenGestattet 5 true true = false := by decide
example : unmuendigFischenGestattet 14 true true = false := by decide
example : karteVerweigert 10 = true := by decide
example : karteVerweigert 14 = false := by decide

end AustrianLawLean.WrFischG
