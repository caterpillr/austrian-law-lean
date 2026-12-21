import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Gemeindeordnung 1990: Einberufung, Beschlussfähigkeit und Abstimmung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Gemeindeordnung 1990, Gesetzesnummer 10000288, Fassung vom 21. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LOO…`):

* **§ 45 Abs 2** (`LOO40025958`): „Der Bürgermeister ist verpflichtet, eine Sitzung des Gemeinderates binnen einer Woche
  einzuberufen, wenn dies wenigstens ein Viertel der Mitglieder des Gemeinderates oder die Aufsichtsbehörde verlangt.“ Die
  Sitzung „ist spätestens innerhalb eines Monats … anzuberaumen“.
* **§ 45 Abs 3** (`LOO40025958`): „Jedes Mitglied des Gemeinderates ist von der Abhaltung der Sitzung mindestens sieben Tage, in
  besonders dringenden Fällen 24 Stunden vorher schriftlich unter Bekanntgabe des Tages, der Beginnzeit, des Ortes und der
  Tagesordnung der Sitzung zu verständigen.“
* **§ 50 Abs 1** (`LOO12003761`): „Der Gemeinderat ist, sofern die Gesetze nichts anderes bestimmen, beschlußfähig, wenn die
  Mitglieder (Ersatzmitglieder) ordnungsgemäß zur Sitzung eingeladen wurden und wenigstens die Hälfte der Mitglieder,
  einschließlich der einberufenen Ersatzmitglieder, anwesend sind.“
* **§ 51 Abs 1 und 2** (`LOO40019338`): „Zu einem Beschluß des Gemeinderates ist, sofern die Gesetze nichts anderes bestimmen,
  die Zustimmung von mehr als der Hälfte der in beschlußfähiger Anzahl anwesenden Stimmberechtigten erforderlich. Kommt die
  erforderliche Mehrheit nicht zustande, so ist der Antrag abgelehnt.“ Abs 2 Satz 3: „Wer sich der Stimme enthält, lehnt den Antrag ab.“

## Rechtsprechung

Abgefragt am 21. Dezember 2026 über die RIS-Webseite: Index ‚Gemeindeordnung Oberösterreich‘ (VwGH) mit ‚Gemeinderatssitzung‘: ein Treffer, VwGH 15. 7. 2003, 2002/05/0460 (Bescheidentwurf als Grundlage der Beratung); er betrifft weder Einladungsfrist noch Beschlussfähigkeit noch Mehrheit. Länderübergreifend (VfGH) fand sich nichts zu Einberufung oder Beschlussfähigkeit, das diese Bestimmung betrifft (Treffer: Wahlanfechtungen und Halteverbotsverordnung Innsbruck).
Norm-Abfragen in der RIS-Schreibweise ‚GdO OÖ 1990‘ (VwGH, 21. Dezember 2026): ‚§45‘ 0 Treffer. ‚§50‘ ein Treffer, VwGH 14. 12. 2004,
2004/05/0016 (ECLI:AT:VWGH:2004:2004050016.X03, Befangenheit des Bürgermeisters): ein wesentlicher Verfahrensmangel nur, wenn der Gemeinderat ohne
das befangene Organ nicht beschlussfähig gewesen wäre »oder wenn ohne dessen Stimme die für die Beschlußfassung erforderliche Stimmenmehrheit nicht
zustande gekommen wäre«; Befangenheit ist hier nicht modelliert. ‚§51‘ drei Treffer, darunter VwGH 13. 12. 2016, Ra 2016/05/0076
(ECLI:AT:VWGH:2016:RA2016050076.L04): »Nach dem klaren Wortlaut des § 51 Abs. 1 OÖ GdO 1990 ist ein an den Gemeinderat zur Beschlussfassung
gestellter Antrag dann abgelehnt, wenn bei der Abstimmung über diesen im Gemeinderat die erforderliche Mehrheit der in beschlussfähiger Anzahl
anwesenden Stimmberechtigten nicht zustande kommt.« Das bestätigt den Wortlaut, den `OoeGO.Gemeinderat.beschluss` abbildet (Quelle, kein eigener
Rechtsprechungssatz). Derselbe Rechtssatz sagt, dass mit der Ablehnung nicht das Gegenteil beschlossen ist und eine neuerliche Beschlussfassung
zulässig bleibt; das ist hier nicht modelliert. VwGH 29. 6. 2016, Ra 2016/05/0052 (geheime Abstimmung, § 51 Abs 3) und 2002/05/0460 (oben)
betreffen nicht modellierte Fragen. Zur Einladungsfrist (§ 45 Abs 3) keine Entscheidung gefunden.

## Befunde

* **Sieben Tage, oder 24 Stunden in besonders dringenden Fällen (`OoeGO.Gemeinderat.vorlauf`).** Ob der Fall „besonders dringend“ ist, sagt der
  Text nicht näher; das Modell führt die Dringlichkeit als Wertung, also offen.
* **Die Hälfte der Mitglieder reicht zur Beschlussfähigkeit (§ 50 Abs 1, Beispiel `frage_ooe_fuenfzig_von_hundert`).** Zusammen mit
  Salzburg hat Oberösterreich die niedrigste Regelschwelle der sieben Gesetze; Tirol verlangt mehr als die Hälfte. Der Satz
  `beschlussfaehig_genau_haelfte` formt nur die Definition um (ausgewiesen).
* **Gleichstand ist abgelehnt (`ooe_beschluss_gleichstand_abgelehnt`).** Enthaltung wirkt wie Nein: im Modell zählt nur ja für den Antrag.

## Nicht modelliert

* § 45 Abs 1 (Sitzungsplan für sechs Monate): ob eine Sitzung im Sitzungsplan steht, ändert nach Abs 3 Satz 2 nur die Form der
  Verständigung, nicht die Länge der Frist; das Modell prüft die Form nicht.
* § 45 Abs 2 (Wochenfrist zur Einberufung, Monatsfrist für die Sitzung nach dem Verlangen) und die Aufsichtsbehörde mit Vertreter (Abs 2a) sind nicht gerechnet.
* § 51 Abs 2 Satz 1, 2 und 4 (persönliche Stimmabgabe, Zusätze unwirksam, der Vorsitzende stimmt zuletzt) und § 51 Abs 5: nicht
  modelliert; Satz 3 (Enthaltung) ist modelliert.
* § 45 Abs 3 Satz 2 (nachweisbare Zustellung, wenn die Sitzung nicht im Sitzungsplan steht) und Abs 4 (Kundmachung an der Amtstafel mit
  Hinweis auf § 54 Abs 6; sie hat eine eigene Frist, die nicht gerechnet ist).
* § 47 (Anwesenheitspflicht und Ersatzmitglieder) und § 50 Abs 2 (Auflösung bei Beschlussunfähigkeit).
* § 51 Abs 3 und 4 (Abstimmungsart, geheime Wahl, Stellenbesetzung).
* „sofern die Gesetze nichts anderes bestimmen“ (§ 50 Abs 1, § 51 Abs 1): abweichende Anwesenheits- und Mehrheitserfordernisse sind
  nicht gerechnet; gerechnet ist nur der Regelfall.

## Lesarten

* „mindestens sieben Tage, in besonders dringenden Fällen 24 Stunden vorher“ (§ 45 Abs 3) ist in Stunden gezählt (sieben Tage sind
  168 Stunden). Wer nach Kalendertagen zählt, kommt bei 168 Stunden und mehr zum selben Ergebnis ja; darunter sagt das Modell ohne
  Dringlichkeit nie ja, sondern offen (ab 24 Stunden) oder nein (unter 24 Stunden, in jeder Zählweise).
* Fällt der Tag, an dem die Verständigung spätestens zugehen muss, auf einen Samstag, Sonntag oder Feiertag, ordnet der Text keine
  Verschiebung an. Annahme des Modells: ohne Verschiebung gerechnet, weil der Text keine anordnet (§ 45 Abs 3 NÖ GO ordnet sie
  dagegen ausdrücklich an). Geklärt ist die Frage damit nicht; Rechtsprechung dazu wurde nicht gefunden.

-/

-- Modultabelle: §§ 45 Abs 2 und 3, 50 Abs 1, 51 Abs 1 und 2 OÖ GO (Oberösterreich) | `vorlauf_sieben_tage`, `ooe_beschluss_gleichstand_abgelehnt`

namespace AustrianLawLean.OoeGO.Gemeinderat

open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.Grundlagen.Wertung

/-- § 45 Abs 3: mindestens sieben Tage (168 Stunden); in besonders dringenden Fällen 24 Stunden, und dann ist die
Dringlichkeit eine Wertung (offen). Darunter nein. Annahme: ohne Verschiebung bei Samstag, Sonntag oder Feiertag gerechnet,
weil der Text keine anordnet (anders § 45 Abs 3 NÖ GO, der sie ausdrücklich anordnet). -/
def vorlauf (stunden : Nat) : Wertung :=
  if 168 ≤ stunden then .ja else if 24 ≤ stunden then .offen else .nein

/-- § 50 Abs 1: beschlussfähig, wenn die Mitglieder einschließlich der einberufenen Ersatzmitglieder zur Hälfte da sind.
anwesend zählt die einberufenen Ersatzmitglieder mit (Annahme: sie treten an die Stelle verhinderter Mitglieder, so dass nie
mehr anwesend sind, als es Mitglieder gibt). -/
def beschlussfaehig (anwesend mitglieder : Nat) (ordnungsgemaess : Bool) : Wertung :=
  pruefeZahl anwesend mitglieder (ordnungsgemaess && mindestensHaelfte anwesend mitglieder)

/-- § 45 Abs 2: ein Viertel der Mitglieder verlangt die Einberufung. -/
def verlangenReicht (verlangende mitglieder : Nat) : Wertung :=
  pruefeZahl verlangende mitglieder (mindestensEinTeil 4 verlangende mitglieder)

/-- § 51 Abs 1 und 2: mehr als die Hälfte der anwesenden Stimmberechtigten stimmt zu; Enthaltung wirkt wie Nein. -/
def beschluss (ja anwesend : Nat) : Ergebnis := einfacheMehrheit ja anwesend

/-! ## Einberufung -/

/-- Beispiel: sieben Tage reichen; sechs Tage (144 Stunden) nur mit Dringlichkeit. -/
example : vorlauf 168 = .ja ∧ vorlauf 144 = .offen ∧ vorlauf 24 = .offen := by decide

/-- Grenze: 167 Stunden sind nicht mehr die Regel, 24 Stunden sind die Untergrenze der Dringlichkeit. -/
theorem vorlauf_sieben_tage : vorlauf 168 = .ja ∧ vorlauf 167 = .offen ∧ vorlauf 23 = .nein := by decide

/-! ## Beschlussfähigkeit -/

/-- Beispiel: zehn Mitglieder, fünf anwesend, beschlussfähig; vier nicht. -/
example : beschlussfaehig 5 10 true = .ja ∧ beschlussfaehig 4 10 true = .nein := by decide

/-- Ohne ordnungsgemäße Einladung ist der Gemeinderat nicht beschlussfähig (§ 50 Abs 1 Satz 1). -/
example : beschlussfaehig 10 10 false = .nein := by decide

/-- Unmögliche Zahlen bleiben offen: null Mitglieder, mehr Anwesende als Mitglieder. -/
example : beschlussfaehig 0 0 true = .offen ∧ beschlussfaehig 11 10 true = .offen ∧ verlangenReicht 0 0 = .offen ∧
    verlangenReicht 11 10 = .offen := by decide

/-- Bei ordnungsgemäßer Einladung ist die Schwelle die Hälfte (nicht mehr als die Hälfte): `m ≤ 2 * a`, bei möglichen Zahlen.
Ausgewiesen: Der Satz entfaltet nur die Definition `beschlussfaehig`; er ist keine eigene Regel des Gesetzes. -/
theorem beschlussfaehig_genau_haelfte (a m : Nat) :
    beschlussfaehig a m true = .ja ↔ 0 < m ∧ a ≤ m ∧ m ≤ 2 * a := by
  unfold beschlussfaehig
  rw [pruefeZahl_ja]
  simp [mindestensHaelfte]

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn stimmen zu, das reicht; fünf von zehn nicht. -/
example : beschluss 6 10 = .angenommen ∧ beschluss 5 10 = .abgelehnt := by decide

/-- Gleichstand ist nie angenommen; die Enthaltung zählt als Nein (§ 51 Abs 2). -/
theorem ooe_beschluss_gleichstand_abgelehnt (n : Nat) : beschluss n (2 * n) = .abgelehnt := by
  unfold beschluss
  exact einfacheMehrheit_gleichstand n

/-- Grenze des Verlangens (1/4 der Mitglieder): bei 8 Mitgliedern reichen 2, 1 nicht. -/
example : verlangenReicht 2 8 = .ja ∧ verlangenReicht 1 8 = .nein ∧ verlangenReicht 2 9 = .nein := by decide

end AustrianLawLean.OoeGO.Gemeinderat
