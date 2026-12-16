import AustrianLawLean.ArbVG.Betriebsrat

/-!
# Betriebsrat: Größe (§ 50) und Freistellung (§ 117) für alle Eingaben

Fassung: wie `AustrianLawLean.ArbVG.Betriebsrat` (RIS, geltende Fassung am 10. Dezember 2026; ArbVG, Gesetzesnummer 10008329:
§ 50 `NOR40123089`, § 117 `NOR40123102`). Dieses Modul ändert keine Definition; es beweist, was dort nur an einzelnen Werten
(`mitgliederzahl_grenzen`, `freistellung_grenzen`) oder in Teilbereichen gezeigt ist.

Quellen (wörtlich, vom RIS): § 50 Abs 1 ArbVG: „In Betrieben (Arbeitnehmergruppen) mit mehr als hundert Arbeitnehmern erhöht sich für je weitere hundert
Arbeitnehmer, in Betrieben mit mehr als tausend Arbeitnehmern für je weitere vierhundert Arbeitnehmer die Zahl der Mitglieder des Betriebsrates um ein
Mitglied. Bruchteile von hundert bzw. vierhundert werden für voll gerechnet.“ § 117 Abs 1 ArbVG: „Auf Antrag des Betriebsrates sind in Betrieben mit mehr als 150
Arbeitnehmern ein, in Betrieben mit mehr als 700 Arbeitnehmern zwei und in Betrieben mit mehr als 3 000 Arbeitnehmern drei Mitglieder des Betriebsrates und für je
weitere dreitausend Arbeitnehmer ein weiteres Mitglied des Betriebsrates von der Arbeitsleistung unter Fortzahlung des Entgeltes freizustellen.“ § 117 Abs 2 ArbVG:
„In Betrieben, in denen getrennte Betriebsräte der Arbeiter und der Angestellten zu wählen sind, gelten die in Abs. 1 angeführten Zahlen für die betreffenden
Arbeitnehmergruppen.“

## Befunde

* **Die Mitgliederzahl wächst in Einerschritten** (`mitgliederzahl_schritt`): Ein Arbeitnehmer mehr erhöht sie um höchstens ein Mitglied und senkt sie nie.
* **Die genauen Sprungstellen** (`mitgliederzahl_sprung_gdw`): Der Betriebsrat bekommt bei `n + 1` Arbeitnehmern genau dann ein Mitglied mehr als bei `n`, wenn `n + 1` eine
  der Zahlen 5, 10, 20, 51 ist, oder bei 101 bis 1000 Arbeitnehmern von 101 an eine Hunderterstelle (101, 201, …, 901), oder von 1001 an alle 400 (1001, 1401, 1801, …).
  Das ist „Bruchteile für voll“ als Aussage über alle Zahlen, nicht nur an den Stellen von `mitgliederzahl_grenzen`.
* **Die Freistellung übersteigt nie die Mitglieder** (`freistellung_le_mitgliederzahl`): Für jede Arbeitnehmerzahl ist `freistellungMindestens` höchstens `mitgliederzahl`; das
  Modell verlangt also nie, mehr Mitglieder freizustellen, als der Betriebsrat hat. Die Freistellung beginnt genau über 150 Arbeitnehmern (`freistellung_pos_iff`) und ist
  monoton (`freistellung_mono`). Die Monotonie und die Schranke gelten unter der **Lesart** von `freistellungMindestens` (Bruchteile der weiteren dreitausend nicht gerechnet, im Gesetz nicht geregelt); der Beginn über 150 hängt davon nicht ab.
* **Getrennte Betriebsräte sind mit dem gemeinsamen nicht vergleichbar** (`freistellung_getrennt_unvergleichbar`): Zwei Gruppen zu je 100 Arbeitnehmern haben getrennt keine
  Freistellung, als ein Betrieb mit 200 Arbeitnehmern eine; zwei Gruppen zu je 151 haben getrennt zwei, als ein Betrieb mit 302 nur eine. Je Gruppe gilt aber die
  Monotonie (`freistellung_getrennt_mono`). Ebenso bei der Mitgliederzahl, **wenn § 50 Abs 1 je Arbeitnehmergruppe angewandt wird** (Anwendung; `mitgliederzahl_gruppen_unvergleichbar`):
  zwei Gruppen zu je 4 haben keinen Betriebsrat, 8 zusammen einen (ob so kleine Gruppen eigene Betriebsräte wählen, regeln §§ 40, 41 Abs 3, hier nicht modelliert); zwei Gruppen zu je 100 haben zusammen 8 Mitglieder, 200 zusammen nur 5.

## Nicht modelliert

Wie in `Betriebsrat`; insbesondere keine Rechtsprechung zur Berechnung der Bruchteile in § 117. Keine Aussage, ob die Aufteilung auf Gruppen im Einzelfall zulässig ist (§ 40, § 41 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ArbVG.Betriebsrat

/-- § 50 Abs 1: Ein Arbeitnehmer mehr erhöht die Mitgliederzahl um höchstens ein Mitglied und senkt sie nie. -/
theorem mitgliederzahl_schritt (n : Nat) :
    mitgliederzahl n ≤ mitgliederzahl (n + 1) ∧ mitgliederzahl (n + 1) ≤ mitgliederzahl n + 1 := by
  unfold mitgliederzahl
  repeat' split
  all_goals omega

/-- § 50 Abs 1, Sprungstellen: Bei `n + 1` Arbeitnehmern gibt es genau dann ein Mitglied mehr als bei `n`, wenn `n + 1` eine der Zahlen 5, 10, 20, 51 ist, oder
    wenn `100 ≤ n < 1000` und `(n + 1) % 100 = 1` (101, 201, …, 901), oder wenn `1000 ≤ n` und `(n + 1) % 400 = 201` (1001, 1401, …). -/
theorem mitgliederzahl_sprung_gdw (n : Nat) :
    mitgliederzahl (n + 1) = mitgliederzahl n + 1 ↔
      (n + 1 = 5 ∨ n + 1 = 10 ∨ n + 1 = 20 ∨ n + 1 = 51 ∨
       (100 ≤ n ∧ n < 1000 ∧ (n + 1) % 100 = 1) ∨ (1000 ≤ n ∧ (n + 1) % 400 = 201)) := by
  unfold mitgliederzahl
  repeat' split
  all_goals omega

/-- Zu `mitgliederzahl_sprung_gdw`: Von 100 auf 101 Arbeitnehmer steigt die Zahl von 4 auf 5, von 900 auf 901 von 12 auf 13, von 1000 auf 1001 von 13 auf 14, von 1400 auf 1401 von 14 auf 15;
    zwischen 901 und 1000 bleibt sie bei 13. -/
theorem mitgliederzahl_sprung_beispiele :
    mitgliederzahl 100 = 4 ∧ mitgliederzahl 101 = 5 ∧ mitgliederzahl 900 = 12 ∧ mitgliederzahl 901 = 13 ∧
    mitgliederzahl 1000 = 13 ∧ mitgliederzahl 1001 = 14 ∧ mitgliederzahl 1400 = 14 ∧ mitgliederzahl 1401 = 15 ∧
    mitgliederzahl 1000 = mitgliederzahl 901 := by
  decide

/-- § 117 Abs 1: Freistellung ist genau über 150 Arbeitnehmern vorgesehen (`freistellungMindestens`, Lesart ohne Bruchteile). -/
theorem freistellung_pos_iff (n : Nat) : 0 < freistellungMindestens n ↔ 150 < n := by
  unfold freistellungMindestens
  repeat' split
  all_goals omega

/-- § 117 Abs 1: Mehr Arbeitnehmer ergeben nie weniger Freistellungen. -/
theorem freistellung_mono {n m : Nat} (h : n ≤ m) : freistellungMindestens n ≤ freistellungMindestens m := by
  unfold freistellungMindestens
  repeat' split
  all_goals omega

/-- Zu `freistellung_mono`: von 701 auf 3000 bleibt es bei zwei, bei 3001 sind es drei. -/
example : freistellungMindestens 701 ≤ freistellungMindestens 3001 :=
  freistellung_mono (by decide)

/-- § 117 Abs 1 im Verhältnis zu § 50 Abs 1: Für jede Arbeitnehmerzahl sind höchstens so viele Mitglieder freizustellen, wie der Betriebsrat Mitglieder hat
    (`freistellungMindestens n ≤ mitgliederzahl n`). Eigenschaft des Modells (Lesart ohne Bruchteile in § 117); das Gesetz sagt es nicht ausdrücklich. -/
theorem freistellung_le_mitgliederzahl (n : Nat) : freistellungMindestens n ≤ mitgliederzahl n := by
  unfold freistellungMindestens mitgliederzahl
  repeat' split
  all_goals omega

/-- Zu `freistellung_le_mitgliederzahl`: bei 151 Arbeitnehmern eine Freistellung bei fünf Mitgliedern; bei 701 zwei bei elf; bei 3001 drei bei 19. Ab fünf Arbeitnehmern ist die Schranke nie scharf (bei weniger als fünf sind beide Seiten 0). -/
theorem freistellung_le_mitgliederzahl_beispiele :
    freistellungMindestens 151 = 1 ∧ mitgliederzahl 151 = 5 ∧ freistellungMindestens 701 = 2 ∧ mitgliederzahl 701 = 11 ∧
    freistellungMindestens 3001 = 3 ∧ mitgliederzahl 3001 = 19 := by
  decide

/-- § 117 Abs 2: Mehr Arbeitnehmer in einer Gruppe ergeben nie weniger Freistellungen insgesamt. -/
theorem freistellung_getrennt_mono {a a' b b' : Nat} (ha : a ≤ a') (hb : b ≤ b') :
    freistellungGetrennt a b ≤ freistellungGetrennt a' b' := by
  unfold freistellungGetrennt
  have h1 := freistellung_mono ha
  have h2 := freistellung_mono hb
  omega

/-- § 117 Abs 2 gegen Abs 1: Getrennte Betriebsräte können mehr, aber auch weniger Freistellungen ergeben als ein gemeinsamer für dieselbe Gesamtzahl. -/
theorem freistellung_getrennt_unvergleichbar :
    (∃ a b, freistellungGetrennt a b < freistellungMindestens (a + b)) ∧
    (∃ a b, freistellungMindestens (a + b) < freistellungGetrennt a b) :=
  ⟨⟨100, 100, by decide⟩, ⟨151, 151, by decide⟩⟩

/-- Zu `freistellung_getrennt_unvergleichbar`, mit den Zahlen: 100 + 100: getrennt 0, gemeinsam (200) 1; 151 + 151: getrennt 2, gemeinsam (302) 1. -/
example :
    freistellungGetrennt 100 100 = 0 ∧ freistellungMindestens 200 = 1 ∧
    freistellungGetrennt 151 151 = 2 ∧ freistellungMindestens 302 = 1 := by
  decide

/-- **Anwendung** von § 50 Abs 1 je Arbeitnehmergruppe („Betrieben (Arbeitnehmergruppen)“): Die Mitgliederzahlen zweier Gruppen zusammen können kleiner
    oder größer sein als die des Betriebs mit der Gesamtzahl. -/
theorem mitgliederzahl_gruppen_unvergleichbar :
    (∃ a b, mitgliederzahl a + mitgliederzahl b < mitgliederzahl (a + b)) ∧
    (∃ a b, mitgliederzahl (a + b) < mitgliederzahl a + mitgliederzahl b) :=
  ⟨⟨4, 4, by decide⟩, ⟨100, 100, by decide⟩⟩

/-- Zu `mitgliederzahl_gruppen_unvergleichbar`: 4 + 4: 0 gegen 1; 100 + 100: 8 gegen 5. -/
example :
    mitgliederzahl 4 + mitgliederzahl 4 = 0 ∧ mitgliederzahl 8 = 1 ∧
    mitgliederzahl 100 + mitgliederzahl 100 = 8 ∧ mitgliederzahl 200 = 5 := by
  decide

end AustrianLawLean.ArbVG.Betriebsrat
