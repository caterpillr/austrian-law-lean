import AustrianLawLean.FSVG.Beitrag

/-!
# Beitrag in der Pensionsversicherung nach dem FSVG (§ 8): die Sätze für alle Beitragsgrundlagen

Fassung: wie `AustrianLawLean.FSVG.Beitrag` (RIS, geltende Fassung am 13. Dezember 2026; § 8 bis 31. Dezember 2026 `NOR40060190`,
§ 8 ab 1. Jänner 2027 `NOR40280819`; § 27 Abs 6 GSVG nach `GSVG.Beitrag`). Dieses Modul ändert keine Definition von `Beitrag`;
es beweist für jede Beitragsgrundlage, was dort laut Befund nur am Beispiel (`dreiteilung_zwei_cent`) oder als schwache Ungleichung
(`abs6_2027_mindestens_gsvg`) steht. Kein neues Zitat des Gesetzestextes, keine Rechtsprechung; Wortlaut und Rechtsprechung stehen im Kopf von `Beitrag`.

Alle Sätze gelten unter den Annahmen von `Beitrag`: Beträge in Cent, jeder Beitragsteil für sich auf Cent abgerundet (Lesart; der
Normtext regelt die Rundung nicht).

## Befunde

* **Dreiteilung ab 2027: höchstens zwei Cent Verlust, und die Grenze wird erreicht** (`dreiteilung_nie_mehr`, `dreiteilung_hoechstens_zwei_cent`,
  `dreiteilung_zwei_cent_erreicht`): In den Fällen des § 27 Abs 6 GSVG (Eingabe `abs6`, ohne Pflegefall) ergeben die drei auf Cent
  abgerundeten Teile (Versicherte, Pensionsversicherung, Bund) für jede Beitragsgrundlage nie mehr als der abgerundete Gesamtbeitrag
  von 22,8 % und höchstens zwei Cent weniger. Das schließt die Lücke, die `Beitrag` offen lässt (dort steht nur das Beispiel `dreiteilung_zwei_cent`).
  Bei der Zweiteilung ist es höchstens ein Cent (`teile_hoechstens_ein_cent_weniger` in `Beitrag`).
* **Der Anteil der Person samt Pensionsversicherung bleibt bei 20 %** (`abs6_person_und_pv`): Versicherte und Pensionsversicherung zusammen
  ergeben nie mehr als der abgerundete Beitrag von 20 % und höchstens einen Cent weniger; der Bund zahlt im Modell in den Fällen des § 27 Abs 6 GSVG dasselbe wie sonst (`abs6_bund_unveraendert`, **Lesart**: der Wortlaut ordnet die Maßgabe nur für den Anteil der Person an, ausdrücklich gesagt ist es für den Bund nicht; ausgewiesen, Entfaltung von `teile2027`).
* **Abstand zum GSVG ab 2027, auf einen Cent eingeschlossen** (`abs6_abstand_person`, `abs6_abstand_pv`): In den Fällen des § 27 Abs 6 GSVG zahlt die Person nach dem FSVG
  (11,01 %) gegenüber dem GSVG (10,18 %) für jede Beitragsgrundlage `bgl` mindestens `bgl · 83 / 10000` und höchstens einen Cent mehr
  als diese abgerundeten 0,83 Prozentpunkte (die Differenz zweier abgerundeter Beträge). Beide Enden werden erreicht
  (`abs6_abstand_person_erreicht`, `abs6_abstand_pv_erreicht`). Die Pensionsversicherung zahlt nach dem FSVG (8,99 %) gegenüber dem GSVG (8,32 %) entsprechend `bgl · 67 / 10000` bis ein Cent mehr (8,99 − 8,32 = 0,67).
  Beide Abstände zusammen sind 1,5 Prozentpunkte (0,83 + 0,67), so viel wie der Unterschied der Anteile von 20 % und 18,5 %; das ist eine Rechnung der Prozentsätze, kein Satz des Moduls.
* **Ohne die Fälle des § 27 Abs 6 GSVG bleibt es bei der Fassung bis 2026** (`ohne_abs6_wie_2026`, ausgewiesen als Entfaltung von `teile2027`): Für jede Beitragsgrundlage, mit oder ohne Pflegefall (Eingabe `abs6`).
* **Pflegefall: § 27 Abs 6 GSVG ist im Modell unerheblich** (`pflege_abs6_unerheblich`, ausgewiesen: Der Pflegefall geht in `teile2027` vor; **Lesart**, der Wortlaut sagt zum Zusammentreffen nichts): Trägt der Bund nach § 33 Abs 9 GSVG den ganzen Beitrag, ist es für jede Beitragsgrundlage gleich, ob die Fälle des § 27 Abs 6 GSVG vorliegen.
* **Jeder Teil ist monoton in der Beitragsgrundlage** (`teile2027_mono`): Eine höhere Beitragsgrundlage macht keinen der drei Teile kleiner (alle Fälle).

## Nicht modelliert

Was in `Beitrag` nicht modelliert ist (Beitragsgrundlage selbst, Fälligkeit, Verzugszinsen, § 27 Abs 6 GSVG vor 2027), bleibt es. Die Sätze beweisen Eigenschaften des Modells, keine Auslegung durch Gerichte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 FSVG ab 1. Jänner 2027, § 27 Abs 6 GSVG (Allaussagen zu `FSVG/Beitrag.lean`) | `dreiteilung_hoechstens_zwei_cent`, `abs6_abstand_person`, `teile2027_mono`

namespace AustrianLawLean.FSVG.BeitragAllaussagen

open AustrianLawLean.FSVG.Beitrag

/-- § 8 FSVG ab 2027 (Fälle des § 27 Abs 6 GSVG, ohne Pflegefall): Die drei abgerundeten Teile ergeben nie mehr als der abgerundete Gesamtbeitrag
    (für jede Beitragsgrundlage). -/
theorem dreiteilung_nie_mehr (bgl : Nat) :
    (teile2027 false true bgl).versicherte + (teile2027 false true bgl).pensionsversicherung + (teile2027 false true bgl).bund
      ≤ beitrag bgl pvGesamt := by
  simp only [teile2027, Bool.false_eq_true, ↓reduceIte, beitrag, GSVG.Beitrag.beitrag, ASVG.Beitragsgrundlage.beitrag, pvGesamt, pvBund]
  omega

/-- Wie `dreiteilung_nie_mehr`: Der abgerundete Gesamtbeitrag ist höchstens zwei Cent höher als die Summe der drei abgerundeten Teile. -/
theorem dreiteilung_hoechstens_zwei_cent (bgl : Nat) :
    beitrag bgl pvGesamt ≤
      (teile2027 false true bgl).versicherte + (teile2027 false true bgl).pensionsversicherung + (teile2027 false true bgl).bund + 2 := by
  simp only [teile2027, Bool.false_eq_true, ↓reduceIte, beitrag, GSVG.Beitrag.beitrag, ASVG.Beitragsgrundlage.beitrag, pvGesamt, pvBund]
  omega

/-- Die Grenze von `dreiteilung_hoechstens_zwei_cent` ist scharf: Es gibt eine Beitragsgrundlage mit genau zwei Cent Unterschied (0,71 Euro) und
    eine ohne jeden Unterschied (100 Euro). -/
theorem dreiteilung_zwei_cent_erreicht :
    (∃ bgl, beitrag bgl pvGesamt =
      (teile2027 false true bgl).versicherte + (teile2027 false true bgl).pensionsversicherung + (teile2027 false true bgl).bund + 2) ∧
    (∃ bgl, beitrag bgl pvGesamt =
      (teile2027 false true bgl).versicherte + (teile2027 false true bgl).pensionsversicherung + (teile2027 false true bgl).bund) :=
  ⟨⟨71, by decide⟩, ⟨10000, by decide⟩⟩

/-- Beispiel zu `dreiteilung_hoechstens_zwei_cent`: auf 8 085,00 Euro (Höchstbeitragsgrundlage 2026) ergibt der Gesamtbeitrag 1 843,38 Euro,
    die drei Teile 890,15, 726,84 und 226,38 Euro (zusammen 1 843,37 Euro, ein Cent weniger). -/
example : beitrag GSVG.Beitragsgrundlage.hbgMonat2026 pvGesamt = 184338 ∧
    (teile2027 false true GSVG.Beitragsgrundlage.hbgMonat2026).versicherte +
      (teile2027 false true GSVG.Beitragsgrundlage.hbgMonat2026).pensionsversicherung +
      (teile2027 false true GSVG.Beitragsgrundlage.hbgMonat2026).bund = 184337 := by decide

/-- § 8 Satz 4: Versicherte und Pensionsversicherung zusammen ergeben nie mehr als der abgerundete Beitrag von 20 % und höchstens einen Cent weniger. -/
theorem abs6_person_und_pv (bgl : Nat) :
    (teile2027 false true bgl).versicherte + (teile2027 false true bgl).pensionsversicherung ≤ beitrag bgl pvVersicherte ∧
    beitrag bgl pvVersicherte ≤ (teile2027 false true bgl).versicherte + (teile2027 false true bgl).pensionsversicherung + 1 := by
  simp only [teile2027, Bool.false_eq_true, ↓reduceIte, beitrag, GSVG.Beitrag.beitrag, ASVG.Beitragsgrundlage.beitrag, pvVersicherte]
  omega

/-- Ausgewiesen (Entfaltung von `teile2027`): Der Anteil des Bundes ist in den Fällen des § 27 Abs 6 GSVG derselbe wie sonst (Lesart von `teile2027`: die Maßgabe betrifft nur den Anteil der Person). -/
theorem abs6_bund_unveraendert (bgl : Nat) :
    (teile2027 false true bgl).bund = (teile2027 false false bgl).bund := by
  simp [teile2027]

/-- Ausgewiesen (Entfaltung von `teile2027`): Außerhalb der Fälle des § 27 Abs 6 GSVG ändert die Fassung ab 2027 nichts: Für jede Beitragsgrundlage und mit oder ohne Pflegefall ergibt
    `teile2027` mit `abs6 = false` dasselbe wie `teile2026` (11,01 % und 8,99 % gelten nur für die Fälle des § 27 Abs 6 GSVG). -/
theorem ohne_abs6_wie_2026 (pflege : Bool) (bgl : Nat) : teile2027 pflege false bgl = teile2026 pflege bgl := by
  cases pflege <;> simp [teile2027, teile2026]

/-- Beispiel zu `ohne_abs6_wie_2026`: auf 8 085,00 Euro 1 617,00 Euro Versicherte und 226,38 Euro Bund in beiden Fassungen. -/
example : teile2027 false false GSVG.Beitragsgrundlage.hbgMonat2026 = ⟨161700, 0, 22638⟩ ∧
    teile2026 false GSVG.Beitragsgrundlage.hbgMonat2026 = ⟨161700, 0, 22638⟩ := by decide

/-- Zahlenbeispiel zu `abs6_bund_unveraendert` und `abs6_person_und_pv`: auf 8 085,00 Euro 226,38 Euro Bund in beiden Fällen, Person und Pensionsversicherung
    zusammen 1 617,00 Euro (890,15 + 726,84 = 1 616,99, ein Cent weniger als 20 %). -/
example : (teile2027 false true GSVG.Beitragsgrundlage.hbgMonat2026).bund = 22638 ∧
    (teile2027 false false GSVG.Beitragsgrundlage.hbgMonat2026).bund = 22638 ∧
    beitrag GSVG.Beitragsgrundlage.hbgMonat2026 pvVersicherte = 161700 := by decide

/-- § 8 Satz 4 FSVG gegenüber § 27 Abs 6 GSVG: Der Mehrbetrag der Person (11,01 % statt 10,18 %) liegt für jede Beitragsgrundlage zwischen
    `bgl · 83 / 10000` und diesem Wert plus einem Cent. -/
theorem abs6_abstand_person (bgl : Nat) :
    bgl * 83 / 10000 ≤ (teile2027 false true bgl).versicherte - (GSVG.Beitrag.pvPerson2027 true bgl).selbst ∧
    (teile2027 false true bgl).versicherte - (GSVG.Beitrag.pvPerson2027 true bgl).selbst ≤ bgl * 83 / 10000 + 1 := by
  simp only [teile2027, GSVG.Beitrag.pvPerson2027, Bool.false_eq_true, ↓reduceIte, beitrag, GSVG.Beitrag.beitrag,
    ASVG.Beitragsgrundlage.beitrag]
  omega

/-- Beide Enden von `abs6_abstand_person` werden erreicht: bei 100 Cent Beitragsgrundlage zahlt die Person 11 statt 10 Cent (Unterschied 1 Cent, obwohl
    `100 · 83 / 10000 = 0`), bei 10 000 Cent genau 83 Cent mehr. -/
theorem abs6_abstand_person_erreicht :
    (teile2027 false true 100).versicherte - (GSVG.Beitrag.pvPerson2027 true 100).selbst = 100 * 83 / 10000 + 1 ∧
    (teile2027 false true 10000).versicherte - (GSVG.Beitrag.pvPerson2027 true 10000).selbst = 10000 * 83 / 10000 := by decide

/-- § 8 Satz 4 FSVG gegenüber § 27 Abs 6 GSVG: Die Pensionsversicherung zahlt für die Person (8,99 % statt 8,32 %) für jede Beitragsgrundlage zwischen
    `bgl · 67 / 10000` und diesem Wert plus einem Cent mehr. -/
theorem abs6_abstand_pv (bgl : Nat) :
    bgl * 67 / 10000 ≤ (teile2027 false true bgl).pensionsversicherung - (GSVG.Beitrag.pvPerson2027 true bgl).ausMitteln ∧
    (teile2027 false true bgl).pensionsversicherung - (GSVG.Beitrag.pvPerson2027 true bgl).ausMitteln ≤ bgl * 67 / 10000 + 1 := by
  simp only [teile2027, GSVG.Beitrag.pvPerson2027, Bool.false_eq_true, ↓reduceIte, beitrag, GSVG.Beitrag.beitrag,
    ASVG.Beitragsgrundlage.beitrag]
  omega

/-- Beide Enden von `abs6_abstand_pv` werden erreicht: bei 120 Cent Beitragsgrundlage zahlt die Pensionsversicherung 10 statt 9 Cent mehr
    (`120 · 67 / 10000 = 0`, also einen Cent über der unteren Schranke), bei 0 Cent genau die untere Schranke. -/
theorem abs6_abstand_pv_erreicht :
    (∃ bgl, (teile2027 false true bgl).pensionsversicherung - (GSVG.Beitrag.pvPerson2027 true bgl).ausMitteln = bgl * 67 / 10000 + 1) ∧
    (∃ bgl, (teile2027 false true bgl).pensionsversicherung - (GSVG.Beitrag.pvPerson2027 true bgl).ausMitteln = bgl * 67 / 10000) :=
  ⟨⟨120, by decide⟩, ⟨0, by decide⟩⟩

/-- Ausgewiesen (Entfaltung von `teile2027`, Lesart: der Pflegefall geht vor): § 8 Satz 3 FSVG (Anwendung von § 33 Abs 9 GSVG) ab 2027: Im Pflegefall zahlt der Bund den ganzen Beitrag, gleich ob die Fälle des § 27 Abs 6 GSVG vorliegen. -/
theorem pflege_abs6_unerheblich (bgl : Nat) : teile2027 true true bgl = teile2027 true false bgl := by
  simp [teile2027]

/-- Beispiel zu `pflege_abs6_unerheblich`: auf 8 085,00 Euro trägt der Bund in beiden Fällen 1 843,38 Euro. -/
example : teile2027 true true GSVG.Beitragsgrundlage.hbgMonat2026 = ⟨0, 0, 184338⟩ ∧
    teile2027 true false GSVG.Beitragsgrundlage.hbgMonat2026 = ⟨0, 0, 184338⟩ := by decide

/-- Jeder der drei Teile nach `teile2027` ist monoton in der Beitragsgrundlage (alle Fälle der Eingaben `pflegeAbs9` und `abs6`). -/
theorem teile2027_mono (pflege abs6 : Bool) (a b : Nat) (h : a ≤ b) :
    (teile2027 pflege abs6 a).versicherte ≤ (teile2027 pflege abs6 b).versicherte ∧
    (teile2027 pflege abs6 a).pensionsversicherung ≤ (teile2027 pflege abs6 b).pensionsversicherung ∧
    (teile2027 pflege abs6 a).bund ≤ (teile2027 pflege abs6 b).bund := by
  have key : ∀ p, a * p / 10000 ≤ b * p / 10000 := fun p =>
    Nat.div_le_div_right (Nat.mul_le_mul_right p h)
  cases pflege <;> cases abs6 <;>
    simp only [teile2027, Bool.false_eq_true, ↓reduceIte, beitrag, GSVG.Beitrag.beitrag, ASVG.Beitragsgrundlage.beitrag,
      pvGesamt, pvBund, pvVersicherte] <;>
    refine ⟨?_, ?_, ?_⟩ <;> first | exact key _ | exact Nat.le_refl _

/-- Beispiel zu `teile2027_mono`: von 8 085,00 auf 8 085,01 Euro wächst kein Teil kleiner. -/
example : (teile2027 false true 808500).versicherte ≤ (teile2027 false true 808501).versicherte ∧
    (teile2027 false true 808500).pensionsversicherung ≤ (teile2027 false true 808501).pensionsversicherung ∧
    (teile2027 false true 808500).bund ≤ (teile2027 false true 808501).bund := by decide

end AustrianLawLean.FSVG.BeitragAllaussagen
