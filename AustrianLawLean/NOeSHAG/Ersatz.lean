/-!
# Niederösterreich: Kostenersatz und Ersatzansprüche Dritter (§§ 31 bis 35 NÖ SAG)

Fassung: RIS, Stand 15. Dezember 2026, CC BY 4.0. NÖ Sozialhilfe-Ausführungsgesetz (NÖ SAG, Gesetzesnummer
20001239, LGBl. Nr. 70/2019, zuletzt geändert durch LGBl. Nr. 3/2026, Fassung ab 6. Jänner 2026). Dokumentnummern:
§ 31 `LNO40042712`, § 32 `LNO40042713`, § 33 `LNO40042714`, § 34 `LNO40042715`, § 35 `LNO40042716`.

Zitate (wörtlich, Auszüge):
* **§ 31 Abs 1:** „Für Leistungen der Sozialhilfe, die auf Grund eines Rechtsanspruches geleistet wurden, ist Ersatz
  zu leisten: 1. von der leistungsempfangenden Person oder deren Erben (§§ 32 und § 37), 2. von Personen, denen der
  Hilfeempfänger Vermögen geschenkt oder sonst ohne entsprechende Gegenleistung übertragen hat (§ 33), 3. von
  Personen aufgrund vertraglicher Verpflichtung (§ 34), 4. […]“
* **§ 32 Abs 1:** „Die Person, der Sozialhilfeleistungen gewährt worden sind, ist zum Ersatz der dafür
  aufgewendeten Kosten verpflichtet, wenn und insoweit 1. sie nachträglich zu einem verwertbaren Vermögen (§ 7
  Abs. 2 und 3) gelangt, es sei denn, dieses wurde durch eigene Erwerbstätigkeit erwirtschaftet, 2. nachträglich
  bekannt wird, dass sie zur Zeit der Leistung verwertbares Vermögen hatte, 3. im Fall des § 7 Abs. 2 und 3 die
  Verwertung von Vermögen nachträglich möglich und zumutbar wird.“
* **§ 32 Abs 2:** „Von der Ersatzpflicht nach Abs. 1 sind Kosten für Leistungen bei Schwangerschaft und Entbindung
  nach § 18 ausgenommen.“
* **§ 32 Abs 3:** „Die Erben haften jedoch für den Ersatz der Kosten der Sozialhilfe nur bis zur Höhe des Wertes des
  Nachlasses.“
* **§ 33 Abs 1:** „Hat ein Hilfeempfänger innerhalb des letzten Jahres vor Beginn der Hilfeleistung, während oder
  drei Jahre nach der Hilfeleistung Vermögen verschenkt oder sonst ohne entsprechende Gegenleistung an andere
  Personen übertragen, so ist der Geschenknehmer (Erwerber) zum Kostenersatz verpflichtet.“
* **§ 33 Abs 2:** „Die Ersatzpflicht ist mit der Höhe des Geschenkwertes (Wert des ohne entsprechende Gegenleistung
  übernommenen Vermögens) begrenzt.“
* **§ 35 Abs 1:** „Ersatzansprüche nach diesem Abschnitt können nicht mehr geltend gemacht werden, wenn seit dem
  Ablauf des Kalenderjahres, in dem Sozialhilfeleistungen in Anspruch genommen wurden, mehr als drei Jahre
  verstrichen sind.“
* **§ 35 Abs 2:** „Ersatzansprüche für Sozialhilfeleistungen, die grundbücherlich sichergestellt sind, unterliegen
  nicht der Verjährung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (15. 12. 2026, RIS): `judikatur "Sozialhilfe Kostenersatz Verjährung" --gericht Vwgh` (0 Treffer), `judikatur "Sozialhilfe Ersatzanspruch Erben" --gericht Justiz` (0 Treffer), `judikatur "Sozialhilfe Kostenersatz Erben Nachlass" --gericht Lvwg` (0 Treffer), `judikatur "Sozialhilfe" --gericht Vwgh` (72 Treffer, davon 10 gezeigt). Unter den gezeigten Treffern ist ein Rechtssatz zum Kostenersatz, der die Ländervereinbarung über den Kostenersatz in Angelegenheiten der Sozialhilfe betrifft (VwGH Ra 2019/10/0085, ECLI:AT:VWGH:2021:RA2019100085.L01). Er betrifft den Kostenausgleich zwischen den Ländern und nicht die Fristen oder Ausnahmen dieses Gesetzes; er ist deshalb kein Rechtssatz zu den hier modellierten Regeln.
Die Regeln selbst sind Wortlaut; eine Auslegung ist hier nicht behauptet.

## Befunde

* **Dreijahresfrist für alle Ersatzansprüche des Abschnitts (`frist_drei_jahre_grenze`):** § 35 Abs 1 gilt für
  Ersatzansprüche „nach diesem Abschnitt“, also auch gegenüber den Erben (§ 32) und dem Geschenknehmer (§ 33). Die
  Frist endet nach drei Jahren ab dem Ablauf des Kalenderjahres der Hilfe, mit einer Grenze auf beiden Seiten.
* **Grundbuch ohne Verjährung (`grundbuch_ohne_verjaehrung`):** Grundbücherlich sichergestellte Ansprüche unterliegen
  nach § 35 Abs 2 nicht der Verjährung.
* **Geschenke im Fenster (`geschenk_grenze`):** Ein Geschenk binnen eines Jahres vor Beginn, während oder bis zu
  drei Jahre nach der Hilfe fällt in das Fenster des § 33 Abs 1 (monatsgenau gezählt). Ob daraus eine Ersatzpflicht
  folgt, hängt zusätzlich vom Ausschluss des § 33 Abs 1 Satz 2 (Vermögen nach § 7 Abs 2 Z 4 von der Verwertung
  ausgenommen) und vom Rechtsanspruch nach § 31 Abs 1 ab; beides ist nicht als Satz bewiesen.
* **Geschenkwert als Obergrenze (`geschenkersatz_le`):** Der Geschenknehmer haftet höchstens bis zum Geschenkwert.
* **Erben nur bis zum Nachlass (`erbenhaftung_min`):** Die Erben haften höchstens bis zum Nachlasswert und höchstens
  bis zur Höhe der Kosten.

**Annahmen:** Die Fristen werden jahresgenau gezählt; „mehr als drei Jahre verstrichen“ bedeutet, dass die
Geltendmachung im dritten Jahr nach dem Hilfejahr noch zulässig ist (Lesart, wie im Burgenland). Das Geschenkfenster
wird monatsgenau gezählt (Lesart): Die Monate sind fortlaufende Nummern; das Fenster reicht von zwölf Monaten vor
dem ersten Monat der Hilfe bis zu 36 Monaten nach dem letzten Monat der Hilfe. Ob ein Vermögen nach § 7 Abs 2 Z 4 von
der Verwertung ausgenommen war (§ 33 Abs 1 Satz 2), ist eine Tatsache, deren Inhalt nicht modelliert ist.

## Nicht modelliert

* Die Wertung in § 34 Abs 2 (sittlich nicht gerechtfertigt) und die Härte- und Zumutbarkeitsregeln (§ 35 Abs 3, § 32
  mit dem Wort „zumutbar“), die eine Geltendmachung ausschließen können, auch wenn Fristen laufen.
* Der Inhalt von § 7 (Vermögensbegriff, verwertbares Vermögen, Ausnahmen); sie gehen nur als Tatsachen ein.
* Die Rückerstattungsansprüche wegen unrechtmäßigen Bezuges (§ 35 Abs 4): sie bleiben von der Frist und von § 32
  Abs 1 unberührt und sind hier nicht modelliert.
* Der Übergang von Rechtsansprüchen (§ 36), der Ersatz bei rückwirkender Zuerkennung (§ 37), die Ersatzansprüche
  Dritter (§ 38) und die Verordnung nach § 35 Abs 5 über anrechenfreie Einkommen und Vermögen.
* Hemmung und Unterbrechung der Frist (§ 35 Abs 1 Satz 2 verweist auf § 1497 ABGB), nicht ausgeführt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeSHAG.Ersatz

/-- § 35 Abs 1: Dreijahresfrist für Ersatzansprüche nach dem 6. Abschnitt. Jahresgenau: `jahrHilfe` ist das
    Jahr der Hilfe, `jahrGeltend` das Jahr der Geltendmachung. Lesart: Im dritten Jahr nach dem Hilfejahr ist
    die Geltendmachung noch rechtzeitig. -/
def dreijahresfristOffen (jahrHilfe jahrGeltend : Nat) : Bool :=
  decide (jahrGeltend ≤ jahrHilfe + 3)

/-- § 35 Abs 1 und Abs 2: Kann der Ersatzanspruch noch geltend gemacht werden? Grundbücherlich gesicherte
    Ansprüche unterliegen der Frist nicht. Die Frist gilt für alle Ersatzansprüche des Abschnitts, also auch
    gegenüber den Erben (§ 32), dem Geschenknehmer (§ 33) und vertraglich Verpflichteten (§ 34). -/
def nochGeltendZuMachen (grundbuch : Bool) (jahrHilfe jahrGeltend : Nat) : Bool :=
  grundbuch || dreijahresfristOffen jahrHilfe jahrGeltend

/-- § 33 Abs 1: Das Geschenk fällt in das Fenster, wenn sein Monat nicht früher als zwölf Monate vor dem ersten Monat
    der Hilfe (`beginn`) und zugleich nicht später als 36 Monate nach dem letzten Monat der Hilfe (`ende`) liegt.
    Monate sind fortlaufende Nummern; Lesart: monatsgenau. -/
def geschenkfristOffen (beginn ende monat : Nat) : Bool :=
  decide (beginn ≤ monat + 12 ∧ monat ≤ ende + 36)

/-- § 33 Abs 2: Die Ersatzpflicht des Geschenknehmers ist mit dem Geschenkwert begrenzt. -/
def geschenkersatz (geschenkwert kosten : Nat) : Nat :=
  min geschenkwert kosten

/-- § 32 Abs 3: Die Erben haften nur bis zum Wert des Nachlasses, höchstens bis zur Höhe der Kosten. -/
def erbenhaftung (nachlass kosten : Nat) : Nat :=
  min nachlass kosten

/-- § 32 Abs 1 und Abs 2 sowie § 31 Abs 1: Grund für den Ersatz durch die leistungsempfangende Person.
    `rechtsanspruch` (§ 31 Abs 1), `schwangerschaft` (§ 32 Abs 2, Leistung nach § 18), `z1` bis `z3` (§ 32 Abs 1
    Z 1 bis 3, Tatsachen), `erwerbstaetig` (Vermögen durch eigene Erwerbstätigkeit erwirtschaftet, nur für Z 1). -/
def ersatzgrund (rechtsanspruch schwangerschaft z1 z2 z3 erwerbstaetig : Bool) : Bool :=
  rechtsanspruch && !schwangerschaft && ((z1 && !erwerbstaetig) || z2 || z3)

/-! ## Beispiele und Sätze -/

/-- § 35 Abs 1: Dreijahresfrist, Grenze beidseitig. Hilfe 2020: im Jahr 2023 noch rechtzeitig, im Jahr 2024 nicht. -/
theorem frist_drei_jahre_grenze :
    nochGeltendZuMachen false 2020 2023 = true ∧
    nochGeltendZuMachen false 2020 2024 = false := by
  decide

/-- § 35 Abs 2: Grundbücherlich gesicherte Ansprüche unterliegen keiner Frist. Beispiel: Hilfe 2010, Geltend-
    machung 2030. -/
theorem grundbuch_ohne_verjaehrung (j k : Nat) : nochGeltendZuMachen true j k = true := by
  simp [nochGeltendZuMachen]

example : nochGeltendZuMachen true 2010 2030 = true := by decide

/-- § 33 Abs 1: Fenster von zwölf Monaten vor dem Beginn bis 36 Monate nach dem Ende der Hilfe. Beispiel:
    Hilfe von Monat 100 bis 110. Monat 88 (zwölf Monate vor dem Beginn) liegt noch im Fenster, Monat 87 nicht;
    Monat 146 (36 Monate nach dem Ende) liegt noch im Fenster, Monat 147 nicht. -/
theorem geschenk_grenze :
    geschenkfristOffen 100 110 88 = true ∧ geschenkfristOffen 100 110 87 = false ∧
    geschenkfristOffen 100 110 146 = true ∧ geschenkfristOffen 100 110 147 = false := by
  decide

/-- Beispiel: Ein Geschenk im Monat der Hilfe selbst (während der Hilfe) ist im Fenster. -/
example : geschenkfristOffen 100 110 105 = true := by decide

/-- Beispiel: Geschenkwert 6 000 €, Kosten 4 000 €: der Geschenknehmer haftet bis zu den Kosten, 4 000 €. -/
example : geschenkersatz 600000 400000 = 400000 := by decide

/-- Beispiel: Nachlass 3 000 €, Kosten 5 000 €: die Erben haften bis 3 000 €. -/
example : erbenhaftung 300000 500000 = 300000 := by decide

/-- Beispiel: Nachlass 8 000 €, Kosten 5 000 €: die Erben haften bis zu den Kosten, 5 000 €. -/
example : erbenhaftung 800000 500000 = 500000 := by decide

/-- § 32 Abs 1 Z 2 und Z 3: Nachträglich bekanntes Vermögen (Z 2) oder nachträglich mögliche Verwertung (Z 3) löst den
    Ersatz aus, auch ohne Z 1. Beispiel mit Rechtsanspruch und ohne Schwangerschaft. -/
example : ersatzgrund true false false true false false = true ∧
    ersatzgrund true false false false true false = true := by
  decide

/-- § 33 Abs 2: Der Geschenknehmer haftet höchstens bis zum Geschenkwert. -/
theorem geschenkersatz_le (w k : Nat) : geschenkersatz w k ≤ w ∧ geschenkersatz w k ≤ k := by
  unfold geschenkersatz
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- Beispiel: Geschenkwert 4 000 €, Kosten 6 000 €: der Geschenknehmer haftet bis 4 000 € (400 000 Cent). -/
example : geschenkersatz 400000 600000 = 400000 := by decide

/-- § 32 Abs 3: Die Erben haften höchstens bis zum Nachlasswert und höchstens bis zur Höhe der Kosten. -/
theorem erbenhaftung_min (nachlass kosten : Nat) :
    erbenhaftung nachlass kosten ≤ nachlass ∧ erbenhaftung nachlass kosten ≤ kosten := by
  unfold erbenhaftung
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- § 32 Abs 2: Kosten für Leistungen bei Schwangerschaft und Entbindung (§ 18) sind ausgenommen. -/
theorem schwangerschaft_ausgenommen (z1 z2 z3 e : Bool) :
    ersatzgrund true true z1 z2 z3 e = false := by
  simp [ersatzgrund]

/-- Beispiel: Vermögen aus einer späteren Erbschaft (Z 1, nicht durch Erwerbstätigkeit erwirtschaftet) löst den
    Ersatz aus; dasselbe Vermögen aus eigener Erwerbstätigkeit nicht. -/
example : ersatzgrund true false true false false false = true ∧
    ersatzgrund true false true false false true = false := by
  decide

/-- Beispiel: Ohne Rechtsanspruch (§ 31 Abs 1) gibt es keinen Ersatz nach diesem Grund. -/
example : ersatzgrund false false true true true false = false := by decide

end AustrianLawLean.NOeSHAG.Ersatz
