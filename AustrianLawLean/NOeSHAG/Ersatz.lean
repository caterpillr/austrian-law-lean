import AustrianLawLean.Grundlagen.Wertung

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

## Geltungsbeginn

Das NÖ SAG gilt seit 1. Jänner 2020. Für Kostenersatz zu Leistungen für die Zeit davor ist nach § 50 Abs 4 (`LNO40042734`) das NÖ
Mindestsicherungsgesetz anzuwenden; die Funktionen dieses Moduls rechnen mit Jahreszahlen und prüfen das nicht. Den Leistungstag
prüft `NOeSHAG.Ansprueche.dreijahresfristLaesstZu`.

## Rechtsprechung

Abgefragt (15. 12. 2026, RIS): `judikatur "Sozialhilfe Kostenersatz Verjährung" --gericht Vwgh` (0 Treffer), `judikatur "Sozialhilfe Ersatzanspruch Erben" --gericht Justiz` (0 Treffer), `judikatur "Sozialhilfe Kostenersatz Erben Nachlass" --gericht Lvwg` (0 Treffer), `judikatur "Sozialhilfe" --gericht Vwgh` (72 Treffer, davon 10 gezeigt). Unter den gezeigten Treffern ist ein Rechtssatz zum Kostenersatz, der die Ländervereinbarung über den Kostenersatz in Angelegenheiten der Sozialhilfe betrifft (VwGH Ra 2019/10/0085, ECLI:AT:VWGH:2021:RA2019100085.L01). Er betrifft den Kostenausgleich zwischen den Ländern und nicht die Fristen oder Ausnahmen dieses Gesetzes; er ist deshalb kein Rechtssatz zu den hier modellierten Regeln.
Die Regeln selbst sind Wortlaut; eine Auslegung ist hier nicht behauptet.

## Befunde

* **Dreijahresfrist für alle Ersatzansprüche des Abschnitts (`frist_drei_jahre_grenze`):** § 35 Abs 1 spricht von
  Ersatzansprüchen „nach diesem Abschnitt“; das Modell wendet die Frist deshalb einheitlich an, auch auf Erben (§ 32) und
  Geschenknehmer (§ 33). `nochGeltendZuMachen` hat keinen Parameter für den Ersatzpflichtigen: das ist die Lesart des Modells aus dem
  Wortlaut „nach diesem Abschnitt“, kein bewiesener Unterschied zwischen den Gruppen. Die Frist endet nach drei Jahren ab dem Ablauf des
  Kalenderjahres der Hilfe, mit einer Grenze auf beiden Seiten.
* **Grundbuch: Abs 2 lässt die Ansprüche von der ‚Verjährung‘ aus, Abs 1 ordnet eine Präklusion an (`grundbuch_nach_frist_offen`,
  `grundbuch_innerhalb_frist_ja`):** § 35 Abs 1 sagt, die Ansprüche ‚können nicht mehr geltend gemacht werden‘ (Präklusion), Abs 2
  nimmt grundbücherlich sichergestellte Ansprüche von der ‚Verjährung‘ aus. Ob die Ausnahme auch die Frist des Abs 1 aufhebt, sagt der Text
  nicht. Das Modell setzt beides nicht gleich: Ohne Sicherstellung ist die Frist nach drei Jahren abgelaufen (`nein`), mit
  Sicherstellung nach Fristablauf ist das Ergebnis `offen` (`Wertung`); innerhalb der Frist gilt `ja`. Die beiden Lesarten
  (Ausnahme gilt auch für Abs 1 / gilt nicht) gehen verschieden aus (`grundbuch_lesarten`).
* **Geschenke im Fenster (`geschenk_grenze`):** Ein Geschenk binnen eines Jahres vor Beginn, während oder bis zu
  drei Jahre nach der Hilfe fällt in das Fenster des § 33 Abs 1 (monatsgenau gezählt; die zwei Randmonate sind `offen`,
  `geschenkfenster_innen_aussen`, `geschenk_grenze`). Ob daraus eine Ersatzpflicht
  folgt, hängt zusätzlich vom Ausschluss des § 33 Abs 1 Satz 2 (Vermögen nach § 7 Abs 2 Z 4 von der Verwertung
  ausgenommen) und vom Rechtsanspruch nach § 31 Abs 1 ab; beides ist nicht als Satz bewiesen.
* **Geschenkwert als Obergrenze (`geschenkersatz_le`):** Der Geschenknehmer haftet höchstens bis zum Geschenkwert.
* **Erben nur bis zum Nachlass (`erbenhaftung_min`):** Die Erben haften höchstens bis zum Nachlasswert und höchstens
  bis zur Höhe der Kosten.

**Annahmen:** Die Fristen werden jahresgenau gezählt; „mehr als drei Jahre verstrichen“ bedeutet, dass die
Geltendmachung im dritten Jahr nach dem Hilfejahr noch zulässig ist (Lesart, wie im Burgenland). Das Geschenkfenster
wird monatsgenau gezählt (die Randmonate, im Beispiel 88 und 146, sind je nach Tag innerhalb oder außerhalb der Jahres- bzw.
Dreijahresgrenze; das Modell gibt dort `offen`, eine Tageszählung ist nicht modelliert): Die Monate sind fortlaufende Nummern; das Fenster reicht von zwölf Monaten vor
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
* ‚wenn und insoweit‘ (§ 32 Abs 1): Teilersatz nicht modelliert, `ersatzgrund` ist ein `Bool` für den Grund, keine Höhe.
* Hemmung und Unterbrechung der Frist (§ 35 Abs 1 Satz 2 verweist auf § 1497 ABGB), nicht ausgeführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31 bis 35 NÖ SAG (Ersatzpflichtige, Geschenknehmer, Dreijahresfrist) | `frist_drei_jahre_grenze`, `geschenk_grenze`, `grundbuch_nach_frist_offen`, `erbenhaftung_min`

namespace AustrianLawLean.NOeSHAG.Ersatz

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 35 Abs 1: Dreijahresfrist für Ersatzansprüche nach dem 6. Abschnitt. Jahresgenau: `jahrHilfe` ist das
    Jahr der Hilfe, `jahrGeltend` das Jahr der Geltendmachung. Lesart: Im dritten Jahr nach dem Hilfejahr ist
    die Geltendmachung noch rechtzeitig. -/
def dreijahresfristOffen (jahrHilfe jahrGeltend : Nat) : Bool :=
  decide (jahrGeltend ≤ jahrHilfe + 3)

/-- § 35 Abs 1 und Abs 2: Kann der Ersatzanspruch noch geltend gemacht werden? Die Frist gilt für alle Ersatzansprüche des Abschnitts,
    also auch gegenüber den Erben (§ 32), dem Geschenknehmer (§ 33) und vertraglich Verpflichteten (§ 34). Innerhalb der Frist `ja`.
    Nach Fristablauf: ohne grundbücherliche Sicherstellung `nein`; mit Sicherstellung `offen`, denn Abs 2 nimmt die Ansprüche von der
    ‚Verjährung‘ aus, Abs 1 ordnet aber eine Präklusion an („können nicht mehr geltend gemacht werden“). Ob Abs 2 auch Abs 1
    aufhebt, entscheidet der Text nicht (`grundbuch_lesarten`). -/
def nochGeltendZuMachen (grundbuch : Bool) (jahrHilfe jahrGeltend : Nat) : Wertung :=
  if dreijahresfristOffen jahrHilfe jahrGeltend then .ja
  else if grundbuch then .offen
  else .nein

/-- § 33 Abs 1: Fällt das Geschenk in das Fenster „innerhalb des letzten Jahres vor Beginn der Hilfeleistung, während oder drei
    Jahre nach der Hilfeleistung“? Monate sind fortlaufende Nummern: `beginn` ist der erste, `ende` der letzte Monat der Hilfe,
    `monat` der Monat des Geschenks. `ja`, wenn der Monat sicher im Fenster liegt (mehr als zwölf Monate nach dem Monat zwölf Monate
    vor dem Beginn und vor dem Monat 36 Monate nach dem Ende); `nein`, wenn er sicher außerhalb liegt. Die zwei Randmonate (genau
    zwölf Monate vor dem ersten Monat der Hilfe, genau 36 Monate nach dem letzten) liegen je nach Tag innerhalb oder außerhalb; die
    Monatszählung entscheidet sie nicht, das Ergebnis ist dort `offen`. -/
def imGeschenkfenster (beginn ende monat : Nat) : Wertung :=
  if monat + 12 < beginn ∨ ende + 36 < monat then .nein
  else if monat + 12 = beginn ∨ monat = ende + 36 then .offen
  else .ja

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
    nochGeltendZuMachen false 2020 2023 = .ja ∧
    nochGeltendZuMachen false 2020 2024 = .nein := by
  decide

/-- § 35 Abs 1 und 2: Innerhalb der drei Jahre ist der Anspruch geltend zu machen (`ja`), mit oder ohne Sicherstellung im Grundbuch. -/
theorem grundbuch_innerhalb_frist_ja (g : Bool) (j k : Nat) (h : k ≤ j + 3) : nochGeltendZuMachen g j k = .ja := by
  simp [nochGeltendZuMachen, dreijahresfristOffen, h]

/-- § 35 Abs 2: Ist die Frist abgelaufen und der Anspruch grundbücherlich gesichert, ist das Ergebnis `offen` (nicht ‚immer geltend zu
    machen‘, nicht ‚präkludiert‘), für jede Fristüberschreitung. -/
theorem grundbuch_nach_frist_offen (j k : Nat) (h : j + 3 < k) : nochGeltendZuMachen true j k = .offen := by
  simp [nochGeltendZuMachen, dreijahresfristOffen, Nat.not_le.mpr h]

/-- Beispiel zu `grundbuch_nach_frist_offen`: Hilfe 2010, Geltendmachung 2030, mit Sicherstellung `offen`, ohne `nein`. -/
theorem grundbuch_lesarten :
    nochGeltendZuMachen true 2010 2030 = .offen ∧ nochGeltendZuMachen false 2010 2030 = .nein := by
  decide

/-- § 33 Abs 1: Fenster von zwölf Monaten vor dem Beginn bis 36 Monate nach dem Ende der Hilfe. Beispiel:
    Hilfe von Monat 100 bis 110. Monat 89 liegt im Fenster, Monat 88 (zwölf Monate vor dem Beginn) ist ein Randmonat und `offen`,
    Monat 87 liegt außerhalb; Monat 145 liegt im Fenster, Monat 146 (36 Monate nach dem Ende) ist ein Randmonat und `offen`,
    Monat 147 liegt außerhalb. -/
theorem geschenk_grenze :
    imGeschenkfenster 100 110 89 = .ja ∧ imGeschenkfenster 100 110 88 = .offen ∧ imGeschenkfenster 100 110 87 = .nein ∧
    imGeschenkfenster 100 110 145 = .ja ∧ imGeschenkfenster 100 110 146 = .offen ∧ imGeschenkfenster 100 110 147 = .nein := by
  decide

/-- Beispiel: Ein Geschenk im Monat der Hilfe selbst (während der Hilfe) ist im Fenster. -/
example : imGeschenkfenster 100 110 105 = .ja := by decide

/-- Außerhalb der zwei Randmonate entscheidet die Monatszählung: Liegt das Geschenk mehr als zwölf Monate vor dem ersten Monat der
    Hilfe oder mehr als 36 Monate nach dem letzten, ist es außerhalb; dazwischen (ohne die Randmonate) ist es im Fenster. Für alle
    Monate, nicht nur für Beispiele. -/
theorem geschenkfenster_innen_aussen (beginn ende monat : Nat) :
    (monat + 12 < beginn ∨ ende + 36 < monat → imGeschenkfenster beginn ende monat = .nein) ∧
    (beginn < monat + 12 → monat < ende + 36 → imGeschenkfenster beginn ende monat = .ja) := by
  constructor
  · intro h
    unfold imGeschenkfenster
    simp [h]
  · intro h1 h2
    unfold imGeschenkfenster
    have hn : ¬ (monat + 12 < beginn ∨ ende + 36 < monat) := by omega
    have ho : ¬ (monat + 12 = beginn ∨ monat = ende + 36) := by omega
    simp [hn, ho]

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
